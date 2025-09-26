
-- 1. Create tables

-- creating tUser table
CREATE TABLE tUser (
        user_id INT(11) PRIMARY KEY NOT NULL,
        name VARCHAR(50) NOT NULL,
        email_id VARCHAR(50) NOT NULL,
        password VARCHAR(50) NOT NULL,
        address VARCHAR(100),
        phone BIGINT(18)
    );

-- creating tFriends table
CREATE TABLE tFriends (
        user_id INT,
        friend_id INT,
        FOREIGN KEY (user_id) REFERENCES tUser(User_id),
        FOREIGN KEY (friend_id) REFERENCES tUser(User_id)
    );

-- creating tWall table
CREATE TABLE tWall (
        user_id INT,
        posting_date DATETIME DEFAULT CURRENT_TIMESTAMP,
        post VARCHAR(20),
        FOREIGN KEY (user_id) REFERENCES tUser(User_id)
    );

-- tUser table
+---------+------------+----------------------+----------------+-------------+------------+
| user_id | name       | email_id             | password       | address     | phone      |
+---------+------------+----------------------+----------------+-------------+------------+
|       1 | umashankar | umashankar@gmail.com | umashankar@123 | Uppada      | 9876543212 |
|       2 | venkatesh  | venkatesh@gmail.com  | venkatesh@123  | Eluru       | 6543217890 |
|       3 | prasad     | prasad@gmail.com     | prasad@123     | Anaparthi   | 7898765043 |
|       4 | lokesh     | lokesh@gmail.com     | lokesh@123     | Uppada      | 6300073932 |
|       5 | chinna     | chinna@gmail.com     | chinna@123     | Eluru       | 7531086421 |
|       6 | rajesh     | rajesh@gmail.com     | rajesh@123     | kakinada    | 9753123456 |
|       7 | raju       | raju@gmail.com       | raju@123       | kakinada    | 8642135797 |
|       8 | ravi       | ravi@gmail.com       | ravi@123       | NULL        | 6567656765 |
+---------+------------+----------------------+----------------+-------------+------------+

-- tFriends table
+---------+-----------+
| user_id | friend_id |
+---------+-----------+
|       1 |         1 |
|       2 |         1 |
|       3 |         3 |
|       1 |         5 |
|       5 |         3 |
|       6 |         6 |
|       8 |         3 |
|       1 |         8 |
+---------+-----------+

-- tWall table
+---------+---------------------+------------------------------+
| user_id | posting_date        | post                         |
+---------+---------------------+------------------------------+
|       1 | 2025-09-25 16:36:12 | first post                   |
|       1 | 2025-02-22 00:00:00 | second post                  |
|       3 | 2022-01-01 12:12:24 | third post                   |
|       4 | 2023-05-21 00:00:00 | fourth post                  |
|       5 | 2023-05-21 23:59:59 | fifth post                   |
|       6 | 2024-01-01 00:00:00 | sixth post                   |
|       7 | 2024-12-31 00:00:00 | seventh post                 |
|       5 | 2023-12-31 00:00:00 | eighth post                  |
+---------+---------------------+------------------------------+


-- 2. Write a query to fetch all information for a person given his name.  
    SELECT * FROM tUser AS tu 
        INNER JOIN tFriends AS tf ON tu.user_id = tf.user_id 
        INNER JOIN tWall AS tw ON tf.user_id = tw.user_id 
        WHERE tu.name = "umashankar";

