--
-- PostgreSQL database dump
--

\restrict oWsgCIQXx2nkerfemBDhFvhSXegdBnYDWVFqbypdjysQdaJzSoeJ8PKIbdMYEKI

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-11-26 01:59:18

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 226 (class 1259 OID 25946)
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    name character varying(100) NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.category OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 25945)
-- Name: category_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.category_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.category_id_seq OWNER TO postgres;

--
-- TOC entry 5049 (class 0 OID 0)
-- Dependencies: 225
-- Name: category_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.category_id_seq OWNED BY public.category.id;


--
-- TOC entry 234 (class 1259 OID 25991)
-- Name: city; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.city (
    name character varying(50) NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.city OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 25990)
-- Name: city_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.city_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.city_id_seq OWNER TO postgres;

--
-- TOC entry 5050 (class 0 OID 0)
-- Dependencies: 233
-- Name: city_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.city_id_seq OWNED BY public.city.id;


--
-- TOC entry 224 (class 1259 OID 25937)
-- Name: manufacturer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturer (
    name character varying(150) NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.manufacturer OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 25936)
-- Name: manufacturer_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.manufacturer_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.manufacturer_id_seq OWNER TO postgres;

--
-- TOC entry 5051 (class 0 OID 0)
-- Dependencies: 223
-- Name: manufacturer_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.manufacturer_id_seq OWNED BY public.manufacturer.id;


--
-- TOC entry 243 (class 1259 OID 26083)
-- Name: order; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."order" (
    order_date date NOT NULL,
    delivery_date date NOT NULL,
    id_point integer NOT NULL,
    id_user integer NOT NULL,
    code integer NOT NULL,
    id_status_order integer NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public."order" OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 26082)
-- Name: order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_id_seq OWNER TO postgres;

--
-- TOC entry 5052 (class 0 OID 0)
-- Dependencies: 242
-- Name: order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_id_seq OWNED BY public."order".id;


--
-- TOC entry 244 (class 1259 OID 26111)
-- Name: order_item; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_item (
    id_order integer NOT NULL,
    id_tovar integer NOT NULL,
    quantity integer NOT NULL
);


ALTER TABLE public.order_item OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 26068)
-- Name: point; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.point (
    postal_code character varying(50) NOT NULL,
    id_street integer NOT NULL,
    house_number character varying(50),
    id integer NOT NULL
);


ALTER TABLE public.point OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 26067)
-- Name: point_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.point_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.point_id_seq OWNER TO postgres;

--
-- TOC entry 5053 (class 0 OID 0)
-- Dependencies: 240
-- Name: point_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.point_id_seq OWNED BY public.point.id;


--
-- TOC entry 228 (class 1259 OID 25955)
-- Name: role; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.role (
    name character varying(50) NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.role OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 25954)
-- Name: role_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.role_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.role_id_seq OWNER TO postgres;

--
-- TOC entry 5054 (class 0 OID 0)
-- Dependencies: 227
-- Name: role_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.role_id_seq OWNED BY public.role.id;


--
-- TOC entry 230 (class 1259 OID 25964)
-- Name: status_order; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.status_order (
    name character varying(50) NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.status_order OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 25963)
-- Name: status_order_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.status_order_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.status_order_id_seq OWNER TO postgres;

--
-- TOC entry 5055 (class 0 OID 0)
-- Dependencies: 229
-- Name: status_order_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.status_order_id_seq OWNED BY public.status_order.id;


--
-- TOC entry 236 (class 1259 OID 26000)
-- Name: street; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.street (
    name character varying(100) NOT NULL,
    id_city integer NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.street OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 25999)
-- Name: street_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.street_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.street_id_seq OWNER TO postgres;

--
-- TOC entry 5056 (class 0 OID 0)
-- Dependencies: 235
-- Name: street_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.street_id_seq OWNED BY public.street.id;


--
-- TOC entry 222 (class 1259 OID 25928)
-- Name: supplier; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.supplier (
    name character varying(150) NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.supplier OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 25927)
-- Name: supplier_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.supplier_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.supplier_id_seq OWNER TO postgres;

--
-- TOC entry 5057 (class 0 OID 0)
-- Dependencies: 221
-- Name: supplier_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.supplier_id_seq OWNED BY public.supplier.id;


--
-- TOC entry 238 (class 1259 OID 26015)
-- Name: tovar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tovar (
    article character varying(50) NOT NULL,
    name character varying(255) NOT NULL,
    id_unit integer NOT NULL,
    price numeric(10,2) NOT NULL,
    id_manufacturer integer NOT NULL,
    id_category integer NOT NULL,
    discount integer NOT NULL,
    quantity_in_stock integer NOT NULL,
    description text,
    image character varying(255) NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.tovar OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 26014)
