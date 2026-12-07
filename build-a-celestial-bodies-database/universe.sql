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
    name character varying(100) NOT NULL,
    galaxy_type character varying(50) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth integer,
    mass_solar_masses numeric(18,2),
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer NOT NULL,
    orbital_period_days integer,
    distance_from_planet_km numeric(12,2),
    description text,
    is_tidally_locked boolean NOT NULL,
    has_atmosphere boolean NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon_mission (
    moon_mission_id integer NOT NULL,
    name character varying(100) NOT NULL,
    moon_id integer NOT NULL,
    launch_year integer NOT NULL,
    budget_millions numeric(10,2),
    notes text,
    is_crewed boolean NOT NULL,
    is_successful boolean NOT NULL
);


ALTER TABLE public.moon_mission OWNER TO freecodecamp;

--
-- Name: moon_mission_moon_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_mission_moon_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_mission_moon_mission_id_seq OWNER TO freecodecamp;

--
-- Name: moon_mission_moon_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_mission_moon_mission_id_seq OWNED BY public.moon_mission.moon_mission_id;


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
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    orbital_period_days integer NOT NULL,
    distance_from_star_au numeric(10,4),
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    temperature_kelvin integer,
    mass_solar numeric(10,3),
    description text,
    is_main_sequence boolean NOT NULL,
    has_planets boolean NOT NULL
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: moon_mission moon_mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_mission ALTER COLUMN moon_mission_id SET DEFAULT nextval('public.moon_mission_moon_mission_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 13600, 0, 1150000000000.00, 'Our home barred spiral galaxy.', true, false);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 10000, 2537000, 1500000000000.00, 'Nearest major spiral galaxy to the Milky Way.', false, false);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 12000, 2730000, 50000000000.00, 'Third-largest member of the Local Group.', false, false);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Elliptical', 13250, 29350000, 800000000000.00, 'Bright nucleus with a large central bulge.', false, true);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 400, 23160000, 160000000000.00, 'Grand-design spiral galaxy interacting with NGC 5195.', false, false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Elliptical', 13200, 53500000, 2400000000000.00, 'Supergiant elliptical galaxy with a supermassive black hole.', false, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (21, 'Moon', 39, 3474, 27, 384400.00, 'Earth natural satellite.', true, false);
INSERT INTO public.moon VALUES (22, 'Phobos', 40, 22, 1, 9376.00, 'Inner and larger moon of Mars.', true, false);
INSERT INTO public.moon VALUES (23, 'Deimos', 40, 12, 1, 23463.00, 'Outer and smaller moon of Mars.', true, false);
INSERT INTO public.moon VALUES (24, 'Io', 41, 3643, 2, 421700.00, 'Most volcanically active body in the Solar System.', true, true);
INSERT INTO public.moon VALUES (25, 'Europa', 41, 3122, 4, 671034.00, 'Icy crust concealing a subsurface ocean.', true, true);
INSERT INTO public.moon VALUES (26, 'Ganymede', 41, 5268, 7, 1070412.00, 'Largest moon in the Solar System.', true, true);
INSERT INTO public.moon VALUES (27, 'Callisto', 41, 4821, 17, 1882709.00, 'Heavily cratered ancient icy moon.', true, true);
INSERT INTO public.moon VALUES (28, 'Amalthea', 41, 167, 1, 181366.00, 'Irregular inner moon of Jupiter.', true, false);
INSERT INTO public.moon VALUES (29, 'Himalia', 41, 170, 251, 11460000.00, 'Largest irregular moon of Jupiter.', false, false);
INSERT INTO public.moon VALUES (30, 'Titan', 42, 5150, 16, 1221870.00, 'Dense nitrogen atmosphere and liquid methane lakes.', true, true);
INSERT INTO public.moon VALUES (31, 'Enceladus', 42, 504, 1, 237948.00, 'Water-ice geysers erupting from south polar terrain.', true, true);
INSERT INTO public.moon VALUES (32, 'Mimas', 42, 396, 1, 185539.00, 'Dominated by the large Herschel crater.', true, false);
INSERT INTO public.moon VALUES (33, 'Rhea', 42, 1528, 5, 527108.00, 'Second-largest moon of Saturn.', true, false);
INSERT INTO public.moon VALUES (34, 'Iapetus', 42, 1469, 79, 3560820.00, 'Two-tone coloration and equatorial ridge.', true, false);
INSERT INTO public.moon VALUES (35, 'Dione', 42, 1123, 3, 377396.00, 'Bright ice cliffs on trailing hemisphere.', true, false);
INSERT INTO public.moon VALUES (36, 'Tethys', 42, 1062, 2, 294619.00, 'Huge Odysseus impact crater and Ithaca Chasma.', true, false);
INSERT INTO public.moon VALUES (37, 'Miranda', 43, 472, 1, 129390.00, 'Extreme canyon and ridge terrain.', true, false);
INSERT INTO public.moon VALUES (38, 'Ariel', 43, 1158, 3, 190900.00, 'Brightest moon of Uranus.', true, false);
INSERT INTO public.moon VALUES (39, 'Umbriel', 43, 1169, 4, 266000.00, 'Darkest major moon of Uranus.', true, false);
INSERT INTO public.moon VALUES (40, 'Triton', 44, 2707, 6, 354759.00, 'Retrograde orbit; captured Kuiper Belt object.', true, true);


