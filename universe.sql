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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    age_in_millions_of_years integer NOT NULL,
    galaxy_type_id integer,
    slug character varying(30)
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
-- Name: galaxy_galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_galaxy_type (
    galaxy_id integer NOT NULL,
    galaxy_type_id integer NOT NULL,
    name character varying(60),
    galaxy_galaxy_type_id integer NOT NULL
);


ALTER TABLE public.galaxy_galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_type_galaxy_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_type_galaxy_galaxy_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_type_galaxy_galaxy_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_type_galaxy_galaxy_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_type_galaxy_galaxy_type_id_seq OWNED BY public.galaxy_galaxy_type.galaxy_galaxy_type_id;


--
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    slug character varying(30)
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_type_galaxy_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_type_galaxy_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_type_galaxy_type_id_seq OWNED BY public.galaxy_type.galaxy_type_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    age_in_millions_of_years integer NOT NULL,
    planet_id integer NOT NULL,
    slug character varying(30)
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
    description text,
    has_life boolean NOT NULL,
    distance_from_earth integer,
    is_spherical boolean NOT NULL,
    star_id integer NOT NULL,
    mass_in_earths numeric(5,2),
    slug character varying(30)
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_platet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_platet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_platet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_platet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_platet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    name character varying(30) NOT NULL,
    description text,
    is_spherical boolean NOT NULL,
    star_id integer NOT NULL,
    galaxy_id integer,
    slug character varying(30)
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
-- Name: galaxy_galaxy_type galaxy_galaxy_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_galaxy_type ALTER COLUMN galaxy_galaxy_type_id SET DEFAULT nextval('public.galaxy_galaxy_type_galaxy_galaxy_type_id_seq'::regclass);


