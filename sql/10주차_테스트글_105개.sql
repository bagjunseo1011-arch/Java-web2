-- [10주차] 페이징 · 검색 실습용 테스트 글 105개 (관리자 이름으로)
-- 8번째 글마다 "스프링 스터디 모집" (검색 실습용, 13개)
-- 제공 SQL 파일이 없어서 PDF 설명대로 직접 작성 (MySQL 8 재귀 CTE)

INSERT INTO posts (title, content, member_id, created_at, view_count)
WITH RECURSIVE seq (n) AS (
    SELECT 1 UNION ALL SELECT n + 1 FROM seq WHERE n < 105
)
SELECT IF(n % 8 = 0, CONCAT('스프링 스터디 모집 ', n), CONCAT('테스트 글 ', n)),
       CONCAT('테스트 글 ', n, ' 의 내용입니다.'),
       (SELECT id FROM member WHERE username = 'admin'),
       NOW(),
       0
FROM seq;

-- 확인
SELECT COUNT(*) AS 전체글, SUM(title LIKE '%스터디%') AS 스터디글 FROM posts;
