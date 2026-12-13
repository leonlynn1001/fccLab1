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
    description text,
    galaxy_type character varying(50) NOT NULL,
    distance_from_earth_mly numeric(10,4),
    estimated_stars_billions integer,
    age_million_years integer,
    has_supermassive_black_hole boolean NOT NULL,
    is_visible_to_naked_eye boolean DEFAULT false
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
    notes text,
    moon_type character varying(50) NOT NULL,
    radius_km numeric(10,4),
    orbital_period_hours integer,
    mean_craters_per_1000km2 integer,
    is_tidally_locked boolean NOT NULL,
    has_subsurface_ocean boolean DEFAULT false,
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
-- Name: nebula; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.nebula (
    nebula_id integer NOT NULL,
    name character varying(100) NOT NULL,
    notes text,
    nebula_type character varying(50) NOT NULL,
    diameter_light_years numeric(10,4),
    estimated_mass_solar integer,
    age_million_years integer,
    has_active_star_formation boolean NOT NULL,
    is_emission_nebula boolean DEFAULT false,
    galaxy_id integer
);


ALTER TABLE public.nebula OWNER TO freecodecamp;

--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.nebula_nebula_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nebula_nebula_id_seq OWNER TO freecodecamp;

--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.nebula_nebula_id_seq OWNED BY public.nebula.nebula_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    planet_type character varying(50) NOT NULL,
    mass_earth numeric(10,4),
    orbital_period_days integer,
    known_moons integer,
    has_rings boolean NOT NULL,
    is_habitable_zone boolean DEFAULT false,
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
    name character varying(100) NOT NULL,
    notes text,
    spectral_class character varying(20) NOT NULL,
    distance_light_years numeric(10,4),
    surface_temp_kelvin integer,
    age_million_years integer,
    is_binary boolean NOT NULL,
    has_habitable_zone_planet boolean DEFAULT false,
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: nebula nebula_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula ALTER COLUMN nebula_id SET DEFAULT nextval('public.nebula_nebula_id_seq'::regclass);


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

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy containing the Solar System, appearing as a hazy band of light in the night sky.', 'Barred Spiral', 0.0265, 250, 13610, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'The nearest major galaxy to the Milky Way, on a collision course with us in about 4.5 billion years.', 'Barred Spiral', 2.5370, 1000, 10010, true, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'The third-largest member of the Local Group of galaxies, located in the constellation Triangulum.', 'Spiral', 2.7300, 40, 12000, false, true);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 'A satellite galaxy of the Milky Way visible from the Southern Hemisphere.', 'Magellanic Spiral', 0.1630, 30, 1101, false, true);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 'A dwarf galaxy near the Milky Way containing several hundred million stars.', 'Dwarf Irregular', 0.2000, 3, 6500, false, true);
INSERT INTO public.galaxy VALUES (6, 'Sombrero Galaxy', 'Famous for its bright nucleus, large central bulge, and a prominent dust lane in its inclined disk.', 'Peculiar Spiral', 29.3500, 100, 13250, true, false);
INSERT INTO public.galaxy VALUES (7, 'Whirlpool Galaxy', 'An interacting grand-design spiral galaxy actively merging with a smaller companion galaxy.', 'Spiral', 23.1600, 100, 400, true, false);
INSERT INTO public.galaxy VALUES (8, 'Pinwheel Galaxy', 'A face-on spiral galaxy in Ursa Major known for its rich population of star-forming regions.', 'Spiral', 20.8700, 1000, 13000, false, false);
INSERT INTO public.galaxy VALUES (9, 'Centaurus A', 'One of the closest radio galaxies to Earth, featuring an active galactic nucleus.', 'Elliptical', 13.0500, 100, 13270, true, true);
INSERT INTO public.galaxy VALUES (10, 'Bodes Galaxy', 'A grand-design spiral galaxy in Ursa Major widely studied by amateur and professional astronomers.', 'Spiral', 11.7400, 250, 13310, true, false);
INSERT INTO public.galaxy VALUES (11, 'Cartwheel Galaxy', 'A lenticular and ring galaxy formed by a high-speed head-on collision with a smaller galaxy.', 'Lenticular Ring', 500.0000, 100, 400, true, false);
INSERT INTO public.galaxy VALUES (12, 'Messier 87', 'A supergiant elliptical galaxy in Virgo famous for hosting the first black hole ever directly imaged.', 'Elliptical', 53.4900, 1000, 13240, true, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth sole natural satellite, stabilizing axial tilt and driving ocean tides.', 'Regular', 1737.4000, 655, 850, true, false, 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Larger and inner moon of Mars with a close, decaying orbit.', 'Captured Asteroid', 11.2670, 8, 1200, true, false, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller and outer moon of Mars with a smoother, regolith-covered surface.', 'Captured Asteroid', 6.2000, 30, 950, true, false, 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Most volcanically active body in the Solar System due to tidal heating.', 'Galilean', 1821.6000, 42, 10, true, false, 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy Galilean moon with a smooth crust concealing a global saltwater ocean.', 'Galilean', 1560.8000, 85, 15, true, true, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in the Solar System and the only moon known to have a magnetosphere.', 'Galilean', 2634.1000, 172, 320, true, true, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Ancient, heavily cratered icy moon of Jupiter with low geologic activity.', 'Galilean', 2410.3000, 401, 1400, true, true, 5);
INSERT INTO public.moon VALUES (8, 'Amalthea', 'Irregular inner moon of Jupiter with a reddish tint from sulfur.', 'Inner Irregular', 83.5000, 12, 600, true, false, 5);
INSERT INTO public.moon VALUES (9, 'Himalia', 'Largest member of the Himalia prograde irregular group orbiting Jupiter.', 'Irregular', 69.8000, 6014, 700, false, false, 5);
INSERT INTO public.moon VALUES (10, 'Titan', 'Largest moon of Saturn with a dense nitrogen atmosphere and liquid hydrocarbon lakes.', 'Regular', 2574.7300, 383, 60, true, true, 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', 'Icy moon of Saturn venting water-rich plumes from south polar fractures.', 'Regular', 252.1000, 33, 45, true, true, 6);
INSERT INTO public.moon VALUES (12, 'Mimas', 'Small moon of Saturn dominated by the giant Herschel impact crater.', 'Regular', 198.2000, 23, 1100, true, false, 6);
INSERT INTO public.moon VALUES (13, 'Rhea', 'Second-largest moon of Saturn with a heavily cratered icy surface.', 'Regular', 763.8000, 108, 980, true, false, 6);
INSERT INTO public.moon VALUES (14, 'Iapetus', 'Two-toned moon of Saturn with an equatorial ridge and dark leading hemisphere.', 'Regular', 734.5000, 1904, 890, true, false, 6);
INSERT INTO public.moon VALUES (15, 'Dione', 'Icy moon of Saturn with bright tectonic ice cliffs and craters.', 'Regular', 561.4000, 66, 740, true, true, 6);
INSERT INTO public.moon VALUES (16, 'Tethys', 'Mid-sized icy moon of Saturn featuring the massive Odysseus crater and Ithaca Chasma.', 'Regular', 531.1000, 45, 810, true, false, 6);
INSERT INTO public.moon VALUES (17, 'Titania', 'Largest moon of Uranus with canyons, fault valleys, and cratered plains.', 'Regular', 788.4000, 209, 510, true, false, 7);
INSERT INTO public.moon VALUES (18, 'Oberon', 'Outermost major moon of Uranus with ancient cratered terrain and dark crater floors.', 'Regular', 761.4000, 323, 780, true, false, 7);
INSERT INTO public.moon VALUES (19, 'Miranda', 'Small moon of Uranus famous for extreme geological features and towering cliffs.', 'Regular', 235.8000, 34, 430, true, false, 7);
INSERT INTO public.moon VALUES (20, 'Triton', 'Largest moon of Neptune in a retrograde orbit, likely a captured Kuiper Belt object.', 'Captured KBO', 1353.4000, -141, 120, true, true, 8);


--
-- Data for Name: nebula; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.nebula VALUES (1, 'Orion Nebula', 'Diffuse nebula south of Orion Belt and closest massive star-forming region to Earth.', 'Emission', 24.0000, 2000, 3, true, true, 1);
INSERT INTO public.nebula VALUES (2, 'Crab Nebula', 'Supernova remnant and pulsar wind nebula in Taurus.', 'Supernova Remnant', 11.0000, 4600, 1, true, true, 1);
INSERT INTO public.nebula VALUES (3, 'Helix Nebula', 'Large planetary nebula in Aquarius located relatively close to the Solar System.', 'Planetary', 5.7400, 1, 10, false, true, 1);
INSERT INTO public.nebula VALUES (4, 'Tarantula Nebula', 'H II region in the Large Magellanic Cloud hosting massive young stars.', 'Emission', 1800.0000, 500000, 2, true, true, 4);
INSERT INTO public.nebula VALUES (5, 'Ring Nebula', 'Planetary nebula in Lyra formed by a dying red giant.', 'Planetary', 2.6000, 1, 4, false, true, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Smallest and innermost planet in the Solar System with a heavily cratered surface.', 'Terrestrial', 0.0553, 88, 0, false, false, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 'Second planet from the Sun with a thick carbon dioxide atmosphere and runaway greenhouse effect.', 'Terrestrial', 0.8150, 225, 0, false, false, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 'Third planet from the Sun and the only known astronomical body to harbor life.', 'Terrestrial', 1.0000, 365, 1, false, true, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 'Fourth planet from the Sun known as the Red Planet due to iron oxide on its surface.', 'Terrestrial', 0.1070, 687, 2, false, false, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest planet in the Solar System, a gas giant with a prominent Great Red Spot.', 'Gas Giant', 317.8000, 4333, 95, true, false, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Sixth planet from the Sun famous for its extensive and bright icy ring system.', 'Gas Giant', 95.1590, 10759, 146, true, false, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant with a tilted rotational axis that rolls nearly on its side around the Sun.', 'Ice Giant', 14.5360, 30687, 28, true, false, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Outermost major planet in the Solar System characterized by strong supersonic winds.', 'Ice Giant', 17.1470, 60190, 16, true, false, 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 'Exoplanet orbiting within the habitable zone of the red dwarf nearest the Sun.', 'Exoplanet', 1.1700, 11, 0, false, true, 4);
INSERT INTO public.planet VALUES (10, 'Alpha Centauri Bb', 'Candidate exoplanet reported orbiting Alpha Centauri B in the triple star system.', 'Exoplanet', 1.1300, 3, 0, false, false, 4);
INSERT INTO public.planet VALUES (11, 'Kepler-452b', 'Super-Earth exoplanet orbiting a G-type star in its habitable zone.', 'Super-Earth', 5.0000, 385, 0, false, true, 1);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1e', 'Rocky exoplanet in the habitable zone of an ultracool dwarf star.', 'Terrestrial', 0.6920, 6, 0, false, true, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-type main-sequence star at the center of the Solar System.', 'G2V', 0.0000, 5778, 4600, false, true, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Brightest star in Earth night sky, accompanied by a white dwarf companion.', 'A1V', 8.6000, 9940, 242, true, false, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'Red supergiant in Orion approaching the end of its lifecycle.', 'M1-M2', 548.0000, 3500, 10, false, false, 1);
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 'Primary member of the nearest star system to the Solar System.', 'G2V', 4.3700, 5790, 4850, true, true, 1);
INSERT INTO public.star VALUES (5, 'M31-V1', 'Cepheid variable star used by Edwin Hubble to measure distance to Andromeda.', 'F-G', 2537.0000, 5500, 100, false, false, 2);
INSERT INTO public.star VALUES (6, 'R136a1', 'Extremely luminous and massive star located in the Tarantula Nebula.', 'WN5h', 163.0000, 46000, 2, true, false, 4);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 12, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.nebula_nebula_id_seq', 5, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: nebula nebula_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_name_key UNIQUE (name);


--
-- Name: nebula nebula_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_pkey PRIMARY KEY (nebula_id);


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
-- Name: nebula nebula_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

