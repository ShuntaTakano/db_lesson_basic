MariaDB [db_lesson]> CREATE TABLE departments (
    -> department_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    -> name          VARCHAR(20)  NOT NULL,
    -> created_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -> updated_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    -> PRIMARY KEY (department_id)
    -> );
Query OK, 0 rows affected (0.016 sec)

MariaDB [db_lesson]> DESC departments;
+---------------+------------------+------+-----+---------------------+-------------------------------+
| Field         | Type             | Null | Key | Default             | Extra                         |
+---------------+------------------+------+-----+---------------------+-------------------------------+
| department_id | int(10) unsigned | NO   | PRI | NULL                | auto_increment                |
| name          | varchar(20)      | NO   |     | NULL                |                               |
| created_at    | timestamp        | NO   |     | current_timestamp() |                               |
| updated_at    | timestamp        | NO   |     | current_timestamp() | on update current_timestamp() |
+---------------+------------------+------+-----+---------------------+-------------------------------+
4 rows in set (0.014 sec)


MariaDB [db_lesson]> ALTER TABLE people
    -> ADD COLUMN department_id INT UNSIGNED NULL AFTER email;
Query OK, 0 rows affected (0.036 sec)
Records: 0  Duplicates: 0  Warnings: 0

MariaDB [db_lesson]> DESC people;
+---------------+---------------------+------+-----+---------------------+-------------------------------+
| Field         | Type                | Null | Key | Default             | Extra                         |
+---------------+---------------------+------+-----+---------------------+-------------------------------+
| person_id     | int(10) unsigned    | NO   | PRI | NULL                | auto_increment                |
| name          | varchar(20)         | NO   |     | NULL                |                               |
| email         | varchar(255)        | YES  | UNI | NULL                |                               |
| department_id | int(10) unsigned    | YES  |     | NULL                |                               |
| age           | tinyint(3) unsigned | YES  |     | NULL                |                               |
| gender        | tinyint(4)          | YES  |     | NULL                |                               |
| created_at    | timestamp           | NO   |     | current_timestamp() |                               |
| updated_at    | timestamp           | NO   |     | current_timestamp() | on update current_timestamp() |
+---------------+---------------------+------+-----+---------------------+-------------------------------+
8 rows in set (0.014 sec)

MariaDB [db_lesson]> INSERT INTO departments (name) VALUES
    -> ('営業'),
    -> ('開発'),
    -> ('経理'),
    -> ('人事'),
    -> ('情報システム');
Query OK, 5 rows affected (0.027 sec)
Records: 5  Duplicates: 0  Warnings: 0

MariaDB [db_lesson]> SELECT * FROM departments;
+---------------+--------------+---------------------+---------------------+
| department_id | name         | created_at          | updated_at          |
+---------------+--------------+---------------------+---------------------+
|             1 | 営業         | 2025-09-07 13:21:32 | 2025-09-07 13:21:32 |
|             2 | 開発         | 2025-09-07 13:21:32 | 2025-09-07 13:21:32 |
|             3 | 経理         | 2025-09-07 13:21:32 | 2025-09-07 13:21:32 |
|             4 | 人事         | 2025-09-07 13:21:32 | 2025-09-07 13:21:32 |
|             5 | 情報システム | 2025-09-07 13:21:32 | 2025-09-07 13:21:32 |
+---------------+--------------+---------------------+---------------------+
5 rows in set (0.000 sec)

MariaDB [db_lesson]> INSERT INTO people (name, email, department_id, age, gender)
    -> VALUES
    -> ('佐藤 太郎',   'taro.sato@example.com',     1, 29, 1),  -- 営業
    -> ('鈴木 花子',   'hanako.suzuki@example.com', 1, 26, 2),  -- 営業
    -> ('高橋 健',     'ken.takahashi@example.com', 1, 35, 1),  -- 営業
    -> ('田中 直樹',   'naoki.tanaka@example.com',  2, 31, 1),  -- 開発
    -> ('伊藤 美咲',   'misaki.ito@example.com',    2, 27, 2),  -- 開発
    -> ('渡辺 真',     'makoto.watanabe@example.com',2, 24, 1), -- 開発
    -> ('山本 彩',     'aya.yamamoto@example.com',  2, 28, 2),  -- 開発
    -> ('中村 絵里',   'eri.nakamura@example.com',  3, 33, 2),  -- 経理
    -> ('小林 大輝',   'daiki.kobayashi@example.com',4, 41, 1), -- 人事
    -> ('加藤 祐介',   'yusuke.kato@example.com',   5, 38, 1);  -- 情報システム
Query OK, 10 rows affected (0.008 sec)
Records: 10  Duplicates: 0  Warnings: 0

MariaDB [db_lesson]> SELECT MIN(person_id), MAX(person_id) FROM people;-- まず person_id の範囲を確認
+----------------+----------------+
| MIN(person_id) | MAX(person_id) |
+----------------+----------------+
|              1 |             16 |
+----------------+----------------+
1 row in set (0.000 sec)

