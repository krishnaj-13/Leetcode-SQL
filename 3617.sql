WITH
  SessionRanks AS (
    SELECT
      *,
      ROW_NUMBER() OVER (
        PARTITION BY student_id
        ORDER BY session_date
      ) AS rn
    FROM study_sessions
  ),
  ConsecutiveSessionGroups AS (
    SELECT
      s.student_id,
      s.subject,
      s.session_date,
      s.hours_studied,
      SUM(
        CASE
          WHEN DATEDIFF(s.session_date, s_prev.session_date) > 2
               OR s_prev.session_date IS NULL THEN 1
          ELSE 0
        END
      ) OVER (
        PARTITION BY s.student_id
        ORDER BY s.session_date
      ) AS group_id
    FROM SessionRanks AS s
    LEFT JOIN SessionRanks AS s_prev 
      ON s.student_id = s_prev.student_id
      AND s.rn = s_prev.rn + 1
  ),
  RankedSessions AS (
    SELECT
      *,
      ROW_NUMBER() OVER (
        PARTITION BY student_id, group_id
        ORDER BY session_date
      ) AS session_rank
    FROM ConsecutiveSessionGroups
  ),
  FirstRepetition AS (
    SELECT
      student_id,
      group_id,
      MIN(session_rank) AS first_repetition_rank
    FROM (
      SELECT
        student_id,
        group_id,
        session_rank,
        MIN(session_rank) OVER (
          PARTITION BY student_id, group_id, subject
        ) AS first_occurrence_rank
      FROM RankedSessions
    ) AS SubQuery
    WHERE session_rank > first_occurrence_rank
    GROUP BY student_id, group_id
  ),
  GroupAggregates AS (
    SELECT
      rs.student_id,
      rs.group_id,
      COUNT(*) AS total_sessions,
      SUM(rs.hours_studied) AS total_study_hours,
      fr.first_repetition_rank - 1 AS cycle_length
    FROM RankedSessions AS rs
    JOIN FirstRepetition AS fr 
      ON rs.student_id = fr.student_id
      AND rs.group_id = fr.group_id
    GROUP BY rs.student_id, rs.group_id, fr.first_repetition_rank
  ),
  Mismatches AS (
    SELECT
      current_session.student_id,
      current_session.group_id,
      COUNT(*) AS mismatch_count
    FROM RankedSessions AS current_session
    JOIN RankedSessions AS prev_cycle_session 
      ON current_session.student_id = prev_cycle_session.student_id
      AND current_session.group_id = prev_cycle_session.group_id
    JOIN GroupAggregates AS ga 
      ON current_session.student_id = ga.student_id
      AND current_session.group_id = ga.group_id
    WHERE current_session.session_rank > ga.cycle_length
      AND current_session.session_rank = prev_cycle_session.session_rank + ga.cycle_length
      AND current_session.subject <> prev_cycle_session.subject
    GROUP BY current_session.student_id, current_session.group_id
  ),
  FinalResults AS (
    SELECT
      s.student_id,
      s.student_name,
      s.major,
      ga.cycle_length,
      ga.total_study_hours
    FROM students AS s
    JOIN GroupAggregates AS ga ON s.student_id = ga.student_id
    LEFT JOIN Mismatches AS m 
      ON ga.student_id = m.student_id
      AND ga.group_id = m.group_id
    WHERE ga.cycle_length >= 3
      AND ga.total_sessions >= (2 * ga.cycle_length)
      AND COALESCE(m.mismatch_count, 0) = 0
  )
SELECT
  student_id,
  student_name,
  major,
  cycle_length,
  total_study_hours
FROM FinalResults
WHERE (SELECT COUNT(*) FROM FinalResults) <> 1
ORDER BY cycle_length DESC, total_study_hours DESC;
