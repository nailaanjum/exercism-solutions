-- Schema: CREATE TABLE "twofer" ("input" TEXT, "response" TEXT);
-- Task: update the twofer table and set the response based on the input.

#1st method 
UPDATE "twofer"
SET response =
    CASE 
        WHEN input IS NULL OR input = '' 
        THEN 'One for you, one for me.'
        ELSE 'One for ' ||input|| ', one for me.'
    END;

#2nd method 
UPDATE "twofer"
SET response=
    concat('One for ', iif(input IS NULL OR input= '', 'you', input) , ', one for me.')