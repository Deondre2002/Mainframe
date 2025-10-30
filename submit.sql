
SELECT id, author, date, content
FROM forum_posts
WHERE date >= '2048-04-01'::date
  AND date < '2048-05-01'::date
  AND content ILIKE '%emptystack%'
  AND content ILIKE '%dad%';
-- Result: Post by user 'smart-money-44'




SELECT *
FROM forum_accounts
WHERE username = 'smart-money-44';
-- Result: Brad Steele




SELECT *
FROM forum_accounts
WHERE last_name = 'Steele';
-- Result: Andrew, Kevin, and Brad Steele


SELECT *
FROM emptystack_accounts
WHERE last_name = 'Steele';
-- Result: Andrew Steele (username: triple-cart-38, password: password456)


 Credentials: triple-cart-38 / password456
 Result: Produced emptystack.sql (new tables loaded)

------
\d emptystack_messages

SELECT *
FROM emptystack_messages
WHERE body ILIKE '%taxi%'
   OR body ILIKE '%self-driving%'
   OR body ILIKE '%self driving%'
   OR body ILIKE '%autonomous%';
-- Result: Message from your-boss-99 → Project TAXI


SELECT *
FROM emptystack_accounts
WHERE username = 'your-boss-99';
-- Result: username: your-boss-99, password: notagaincarter


SELECT *
FROM emptystack_projects
WHERE code = 'TAXI';
-- Result: id = DczE0v2b


-- Command in terminal:
-- node mainframe -stop
-- username: your-boss-99
-- password: notagaincarter
-- project id: DczE0v2b
-- Result: Project shutdown complete.