MariaDB [db_lesson]> INSERT INTO reports (person_id, content)-- 例として person_id 1～10 が今回追加分と想定
    -> VALUES
    -> (1,  '新規顧客へ提案書を作成し、初回打合せを調整した。'),
    -> (2,  '既存顧客のフォローコールを実施し、追加要望をヒアリング。'),
    -> (3,  '展示会準備のための販促資料を更新して印刷手配を完了。'),
    -> (4,  'API改善のコードレビューを実施し、CIの警告を解消した。'),
    -> (5,  'フロントの不具合再現と修正、E2Eテストの追加を実施。'),
    -> (6,  '新機能のDB設計のドラフトを作成し、チームで合意形成。'),
    -> (7,  'パフォーマンス計測を行い、N+1クエリの箇所を最適化。'),
    -> (8,  '月次決算の仕訳を確認し、差異の要因分析をまとめた。'),
    -> (9,  '面接の同席と評価表の作成、採用要件の見直しを提案。'),
    -> (10, '社内ネットワークの障害対応と監視ルールの更新を実施。');
Query OK, 10 rows affected (0.025 sec)
Records: 10  Duplicates: 0  Warnings: 0

MariaDB [db_lesson]> UPDATE people
    -> SET department_id = 1   -- 例：営業(1)にまとめて割当
    -> WHERE department_id IS NULL;
Query OK, 5 rows affected (0.007 sec)
Rows matched: 5  Changed: 5  Warnings: 0

MariaDB [db_lesson]> SELECT * FROM people;
+-----------+----------------+------------------------------+---------------+------+--------+---------------------+---------------------+
| person_id | name           | email                        | department_id | age  | gender | created_at          | updated_at          |
+-----------+----------------+------------------------------+---------------+------+--------+---------------------+---------------------+
|         1 | 鈴木たかし     | suzuki@beyond-works.co.jp    |             1 |   20 |      1 | 2025-09-04 20:50:20 | 2025-09-07 13:35:57 |
|         2 | 田中ゆうこ     | tanaka@beyond-works.co.jp    |             1 |   25 |      2 | 2025-09-04 20:54:34 | 2025-09-07 13:35:57 |
|         3 | 福田だいすけ   | fukuda@beyond-works.co.jp    |             1 |   42 |      1 | 2025-09-04 20:54:34 | 2025-09-07 13:35:57 |
|         4 | 豊島はなこ     | toyoshima@beyond-works.co.jp |             1 |   34 |      2 | 2025-09-04 20:54:34 | 2025-09-07 13:35:57 |
|         6 | 不思議沢みちこ | NULL                         |             1 | NULL |   NULL | 2025-09-04 20:54:34 | 2025-09-07 13:35:57 |
|         7 | 佐藤 太郎      | taro.sato@example.com        |             1 |   29 |      1 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|         8 | 鈴木 花子      | hanako.suzuki@example.com    |             1 |   26 |      2 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|         9 | 高橋 健        | ken.takahashi@example.com    |             1 |   35 |      1 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|        10 | 田中 直樹      | naoki.tanaka@example.com     |             2 |   31 |      1 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|        11 | 伊藤 美咲      | misaki.ito@example.com       |             2 |   27 |      2 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|        12 | 渡辺 真        | makoto.watanabe@example.com  |             2 |   24 |      1 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|        13 | 山本 彩        | aya.yamamoto@example.com     |             2 |   28 |      2 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|        14 | 中村 絵里      | eri.nakamura@example.com     |             3 |   33 |      2 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|        15 | 小林 大輝      | daiki.kobayashi@example.com  |             4 |   41 |      1 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|        16 | 加藤 祐介      | yusuke.kato@example.com      |             5 |   38 |      1 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
+-----------+----------------+------------------------------+---------------+------+--------+---------------------+---------------------+
15 rows in set (0.000 sec)

MariaDB [db_lesson]> SELECT name, age
    -> FROM people
    -> WHERE gender = 1
    -> ORDER BY age DESC;
+--------------+------+
| name         | age  |
+--------------+------+
| 福田だいすけ |   42 |
| 小林 大輝    |   41 |
| 加藤 祐介    |   38 |
| 高橋 健      |   35 |
| 田中 直樹    |   31 |
| 佐藤 太郎    |   29 |
| 渡辺 真      |   24 |
| 鈴木たかし   |   20 |
+--------------+------+
8 rows in set (0.000 sec)

peopleテーブルからdepartment_id カラムの値が 1 のレコードだけを条件にして抽出。
抽出したレコードのname,email,ageカラムだけを表示する。
抽出したレコードをcreated_at カラムの値の昇順で並べ替えする。

MariaDB [db_lesson]> SELECT name
    -> FROM people
    -> WHERE (gender = 2 AND age BETWEEN 20 AND 29)
    -> OR (gender = 1 AND age BETWEEN 40 AND 49);
+--------------+
| name         |
+--------------+
| 田中ゆうこ   |
| 福田だいすけ |
| 鈴木 花子    |
| 伊藤 美咲    |
| 山本 彩      |
| 小林 大輝    |
+--------------+
6 rows in set (0.000 sec)