-- Name: tovar_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tovar_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tovar_id_seq OWNER TO postgres;

--
-- TOC entry 5058 (class 0 OID 0)
-- Dependencies: 237
-- Name: tovar_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tovar_id_seq OWNED BY public.tovar.id;


--
-- TOC entry 239 (class 1259 OID 26050)
-- Name: tovar_supplier; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tovar_supplier (
    id_tovar integer NOT NULL,
    id_supplier integer NOT NULL
);


ALTER TABLE public.tovar_supplier OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 25919)
-- Name: unit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.unit (
    name character varying(50) NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public.unit OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 25918)
-- Name: unit_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.unit_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.unit_id_seq OWNER TO postgres;

--
-- TOC entry 5059 (class 0 OID 0)
-- Dependencies: 219
-- Name: unit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.unit_id_seq OWNED BY public.unit.id;


--
-- TOC entry 232 (class 1259 OID 25973)
-- Name: user; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."user" (
    id_role integer NOT NULL,
    surname character varying(50) NOT NULL,
    name character varying(50) NOT NULL,
    patronymic character varying(50),
    login character varying(50) NOT NULL,
    password character varying(50) NOT NULL,
    id integer NOT NULL
);


ALTER TABLE public."user" OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 25972)
-- Name: user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_id_seq OWNER TO postgres;

--
-- TOC entry 5060 (class 0 OID 0)
-- Dependencies: 231
-- Name: user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_id_seq OWNED BY public."user".id;


--
-- TOC entry 4821 (class 2604 OID 25949)
-- Name: category id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category ALTER COLUMN id SET DEFAULT nextval('public.category_id_seq'::regclass);


--
-- TOC entry 4825 (class 2604 OID 25994)
-- Name: city id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.city ALTER COLUMN id SET DEFAULT nextval('public.city_id_seq'::regclass);


--
-- TOC entry 4820 (class 2604 OID 25940)
-- Name: manufacturer id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturer ALTER COLUMN id SET DEFAULT nextval('public.manufacturer_id_seq'::regclass);


--
-- TOC entry 4829 (class 2604 OID 26086)
-- Name: order id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order" ALTER COLUMN id SET DEFAULT nextval('public.order_id_seq'::regclass);


--
-- TOC entry 4828 (class 2604 OID 26071)
-- Name: point id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.point ALTER COLUMN id SET DEFAULT nextval('public.point_id_seq'::regclass);


--
-- TOC entry 4822 (class 2604 OID 25958)
-- Name: role id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role ALTER COLUMN id SET DEFAULT nextval('public.role_id_seq'::regclass);


--
-- TOC entry 4823 (class 2604 OID 25967)
-- Name: status_order id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.status_order ALTER COLUMN id SET DEFAULT nextval('public.status_order_id_seq'::regclass);


--
-- TOC entry 4826 (class 2604 OID 26003)
-- Name: street id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.street ALTER COLUMN id SET DEFAULT nextval('public.street_id_seq'::regclass);


--
-- TOC entry 4819 (class 2604 OID 25931)
-- Name: supplier id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supplier ALTER COLUMN id SET DEFAULT nextval('public.supplier_id_seq'::regclass);


--
-- TOC entry 4827 (class 2604 OID 26018)
-- Name: tovar id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tovar ALTER COLUMN id SET DEFAULT nextval('public.tovar_id_seq'::regclass);


--
-- TOC entry 4818 (class 2604 OID 25922)
-- Name: unit id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unit ALTER COLUMN id SET DEFAULT nextval('public.unit_id_seq'::regclass);


--
-- TOC entry 4824 (class 2604 OID 25976)
-- Name: user id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user" ALTER COLUMN id SET DEFAULT nextval('public.user_id_seq'::regclass);


--
-- TOC entry 5025 (class 0 OID 25946)
-- Dependencies: 226
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.category (name, id) VALUES ('Художественная литература', 1);
INSERT INTO public.category (name, id) VALUES ('Учебник для вузов', 2);
INSERT INTO public.category (name, id) VALUES ('Хрестоматия', 3);
INSERT INTO public.category (name, id) VALUES ('Учебное пособие', 4);


--
-- TOC entry 5033 (class 0 OID 25991)
-- Dependencies: 234
-- Data for Name: city; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.city (name, id) VALUES (' Лесной', 1);


