-- Client request (Dec 2026): remove the two support-page links from the footer "Support" column
-- and point the LinkedIn link to the TechSalem company page. These footer fields are not editable
-- in the admin panel, so the published 'site' documents are updated here (both languages).

UPDATE "content_documents"
SET "data" = jsonb_set(
      "data" #- '{footer,support,links,supportPage1}' #- '{footer,support,links,supportPage2}',
      '{footer,connect,links,linkedin,href}',
      '"https://www.linkedin.com/in/techsalem-ab-779078455"'),
    "updated_at" = CURRENT_TIMESTAMP
WHERE "key" = 'site'
  AND "data" #> '{footer,connect,links,linkedin}' IS NOT NULL;