MariaDB [db_lesson]> SELECT p.*
    -> FROM people AS p
    -> JOIN departments AS d
    -> ON p.department_id = d.department_id
    -> WHERE d.name = '営業'
    -> ORDER BY p.age ASC;
+-----------+----------------+------------------------------+---------------+------+--------+---------------------+---------------------+
| person_id | name           | email                        | department_id | age  | gender | created_at          | updated_at          |
+-----------+----------------+------------------------------+---------------+------+--------+---------------------+---------------------+
|         6 | 不思議沢みちこ | NULL                         |             1 | NULL |   NULL | 2025-09-04 20:54:34 | 2025-09-07 13:35:57 |
|         1 | 鈴木たかし     | suzuki@beyond-works.co.jp    |             1 |   20 |      1 | 2025-09-04 20:50:20 | 2025-09-07 13:35:57 |
|         2 | 田中ゆうこ     | tanaka@beyond-works.co.jp    |             1 |   25 |      2 | 2025-09-04 20:54:34 | 2025-09-07 13:35:57 |
|         8 | 鈴木 花子      | hanako.suzuki@example.com    |             1 |   26 |      2 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|         7 | 佐藤 太郎      | taro.sato@example.com        |             1 |   29 |      1 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|         4 | 豊島はなこ     | toyoshima@beyond-works.co.jp |             1 |   34 |      2 | 2025-09-04 20:54:34 | 2025-09-07 13:35:57 |
|         9 | 高橋 健        | ken.takahashi@example.com    |             1 |   35 |      1 | 2025-09-07 13:24:16 | 2025-09-07 13:24:16 |
|         3 | 福田だいすけ   | fukuda@beyond-works.co.jp    |             1 |   42 |      1 | 2025-09-04 20:54:34 | 2025-09-07 13:35:57 |
+-----------+----------------+------------------------------+---------------+------+--------+---------------------+---------------------+
8 rows in set (0.001 sec)

MariaDB [db_lesson]> SELECT AVG(p.age) AS average_age
    -> FROM people AS p
    -> JOIN departments AS d
    -> ON p.department_id = d.department_id
    -> WHERE d.name = '開発'
    -> AND p.gender = 2;
+-------------+
| average_age |
+-------------+
|     27.5000 |
+-------------+
1 row in set (0.000 sec)


MariaDB [db_lesson]> SELECT
    -> p.name AS person_name,
    -> d.name AS department_name,
    -> r.content AS report_content
    -> FROM reports AS r
    -> JOIN people AS p
    -> ON r.person_id = p.person_id
    -> JOIN departments AS d
    -> ON p.department_id = d.department_id;
+----------------+-----------------+----------------------------------------------------------+
| person_name    | department_name | report_content                                           |
+----------------+-----------------+----------------------------------------------------------+
| 鈴木たかし     | 営業            | 営業訪問3件、契約1件成立                                 |
| 鈴木たかし     | 営業            | 資料作成と顧客対応                                       |
| 田中ゆうこ     | 営業            | 新規顧客との打ち合わせを実施                             |
| 田中ゆうこ     | 営業            | 社内会議にて提案内容を説明                               |
| 福田だいすけ   | 営業            | テスト環境構築を完了                                     |
| 福田だいすけ   | 営業            | 不具合修正とリリース準備                                 |
| 福田だいすけ   | 営業            | 新機能の仕様検討ミーティング                             |
| 豊島はなこ     | 営業            | 新人教育とマニュアル作成                                 |
| 豊島はなこ     | 営業            | 顧客問い合わせ対応                                       |
| 不思議沢みちこ | 営業            | 存在しないユーザーのレポート                             |
| 鈴木たかし     | 営業            | 新規顧客へ提案書を作成し、初回打合せを調整した。         |
| 田中ゆうこ     | 営業            | 既存顧客のフォローコールを実施し、追加要望をヒアリング。 |
| 福田だいすけ   | 営業            | 展示会準備のための販促資料を更新して印刷手配を完了。     |
| 豊島はなこ     | 営業            | API改善のコードレビューを実施し、CIの警告を解消した。    |
| 不思議沢みちこ | 営業            | 新機能のDB設計のドラフトを作成し、チームで合意形成。     |
| 佐藤 太郎      | 営業            | パフォーマンス計測を行い、N+1クエリの箇所を最適化。      |
| 鈴木 花子      | 営業            | 月次決算の仕訳を確認し、差異の要因分析をまとめた。       |
| 高橋 健        | 営業            | 面接の同席と評価表の作成、採用要件の見直しを提案。       |
| 田中 直樹      | 開発            | 社内ネットワークの障害対応と監視ルールの更新を実施。     |
+----------------+-----------------+----------------------------------------------------------+
19 rows in set (0.001 sec)


MariaDB [db_lesson]> SELECT p.name
    -> FROM people AS p
    -> LEFT JOIN reports AS r
    -> ON r.person_id = p.person_id
    -> WHERE r.report_id IS NULL;
+-----------+
| name      |
+-----------+
| 伊藤 美咲 |
| 渡辺 真   |
| 山本 彩   |
| 中村 絵里 |
| 小林 大輝 |
| 加藤 祐介 |
+-----------+
6 rows in set (0.000 sec)