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
-- Name: astronomer; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.astronomer (
    astronomer_id integer NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255),
    years_experience integer NOT NULL,
    bio text,
    active boolean DEFAULT true
);


ALTER TABLE public.astronomer OWNER TO freecodecamp;

--
-- Name: astronomer_astronomer_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.astronomer_astronomer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.astronomer_astronomer_id_seq OWNER TO freecodecamp;

--
-- Name: astronomer_astronomer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.astronomer_astronomer_id_seq OWNED BY public.astronomer.astronomer_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(255) NOT NULL,
    type character varying(100) NOT NULL,
    num_stars bigint,
    mass numeric(20,4),
    description text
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
    name character varying(255) NOT NULL,
    planet_id integer NOT NULL,
    radius_km numeric(10,3),
    tidally_locked boolean DEFAULT false NOT NULL,
    discovered_year integer,
    notes text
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
    name character varying(255) NOT NULL,
    star_id integer NOT NULL,
    mass numeric(12,6) NOT NULL,
    orbital_period_days integer NOT NULL,
    has_rings boolean DEFAULT false,
    atmosphere text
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
    name character varying(255) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(20) NOT NULL,
    luminosity numeric(12,6),
    age_million_years integer,
    is_variable boolean DEFAULT false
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
-- Name: astronomer astronomer_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomer ALTER COLUMN astronomer_id SET DEFAULT nextval('public.astronomer_astronomer_id_seq'::regclass);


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
-- Data for Name: astronomer; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.astronomer VALUES (1, 'Carl Sagan', 'carl@example.com', 25, 'Popularized astronomy', false);
INSERT INTO public.astronomer VALUES (2, 'Jocelyn Bell', 'jocelyn@example.com', 40, 'Discovered pulsars', true);
INSERT INTO public.astronomer VALUES (3, 'Mae Jemison', 'mae@example.com', 15, 'Engineer, astronaut, physician', true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 'Spiral', 100000000000, 1230000000000.0000, 'Nearest large spiral to the Milky Way');
INSERT INTO public.galaxy VALUES (2, 'Milky Way', 'Barred Spiral', 250000000000, 1500000000000.0000, 'Our home galaxy');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 40000000000, 520000000000.0000, 'Small spiral in Local Group');
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Unbarred Spiral', 80000000000, 900000000000.0000, 'Bright bulge and dust lane');
INSERT INTO public.galaxy VALUES (5, 'M87', 'Elliptical', 1000000000000, 65000000000000.0000, 'Massive elliptical with jet');
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Ring', 20000000000, 210000000000.0000, 'Ring galaxy from head-on collision');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 3, 1737.100, true, 1610, 'Earth''s moon');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 11.100, true, 1877, 'Mars inner moon');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 6.200, true, 1877, 'Mars outer moon');
INSERT INTO public.moon VALUES (4, 'Io', 5, 1821.600, false, 1610, 'Volcanically active');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 1560.800, true, 1610, 'Subsurface ocean');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 2634.100, false, 1610, 'Largest moon');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 2410.300, false, 1610, 'Heavily cratered');
INSERT INTO public.moon VALUES (8, 'Titan', 6, 2576.000, true, 1655, 'Thick atmosphere');
INSERT INTO public.moon VALUES (9, 'Rhea', 6, 763.800, true, 1672, 'Saturn moon');
INSERT INTO public.moon VALUES (10, 'Iapetus', 6, 734.500, true, 1671, 'Two-toned surface');
INSERT INTO public.moon VALUES (11, 'Proxima b I', 7, 1500.000, true, 2024, 'Possible captured moon');
INSERT INTO public.moon VALUES (12, 'Rigil-Moon-A', 8, 900.000, false, 2001, 'Large moon around Rigil b');
INSERT INTO public.moon VALUES (13, 'SiriusB-m1', 9, 300.000, true, 1999, 'Companion to Sirius b-1');
INSERT INTO public.moon VALUES (14, 'Vega I-a', 10, 450.000, true, 2005, 'Small rocky moon');
INSERT INTO public.moon VALUES (15, 'Andromeda Prime I', 11, 1000.000, true, 2010, 'Inner moon');
INSERT INTO public.moon VALUES (16, 'Andromeda Prime II', 11, 1200.000, false, 2012, 'Outer moon');
INSERT INTO public.moon VALUES (17, 'Cartwheel-1a', 12, 250.000, true, 1995, 'Many craters');
INSERT INTO public.moon VALUES (18, 'Cartwheel-1b', 12, 275.000, false, 1998, 'Icy composition');
INSERT INTO public.moon VALUES (19, 'SombreroAlpha-I', 13, 490.000, true, 2000, 'Notable albedo');
INSERT INTO public.moon VALUES (20, 'M87-World-m1', 14, 9000.000, false, 2018, 'Huge captured moon');
INSERT INTO public.moon VALUES (21, 'ExtraMoon-1', 5, 60.000, true, 2020, 'Small irregular moon');
INSERT INTO public.moon VALUES (22, 'ExtraMoon-2', 5, 45.000, true, 2021, 'Tiny fragment');
INSERT INTO public.moon VALUES (23, 'Saturnian-X', 6, 350.000, false, 1997, 'Distant moon');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 0.330000, 88, false, 'None');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 4.870000, 225, false, 'Thick CO2');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 5.972000, 365, false, 'N2-O2');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 0.642000, 687, false, 'CO2 thin');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 1898.000000, 4333, true, 'H-He');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 568.000000, 10759, true, 'H-He');
INSERT INTO public.planet VALUES (7, 'Proxima b', 2, 1.270000, 11, false, 'Unknown');
INSERT INTO public.planet VALUES (8, 'Rigil b', 3, 10.500000, 4000, false, 'Hydrogen-rich');
INSERT INTO public.planet VALUES (9, 'Sirius b-1', 5, 2.000000, 1200, false, 'None');
INSERT INTO public.planet VALUES (10, 'Vega I', 6, 7.300000, 2000, false, 'Thin H');
INSERT INTO public.planet VALUES (11, 'Andromeda Prime', 1, 50.000000, 8000, true, 'Exotic');
INSERT INTO public.planet VALUES (12, 'Cartwheel-1', 6, 0.900000, 400, false, 'Nitrogen-rich');
INSERT INTO public.planet VALUES (13, 'Sombrero Alpha', 4, 3.400000, 500, false, 'CO2');
INSERT INTO public.planet VALUES (14, 'M87-World', 5, 1500.000000, 100000, false, 'High gravity');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 2, 'G2V', 1.000000, 4600, false);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 2, 'M5.5V', 0.001500, 4500, true);
INSERT INTO public.star VALUES (3, 'Rigil Kentaurus A', 2, 'G2V', 1.519000, 6000, false);
INSERT INTO public.star VALUES (4, 'Alpha And', 1, 'B8IVpMnHg', 95.000000, 200, false);
INSERT INTO public.star VALUES (5, 'Sirius A', 2, 'A1V', 25.400000, 240, false);
INSERT INTO public.star VALUES (6, 'Vega', 1, 'A0V', 40.000000, 455, false);


--
-- Name: astronomer_astronomer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.astronomer_astronomer_id_seq', 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: astronomer astronomer_email_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomer
    ADD CONSTRAINT astronomer_email_key UNIQUE (email);


--
-- Name: astronomer astronomer_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomer
    ADD CONSTRAINT astronomer_name_key UNIQUE (name);


--
-- Name: astronomer astronomer_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.astronomer
    ADD CONSTRAINT astronomer_pkey PRIMARY KEY (astronomer_id);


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

