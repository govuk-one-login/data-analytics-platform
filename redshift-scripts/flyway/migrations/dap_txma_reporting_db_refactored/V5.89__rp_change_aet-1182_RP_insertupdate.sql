--MOD - DIO PCF

INSERT INTO conformed_refactored.REF_RELYING_PARTIES_refactored
(CLIENT_ID,CLIENT_NAME,DISPLAY_NAME
,department_name,agency_name) 
SELECT '6q0dyEjOHARN0CthHGKZYcZlgIU','DIO PCF'
       ,'MOD - DIO PCF'
       ,'MOD'
       ,'MOD'
WHERE NOT EXISTS (
    SELECT 1
    FROM conformed_refactored.REF_RELYING_PARTIES_refactored
    WHERE client_id = '6q0dyEjOHARN0CthHGKZYcZlgIU');


UPDATE conformed_refactored.dim_relying_party_refactored
SET relying_party_name = 'DIO PCF',
    display_name      = 'MOD - DIO PCF',
    department_name   = 'MOD',
    agency_name       = 'MOD'
WHERE client_id = '6q0dyEjOHARN0CthHGKZYcZlgIU';