-- O/P
+---------+------------+----------------------+----------------+---------+------------+---------+-----------+---------+---------------------+-------------+
| user_id | name       | email_id             | password       | address | phone      | user_id | friend_id | user_id | posting_date        | post        |
+---------+------------+----------------------+----------------+---------+------------+---------+-----------+---------+---------------------+-------------+
|       1 | umashankar | umashankar@gmail.com | umashankar@123 | Uppada  | 9876543212 |       1 |         1 |       1 | 2025-09-25 16:36:12 | first post  |
|       1 | umashankar | umashankar@gmail.com | umashankar@123 | Uppada  | 9876543212 |       1 |         1 |       1 | 2025-02-22 00:00:00 | second post |
|       1 | umashankar | umashankar@gmail.com | umashankar@123 | Uppada  | 9876543212 |       1 |         5 |       1 | 2025-09-25 16:36:12 | first post  |
|       1 | umashankar | umashankar@gmail.com | umashankar@123 | Uppada  | 9876543212 |       1 |         5 |       1 | 2025-02-22 00:00:00 | second post |
|       1 | umashankar | umashankar@gmail.com | umashankar@123 | Uppada  | 9876543212 |       1 |         8 |       1 | 2025-09-25 16:36:12 | first post  |
|       1 | umashankar | umashankar@gmail.com | umashankar@123 | Uppada  | 9876543212 |       1 |         8 |       1 | 2025-02-22 00:00:00 | second post |
+---------+------------+----------------------+----------------+---------+------------+---------+-----------+---------+---------------------+-------------+


-- 3. Write a query to fetch all posts of a person given his name
SELECT tw.post FROM tUser AS tu 
    INNER JOIN tWall AS tw ON tu.user_id = tw.user_id 
    WHERE tu.name = "umashankar";

--  O/P
+-------------+
| post        |
+-------------+
| first post  |
| second post |
+-------------+


-- 4. Write a query to fetch all posts of a particular friend of a person, given his name and the friends name.
SELECT tw.post FROM tUser AS tu
	INNER JOIN tFriends AS tf ON tu.user_id = tf.user_id
	INNER JOIN tUser AS tu2 ON tf.friend_id = tu2.user_id
	INNER JOIN tWall AS tw ON tu2.user_id = tw.user_id
	WHERE tu.name = "umashankar" AND tu2.name = "chinna";

--  O/P
+-------------+
| post        |
+-------------+
| fifth post  |
| eighth post |
+-------------+


-- 5. Write a query to fetch all firends of a particular firend of a person, given the persons name and friend's name.
SELECT tu3.name FROM tUser AS tu
	INNER JOIN tFriends AS tf ON tu.user_id = tf.user_id
	INNER JOIN tUser AS tu2 ON tf.friend_id = tu2.user_id
	INNER JOIN tFriends AS tf2 ON tu2.user_id = tf2.user_id
	INNER JOIN tUser AS tu3 ON tf2.friend_id = tu3.user_id
	WHERE tu.name = "umashankar" AND tu2.name = "chinna";

-- O/P
+--------+
| name   |
+--------+
| prasad |
+--------+


-- 6. Write a query to remove a particular friend from a persons list, given the persons name
DELETE tf FROM tUser AS tu
	INNER JOIN tFriends AS tf ON tu.user_id = tf.user_id
	INNER JOIN tUser AS tu2 ON tf.friend_id = tu2.user_id
	WHERE tu.name = "umashankar" AND tu2.name = "ravi";

--  O/P
+---------+-----------+
| user_id | friend_id |
+---------+-----------+
|       1 |         1 |
|       2 |         1 |
|       3 |         3 |
|       1 |         5 |
|       5 |         3 |
|       6 |         6 |
|       8 |         3 |
|       1 |         8 | ----> deleted
+---------+-----------+


-- 7. Write a query to post something on his wall
    INSERT INTO tWall
        (user_id, posting_date, post)
        SELECT user_id, NOW(), 'Hello, i am adding 7th query' FROM tUser
        WHERE name = 'venkatesh';

-- O/P
+---------+---------------------+------------------------------+
| user_id | posting_date        | post                         |
+---------+---------------------+------------------------------+
|       1 | 2025-09-25 16:36:12 | first post                   |
|       1 | 2025-02-22 00:00:00 | second post                  |
|       3 | 2022-01-01 12:12:24 | third post                   |
|       4 | 2023-05-21 00:00:00 | fourth post                  |
|       5 | 2023-05-21 23:59:59 | fifth post                   |
|       6 | 2024-01-01 00:00:00 | sixth post                   |
|       7 | 2024-12-31 00:00:00 | seventh post                 |
|       5 | 2023-12-31 00:00:00 | eighth post                  |
|       2 | 2025-09-26 15:24:12 | Hello, i am adding 7th query |  ----> Added
+---------+---------------------+------------------------------+