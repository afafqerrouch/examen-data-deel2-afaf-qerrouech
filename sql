-- Examen Data en backend, deel 2: praktijk
-- Naam: Afaf
-- Datum: Qerrouech
--
-- Hernoem dit bestand naar examen-data-deel2-voornaam-familienaam.sql
-- Schrijf onder elke vraag je query. Elke query eindigt met een puntkomma.
-- Uitvoeren in psql:  \i examen-data-deel2-voornaam-familienaam.sql

-- Deze regel zorgt dat je het bestand meerdere keren kan uitvoeren. Laat ze staan.
DROP TABLE IF EXISTS filmrecensie;

-- ============================================================
-- Deel A: Opvragen en groeperen
-- ============================================================

-- A1
SELECT
    title,
    length
FROM
    film
WHERE
    rating = 'PG-13'
    AND length >= 180
ORDER BY
    length DESC,
    title ASC;


-- A2
SELECT
    first_name,
    last_name,
    email
FROM
    customer
WHERE
    last_name ILIKE 'mc%'
ORDER BY
    last_name;

-- A3

SELECT rating,
       COUNT(*) AS aantal,
       ROUND(AVG(length), 1) AS gemiddelde_duur
FROM film
GROUP BY rating
ORDER BY aantal DESC;
-- A4
SELECT customer_id,
       COUNT(*) AS aantal_betalingen,
       SUM(amount) AS totaal_bedrag
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > 180
ORDER BY totaal_bedrag DESC;

-- ============================================================
-- Deel B: Joins en subqueries
-- ============================================================

-- B1
SELECT
    a.first_name,
    a.last_name
FROM
    actor a
    JOIN film_actor fa ON fa.actor_id = a.actor_id
    JOIN film f ON f.film_id = fa.film_id
WHERE
    f.title = 'ACADEMY DINOSAUR'
ORDER BY
    a.last_name;

-- B2


-- B3

-- B4
SELECT
    co.country,
    COUNT(*) AS aantal_klanten
FROM
    customer cu
    JOIN address a ON a.address_id = cu.address_id
    JOIN city ci ON ci.city_id = a.city_id
    JOIN country co ON co.country_id = ci.country_id
GROUP BY
    co.country_id,
    co.country
HAVING
    COUNT(*) >= 20
ORDER BY
    aantal_klanten DESC,
    co.country ASC;

-- B5

-- ============================================================
-- Deel C: Tabellen maken en gegevens wijzigen
-- ============================================================

-- C1
CREATE TABLE filmrecensie ();
-- C2
INSERT INTO filmrecencies () VALUES ()

-- C3

-- ============================================================
-- Deel D: Toelichting (schrijf je antwoorden als commentaar)
-- ============================================================

-- D1:
--

-- D2:
--


