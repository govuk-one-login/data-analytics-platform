UPDATE "conformed_refactored"."ref_relying_parties_refactored"
SET client_id='gKJ2YINNmukQJV3C00-vXvZiAwM'
WHERE client_id='gFkNSt7Cgesc2Y7qmjCBEKmIyJg';


INSERT INTO conformed_refactored.REF_RELYING_PARTIES_refactored
(CLIENT_ID,CLIENT_NAME,DISPLAY_NAME
,department_name,agency_name) 
SELECT 'gKJ2YINNmukQJV3C00-vXvZiAwM'
       ,'Apply for Armed Forces Compensation or a War Pension'
       ,'MOD - Apply for Armed Forces Compensation or a War Pension'
       ,'MOD'
       ,'MOD'
WHERE NOT EXISTS (
    SELECT 1
    FROM conformed_refactored.REF_RELYING_PARTIES_refactored
    WHERE client_id = 'gKJ2YINNmukQJV3C00-vXvZiAwM');

UPDATE conformed_refactored.dim_relying_party_refactored
SET relying_party_name = 'Apply for Armed Forces Compensation or a War Pension',
    display_name      = 'MOD - Apply for Armed Forces Compensation or a War Pension',
    department_name   = 'MOD',
    agency_name       = 'MOD'
WHERE client_id = 'gKJ2YINNmukQJV3C00-vXvZiAwM';