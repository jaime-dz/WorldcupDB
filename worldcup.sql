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

DROP DATABASE worldcup;
--
-- Name: worldcup; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE worldcup WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE worldcup OWNER TO freecodecamp;

\connect worldcup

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    year integer NOT NULL,
    round character varying NOT NULL,
    game_id integer NOT NULL,
    winner_goals integer NOT NULL,
    opponent_goals integer NOT NULL,
    winner_id integer NOT NULL,
    opponent_id integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: teams; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.teams (
    name character varying(25) NOT NULL,
    team_id integer NOT NULL
);


ALTER TABLE public.teams OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.teams_team_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.teams_team_id_seq OWNER TO freecodecamp;

--
-- Name: teams_team_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.teams_team_id_seq OWNED BY public.teams.team_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: teams team_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams ALTER COLUMN team_id SET DEFAULT nextval('public.teams_team_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (2018, 'Final', 1, 4, 2, 1, 2);
INSERT INTO public.games VALUES (2018, 'Third Place', 2, 2, 0, 3, 4);
INSERT INTO public.games VALUES (2018, 'Semi-Final', 3, 2, 1, 2, 4);
INSERT INTO public.games VALUES (2018, 'Semi-Final', 4, 1, 0, 1, 3);
INSERT INTO public.games VALUES (2018, 'Quarter-Final', 5, 3, 2, 2, 5);
INSERT INTO public.games VALUES (2018, 'Quarter-Final', 6, 2, 0, 4, 6);
INSERT INTO public.games VALUES (2018, 'Quarter-Final', 7, 2, 1, 3, 7);
INSERT INTO public.games VALUES (2018, 'Quarter-Final', 8, 2, 0, 1, 8);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 9, 2, 1, 4, 9);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 10, 1, 0, 6, 10);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 11, 3, 2, 3, 11);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 12, 2, 0, 7, 12);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 13, 2, 1, 2, 13);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 14, 2, 1, 5, 14);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 15, 2, 1, 8, 15);
INSERT INTO public.games VALUES (2018, 'Eighth-Final', 16, 4, 3, 1, 16);
INSERT INTO public.games VALUES (2014, 'Final', 17, 1, 0, 17, 16);
INSERT INTO public.games VALUES (2014, 'Third Place', 18, 3, 0, 18, 7);
INSERT INTO public.games VALUES (2014, 'Semi-Final', 19, 1, 0, 16, 18);
INSERT INTO public.games VALUES (2014, 'Semi-Final', 20, 7, 1, 17, 7);
INSERT INTO public.games VALUES (2014, 'Quarter-Final', 21, 1, 0, 18, 19);
INSERT INTO public.games VALUES (2014, 'Quarter-Final', 22, 1, 0, 16, 3);
INSERT INTO public.games VALUES (2014, 'Quarter-Final', 23, 2, 1, 7, 9);
INSERT INTO public.games VALUES (2014, 'Quarter-Final', 24, 1, 0, 17, 1);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 25, 2, 1, 7, 20);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 26, 2, 0, 9, 8);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 27, 2, 0, 1, 21);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 28, 2, 1, 17, 22);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 29, 2, 1, 18, 12);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 30, 2, 1, 19, 23);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 31, 1, 0, 16, 10);
INSERT INTO public.games VALUES (2014, 'Eighth-Final', 32, 2, 1, 3, 24);


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.teams VALUES ('France', 1);
INSERT INTO public.teams VALUES ('Croatia', 2);
INSERT INTO public.teams VALUES ('Belgium', 3);
INSERT INTO public.teams VALUES ('England', 4);
INSERT INTO public.teams VALUES ('Russia', 5);
INSERT INTO public.teams VALUES ('Sweden', 6);
INSERT INTO public.teams VALUES ('Brazil', 7);
INSERT INTO public.teams VALUES ('Uruguay', 8);
INSERT INTO public.teams VALUES ('Colombia', 9);
INSERT INTO public.teams VALUES ('Switzerland', 10);
INSERT INTO public.teams VALUES ('Japan', 11);
INSERT INTO public.teams VALUES ('Mexico', 12);
INSERT INTO public.teams VALUES ('Denmark', 13);
INSERT INTO public.teams VALUES ('Spain', 14);
INSERT INTO public.teams VALUES ('Portugal', 15);
INSERT INTO public.teams VALUES ('Argentina', 16);
INSERT INTO public.teams VALUES ('Germany', 17);
INSERT INTO public.teams VALUES ('Netherlands', 18);
INSERT INTO public.teams VALUES ('Costa Rica', 19);
INSERT INTO public.teams VALUES ('Chile', 20);
INSERT INTO public.teams VALUES ('Nigeria', 21);
INSERT INTO public.teams VALUES ('Algeria', 22);
INSERT INTO public.teams VALUES ('Greece', 23);
INSERT INTO public.teams VALUES ('United States', 24);


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 32, true);


--
-- Name: teams_team_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.teams_team_id_seq', 24, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: teams name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT name_unique UNIQUE (name);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (team_id);


--
-- Name: games fk_opp; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT fk_opp FOREIGN KEY (opponent_id) REFERENCES public.teams(team_id);


--
-- Name: games fk_win; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT fk_win FOREIGN KEY (winner_id) REFERENCES public.teams(team_id);


--
-- PostgreSQL database dump complete
--