--
-- Data for Name: moon_mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon_mission VALUES (4, 'Apollo 11', 21, 1969, 355.00, 'First crewed landing on Earth Moon.', true, true);
INSERT INTO public.moon_mission VALUES (5, 'Apollo 17', 21, 1972, 440.00, 'Final crewed lunar landing mission.', true, true);
INSERT INTO public.moon_mission VALUES (6, 'Europa Clipper', 25, 2024, 5000.00, 'Orbiter studying Europa habitability.', false, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (37, 'Mercury', 9, 'Terrestrial', 88, 0.3870, 'Smallest and innermost planet.', false, true);
INSERT INTO public.planet VALUES (38, 'Venus', 9, 'Terrestrial', 225, 0.7233, 'Thick CO2 atmosphere with runaway greenhouse effect.', false, true);
INSERT INTO public.planet VALUES (39, 'Earth', 9, 'Terrestrial', 365, 1.0000, 'Only known world supporting life.', true, true);
INSERT INTO public.planet VALUES (40, 'Mars', 9, 'Terrestrial', 687, 1.5237, 'Cold desert world with polar ice caps.', false, true);
INSERT INTO public.planet VALUES (41, 'Jupiter', 9, 'Gas Giant', 4333, 5.2044, 'Largest planet in the Solar System.', false, true);
INSERT INTO public.planet VALUES (42, 'Saturn', 9, 'Gas Giant', 10759, 9.5826, 'Prominent ring system.', false, true);
INSERT INTO public.planet VALUES (43, 'Uranus', 9, 'Ice Giant', 30687, 19.2184, 'Rotates on its side with a high axial tilt.', false, true);
INSERT INTO public.planet VALUES (44, 'Neptune', 9, 'Ice Giant', 60190, 30.1104, 'Supersonic winds in the outer Solar System.', false, true);
INSERT INTO public.planet VALUES (45, 'Proxima Centauri b', 10, 'Exoplanet', 11, 0.0485, 'Rocky exoplanet in the habitable zone.', false, true);
INSERT INTO public.planet VALUES (46, 'Proxima Centauri c', 10, 'Super-Earth', 1928, 1.4890, 'Distant candidate companion around Proxima.', false, true);
INSERT INTO public.planet VALUES (47, 'Vega b', 12, 'Gas Giant', 12, 0.0455, 'Candidate planet orbiting Vega.', false, true);
INSERT INTO public.planet VALUES (48, 'Vega c', 12, 'Ice Giant', 84, 0.2100, 'Outer candidate companion around Vega.', false, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (9, 'Sun', 1, 4600, 5778, 1.000, 'G-type main-sequence star at the center of the Solar System.', true, true);
INSERT INTO public.star VALUES (10, 'Proxima Centauri', 1, 4500, 3042, 0.122, 'Red dwarf star closest to the Sun.', true, true);
INSERT INTO public.star VALUES (11, 'Sirius', 1, 242, 9940, 2.063, 'Brightest star in the night sky.', true, false);
INSERT INTO public.star VALUES (12, 'Vega', 1, 455, 9602, 2.135, 'Bright star in the constellation Lyra.', true, true);
INSERT INTO public.star VALUES (13, 'Alpheratz', 2, 60, 13800, 3.800, 'Brightest star in the Andromeda constellation.', true, false);
INSERT INTO public.star VALUES (14, 'Mirach', 2, 1200, 3842, 3.500, 'Red giant star in Andromeda.', false, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_mission_moon_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_mission_moon_mission_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 40, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 48, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 14, true);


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
-- Name: moon_mission moon_mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_mission
    ADD CONSTRAINT moon_mission_name_key UNIQUE (name);


--
-- Name: moon_mission moon_mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_mission
    ADD CONSTRAINT moon_mission_pkey PRIMARY KEY (moon_mission_id);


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
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon_mission moon_mission_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon_mission
    ADD CONSTRAINT moon_mission_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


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