--
-- TOC entry 5023 (class 0 OID 25937)
-- Dependencies: 224
-- Data for Name: manufacturer; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.manufacturer (name, id) VALUES ('Яуза', 1);
INSERT INTO public.manufacturer (name, id) VALUES ('Т8 Издательские технологии', 2);
INSERT INTO public.manufacturer (name, id) VALUES ('Прогресс книга', 3);
INSERT INTO public.manufacturer (name, id) VALUES ('Время', 4);
INSERT INTO public.manufacturer (name, id) VALUES ('Лениздат', 5);
INSERT INTO public.manufacturer (name, id) VALUES ('Неолит', 6);
INSERT INTO public.manufacturer (name, id) VALUES ('Амрита-Русь', 7);
INSERT INTO public.manufacturer (name, id) VALUES ('Златоуст', 8);
INSERT INTO public.manufacturer (name, id) VALUES ('Аспект Пресс', 9);
INSERT INTO public.manufacturer (name, id) VALUES ('ВКН', 10);


--
-- TOC entry 5042 (class 0 OID 26083)
-- Dependencies: 243
-- Data for Name: order; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2024-02-27', '2024-04-20', 1, 10, 901, 1, 1);
INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2023-09-28', '2024-04-21', 11, 7, 902, 1, 2);
INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2024-03-21', '2024-04-22', 2, 8, 903, 1, 3);
INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2024-02-20', '2024-04-23', 11, 9, 904, 1, 4);
INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2024-03-17', '2024-04-24', 2, 10, 905, 1, 5);
INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2024-03-01', '2024-04-25', 15, 7, 906, 1, 6);
INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2024-02-29', '2024-04-26', 3, 8, 907, 1, 7);
INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2024-03-31', '2024-04-27', 19, 9, 908, 2, 8);
INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2024-04-02', '2024-04-28', 5, 10, 909, 2, 9);
INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2024-04-03', '2024-04-29', 19, 10, 910, 2, 10);
INSERT INTO public."order" (order_date, delivery_date, id_point, id_user, code, id_status_order, id) VALUES ('2026-11-25', '2026-11-28', 1, 1, 911, 2, 11);


--
-- TOC entry 5043 (class 0 OID 26111)
-- Dependencies: 244
-- Data for Name: order_item; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (2, 2, 1);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (2, 1, 1);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (3, 3, 10);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (3, 4, 10);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (4, 5, 5);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (4, 3, 4);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (5, 6, 20);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (5, 7, 20);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (6, 1, 2);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (6, 2, 2);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (7, 8, 3);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (7, 9, 3);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (8, 5, 1);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (8, 6, 1);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (9, 10, 5);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (9, 9, 1);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (10, 9, 5);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (10, 10, 5);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (11, 1, 2);
INSERT INTO public.order_item (id_order, id_tovar, quantity) VALUES (1, 1, 3);


--
-- TOC entry 5040 (class 0 OID 26068)
-- Dependencies: 241
-- Data for Name: point; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('420151', 1, '32', 1);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('125061', 2, '8', 2);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('630370', 3, '24', 3);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('400562', 4, '32', 4);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('614510', 5, '47', 5);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('410542', 6, '46', 6);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('620839', 7, '8', 7);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('443890', 8, '1', 8);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('603379', 9, '46', 9);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('603721', 10, '41', 10);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('410172', 11, '13', 11);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('614611', 12, '50', 12);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('454311', 13, '19', 13);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('660007', 14, '19', 14);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('603036', 15, '4', 15);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('394060', 16, '43', 16);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('410661', 17, '50', 17);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('625590', 8, '20', 18);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('625683', 18, NULL, 19);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('450983', 19, '26', 20);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('394782', 20, '3', 21);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('603002', 21, '28', 22);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('450558', 22, '30', 23);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('344288', 20, '1', 24);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('614164', 23, '30', 25);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('394242', 8, '43', 26);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('660540', 24, '25', 27);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('125837', 3, '40', 28);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('125703', 25, '49', 29);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('625283', 26, '46', 30);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('614753', 27, '35', 31);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('426030', 5, '44', 32);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('450375', 28, '44', 33);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('625560', 29, '12', 34);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('630201', 19, '17', 35);
INSERT INTO public.point (postal_code, id_street, house_number, id) VALUES ('190949', 30, '26', 36);


--
-- TOC entry 5027 (class 0 OID 25955)
-- Dependencies: 228
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.role (name, id) VALUES ('Администратор', 1);
INSERT INTO public.role (name, id) VALUES ('Менеджер', 2);
INSERT INTO public.role (name, id) VALUES ('Авторизированный клиент', 3);


--
-- TOC entry 5029 (class 0 OID 25964)
-- Dependencies: 230
-- Data for Name: status_order; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.status_order (name, id) VALUES ('Завершен', 1);
INSERT INTO public.status_order (name, id) VALUES ('Новый ', 2);


