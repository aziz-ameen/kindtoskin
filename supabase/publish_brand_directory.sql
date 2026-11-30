-- Public directory inclusion only, not scientific endorsement.
BEGIN;
UPDATE public.brands SET published=true WHERE slug IN ('avene','la-roche-posay','bioderma','curel','vanicream','cerave','cetaphil','eucerin','uriage','svr','a-derma','ducray','mustela','physiogel','sebamed','qv','aveeno','vichy','hada-labo','minon','ihada','freeplus','etude','illiyoon','aestura','purito','pyunkang-yul','bepanthen','simple','the-ordinary');
COMMIT;
SELECT count(*) AS published_brands FROM public.brands WHERE published=true;
