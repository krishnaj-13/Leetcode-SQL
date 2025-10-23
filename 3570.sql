SELECT 
    book_id,
    title,
    author,
    genre,
    publication_year,
    total_copies AS current_borrowers
FROM library_books
WHERE (book_id, total_copies) IN (
    SELECT 
        book_id,
        COUNT(*)
    FROM borrowing_records
    WHERE return_date IS NULL
    GROUP BY book_id
)
ORDER BY current_borrowers DESC, title;