--
-- TOC entry 5035 (class 0 OID 26000)
-- Dependencies: 236
-- Data for Name: street; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.street (name, id_city, id) VALUES ('Вишневая', 1, 1);
INSERT INTO public.street (name, id_city, id) VALUES ('Подгорная', 1, 2);
INSERT INTO public.street (name, id_city, id) VALUES ('Шоссейная', 1, 3);
INSERT INTO public.street (name, id_city, id) VALUES ('Зеленая', 1, 4);
INSERT INTO public.street (name, id_city, id) VALUES ('Маяковского', 1, 5);
INSERT INTO public.street (name, id_city, id) VALUES ('Светлая', 1, 6);
INSERT INTO public.street (name, id_city, id) VALUES ('Цветочная', 1, 7);
INSERT INTO public.street (name, id_city, id) VALUES ('Коммунистическая', 1, 8);
INSERT INTO public.street (name, id_city, id) VALUES ('Спортивная', 1, 9);
INSERT INTO public.street (name, id_city, id) VALUES ('Гоголя', 1, 10);
INSERT INTO public.street (name, id_city, id) VALUES ('Северная', 1, 11);
INSERT INTO public.street (name, id_city, id) VALUES ('Молодежная', 1, 12);
INSERT INTO public.street (name, id_city, id) VALUES ('Новая', 1, 13);
INSERT INTO public.street (name, id_city, id) VALUES ('Октябрьская', 1, 14);
INSERT INTO public.street (name, id_city, id) VALUES ('Садовая', 1, 15);
INSERT INTO public.street (name, id_city, id) VALUES ('Фрунзе', 1, 16);
INSERT INTO public.street (name, id_city, id) VALUES ('Школьная', 1, 17);
INSERT INTO public.street (name, id_city, id) VALUES ('8 Марта', 1, 18);
INSERT INTO public.street (name, id_city, id) VALUES ('Комсомольская', 1, 19);
INSERT INTO public.street (name, id_city, id) VALUES ('Чехова', 1, 20);
INSERT INTO public.street (name, id_city, id) VALUES ('Дзержинского', 1, 21);
INSERT INTO public.street (name, id_city, id) VALUES ('Набережная', 1, 22);
INSERT INTO public.street (name, id_city, id) VALUES ('Степная', 1, 23);
INSERT INTO public.street (name, id_city, id) VALUES ('Солнечная', 1, 24);
INSERT INTO public.street (name, id_city, id) VALUES ('Партизанская', 1, 25);
INSERT INTO public.street (name, id_city, id) VALUES ('Победы', 1, 26);
INSERT INTO public.street (name, id_city, id) VALUES ('Полевая', 1, 27);
INSERT INTO public.street (name, id_city, id) VALUES ('Клубная', 1, 28);
INSERT INTO public.street (name, id_city, id) VALUES ('Некрасова', 1, 29);
INSERT INTO public.street (name, id_city, id) VALUES ('Мичурина', 1, 30);


--
-- TOC entry 5021 (class 0 OID 25928)
-- Dependencies: 222
-- Data for Name: supplier; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.supplier (name, id) VALUES ('Виктор Астафьев', 1);
INSERT INTO public.supplier (name, id) VALUES ('Гилберт Кит Честертон', 2);
INSERT INTO public.supplier (name, id) VALUES ('Кирилл Каланджи', 3);
INSERT INTO public.supplier (name, id) VALUES ('Людмила Улицкая', 4);
INSERT INTO public.supplier (name, id) VALUES ('Аркадий Гайдар', 5);
INSERT INTO public.supplier (name, id) VALUES ('Юрий Родичев', 6);
INSERT INTO public.supplier (name, id) VALUES ('Дэниел Джей Барретт', 7);
INSERT INTO public.supplier (name, id) VALUES ('Шон Кэрролл', 8);
INSERT INTO public.supplier (name, id) VALUES ('Яков Гордин', 9);
INSERT INTO public.supplier (name, id) VALUES ('Иосиф Бродский', 10);
INSERT INTO public.supplier (name, id) VALUES ('Янь Чуннянь', 11);
INSERT INTO public.supplier (name, id) VALUES ('Дмитрий Мережковский', 12);
INSERT INTO public.supplier (name, id) VALUES ('Дмитрий Щербаков', 13);
INSERT INTO public.supplier (name, id) VALUES ('Дэн Стерджис', 14);
INSERT INTO public.supplier (name, id) VALUES ('Роджер Осборн', 15);
INSERT INTO public.supplier (name, id) VALUES ('Любовь Беликова', 16);
INSERT INTO public.supplier (name, id) VALUES ('Инна Ерофеева', 17);
INSERT INTO public.supplier (name, id) VALUES ('Татьяна Шутова', 18);
INSERT INTO public.supplier (name, id) VALUES ('Сергей Моргачев', 19);
INSERT INTO public.supplier (name, id) VALUES ('Екатерина Габарта', 20);
INSERT INTO public.supplier (name, id) VALUES ('Ирина Игнатьева', 21);
INSERT INTO public.supplier (name, id) VALUES ('Татьяна Лопаткина', 22);
INSERT INTO public.supplier (name, id) VALUES ('Софья Маннапова', 23);


