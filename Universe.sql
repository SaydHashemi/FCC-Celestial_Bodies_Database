--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100),
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    radius numeric
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100),
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    radius numeric,
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100),
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    radius numeric,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100),
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth integer,
    radius numeric,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: table_5; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.table_5 (
    name character varying(100),
    description2 text NOT NULL,
    has_life2 boolean NOT NULL,
    is_spherical2 boolean NOT NULL,
    age_in_millions_of_years2 integer,
    distance_from_earth2 integer,
    radius2 numeric,
    planet_id2 integer,
    table_5_id integer NOT NULL
);


ALTER TABLE public.table_5 OWNER TO freecodecamp;

--
-- Name: table_5_table_5_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.table_5_table_5_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.table_5_table_5_id_seq OWNER TO freecodecamp;

--
-- Name: table_5_table_5_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.table_5_table_5_id_seq OWNED BY public.table_5.table_5_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: table_5 table_5_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.table_5 ALTER COLUMN table_5_id SET DEFAULT nextval('public.table_5_table_5_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'galaxy1', 'first galaxy', false, true, 100, 100, 100);
INSERT INTO public.galaxy VALUES (2, 'galaxy2', 'second galaxy', false, true, 200, 200, 200);
INSERT INTO public.galaxy VALUES (3, 'galaxy3', 'third galaxy', false, true, 300, 300, 300);
INSERT INTO public.galaxy VALUES (4, 'galaxy4', 'fourth galaxy', false, true, 400, 400, 400);
INSERT INTO public.galaxy VALUES (5, 'galaxy5', 'fifth galaxy', false, true, 500, 500, 500);
INSERT INTO public.galaxy VALUES (6, 'galaxy6', 'sixth galaxy', false, true, 600, 600, 600);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'moon1', 'first moon', false, true, 100, 100, 100, 1);
INSERT INTO public.moon VALUES (3, 'moon2', 'second moon', false, true, 200, 200, 200, 1);
INSERT INTO public.moon VALUES (4, 'moon3', 'third moon', false, true, 300, 300, 300, 1);
INSERT INTO public.moon VALUES (5, 'moon4', 'fourth moon', false, true, 400, 400, 400, 1);
INSERT INTO public.moon VALUES (6, 'moon5', 'fifth moon', false, true, 500, 500, 500, 1);
INSERT INTO public.moon VALUES (7, 'moon6', 'sixth moon', false, true, 600, 600, 600, 1);
INSERT INTO public.moon VALUES (8, 'moon7', 'seventh moon', false, true, 700, 700, 700, 1);
INSERT INTO public.moon VALUES (9, 'moon8', 'eight moon', false, true, 800, 800, 800, 1);
INSERT INTO public.moon VALUES (10, 'moon9', 'ninth moon', false, true, 900, 900, 900, 1);
INSERT INTO public.moon VALUES (11, 'moon10', 'tenth moon', false, true, 1000, 1000, 1000, 2);
INSERT INTO public.moon VALUES (12, 'moon11', 'eleventh moon', false, true, 1100, 1100, 1100, 2);
INSERT INTO public.moon VALUES (13, 'moon12', 'twelfth moon', false, true, 1200, 1200, 1200, 2);
INSERT INTO public.moon VALUES (14, 'moon13', 'thirteenth moon', false, true, 1300, 1300, 1300, 2);
INSERT INTO public.moon VALUES (15, 'moon14', 'fourteenth moon', false, true, 1400, 1400, 1400, 2);
INSERT INTO public.moon VALUES (16, 'moon15', 'fifteenth moon', false, true, 1500, 1500, 1500, 2);
INSERT INTO public.moon VALUES (17, 'moon16', 'sixteenth moon', false, true, 1600, 1600, 1600, 2);
INSERT INTO public.moon VALUES (18, 'moon17', 'seventeenth moon', false, true, 1700, 1700, 1700, 2);
INSERT INTO public.moon VALUES (19, 'moon18', 'eighteenth moon', false, true, 1800, 1800, 1800, 2);
INSERT INTO public.moon VALUES (20, 'moon19', 'nineteenth moon', false, true, 1900, 1900, 1900, 2);
INSERT INTO public.moon VALUES (21, 'moon20', 'twentieth moon', false, true, 2000, 2000, 2000, 2);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (12, 'planet12', 'twelfth planet', false, true, 1200, 1200, 1200, 1);
INSERT INTO public.planet VALUES (1, 'planet1', 'first planet', false, true, 100, 100, 100, 1);
INSERT INTO public.planet VALUES (2, 'planet2', 'second planet', false, true, 200, 200, 200, 1);
INSERT INTO public.planet VALUES (3, 'planet3', 'third planet', false, true, 300, 300, 300, 1);
INSERT INTO public.planet VALUES (4, 'planet4', 'fourth planet', false, true, 400, 400, 400, 1);
INSERT INTO public.planet VALUES (5, 'planet5', 'fifth planet', false, true, 500, 500, 500, 1);
INSERT INTO public.planet VALUES (6, 'planet6', 'sixth planet', false, true, 600, 600, 600, 1);
INSERT INTO public.planet VALUES (7, 'planet7', 'seventh planet', false, true, 700, 700, 700, 1);
INSERT INTO public.planet VALUES (8, 'planet8', 'eight planet', false, true, 800, 800, 800, 1);
INSERT INTO public.planet VALUES (9, 'planet9', 'ninth planet', false, true, 900, 900, 900, 1);
INSERT INTO public.planet VALUES (10, 'planet10', 'tenth planet', false, true, 1000, 1000, 1000, 1);
INSERT INTO public.planet VALUES (11, 'planet11', 'eleventh planet', false, true, 1100, 1100, 1100, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'star1', 'first star', false, true, 100, 100, 100, 1);
INSERT INTO public.star VALUES (2, 'star2', 'second star', false, true, 200, 200, 200, 2);
INSERT INTO public.star VALUES (3, 'star3', 'third star', false, true, 300, 300, 300, 3);
INSERT INTO public.star VALUES (4, 'star4', 'fourth star', false, true, 400, 400, 400, 4);
INSERT INTO public.star VALUES (5, 'star5', 'fifth star', false, true, 500, 500, 500, 5);
INSERT INTO public.star VALUES (6, 'star6', 'sixth star', false, true, 600, 600, 600, 6);


