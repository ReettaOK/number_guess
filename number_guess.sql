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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
    game_id integer NOT NULL,
    user_id integer NOT NULL,
    guesses integer DEFAULT 0 NOT NULL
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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 2, 1);
INSERT INTO public.games VALUES (2, 1, 1);
INSERT INTO public.games VALUES (3, 1, 1);
INSERT INTO public.games VALUES (4, 1, 1);
INSERT INTO public.games VALUES (5, 4, 137);
INSERT INTO public.games VALUES (6, 4, 866);
INSERT INTO public.games VALUES (7, 5, 591);
INSERT INTO public.games VALUES (8, 5, 992);
INSERT INTO public.games VALUES (9, 4, 259);
INSERT INTO public.games VALUES (10, 4, 1);
INSERT INTO public.games VALUES (11, 4, 158);
INSERT INTO public.games VALUES (12, 6, 964);
INSERT INTO public.games VALUES (13, 6, 739);
INSERT INTO public.games VALUES (14, 7, 421);
INSERT INTO public.games VALUES (15, 7, 231);
INSERT INTO public.games VALUES (16, 6, 109);
INSERT INTO public.games VALUES (17, 6, 1);
INSERT INTO public.games VALUES (18, 6, 650);
INSERT INTO public.games VALUES (19, 1, 1);
INSERT INTO public.games VALUES (20, 1, 10);
INSERT INTO public.games VALUES (21, 1, 1);
INSERT INTO public.games VALUES (22, 1, 11);
INSERT INTO public.games VALUES (23, 8, 854);
INSERT INTO public.games VALUES (24, 8, 449);
INSERT INTO public.games VALUES (25, 9, 54);
INSERT INTO public.games VALUES (26, 9, 784);
INSERT INTO public.games VALUES (27, 8, 626);
INSERT INTO public.games VALUES (28, 8, 755);
INSERT INTO public.games VALUES (29, 8, 859);
INSERT INTO public.games VALUES (30, 1, 11);
INSERT INTO public.games VALUES (31, 10, 955);
INSERT INTO public.games VALUES (32, 10, 596);
INSERT INTO public.games VALUES (33, 11, 616);
INSERT INTO public.games VALUES (34, 11, 726);
INSERT INTO public.games VALUES (35, 10, 618);
INSERT INTO public.games VALUES (36, 10, 866);
INSERT INTO public.games VALUES (37, 10, 556);
INSERT INTO public.games VALUES (38, 12, 94);
INSERT INTO public.games VALUES (39, 12, 960);
INSERT INTO public.games VALUES (40, 13, 238);
INSERT INTO public.games VALUES (41, 13, 503);
INSERT INTO public.games VALUES (42, 12, 380);
INSERT INTO public.games VALUES (43, 12, 593);
INSERT INTO public.games VALUES (44, 12, 212);
INSERT INTO public.games VALUES (45, 14, 10);
INSERT INTO public.games VALUES (46, 15, 7);
INSERT INTO public.games VALUES (47, 16, 223);
INSERT INTO public.games VALUES (48, 16, 263);
INSERT INTO public.games VALUES (49, 17, 551);
INSERT INTO public.games VALUES (50, 17, 264);
INSERT INTO public.games VALUES (51, 16, 520);
INSERT INTO public.games VALUES (52, 16, 754);
INSERT INTO public.games VALUES (53, 16, 412);
INSERT INTO public.games VALUES (54, 18, 584);
INSERT INTO public.games VALUES (55, 18, 28);
INSERT INTO public.games VALUES (56, 19, 112);
INSERT INTO public.games VALUES (57, 19, 963);
INSERT INTO public.games VALUES (58, 18, 520);
INSERT INTO public.games VALUES (59, 18, 952);
INSERT INTO public.games VALUES (60, 18, 396);
INSERT INTO public.games VALUES (61, 14, 10);
INSERT INTO public.games VALUES (62, 14, 9);
INSERT INTO public.games VALUES (63, 14, 7);
INSERT INTO public.games VALUES (64, 20, 346);
INSERT INTO public.games VALUES (65, 20, 925);
INSERT INTO public.games VALUES (66, 21, 148);
INSERT INTO public.games VALUES (67, 21, 953);
INSERT INTO public.games VALUES (68, 20, 662);
INSERT INTO public.games VALUES (69, 20, 768);
INSERT INTO public.games VALUES (70, 20, 905);
INSERT INTO public.games VALUES (71, 14, 19);
INSERT INTO public.games VALUES (72, 22, 7);
INSERT INTO public.games VALUES (73, 14, 19);
INSERT INTO public.games VALUES (74, 24, 186);
INSERT INTO public.games VALUES (75, 24, 63);
INSERT INTO public.games VALUES (76, 25, 287);
INSERT INTO public.games VALUES (77, 25, 736);
INSERT INTO public.games VALUES (78, 24, 757);
INSERT INTO public.games VALUES (79, 24, 822);
INSERT INTO public.games VALUES (80, 24, 389);
INSERT INTO public.games VALUES (81, 26, 963);
INSERT INTO public.games VALUES (82, 26, 367);
INSERT INTO public.games VALUES (83, 27, 277);
INSERT INTO public.games VALUES (84, 27, 624);
INSERT INTO public.games VALUES (85, 26, 757);
INSERT INTO public.games VALUES (86, 26, 482);
INSERT INTO public.games VALUES (87, 26, 672);
INSERT INTO public.games VALUES (88, 28, 607);
INSERT INTO public.games VALUES (89, 28, 667);
INSERT INTO public.games VALUES (90, 29, 884);
INSERT INTO public.games VALUES (91, 29, 580);
INSERT INTO public.games VALUES (92, 28, 272);
INSERT INTO public.games VALUES (93, 28, 943);
INSERT INTO public.games VALUES (94, 28, 207);
INSERT INTO public.games VALUES (95, 30, 530);
INSERT INTO public.games VALUES (96, 30, 46);
INSERT INTO public.games VALUES (97, 31, 11);
INSERT INTO public.games VALUES (98, 31, 901);
INSERT INTO public.games VALUES (99, 30, 876);
INSERT INTO public.games VALUES (100, 30, 647);
INSERT INTO public.games VALUES (101, 30, 829);
INSERT INTO public.games VALUES (102, 32, 980);
INSERT INTO public.games VALUES (103, 32, 269);
INSERT INTO public.games VALUES (104, 33, 739);
INSERT INTO public.games VALUES (105, 33, 442);
INSERT INTO public.games VALUES (106, 32, 247);
INSERT INTO public.games VALUES (107, 32, 852);
INSERT INTO public.games VALUES (108, 32, 683);
INSERT INTO public.games VALUES (109, 34, 772);
INSERT INTO public.games VALUES (110, 34, 470);
INSERT INTO public.games VALUES (111, 35, 450);
INSERT INTO public.games VALUES (112, 35, 566);
INSERT INTO public.games VALUES (113, 34, 916);
INSERT INTO public.games VALUES (114, 34, 97);
INSERT INTO public.games VALUES (115, 34, 959);
INSERT INTO public.games VALUES (116, 36, 7);
INSERT INTO public.games VALUES (117, 36, 603);
INSERT INTO public.games VALUES (118, 37, 342);
INSERT INTO public.games VALUES (119, 37, 88);
INSERT INTO public.games VALUES (120, 36, 511);
INSERT INTO public.games VALUES (121, 36, 383);
INSERT INTO public.games VALUES (122, 36, 416);
INSERT INTO public.games VALUES (123, 50, 526);
INSERT INTO public.games VALUES (124, 50, 546);
INSERT INTO public.games VALUES (125, 51, 266);
INSERT INTO public.games VALUES (126, 51, 359);
INSERT INTO public.games VALUES (127, 50, 135);
INSERT INTO public.games VALUES (128, 50, 252);
INSERT INTO public.games VALUES (129, 50, 754);
INSERT INTO public.games VALUES (130, 14, 12);
INSERT INTO public.games VALUES (131, 52, 484);
INSERT INTO public.games VALUES (132, 52, 426);
INSERT INTO public.games VALUES (133, 53, 473);
INSERT INTO public.games VALUES (134, 53, 451);
INSERT INTO public.games VALUES (135, 52, 361);
INSERT INTO public.games VALUES (136, 52, 265);
INSERT INTO public.games VALUES (137, 52, 870);
INSERT INTO public.games VALUES (138, 54, 501);
INSERT INTO public.games VALUES (139, 54, 501);
INSERT INTO public.games VALUES (140, 55, 501);
INSERT INTO public.games VALUES (141, 55, 501);
INSERT INTO public.games VALUES (142, 54, 503);
INSERT INTO public.games VALUES (143, 54, 501);
INSERT INTO public.games VALUES (144, 54, 501);
INSERT INTO public.games VALUES (145, 56, 501);
INSERT INTO public.games VALUES (146, 56, 501);
INSERT INTO public.games VALUES (147, 57, 501);
INSERT INTO public.games VALUES (148, 57, 501);
INSERT INTO public.games VALUES (149, 56, 503);
INSERT INTO public.games VALUES (150, 56, 501);
INSERT INTO public.games VALUES (151, 56, 501);
INSERT INTO public.games VALUES (152, 58, 3);
INSERT INTO public.games VALUES (153, 59, 501);
INSERT INTO public.games VALUES (154, 59, 501);
INSERT INTO public.games VALUES (155, 60, 501);
INSERT INTO public.games VALUES (156, 60, 501);
INSERT INTO public.games VALUES (157, 59, 503);
INSERT INTO public.games VALUES (158, 59, 501);
INSERT INTO public.games VALUES (159, 59, 501);
INSERT INTO public.games VALUES (160, 61, 2);
INSERT INTO public.games VALUES (161, 61, 2);
INSERT INTO public.games VALUES (162, 62, 2);
INSERT INTO public.games VALUES (163, 62, 2);
INSERT INTO public.games VALUES (164, 61, 1);
INSERT INTO public.games VALUES (165, 61, 2);
INSERT INTO public.games VALUES (166, 61, 2);
INSERT INTO public.games VALUES (167, 63, 501);
INSERT INTO public.games VALUES (168, 63, 501);
INSERT INTO public.games VALUES (169, 64, 501);
INSERT INTO public.games VALUES (170, 64, 501);
INSERT INTO public.games VALUES (171, 63, 503);
INSERT INTO public.games VALUES (172, 63, 501);
INSERT INTO public.games VALUES (173, 63, 501);
INSERT INTO public.games VALUES (174, 65, 727);
INSERT INTO public.games VALUES (175, 65, 110);
INSERT INTO public.games VALUES (176, 66, 922);
INSERT INTO public.games VALUES (177, 66, 246);
INSERT INTO public.games VALUES (178, 65, 543);
INSERT INTO public.games VALUES (179, 65, 689);
INSERT INTO public.games VALUES (180, 65, 409);
INSERT INTO public.games VALUES (181, 67, 373);
INSERT INTO public.games VALUES (182, 67, 231);
INSERT INTO public.games VALUES (183, 68, 158);
INSERT INTO public.games VALUES (184, 68, 866);
INSERT INTO public.games VALUES (185, 67, 911);
INSERT INTO public.games VALUES (186, 67, 512);
INSERT INTO public.games VALUES (187, 67, 837);
INSERT INTO public.games VALUES (188, 69, 610);
INSERT INTO public.games VALUES (189, 69, 577);
INSERT INTO public.games VALUES (190, 70, 514);
INSERT INTO public.games VALUES (191, 70, 699);
INSERT INTO public.games VALUES (192, 69, 521);
INSERT INTO public.games VALUES (193, 69, 104);
INSERT INTO public.games VALUES (194, 69, 537);
INSERT INTO public.games VALUES (195, 71, 173);
INSERT INTO public.games VALUES (196, 71, 826);
INSERT INTO public.games VALUES (197, 72, 89);
INSERT INTO public.games VALUES (198, 72, 133);
INSERT INTO public.games VALUES (199, 71, 385);
INSERT INTO public.games VALUES (200, 71, 558);
INSERT INTO public.games VALUES (201, 71, 887);
INSERT INTO public.games VALUES (202, 14, 11);
INSERT INTO public.games VALUES (203, 73, 103);
INSERT INTO public.games VALUES (204, 73, 844);
INSERT INTO public.games VALUES (205, 74, 944);
INSERT INTO public.games VALUES (206, 74, 399);
INSERT INTO public.games VALUES (207, 73, 594);
INSERT INTO public.games VALUES (208, 73, 337);
INSERT INTO public.games VALUES (209, 73, 800);
INSERT INTO public.games VALUES (210, 75, 824);
INSERT INTO public.games VALUES (211, 75, 126);
INSERT INTO public.games VALUES (212, 76, 64);
INSERT INTO public.games VALUES (213, 76, 812);
INSERT INTO public.games VALUES (214, 75, 378);
INSERT INTO public.games VALUES (215, 75, 942);
INSERT INTO public.games VALUES (216, 75, 828);
INSERT INTO public.games VALUES (217, 77, 182);
INSERT INTO public.games VALUES (218, 77, 273);
INSERT INTO public.games VALUES (219, 78, 372);
INSERT INTO public.games VALUES (220, 78, 796);
INSERT INTO public.games VALUES (221, 77, 51);
INSERT INTO public.games VALUES (222, 77, 454);
INSERT INTO public.games VALUES (223, 77, 725);
INSERT INTO public.games VALUES (224, 79, 756);
INSERT INTO public.games VALUES (225, 79, 372);
INSERT INTO public.games VALUES (226, 80, 586);
INSERT INTO public.games VALUES (227, 80, 723);
INSERT INTO public.games VALUES (228, 79, 78);
INSERT INTO public.games VALUES (229, 79, 523);
INSERT INTO public.games VALUES (230, 79, 419);
INSERT INTO public.games VALUES (231, 81, 893);
INSERT INTO public.games VALUES (232, 81, 576);
INSERT INTO public.games VALUES (233, 82, 429);
INSERT INTO public.games VALUES (234, 82, 615);
INSERT INTO public.games VALUES (235, 81, 929);
INSERT INTO public.games VALUES (236, 81, 598);
INSERT INTO public.games VALUES (237, 81, 659);
INSERT INTO public.games VALUES (238, 83, 37);
INSERT INTO public.games VALUES (239, 83, 110);
INSERT INTO public.games VALUES (240, 84, 760);
INSERT INTO public.games VALUES (241, 84, 606);
INSERT INTO public.games VALUES (242, 83, 166);
INSERT INTO public.games VALUES (243, 83, 793);
INSERT INTO public.games VALUES (244, 83, 915);
INSERT INTO public.games VALUES (245, 85, 735);
INSERT INTO public.games VALUES (246, 85, 512);
INSERT INTO public.games VALUES (247, 86, 350);
INSERT INTO public.games VALUES (248, 86, 875);
INSERT INTO public.games VALUES (249, 85, 947);
INSERT INTO public.games VALUES (250, 85, 125);
INSERT INTO public.games VALUES (251, 85, 245);
INSERT INTO public.games VALUES (252, 87, 681);
INSERT INTO public.games VALUES (253, 87, 657);
INSERT INTO public.games VALUES (254, 88, 617);
INSERT INTO public.games VALUES (255, 88, 858);
INSERT INTO public.games VALUES (256, 87, 38);
INSERT INTO public.games VALUES (257, 87, 573);
INSERT INTO public.games VALUES (258, 87, 240);
INSERT INTO public.games VALUES (259, 89, 1000);
INSERT INTO public.games VALUES (260, 89, 526);
INSERT INTO public.games VALUES (261, 90, 388);
INSERT INTO public.games VALUES (262, 90, 922);
INSERT INTO public.games VALUES (263, 89, 802);
INSERT INTO public.games VALUES (264, 89, 797);
INSERT INTO public.games VALUES (265, 89, 359);
INSERT INTO public.games VALUES (266, 91, 534);
INSERT INTO public.games VALUES (267, 91, 133);
INSERT INTO public.games VALUES (268, 92, 259);
INSERT INTO public.games VALUES (269, 92, 642);
INSERT INTO public.games VALUES (270, 91, 250);
INSERT INTO public.games VALUES (271, 91, 708);
INSERT INTO public.games VALUES (272, 91, 815);
INSERT INTO public.games VALUES (273, 93, 438);
INSERT INTO public.games VALUES (274, 93, 562);
INSERT INTO public.games VALUES (275, 94, 436);
INSERT INTO public.games VALUES (276, 94, 544);
INSERT INTO public.games VALUES (277, 93, 666);
INSERT INTO public.games VALUES (278, 93, 370);
INSERT INTO public.games VALUES (279, 93, 195);
INSERT INTO public.games VALUES (280, 95, 175);
INSERT INTO public.games VALUES (281, 95, 564);
INSERT INTO public.games VALUES (282, 96, 795);
INSERT INTO public.games VALUES (283, 96, 976);
INSERT INTO public.games VALUES (284, 95, 780);
INSERT INTO public.games VALUES (285, 95, 622);
INSERT INTO public.games VALUES (286, 95, 243);
INSERT INTO public.games VALUES (287, 97, 391);
INSERT INTO public.games VALUES (288, 97, 255);
INSERT INTO public.games VALUES (289, 98, 776);
INSERT INTO public.games VALUES (290, 98, 283);
INSERT INTO public.games VALUES (291, 97, 412);
INSERT INTO public.games VALUES (292, 97, 643);
INSERT INTO public.games VALUES (293, 97, 675);
INSERT INTO public.games VALUES (294, 99, 943);
INSERT INTO public.games VALUES (295, 99, 610);
INSERT INTO public.games VALUES (296, 100, 418);
INSERT INTO public.games VALUES (297, 100, 269);
INSERT INTO public.games VALUES (298, 99, 950);
INSERT INTO public.games VALUES (299, 99, 816);
INSERT INTO public.games VALUES (300, 99, 150);
INSERT INTO public.games VALUES (301, 101, 626);
INSERT INTO public.games VALUES (302, 101, 308);
INSERT INTO public.games VALUES (303, 102, 261);
INSERT INTO public.games VALUES (304, 102, 448);
INSERT INTO public.games VALUES (305, 101, 368);
INSERT INTO public.games VALUES (306, 101, 353);
INSERT INTO public.games VALUES (307, 101, 209);
INSERT INTO public.games VALUES (308, 103, 620);
INSERT INTO public.games VALUES (309, 103, 426);
INSERT INTO public.games VALUES (310, 104, 881);
INSERT INTO public.games VALUES (311, 104, 299);
INSERT INTO public.games VALUES (312, 103, 209);
INSERT INTO public.games VALUES (313, 103, 116);
INSERT INTO public.games VALUES (314, 103, 268);
INSERT INTO public.games VALUES (315, 105, 678);
INSERT INTO public.games VALUES (316, 105, 487);
INSERT INTO public.games VALUES (317, 106, 289);
INSERT INTO public.games VALUES (318, 106, 305);
INSERT INTO public.games VALUES (319, 105, 712);
INSERT INTO public.games VALUES (320, 105, 489);
INSERT INTO public.games VALUES (321, 105, 210);
INSERT INTO public.games VALUES (322, 107, 883);
INSERT INTO public.games VALUES (323, 107, 720);
INSERT INTO public.games VALUES (324, 108, 825);
INSERT INTO public.games VALUES (325, 108, 763);
INSERT INTO public.games VALUES (326, 107, 392);
INSERT INTO public.games VALUES (327, 107, 648);
INSERT INTO public.games VALUES (328, 107, 78);
INSERT INTO public.games VALUES (329, 109, 289);
INSERT INTO public.games VALUES (330, 109, 678);
INSERT INTO public.games VALUES (331, 110, 884);
INSERT INTO public.games VALUES (332, 110, 103);
INSERT INTO public.games VALUES (333, 109, 41);
INSERT INTO public.games VALUES (334, 109, 96);
INSERT INTO public.games VALUES (335, 109, 670);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Reetta');
INSERT INTO public.users VALUES (2, 'user_1797342550039');
INSERT INTO public.users VALUES (3, 'user_1797342550038');
INSERT INTO public.users VALUES (4, 'user_1797342759201');
INSERT INTO public.users VALUES (5, 'user_1797342759200');
INSERT INTO public.users VALUES (6, 'user_1797342963097');
INSERT INTO public.users VALUES (7, 'user_1797342963096');
INSERT INTO public.users VALUES (8, 'user_1797345098501');
INSERT INTO public.users VALUES (9, 'user_1797345098500');
INSERT INTO public.users VALUES (10, 'user_1797345794595');
INSERT INTO public.users VALUES (11, 'user_1797345794594');
INSERT INTO public.users VALUES (12, 'user_1797345817216');
INSERT INTO public.users VALUES (13, 'user_1797345817215');
INSERT INTO public.users VALUES (14, 'piipi');
INSERT INTO public.users VALUES (15, 'better piipi');
INSERT INTO public.users VALUES (16, 'user_1797346258550');
INSERT INTO public.users VALUES (17, 'user_1797346258549');
INSERT INTO public.users VALUES (18, 'user_1797346286589');
INSERT INTO public.users VALUES (19, 'user_1797346286588');
INSERT INTO public.users VALUES (20, 'user_1797346419177');
INSERT INTO public.users VALUES (21, 'user_1797346419176');
INSERT INTO public.users VALUES (22, 'best piipi');
INSERT INTO public.users VALUES (23, 'tre');
INSERT INTO public.users VALUES (24, 'user_1797346777786');
INSERT INTO public.users VALUES (25, 'user_1797346777785');
INSERT INTO public.users VALUES (26, 'user_1797347018380');
INSERT INTO public.users VALUES (27, 'user_1797347018379');
INSERT INTO public.users VALUES (28, 'user_1797347106066');
INSERT INTO public.users VALUES (29, 'user_1797347106065');
INSERT INTO public.users VALUES (30, 'user_1797347113197');
INSERT INTO public.users VALUES (31, 'user_1797347113196');
INSERT INTO public.users VALUES (32, 'user_1797347119950');
INSERT INTO public.users VALUES (33, 'user_1797347119949');
INSERT INTO public.users VALUES (34, 'user_1797347136022');
INSERT INTO public.users VALUES (35, 'user_1797347136021');
INSERT INTO public.users VALUES (36, 'user_1797347362804');
INSERT INTO public.users VALUES (37, 'user_1797347362803');
INSERT INTO public.users VALUES (38, 'user_1797347532142');
INSERT INTO public.users VALUES (39, 'user_1797347532141');
INSERT INTO public.users VALUES (40, 'user_1797347613215');
INSERT INTO public.users VALUES (41, 'user_1797347613214');
INSERT INTO public.users VALUES (42, 'user_1797347622685');
INSERT INTO public.users VALUES (43, 'user_1797347622684');
INSERT INTO public.users VALUES (44, 'user_1797347626630');
INSERT INTO public.users VALUES (45, 'user_1797347626629');
INSERT INTO public.users VALUES (46, 'user_1797347630844');
INSERT INTO public.users VALUES (47, 'user_1797347630843');
INSERT INTO public.users VALUES (48, 'user_1797347635565');
INSERT INTO public.users VALUES (49, 'user_1797347635564');
INSERT INTO public.users VALUES (50, 'user_1797347887151');
INSERT INTO public.users VALUES (51, 'user_1797347887150');
INSERT INTO public.users VALUES (52, 'user_1797347946513');
INSERT INTO public.users VALUES (53, 'user_1797347946512');
INSERT INTO public.users VALUES (54, 'user_1797347991309');
INSERT INTO public.users VALUES (55, 'user_1797347991308');
INSERT INTO public.users VALUES (56, 'user_1797348004680');
INSERT INTO public.users VALUES (57, 'user_1797348004679');
INSERT INTO public.users VALUES (58, 'nobo');
INSERT INTO public.users VALUES (59, 'user_1797348034825');
INSERT INTO public.users VALUES (60, 'user_1797348034824');
INSERT INTO public.users VALUES (61, 'user_1797348065909');
INSERT INTO public.users VALUES (62, 'user_1797348065908');
INSERT INTO public.users VALUES (63, 'user_1797348080627');
INSERT INTO public.users VALUES (64, 'user_1797348080626');
INSERT INTO public.users VALUES (65, 'user_1797348104052');
INSERT INTO public.users VALUES (66, 'user_1797348104051');
INSERT INTO public.users VALUES (67, 'user_1797348128820');
INSERT INTO public.users VALUES (68, 'user_1797348128819');
INSERT INTO public.users VALUES (69, 'user_1797348138396');
INSERT INTO public.users VALUES (70, 'user_1797348138395');
INSERT INTO public.users VALUES (71, 'user_1797348146986');
INSERT INTO public.users VALUES (72, 'user_1797348146985');
INSERT INTO public.users VALUES (73, 'user_1797348200132');
INSERT INTO public.users VALUES (74, 'user_1797348200131');
INSERT INTO public.users VALUES (75, 'user_1797348208531');
INSERT INTO public.users VALUES (76, 'user_1797348208530');
INSERT INTO public.users VALUES (77, 'user_1797348218233');
INSERT INTO public.users VALUES (78, 'user_1797348218232');
INSERT INTO public.users VALUES (79, 'user_1797348223734');
INSERT INTO public.users VALUES (80, 'user_1797348223733');
INSERT INTO public.users VALUES (81, 'user_1797348229836');
INSERT INTO public.users VALUES (82, 'user_1797348229835');
INSERT INTO public.users VALUES (83, 'user_1797348237659');
INSERT INTO public.users VALUES (84, 'user_1797348237658');
INSERT INTO public.users VALUES (85, 'user_1797348246222');
INSERT INTO public.users VALUES (86, 'user_1797348246221');
INSERT INTO public.users VALUES (87, 'user_1797348255746');
INSERT INTO public.users VALUES (88, 'user_1797348255745');
INSERT INTO public.users VALUES (89, 'user_1797348262064');
INSERT INTO public.users VALUES (90, 'user_1797348262063');
INSERT INTO public.users VALUES (91, 'user_1797348270881');
INSERT INTO public.users VALUES (92, 'user_1797348270880');
INSERT INTO public.users VALUES (93, 'user_1797348277725');
INSERT INTO public.users VALUES (94, 'user_1797348277724');
INSERT INTO public.users VALUES (95, 'user_1797348283488');
INSERT INTO public.users VALUES (96, 'user_1797348283487');
INSERT INTO public.users VALUES (97, 'user_1797348294303');
INSERT INTO public.users VALUES (98, 'user_1797348294302');
INSERT INTO public.users VALUES (99, 'user_1797348325393');
INSERT INTO public.users VALUES (100, 'user_1797348325392');
INSERT INTO public.users VALUES (101, 'user_1797348332935');
INSERT INTO public.users VALUES (102, 'user_1797348332934');
INSERT INTO public.users VALUES (103, 'user_1797348338593');
INSERT INTO public.users VALUES (104, 'user_1797348338592');
INSERT INTO public.users VALUES (105, 'user_1797348344561');
INSERT INTO public.users VALUES (106, 'user_1797348344560');
INSERT INTO public.users VALUES (107, 'user_1797348353641');
INSERT INTO public.users VALUES (108, 'user_1797348353640');
INSERT INTO public.users VALUES (109, 'user_1797348361241');
INSERT INTO public.users VALUES (110, 'user_1797348361240');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 335, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 110, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games fk_users_games; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT fk_users_games FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