--
-- TOC entry 5037 (class 0 OID 26015)
-- Dependencies: 238
-- Data for Name: tovar; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('А112Т4', 'Прокляты и убиты', 1, 585.00, 1, 1, 25, 6, 'Роман-эпопею Прокляты и убиты Виктора Астафьева по праву считают одним из самых сильных и пронзительных произведений отечественной военной прозы.', '1.jpg', 1);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('G843H5', 'Тайны и загадки отца Брауна', 1, 193.00, 1, 1, 30, 9, 'Гилберт Кит Честертон — признанный классик английской литературы, один из самых ярких писателей первой половины XX века. Классикой стали его романы и многочисленные эссе, однако любовь массового читателя принесли ему рассказы об отце Брауне, тихом, застенчивом священнике, мастерски раскрывающем наиболее запутанные загадки и преступления. ', '2.jpg', 2);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('D325D4', 'Девайс', 1, 1599.00, 2, 1, 5, 12, 'Молодой фрилансер Захар Скаро устраивается на очередную подработку. Задача, казалось бы, тривиальная: тестирование нового устройства. Вот только вопрос в том, тестированием какой реальности занимается этот новый Девайс?', '3.jpg', 3);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('S432T5', 'Необыкновенное обыкновенное чудо. Школьные истории', 1, 549.00, 2, 1, 15, 15, NULL, '4.jpg', 4);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('F325D4', 'Чук и Гек', 1, 209.00, 2, 1, 18, 3, 'В книгу вошли повести и рассказы Аркадия Петровича Гайдара: Чук и Гек, Горячий камень и Сказка о военной тайне, о Мальчише-Кибальчише и его твердом слове', '5.jpg', 5);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('G432G6', 'Информационная безопасность. Национальные стандарты Российской Федерации. 3-е издание. Учебное пособие', 1, 3899.00, 3, 2, 22, 3, 'В учебном пособии рассмотрено более 300 действующих открытых документов национальной системы стандартизации Российской Федерации, включая международные и межгосударственные стандарты в области информационной безопасности по состоянию на начало 2023 года.', '6.jpg', 6);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('H542F5', 'Linux. Командная строка. Лучшие практики', 1, 1799.00, 3, 2, 4, 5, 'Перейдите на новый уровень работы в Linux! Если вы системный администратор, разработчик программного обеспечения, SRE-инженер или пользователь Linux, книга поможет вам работать быстрее, элегантнее и эффективнее. ', '7.jpg', 7);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('C346F5', 'Квантовые миры и возникновение пространства-времени', 1, 1349.00, 3, 2, 5, 4, 'Шон Кэрролл — физик-теоретик и один из самых известных в мире популяризаторов науки — заставляет нас по-новому взглянуть на физику. Столкновение с главной загадкой квантовой механики полностью поменяет наши представления о пространстве и времени.', '8.jpg', 8);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('F256G6', 'Вселенная. Происхождение жизни, смысл нашего существования и огромный космос', 1, 1799.00, 3, 2, 6, 2, 'Знаменитый физик Шон Кэрролл в свойственной ему увлекательной манере объясняет принципы, которые лежат в основах научных революций от Дарвина до Эйнштейна, и показывает как невероятные научные открытия последнего столетия изменили наш мир.', '9.jpg', 9);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('J532V5', 'Пушкин. Бродский. Империя и судьба. В 2-х томах (комплект из 2-х книг)', 1, 529.00, 4, 3, 8, 6, 'Первая книга двухтомника «Пушкин. Бродский. Империя и судьба» пронизана пушкинской темой. Пушкин — «певец империи и свободы» — присутствует даже там, где он впрямую не упоминается, ибо его судьба, как и судьба других героев книги, органично связана с трагедией великой империи.', '10.jpg', 10);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('G643F4', 'Иосиф Бродский. Избранные эссе (комплект из 6-ти книг)', 1, 4925.00, 5, 3, 2, 24, 'Шесть сборников избранных эссе Иосифа Бродского (1940-1996), великого поэта, драматурга, мыслителя, лауреата Нобелевской премии по литературе (1987): «Будущее или далекое прошлое», «Верь своей боли», «Как читать книгу», «О русской литературе», «О тирании», «Путеводитель по переименованному городу». Все тексты представлены на английском языке и в переводе на русский и открывают автора не только как поэта, но как историка, критика, и глубокого и ироничного мыслителя.', '11.jpg', 11);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('J326V5', 'Тысячелетие императорской керамикиv', 1, 2599.00, 5, 3, 5, 4, 'Фарфор стал величайшим символом китайской культуры. Это одно из выдающихся изобретений, внесших неоценимый вклад в мировую цивилизацию. ', '12.jpg', 12);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('J632F6', 'Вечные спутники: Портреты из всемирной литературы', 1, 1599.00, 5, 3, 0, 6, 'Книга Вечные спутники - это цикл критических очерков о культуре и великих литераторах, сопровождавших жизнь и творчество русского писателя, поэта, литературного критика и общественного деятеля Дмитрия Мережковского (1865–1941). ', '13.jpg', 13);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('G632H6', 'Формирование литературной репутации Н.Г.Чернышевского в ХIX-XXI веках', 1, 1349.00, 6, 3, 2, 8, 'Монография Д. А. Щербакова - новаторская. Поэтапно рассмотрены не только многочисленные суждения известных отечественных и зарубежных критиков, литературоведов, философов и политиков, различным образом характеризовавших Н. Г. Чернышевского в связи и вне связи со знаменитым романом Что делать? ', '14.jpg', 14);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('M642E5', 'Теория искусства. Краткий путеводитель', 1, 879.00, 6, 3, 3, 2, NULL, '15.jpg', 15);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('G543F5', 'Религиозные верования с древнейших времен до наших дней', 1, 879.00, 7, 3, 4, 6, 'Настоящее издание представляет собой сборник переводов лекций по истории дохристианских и нехристианских религий, прочитанных в Лондоне в период с 1888 по 1891 гг. авторитетными исследователями данного раздела религиоведения. ', '16.jpg', 16);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('B653G6', 'Русский язык: Первые шаги. Часть 3. Учебное пособие', 1, 2699.00, 8, 4, 8, 9, 'Пособие является завершающей частью учебного комплекса. Третья часть содержит 10 уроков (21-30, последний-повторительный). Усвоение лексико-грамматического материала рассчитано примерно на 200-240 часов аудиторных занятий. ', '17.jpg', 17);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('J735J7', 'Синтетический образ индивидуального психического мира', 1, 1099.00, 8, 3, 9, 4, 'Психика подобна определенным объектам, это фиксируют сами люди в языке и искусстве. В данном исследовании рассматриваются в этом плане образы сосуда, воронки, дерева и крепости.', '18.jpg', 18);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('H436H7', 'Английский язык в спорте: Учебное пособие', 1, 1999.00, 9, 4, 2, 0, 'Учебное пособие подготовлено для слушателей, изу чающих английский язык как язык специальности', '19.jpg', 19);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('H475R5', 'Лексика и грамматика современного китайского языка (к тому II учебника «Новый практический курс китайского языка» под редакцией Лю Сюня): учебное пособие', 1, 608.00, 10, 4, 25, 12, 'Пособие выступает дополнением ко второму тому учебника «Новый практический курс китайского языка» (под редакцией Лю Сюня). ', '20.jpg', 20);
INSERT INTO public.tovar (article, name, id_unit, price, id_manufacturer, id_category, discount, quantity_in_stock, description, image, id) VALUES ('K999T1', 'Мастер и Маргарите', 1, 650.00, 3, 1, 30, 14, 'Роман о визите дьявола в Москву 1930-х годов', '29493ebe.jpg', 21);


