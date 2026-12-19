--
-- PostgreSQL database dump
--

\restrict X0cL0En9dUixmuKSgOz1jqO8cp2vRNghavYLRwzDgx8zgAgP11ebvWcP7BmLZYB

-- Dumped from database version 17.10
-- Dumped by pg_dump version 17.10

-- Started on 2026-12-15 07:53:28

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

--
-- TOC entry 6 (class 2615 OID 16708)
-- Name: retail; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA retail;


ALTER SCHEMA retail OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 218 (class 1259 OID 16709)
-- Name: sales; Type: TABLE; Schema: retail; Owner: postgres
--

CREATE TABLE retail.sales (
    sale_id character varying(20) NOT NULL,
    sale_date date NOT NULL,
    customer_id character varying(20) NOT NULL,
    product_id character varying(20) NOT NULL,
    product_category character varying(50) NOT NULL,
    store_id character varying(20) NOT NULL,
    region character varying(50) NOT NULL,
    quantity_sold integer NOT NULL,
    unit_price numeric(12,2) NOT NULL,
    payment_method character varying(50) NOT NULL,
    returned boolean NOT NULL,
    total_sale_amount numeric(14,2) NOT NULL,
    CONSTRAINT chk_amount_positive CHECK ((total_sale_amount > (0)::numeric)),
    CONSTRAINT chk_price_positive CHECK ((unit_price > (0)::numeric)),
    CONSTRAINT chk_quantity_positive CHECK ((quantity_sold > 0)),
    CONSTRAINT chk_sales_calculation CHECK ((total_sale_amount = ((quantity_sold)::numeric * unit_price))),
    CONSTRAINT chk_valid_category CHECK (((product_category)::text = ANY ((ARRAY['Electronics'::character varying, 'Grocery'::character varying, 'Clothing'::character varying, 'Home'::character varying, 'Toys'::character varying])::text[]))),
    CONSTRAINT chk_valid_payment CHECK (((payment_method)::text = ANY ((ARRAY['Credit Card'::character varying, 'Net Banking'::character varying, 'UPI'::character varying, 'Cash'::character varying])::text[]))),
    CONSTRAINT chk_valid_region CHECK (((region)::text = ANY ((ARRAY['North'::character varying, 'South'::character varying, 'East'::character varying, 'West'::character varying])::text[])))
);


ALTER TABLE retail.sales OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16721)
-- Name: vw_sales_analysis; Type: VIEW; Schema: retail; Owner: postgres
--

CREATE VIEW retail.vw_sales_analysis AS
 SELECT sale_id,
    sale_date,
    customer_id,
    product_id,
    product_category,
    store_id,
    region,
    quantity_sold,
    unit_price,
    payment_method,
    returned,
    total_sale_amount,
    (EXTRACT(year FROM sale_date))::integer AS sale_year,
    (EXTRACT(quarter FROM sale_date))::integer AS sale_quarter,
    (EXTRACT(month FROM sale_date))::integer AS sale_month,
    to_char((sale_date)::timestamp with time zone, 'FMMonth'::text) AS month_name,
    (date_trunc('month'::text, (sale_date)::timestamp with time zone))::date AS month_start,
    (date_trunc('quarter'::text, (sale_date)::timestamp with time zone))::date AS quarter_start,
    to_char((sale_date)::timestamp with time zone, 'FMDay'::text) AS day_name,
        CASE
            WHEN (returned = true) THEN 1
            ELSE 0
        END AS return_flag,
        CASE
            WHEN (returned = true) THEN total_sale_amount
            ELSE (0)::numeric
        END AS returned_sales_amount,
        CASE
            WHEN (returned = false) THEN total_sale_amount
            ELSE (0)::numeric
        END AS non_returned_sales_amount
   FROM retail.sales s;


ALTER VIEW retail.vw_sales_analysis OWNER TO postgres;

--
-- TOC entry 4754 (class 2606 OID 16713)
-- Name: sales pk_sales; Type: CONSTRAINT; Schema: retail; Owner: postgres
--

ALTER TABLE ONLY retail.sales
    ADD CONSTRAINT pk_sales PRIMARY KEY (sale_id);


-- Completed on 2026-12-15 07:53:29

--
-- PostgreSQL database dump complete
--

\unrestrict X0cL0En9dUixmuKSgOz1jqO8cp2vRNghavYLRwzDgx8zgAgP11ebvWcP7BmLZYB

