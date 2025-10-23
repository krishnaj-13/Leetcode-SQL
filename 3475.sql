SELECT
    *,
    IF(REGEXP_LIKE(dna_sequence, '^ATG+[ATGC]*'), 1, 0) AS has_start,
    IF(REGEXP_LIKE(dna_sequence, '^[ATGC]*(TAA|TAG|TGA)$'), 1, 0) AS has_stop,
    IF(REGEXP_LIKE(dna_sequence, '^[ATGC]*ATAT+[ATGC]*'), 1, 0) AS has_atat,
    IF(REGEXP_LIKE(dna_sequence, '^[ATGC]*GGG+[ATGC]*'), 1, 0) AS has_ggg
FROM Samples;
