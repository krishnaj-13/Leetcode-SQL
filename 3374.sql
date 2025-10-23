SELECT
    content_id,
    content_text AS original_text,
    SUBSTR(
        REGEXP_REPLACE(
            CONCAT(LOWER(content_text), UPPER(content_text)),
            CONCAT(
                "(?<=^|[\\s\\-])[a-z](?=.{",
                CHAR_LENGTH(content_text) - 1,
                "}([A-Z]))"
            ),
            "$1"
        ),
        1,
        CHAR_LENGTH(content_text)
    ) AS converted_text
FROM user_content;
