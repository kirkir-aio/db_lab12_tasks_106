USE library_lab;
SET @book_id = 1;
SET @title = NULL, @price = NULL, @stock = NULL;
SELECT title, price, stock INTO @title, @price, @stock
FROM books WHERE book_id = @book_id;
SELECT @book_id AS book_id, @title AS title, @price AS price, @stock AS stock;

DELIMITER //
CREATE PROCEDURE e12_books_cursor()
BEGIN
    DECLARE done BOOLEAN DEFAULT FALSE;
    DECLARE v_stock INT;
    DECLARE n INT DEFAULT 0;
    DECLARE total INT DEFAULT 0;
    DECLARE cur CURSOR FOR SELECT stock FROM books;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;
    read_books: LOOP
        FETCH cur INTO v_stock;
        IF done THEN LEAVE read_books; END IF;
        SET n = n + 1;
        SET total = total + v_stock;
    END LOOP;
    CLOSE cur;
    SELECT n AS title_count, total AS total_copies;
END //
DELIMITER ;
CALL e12_books_cursor();
SELECT COUNT(*) AS count_result, SUM(stock) AS sum_result FROM books;

DELIMITER //
CREATE PROCEDURE e12_books_cursor()
BEGIN
    DECLARE done BOOLEAN DEFAULT FALSE;
    DECLARE v_stock INT;
    DECLARE n INT DEFAULT 0;
    DECLARE total INT DEFAULT 0;
    DECLARE cur CURSOR FOR SELECT stock FROM books;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;
    read_books: LOOP
        FETCH cur INTO v_stock;
        IF done THEN LEAVE read_books; END IF;
        SET n = n + 1;
        SET total = total + v_stock;
    END LOOP;
    CLOSE cur;
    SELECT n AS title_count, total AS total_copies;
END //
DELIMITER ;
CALL e12_books_cursor();
SELECT COUNT(*) AS count_result, SUM(stock) AS sum_result FROM books;

-- Modified for version check!!