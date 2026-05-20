-- Добавляем первого пользователя и его пост
WITH new_user AS (
    INSERT INTO users (name)
    VALUES ('Alice')
    RETURNING id
)
INSERT INTO posts (text, owner_id)
SELECT 'Первый пост от Alice', id FROM new_user;

-- Добавляем второго пользователя и его пост
WITH new_user AS (
    INSERT INTO users (name)
    VALUES ('Bob')
    RETURNING id
)
INSERT INTO posts (text, owner_id)
SELECT 'Первый пост от Bob', id FROM new_user;