--
-- Data for Name: table_5; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.table_5 VALUES ('moon1', 'first moon', false, true, 100, 100, 100, 1, 1);
INSERT INTO public.table_5 VALUES ('moon2', 'second moon', false, true, 200, 200, 200, 1, 2);
INSERT INTO public.table_5 VALUES ('moon3', 'third moon', false, true, 300, 300, 300, 1, 3);
INSERT INTO public.table_5 VALUES ('moon4', 'fourth moon', false, true, 400, 400, 400, 1, 4);
INSERT INTO public.table_5 VALUES ('moon5', 'fifth moon', false, true, 500, 500, 500, 1, 5);
INSERT INTO public.table_5 VALUES ('moon6', 'sixth moon', false, true, 600, 600, 600, 1, 6);
INSERT INTO public.table_5 VALUES ('moon7', 'seventh moon', false, true, 700, 700, 700, 1, 7);
INSERT INTO public.table_5 VALUES ('moon8', 'eight moon', false, true, 800, 800, 800, 1, 8);
INSERT INTO public.table_5 VALUES ('moon9', 'ninth moon', false, true, 900, 900, 900, 1, 9);
INSERT INTO public.table_5 VALUES ('moon10', 'tenth moon', false, true, 1000, 1000, 1000, 2, 10);
INSERT INTO public.table_5 VALUES ('moon11', 'eleventh moon', false, true, 1100, 1100, 1100, 2, 11);
INSERT INTO public.table_5 VALUES ('moon12', 'twelfth moon', false, true, 1200, 1200, 1200, 2, 12);
INSERT INTO public.table_5 VALUES ('moon13', 'thirteenth moon', false, true, 1300, 1300, 1300, 2, 13);
INSERT INTO public.table_5 VALUES ('moon14', 'fourteenth moon', false, true, 1400, 1400, 1400, 2, 14);
INSERT INTO public.table_5 VALUES ('moon15', 'fifteenth moon', false, true, 1500, 1500, 1500, 2, 15);
INSERT INTO public.table_5 VALUES ('moon16', 'sixteenth moon', false, true, 1600, 1600, 1600, 2, 16);
INSERT INTO public.table_5 VALUES ('moon17', 'seventeenth moon', false, true, 1700, 1700, 1700, 2, 17);
INSERT INTO public.table_5 VALUES ('moon18', 'eighteenth moon', false, true, 1800, 1800, 1800, 2, 18);
INSERT INTO public.table_5 VALUES ('moon19', 'nineteenth moon', false, true, 1900, 1900, 1900, 2, 19);
INSERT INTO public.table_5 VALUES ('moon20', 'twentieth moon', false, true, 2000, 2000, 2000, 2, 20);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: table_5_table_5_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.table_5_table_5_id_seq', 20, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: table_5 table_5_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.table_5
    ADD CONSTRAINT table_5_name_key UNIQUE (name);


--
-- Name: table_5 table_5_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.table_5
    ADD CONSTRAINT table_5_pkey PRIMARY KEY (table_5_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