--
-- Name: galaxy_type galaxy_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type ALTER COLUMN galaxy_type_id SET DEFAULT nextval('public.galaxy_type_galaxy_type_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_platet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.galaxy (galaxy_id, name, description, age_in_millions_of_years, galaxy_type_id, slug) FROM stdin;
1	Milky Way	Our home galaxy containing the Solar System	13600	1	\N
2	Andromeda	Nearest large spiral galaxy to the Milky Way	10000	1	\N
3	Messier 87	A massive elliptical galaxy with a supermassive black hole	13000	2	\N
4	IC 1101	One of the largest known galaxies in the universe	12000	2	\N
5	Large Magellanic Cloud	A satellite galaxy of the Milky Way	13000	3	\N
6	Small Magellanic Cloud	A dwarf irregular galaxy near the Milky Way	13000	3	\N
\.


--
-- Data for Name: galaxy_galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.galaxy_galaxy_type (galaxy_id, galaxy_type_id, name, galaxy_galaxy_type_id) FROM stdin;
1	1	\N	1
2	1	\N	2
3	2	\N	3
4	2	\N	4
5	3	\N	5
6	3	\N	6
\.


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.galaxy_type (galaxy_type_id, name, slug) FROM stdin;
1	Spiral	\N
2	Elliptical	\N
3	Irregular	\N
\.


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.moon (moon_id, name, description, age_in_millions_of_years, planet_id, slug) FROM stdin;
1	Moon	Earth’s natural satellite	4500	3	\N
2	Phobos	Mars’ inner moon	4600	4	\N
3	Deimos	Mars’ outer moon	4600	4	\N
4	Mercury Moon 1	Hypothetical moon of Mercury	4600	1	\N
5	Venus Moon 1	Hypothetical moon of Venus	4600	2	\N
6	Proxima b Moon 1	Moon orbiting Proxima b	4000	5	\N
7	Rigel I Moon 1	Moon of Rigel I	4200	6	\N
8	Rigel I Moon 2	Second moon of Rigel I	4200	6	\N
9	Rigel II Moon 1	Moon of Rigel II	4300	7	\N
10	Rigel II Moon 2	Second moon of Rigel II	4300	7	\N
11	M87 Alpha Moon 1	Moon of M87 Planet Alpha	5000	8	\N
12	M87 Alpha Moon 2	Second moon of M87 Planet Alpha	5000	8	\N
13	M87 Beta Moon 1	Moon of M87 Planet Beta	5000	9	\N
14	M87 Beta Moon 2	Second moon of M87 Planet Beta	5000	9	\N
15	IC1101 Planet 1 Moon 1	Moon of IC1101 Planet 1	6000	10	\N
16	IC1101 Planet 1 Moon 2	Second moon of IC1101 Planet 1	6000	10	\N
17	LMC Planet 1 Moon 1	Moon of LMC Planet 1	4500	11	\N
18	LMC Planet 1 Moon 2	Second moon of LMC Planet 1	4500	11	\N
19	LMC Planet 2 Moon 1	Moon of LMC Planet 2	4600	12	\N
20	LMC Planet 2 Moon 2	Second moon of LMC Planet 2	4600	12	\N
\.


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.planet (planet_id, name, description, has_life, distance_from_earth, is_spherical, star_id, mass_in_earths, slug) FROM stdin;
5	Proxima b	Exoplanet orbiting Proxima Centauri	f	4	t	2	\N	\N
6	Rigel I	Hypothetical planet orbiting Rigel	f	860	t	3	\N	\N
7	Rigel II	Second planet orbiting Rigel	f	900	t	3	\N	\N
8	M87 Planet Alpha	Planet in Messier 87 galaxy	f	53000000	t	4	\N	\N
9	M87 Planet Beta	Another planet in Messier 87	f	53000000	t	4	\N	\N
10	IC1101 Planet 1	Planet in IC 1101	f	1040000000	t	5	\N	\N
11	LMC Planet 1	Planet in Large Magellanic Cloud	f	163000	t	6	\N	\N
12	LMC Planet 2	Second planet in LMC	f	164000	t	6	\N	\N
1	Mercury	Closest planet to its star	f	77	t	1	0.06	\N
2	Venus	Second planet from its star	f	261	t	1	0.06	\N
3	Earth	Third planet from its star, supports life	t	0	t	1	0.06	\N
4	Mars	Fourth planet, known as the Red Planet	f	225	t	1	0.06	\N
\.


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.star (name, description, is_spherical, star_id, galaxy_id, slug) FROM stdin;
Sun	The star at the center of our Solar System	t	1	1	\N
Proxima Centauri	The closest known star to the Sun	t	2	1	\N
Rigel	A blue supergiant star in Orion constellation	t	3	2	\N
M87 Central Star	Supermassive star in the core of Messier 87	t	4	3	\N
IC 1101 Star 1	A very massive star in IC 1101	t	5	4	\N
LMC Star Alpha	Brightest star in the Large Magellanic Cloud	t	6	5	\N
\.


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: galaxy_galaxy_type_galaxy_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_type_galaxy_galaxy_type_id_seq', 6, true);


--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_type_galaxy_type_id_seq', 3, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_platet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_platet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: galaxy_galaxy_type galaxy_galaxy_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_galaxy_type
    ADD CONSTRAINT galaxy_galaxy_type_name_key UNIQUE (name);


--
-- Name: galaxy_galaxy_type galaxy_galaxy_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_galaxy_type
    ADD CONSTRAINT galaxy_galaxy_type_pkey PRIMARY KEY (galaxy_galaxy_type_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: galaxy galaxy_slug_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_slug_key UNIQUE (slug);


--
-- Name: galaxy_type galaxy_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_pkey PRIMARY KEY (galaxy_type_id);


--
-- Name: galaxy_type galaxy_type_slug_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_slug_key UNIQUE (slug);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: moon moon_slug_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_slug_key UNIQUE (slug);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_slug_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_slug_key UNIQUE (slug);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_slug_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_slug_key UNIQUE (slug);


--
-- Name: galaxy_galaxy_type galaxy_galaxy_type_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_galaxy_type
    ADD CONSTRAINT galaxy_galaxy_type_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: galaxy_galaxy_type galaxy_galaxy_type_galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_galaxy_type
    ADD CONSTRAINT galaxy_galaxy_type_galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


--
-- Name: galaxy galaxy_galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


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