--
-- TOC entry 5038 (class 0 OID 26050)
-- Dependencies: 239
-- Data for Name: tovar_supplier; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (1, 1);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (2, 2);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (3, 3);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (4, 4);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (5, 5);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (6, 6);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (7, 7);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (8, 8);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (9, 8);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (10, 9);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (11, 10);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (12, 11);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (13, 12);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (14, 13);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (15, 15);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (15, 14);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (16, 13);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (17, 16);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (17, 17);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (17, 18);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (18, 19);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (19, 20);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (19, 21);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (20, 22);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (20, 23);
INSERT INTO public.tovar_supplier (id_tovar, id_supplier) VALUES (21, 1);


--
-- TOC entry 5019 (class 0 OID 25919)
-- Dependencies: 220
-- Data for Name: unit; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.unit (name, id) VALUES ('шт.', 1);


--
-- TOC entry 5031 (class 0 OID 25973)
-- Dependencies: 232
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public."user" (id_role, surname, name, patronymic, login, password, id) VALUES (1, 'Никифорова', 'Анна', 'Семеновна', '94d5ous@gmail.com', 'uzWC67', 1);
INSERT INTO public."user" (id_role, surname, name, patronymic, login, password, id) VALUES (1, 'Стелина', 'Евгения', 'Петровна', 'uth4iz@mail.com', '2L6KZG', 2);
INSERT INTO public."user" (id_role, surname, name, patronymic, login, password, id) VALUES (1, 'Михайлюк', 'Анна', 'Вячеславовна', '5d4zbu@tutanota.com', 'rwVDh9', 3);
INSERT INTO public."user" (id_role, surname, name, patronymic, login, password, id) VALUES (2, 'Ситдикова', 'Елена', 'Анатольевна', 'ptec8ym@yahoo.com', 'LdNyos', 4);
INSERT INTO public."user" (id_role, surname, name, patronymic, login, password, id) VALUES (2, 'Ворсин', 'Петр', 'Евгеньевич', '1qz4kw@mail.com', 'gynQMT', 5);
INSERT INTO public."user" (id_role, surname, name, patronymic, login, password, id) VALUES (2, 'Старикова', 'Елена', 'Павловна', '4np6se@mail.com', 'AtnDjr', 6);
INSERT INTO public."user" (id_role, surname, name, patronymic, login, password, id) VALUES (3, 'Никифорова', 'Весения', 'Николаевна', 'yzls62@outlook.com', 'JlFRCZ', 7);
INSERT INTO public."user" (id_role, surname, name, patronymic, login, password, id) VALUES (3, 'Сазонов', 'Руслан', 'Германович', '1diph5e@tutanota.com', '8ntwUp', 8);
INSERT INTO public."user" (id_role, surname, name, patronymic, login, password, id) VALUES (3, 'Одинцов', 'Серафим', 'Артёмович', 'tjde7c@yahoo.com', 'YOyhfR', 9);
INSERT INTO public."user" (id_role, surname, name, patronymic, login, password, id) VALUES (3, 'Степанов', 'Михаил', 'Артёмович', 'wpmrc3do@tutanota.com', 'RSbvHv', 10);


