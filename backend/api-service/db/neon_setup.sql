-- e-commerce-mvp: schema (same result as running migrations/) + demo products.
-- Run once on an empty Neon database (e.g. paste into the Neon SQL Editor).
-- Includes the pgmigrations rows so 'npm run migrate' sees all migrations as already applied.


CREATE TABLE public.favorites (
    user_id integer NOT NULL,
    product_id integer NOT NULL
);

CREATE TABLE public.orders (
    id integer NOT NULL,
    user_id integer NOT NULL
);

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;

CREATE TABLE public.orders_products (
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity integer NOT NULL,
    CONSTRAINT orders_products_quantity_check CHECK ((quantity > 0))
);

CREATE TABLE public.pgmigrations (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    run_on timestamp without time zone NOT NULL
);

CREATE SEQUENCE public.pgmigrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.pgmigrations_id_seq OWNED BY public.pgmigrations.id;

CREATE TABLE public.products (
    id integer NOT NULL,
    title text NOT NULL,
    description text NOT NULL,
    price numeric(10,2) NOT NULL
);

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;

CREATE TABLE public.users (
    id integer NOT NULL,
    email text NOT NULL,
    name text NOT NULL,
    password text NOT NULL,
    email_verified boolean DEFAULT false NOT NULL
);

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);

ALTER TABLE ONLY public.pgmigrations ALTER COLUMN id SET DEFAULT nextval('public.pgmigrations_id_seq'::regclass);

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);

ALTER TABLE ONLY public.favorites
    ADD CONSTRAINT favorites_pkey PRIMARY KEY (user_id, product_id);

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);

ALTER TABLE ONLY public.orders_products
    ADD CONSTRAINT orders_products_pkey PRIMARY KEY (order_id, product_id);

ALTER TABLE ONLY public.pgmigrations
    ADD CONSTRAINT pgmigrations_pkey PRIMARY KEY (id);

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);

ALTER TABLE ONLY public.favorites
    ADD CONSTRAINT favorites_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.favorites
    ADD CONSTRAINT favorites_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.orders_products
    ADD CONSTRAINT orders_products_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.orders_products
    ADD CONSTRAINT orders_products_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

-- Migration history
INSERT INTO public.pgmigrations (name, run_on) VALUES
  ('1754843581242_create-users-table', NOW()),
  ('1754843707227_create-products-table', NOW()),
  ('1754843925887_create-orders-table', NOW()),
  ('1754844044600_create-orders-products-table', NOW()),
  ('1754908207707_add-email-verified-column-to-users', NOW()),
  ('1755270970789_create-favorites-table', NOW())
;

-- Demo products (every login gets the "user" role and only "admin" can create products,
-- so the hosted demo needs some seeded data)
INSERT INTO public.products (title, description, price) VALUES
  ('Wireless Headphones', 'Over-ear Bluetooth headphones with 30-hour battery life.', 79.99),
  ('Mechanical Keyboard', 'Compact 75% keyboard with hot-swappable switches.', 89.00),
  ('USB-C Hub', '7-in-1 hub with HDMI, SD card reader and 100W pass-through.', 34.50),
  ('Ergonomic Mouse', 'Vertical mouse designed to reduce wrist strain.', 29.99),
  ('27" Monitor', '1440p IPS display with slim bezels.', 249.00),
  ('Laptop Stand', 'Adjustable aluminium stand for 11-17" laptops.', 39.95),
  ('Webcam 1080p', 'Full HD webcam with built-in privacy shutter.', 49.99),
  ('Desk Lamp', 'LED lamp with adjustable colour temperature.', 24.99),
  ('Portable SSD 1TB', 'Pocket-sized SSD with up to 1,000 MB/s transfers.', 99.00),
  ('Smart Water Bottle', 'Insulated bottle that reminds you to drink.', 19.99),
  ('Noise Machine', 'White noise machine with 20 soothing sounds.', 27.50),
  ('Backpack', 'Water-resistant laptop backpack with USB charging port.', 54.00);
