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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(30) NOT NULL,
    star_id integer NOT NULL,
    diameter_in_km integer,
    orbital_period_in_days numeric,
    distance_from_star_in_km bigint,
    composition text,
    is_potentially_hazardous boolean,
    has_been_visited boolean,
    description text
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    galaxy_type character varying(50),
    number_of_stars bigint,
    has_black_hole boolean,
    is_visible_to_naked_eye boolean,
    distance_from_earth numeric,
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
    name character varying(30) NOT NULL,
    diameter_in_km integer,
    orbital_period_in_days numeric,
    distance_from_planet_in_km integer,
    surface_temperature_celsius integer,
    has_atmosphere boolean,
    is_spherical boolean,
    description text,
    planet_id integer NOT NULL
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
    name character varying(30) NOT NULL,
    age integer,
    is_habitable boolean,
    planet_type text,
    diameter_in_km integer,
    mass_in_earth_masses numeric,
    number_of_moons integer,
    orbital_period_in_days numeric,
    has_atmosphere boolean,
    description text,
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
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer,
    galaxy_id integer NOT NULL,
    star_type character varying(50),
    mass_in_solar_masses numeric,
    temperature_in_kelvin integer,
    is_visible_from_earth boolean,
    has_planets boolean,
    description text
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 1, 940, 1680, 414000000, 'Rocky and icy', false, true, 'Largest asteroid in belt');
INSERT INTO public.asteroid VALUES (2, 'Vesta', 1, 525, 1680, 353000000, 'Rocky', false, true, 'Brightest asteroid');
INSERT INTO public.asteroid VALUES (3, 'Pallas', 1, 512, 1686, 414000000, 'Rocky', false, false, 'Third largest asteroid');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13600, 'Spiral', 250000000000, true, true, 0.0, 'Our home galaxy');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 'Spiral', 1000000000000, true, true, 2.537, 'Nearest major galaxy');
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 'Spiral', 40000000000, true, true, 2.73, 'Small spiral galaxy');
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 13000, 'Irregular', 3000000000, false, true, 0.163, 'Satellite galaxy');
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 13000, 'Irregular', 700000000, false, true, 0.2, 'Small satellite galaxy');
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 13250, 'Spiral', 80000000000, true, false, 29.35, 'Hat-shapped galaxy');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (4, 'Moon', 3474, 27.3, 384400, -53, false, true, 'Earth natural satellite', 3);
INSERT INTO public.moon VALUES (5, 'Phobos', 22, 0.32, 9376, -40, false, false, 'Mars moon', 4);
INSERT INTO public.moon VALUES (6, 'Deimos', 12, 1.26, 23463, -40, false, false, 'Small Mars moon', 4);
INSERT INTO public.moon VALUES (7, 'Io', 3643, 1.77, 421700, -143, true, true, 'Volcanic moon', 5);
INSERT INTO public.moon VALUES (8, 'Europa', 3122, 3.55, 671034, -160, true, true, 'Ocean under ice', 5);
INSERT INTO public.moon VALUES (9, 'Ganymede', 5268, 7.15, 1070412, -163, true, true, 'Largest moon', 5);
INSERT INTO public.moon VALUES (10, 'Callisto', 4821, 16.69, 1882709, -139, false, true, 'Cratered moon', 5);
INSERT INTO public.moon VALUES (11, 'Titan', 5150, 15.95, 1221870, -179, true, true, 'Dense atmosphere', 6);
INSERT INTO public.moon VALUES (12, 'Rhea', 1527, 4.52, 527108, -174, false, true, 'Icy moon', 6);
INSERT INTO public.moon VALUES (13, 'Iapetus', 1469, 79.33, 3560396, -143, false, true, 'Two distinct faces', 6);
INSERT INTO public.moon VALUES (14, 'Dione', 1123, 2.74, 377396, -186, false, true, 'Bright surface', 6);
INSERT INTO public.moon VALUES (15, 'Tethys', 1062, 1.89, 294619, -187, false, true, 'Giant crater', 6);
INSERT INTO public.moon VALUES (16, 'Enceladus', 504, 1.37, 237948, -201, true, true, 'Ice geysers', 6);
INSERT INTO public.moon VALUES (17, 'Mimas', 396, 0.94, 185539, -200, false, true, 'Death Star moon', 6);
INSERT INTO public.moon VALUES (18, 'Hyperrion', 270, 21.28, 1481009, -180, false, false, 'Irregular shape', 6);
INSERT INTO public.moon VALUES (19, 'Titania', 1578, 8.71, 435910, -213, false, true, 'Uranus moon', 7);
INSERT INTO public.moon VALUES (20, 'Oberon', 1578, 13.46, 435910, -198, false, true, 'Dark moon', 7);
INSERT INTO public.moon VALUES (21, 'Miranda', 472, 1.42, 129390, -213, false, true, 'Chaotic surface', 7);
INSERT INTO public.moon VALUES (22, 'TRiton', 2707, 5.88, 354759, -235, true, true, 'Retrograde orbit', 8);
INSERT INTO public.moon VALUES (23, 'Nereid', 340, 360.14, 5513818, -223, false, false, 'Very elliptical orbit', 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', NULL, false, 'Rocky', 4879, 0.055, 0, 88, false, 'Closest planet to sun', 1);
INSERT INTO public.planet VALUES (2, 'Venus', NULL, false, 'Rocky', 12104, 0.815, 0, 225, true, 'Hottes planet', 1);
INSERT INTO public.planet VALUES (3, 'Earth', NULL, true, 'Rocky', 12742, 1.0, 1, 365, true, 'Our home planet', 1);
INSERT INTO public.planet VALUES (4, 'Mars', NULL, false, 'Rocky', 6779, 0.107, 2, 687, true, 'The red planet', 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', NULL, false, 'Gas giant', 139820, 317.8, 79, 433, true, 'Largest planet', 1);
INSERT INTO public.planet VALUES (6, 'Saturn', NULL, false, 'Gas giant', 116460, 95.2, 82, 10769, true, 'Planet with rings', 1);
INSERT INTO public.planet VALUES (7, 'Uranus', NULL, false, 'Ice giant', 50724, 14.5, 27, 30687, true, 'Ice giant planet', 1);
INSERT INTO public.planet VALUES (8, 'Neptune', NULL, false, 'Ice giant', 49244, 17.1, 14, 60190, true, 'Farthest planet', 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', NULL, true, 'Rocky', 12000, 1.17, 0, 11.2, true, 'Potentially habitable exoplanet', 3);
INSERT INTO public.planet VALUES (10, 'Proxima c', NULL, false, 'Gas giant', 45000, 7.0, 0, 1928, true, 'Super-Earth', 3);
INSERT INTO public.planet VALUES (11, 'Kepler-452b', NULL, true, 'Rocky', 19000, 5.0, 0, 385, true, 'Earth cousin', 3);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1e', NULL, true, 'Rocky', 11000, 0.62, 0, 6.1, true, 'In habitable zone', 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 1, 'Yellow dwarf', 1.0, 5778, true, true, 'Our Star');
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 4850, 1, 'Red dwarf', 0.12, 3042, false, true, 'Closest star to Sun');
INSERT INTO public.star VALUES (4, 'Sirus', 242, 1, 'White dwarf', 2.02, 9940, true, false, 'Brightest star in night sky');
INSERT INTO public.star VALUES (5, 'Betelgeuse', 10, 1, 'Red supergiant', 18.0, 3500, true, false, 'Giant star');
INSERT INTO public.star VALUES (6, 'Rigel', 8, 1, 'Blue supergiant', 21.0, 11000, true, false, 'Very luminous star');
INSERT INTO public.star VALUES (7, 'Vega', 455, 1, 'White dwarf', 2.1, 9602, true, false, 'Star in Lyra constellation');


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 23, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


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
-- Name: asteroid asteroid_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