--
-- TOC entry 5061 (class 0 OID 0)
-- Dependencies: 225
-- Name: category_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.category_id_seq', 1, false);


--
-- TOC entry 5062 (class 0 OID 0)
-- Dependencies: 233
-- Name: city_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.city_id_seq', 1, false);


--
-- TOC entry 5063 (class 0 OID 0)
-- Dependencies: 223
-- Name: manufacturer_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.manufacturer_id_seq', 1, false);


--
-- TOC entry 5064 (class 0 OID 0)
-- Dependencies: 242
-- Name: order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_id_seq', 1, false);


--
-- TOC entry 5065 (class 0 OID 0)
-- Dependencies: 240
-- Name: point_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.point_id_seq', 1, false);


--
-- TOC entry 5066 (class 0 OID 0)
-- Dependencies: 227
-- Name: role_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.role_id_seq', 1, false);


--
-- TOC entry 5067 (class 0 OID 0)
-- Dependencies: 229
-- Name: status_order_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.status_order_id_seq', 1, false);


--
-- TOC entry 5068 (class 0 OID 0)
-- Dependencies: 235
-- Name: street_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.street_id_seq', 1, false);


--
-- TOC entry 5069 (class 0 OID 0)
-- Dependencies: 221
-- Name: supplier_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.supplier_id_seq', 1, false);


--
-- TOC entry 5070 (class 0 OID 0)
-- Dependencies: 237
-- Name: tovar_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tovar_id_seq', 1, false);


--
-- TOC entry 5071 (class 0 OID 0)
-- Dependencies: 219
-- Name: unit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.unit_id_seq', 1, false);


--
-- TOC entry 5072 (class 0 OID 0)
-- Dependencies: 231
-- Name: user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_id_seq', 1, false);


--
-- TOC entry 4837 (class 2606 OID 25953)
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (id);


--
-- TOC entry 4845 (class 2606 OID 25998)
-- Name: city city_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.city
    ADD CONSTRAINT city_pkey PRIMARY KEY (id);


--
-- TOC entry 4835 (class 2606 OID 25944)
-- Name: manufacturer manufacturer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturer
    ADD CONSTRAINT manufacturer_pkey PRIMARY KEY (id);


--
-- TOC entry 4857 (class 2606 OID 26118)
-- Name: order_item order_item_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT order_item_pkey PRIMARY KEY (id_order, id_tovar);


--
-- TOC entry 4855 (class 2606 OID 26095)
-- Name: order order_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_pkey PRIMARY KEY (id);


--
-- TOC entry 4853 (class 2606 OID 26076)
-- Name: point point_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.point
    ADD CONSTRAINT point_pkey PRIMARY KEY (id);


--
-- TOC entry 4839 (class 2606 OID 25962)
-- Name: role role_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT role_pkey PRIMARY KEY (id);


--
-- TOC entry 4841 (class 2606 OID 25971)
-- Name: status_order status_order_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.status_order
    ADD CONSTRAINT status_order_pkey PRIMARY KEY (id);


