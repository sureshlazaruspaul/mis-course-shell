-- CREATE TABLE suspect AS (optional)
SELECT 
    -- retain relevant fields
    a.* , b.* 
FROM 
    -- proper use of MERGE
    person_details a LEFT JOIN law_details b
ON a.sno = b.sno 
WHERE 
    -- STRATEGY I: FULL NAME search
    -- full name 'James Colby Baylor': check
    -- note: only works with LEFT JOIN (or FULL JOIN) 
    --       as the merging strategy
    a.full_name = 'James Colby Baylor' OR 
    -- STRATEGY II: CLUES & CONDITIONALS search
    (
        -- initials 'JCB': check
        a.full_name GLOB 'J* C* B*' AND (
            -- bar exam FAILED: check
            b.bar_exam_status = 'Fail' OR 
            -- job status FIRED: check
            b.fired_from_job = 'YES'
        )
    )
;
