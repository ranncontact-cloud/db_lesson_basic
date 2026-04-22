CREATE TABLE departments (
  department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY NOT NULL,
  name VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

ALTER TABLE people
ADD department_id INT unsigned AFTER email;

INSERT INTO departments (name)
  VALUES
  ('営業'),
  ('開発'),
  ('経理'),
  ('人事'),
  ('情報システム')
;

INSERT INTO people (name, email, department_id, age, gender)
  VALUES
  ('A助', NULL, 1, NULL, NULL),
  ('B子', NULL, 2, NULL, NULL),
  ('C太郎', NULL, 3, NULL, NULL),
  ('D美', NULL, 4, NULL, NULL),
  ('E次郎', NULL, 5, NULL, NULL),
  ('F子', NULL, 1, NULL, NULL),
  ('G助', NULL, 1, NULL, NULL),
  ('H郎', NULL, 2, NULL, NULL),
  ('I子', NULL, 2, NULL, NULL),
  ('J太郎', NULL, 2, NULL, NULL)
;

INSERT INTO reports (person_id, content)
  VALUES
  (7, '今日のノルマは営業100本です'),
  (8, '進捗あまりいいとは言えません'),
  (9, '計算が合わないんだけどなんでだろう'),
  (10, '今期は優秀な人材が多くて採用に困る'),
  (11, 'なんでコピー機の修理を情シスが？'),
  (12, '今日は外回り多めになると思います'),
  (13, '営業車がなぜかタバコ臭い'),
  (14, '開発も終盤でミスあったら笑えない'),
  (15, 'どこが間違えているのかわからないから辛い'),
  (16, '欠陥を見つけたので修正お願いします')
;

UPDATE people SET department_id = 1 WHERE department_id IS NULL 

UPDATE people SET age = 24 WHERE person_id =7;
UPDATE people SET age = 36 WHERE person_id =8;
UPDATE people SET age = 27 WHERE person_id =9;
UPDATE people SET age = 31 WHERE person_id =10;
UPDATE people SET age = 25 WHERE person_id =11;
UPDATE people SET age = 29 WHERE person_id =12;
UPDATE people SET age = 33 WHERE person_id =13;
UPDATE people SET age = 30 WHERE person_id =14;
UPDATE people SET age = 21 WHERE person_id =15;
UPDATE people SET age = 35 WHERE person_id =16;

UPDATE people SET gender = 1 WHERE person_id =7;
UPDATE people SET gender = 2 WHERE person_id =8;
UPDATE people SET gender = 1 WHERE person_id =9;
UPDATE people SET gender = 2 WHERE person_id =10;
UPDATE people SET gender = 1 WHERE person_id =11;
UPDATE people SET gender = 2 WHERE person_id =12;
UPDATE people SET gender = 1 WHERE person_id =13;
UPDATE people SET gender = 1 WHERE person_id =14;
UPDATE people SET gender = 2 WHERE person_id =15;
UPDATE people SET gender = 1 WHERE person_id =16;

SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

SELECT
  `name`, `email`, `age`
 - これがカラム。SELECTを使っているので、このカラムを表示してという文

FROM
  `people`
 - これがテーブル。FROMを使っているので、この中にある上記カラムを、という意味
WHERE
  `department_id` = 1
 - これがレコード（行）を抽出するために使われる数字。department_idの1番に該当するレコードを抽出。
ORDER BY
  `created_at`;
 -　これによって作成順に並ぶ。今回はレコードの作成日順にpeopleテーブルの名前とメールと年齢を並べることとなる。

SELECT name, age FROM people WHERE (gender = 2 AND age BETWEEN 20 AND 29) OR (gender = 1 AND age BETWEEN 40 AND 49) ORDER BY age;

SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 AND gender = 2;

SELECT
  p.name, d.name, r.content
FROM
  people AS p 
INNER JOIN
  reports AS r 
ON
 p.person_id = r.person_id
INNER JOIN 
  departments AS d
ON
 p.department_id = d.department_id
 
SELECT
  p.name, r.content
FROM
  people AS p
LEFT OUTER JOIN
  reports AS r
ON
  p.person_id = r.person_id
WHERE content IS NULL;