--
-- TOC entry 4847 (class 2606 OID 26008)
-- Name: street street_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.street
    ADD CONSTRAINT street_pkey PRIMARY KEY (id);


--
-- TOC entry 4833 (class 2606 OID 25935)
-- Name: supplier supplier_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.supplier
    ADD CONSTRAINT supplier_pkey PRIMARY KEY (id);


--
-- TOC entry 4849 (class 2606 OID 26033)
-- Name: tovar tovar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tovar
    ADD CONSTRAINT tovar_pkey PRIMARY KEY (id);


--
-- TOC entry 4851 (class 2606 OID 26056)
-- Name: tovar_supplier tovar_supplier_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tovar_supplier
    ADD CONSTRAINT tovar_supplier_pkey PRIMARY KEY (id_tovar, id_supplier);


--
-- TOC entry 4831 (class 2606 OID 25926)
-- Name: unit unit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.unit
    ADD CONSTRAINT unit_pkey PRIMARY KEY (id);


--
-- TOC entry 4843 (class 2606 OID 25984)
-- Name: user user_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_pkey PRIMARY KEY (id);


--
-- TOC entry 4866 (class 2606 OID 26096)
-- Name: order order_id_point_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_id_point_fkey FOREIGN KEY (id_point) REFERENCES public.point(id) NOT VALID;


--
-- TOC entry 4867 (class 2606 OID 26106)
-- Name: order order_id_status_order_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_id_status_order_fkey FOREIGN KEY (id_status_order) REFERENCES public.status_order(id) NOT VALID;


--
-- TOC entry 4868 (class 2606 OID 26101)
-- Name: order order_id_user_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_id_user_fkey FOREIGN KEY (id_user) REFERENCES public."user"(id) NOT VALID;


--
-- TOC entry 4869 (class 2606 OID 26119)
-- Name: order_item order_item_id_order_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT order_item_id_order_fkey FOREIGN KEY (id_order) REFERENCES public."order"(id) NOT VALID;


--
-- TOC entry 4870 (class 2606 OID 26124)
-- Name: order_item order_item_id_tovar_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_item
    ADD CONSTRAINT order_item_id_tovar_fkey FOREIGN KEY (id_tovar) REFERENCES public.tovar(id) NOT VALID;


--
-- TOC entry 4865 (class 2606 OID 26077)
-- Name: point point_id_street_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.point
    ADD CONSTRAINT point_id_street_fkey FOREIGN KEY (id_street) REFERENCES public.street(id);


--
-- TOC entry 4859 (class 2606 OID 26009)
-- Name: street street_id_city_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.street
    ADD CONSTRAINT street_id_city_fkey FOREIGN KEY (id_city) REFERENCES public.city(id) NOT VALID;


--
-- TOC entry 4860 (class 2606 OID 26045)
-- Name: tovar tovar_id_category_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tovar
    ADD CONSTRAINT tovar_id_category_fkey FOREIGN KEY (id_category) REFERENCES public.category(id) NOT VALID;


--
-- TOC entry 4861 (class 2606 OID 26040)
-- Name: tovar tovar_id_manufacturer_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tovar
    ADD CONSTRAINT tovar_id_manufacturer_fkey FOREIGN KEY (id_manufacturer) REFERENCES public.manufacturer(id) NOT VALID;


--
-- TOC entry 4862 (class 2606 OID 26035)
-- Name: tovar tovar_id_unit_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tovar
    ADD CONSTRAINT tovar_id_unit_fkey FOREIGN KEY (id_unit) REFERENCES public.unit(id) NOT VALID;


--
-- TOC entry 4863 (class 2606 OID 26062)
-- Name: tovar_supplier tovar_supplier_id_supplier_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tovar_supplier
    ADD CONSTRAINT tovar_supplier_id_supplier_fkey FOREIGN KEY (id_supplier) REFERENCES public.supplier(id) NOT VALID;


--
-- TOC entry 4864 (class 2606 OID 26057)
-- Name: tovar_supplier tovar_supplier_id_tovar_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tovar_supplier
    ADD CONSTRAINT tovar_supplier_id_tovar_fkey FOREIGN KEY (id_tovar) REFERENCES public.tovar(id) NOT VALID;


--
-- TOC entry 4858 (class 2606 OID 25985)
-- Name: user user_id_role_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_id_role_fkey FOREIGN KEY (id_role) REFERENCES public.role(id) NOT VALID;


-- Completed on 2026-11-26 01:59:19

--
-- PostgreSQL database dump complete
--

\unrestrict oWsgCIQXx2nkerfemBDhFvhSXegdBnYDWVFqbypdjysQdaJzSoeJ8PKIbdMYEKI

