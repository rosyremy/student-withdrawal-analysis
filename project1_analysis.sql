SET search_path TO student_performance;
SELECT COUNT(*) FROM studentinfo;



-- 1. Overall withdrawal rate
SELECT ROUND(AVG(withdrawn) * 100, 1) AS withdrawal_rate
FROM studentinfo;


-- 2. regions above average
SELECT region,
       COUNT(*) AS students,
       ROUND(AVG(withdrawn) * 100, 1) AS withdrawal_rate
FROM studentinfo
GROUP BY region
HAVING AVG(withdrawn) >(SELECT AVG(withdrawn) AS withdrawal_rate
FROM studentinfo)
ORDER BY withdrawal_rate DESC;


-- 3. Withdrawal rate by course
SELECT code_module,
       COUNT(*) AS students,
       ROUND(AVG(withdrawn) * 100, 1) AS withdrawal_rate
FROM studentinfo
GROUP BY code_module
ORDER BY withdrawal_rate DESC;



-- update table
UPDATE studentregistration
SET unreg_period =
    CASE
        WHEN date_unregistration IS NULL THEN 'No date'
        WHEN date_unregistration < 0 THEN  'Before start'
        WHEN date_unregistration <= 30 THEN 'Days 0-30'
        WHEN date_unregistration <= 100 THEN 'Days 31-100'
        ELSE 'After day 100'
    END;


	


-- 4. When do students withdraw?
SELECT r.unreg_period,
       COUNT(*) AS students,
	   ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS percent
FROM studentinfo AS i
JOIN studentregistration AS r
  ON  i.code_module = r.code_module
  AND i.code_presentation = r.code_presentation
  AND i.id_student = r.id_student
WHERE i.final_result = 'Withdrawn'
GROUP BY r.unreg_period
ORDER BY students DESC;

-- 5. Does course load matter?
SELECT CASE
           WHEN studied_credits <= 60 THEN '60 or fewer'
           WHEN studied_credits <= 120 THEN '61-120'
           ELSE 'Over 120'
       END AS credit_group,
       COUNT(*) AS students,
       ROUND(AVG(CASE WHEN final_result = 'Withdrawn' THEN 1 ELSE 0 END) * 100, 1) AS withdrawal_rate
FROM studentinfo
GROUP BY credit_group
ORDER BY MIN(studied_credits);


-- 6. How active are students with each result?
SELECT i.final_result,
       COUNT(*) AS students,
       ROUND(AVG(COALESCE(v.active_days, 0)), 1) AS avg_active_days
FROM student_performance.studentinfo AS i
LEFT JOIN student_performance.vle_summary AS v
  ON  i.code_module = v.code_module
  AND i.code_presentation = v.code_presentation
  AND i.id_student = v.id_student
GROUP BY i.final_result
ORDER BY avg_active_days DESC;