--
-- PostgreSQL database dump
--

\restrict T00eMbPtFNCkg1ALWBLAw3kjPL6NZxcBYCwFedee1F7LCGV1I4Dr1QtJmW1MIM3

-- Dumped from database version 17.11 (Debian 17.11-1.pgdg13+2)
-- Dumped by pg_dump version 17.11 (Debian 17.11-1.pgdg13+2)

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
-- Name: alembic_version; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.alembic_version (
    version_num character varying(32) NOT NULL
);


ALTER TABLE public.alembic_version OWNER TO postgres2;

--
-- Name: asset; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.asset (
    id integer NOT NULL,
    name character varying(1500) NOT NULL,
    uri character varying(1500) NOT NULL,
    "group" character varying(1500) NOT NULL,
    extra json NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.asset OWNER TO postgres2;

--
-- Name: asset_active; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.asset_active (
    name character varying(1500) NOT NULL,
    uri character varying(1500) NOT NULL
);


ALTER TABLE public.asset_active OWNER TO postgres2;

--
-- Name: asset_alias; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.asset_alias (
    id integer NOT NULL,
    name character varying(1500) NOT NULL,
    "group" character varying(1500) NOT NULL
);


ALTER TABLE public.asset_alias OWNER TO postgres2;

--
-- Name: asset_alias_asset; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.asset_alias_asset (
    alias_id integer NOT NULL,
    asset_id integer NOT NULL
);


ALTER TABLE public.asset_alias_asset OWNER TO postgres2;

--
-- Name: asset_alias_asset_event; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.asset_alias_asset_event (
    alias_id integer NOT NULL,
    event_id integer NOT NULL
);


ALTER TABLE public.asset_alias_asset_event OWNER TO postgres2;

--
-- Name: asset_alias_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.asset_alias_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.asset_alias_id_seq OWNER TO postgres2;

--
-- Name: asset_alias_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.asset_alias_id_seq OWNED BY public.asset_alias.id;


--
-- Name: asset_dag_run_queue; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.asset_dag_run_queue (
    asset_id integer NOT NULL,
    target_dag_id character varying(250) NOT NULL,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.asset_dag_run_queue OWNER TO postgres2;

--
-- Name: asset_event; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.asset_event (
    id integer NOT NULL,
    asset_id integer NOT NULL,
    extra json NOT NULL,
    source_task_id character varying(250),
    source_dag_id character varying(250),
    source_run_id character varying(250),
    source_map_index integer DEFAULT '-1'::integer,
    "timestamp" timestamp with time zone NOT NULL
);


ALTER TABLE public.asset_event OWNER TO postgres2;

--
-- Name: asset_event_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.asset_event_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.asset_event_id_seq OWNER TO postgres2;

--
-- Name: asset_event_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.asset_event_id_seq OWNED BY public.asset_event.id;


--
-- Name: asset_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.asset_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.asset_id_seq OWNER TO postgres2;

--
-- Name: asset_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.asset_id_seq OWNED BY public.asset.id;


--
-- Name: asset_trigger; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.asset_trigger (
    asset_id integer NOT NULL,
    trigger_id integer NOT NULL
);


ALTER TABLE public.asset_trigger OWNER TO postgres2;

--
-- Name: backfill; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.backfill (
    id integer NOT NULL,
    dag_id character varying(250) NOT NULL,
    from_date timestamp with time zone NOT NULL,
    to_date timestamp with time zone NOT NULL,
    dag_run_conf json NOT NULL,
    is_paused boolean,
    reprocess_behavior character varying(250) NOT NULL,
    max_active_runs integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    completed_at timestamp with time zone,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.backfill OWNER TO postgres2;

--
-- Name: backfill_dag_run; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.backfill_dag_run (
    id integer NOT NULL,
    backfill_id integer NOT NULL,
    dag_run_id integer,
    exception_reason character varying(250),
    logical_date timestamp with time zone NOT NULL,
    sort_ordinal integer NOT NULL
);


ALTER TABLE public.backfill_dag_run OWNER TO postgres2;

--
-- Name: backfill_dag_run_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.backfill_dag_run_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.backfill_dag_run_id_seq OWNER TO postgres2;

--
-- Name: backfill_dag_run_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.backfill_dag_run_id_seq OWNED BY public.backfill_dag_run.id;


--
-- Name: backfill_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.backfill_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.backfill_id_seq OWNER TO postgres2;

--
-- Name: backfill_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.backfill_id_seq OWNED BY public.backfill.id;


--
-- Name: callback_request; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.callback_request (
    id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    priority_weight integer NOT NULL,
    callback_data jsonb NOT NULL,
    callback_type character varying(20) NOT NULL
);


ALTER TABLE public.callback_request OWNER TO postgres2;

--
-- Name: callback_request_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.callback_request_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.callback_request_id_seq OWNER TO postgres2;

--
-- Name: callback_request_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.callback_request_id_seq OWNED BY public.callback_request.id;


--
-- Name: connection; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.connection (
    id integer NOT NULL,
    conn_id character varying(250) NOT NULL,
    conn_type character varying(500) NOT NULL,
    description text,
    host character varying(500),
    schema character varying(500),
    login text,
    password text,
    port integer,
    is_encrypted boolean,
    is_extra_encrypted boolean,
    extra text
);


ALTER TABLE public.connection OWNER TO postgres2;

--
-- Name: connection_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.connection_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.connection_id_seq OWNER TO postgres2;

--
-- Name: connection_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.connection_id_seq OWNED BY public.connection.id;


--
-- Name: dag; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag (
    dag_id character varying(250) NOT NULL,
    is_paused boolean,
    is_stale boolean,
    last_parsed_time timestamp with time zone,
    last_expired timestamp with time zone,
    fileloc character varying(2000),
    relative_fileloc character varying(2000),
    bundle_name character varying(250),
    bundle_version character varying(200),
    owners character varying(2000),
    dag_display_name character varying(2000),
    description text,
    timetable_summary text,
    timetable_description character varying(1000),
    asset_expression json,
    max_active_tasks integer NOT NULL,
    max_active_runs integer,
    max_consecutive_failed_dag_runs integer NOT NULL,
    has_task_concurrency_limits boolean NOT NULL,
    has_import_errors boolean DEFAULT false,
    next_dagrun timestamp with time zone,
    next_dagrun_data_interval_start timestamp with time zone,
    next_dagrun_data_interval_end timestamp with time zone,
    next_dagrun_create_after timestamp with time zone
);


ALTER TABLE public.dag OWNER TO postgres2;

--
-- Name: dag_bundle; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_bundle (
    name character varying(250) NOT NULL,
    active boolean,
    version character varying(200),
    last_refreshed timestamp with time zone
);


ALTER TABLE public.dag_bundle OWNER TO postgres2;

--
-- Name: dag_code; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_code (
    id uuid NOT NULL,
    dag_id character varying(250) NOT NULL,
    fileloc character varying(2000) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    last_updated timestamp with time zone NOT NULL,
    source_code text NOT NULL,
    source_code_hash character varying(32) NOT NULL,
    dag_version_id uuid NOT NULL
);


ALTER TABLE public.dag_code OWNER TO postgres2;

--
-- Name: dag_owner_attributes; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_owner_attributes (
    dag_id character varying(250) NOT NULL,
    owner character varying(500) NOT NULL,
    link character varying(500) NOT NULL
);


ALTER TABLE public.dag_owner_attributes OWNER TO postgres2;

--
-- Name: dag_priority_parsing_request; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_priority_parsing_request (
    id character varying(32) NOT NULL,
    bundle_name character varying(250) NOT NULL,
    relative_fileloc character varying(2000) NOT NULL
);


ALTER TABLE public.dag_priority_parsing_request OWNER TO postgres2;

--
-- Name: dag_run; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_run (
    id integer NOT NULL,
    dag_id character varying(250) NOT NULL,
    queued_at timestamp with time zone,
    logical_date timestamp with time zone,
    start_date timestamp with time zone,
    end_date timestamp with time zone,
    state character varying(50),
    run_id character varying(250) NOT NULL,
    creating_job_id integer,
    run_type character varying(50) NOT NULL,
    triggered_by character varying(50),
    conf jsonb,
    data_interval_start timestamp with time zone,
    data_interval_end timestamp with time zone,
    run_after timestamp with time zone NOT NULL,
    last_scheduling_decision timestamp with time zone,
    log_template_id integer,
    updated_at timestamp with time zone,
    clear_number integer DEFAULT 0 NOT NULL,
    backfill_id integer,
    bundle_version character varying(250),
    scheduled_by_job_id integer,
    context_carrier jsonb,
    span_status character varying(250) DEFAULT 'not_started'::character varying NOT NULL,
    created_dag_version_id uuid
);


ALTER TABLE public.dag_run OWNER TO postgres2;

--
-- Name: dag_run_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.dag_run_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dag_run_id_seq OWNER TO postgres2;

--
-- Name: dag_run_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.dag_run_id_seq OWNED BY public.dag_run.id;


--
-- Name: dag_run_note; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_run_note (
    user_id character varying(128),
    dag_run_id integer NOT NULL,
    content character varying(1000),
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.dag_run_note OWNER TO postgres2;

--
-- Name: dag_schedule_asset_alias_reference; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_schedule_asset_alias_reference (
    alias_id integer NOT NULL,
    dag_id character varying(250) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.dag_schedule_asset_alias_reference OWNER TO postgres2;

--
-- Name: dag_schedule_asset_name_reference; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_schedule_asset_name_reference (
    name character varying(1500) NOT NULL,
    dag_id character varying(250) NOT NULL,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.dag_schedule_asset_name_reference OWNER TO postgres2;

--
-- Name: dag_schedule_asset_reference; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_schedule_asset_reference (
    asset_id integer NOT NULL,
    dag_id character varying(250) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.dag_schedule_asset_reference OWNER TO postgres2;

--
-- Name: dag_schedule_asset_uri_reference; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_schedule_asset_uri_reference (
    uri character varying(1500) NOT NULL,
    dag_id character varying(250) NOT NULL,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.dag_schedule_asset_uri_reference OWNER TO postgres2;

--
-- Name: dag_tag; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_tag (
    name character varying(100) NOT NULL,
    dag_id character varying(250) NOT NULL
);


ALTER TABLE public.dag_tag OWNER TO postgres2;

--
-- Name: dag_version; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_version (
    id uuid NOT NULL,
    version_number integer NOT NULL,
    dag_id character varying(250) NOT NULL,
    bundle_name character varying(250),
    bundle_version character varying(250),
    created_at timestamp with time zone NOT NULL,
    last_updated timestamp with time zone NOT NULL
);


ALTER TABLE public.dag_version OWNER TO postgres2;

--
-- Name: dag_warning; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dag_warning (
    dag_id character varying(250) NOT NULL,
    warning_type character varying(50) NOT NULL,
    message text NOT NULL,
    "timestamp" timestamp with time zone NOT NULL
);


ALTER TABLE public.dag_warning OWNER TO postgres2;

--
-- Name: dagrun_asset_event; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.dagrun_asset_event (
    dag_run_id integer NOT NULL,
    event_id integer NOT NULL
);


ALTER TABLE public.dagrun_asset_event OWNER TO postgres2;

--
-- Name: deadline; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.deadline (
    id uuid NOT NULL,
    dag_id character varying(250),
    dagrun_id integer,
    deadline timestamp without time zone NOT NULL,
    callback character varying(500) NOT NULL,
    callback_kwargs json
);


ALTER TABLE public.deadline OWNER TO postgres2;

--
-- Name: import_error; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.import_error (
    id integer NOT NULL,
    "timestamp" timestamp with time zone,
    filename character varying(1024),
    bundle_name character varying(250),
    stacktrace text
);


ALTER TABLE public.import_error OWNER TO postgres2;

--
-- Name: import_error_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.import_error_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.import_error_id_seq OWNER TO postgres2;

--
-- Name: import_error_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.import_error_id_seq OWNED BY public.import_error.id;


--
-- Name: job; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.job (
    id integer NOT NULL,
    dag_id character varying(250),
    state character varying(20),
    job_type character varying(30),
    start_date timestamp with time zone,
    end_date timestamp with time zone,
    latest_heartbeat timestamp with time zone,
    executor_class character varying(500),
    hostname character varying(500),
    unixname character varying(1000)
);


ALTER TABLE public.job OWNER TO postgres2;

--
-- Name: job_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.job_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.job_id_seq OWNER TO postgres2;

--
-- Name: job_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.job_id_seq OWNED BY public.job.id;


--
-- Name: log; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.log (
    id integer NOT NULL,
    dttm timestamp with time zone,
    dag_id character varying(250),
    task_id character varying(250),
    map_index integer,
    event character varying(60),
    logical_date timestamp with time zone,
    run_id character varying(250),
    owner character varying(500),
    owner_display_name character varying(500),
    extra text,
    try_number integer
);


ALTER TABLE public.log OWNER TO postgres2;

--
-- Name: log_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.log_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.log_id_seq OWNER TO postgres2;

--
-- Name: log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.log_id_seq OWNED BY public.log.id;


--
-- Name: log_template; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.log_template (
    id integer NOT NULL,
    filename text NOT NULL,
    elasticsearch_id text NOT NULL,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE public.log_template OWNER TO postgres2;

--
-- Name: log_template_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.log_template_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.log_template_id_seq OWNER TO postgres2;

--
-- Name: log_template_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.log_template_id_seq OWNED BY public.log_template.id;


--
-- Name: rendered_task_instance_fields; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.rendered_task_instance_fields (
    dag_id character varying(250) NOT NULL,
    task_id character varying(250) NOT NULL,
    run_id character varying(250) NOT NULL,
    map_index integer DEFAULT '-1'::integer NOT NULL,
    rendered_fields json NOT NULL,
    k8s_pod_yaml json
);


ALTER TABLE public.rendered_task_instance_fields OWNER TO postgres2;

--
-- Name: serialized_dag; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.serialized_dag (
    id uuid NOT NULL,
    dag_id character varying(250) NOT NULL,
    data json,
    data_compressed bytea,
    created_at timestamp with time zone NOT NULL,
    last_updated timestamp with time zone NOT NULL,
    dag_hash character varying(32) NOT NULL,
    dag_version_id uuid NOT NULL
);


ALTER TABLE public.serialized_dag OWNER TO postgres2;

--
-- Name: slot_pool; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.slot_pool (
    id integer NOT NULL,
    pool character varying(256),
    slots integer,
    description text,
    include_deferred boolean NOT NULL
);


ALTER TABLE public.slot_pool OWNER TO postgres2;

--
-- Name: slot_pool_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.slot_pool_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.slot_pool_id_seq OWNER TO postgres2;

--
-- Name: slot_pool_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.slot_pool_id_seq OWNED BY public.slot_pool.id;


--
-- Name: task_instance; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.task_instance (
    id uuid NOT NULL,
    task_id character varying(250) NOT NULL,
    dag_id character varying(250) NOT NULL,
    run_id character varying(250) NOT NULL,
    map_index integer DEFAULT '-1'::integer NOT NULL,
    start_date timestamp with time zone,
    end_date timestamp with time zone,
    duration double precision,
    state character varying(20),
    try_number integer,
    max_tries integer DEFAULT '-1'::integer,
    hostname character varying(1000),
    unixname character varying(1000),
    pool character varying(256) NOT NULL,
    pool_slots integer NOT NULL,
    queue character varying(256),
    priority_weight integer,
    operator character varying(1000),
    custom_operator_name character varying(1000),
    queued_dttm timestamp with time zone,
    scheduled_dttm timestamp with time zone,
    queued_by_job_id integer,
    last_heartbeat_at timestamp with time zone,
    pid integer,
    executor character varying(1000),
    executor_config bytea,
    updated_at timestamp with time zone,
    rendered_map_index character varying(250),
    context_carrier jsonb,
    span_status character varying(250) DEFAULT 'not_started'::character varying NOT NULL,
    external_executor_id character varying(250),
    trigger_id integer,
    trigger_timeout timestamp with time zone,
    next_method character varying(1000),
    next_kwargs jsonb,
    task_display_name character varying(2000),
    dag_version_id uuid
);


ALTER TABLE public.task_instance OWNER TO postgres2;

--
-- Name: task_instance_history; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.task_instance_history (
    task_instance_id uuid NOT NULL,
    task_id character varying(250) NOT NULL,
    dag_id character varying(250) NOT NULL,
    run_id character varying(250) NOT NULL,
    map_index integer DEFAULT '-1'::integer NOT NULL,
    try_number integer NOT NULL,
    start_date timestamp with time zone,
    end_date timestamp with time zone,
    duration double precision,
    state character varying(20),
    max_tries integer DEFAULT '-1'::integer,
    hostname character varying(1000),
    unixname character varying(1000),
    pool character varying(256) NOT NULL,
    pool_slots integer NOT NULL,
    queue character varying(256),
    priority_weight integer,
    operator character varying(1000),
    custom_operator_name character varying(1000),
    queued_dttm timestamp with time zone,
    scheduled_dttm timestamp with time zone,
    queued_by_job_id integer,
    pid integer,
    executor character varying(1000),
    executor_config bytea,
    updated_at timestamp with time zone,
    rendered_map_index character varying(250),
    context_carrier jsonb,
    span_status character varying(250) DEFAULT 'not_started'::character varying NOT NULL,
    external_executor_id character varying(250),
    trigger_id integer,
    trigger_timeout timestamp without time zone,
    next_method character varying(1000),
    next_kwargs jsonb,
    task_display_name character varying(2000),
    dag_version_id uuid
);


ALTER TABLE public.task_instance_history OWNER TO postgres2;

--
-- Name: task_instance_note; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.task_instance_note (
    ti_id uuid NOT NULL,
    user_id character varying(128),
    content character varying(1000),
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.task_instance_note OWNER TO postgres2;

--
-- Name: task_map; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.task_map (
    dag_id character varying(250) NOT NULL,
    task_id character varying(250) NOT NULL,
    run_id character varying(250) NOT NULL,
    map_index integer NOT NULL,
    length integer NOT NULL,
    keys jsonb,
    CONSTRAINT ck_task_map_task_map_length_not_negative CHECK ((length >= 0))
);


ALTER TABLE public.task_map OWNER TO postgres2;

--
-- Name: task_outlet_asset_reference; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.task_outlet_asset_reference (
    asset_id integer NOT NULL,
    dag_id character varying(250) NOT NULL,
    task_id character varying(250) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


ALTER TABLE public.task_outlet_asset_reference OWNER TO postgres2;

--
-- Name: task_reschedule; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.task_reschedule (
    id integer NOT NULL,
    ti_id uuid NOT NULL,
    start_date timestamp with time zone NOT NULL,
    end_date timestamp with time zone NOT NULL,
    duration integer NOT NULL,
    reschedule_date timestamp with time zone NOT NULL
);


ALTER TABLE public.task_reschedule OWNER TO postgres2;

--
-- Name: task_reschedule_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.task_reschedule_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.task_reschedule_id_seq OWNER TO postgres2;

--
-- Name: task_reschedule_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.task_reschedule_id_seq OWNED BY public.task_reschedule.id;


--
-- Name: trigger; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.trigger (
    id integer NOT NULL,
    classpath character varying(1000) NOT NULL,
    kwargs text NOT NULL,
    created_date timestamp with time zone NOT NULL,
    triggerer_id integer
);


ALTER TABLE public.trigger OWNER TO postgres2;

--
-- Name: trigger_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.trigger_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.trigger_id_seq OWNER TO postgres2;

--
-- Name: trigger_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.trigger_id_seq OWNED BY public.trigger.id;


--
-- Name: variable; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.variable (
    id integer NOT NULL,
    key character varying(250),
    val text,
    description text,
    is_encrypted boolean
);


ALTER TABLE public.variable OWNER TO postgres2;

--
-- Name: variable_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres2
--

CREATE SEQUENCE public.variable_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.variable_id_seq OWNER TO postgres2;

--
-- Name: variable_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres2
--

ALTER SEQUENCE public.variable_id_seq OWNED BY public.variable.id;


--
-- Name: xcom; Type: TABLE; Schema: public; Owner: postgres2
--

CREATE TABLE public.xcom (
    dag_run_id integer NOT NULL,
    task_id character varying(250) NOT NULL,
    map_index integer DEFAULT '-1'::integer NOT NULL,
    key character varying(512) NOT NULL,
    dag_id character varying(250) NOT NULL,
    run_id character varying(250) NOT NULL,
    value jsonb,
    "timestamp" timestamp with time zone NOT NULL
);


ALTER TABLE public.xcom OWNER TO postgres2;

--
-- Name: asset id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset ALTER COLUMN id SET DEFAULT nextval('public.asset_id_seq'::regclass);


--
-- Name: asset_alias id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_alias ALTER COLUMN id SET DEFAULT nextval('public.asset_alias_id_seq'::regclass);


--
-- Name: asset_event id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_event ALTER COLUMN id SET DEFAULT nextval('public.asset_event_id_seq'::regclass);


--
-- Name: backfill id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.backfill ALTER COLUMN id SET DEFAULT nextval('public.backfill_id_seq'::regclass);


--
-- Name: backfill_dag_run id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.backfill_dag_run ALTER COLUMN id SET DEFAULT nextval('public.backfill_dag_run_id_seq'::regclass);


--
-- Name: callback_request id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.callback_request ALTER COLUMN id SET DEFAULT nextval('public.callback_request_id_seq'::regclass);


--
-- Name: connection id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.connection ALTER COLUMN id SET DEFAULT nextval('public.connection_id_seq'::regclass);


--
-- Name: dag_run id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_run ALTER COLUMN id SET DEFAULT nextval('public.dag_run_id_seq'::regclass);


--
-- Name: import_error id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.import_error ALTER COLUMN id SET DEFAULT nextval('public.import_error_id_seq'::regclass);


--
-- Name: job id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.job ALTER COLUMN id SET DEFAULT nextval('public.job_id_seq'::regclass);


--
-- Name: log id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.log ALTER COLUMN id SET DEFAULT nextval('public.log_id_seq'::regclass);


--
-- Name: log_template id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.log_template ALTER COLUMN id SET DEFAULT nextval('public.log_template_id_seq'::regclass);


--
-- Name: slot_pool id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.slot_pool ALTER COLUMN id SET DEFAULT nextval('public.slot_pool_id_seq'::regclass);


--
-- Name: task_reschedule id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_reschedule ALTER COLUMN id SET DEFAULT nextval('public.task_reschedule_id_seq'::regclass);


--
-- Name: trigger id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.trigger ALTER COLUMN id SET DEFAULT nextval('public.trigger_id_seq'::regclass);


--
-- Name: variable id; Type: DEFAULT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.variable ALTER COLUMN id SET DEFAULT nextval('public.variable_id_seq'::regclass);


--
-- Data for Name: alembic_version; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.alembic_version (version_num) FROM stdin;
29ce7909c52b
\.


--
-- Data for Name: asset; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.asset (id, name, uri, "group", extra, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: asset_active; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.asset_active (name, uri) FROM stdin;
\.


--
-- Data for Name: asset_alias; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.asset_alias (id, name, "group") FROM stdin;
\.


--
-- Data for Name: asset_alias_asset; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.asset_alias_asset (alias_id, asset_id) FROM stdin;
\.


--
-- Data for Name: asset_alias_asset_event; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.asset_alias_asset_event (alias_id, event_id) FROM stdin;
\.


--
-- Data for Name: asset_dag_run_queue; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.asset_dag_run_queue (asset_id, target_dag_id, created_at) FROM stdin;
\.


--
-- Data for Name: asset_event; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.asset_event (id, asset_id, extra, source_task_id, source_dag_id, source_run_id, source_map_index, "timestamp") FROM stdin;
\.


--
-- Data for Name: asset_trigger; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.asset_trigger (asset_id, trigger_id) FROM stdin;
\.


--
-- Data for Name: backfill; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.backfill (id, dag_id, from_date, to_date, dag_run_conf, is_paused, reprocess_behavior, max_active_runs, created_at, completed_at, updated_at) FROM stdin;
\.


--
-- Data for Name: backfill_dag_run; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.backfill_dag_run (id, backfill_id, dag_run_id, exception_reason, logical_date, sort_ordinal) FROM stdin;
\.


--
-- Data for Name: callback_request; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.callback_request (id, created_at, priority_weight, callback_data, callback_type) FROM stdin;
\.


--
-- Data for Name: connection; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.connection (id, conn_id, conn_type, description, host, schema, login, password, port, is_encrypted, is_extra_encrypted, extra) FROM stdin;
4	postgres_pipeline	postgres	\N	db	postgres	postgres2	gAAAAABrJxlcPPkvzjD337bsDMW9y2on8zO6_ZMRduZYiePjQS1490aBeqQ9kfZK4mMJCwYIKxuBfO13DWls3hXWgp85W0Xktg==	5432	t	f	\N
\.


--
-- Data for Name: dag; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag (dag_id, is_paused, is_stale, last_parsed_time, last_expired, fileloc, relative_fileloc, bundle_name, bundle_version, owners, dag_display_name, description, timetable_summary, timetable_description, asset_expression, max_active_tasks, max_active_runs, max_consecutive_failed_dag_runs, has_task_concurrency_limits, has_import_errors, next_dagrun, next_dagrun_data_interval_start, next_dagrun_data_interval_end, next_dagrun_create_after) FROM stdin;
pipeline_read	f	f	2026-12-20 03:48:43.654571+00	\N	/opt/airflow/dags/dags_pipeline.py	dags_pipeline.py	dags-folder	\N	airflow	\N	\N	0 0 * * *	At 00:00	null	16	16	0	f	f	2026-12-21 00:00:00+00	2026-12-21 00:00:00+00	2026-12-21 00:00:00+00	2026-12-21 00:00:00+00
\.


--
-- Data for Name: dag_bundle; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_bundle (name, active, version, last_refreshed) FROM stdin;
dags-folder	t	\N	2026-12-20 03:45:34.51332+00
\.


--
-- Data for Name: dag_code; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_code (id, dag_id, fileloc, created_at, last_updated, source_code, source_code_hash, dag_version_id) FROM stdin;
01a27394-a6a1-70da-8a51-1ae0a6bdc633	pipeline_read	/opt/airflow/dags/dags_pipeline.py	2026-12-14 08:04:11.553254+00	2026-12-14 08:04:11.553257+00	import sys\nfrom pathlib import Path\nruta_src=Path(__file__).parent.parent / "src"\nsys.path.insert(0,str(ruta_src))\nfrom pipeline import Main\nfrom read import Read\nfrom airflow.sdk import dag, task\nfrom airflow.providers.standard.sensors.filesystem import FileSensor\nfrom datetime import datetime\nimport logging\n\n@dag(\n    dag_id="pipeline_read",\n    start_date=datetime(2026,12,11),\n    schedule="@daily",\n    catchup=False,\n    tags=["orderflow","bronze","silver"]\n)\n\ndef pipeline_main():\n\n    @task()\n    def consultar():\n        try:\n            pipe_consultar=Read()\n            pipe_consultar.read_sql()\n            logging.info("Consulta Airflow Completado")\n        except Exception as e:\n            logging.error(f"Error Consulta: {e}")\n            raise\n\n    @task(\n        trigger_rule="all_success"\n    )\n    def bronze_pipeline():\n        try:\n            pipe_bronze=Main()\n            pipe_bronze.clean_data()\n            logging.info("Bronze Airflow Completado")\n        except Exception as e:\n            logging.error(f"Error Bronze Airflow: {e}")\n            raise\n\n    @task(\n        trigger_rule="all_success"\n    )\n    def features_pipeline():\n        try:\n            pipe_features=Main()\n            pipe_features.feature_engineering()\n            logging.info("Features Airflow Completado")\n\n        except Exception as e:\n            logging.error(f"Error Features Airflow: {e}")\n            raise\n\n    @task(\n        trigger_rule="all_success"\n    )\n    def silver_pipeline():\n\n        try:\n            pipe_silver=Main()\n            pipe_silver.modelos_train\n            logging.info("Silver Airflow Completado")\n\n        except Exception as e:\n            logging.error(f"Error Silver Airflow: {e}")\n            raise\n\n    sensor_silver=FileSensor(\n        task_id="sensor_silver",\n        filepath=Path(__file__).parent.parent / "data" / "processed" / "semanal.parquet",\n        poke_interval=30,\n        timeout=600,\n        mode="reschedule"\n        )\n\n    sensor_silver2=FileSensor(\n            task_id="sensor_silver2",\n            filepath=Path(__file__).parent.parent / "data" / "processed" / "semanal2.parquet",\n            poke_interval=30,\n            timeout=600,\n            mode="reschedule"\n            )\n\n    consultar_task = consultar()\n    bronze_task = bronze_pipeline()\n    features_task = features_pipeline()\n    silver_task = silver_pipeline()\n\n    consultar_task >> bronze_task >> features_task\n\n    features_task >> [sensor_silver, sensor_silver2]\n\n    [sensor_silver, sensor_silver2] >> silver_task\n\n\npipeline_main()	970c5f276956d95959d86c58bcce5e0b	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916d-6973-73fc-bcf0-e6f29cee0beb	pipeline_read	/opt/airflow/dags/dags_pipeline.py	2026-12-20 03:09:56.46739+00	2026-12-20 03:12:09.242435+00	import sys\nfrom pathlib import Path\nruta_src=Path(__file__).parent.parent / "src"\nsys.path.insert(0,str(ruta_src))\nfrom pipeline import Main\nfrom read import Read\nfrom airflow.sdk import dag, task\nfrom airflow.providers.standard.sensors.filesystem import FileSensor\nfrom datetime import datetime\nimport logging\n\n@dag(\n    dag_id="pipeline_read",\n    start_date=datetime(2026,12,11),\n    schedule="@daily",\n    catchup=False,\n    tags=["orderflow","bronze","silver"]\n)\n\ndef pipeline_main():\n\n    @task()\n    def consultar():\n        try:\n            pipe_consultar=Read()\n            pipe_consultar.read_sql()\n            logging.info("Consulta Airflow Completado")\n        except Exception as e:\n            logging.error(f"Error Consulta: {e}")\n            raise\n\n    @task(\n        trigger_rule="all_success"\n    )\n    def bronze_pipeline():\n        try:\n            pipe_bronze=Main()\n            pipe_bronze.clean_data()\n            logging.info("Bronze Airflow Completado")\n        except Exception as e:\n            logging.error(f"Error Bronze Airflow: {e}")\n            raise\n\n    @task(\n        trigger_rule="all_success"\n    )\n    def features_pipeline():\n        try:\n            pipe_features=Main()\n            pipe_features.feature_engineering()\n            logging.info("Features Airflow Completado")\n\n        except Exception as e:\n            logging.error(f"Error Features Airflow: {e}")\n            raise\n\n    @task(\n        trigger_rule="all_success"\n    )\n    def silver_pipeline():\n\n        try:\n            pipe_silver=Main()\n            pipe_silver.modelos_train\n            logging.info("Silver Airflow Completado")\n\n        except Exception as e:\n            logging.error(f"Error Silver Airflow: {e}")\n            raise\n\n    sensor_silver=FileSensor(\n        task_id="sensor_silver",\n        filepath="/opt/airflow/data/processed/semanal_features.parquet",\n        poke_interval=30,\n        timeout=600,\n        mode="reschedule"\n        )\n\n    sensor_silver2=FileSensor(\n            task_id="sensor_silver2",\n            filepath="/opt/airflow/data/processed/semanal2.parquet",\n            poke_interval=30,\n            timeout=600,\n            mode="reschedule"\n            )\n\n    consultar_task = consultar()\n    bronze_task = bronze_pipeline()\n    features_task = features_pipeline()\n    silver_task = silver_pipeline()\n\n    consultar_task >> bronze_task >> features_task\n\n    features_task >> [sensor_silver, sensor_silver2]\n\n    [sensor_silver, sensor_silver2] >> silver_task\n\n\npipeline_main()	4d32cc4e151cfee84adf66efacbb02e5	01a2916d-6972-712c-9c51-96735b1e2dd0
01a2917e-6840-7164-bb64-1a0d06c7ed82	pipeline_read	/opt/airflow/dags/dags_pipeline.py	2026-12-20 03:28:30.272549+00	2026-12-20 03:28:30.272552+00	import sys\nfrom pathlib import Path\nruta_src=Path(__file__).parent.parent / "src"\nsys.path.insert(0,str(ruta_src))\nfrom pipeline import Main\nfrom read import Read\nfrom airflow.sdk import dag, task\nfrom airflow.providers.standard.sensors.python import PythonSensor\nfrom datetime import datetime\nimport logging\n\n@dag(\n    dag_id="pipeline_read",\n    start_date=datetime(2026,12,11),\n    schedule="@daily",\n    catchup=False,\n    tags=["orderflow","bronze","silver"]\n)\n\ndef pipeline_main():\n\n    @task()\n    def consultar():\n        try:\n            pipe_consultar=Read()\n            pipe_consultar.read_sql()\n            logging.info("Consulta Airflow Completado")\n        except Exception as e:\n            logging.error(f"Error Consulta: {e}")\n            raise\n\n    @task(\n        trigger_rule="all_success"\n    )\n    def bronze_pipeline():\n        try:\n            pipe_bronze=Main()\n            pipe_bronze.clean_data()\n            logging.info("Bronze Airflow Completado")\n        except Exception as e:\n            logging.error(f"Error Bronze Airflow: {e}")\n            raise\n\n    @task(\n        trigger_rule="all_success"\n    )\n    def features_pipeline():\n        try:\n            pipe_features=Main()\n            pipe_features.feature_engineering()\n            logging.info("Features Airflow Completado")\n\n        except Exception as e:\n            logging.error(f"Error Features Airflow: {e}")\n            raise\n\n    @task(\n        trigger_rule="all_success"\n    )\n    def silver_pipeline():\n\n        try:\n            pipe_silver=Main()\n            pipe_silver.modelos_train\n            logging.info("Silver Airflow Completado")\n\n        except Exception as e:\n            logging.error(f"Error Silver Airflow: {e}")\n            raise\n\n    def archivo_existe(ruta):\n        return Path(ruta).is_file()\n\n\n    sensor_silver = PythonSensor(\n        task_id="sensor_silver",\n        python_callable=archivo_existe,\n        op_kwargs={\n        "ruta": "/opt/airflow/data/processed/semanal_features.parquet"\n        },\n        poke_interval=30,\n        timeout=600,\n        mode="reschedule"\n    )\n\n    sensor_silver2 = PythonSensor(\n        task_id="sensor_silver2",\n        python_callable=archivo_existe,\n        op_kwargs={\n        "ruta": "/opt/airflow/data/processed/semanal2.parquet"\n        },\n        poke_interval=30,\n        timeout=600,\n        mode="reschedule"\n    )\n\n    consultar_task = consultar()\n    bronze_task = bronze_pipeline()\n    features_task = features_pipeline()\n    silver_task = silver_pipeline()\n\n    consultar_task >> bronze_task >> features_task\n\n    features_task >> [sensor_silver, sensor_silver2]\n\n    [sensor_silver, sensor_silver2] >> silver_task\n\n\npipeline_main()	9efafa211ae8a1a36e6b272af8b036c7	01a2917e-683f-7c8e-804c-23ba09e66a36
\.


--
-- Data for Name: dag_owner_attributes; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_owner_attributes (dag_id, owner, link) FROM stdin;
\.


--
-- Data for Name: dag_priority_parsing_request; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_priority_parsing_request (id, bundle_name, relative_fileloc) FROM stdin;
\.


--
-- Data for Name: dag_run; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_run (id, dag_id, queued_at, logical_date, start_date, end_date, state, run_id, creating_job_id, run_type, triggered_by, conf, data_interval_start, data_interval_end, run_after, last_scheduling_decision, log_template_id, updated_at, clear_number, backfill_id, bundle_version, scheduled_by_job_id, context_carrier, span_status, created_dag_version_id) FROM stdin;
3	pipeline_read	2026-12-14 08:10:07.194357+00	\N	2026-12-14 08:10:07.743285+00	2026-12-14 08:10:12.805282+00	failed	manual__2026-12-14T08:10:06.956213+00:00_gm6IZDoz	\N	manual	CLI	{}	\N	\N	2026-12-14 08:10:06.956213+00	2026-12-14 08:10:12.802916+00	2	2026-12-14 08:10:12.806357+00	0	\N	\N	11	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
46	pipeline_read	2026-12-19 23:16:54.361168+00	\N	2026-12-19 23:16:55.341959+00	2026-12-19 23:17:05.399411+00	failed	manual__2026-12-19T23:16:54.161421+00:00_P2vZuDBC	\N	manual	CLI	{}	\N	\N	2026-12-19 23:16:54.161421+00	2026-12-19 23:17:05.397659+00	2	2026-12-19 23:17:05.399945+00	0	\N	\N	27	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
41	pipeline_read	2026-12-16 09:51:04.578652+00	\N	2026-12-16 09:51:04.797023+00	2026-12-16 09:51:15.979968+00	failed	manual__2026-12-16T09:51:04.371122+00:00_WnLud2fw	\N	manual	CLI	{}	\N	\N	2026-12-16 09:51:04.371122+00	2026-12-16 09:51:15.977668+00	2	2026-12-16 09:51:15.980931+00	0	\N	\N	21	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
4	pipeline_read	2026-12-14 08:16:52.949616+00	\N	2026-12-14 08:16:53.353843+00	2026-12-14 08:16:58.439255+00	failed	manual__2026-12-14T08:16:52.748702+00:00_mvNII102	\N	manual	CLI	{}	\N	\N	2026-12-14 08:16:52.748702+00	2026-12-14 08:16:58.437559+00	2	2026-12-14 08:16:58.439786+00	0	\N	\N	11	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
2	pipeline_read	2026-12-14 08:06:07.101914+00	2026-12-14 00:00:00+00	2026-12-14 08:06:07.11812+00	2026-12-14 08:06:12.643988+00	failed	scheduled__2026-12-14T00:00:00+00:00	9	scheduled	TIMETABLE	{}	2026-12-14 00:00:00+00	2026-12-14 00:00:00+00	2026-12-14 00:00:00+00	2026-12-14 08:06:12.641473+00	2	2026-12-14 08:06:12.645026+00	0	\N	\N	9	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
1	pipeline_read	2026-12-14 08:05:22.150572+00	\N	2026-12-14 08:06:07.118734+00	2026-12-14 08:06:12.650481+00	failed	manual__2026-12-14T08:05:21.943901+00:00_pgXMbtct	\N	manual	CLI	{}	\N	\N	2026-12-14 08:05:21.943901+00	2026-12-14 08:06:12.649084+00	2	2026-12-14 08:06:12.651198+00	0	\N	\N	9	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
40	pipeline_read	2026-12-16 09:35:54.557002+00	\N	2026-12-16 09:35:55.05722+00	2026-12-16 09:35:59.073709+00	failed	manual__2026-12-16T09:35:54.356913+00:00_7Xyjj8Hy	\N	manual	CLI	{}	\N	\N	2026-12-16 09:35:54.356913+00	2026-12-16 09:35:59.07202+00	2	2026-12-16 09:35:59.074316+00	0	\N	\N	15	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
6	pipeline_read	2026-12-15 04:54:59.750607+00	2026-12-15 00:00:00+00	2026-12-15 04:54:59.770599+00	2026-12-15 04:55:04.01945+00	failed	scheduled__2026-12-15T00:00:00+00:00	13	scheduled	TIMETABLE	{}	2026-12-15 00:00:00+00	2026-12-15 00:00:00+00	2026-12-15 00:00:00+00	2026-12-15 04:55:04.017674+00	2	2026-12-15 04:55:04.020048+00	0	\N	\N	13	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
44	pipeline_read	2026-12-19 23:10:54.647072+00	2026-12-19 00:00:00+00	2026-12-19 23:10:54.686936+00	2026-12-19 23:11:01.659261+00	failed	scheduled__2026-12-19T00:00:00+00:00	25	scheduled	TIMETABLE	{}	2026-12-19 00:00:00+00	2026-12-19 00:00:00+00	2026-12-19 00:00:00+00	2026-12-19 23:11:01.656605+00	2	2026-12-19 23:11:01.660193+00	0	\N	\N	25	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
43	pipeline_read	2026-12-18 00:00:00.96301+00	2026-12-18 00:00:00+00	2026-12-18 00:00:00.984301+00	2026-12-18 00:00:07.011233+00	failed	scheduled__2026-12-18T00:00:00+00:00	23	scheduled	TIMETABLE	{}	2026-12-18 00:00:00+00	2026-12-18 00:00:00+00	2026-12-18 00:00:00+00	2026-12-18 00:00:07.00884+00	2	2026-12-18 00:00:07.01238+00	0	\N	\N	23	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
5	pipeline_read	2026-12-14 08:24:06.577947+00	\N	2026-12-14 08:24:06.70221+00	2026-12-14 08:24:15.771004+00	failed	manual__2026-12-14T08:24:05.704227+00:00_sqsYOEK8	\N	manual	CLI	{}	\N	\N	2026-12-14 08:24:05.704227+00	2026-12-14 08:24:15.768807+00	2	2026-12-14 08:24:15.772039+00	0	\N	\N	13	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
39	pipeline_read	2026-12-16 09:30:36.930963+00	2026-12-16 00:00:00+00	2026-12-16 09:30:36.970668+00	2026-12-16 09:30:42.914816+00	failed	scheduled__2026-12-16T00:00:00+00:00	15	scheduled	TIMETABLE	{}	2026-12-16 00:00:00+00	2026-12-16 00:00:00+00	2026-12-16 00:00:00+00	2026-12-16 09:30:42.912547+00	2	2026-12-16 09:30:42.916044+00	0	\N	\N	15	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
42	pipeline_read	2026-12-17 00:00:00.687019+00	2026-12-17 00:00:00+00	2026-12-17 00:00:00.701151+00	2026-12-17 00:00:05.737595+00	failed	scheduled__2026-12-17T00:00:00+00:00	21	scheduled	TIMETABLE	{}	2026-12-17 00:00:00+00	2026-12-17 00:00:00+00	2026-12-17 00:00:00+00	2026-12-17 00:00:05.73591+00	2	2026-12-17 00:00:05.738147+00	0	\N	\N	21	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
50	pipeline_read	2026-12-19 23:33:14.113532+00	\N	2026-12-19 23:33:14.248602+00	2026-12-19 23:33:20.595351+00	failed	manual__2026-12-19T23:33:13.915219+00:00_IDfYvHGe	\N	manual	CLI	{}	\N	\N	2026-12-19 23:33:13.915219+00	2026-12-19 23:33:20.593669+00	2	2026-12-19 23:33:20.595892+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
48	pipeline_read	2026-12-19 23:29:15.667442+00	\N	2026-12-19 23:29:20.394826+00	2026-12-19 23:29:35.421358+00	failed	manual__2026-12-19T23:29:14.910937+00:00_anT126Uh	\N	manual	CLI	{}	\N	\N	2026-12-19 23:29:14.910937+00	2026-12-19 23:29:35.419615+00	2	2026-12-19 23:29:35.422101+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
47	pipeline_read	2026-12-19 23:28:14.119056+00	\N	2026-12-19 23:28:14.542389+00	2026-12-19 23:28:22.589909+00	failed	manual__2026-12-19T23:28:13.919401+00:00_mmZ6aBGr	\N	manual	CLI	{}	\N	\N	2026-12-19 23:28:13.919401+00	2026-12-19 23:28:22.587637+00	2	2026-12-19 23:28:22.590942+00	0	\N	\N	31	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
45	pipeline_read	2026-12-19 23:15:30.784247+00	\N	2026-12-19 23:15:31.049353+00	2026-12-19 23:15:37.105592+00	failed	manual__2026-12-19T23:15:30.587318+00:00_BlWhJ0Va	\N	manual	CLI	{}	\N	\N	2026-12-19 23:15:30.587318+00	2026-12-19 23:15:37.103242+00	2	2026-12-19 23:15:37.106687+00	0	\N	\N	27	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
51	pipeline_read	2026-12-19 23:34:57.437075+00	\N	2026-12-19 23:34:57.614154+00	2026-12-19 23:35:08.69533+00	failed	manual__2026-12-19T23:34:57.230242+00:00_TYnUcbU0	\N	manual	CLI	{}	\N	\N	2026-12-19 23:34:57.230242+00	2026-12-19 23:35:08.693667+00	2	2026-12-19 23:35:08.695886+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
49	pipeline_read	2026-12-19 23:30:12.13288+00	\N	2026-12-19 23:30:12.574691+00	2026-12-19 23:30:20.46009+00	failed	manual__2026-12-19T23:30:11.936131+00:00_E0WKVoMN	\N	manual	CLI	{}	\N	\N	2026-12-19 23:30:11.936131+00	2026-12-19 23:30:20.458548+00	2	2026-12-19 23:30:20.460639+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
52	pipeline_read	2026-12-19 23:39:10.869865+00	\N	2026-12-19 23:39:11.290521+00	2026-12-19 23:39:20.432266+00	failed	manual__2026-12-19T23:39:10.669328+00:00_WKgOMvYX	\N	manual	CLI	{}	\N	\N	2026-12-19 23:39:10.669328+00	2026-12-19 23:39:20.430795+00	2	2026-12-19 23:39:20.432713+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
55	pipeline_read	2026-12-19 23:51:55.889603+00	\N	2026-12-19 23:51:56.28107+00	2026-12-19 23:52:01.310464+00	failed	manual__2026-12-19T23:51:55.683393+00:00_9g9bkKJP	\N	manual	CLI	{}	\N	\N	2026-12-19 23:51:55.683393+00	2026-12-19 23:52:01.308732+00	2	2026-12-19 23:52:01.311129+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
54	pipeline_read	2026-12-19 23:46:54.139019+00	\N	2026-12-19 23:46:54.165459+00	2026-12-19 23:47:04.105647+00	failed	manual__2026-12-19T23:46:53.934285+00:00_RaSVfSr9	\N	manual	CLI	{}	\N	\N	2026-12-19 23:46:53.934285+00	2026-12-19 23:47:04.103965+00	2	2026-12-19 23:47:04.10613+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
53	pipeline_read	2026-12-19 23:45:02.896589+00	\N	2026-12-19 23:45:03.763067+00	2026-12-19 23:45:13.82437+00	failed	manual__2026-12-19T23:45:02.694440+00:00_muIRkLCA	\N	manual	CLI	{}	\N	\N	2026-12-19 23:45:02.69444+00	2026-12-19 23:45:13.822706+00	2	2026-12-19 23:45:13.824916+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
56	pipeline_read	2026-12-19 23:53:49.881127+00	\N	2026-12-19 23:53:50.681654+00	2026-12-19 23:53:55.718351+00	failed	manual__2026-12-19T23:53:49.679012+00:00_lWvKuXvh	\N	manual	CLI	{}	\N	\N	2026-12-19 23:53:49.679012+00	2026-12-19 23:53:55.716615+00	2	2026-12-19 23:53:55.718918+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
57	pipeline_read	2026-12-19 23:55:17.273691+00	\N	2026-12-19 23:55:18.009141+00	2026-12-19 23:55:33.89617+00	failed	manual__2026-12-19T23:55:17.067569+00:00_siO42aUh	\N	manual	CLI	{}	\N	\N	2026-12-19 23:55:17.067569+00	2026-12-19 23:55:33.894487+00	2	2026-12-19 23:55:33.896692+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
58	pipeline_read	2026-12-20 00:00:00.028923+00	2026-12-20 00:00:00+00	2026-12-20 00:00:00.04392+00	2026-12-20 00:00:13.328545+00	failed	scheduled__2026-12-20T00:00:00+00:00	33	scheduled	TIMETABLE	{}	2026-12-20 00:00:00+00	2026-12-20 00:00:00+00	2026-12-20 00:00:00+00	2026-12-20 00:00:13.326843+00	2	2026-12-20 00:00:13.32903+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
59	pipeline_read	2026-12-20 00:39:10.410343+00	\N	2026-12-20 00:39:11.20574+00	2026-12-20 00:39:36.34116+00	failed	manual__2026-12-20T00:39:10.207016+00:00_MRii0CY0	\N	manual	CLI	{}	\N	\N	2026-12-20 00:39:10.207016+00	2026-12-20 00:39:36.339418+00	2	2026-12-20 00:39:36.341712+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
60	pipeline_read	2026-12-20 02:18:09.537157+00	\N	2026-12-20 02:18:10.271839+00	2026-12-20 02:18:25.013611+00	failed	manual__2026-12-20T02:18:09.334345+00:00_Cja5x5Jq	\N	manual	CLI	{}	\N	\N	2026-12-20 02:18:09.334345+00	2026-12-20 02:18:25.011891+00	2	2026-12-20 02:18:25.014192+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
65	pipeline_read	2026-12-20 02:30:15.780057+00	\N	2026-12-20 02:30:16.04128+00	2026-12-20 02:30:40.16754+00	failed	manual__2026-12-20T02:30:15.572711+00:00_eqavJC9X	\N	manual	CLI	{}	\N	\N	2026-12-20 02:30:15.572711+00	2026-12-20 02:30:40.165793+00	2	2026-12-20 02:30:40.168027+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
63	pipeline_read	2026-12-20 02:23:17.022584+00	\N	2026-12-20 02:23:17.412533+00	2026-12-20 02:23:42.567909+00	failed	manual__2026-12-20T02:23:16.818696+00:00_rtJqiqzA	\N	manual	CLI	{}	\N	\N	2026-12-20 02:23:16.818696+00	2026-12-20 02:23:42.565994+00	2	2026-12-20 02:23:42.568439+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
74	pipeline_read	2026-12-20 03:00:48.758578+00	\N	2026-12-20 03:00:49.076826+00	2026-12-20 03:01:10.938667+00	failed	manual__2026-12-20T03:00:48.534241+00:00_AFH4iYZc	\N	manual	CLI	{}	\N	\N	2026-12-20 03:00:48.534241+00	2026-12-20 03:01:10.936487+00	2	2026-12-20 03:01:10.939407+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
70	pipeline_read	2026-12-20 02:42:51.230767+00	\N	2026-12-20 02:42:51.848475+00	2026-12-20 02:43:06.863274+00	failed	manual__2026-12-20T02:42:51.026850+00:00_QPvqNnz9	\N	manual	CLI	{}	\N	\N	2026-12-20 02:42:51.02685+00	2026-12-20 02:43:06.861356+00	2	2026-12-20 02:43:06.863817+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
66	pipeline_read	2026-12-20 02:32:45.938395+00	\N	2026-12-20 02:32:46.629685+00	2026-12-20 02:33:06.759402+00	failed	manual__2026-12-20T02:32:45.727146+00:00_n2nw2DoC	\N	manual	CLI	{}	\N	\N	2026-12-20 02:32:45.727146+00	2026-12-20 02:33:06.757703+00	2	2026-12-20 02:33:06.759952+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
61	pipeline_read	2026-12-20 02:20:56.575492+00	\N	2026-12-20 02:20:56.816206+00	2026-12-20 02:21:11.006244+00	failed	manual__2026-12-20T02:20:56.363078+00:00_Vw02ikEo	\N	manual	CLI	{}	\N	\N	2026-12-20 02:20:56.363078+00	2026-12-20 02:21:11.004399+00	2	2026-12-20 02:21:11.006816+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
64	pipeline_read	2026-12-20 02:27:35.4953+00	\N	2026-12-20 02:27:36.425091+00	2026-12-20 02:28:01.593162+00	failed	manual__2026-12-20T02:27:35.294447+00:00_ssKiS6Ts	\N	manual	CLI	{}	\N	\N	2026-12-20 02:27:35.294447+00	2026-12-20 02:28:01.591321+00	2	2026-12-20 02:28:01.593753+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
62	pipeline_read	2026-12-20 02:21:46.783366+00	\N	2026-12-20 02:21:47.031039+00	2026-12-20 02:22:11.267058+00	failed	manual__2026-12-20T02:21:46.577851+00:00_53DXKTrs	\N	manual	CLI	{}	\N	\N	2026-12-20 02:21:46.577851+00	2026-12-20 02:22:11.265355+00	2	2026-12-20 02:22:11.26759+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
72	pipeline_read	2026-12-20 02:54:19.440395+00	\N	2026-12-20 02:54:19.658605+00	2026-12-20 02:54:34.688938+00	failed	manual__2026-12-20T02:54:19.241683+00:00_WVWEGBBS	\N	manual	CLI	{}	\N	\N	2026-12-20 02:54:19.241683+00	2026-12-20 02:54:34.687071+00	2	2026-12-20 02:54:34.689552+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
68	pipeline_read	2026-12-20 02:38:52.477652+00	\N	2026-12-20 02:38:53.071994+00	2026-12-20 02:39:02.445849+00	failed	manual__2026-12-20T02:38:52.261638+00:00_5JiJGh2w	\N	manual	CLI	{}	\N	\N	2026-12-20 02:38:52.261638+00	2026-12-20 02:39:02.443979+00	2	2026-12-20 02:39:02.446384+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
75	pipeline_read	2026-12-20 03:01:55.988639+00	\N	2026-12-20 03:01:56.067515+00	2026-12-20 03:02:19.189596+00	failed	manual__2026-12-20T03:01:55.780272+00:00_Bw2Nqk4K	\N	manual	CLI	{}	\N	\N	2026-12-20 03:01:55.780272+00	2026-12-20 03:02:19.18762+00	2	2026-12-20 03:02:19.1902+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
67	pipeline_read	2026-12-20 02:34:37.864933+00	\N	2026-12-20 02:34:37.966584+00	2026-12-20 02:35:03.20244+00	failed	manual__2026-12-20T02:34:37.655396+00:00_G0njBlnU	\N	manual	CLI	{}	\N	\N	2026-12-20 02:34:37.655396+00	2026-12-20 02:35:03.200649+00	2	2026-12-20 02:35:03.203103+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
71	pipeline_read	2026-12-20 02:44:32.014175+00	\N	2026-12-20 02:44:32.833901+00	2026-12-20 02:44:53.045742+00	failed	manual__2026-12-20T02:44:31.810891+00:00_HXUSH3rA	\N	manual	CLI	{}	\N	\N	2026-12-20 02:44:31.810891+00	2026-12-20 02:44:53.043868+00	2	2026-12-20 02:44:53.046347+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
69	pipeline_read	2026-12-20 02:41:02.813696+00	\N	2026-12-20 02:41:03.592678+00	2026-12-20 02:41:19.67514+00	failed	manual__2026-12-20T02:41:02.609945+00:00_G3Wi2vD2	\N	manual	CLI	{}	\N	\N	2026-12-20 02:41:02.609945+00	2026-12-20 02:41:19.673364+00	2	2026-12-20 02:41:19.675772+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
77	pipeline_read	2026-12-20 03:07:19.420759+00	\N	2026-12-20 03:07:19.547047+00	2026-12-20 03:07:35.606967+00	failed	manual__2026-12-20T03:07:19.211316+00:00_dOf6ImON	\N	manual	CLI	{}	\N	\N	2026-12-20 03:07:19.211316+00	2026-12-20 03:07:35.605119+00	2	2026-12-20 03:07:35.607488+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
73	pipeline_read	2026-12-20 02:59:10.600299+00	\N	2026-12-20 02:59:11.314489+00	2026-12-20 02:59:26.419747+00	failed	manual__2026-12-20T02:59:10.358954+00:00_0VI59KAD	\N	manual	CLI	{}	\N	\N	2026-12-20 02:59:10.358954+00	2026-12-20 02:59:26.417516+00	2	2026-12-20 02:59:26.4205+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
81	pipeline_read	2026-12-20 03:30:28.581927+00	\N	2026-12-20 03:30:29.167337+00	2026-12-20 03:30:42.109889+00	failed	manual__2026-12-20T03:30:28.368846+00:00_7tnGxuiZ	\N	manual	CLI	{}	\N	\N	2026-12-20 03:30:28.368846+00	2026-12-20 03:30:42.107871+00	2	2026-12-20 03:30:42.110757+00	0	\N	\N	37	{"__var": {}, "__type": "dict"}	ended	01a2917e-683f-7c8e-804c-23ba09e66a36
76	pipeline_read	2026-12-20 03:06:11.584176+00	\N	2026-12-20 03:06:12.527479+00	2026-12-20 03:06:34.497668+00	failed	manual__2026-12-20T03:06:11.373398+00:00_FNMfZzUH	\N	manual	CLI	{}	\N	\N	2026-12-20 03:06:11.373398+00	2026-12-20 03:06:34.49593+00	2	2026-12-20 03:06:34.498166+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
80	pipeline_read	2026-12-20 03:12:11.903912+00	\N	2026-12-20 03:12:12.19052+00	2026-12-20 03:12:31.623411+00	failed	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	\N	manual	CLI	{}	\N	\N	2026-12-20 03:12:11.703993+00	2026-12-20 03:12:31.621605+00	2	2026-12-20 03:12:31.623983+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a2916d-6972-712c-9c51-96735b1e2dd0
78	pipeline_read	2026-12-20 03:08:48.100196+00	\N	2026-12-20 03:08:48.618327+00	2026-12-20 03:09:12.892567+00	failed	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	\N	manual	CLI	{}	\N	\N	2026-12-20 03:08:47.893703+00	2026-12-20 03:09:12.890489+00	2	2026-12-20 03:09:12.893092+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a27394-a6a0-7239-bebc-ebdcd58f73fa
79	pipeline_read	2026-12-20 03:10:00.70349+00	\N	2026-12-20 03:10:00.973259+00	2026-12-20 03:10:21.848839+00	failed	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	\N	manual	CLI	{}	\N	\N	2026-12-20 03:10:00.47941+00	2026-12-20 03:10:21.846844+00	2	2026-12-20 03:10:21.849496+00	0	\N	\N	33	{"__var": {}, "__type": "dict"}	ended	01a2916d-6972-712c-9c51-96735b1e2dd0
\.


--
-- Data for Name: dag_run_note; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_run_note (user_id, dag_run_id, content, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: dag_schedule_asset_alias_reference; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_schedule_asset_alias_reference (alias_id, dag_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: dag_schedule_asset_name_reference; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_schedule_asset_name_reference (name, dag_id, created_at) FROM stdin;
\.


--
-- Data for Name: dag_schedule_asset_reference; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_schedule_asset_reference (asset_id, dag_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: dag_schedule_asset_uri_reference; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_schedule_asset_uri_reference (uri, dag_id, created_at) FROM stdin;
\.


--
-- Data for Name: dag_tag; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_tag (name, dag_id) FROM stdin;
bronze	pipeline_read
silver	pipeline_read
orderflow	pipeline_read
\.


--
-- Data for Name: dag_version; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_version (id, version_number, dag_id, bundle_name, bundle_version, created_at, last_updated) FROM stdin;
01a27394-a6a0-7239-bebc-ebdcd58f73fa	1	pipeline_read	dags-folder	\N	2026-12-14 08:04:11.552139+00	2026-12-14 08:04:11.552143+00
01a2916d-6972-712c-9c51-96735b1e2dd0	2	pipeline_read	dags-folder	\N	2026-12-20 03:09:56.46651+00	2026-12-20 03:09:56.466514+00
01a2917e-683f-7c8e-804c-23ba09e66a36	3	pipeline_read	dags-folder	\N	2026-12-20 03:28:30.271624+00	2026-12-20 03:28:30.271628+00
\.


--
-- Data for Name: dag_warning; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dag_warning (dag_id, warning_type, message, "timestamp") FROM stdin;
\.


--
-- Data for Name: dagrun_asset_event; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.dagrun_asset_event (dag_run_id, event_id) FROM stdin;
\.


--
-- Data for Name: deadline; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.deadline (id, dag_id, dagrun_id, deadline, callback, callback_kwargs) FROM stdin;
\.


--
-- Data for Name: import_error; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.import_error (id, "timestamp", filename, bundle_name, stacktrace) FROM stdin;
\.


--
-- Data for Name: job; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.job (id, dag_id, state, job_type, start_date, end_date, latest_heartbeat, executor_class, hostname, unixname) FROM stdin;
35	\N	success	SchedulerJob	2026-12-20 03:20:45.285886+00	2026-12-20 03:30:13.769776+00	2026-12-20 03:30:10.305625+00	\N	211646e0014d	airflow
34	\N	success	DagProcessorJob	2026-12-20 03:20:42.586692+00	2026-12-20 03:30:13.967723+00	2026-12-20 03:30:10.877589+00	\N	9487e71113b8	airflow
11	\N	success	SchedulerJob	2026-12-14 08:10:02.681181+00	2026-12-14 08:23:52.555485+00	2026-12-14 08:23:50.830682+00	\N	de29a5aa13ea	airflow
10	\N	success	DagProcessorJob	2026-12-14 08:09:59.976941+00	2026-12-14 08:23:52.703849+00	2026-12-14 08:23:52.260163+00	\N	a798c049087a	airflow
16	\N	running	DagProcessorJob	2026-12-16 09:41:33.955058+00	\N	2026-12-16 09:49:03.862057+00	\N	d5966b7d0163	airflow
19	\N	success	SchedulerJob	2026-12-16 09:49:19.464533+00	2026-12-16 09:49:19.737314+00	2026-12-16 09:49:19.254391+00	\N	04c8c2881909	airflow
18	\N	success	DagProcessorJob	2026-12-16 09:49:17.134339+00	2026-12-16 09:49:19.907078+00	2026-12-16 09:49:16.971006+00	\N	d5966b7d0163	airflow
22	\N	running	DagProcessorJob	2026-12-17 21:14:33.677058+00	\N	2026-12-18 05:33:34.009704+00	\N	42cdddb580a7	airflow
17	\N	failed	SchedulerJob	2026-12-16 09:41:35.978415+00	\N	2026-12-16 09:49:04.521333+00	\N	04c8c2881909	airflow
5	\N	success	SchedulerJob	2026-12-14 07:39:52.623971+00	2026-12-14 07:42:18.845037+00	2026-12-14 07:42:18.27537+00	\N	c97838b8063d	airflow
4	\N	success	DagProcessorJob	2026-12-14 07:39:50.147234+00	2026-12-14 07:42:19.03253+00	2026-12-14 07:42:18.789934+00	\N	9002a7e42053	airflow
23	\N	failed	SchedulerJob	2026-12-17 21:14:36.142668+00	\N	2026-12-18 05:33:34.37697+00	\N	5ee9359bbb9f	airflow
2	\N	success	SchedulerJob	2026-12-14 07:32:49.569117+00	2026-12-14 07:39:38.89209+00	2026-12-14 07:39:36.064981+00	\N	f65c8ab4b19d	airflow
3	\N	success	DagProcessorJob	2026-12-14 07:34:56.84639+00	2026-12-14 07:39:39.10392+00	2026-12-14 07:39:34.078879+00	\N	e990221953fa	airflow
36	\N	running	DagProcessorJob	2026-12-20 03:30:24.244961+00	\N	2026-12-20 03:49:00.724635+00	\N	68f3ebe12d2e	airflow
12	\N	running	DagProcessorJob	2026-12-14 08:24:04.412326+00	\N	2026-12-15 04:55:14.824171+00	\N	d39774b7f0c2	airflow
37	\N	running	SchedulerJob	2026-12-20 03:30:27.016743+00	\N	2026-12-20 03:49:01.16105+00	\N	59ce89abca97	airflow
31	\N	failed	SchedulerJob	2026-12-19 23:25:34.900826+00	\N	2026-12-19 23:29:00.695879+00	\N	73c037d92cb6	airflow
13	\N	failed	SchedulerJob	2026-12-14 08:24:06.605311+00	\N	2026-12-15 04:55:14.851525+00	\N	ad7118d5fe8e	airflow
9	\N	success	SchedulerJob	2026-12-14 07:44:12.980622+00	2026-12-14 08:09:47.866879+00	2026-12-14 08:09:43.439207+00	\N	72abd0505528	airflow
8	\N	success	DagProcessorJob	2026-12-14 07:44:10.393368+00	2026-12-14 08:09:48.020472+00	2026-12-14 08:09:47.324426+00	\N	b17119ec88f7	airflow
24	\N	running	DagProcessorJob	2026-12-19 23:10:52.087875+00	\N	2026-12-19 23:11:21.957546+00	\N	42cdddb580a7	airflow
29	\N	success	SchedulerJob	2026-12-19 23:23:20.092135+00	2026-12-19 23:25:03.379795+00	2026-12-19 23:25:01.447103+00	\N	2a6157dbf08d	airflow
28	\N	success	DagProcessorJob	2026-12-19 23:23:17.775709+00	2026-12-19 23:25:03.521766+00	2026-12-19 23:24:59.977173+00	\N	1947c12feda6	airflow
15	\N	success	SchedulerJob	2026-12-16 09:30:36.804349+00	2026-12-16 09:41:24.057677+00	2026-12-16 09:41:19.185942+00	\N	ad7118d5fe8e	airflow
14	\N	success	DagProcessorJob	2026-12-16 09:30:34.021913+00	2026-12-16 09:41:24.207828+00	2026-12-16 09:41:23.762993+00	\N	d39774b7f0c2	airflow
1	\N	failed	SchedulerJob	2026-12-14 07:20:05.53105+00	\N	2026-12-14 07:32:28.329409+00	\N	515bb57c3c90	airflow
7	\N	success	SchedulerJob	2026-12-14 07:42:32.31696+00	2026-12-14 07:43:59.841395+00	2026-12-14 07:43:59.812006+00	\N	226460d00c0e	airflow
6	\N	success	DagProcessorJob	2026-12-14 07:42:29.447539+00	2026-12-14 07:44:00.037119+00	2026-12-14 07:43:56.44517+00	\N	18b7a7473b3c	airflow
25	\N	failed	SchedulerJob	2026-12-19 23:10:54.528268+00	\N	2026-12-19 23:11:19.855836+00	\N	5ee9359bbb9f	airflow
27	\N	success	SchedulerJob	2026-12-19 23:11:38.313394+00	2026-12-19 23:23:06.515499+00	2026-12-19 23:23:05.655883+00	\N	5ee9359bbb9f	airflow
20	\N	running	DagProcessorJob	2026-12-16 09:49:36.780787+00	\N	2026-12-17 04:55:00.735319+00	\N	42cdddb580a7	airflow
26	\N	success	DagProcessorJob	2026-12-19 23:11:35.836589+00	2026-12-19 23:23:06.682173+00	2026-12-19 23:23:01.173351+00	\N	42cdddb580a7	airflow
21	\N	failed	SchedulerJob	2026-12-16 09:49:39.416303+00	\N	2026-12-17 04:55:03.033217+00	\N	5ee9359bbb9f	airflow
30	\N	running	DagProcessorJob	2026-12-19 23:25:32.178365+00	\N	2026-12-19 23:28:58.184098+00	\N	e09c849a1c88	airflow
33	\N	success	SchedulerJob	2026-12-19 23:29:20.300793+00	2026-12-20 03:20:28.2973+00	2026-12-20 03:20:26.259782+00	\N	d94dcd6324e8	airflow
32	\N	success	DagProcessorJob	2026-12-19 23:29:18.444748+00	2026-12-20 03:20:28.443581+00	2026-12-20 03:20:25.425557+00	\N	9f6e3f7b393a	airflow
\.


--
-- Data for Name: log; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.log (id, dttm, dag_id, task_id, map_index, event, logical_date, run_id, owner, owner_display_name, extra, try_number) FROM stdin;
1	2026-12-14 07:20:04.235813+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
2	2026-12-14 07:20:04.271436+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "515bb57c3c90", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
3	2026-12-14 07:20:04.57576+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "0a254778a3b6", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
4	2026-12-14 07:20:06.896141+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "0a254778a3b6", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
5	2026-12-14 07:20:07.705811+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "0a254778a3b6", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
6	2026-12-14 07:20:09.159051+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
7	2026-12-14 07:20:14.346897+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
8	2026-12-14 07:20:19.467176+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
9	2026-12-14 07:20:25.367792+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
10	2026-12-14 07:20:32.816014+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
11	2026-12-14 07:20:38.340854+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "515bb57c3c90", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
12	2026-12-14 07:20:43.418692+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
13	2026-12-14 07:21:00.377401+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
14	2026-12-14 07:21:30.208909+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
15	2026-12-14 07:21:30.301427+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
16	2026-12-14 07:22:25.674089+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
17	2026-12-14 07:23:30.042918+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
18	2026-12-14 07:24:35.370505+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
19	2026-12-14 07:25:06.739972+00	\N	\N	\N	cli_dag_list_dags	\N	\N	airflow	\N	{"host_name": "515bb57c3c90", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list']"}	\N
20	2026-12-14 07:25:40.460791+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
21	2026-12-14 07:26:22.985747+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "515bb57c3c90", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
22	2026-12-14 07:26:44.871821+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
23	2026-12-14 07:27:49.159867+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
24	2026-12-14 07:27:55.468518+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "515bb57c3c90", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
25	2026-12-14 07:28:26.486893+00	\N	\N	\N	cli_dag_list_dags	\N	\N	airflow	\N	{"host_name": "515bb57c3c90", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list']"}	\N
26	2026-12-14 07:28:31.913589+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "515bb57c3c90", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
27	2026-12-14 07:28:53.322529+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
28	2026-12-14 07:29:02.64046+00	\N	\N	\N	cli_dag_list_dags	\N	\N	airflow	\N	{"host_name": "0a254778a3b6", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list']"}	\N
29	2026-12-14 07:29:17.26448+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "0a254778a3b6", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
30	2026-12-14 07:29:57.563581+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
31	2026-12-14 07:31:01.792923+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
32	2026-12-14 07:32:06.023756+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d3124b21598b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
33	2026-12-14 07:32:43.162879+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "ae2385da4e40", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
34	2026-12-14 07:32:43.257483+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "f65c8ab4b19d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
35	2026-12-14 07:32:43.287322+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "548c596d4ed1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
36	2026-12-14 07:32:43.31751+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "31001d1600ba", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
37	2026-12-14 07:32:45.468283+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "ae2385da4e40", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
38	2026-12-14 07:32:45.650676+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "31001d1600ba", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
39	2026-12-14 07:32:48.380785+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "f65c8ab4b19d", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
40	2026-12-14 07:32:48.510813+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "548c596d4ed1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
41	2026-12-14 07:32:53.353092+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "548c596d4ed1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
42	2026-12-14 07:32:55.384585+00	\N	\N	\N	cli_dag_list_dags	\N	\N	airflow	\N	{"host_name": "31001d1600ba", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list']"}	\N
43	2026-12-14 07:32:57.958105+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "548c596d4ed1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
44	2026-12-14 07:33:03.011435+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "548c596d4ed1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
45	2026-12-14 07:33:08.926868+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "548c596d4ed1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
46	2026-12-14 07:33:16.391976+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "548c596d4ed1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
47	2026-12-14 07:33:26.931427+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "548c596d4ed1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
48	2026-12-14 07:33:43.963213+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "548c596d4ed1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
49	2026-12-14 07:34:13.753432+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "548c596d4ed1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
50	2026-12-14 07:34:50.774993+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "ae2385da4e40", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
51	2026-12-14 07:34:52.950489+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "ae2385da4e40", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
52	2026-12-14 07:34:53.699364+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "e990221953fa", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
53	2026-12-14 07:34:56.122177+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "e990221953fa", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
54	2026-12-14 07:35:01.389736+00	\N	\N	\N	cli_dag_list_dags	\N	\N	airflow	\N	{"host_name": "31001d1600ba", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list']"}	\N
55	2026-12-14 07:36:25.473235+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "e990221953fa", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
56	2026-12-14 07:38:32.468475+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "e990221953fa", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
57	2026-12-14 07:39:26.104417+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "e990221953fa", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
58	2026-12-14 07:39:45.983767+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "379318154acc", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
59	2026-12-14 07:39:46.121278+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "c97838b8063d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
60	2026-12-14 07:39:46.155248+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "9002a7e42053", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
61	2026-12-14 07:39:46.155294+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "2bab735a0d76", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
62	2026-12-14 07:39:48.483766+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "379318154acc", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
63	2026-12-14 07:39:48.731201+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "2bab735a0d76", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
64	2026-12-14 07:39:49.11164+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "9002a7e42053", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
65	2026-12-14 07:39:51.406553+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "c97838b8063d", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
66	2026-12-14 07:40:31.929742+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "9002a7e42053", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
67	2026-12-14 07:42:25.432302+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "18b7a7473b3c", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
68	2026-12-14 07:42:25.631166+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "2824c6e7caa3", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
69	2026-12-14 07:42:25.756583+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "18b7a7473b3c", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
70	2026-12-14 07:42:25.822653+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "226460d00c0e", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
71	2026-12-14 07:42:25.843693+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "79aa0edca371", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
72	2026-12-14 07:42:28.043413+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "2824c6e7caa3", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
73	2026-12-14 07:42:28.30693+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "79aa0edca371", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
74	2026-12-14 07:42:28.521298+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "18b7a7473b3c", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
75	2026-12-14 07:42:31.138038+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "226460d00c0e", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
76	2026-12-14 07:44:06.488921+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "410e9406e353", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
77	2026-12-14 07:44:06.615772+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "b17119ec88f7", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
78	2026-12-14 07:44:06.673878+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "72abd0505528", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
79	2026-12-14 07:44:06.696518+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "19d6423da08a", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
80	2026-12-14 07:44:08.847694+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "410e9406e353", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
81	2026-12-14 07:44:09.111599+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "19d6423da08a", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
82	2026-12-14 07:44:09.328563+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "b17119ec88f7", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
83	2026-12-14 07:44:11.812684+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "72abd0505528", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
84	2026-12-14 07:44:58.66579+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "b17119ec88f7", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
85	2026-12-14 07:45:23.099812+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "b17119ec88f7", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
86	2026-12-14 08:04:16.235947+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "b17119ec88f7", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
87	2026-12-14 08:05:21.592728+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "72abd0505528", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
88	2026-12-14 08:06:06.085188+00	pipeline_read	\N	\N	cli_dag_unpause	\N	\N	airflow	\N	{"host_name": "72abd0505528", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'unpause', 'pipeline_read']"}	\N
89	2026-12-14 08:06:18.036328+00	\N	\N	\N	cli_dag_list_dags	\N	\N	airflow	\N	{"host_name": "72abd0505528", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list']"}	\N
90	2026-12-14 08:09:55.86625+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "c652d3b9269f", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
91	2026-12-14 08:09:55.997522+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "a798c049087a", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
92	2026-12-14 08:09:55.997643+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "f2ea37fc0c12", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
93	2026-12-14 08:09:56.067103+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "de29a5aa13ea", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
94	2026-12-14 08:09:58.509378+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "c652d3b9269f", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
95	2026-12-14 08:09:58.69139+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "f2ea37fc0c12", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
96	2026-12-14 08:09:59.026622+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "a798c049087a", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
97	2026-12-14 08:10:01.444106+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "de29a5aa13ea", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
98	2026-12-14 08:10:06.610398+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "de29a5aa13ea", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
99	2026-12-14 08:13:47.358101+00	\N	\N	\N	cli_dag_list_dags	\N	\N	airflow	\N	{"host_name": "f2ea37fc0c12", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list']"}	\N
100	2026-12-14 08:16:52.389059+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "de29a5aa13ea", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
101	2026-12-14 08:18:47.36698+00	pipeline_read	\N	\N	cli_dag_unpause	\N	\N	airflow	\N	{"host_name": "de29a5aa13ea", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'unpause', 'pipeline_read']"}	\N
102	2026-12-14 08:24:00.254413+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "4b9ba8d0f68d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
103	2026-12-14 08:24:00.377492+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "ad7118d5fe8e", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
104	2026-12-14 08:24:00.434195+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "2f3d681e7332", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
105	2026-12-14 08:24:00.463586+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d39774b7f0c2", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
106	2026-12-14 08:24:02.560911+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "4b9ba8d0f68d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
107	2026-12-14 08:24:02.848698+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "2f3d681e7332", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
108	2026-12-14 08:24:03.225048+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "d39774b7f0c2", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
109	2026-12-14 08:24:05.145414+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "ad7118d5fe8e", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
110	2026-12-14 08:24:05.739467+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "ad7118d5fe8e", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
111	2026-12-16 09:30:30.397666+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "2f3d681e7332", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
112	2026-12-16 09:30:30.397282+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d39774b7f0c2", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
113	2026-12-16 09:30:30.39691+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "ad7118d5fe8e", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
114	2026-12-16 09:30:32.947737+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "2f3d681e7332", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
115	2026-12-16 09:30:33.136648+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "d39774b7f0c2", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
116	2026-12-16 09:30:35.973618+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "ad7118d5fe8e", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
117	2026-12-16 09:35:35.12145+00	\N	\N	\N	cli_dag_list_import_errors	\N	\N	airflow	\N	{"host_name": "ad7118d5fe8e", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list-import-errors']"}	\N
118	2026-12-16 09:35:54.028562+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "ad7118d5fe8e", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
119	2026-12-16 09:36:11.187879+00	\N	\N	\N	cli_dag_list_dags	\N	\N	airflow	\N	{"host_name": "ad7118d5fe8e", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'list']"}	\N
120	2026-12-16 09:39:32.392557+00	pipeline_read	\N	\N	cli_task_states_for_dag_run	\N	\N	airflow	\N	{"host_name": "ad7118d5fe8e", "full_command": "['/home/airflow/.local/bin/airflow', 'tasks', 'states-for-dag-run', 'pipeline_read', 'manual__2026-12-16T09:35:54.356913+00:00_7Xyjj8Hy']"}	\N
121	2026-12-16 09:41:27.324305+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "4b9ba8d0f68d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
122	2026-12-16 09:41:29.622449+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "4b9ba8d0f68d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
123	2026-12-16 09:41:30.675078+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d5966b7d0163", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
124	2026-12-16 09:41:30.675076+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "04c8c2881909", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
125	2026-12-16 09:41:33.14731+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "d5966b7d0163", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
126	2026-12-16 09:41:34.967183+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "04c8c2881909", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
127	2026-12-16 09:49:13.287737+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "4b9ba8d0f68d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
128	2026-12-16 09:49:13.951696+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "04c8c2881909", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
129	2026-12-16 09:49:13.978845+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "2f3d681e7332", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
130	2026-12-16 09:49:14.031155+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d5966b7d0163", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
131	2026-12-16 09:49:15.629328+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "4b9ba8d0f68d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
132	2026-12-16 09:49:16.377572+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "2f3d681e7332", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
133	2026-12-16 09:49:16.582301+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "d5966b7d0163", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
134	2026-12-16 09:49:18.854891+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "04c8c2881909", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
135	2026-12-16 09:49:32.810033+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "10ab270edcab", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
136	2026-12-16 09:49:32.93619+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "905be551c9bc", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
137	2026-12-16 09:49:32.970621+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
138	2026-12-16 09:49:32.995233+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "42cdddb580a7", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
139	2026-12-16 09:49:35.29624+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "10ab270edcab", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
140	2026-12-16 09:49:35.489441+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "905be551c9bc", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
141	2026-12-16 09:49:35.848078+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "42cdddb580a7", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
142	2026-12-16 09:49:38.268124+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
143	2026-12-16 09:51:04.043664+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
144	2026-12-17 21:14:30.267862+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "905be551c9bc", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
145	2026-12-17 21:14:30.26809+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
146	2026-12-17 21:14:30.419925+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "42cdddb580a7", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
147	2026-12-17 21:14:32.785362+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "905be551c9bc", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
148	2026-12-17 21:14:32.971106+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "42cdddb580a7", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
149	2026-12-17 21:14:35.38667+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
152	2026-12-19 23:10:48.779818+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "42cdddb580a7", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
151	2026-12-19 23:10:48.779506+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "905be551c9bc", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
150	2026-12-19 23:10:48.779718+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
153	2026-12-19 23:10:51.228134+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "905be551c9bc", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
154	2026-12-19 23:10:51.40533+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "42cdddb580a7", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
155	2026-12-19 23:10:53.722774+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
156	2026-12-19 23:11:32.269909+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "10ab270edcab", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
157	2026-12-19 23:11:32.740372+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
158	2026-12-19 23:11:32.778513+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "905be551c9bc", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
159	2026-12-19 23:11:32.792079+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "42cdddb580a7", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
160	2026-12-19 23:11:34.674939+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "10ab270edcab", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
161	2026-12-19 23:11:35.146959+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "905be551c9bc", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
162	2026-12-19 23:11:35.264289+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "42cdddb580a7", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
163	2026-12-19 23:11:37.699198+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
164	2026-12-19 23:15:30.252546+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
165	2026-12-19 23:16:53.827952+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "5ee9359bbb9f", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
166	2026-12-19 23:23:13.770476+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "2a6157dbf08d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
167	2026-12-19 23:23:13.771957+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d41f4f6086a4", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
168	2026-12-19 23:23:13.770477+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "1947c12feda6", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
169	2026-12-19 23:23:13.779188+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "7d639f38b937", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
170	2026-12-19 23:23:16.096282+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "d41f4f6086a4", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
171	2026-12-19 23:23:16.166927+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "7d639f38b937", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
172	2026-12-19 23:23:16.641379+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "1947c12feda6", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
173	2026-12-19 23:23:18.854369+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "2a6157dbf08d", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
174	2026-12-19 23:25:23.270521+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "5bb8452b7779", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
175	2026-12-19 23:25:23.444408+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "e09c849a1c88", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
176	2026-12-19 23:25:23.458832+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "73c037d92cb6", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
177	2026-12-19 23:25:23.49353+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "3c6c8372e833", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
178	2026-12-19 23:25:25.566312+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "5bb8452b7779", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
179	2026-12-19 23:25:25.866877+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "3c6c8372e833", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
180	2026-12-19 23:25:28.492959+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "3c6c8372e833", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
181	2026-12-19 23:25:28.491359+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "73c037d92cb6", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
182	2026-12-19 23:25:28.504773+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "e09c849a1c88", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
183	2026-12-19 23:25:28.630356+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "5bb8452b7779", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
184	2026-12-19 23:25:30.951146+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "3c6c8372e833", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
185	2026-12-19 23:25:31.055777+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "5bb8452b7779", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
186	2026-12-19 23:25:31.218156+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "e09c849a1c88", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
187	2026-12-19 23:25:33.698098+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "73c037d92cb6", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
188	2026-12-19 23:28:13.592361+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "73c037d92cb6", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
189	2026-12-19 23:29:13.951849+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
190	2026-12-19 23:29:14.491706+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "f288638771d4", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
191	2026-12-19 23:29:14.583784+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
192	2026-12-19 23:29:14.595193+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "9f6e3f7b393a", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
193	2026-12-19 23:29:14.629271+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "367ef65684d1", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
194	2026-12-19 23:29:16.926926+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "f288638771d4", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
195	2026-12-19 23:29:17.048138+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "367ef65684d1", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
196	2026-12-19 23:29:17.416634+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "9f6e3f7b393a", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
197	2026-12-19 23:29:19.638848+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
198	2026-12-19 23:30:11.612635+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
199	2026-12-19 23:33:13.573823+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
200	2026-12-19 23:34:56.876647+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
201	2026-12-19 23:39:10.324463+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
202	2026-12-19 23:43:43.093726+00	\N	\N	\N	cli_connections_add	\N	\N	airflow	\N	{"host_name": "367ef65684d1", "full_command": "['/home/airflow/.local/bin/airflow', 'connections', 'add', 'postgres_pipeline', '--conn-type', 'postgres', '--conn-host', 'db', '--conn-schema', 'airflow', '--conn-login', 'postgres2', '--conn-password', '********', '--conn-port', '5432']"}	\N
203	2026-12-19 23:45:02.349164+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
204	2026-12-19 23:46:53.586906+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
205	2026-12-19 23:51:14.594399+00	\N	\N	\N	cli_connections_delete	\N	\N	airflow	\N	{"host_name": "367ef65684d1", "full_command": "['/home/airflow/.local/bin/airflow', 'connections', 'delete', 'postgres_pipeline']"}	\N
206	2026-12-19 23:51:23.243841+00	\N	\N	\N	cli_connections_add	\N	\N	airflow	\N	{"host_name": "367ef65684d1", "full_command": "['/home/airflow/.local/bin/airflow', 'connections', 'add', 'postgres_pipeline', '--conn-type', 'postgres', '--conn-host', 'db', '--conn-schema', 'postgres', '--conn-login', 'postgres2', '--conn-password', '********', '--conn-port', '5432']"}	\N
207	2026-12-19 23:51:55.332047+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
208	2026-12-19 23:52:41.844044+00	\N	\N	\N	cli_connections_delete	\N	\N	airflow	\N	{"host_name": "367ef65684d1", "full_command": "['/home/airflow/.local/bin/airflow', 'connections', 'delete', 'postgres_pipeline']"}	\N
209	2026-12-19 23:53:18.146461+00	\N	\N	\N	cli_connections_add	\N	\N	airflow	\N	{"host_name": "367ef65684d1", "full_command": "['/home/airflow/.local/bin/airflow', 'connections', 'add', 'postgres_pipeline', '--conn-type', 'postgres', '--conn-host', 'db', '--conn-schema', 'postgres', '--conn-login', 'postgres2', '--conn-password', '********', '--conn-port', '5432']"}	\N
210	2026-12-19 23:53:41.329134+00	\N	\N	\N	cli_connections_delete	\N	\N	airflow	\N	{"host_name": "367ef65684d1", "full_command": "['/home/airflow/.local/bin/airflow', 'connections', 'delete', 'postgres_pipeline']"}	\N
211	2026-12-19 23:53:49.332485+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
212	2026-12-19 23:55:05.608599+00	\N	\N	\N	cli_connections_add	\N	\N	airflow	\N	{"host_name": "367ef65684d1", "full_command": "['/home/airflow/.local/bin/airflow', 'connections', 'add', 'postgres_pipeline', '--conn-type', 'postgres', '--conn-host', 'db', '--conn-schema', 'postgres', '--conn-login', 'postgres2', '--conn-password', '********', '--conn-port', '5432']"}	\N
213	2026-12-19 23:55:16.718463+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
214	2026-12-20 00:39:09.854771+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
215	2026-12-20 02:18:08.983377+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
216	2026-12-20 02:20:56.006324+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
217	2026-12-20 02:21:46.223173+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
218	2026-12-20 02:23:16.488302+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
219	2026-12-20 02:27:34.960824+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
220	2026-12-20 02:30:15.239497+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
221	2026-12-20 02:32:45.383206+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
222	2026-12-20 02:34:37.296691+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
223	2026-12-20 02:38:51.909247+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
224	2026-12-20 02:41:02.257071+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
225	2026-12-20 02:42:50.685021+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
226	2026-12-20 02:44:31.464187+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
227	2026-12-20 02:54:18.91145+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
228	2026-12-20 02:59:10.009152+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
229	2026-12-20 03:00:48.153507+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
230	2026-12-20 03:01:55.429902+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
231	2026-12-20 03:06:11.026121+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
232	2026-12-20 03:07:18.870242+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
233	2026-12-20 03:08:47.551314+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
234	2026-12-20 03:10:00.135082+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
235	2026-12-20 03:12:11.366443+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "d94dcd6324e8", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
236	2026-12-20 03:19:24.447579+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "f288638771d4", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
237	2026-12-20 03:19:26.641282+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "f288638771d4", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
238	2026-12-20 03:20:38.659574+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "6ca2469b6abf", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
239	2026-12-20 03:20:38.814921+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "9487e71113b8", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
240	2026-12-20 03:20:38.825263+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "211646e0014d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
241	2026-12-20 03:20:38.917107+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "efeeb42ed42d", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
242	2026-12-20 03:20:40.980591+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "6ca2469b6abf", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
243	2026-12-20 03:20:41.31302+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "efeeb42ed42d", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
244	2026-12-20 03:20:41.608354+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "9487e71113b8", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
245	2026-12-20 03:20:44.150419+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "211646e0014d", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
246	2026-12-20 03:22:27.675827+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "6ca2469b6abf", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
247	2026-12-20 03:22:29.809441+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "6ca2469b6abf", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
248	2026-12-20 03:30:20.442443+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "967dd30b41e4", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
249	2026-12-20 03:30:20.529244+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "ebb607641cb4", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
250	2026-12-20 03:30:20.545691+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "68f3ebe12d2e", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
251	2026-12-20 03:30:20.575949+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "59ce89abca97", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
252	2026-12-20 03:30:22.774355+00	\N	\N	\N	cli_migratedb	\N	\N	airflow	\N	{"host_name": "967dd30b41e4", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'migrate']"}	\N
253	2026-12-20 03:30:22.928125+00	\N	\N	\N	cli_api_server	\N	\N	airflow	\N	{"host_name": "ebb607641cb4", "full_command": "['/home/airflow/.local/bin/airflow', 'api-server']"}	\N
254	2026-12-20 03:30:23.259006+00	\N	\N	\N	cli_dag_processor	\N	\N	airflow	\N	{"host_name": "68f3ebe12d2e", "full_command": "['/home/airflow/.local/bin/airflow', 'dag-processor']"}	\N
255	2026-12-20 03:30:25.693055+00	\N	\N	\N	cli_scheduler	\N	\N	airflow	\N	{"host_name": "59ce89abca97", "full_command": "['/home/airflow/.local/bin/airflow', 'scheduler']"}	\N
256	2026-12-20 03:30:28.031323+00	pipeline_read	\N	\N	cli_dag_trigger	\N	\N	airflow	\N	{"host_name": "59ce89abca97", "full_command": "['/home/airflow/.local/bin/airflow', 'dags', 'trigger', 'pipeline_read']"}	\N
257	2026-12-20 03:36:28.514824+00	\N	\N	\N	cli_connections_add	\N	\N	airflow	\N	{"host_name": "59ce89abca97", "full_command": "['/home/airflow/.local/bin/airflow', 'connections', 'add', 'postgres_pipeline', '--conn-type', 'postgres', '--conn-host', 'db', '--conn-login', 'postgres2', '--conn-password', '********', '--conn-schema', 'postgres', '--conn-port', '5432']"}	\N
258	2026-12-20 03:37:05.062156+00	\N	\N	\N	cli_connections_add	\N	\N	airflow	\N	{"host_name": "59ce89abca97", "full_command": "['/home/airflow/.local/bin/airflow', 'connections', 'add', 'postgres_pipeline', '--conn-type', 'postgres', '--conn-host', 'db', '--conn-login', 'postgres2', '--conn-password', '********', '--conn-schema', 'postgres', '--conn-port', '5432']"}	\N
259	2026-12-20 03:46:40.541763+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "17462a736a6a", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
260	2026-12-20 03:46:45.917776+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "c624b0654bc9", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
261	2026-12-20 03:46:51.287615+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "b7dd209b12cd", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
262	2026-12-20 03:46:56.711018+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "89dfae44ee2b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
263	2026-12-20 03:48:08.336614+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "eb92d623200b", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
264	2026-12-20 03:48:32.902719+00	\N	\N	\N	cli_check	\N	\N	airflow	\N	{"host_name": "9c544c214436", "full_command": "['/home/airflow/.local/bin/airflow', 'db', 'check']"}	\N
\.


--
-- Data for Name: log_template; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.log_template (id, filename, elasticsearch_id, created_at) FROM stdin;
1	{{ ti.dag_id }}/{{ ti.task_id }}/{{ ts }}/{{ try_number }}.log	{dag_id}-{task_id}-{logical_date}-{try_number}	2026-12-14 07:20:02.367604+00
2	dag_id={{ ti.dag_id }}/run_id={{ ti.run_id }}/task_id={{ ti.task_id }}/{% if ti.map_index >= 0 %}map_index={{ ti.map_index }}/{% endif %}attempt={{ try_number|default(ti.try_number) }}.log	{dag_id}-{task_id}-{run_id}-{map_index}-{try_number}	2026-12-14 07:20:02.367611+00
\.


--
-- Data for Name: rendered_task_instance_fields; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.rendered_task_instance_fields (dag_id, task_id, run_id, map_index, rendered_fields, k8s_pod_yaml) FROM stdin;
pipeline_read	consultar	manual__2026-12-16T09:51:04.371122+00:00_WnLud2fw	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:15:30.587318+00:00_BlWhJ0Va	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:16:54.161421+00:00_P2vZuDBC	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:28:13.919401+00:00_mmZ6aBGr	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:29:14.910937+00:00_anT126Uh	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:30:11.936131+00:00_E0WKVoMN	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:33:13.915219+00:00_IDfYvHGe	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:34:57.230242+00:00_TYnUcbU0	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:39:10.669328+00:00_WKgOMvYX	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:45:02.694440+00:00_muIRkLCA	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:46:53.934285+00:00_RaSVfSr9	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:51:55.683393+00:00_9g9bkKJP	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:53:49.679012+00:00_lWvKuXvh	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-19T23:55:17.067569+00:00_siO42aUh	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T00:39:10.207016+00:00_MRii0CY0	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T00:39:10.207016+00:00_MRii0CY0	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:18:09.334345+00:00_Cja5x5Jq	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:18:09.334345+00:00_Cja5x5Jq	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:20:56.363078+00:00_Vw02ikEo	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:20:56.363078+00:00_Vw02ikEo	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:21:46.577851+00:00_53DXKTrs	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:21:46.577851+00:00_53DXKTrs	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:23:16.818696+00:00_rtJqiqzA	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:23:16.818696+00:00_rtJqiqzA	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T02:23:16.818696+00:00_rtJqiqzA	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:27:35.294447+00:00_ssKiS6Ts	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:27:35.294447+00:00_ssKiS6Ts	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T02:27:35.294447+00:00_ssKiS6Ts	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:30:15.572711+00:00_eqavJC9X	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:30:15.572711+00:00_eqavJC9X	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T02:30:15.572711+00:00_eqavJC9X	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:32:45.727146+00:00_n2nw2DoC	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:32:45.727146+00:00_n2nw2DoC	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T02:32:45.727146+00:00_n2nw2DoC	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:34:37.655396+00:00_G0njBlnU	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:34:37.655396+00:00_G0njBlnU	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T02:34:37.655396+00:00_G0njBlnU	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:38:52.261638+00:00_5JiJGh2w	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:41:02.609945+00:00_G3Wi2vD2	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:41:02.609945+00:00_G3Wi2vD2	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T02:41:02.609945+00:00_G3Wi2vD2	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:42:51.026850+00:00_QPvqNnz9	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T02:44:31.810891+00:00_HXUSH3rA	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:42:51.026850+00:00_QPvqNnz9	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:44:31.810891+00:00_HXUSH3rA	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T02:42:51.026850+00:00_QPvqNnz9	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:44:31.810891+00:00_HXUSH3rA	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:54:19.241683+00:00_WVWEGBBS	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:54:19.241683+00:00_WVWEGBBS	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T02:59:10.358954+00:00_0VI59KAD	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T02:59:10.358954+00:00_0VI59KAD	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	consultar	manual__2026-12-20T03:00:48.534241+00:00_AFH4iYZc	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T03:00:48.534241+00:00_AFH4iYZc	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T03:00:48.534241+00:00_AFH4iYZc	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T03:01:55.780272+00:00_Bw2Nqk4K	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T03:01:55.780272+00:00_Bw2Nqk4K	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T03:06:11.373398+00:00_FNMfZzUH	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T03:06:11.373398+00:00_FNMfZzUH	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T03:07:19.211316+00:00_dOf6ImON	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T03:07:19.211316+00:00_dOf6ImON	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	sensor_silver	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	-1	{"filepath": "/opt/airflow/data/processed/semanal.parquet"}	null
pipeline_read	sensor_silver2	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	-1	{"filepath": "/opt/airflow/data/processed/semanal2.parquet"}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	sensor_silver	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	-1	{"filepath": "/opt/airflow/data/processed/semanal_features.parquet"}	null
pipeline_read	sensor_silver2	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	-1	{"filepath": "/opt/airflow/data/processed/semanal2.parquet"}	null
pipeline_read	bronze_pipeline	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	features_pipeline	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	-1	{"templates_dict": null, "op_args": [], "op_kwargs": {}}	null
pipeline_read	sensor_silver	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	-1	{"filepath": "/opt/airflow/data/processed/semanal_features.parquet"}	null
pipeline_read	sensor_silver2	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	-1	{"filepath": "/opt/airflow/data/processed/semanal2.parquet"}	null
\.


--
-- Data for Name: serialized_dag; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.serialized_dag (id, dag_id, data, data_compressed, created_at, last_updated, dag_hash, dag_version_id) FROM stdin;
01a27394-a6a2-7039-8a9d-35b6fac30dc4	pipeline_read	{"__version": 2, "dag": {"catchup": false, "dag_id": "pipeline_read", "edge_info": {}, "tags": ["bronze", "orderflow", "silver"], "timetable": {"__type": "airflow.timetables.trigger.CronTriggerTimetable", "__var": {"expression": "0 0 * * *", "timezone": "UTC", "interval": 0.0, "run_immediately": false}}, "fileloc": "/opt/airflow/dags/dags_pipeline.py", "start_date": 1796947200.0, "timezone": "UTC", "task_group": {"_group_id": null, "group_display_name": "", "prefix_group_id": true, "tooltip": "", "ui_color": "CornflowerBlue", "ui_fgcolor": "#000", "children": {"sensor_silver": ["operator", "sensor_silver"], "sensor_silver2": ["operator", "sensor_silver2"], "consultar": ["operator", "consultar"], "bronze_pipeline": ["operator", "bronze_pipeline"], "features_pipeline": ["operator", "features_pipeline"], "silver_pipeline": ["operator", "silver_pipeline"]}, "upstream_group_ids": [], "downstream_group_ids": [], "upstream_task_ids": [], "downstream_task_ids": []}, "relative_fileloc": "dags_pipeline.py", "disable_bundle_versioning": false, "_processor_dags_folder": "/opt/airflow/dags", "tasks": [{"__var": {"ui_fgcolor": "#000", "task_id": "sensor_silver", "_is_sensor": true, "template_fields": ["filepath"], "task_type": "FileSensor", "on_failure_fail_dagrun": false, "start_trigger_args": {"__type": "START_TRIGGER_ARGS", "trigger_cls": "airflow.providers.standard.triggers.file.FileTrigger", "trigger_kwargs": {"__var": {}, "__type": "dict"}, "next_method": "execute_complete", "next_kwargs": null, "timeout": null}, "ui_color": "#91818a", "template_ext": [], "downstream_task_ids": ["silver_pipeline"], "pool": "default_pool", "is_setup": false, "weight_rule": "downstream", "reschedule": true, "start_from_trigger": false, "_needs_expansion": false, "template_fields_renderers": {}, "is_teardown": false, "_task_module": "airflow.providers.standard.sensors.filesystem", "filepath": "/opt/airflow/data/processed/semanal.parquet"}, "__type": "operator"}, {"__var": {"ui_fgcolor": "#000", "task_id": "sensor_silver2", "_is_sensor": true, "template_fields": ["filepath"], "task_type": "FileSensor", "on_failure_fail_dagrun": false, "start_trigger_args": {"__type": "START_TRIGGER_ARGS", "trigger_cls": "airflow.providers.standard.triggers.file.FileTrigger", "trigger_kwargs": {"__var": {}, "__type": "dict"}, "next_method": "execute_complete", "next_kwargs": null, "timeout": null}, "ui_color": "#91818a", "template_ext": [], "downstream_task_ids": ["silver_pipeline"], "pool": "default_pool", "is_setup": false, "weight_rule": "downstream", "reschedule": true, "start_from_trigger": false, "_needs_expansion": false, "template_fields_renderers": {}, "is_teardown": false, "_task_module": "airflow.providers.standard.sensors.filesystem", "filepath": "/opt/airflow/data/processed/semanal2.parquet"}, "__type": "operator"}, {"__var": {"ui_fgcolor": "#000", "task_id": "consultar", "template_fields": ["templates_dict", "op_args", "op_kwargs"], "task_type": "_PythonDecoratedOperator", "on_failure_fail_dagrun": false, "ui_color": "#ffefeb", "template_ext": [], "downstream_task_ids": ["bronze_pipeline"], "pool": "default_pool", "is_setup": false, "weight_rule": "downstream", "start_from_trigger": false, "_needs_expansion": false, "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "is_teardown": false, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.consultar", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}, {"__var": {"ui_fgcolor": "#000", "task_id": "bronze_pipeline", "template_fields": ["templates_dict", "op_args", "op_kwargs"], "task_type": "_PythonDecoratedOperator", "on_failure_fail_dagrun": false, "ui_color": "#ffefeb", "template_ext": [], "downstream_task_ids": ["features_pipeline"], "pool": "default_pool", "is_setup": false, "weight_rule": "downstream", "start_from_trigger": false, "_needs_expansion": false, "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "is_teardown": false, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.bronze_pipeline", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}, {"__var": {"ui_fgcolor": "#000", "task_id": "features_pipeline", "template_fields": ["templates_dict", "op_args", "op_kwargs"], "task_type": "_PythonDecoratedOperator", "on_failure_fail_dagrun": false, "ui_color": "#ffefeb", "template_ext": [], "downstream_task_ids": ["sensor_silver", "sensor_silver2"], "pool": "default_pool", "is_setup": false, "weight_rule": "downstream", "start_from_trigger": false, "_needs_expansion": false, "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "is_teardown": false, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.features_pipeline", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}, {"__var": {"ui_fgcolor": "#000", "task_id": "silver_pipeline", "template_fields": ["templates_dict", "op_args", "op_kwargs"], "task_type": "_PythonDecoratedOperator", "on_failure_fail_dagrun": false, "ui_color": "#ffefeb", "template_ext": [], "downstream_task_ids": [], "pool": "default_pool", "is_setup": false, "weight_rule": "downstream", "start_from_trigger": false, "_needs_expansion": false, "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "is_teardown": false, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.silver_pipeline", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}], "dag_dependencies": [], "params": []}}	\N	2026-12-14 08:04:11.554986+00	2026-12-14 08:04:11.554991+00	3fed698cb5d6c25b765545b35075eb31	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916d-6974-7468-a012-82634b0fa259	pipeline_read	{"__version": 2, "dag": {"timezone": "UTC", "edge_info": {}, "relative_fileloc": "dags_pipeline.py", "catchup": false, "dag_id": "pipeline_read", "tags": ["bronze", "orderflow", "silver"], "timetable": {"__type": "airflow.timetables.trigger.CronTriggerTimetable", "__var": {"expression": "0 0 * * *", "timezone": "UTC", "interval": 0.0, "run_immediately": false}}, "fileloc": "/opt/airflow/dags/dags_pipeline.py", "task_group": {"_group_id": null, "group_display_name": "", "prefix_group_id": true, "tooltip": "", "ui_color": "CornflowerBlue", "ui_fgcolor": "#000", "children": {"sensor_silver": ["operator", "sensor_silver"], "sensor_silver2": ["operator", "sensor_silver2"], "consultar": ["operator", "consultar"], "bronze_pipeline": ["operator", "bronze_pipeline"], "features_pipeline": ["operator", "features_pipeline"], "silver_pipeline": ["operator", "silver_pipeline"]}, "upstream_group_ids": [], "downstream_group_ids": [], "upstream_task_ids": [], "downstream_task_ids": []}, "start_date": 1796947200.0, "disable_bundle_versioning": false, "_processor_dags_folder": "/opt/airflow/dags", "tasks": [{"__var": {"template_fields": ["filepath"], "reschedule": true, "is_setup": false, "ui_fgcolor": "#000", "weight_rule": "downstream", "start_trigger_args": {"__type": "START_TRIGGER_ARGS", "trigger_cls": "airflow.providers.standard.triggers.file.FileTrigger", "trigger_kwargs": {"__var": {}, "__type": "dict"}, "next_method": "execute_complete", "next_kwargs": null, "timeout": null}, "downstream_task_ids": ["silver_pipeline"], "task_id": "sensor_silver", "_needs_expansion": false, "template_ext": [], "task_type": "FileSensor", "_is_sensor": true, "on_failure_fail_dagrun": false, "ui_color": "#91818a", "start_from_trigger": false, "pool": "default_pool", "is_teardown": false, "template_fields_renderers": {}, "_task_module": "airflow.providers.standard.sensors.filesystem", "filepath": "/opt/airflow/data/processed/semanal_features.parquet"}, "__type": "operator"}, {"__var": {"template_fields": ["filepath"], "reschedule": true, "is_setup": false, "ui_fgcolor": "#000", "weight_rule": "downstream", "start_trigger_args": {"__type": "START_TRIGGER_ARGS", "trigger_cls": "airflow.providers.standard.triggers.file.FileTrigger", "trigger_kwargs": {"__var": {}, "__type": "dict"}, "next_method": "execute_complete", "next_kwargs": null, "timeout": null}, "downstream_task_ids": ["silver_pipeline"], "task_id": "sensor_silver2", "_needs_expansion": false, "template_ext": [], "task_type": "FileSensor", "_is_sensor": true, "on_failure_fail_dagrun": false, "ui_color": "#91818a", "start_from_trigger": false, "pool": "default_pool", "is_teardown": false, "template_fields_renderers": {}, "_task_module": "airflow.providers.standard.sensors.filesystem", "filepath": "/opt/airflow/data/processed/semanal2.parquet"}, "__type": "operator"}, {"__var": {"template_fields": ["templates_dict", "op_args", "op_kwargs"], "is_setup": false, "ui_fgcolor": "#000", "weight_rule": "downstream", "downstream_task_ids": ["bronze_pipeline"], "task_id": "consultar", "_needs_expansion": false, "template_ext": [], "task_type": "_PythonDecoratedOperator", "on_failure_fail_dagrun": false, "ui_color": "#ffefeb", "start_from_trigger": false, "pool": "default_pool", "is_teardown": false, "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.consultar", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}, {"__var": {"template_fields": ["templates_dict", "op_args", "op_kwargs"], "is_setup": false, "ui_fgcolor": "#000", "weight_rule": "downstream", "downstream_task_ids": ["features_pipeline"], "task_id": "bronze_pipeline", "_needs_expansion": false, "template_ext": [], "task_type": "_PythonDecoratedOperator", "on_failure_fail_dagrun": false, "ui_color": "#ffefeb", "start_from_trigger": false, "pool": "default_pool", "is_teardown": false, "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.bronze_pipeline", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}, {"__var": {"template_fields": ["templates_dict", "op_args", "op_kwargs"], "is_setup": false, "ui_fgcolor": "#000", "weight_rule": "downstream", "downstream_task_ids": ["sensor_silver", "sensor_silver2"], "task_id": "features_pipeline", "_needs_expansion": false, "template_ext": [], "task_type": "_PythonDecoratedOperator", "on_failure_fail_dagrun": false, "ui_color": "#ffefeb", "start_from_trigger": false, "pool": "default_pool", "is_teardown": false, "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.features_pipeline", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}, {"__var": {"template_fields": ["templates_dict", "op_args", "op_kwargs"], "is_setup": false, "ui_fgcolor": "#000", "weight_rule": "downstream", "downstream_task_ids": [], "task_id": "silver_pipeline", "_needs_expansion": false, "template_ext": [], "task_type": "_PythonDecoratedOperator", "on_failure_fail_dagrun": false, "ui_color": "#ffefeb", "start_from_trigger": false, "pool": "default_pool", "is_teardown": false, "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.silver_pipeline", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}], "dag_dependencies": [], "params": []}}	\N	2026-12-20 03:09:56.468447+00	2026-12-20 03:09:56.46845+00	d31cea1a9ecae458e7120007d752fd89	01a2916d-6972-712c-9c51-96735b1e2dd0
01a2917e-6841-7453-b7c7-36d1e04a0d1d	pipeline_read	{"__version": 2, "dag": {"disable_bundle_versioning": false, "relative_fileloc": "dags_pipeline.py", "tags": ["bronze", "orderflow", "silver"], "task_group": {"_group_id": null, "group_display_name": "", "prefix_group_id": true, "tooltip": "", "ui_color": "CornflowerBlue", "ui_fgcolor": "#000", "children": {"sensor_silver": ["operator", "sensor_silver"], "sensor_silver2": ["operator", "sensor_silver2"], "consultar": ["operator", "consultar"], "bronze_pipeline": ["operator", "bronze_pipeline"], "features_pipeline": ["operator", "features_pipeline"], "silver_pipeline": ["operator", "silver_pipeline"]}, "upstream_group_ids": [], "downstream_group_ids": [], "upstream_task_ids": [], "downstream_task_ids": []}, "timezone": "UTC", "fileloc": "/opt/airflow/dags/dags_pipeline.py", "start_date": 1796947200.0, "catchup": false, "dag_id": "pipeline_read", "timetable": {"__type": "airflow.timetables.trigger.CronTriggerTimetable", "__var": {"expression": "0 0 * * *", "timezone": "UTC", "interval": 0.0, "run_immediately": false}}, "edge_info": {}, "_processor_dags_folder": "/opt/airflow/dags", "tasks": [{"__var": {"_is_sensor": true, "task_id": "sensor_silver", "template_fields_renderers": {}, "template_fields": ["templates_dict", "op_args", "op_kwargs"], "start_from_trigger": false, "downstream_task_ids": ["silver_pipeline"], "on_failure_fail_dagrun": false, "task_type": "PythonSensor", "_needs_expansion": false, "ui_color": "#e6f1f2", "reschedule": true, "is_setup": false, "pool": "default_pool", "weight_rule": "downstream", "template_ext": [], "ui_fgcolor": "#000", "is_teardown": false, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.archivo_existe", "_task_module": "airflow.providers.standard.sensors.python", "start_trigger_args": null, "op_args": [], "op_kwargs": {"ruta": "/opt/airflow/data/processed/semanal_features.parquet"}}, "__type": "operator"}, {"__var": {"_is_sensor": true, "task_id": "sensor_silver2", "template_fields_renderers": {}, "template_fields": ["templates_dict", "op_args", "op_kwargs"], "start_from_trigger": false, "downstream_task_ids": ["silver_pipeline"], "on_failure_fail_dagrun": false, "task_type": "PythonSensor", "_needs_expansion": false, "ui_color": "#e6f1f2", "reschedule": true, "is_setup": false, "pool": "default_pool", "weight_rule": "downstream", "template_ext": [], "ui_fgcolor": "#000", "is_teardown": false, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.archivo_existe", "_task_module": "airflow.providers.standard.sensors.python", "start_trigger_args": null, "op_args": [], "op_kwargs": {"ruta": "/opt/airflow/data/processed/semanal2.parquet"}}, "__type": "operator"}, {"__var": {"task_id": "consultar", "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "template_fields": ["templates_dict", "op_args", "op_kwargs"], "start_from_trigger": false, "downstream_task_ids": ["bronze_pipeline"], "on_failure_fail_dagrun": false, "task_type": "_PythonDecoratedOperator", "_needs_expansion": false, "ui_color": "#ffefeb", "is_setup": false, "pool": "default_pool", "weight_rule": "downstream", "template_ext": [], "ui_fgcolor": "#000", "is_teardown": false, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.consultar", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}, {"__var": {"task_id": "bronze_pipeline", "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "template_fields": ["templates_dict", "op_args", "op_kwargs"], "start_from_trigger": false, "downstream_task_ids": ["features_pipeline"], "on_failure_fail_dagrun": false, "task_type": "_PythonDecoratedOperator", "_needs_expansion": false, "ui_color": "#ffefeb", "is_setup": false, "pool": "default_pool", "weight_rule": "downstream", "template_ext": [], "ui_fgcolor": "#000", "is_teardown": false, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.bronze_pipeline", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}, {"__var": {"task_id": "features_pipeline", "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "template_fields": ["templates_dict", "op_args", "op_kwargs"], "start_from_trigger": false, "downstream_task_ids": ["sensor_silver", "sensor_silver2"], "on_failure_fail_dagrun": false, "task_type": "_PythonDecoratedOperator", "_needs_expansion": false, "ui_color": "#ffefeb", "is_setup": false, "pool": "default_pool", "weight_rule": "downstream", "template_ext": [], "ui_fgcolor": "#000", "is_teardown": false, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.features_pipeline", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}, {"__var": {"task_id": "silver_pipeline", "template_fields_renderers": {"templates_dict": "json", "op_args": "py", "op_kwargs": "py"}, "template_fields": ["templates_dict", "op_args", "op_kwargs"], "start_from_trigger": false, "downstream_task_ids": [], "on_failure_fail_dagrun": false, "task_type": "_PythonDecoratedOperator", "_needs_expansion": false, "ui_color": "#ffefeb", "is_setup": false, "pool": "default_pool", "weight_rule": "downstream", "template_ext": [], "ui_fgcolor": "#000", "is_teardown": false, "python_callable_name": "unusual_prefix_973c2441bc2f954c6d3ce1365b8629ad1bd68d52_dags_pipeline.silver_pipeline", "_task_module": "airflow.providers.standard.decorators.python", "_operator_name": "@task", "start_trigger_args": null, "op_args": [], "op_kwargs": {}}, "__type": "operator"}], "dag_dependencies": [], "params": []}}	\N	2026-12-20 03:28:30.273694+00	2026-12-20 03:28:30.273697+00	6805e4bfee2eb3e3e240230cf6aa00ed	01a2917e-683f-7c8e-804c-23ba09e66a36
\.


--
-- Data for Name: slot_pool; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.slot_pool (id, pool, slots, description, include_deferred) FROM stdin;
1	default_pool	128	Default pool	f
\.


--
-- Data for Name: task_instance; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.task_instance (id, task_id, dag_id, run_id, map_index, start_date, end_date, duration, state, try_number, max_tries, hostname, unixname, pool, pool_slots, queue, priority_weight, operator, custom_operator_name, queued_dttm, scheduled_dttm, queued_by_job_id, last_heartbeat_at, pid, executor, executor_config, updated_at, rendered_map_index, context_carrier, span_status, external_executor_id, trigger_id, trigger_timeout, next_method, next_kwargs, task_display_name, dag_version_id) FROM stdin;
01a27396-6a0a-75f0-8c08-ab298a53868f	consultar	pipeline_read	scheduled__2026-12-14T00:00:00+00:00	-1	2026-12-14 08:06:07.229023+00	2026-12-14 08:06:08.551465+00	1.322442	failed	1	0	72abd0505528	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-14 08:06:07.14993+00	2026-12-14 08:06:07.13456+00	9	2026-12-14 08:06:07.46667+00	59	\N	\\x80057d942e	2026-12-14 08:06:08.576808+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27395-ba77-79ef-89a6-fcf066bbdbd2	consultar	pipeline_read	manual__2026-12-14T08:05:21.943901+00:00_pgXMbtct	-1	2026-12-14 08:06:07.228577+00	2026-12-14 08:06:08.552228+00	1.323651	failed	1	0	72abd0505528	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-14 08:06:07.14993+00	2026-12-14 08:06:07.141156+00	9	2026-12-14 08:06:07.459528+00	58	\N	\\x80057d942e	2026-12-14 08:06:08.579244+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27396-6a0b-7d38-9334-d47d975fa55e	bronze_pipeline	pipeline_read	scheduled__2026-12-14T00:00:00+00:00	-1	2026-12-14 08:06:08.644435+00	2026-12-14 08:06:08.644435+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:06:08.645857+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27395-ba78-79f2-8778-6833c89156e9	bronze_pipeline	pipeline_read	manual__2026-12-14T08:05:21.943901+00:00_pgXMbtct	-1	2026-12-14 08:06:08.652723+00	2026-12-14 08:06:08.652723+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:06:08.653389+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27396-6a0c-79f6-aa85-9e41de7fe884	features_pipeline	pipeline_read	scheduled__2026-12-14T00:00:00+00:00	-1	2026-12-14 08:06:09.688394+00	2026-12-14 08:06:09.688394+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:06:09.689182+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27395-ba79-7ba8-9d95-0fb28d84b3d9	features_pipeline	pipeline_read	manual__2026-12-14T08:05:21.943901+00:00_pgXMbtct	-1	2026-12-14 08:06:09.695466+00	2026-12-14 08:06:09.695466+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:06:09.696124+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27396-6a08-727d-9ee8-0ce9405c8d6e	sensor_silver	pipeline_read	scheduled__2026-12-14T00:00:00+00:00	-1	2026-12-14 08:06:10.720108+00	2026-12-14 08:06:10.720108+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:06:10.720935+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27396-6a09-70fa-9984-0cb62054717b	sensor_silver2	pipeline_read	scheduled__2026-12-14T00:00:00+00:00	-1	2026-12-14 08:06:10.721867+00	2026-12-14 08:06:10.721867+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:06:10.722126+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27395-ba75-7593-a205-f16a70f581a4	sensor_silver	pipeline_read	manual__2026-12-14T08:05:21.943901+00:00_pgXMbtct	-1	2026-12-14 08:06:10.727459+00	2026-12-14 08:06:10.727459+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:06:10.728066+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27395-ba76-754f-8cf9-8aa56c4d1ab2	sensor_silver2	pipeline_read	manual__2026-12-14T08:05:21.943901+00:00_pgXMbtct	-1	2026-12-14 08:06:10.728899+00	2026-12-14 08:06:10.728899+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:06:10.729139+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27396-6a0d-74b4-a749-f267e53226e2	silver_pipeline	pipeline_read	scheduled__2026-12-14T00:00:00+00:00	-1	2026-12-14 08:06:11.752097+00	2026-12-14 08:06:11.752097+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:06:11.752865+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27395-ba7a-7eaa-b2fe-cfe16846410c	silver_pipeline	pipeline_read	manual__2026-12-14T08:05:21.943901+00:00_pgXMbtct	-1	2026-12-14 08:06:11.757772+00	2026-12-14 08:06:11.757772+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:06:11.758544+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2739a-13eb-7787-8df7-2aad2631e4a0	consultar	pipeline_read	manual__2026-12-14T08:10:06.956213+00:00_gm6IZDoz	-1	2026-12-14 08:10:07.852786+00	2026-12-14 08:10:09.219781+00	1.366995	failed	1	0	de29a5aa13ea	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-14 08:10:07.772785+00	2026-12-14 08:10:07.763025+00	11	2026-12-14 08:10:08.086582+00	50	\N	\\x80057d942e	2026-12-14 08:10:09.245543+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2739a-13ec-7669-9bea-bc0310f5a34c	bronze_pipeline	pipeline_read	manual__2026-12-14T08:10:06.956213+00:00_gm6IZDoz	-1	2026-12-14 08:10:09.859387+00	2026-12-14 08:10:09.859387+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:10:09.860609+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2739a-13ed-791f-8c5a-c2e7bb00fb01	features_pipeline	pipeline_read	manual__2026-12-14T08:10:06.956213+00:00_gm6IZDoz	-1	2026-12-14 08:10:10.894825+00	2026-12-14 08:10:10.894825+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:10:10.895584+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2739a-13e9-7a1e-a06d-da9a2a28ea45	sensor_silver	pipeline_read	manual__2026-12-14T08:10:06.956213+00:00_gm6IZDoz	-1	2026-12-14 08:10:11.918113+00	2026-12-14 08:10:11.918113+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:10:11.918881+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2739a-13ea-77af-860b-aa111b13c9db	sensor_silver2	pipeline_read	manual__2026-12-14T08:10:06.956213+00:00_gm6IZDoz	-1	2026-12-14 08:10:11.919423+00	2026-12-14 08:10:11.919423+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:10:11.91967+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2739a-13ee-739d-9160-55e9c00f9038	silver_pipeline	pipeline_read	manual__2026-12-14T08:10:06.956213+00:00_gm6IZDoz	-1	2026-12-14 08:10:12.739647+00	2026-12-14 08:10:12.739647+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:10:12.740434+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a0-44e6-79e6-9098-4593a837e65f	consultar	pipeline_read	manual__2026-12-14T08:16:52.748702+00:00_mvNII102	-1	2026-12-14 08:16:53.400575+00	2026-12-14 08:16:53.565533+00	0.164958	failed	1	0	de29a5aa13ea	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-14 08:16:53.371698+00	2026-12-14 08:16:53.363982+00	11	2026-12-14 08:16:53.561827+00	71	\N	\\x80057d942e	2026-12-14 08:16:53.573585+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a0-44e7-7fdf-8d99-4c8d50d8ec4c	bronze_pipeline	pipeline_read	manual__2026-12-14T08:16:52.748702+00:00_mvNII102	-1	2026-12-14 08:16:54.338701+00	2026-12-14 08:16:54.338701+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:16:54.339461+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a0-44e8-709d-b118-b58dc855b894	features_pipeline	pipeline_read	manual__2026-12-14T08:16:52.748702+00:00_mvNII102	-1	2026-12-14 08:16:55.369315+00	2026-12-14 08:16:55.369315+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:16:55.370106+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a0-44e4-7dd7-9bc6-4102b019a920	sensor_silver	pipeline_read	manual__2026-12-14T08:16:52.748702+00:00_mvNII102	-1	2026-12-14 08:16:56.39223+00	2026-12-14 08:16:56.39223+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:16:56.393093+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a0-44e9-758d-aed8-1f69f3c6ff6f	silver_pipeline	pipeline_read	manual__2026-12-14T08:16:52.748702+00:00_mvNII102	-1	2026-12-14 08:16:57.416831+00	2026-12-14 08:16:57.416831+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:16:57.417659+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e35-56d0-7ac6-8095-fd362fcfd056	silver_pipeline	pipeline_read	manual__2026-12-16T09:35:54.356913+00:00_7Xyjj8Hy	-1	2026-12-16 09:35:58.048453+00	2026-12-16 09:35:58.048453+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:35:58.049285+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a0-44e5-72a5-8e43-0abdbe219167	sensor_silver2	pipeline_read	manual__2026-12-14T08:16:52.748702+00:00_mvNII102	-1	2026-12-14 08:16:56.393708+00	2026-12-14 08:16:56.393708+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:16:56.393984+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a6-e2cb-7fdb-8ba4-78cfc632303e	consultar	pipeline_read	manual__2026-12-14T08:24:05.704227+00:00_sqsYOEK8	-1	2026-12-14 08:24:06.845519+00	2026-12-14 08:24:11.221599+00	4.37608	failed	1	0	ad7118d5fe8e	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-14 08:24:06.753179+00	2026-12-14 08:24:06.736756+00	13	2026-12-14 08:24:09.990323+00	50	\N	\\x80057d942e	2026-12-14 08:24:11.234339+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a6-e2cc-7dd4-951e-4962116660f2	bronze_pipeline	pipeline_read	manual__2026-12-14T08:24:05.704227+00:00_sqsYOEK8	-1	2026-12-14 08:24:11.668091+00	2026-12-14 08:24:11.668091+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:24:11.66925+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a6-e2cd-7435-a7b2-3c42955876e5	features_pipeline	pipeline_read	manual__2026-12-14T08:24:05.704227+00:00_sqsYOEK8	-1	2026-12-14 08:24:12.703675+00	2026-12-14 08:24:12.703675+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:24:12.704503+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a6-e2c9-76da-a623-19f22eca3c96	sensor_silver	pipeline_read	manual__2026-12-14T08:24:05.704227+00:00_sqsYOEK8	-1	2026-12-14 08:24:13.725748+00	2026-12-14 08:24:13.725748+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:24:13.72652+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a6-e2ca-7400-a06c-b0c8a7a753dc	sensor_silver2	pipeline_read	manual__2026-12-14T08:24:05.704227+00:00_sqsYOEK8	-1	2026-12-14 08:24:13.727083+00	2026-12-14 08:24:13.727083+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:24:13.727335+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a273a6-e2ce-793a-98d0-3a423bc04974	silver_pipeline	pipeline_read	manual__2026-12-14T08:24:05.704227+00:00_sqsYOEK8	-1	2026-12-14 08:24:14.748434+00	2026-12-14 08:24:14.748434+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-14 08:24:14.749196+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2780d-cbb5-7f33-8327-8e20ecb75844	consultar	pipeline_read	scheduled__2026-12-15T00:00:00+00:00	-1	2026-12-15 04:54:59.824758+00	2026-12-15 04:55:00.031083+00	0.206325	failed	2	0	ad7118d5fe8e	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-15 04:54:59.848552+00	2026-12-15 04:54:59.839693+00	13	2026-12-15 04:55:00.026515+00	58	\N	\\x80057d942e	2026-12-15 04:55:00.049642+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2780d-cbb6-7511-88a8-e76f77e44949	bronze_pipeline	pipeline_read	scheduled__2026-12-15T00:00:00+00:00	-1	2026-12-15 04:55:00.903076+00	2026-12-15 04:55:00.903076+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-15 04:55:00.904061+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2780d-cbb7-7346-8ae5-ed8a1dc2b1f6	features_pipeline	pipeline_read	scheduled__2026-12-15T00:00:00+00:00	-1	2026-12-15 04:55:00.940303+00	2026-12-15 04:55:00.940303+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-15 04:55:00.941042+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2780d-cbb3-7831-a2c4-061e7a5e9310	sensor_silver	pipeline_read	scheduled__2026-12-15T00:00:00+00:00	-1	2026-12-15 04:55:01.967174+00	2026-12-15 04:55:01.967174+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-15 04:55:01.968235+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2780d-cbb4-7090-a661-de68e6e783b9	sensor_silver2	pipeline_read	scheduled__2026-12-15T00:00:00+00:00	-1	2026-12-15 04:55:01.969108+00	2026-12-15 04:55:01.969108+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-15 04:55:01.969492+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2780d-cbb8-75a6-a23c-588bdb555ed2	silver_pipeline	pipeline_read	scheduled__2026-12-15T00:00:00+00:00	-1	2026-12-15 04:55:02.995394+00	2026-12-15 04:55:02.995394+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-15 04:55:02.996284+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e30-7e14-729b-9ce0-6053b960550b	consultar	pipeline_read	scheduled__2026-12-16T00:00:00+00:00	-1	2026-12-16 09:30:37.10103+00	2026-12-16 09:30:38.97918+00	1.87815	failed	1	0	ad7118d5fe8e	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-16 09:30:37.028556+00	2026-12-16 09:30:37.009412+00	15	2026-12-16 09:30:38.380177+00	32	\N	\\x80057d942e	2026-12-16 09:30:39.002742+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e30-7e15-798a-9d3a-96682b743b19	bronze_pipeline	pipeline_read	scheduled__2026-12-16T00:00:00+00:00	-1	2026-12-16 09:30:39.120234+00	2026-12-16 09:30:39.120234+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:30:39.12156+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e30-7e16-7ea6-9680-6b7550ff7db1	features_pipeline	pipeline_read	scheduled__2026-12-16T00:00:00+00:00	-1	2026-12-16 09:30:40.152472+00	2026-12-16 09:30:40.152472+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:30:40.153221+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e30-7e12-7a40-9efb-5ac4536153fb	sensor_silver	pipeline_read	scheduled__2026-12-16T00:00:00+00:00	-1	2026-12-16 09:30:41.174515+00	2026-12-16 09:30:41.174515+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:30:41.175256+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e30-7e13-7ee0-be96-157fde48da8b	sensor_silver2	pipeline_read	scheduled__2026-12-16T00:00:00+00:00	-1	2026-12-16 09:30:41.176149+00	2026-12-16 09:30:41.176149+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:30:41.17643+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e30-7e17-767d-b6f8-5ced2227d435	silver_pipeline	pipeline_read	scheduled__2026-12-16T00:00:00+00:00	-1	2026-12-16 09:30:41.889266+00	2026-12-16 09:30:41.889266+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:30:41.890023+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e35-56cd-7f1d-815c-c7670fd2b34a	consultar	pipeline_read	manual__2026-12-16T09:35:54.356913+00:00_7Xyjj8Hy	-1	2026-12-16 09:35:55.100499+00	2026-12-16 09:35:55.265532+00	0.165033	failed	1	0	ad7118d5fe8e	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-16 09:35:55.074629+00	2026-12-16 09:35:55.067212+00	15	2026-12-16 09:35:55.261683+00	76	\N	\\x80057d942e	2026-12-16 09:35:55.285885+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e35-56ce-7bd7-a4cc-afdc92242459	bronze_pipeline	pipeline_read	manual__2026-12-16T09:35:54.356913+00:00_7Xyjj8Hy	-1	2026-12-16 09:35:56.112852+00	2026-12-16 09:35:56.112852+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:35:56.11359+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e35-56cf-714d-bc17-8cb61a654cb5	features_pipeline	pipeline_read	manual__2026-12-16T09:35:54.356913+00:00_7Xyjj8Hy	-1	2026-12-16 09:35:57.137898+00	2026-12-16 09:35:57.137898+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:35:57.138629+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e35-56cb-7f9a-aa71-96f8f9b622c1	sensor_silver	pipeline_read	manual__2026-12-16T09:35:54.356913+00:00_7Xyjj8Hy	-1	2026-12-16 09:35:57.403723+00	2026-12-16 09:35:57.403723+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:35:57.404485+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e35-56cc-77ba-98f5-6731939fda0f	sensor_silver2	pipeline_read	manual__2026-12-16T09:35:54.356913+00:00_7Xyjj8Hy	-1	2026-12-16 09:35:57.405425+00	2026-12-16 09:35:57.405425+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:35:57.405669+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a7-0314-7709-b7ed-160cb99168bb	features_pipeline	pipeline_read	manual__2026-12-19T23:33:13.915219+00:00_IDfYvHGe	-1	2026-12-19 23:33:20.386899+00	2026-12-19 23:33:20.386899+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:33:20.387559+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e43-3993-760a-ab90-c33a532aa414	consultar	pipeline_read	manual__2026-12-16T09:51:04.371122+00:00_WnLud2fw	-1	2026-12-16 09:51:04.948817+00	2026-12-16 09:51:11.745492+00	6.796675	failed	1	0	5ee9359bbb9f	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-16 09:51:04.827381+00	2026-12-16 09:51:04.815938+00	21	2026-12-16 09:51:06.721401+00	56	\N	\\x80057d942e	2026-12-16 09:51:11.765305+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e43-3994-7b8d-a36b-444f2307b490	bronze_pipeline	pipeline_read	manual__2026-12-16T09:51:04.371122+00:00_WnLud2fw	-1	2026-12-16 09:51:12.520195+00	2026-12-16 09:51:12.520195+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:51:12.521562+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e43-3995-7efc-a080-bc531b2eda1a	features_pipeline	pipeline_read	manual__2026-12-16T09:51:04.371122+00:00_WnLud2fw	-1	2026-12-16 09:51:13.560372+00	2026-12-16 09:51:13.560372+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:51:13.561215+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e43-3991-7f46-8b4c-a8b6c4582595	sensor_silver	pipeline_read	manual__2026-12-16T09:51:04.371122+00:00_WnLud2fw	-1	2026-12-16 09:51:14.591843+00	2026-12-16 09:51:14.591843+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:51:14.593139+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e43-3992-775f-ba2d-cfe3e5608f6a	sensor_silver2	pipeline_read	manual__2026-12-16T09:51:04.371122+00:00_WnLud2fw	-1	2026-12-16 09:51:14.594242+00	2026-12-16 09:51:14.594242+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:51:14.594729+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a27e43-3996-7d51-96f1-745fb0370c78	silver_pipeline	pipeline_read	manual__2026-12-16T09:51:04.371122+00:00_WnLud2fw	-1	2026-12-16 09:51:14.95534+00	2026-12-16 09:51:14.95534+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-16 09:51:14.956096+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a28672-cfd2-722d-a82a-0a23e51515f2	consultar	pipeline_read	scheduled__2026-12-18T00:00:00+00:00	-1	2026-12-18 00:00:01.059891+00	2026-12-18 00:00:02.623018+00	1.563127	failed	1	0	5ee9359bbb9f	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-18 00:00:01.008062+00	2026-12-18 00:00:00.999993+00	23	2026-12-18 00:00:01.59925+00	32	\N	\\x80057d942e	2026-12-18 00:00:02.640737+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a28672-cfd3-7b9a-90c9-f06f00f3b6db	bronze_pipeline	pipeline_read	scheduled__2026-12-18T00:00:00+00:00	-1	2026-12-18 00:00:03.232829+00	2026-12-18 00:00:03.232829+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-18 00:00:03.233988+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a28672-cfd4-7dad-9a2b-319a9c4cf2f5	features_pipeline	pipeline_read	scheduled__2026-12-18T00:00:00+00:00	-1	2026-12-18 00:00:04.265325+00	2026-12-18 00:00:04.265325+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-18 00:00:04.266062+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a28672-cfd0-7cf1-973d-04ecb1560aff	sensor_silver	pipeline_read	scheduled__2026-12-18T00:00:00+00:00	-1	2026-12-18 00:00:04.962138+00	2026-12-18 00:00:04.962138+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-18 00:00:04.96288+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a28672-cfd1-7f98-ab40-50c3eaa8674a	sensor_silver2	pipeline_read	scheduled__2026-12-18T00:00:00+00:00	-1	2026-12-18 00:00:04.963396+00	2026-12-18 00:00:04.963396+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-18 00:00:04.963649+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a28672-cfd5-7351-bc07-557f0899e334	silver_pipeline	pipeline_read	scheduled__2026-12-18T00:00:00+00:00	-1	2026-12-18 00:00:05.988281+00	2026-12-18 00:00:05.988281+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-18 00:00:05.989007+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2814c-72bb-7ad3-a92c-511580826a3d	consultar	pipeline_read	scheduled__2026-12-17T00:00:00+00:00	-1	2026-12-17 00:00:00.740722+00	2026-12-17 00:00:01.985674+00	1.244952	failed	1	0	5ee9359bbb9f	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-17 00:00:00.717818+00	2026-12-17 00:00:00.710728+00	21	2026-12-17 00:00:00.979401+00	76	\N	\\x80057d942e	2026-12-17 00:00:02.004476+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2814c-72bc-71da-a510-80f5af0e8e70	bronze_pipeline	pipeline_read	scheduled__2026-12-17T00:00:00+00:00	-1	2026-12-17 00:00:02.535214+00	2026-12-17 00:00:02.535214+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-17 00:00:02.535926+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2814c-72bd-758c-be8a-52a7ef625aa8	features_pipeline	pipeline_read	scheduled__2026-12-17T00:00:00+00:00	-1	2026-12-17 00:00:03.561961+00	2026-12-17 00:00:03.561961+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-17 00:00:03.562701+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2814c-72b9-7e75-803b-e6a5b5e1b84c	sensor_silver	pipeline_read	scheduled__2026-12-17T00:00:00+00:00	-1	2026-12-17 00:00:04.58418+00	2026-12-17 00:00:04.58418+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-17 00:00:04.584881+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2814c-72ba-7ccf-92da-f2c1ba0fa042	sensor_silver2	pipeline_read	scheduled__2026-12-17T00:00:00+00:00	-1	2026-12-17 00:00:04.585387+00	2026-12-17 00:00:04.585387+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-17 00:00:04.585615+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2814c-72be-7a87-93ee-81c1d31ea254	silver_pipeline	pipeline_read	scheduled__2026-12-17T00:00:00+00:00	-1	2026-12-17 00:00:04.761445+00	2026-12-17 00:00:04.761445+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-17 00:00:04.762165+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29092-92cb-77c6-8bfd-962099403122	consultar	pipeline_read	scheduled__2026-12-19T00:00:00+00:00	-1	2026-12-19 23:10:54.815875+00	2026-12-19 23:10:57.684116+00	2.868241	failed	1	0	5ee9359bbb9f	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:10:54.752527+00	2026-12-19 23:10:54.733334+00	25	2026-12-19 23:10:56.668292+00	32	\N	\\x80057d942e	2026-12-19 23:10:57.702925+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29092-92cc-7bf9-b7e2-939b71f37d40	bronze_pipeline	pipeline_read	scheduled__2026-12-19T00:00:00+00:00	-1	2026-12-19 23:10:57.859261+00	2026-12-19 23:10:57.859261+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:10:57.860614+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29092-92cd-781a-bd3f-c2e57a999fc5	features_pipeline	pipeline_read	scheduled__2026-12-19T00:00:00+00:00	-1	2026-12-19 23:10:58.890534+00	2026-12-19 23:10:58.890534+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:10:58.891264+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29092-92c9-74d4-91b0-a72caf75f9f2	sensor_silver	pipeline_read	scheduled__2026-12-19T00:00:00+00:00	-1	2026-12-19 23:10:59.60897+00	2026-12-19 23:10:59.60897+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:10:59.60967+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29092-92ca-7135-810d-31e6a70a5197	sensor_silver2	pipeline_read	scheduled__2026-12-19T00:00:00+00:00	-1	2026-12-19 23:10:59.610549+00	2026-12-19 23:10:59.610549+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:10:59.610846+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29092-92ce-7750-9696-908df919adc6	silver_pipeline	pipeline_read	scheduled__2026-12-19T00:00:00+00:00	-1	2026-12-19 23:11:00.636864+00	2026-12-19 23:11:00.636864+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:11:00.637708+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a7-0315-7bff-80ae-acece9e57996	silver_pipeline	pipeline_read	manual__2026-12-19T23:33:13.915219+00:00_IDfYvHGe	-1	2026-12-19 23:33:20.501802+00	2026-12-19 23:33:20.501802+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:33:20.502527+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29096-c970-7c28-8615-07ec7ace98da	consultar	pipeline_read	manual__2026-12-19T23:15:30.587318+00:00_BlWhJ0Va	-1	2026-12-19 23:15:31.132137+00	2026-12-19 23:15:32.33692+00	1.204783	failed	1	0	5ee9359bbb9f	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:15:31.076025+00	2026-12-19 23:15:31.066477+00	27	2026-12-19 23:15:31.485343+00	50	\N	\\x80057d942e	2026-12-19 23:15:32.355954+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29096-c971-7fa0-b25c-f00a0f071e42	bronze_pipeline	pipeline_read	manual__2026-12-19T23:15:30.587318+00:00_BlWhJ0Va	-1	2026-12-19 23:15:33.163426+00	2026-12-19 23:15:33.163426+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:15:33.164649+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29096-c972-73e6-b797-315716dd33a8	features_pipeline	pipeline_read	manual__2026-12-19T23:15:30.587318+00:00_BlWhJ0Va	-1	2026-12-19 23:15:34.035003+00	2026-12-19 23:15:34.035003+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:15:34.035858+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29096-c96e-7c67-9fcc-08321a4b0971	sensor_silver	pipeline_read	manual__2026-12-19T23:15:30.587318+00:00_BlWhJ0Va	-1	2026-12-19 23:15:35.058576+00	2026-12-19 23:15:35.058576+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:15:35.059321+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29096-c96f-74e5-aead-87bb4191f28b	sensor_silver2	pipeline_read	manual__2026-12-19T23:15:30.587318+00:00_BlWhJ0Va	-1	2026-12-19 23:15:35.059858+00	2026-12-19 23:15:35.059858+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:15:35.060092+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29096-c973-75e1-af08-0745ccf5e6fa	silver_pipeline	pipeline_read	manual__2026-12-19T23:15:30.587318+00:00_BlWhJ0Va	-1	2026-12-19 23:15:36.081717+00	2026-12-19 23:15:36.081717+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:15:36.082686+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29098-0fe9-71a3-a0b9-e43f7d99e558	consultar	pipeline_read	manual__2026-12-19T23:16:54.161421+00:00_P2vZuDBC	-1	2026-12-19 23:16:55.386865+00	2026-12-19 23:17:01.254384+00	5.867519	failed	1	0	5ee9359bbb9f	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:16:55.359715+00	2026-12-19 23:16:55.352562+00	27	2026-12-19 23:16:55.424643+00	82	\N	\\x80057d942e	2026-12-19 23:17:01.261727+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29098-0fea-72d4-a836-5af56ffceba8	bronze_pipeline	pipeline_read	manual__2026-12-19T23:16:54.161421+00:00_P2vZuDBC	-1	2026-12-19 23:17:01.399516+00	2026-12-19 23:17:01.399516+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:17:01.400299+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29098-0feb-7c54-b957-9cef0554dcc8	features_pipeline	pipeline_read	manual__2026-12-19T23:16:54.161421+00:00_P2vZuDBC	-1	2026-12-19 23:17:02.426057+00	2026-12-19 23:17:02.426057+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:17:02.426797+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29098-0fe7-7430-8344-e4fb40ef18f1	sensor_silver	pipeline_read	manual__2026-12-19T23:16:54.161421+00:00_P2vZuDBC	-1	2026-12-19 23:17:03.448646+00	2026-12-19 23:17:03.448646+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:17:03.44938+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29098-0fe8-728e-9f84-6ff847730cfa	sensor_silver2	pipeline_read	manual__2026-12-19T23:16:54.161421+00:00_P2vZuDBC	-1	2026-12-19 23:17:03.449869+00	2026-12-19 23:17:03.449869+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:17:03.450116+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29098-0fec-76bf-afe9-413ac3cf3e77	silver_pipeline	pipeline_read	manual__2026-12-19T23:16:54.161421+00:00_P2vZuDBC	-1	2026-12-19 23:17:04.374335+00	2026-12-19 23:17:04.374335+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:17:04.375154+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a2-6f37-76fa-9893-8f0492db6f28	consultar	pipeline_read	manual__2026-12-19T23:28:13.919401+00:00_mmZ6aBGr	-1	2026-12-19 23:28:14.64756+00	2026-12-19 23:28:18.568342+00	3.920782	failed	1	0	73c037d92cb6	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:28:14.56732+00	2026-12-19 23:28:14.558676+00	31	2026-12-19 23:28:15.933347+00	56	\N	\\x80057d942e	2026-12-19 23:28:18.590933+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a2-6f38-7122-8b90-441cf60b00c2	bronze_pipeline	pipeline_read	manual__2026-12-19T23:28:13.919401+00:00_mmZ6aBGr	-1	2026-12-19 23:28:19.595454+00	2026-12-19 23:28:19.595454+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:28:19.596733+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a2-6f39-7588-9d30-bdeebfafe828	features_pipeline	pipeline_read	manual__2026-12-19T23:28:13.919401+00:00_mmZ6aBGr	-1	2026-12-19 23:28:20.093572+00	2026-12-19 23:28:20.093572+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:28:20.094329+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a2-6f35-7c8a-b0b3-ac45b2693cc9	sensor_silver	pipeline_read	manual__2026-12-19T23:28:13.919401+00:00_mmZ6aBGr	-1	2026-12-19 23:28:20.524901+00	2026-12-19 23:28:20.524901+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:28:20.525635+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a2-6f36-75f0-a6c0-c0c4e67c21f4	sensor_silver2	pipeline_read	manual__2026-12-19T23:28:13.919401+00:00_mmZ6aBGr	-1	2026-12-19 23:28:20.526696+00	2026-12-19 23:28:20.526696+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:28:20.526961+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a2-6f3a-765b-9aa8-389ca5cf928a	silver_pipeline	pipeline_read	manual__2026-12-19T23:28:13.919401+00:00_mmZ6aBGr	-1	2026-12-19 23:28:21.566281+00	2026-12-19 23:28:21.566281+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:28:21.567141+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a3-5fa4-7e79-b1d3-1600226569ba	consultar	pipeline_read	manual__2026-12-19T23:29:14.910937+00:00_anT126Uh	-1	2026-12-19 23:29:20.561538+00	2026-12-19 23:29:32.131429+00	11.569891	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:29:20.455342+00	2026-12-19 23:29:20.435564+00	33	2026-12-19 23:29:24.345129+00	49	\N	\\x80057d942e	2026-12-19 23:29:32.141746+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a3-5fa5-7941-9f5d-fe9d6014f8f9	bronze_pipeline	pipeline_read	manual__2026-12-19T23:29:14.910937+00:00_anT126Uh	-1	2026-12-19 23:29:32.446452+00	2026-12-19 23:29:32.446452+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:29:32.447537+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a3-5fa6-7cff-abeb-05dfc7f95ef7	features_pipeline	pipeline_read	manual__2026-12-19T23:29:14.910937+00:00_anT126Uh	-1	2026-12-19 23:29:33.577043+00	2026-12-19 23:29:33.577043+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:29:33.577887+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a3-5fa2-7e94-9e5a-9a4e2b38199c	sensor_silver	pipeline_read	manual__2026-12-19T23:29:14.910937+00:00_anT126Uh	-1	2026-12-19 23:29:34.599879+00	2026-12-19 23:29:34.599879+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:29:34.600645+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a3-5fa3-7024-8d3b-9505ca535b89	sensor_silver2	pipeline_read	manual__2026-12-19T23:29:14.910937+00:00_anT126Uh	-1	2026-12-19 23:29:34.601521+00	2026-12-19 23:29:34.601521+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:29:34.601765+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a3-5fa7-7113-be25-ae7ad391569c	silver_pipeline	pipeline_read	manual__2026-12-19T23:29:14.910937+00:00_anT126Uh	-1	2026-12-19 23:29:35.371542+00	2026-12-19 23:29:35.371542+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:29:35.372247+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a7-0312-70dd-93df-1f501372dbf9	consultar	pipeline_read	manual__2026-12-19T23:33:13.915219+00:00_IDfYvHGe	-1	2026-12-19 23:33:14.289064+00	2026-12-19 23:33:20.242595+00	5.953531	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:33:14.265665+00	2026-12-19 23:33:14.258056+00	33	2026-12-19 23:33:14.335644+00	125	\N	\\x80057d942e	2026-12-19 23:33:20.250298+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a7-0313-7757-baad-1368df59f583	bronze_pipeline	pipeline_read	manual__2026-12-19T23:33:13.915219+00:00_IDfYvHGe	-1	2026-12-19 23:33:20.336112+00	2026-12-19 23:33:20.336112+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:33:20.336971+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a7-0310-747c-8bfb-0b5d03b383cf	sensor_silver	pipeline_read	manual__2026-12-19T23:33:13.915219+00:00_IDfYvHGe	-1	2026-12-19 23:33:20.431548+00	2026-12-19 23:33:20.431548+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:33:20.43244+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a7-0311-72b4-9066-baa763d37c49	sensor_silver2	pipeline_read	manual__2026-12-19T23:33:13.915219+00:00_IDfYvHGe	-1	2026-12-19 23:33:20.433449+00	2026-12-19 23:33:20.433449+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:33:20.433735+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bf-842a-7db5-ac50-ce4308520a83	consultar	pipeline_read	scheduled__2026-12-20T00:00:00+00:00	-1	2026-12-20 00:00:00.083818+00	2026-12-20 00:00:10.304724+00	10.220906	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 00:00:00.060231+00	2026-12-20 00:00:00.053363+00	33	2026-12-20 00:00:05.248803+00	365	\N	\\x80057d942e	2026-12-20 00:00:10.312964+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a4-3c35-76ec-a14c-7137ab89d33a	consultar	pipeline_read	manual__2026-12-19T23:30:11.936131+00:00_E0WKVoMN	-1	2026-12-19 23:30:12.626245+00	2026-12-19 23:30:18.578463+00	5.952218	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:30:12.593391+00	2026-12-19 23:30:12.58501+00	33	2026-12-19 23:30:12.663282+00	87	\N	\\x80057d942e	2026-12-19 23:30:18.585886+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a4-3c36-72fe-ae97-c4616ee74c7c	bronze_pipeline	pipeline_read	manual__2026-12-19T23:30:11.936131+00:00_E0WKVoMN	-1	2026-12-19 23:30:18.641275+00	2026-12-19 23:30:18.641275+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:30:18.641998+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a4-3c37-7ee1-9417-e12e7091e04a	features_pipeline	pipeline_read	manual__2026-12-19T23:30:11.936131+00:00_E0WKVoMN	-1	2026-12-19 23:30:19.668073+00	2026-12-19 23:30:19.668073+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:30:19.668816+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a4-3c33-7e69-accd-bd329b995083	sensor_silver	pipeline_read	manual__2026-12-19T23:30:11.936131+00:00_E0WKVoMN	-1	2026-12-19 23:30:20.373142+00	2026-12-19 23:30:20.373142+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:30:20.373845+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a4-3c34-7a84-a376-1b4135aafd20	sensor_silver2	pipeline_read	manual__2026-12-19T23:30:11.936131+00:00_E0WKVoMN	-1	2026-12-19 23:30:20.37487+00	2026-12-19 23:30:20.37487+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:30:20.375208+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a4-3c38-7224-9643-839e41a3dd52	silver_pipeline	pipeline_read	manual__2026-12-19T23:30:11.936131+00:00_E0WKVoMN	-1	2026-12-19 23:30:20.407566+00	2026-12-19 23:30:20.407566+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:30:20.408313+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bf-842b-777c-bf45-ca8a0e97c9ed	bronze_pipeline	pipeline_read	scheduled__2026-12-20T00:00:00+00:00	-1	2026-12-20 00:00:10.394491+00	2026-12-20 00:00:10.394491+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 00:00:10.395182+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bf-842c-73cd-af89-aa35c58e0744	features_pipeline	pipeline_read	scheduled__2026-12-20T00:00:00+00:00	-1	2026-12-20 00:00:11.421927+00	2026-12-20 00:00:11.421927+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 00:00:11.422651+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a8-96ae-75dc-acd8-ffc69c7e005f	consultar	pipeline_read	manual__2026-12-19T23:34:57.230242+00:00_TYnUcbU0	-1	2026-12-19 23:34:57.659574+00	2026-12-19 23:35:04.054205+00	6.394631	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:34:57.63305+00	2026-12-19 23:34:57.624723+00	33	2026-12-19 23:34:57.830985+00	157	\N	\\x80057d942e	2026-12-19 23:35:04.064594+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a8-96af-7ae2-9cf1-c641af2d1df8	bronze_pipeline	pipeline_read	manual__2026-12-19T23:34:57.230242+00:00_TYnUcbU0	-1	2026-12-19 23:35:04.697563+00	2026-12-19 23:35:04.697563+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:35:04.698309+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a8-96b0-7663-9e2c-bbaa6fa99cf2	features_pipeline	pipeline_read	manual__2026-12-19T23:34:57.230242+00:00_TYnUcbU0	-1	2026-12-19 23:35:05.708329+00	2026-12-19 23:35:05.708329+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:35:05.70909+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a8-96ac-767b-a6a4-981b7e1d55af	sensor_silver	pipeline_read	manual__2026-12-19T23:34:57.230242+00:00_TYnUcbU0	-1	2026-12-19 23:35:06.646503+00	2026-12-19 23:35:06.646503+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:35:06.647257+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a8-96ad-7745-8778-5dc8f95b2ac9	sensor_silver2	pipeline_read	manual__2026-12-19T23:34:57.230242+00:00_TYnUcbU0	-1	2026-12-19 23:35:06.648201+00	2026-12-19 23:35:06.648201+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:35:06.648484+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290a8-96b1-725a-9814-ed87abaee889	silver_pipeline	pipeline_read	manual__2026-12-19T23:34:57.230242+00:00_TYnUcbU0	-1	2026-12-19 23:35:07.673238+00	2026-12-19 23:35:07.673238+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:35:07.673986+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290ac-74a6-7855-8f9f-9e731c838b73	consultar	pipeline_read	manual__2026-12-19T23:39:10.669328+00:00_WKgOMvYX	-1	2026-12-19 23:39:11.331076+00	2026-12-19 23:39:17.246002+00	5.914926	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:39:11.307249+00	2026-12-19 23:39:11.300063+00	33	2026-12-19 23:39:11.383426+00	189	\N	\\x80057d942e	2026-12-19 23:39:17.25276+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290ac-74a7-7d5b-9c9c-059a27dc6751	bronze_pipeline	pipeline_read	manual__2026-12-19T23:39:10.669328+00:00_WKgOMvYX	-1	2026-12-19 23:39:17.514294+00	2026-12-19 23:39:17.514294+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:39:17.514974+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290ac-74a4-7c67-a7e1-2ba4644c9b1b	sensor_silver	pipeline_read	manual__2026-12-19T23:39:10.669328+00:00_WKgOMvYX	-1	2026-12-19 23:39:19.56493+00	2026-12-19 23:39:19.56493+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:39:19.565659+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290ac-74a5-7a52-b15b-24a170f54b22	sensor_silver2	pipeline_read	manual__2026-12-19T23:39:10.669328+00:00_WKgOMvYX	-1	2026-12-19 23:39:19.566552+00	2026-12-19 23:39:19.566552+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:39:19.566801+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bf-8428-7b07-95fa-e65dac295bb3	sensor_silver	pipeline_read	scheduled__2026-12-20T00:00:00+00:00	-1	2026-12-20 00:00:12.052964+00	2026-12-20 00:00:12.052964+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 00:00:12.053691+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bf-8429-7175-a744-eb92d2819afc	sensor_silver2	pipeline_read	scheduled__2026-12-20T00:00:00+00:00	-1	2026-12-20 00:00:12.05453+00	2026-12-20 00:00:12.05453+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 00:00:12.05476+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290ac-74a8-7422-9f18-64353a3e3327	features_pipeline	pipeline_read	manual__2026-12-19T23:39:10.669328+00:00_WKgOMvYX	-1	2026-12-19 23:39:18.542513+00	2026-12-19 23:39:18.542513+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:39:18.54325+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290ac-74a9-735d-a04d-c52a1e1201b8	silver_pipeline	pipeline_read	manual__2026-12-19T23:39:10.669328+00:00_WKgOMvYX	-1	2026-12-19 23:39:20.378533+00	2026-12-19 23:39:20.378533+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:39:20.379256+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b1-d3c1-7500-9606-c5b7f149fa4a	consultar	pipeline_read	manual__2026-12-19T23:45:02.694440+00:00_muIRkLCA	-1	2026-12-19 23:45:03.807721+00	2026-12-19 23:45:09.734655+00	5.926934	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:45:03.779551+00	2026-12-19 23:45:03.772257+00	33	2026-12-19 23:45:03.85067+00	221	\N	\\x80057d942e	2026-12-19 23:45:09.74237+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b1-d3c2-7c14-bd3d-cf9c1efef6c7	bronze_pipeline	pipeline_read	manual__2026-12-19T23:45:02.694440+00:00_muIRkLCA	-1	2026-12-19 23:45:09.825937+00	2026-12-19 23:45:09.825937+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:45:09.826657+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b1-d3c3-7c35-9af2-b3fd31dbec4b	features_pipeline	pipeline_read	manual__2026-12-19T23:45:02.694440+00:00_muIRkLCA	-1	2026-12-19 23:45:10.85146+00	2026-12-19 23:45:10.85146+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:45:10.852138+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b1-d3bf-756d-8a54-49dc247328f3	sensor_silver	pipeline_read	manual__2026-12-19T23:45:02.694440+00:00_muIRkLCA	-1	2026-12-19 23:45:11.872866+00	2026-12-19 23:45:11.872866+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:45:11.873572+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b1-d3c0-7f88-bf03-a3b7d1b69ddb	sensor_silver2	pipeline_read	manual__2026-12-19T23:45:02.694440+00:00_muIRkLCA	-1	2026-12-19 23:45:11.874423+00	2026-12-19 23:45:11.874423+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:45:11.874654+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b1-d3c4-767b-823d-640fa1c0283f	silver_pipeline	pipeline_read	manual__2026-12-19T23:45:02.694440+00:00_muIRkLCA	-1	2026-12-19 23:45:12.897942+00	2026-12-19 23:45:12.897942+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:45:12.898702+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b3-864b-757f-887a-75a03a8716c1	consultar	pipeline_read	manual__2026-12-19T23:46:53.934285+00:00_RaSVfSr9	-1	2026-12-19 23:46:54.208703+00	2026-12-19 23:47:00.185138+00	5.976435	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:46:54.184047+00	2026-12-19 23:46:54.175632+00	33	2026-12-19 23:46:54.258967+00	253	\N	\\x80057d942e	2026-12-19 23:47:00.192719+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b3-864c-7b6b-9051-da303e8435a9	bronze_pipeline	pipeline_read	manual__2026-12-19T23:46:53.934285+00:00_RaSVfSr9	-1	2026-12-19 23:47:00.232816+00	2026-12-19 23:47:00.232816+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:47:00.233634+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b3-864d-7bd0-a542-f226420dd812	features_pipeline	pipeline_read	manual__2026-12-19T23:46:53.934285+00:00_RaSVfSr9	-1	2026-12-19 23:47:01.260983+00	2026-12-19 23:47:01.260983+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:47:01.261713+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b3-8649-742a-b36e-c6aaf06df8c0	sensor_silver	pipeline_read	manual__2026-12-19T23:46:53.934285+00:00_RaSVfSr9	-1	2026-12-19 23:47:02.056975+00	2026-12-19 23:47:02.056975+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:47:02.057789+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b3-864a-7ad4-b6e4-f98813bf6f3f	sensor_silver2	pipeline_read	manual__2026-12-19T23:46:53.934285+00:00_RaSVfSr9	-1	2026-12-19 23:47:02.058878+00	2026-12-19 23:47:02.058878+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:47:02.0593+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b3-864e-7bd3-b24e-537060ea85c2	silver_pipeline	pipeline_read	manual__2026-12-19T23:46:53.934285+00:00_RaSVfSr9	-1	2026-12-19 23:47:03.083663+00	2026-12-19 23:47:03.083663+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:47:03.084398+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b8-2102-790a-b5e5-2e0903fb3ae3	consultar	pipeline_read	manual__2026-12-19T23:51:55.683393+00:00_9g9bkKJP	-1	2026-12-19 23:51:56.327176+00	2026-12-19 23:51:57.251868+00	0.924692	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:51:56.301306+00	2026-12-19 23:51:56.292911+00	33	2026-12-19 23:51:56.376562+00	285	\N	\\x80057d942e	2026-12-19 23:51:57.259342+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b8-2103-7948-8471-eeffe4497f4c	bronze_pipeline	pipeline_read	manual__2026-12-19T23:51:55.683393+00:00_9g9bkKJP	-1	2026-12-19 23:51:57.342831+00	2026-12-19 23:51:57.342831+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:51:57.343786+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b8-2104-7992-aab1-5a32aa99e222	features_pipeline	pipeline_read	manual__2026-12-19T23:51:55.683393+00:00_9g9bkKJP	-1	2026-12-19 23:51:58.370387+00	2026-12-19 23:51:58.370387+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:51:58.371118+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b8-2100-70e0-8dd9-9bdc3ce17cfa	sensor_silver	pipeline_read	manual__2026-12-19T23:51:55.683393+00:00_9g9bkKJP	-1	2026-12-19 23:51:59.393745+00	2026-12-19 23:51:59.393745+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:51:59.394544+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b8-2101-7b2f-8090-06a6e52fcd50	sensor_silver2	pipeline_read	manual__2026-12-19T23:51:55.683393+00:00_9g9bkKJP	-1	2026-12-19 23:51:59.395478+00	2026-12-19 23:51:59.395478+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:51:59.395736+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b8-2105-74f8-81c7-c6cd5a85e96c	silver_pipeline	pipeline_read	manual__2026-12-19T23:51:55.683393+00:00_9g9bkKJP	-1	2026-12-19 23:52:00.285017+00	2026-12-19 23:52:00.285017+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:52:00.285888+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b9-de4a-7564-899c-1bcd9afd9595	consultar	pipeline_read	manual__2026-12-19T23:53:49.679012+00:00_lWvKuXvh	-1	2026-12-19 23:53:50.722477+00	2026-12-19 23:53:51.640127+00	0.91765	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:53:50.69906+00	2026-12-19 23:53:50.691993+00	33	2026-12-19 23:53:50.773592+00	317	\N	\\x80057d942e	2026-12-19 23:53:51.647368+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b9-de48-73c4-83e7-4bacbc834ff9	sensor_silver	pipeline_read	manual__2026-12-19T23:53:49.679012+00:00_lWvKuXvh	-1	2026-12-19 23:53:53.720454+00	2026-12-19 23:53:53.720454+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:53:53.721163+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b9-de49-706b-9a95-6163654cec8c	sensor_silver2	pipeline_read	manual__2026-12-19T23:53:49.679012+00:00_lWvKuXvh	-1	2026-12-19 23:53:53.722059+00	2026-12-19 23:53:53.722059+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:53:53.722333+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bf-842d-75cd-9d8d-dd9f93bca890	silver_pipeline	pipeline_read	scheduled__2026-12-20T00:00:00+00:00	-1	2026-12-20 00:00:13.079254+00	2026-12-20 00:00:13.079254+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 00:00:13.080066+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b9-de4b-7d3f-9742-48df56ea4a70	bronze_pipeline	pipeline_read	manual__2026-12-19T23:53:49.679012+00:00_lWvKuXvh	-1	2026-12-19 23:53:51.903961+00	2026-12-19 23:53:51.903961+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:53:51.904699+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b9-de4c-7577-baff-b6addc4f25e0	features_pipeline	pipeline_read	manual__2026-12-19T23:53:49.679012+00:00_lWvKuXvh	-1	2026-12-19 23:53:52.696535+00	2026-12-19 23:53:52.696535+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:53:52.697254+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290b9-de4d-78d8-8b7d-7783727499d0	silver_pipeline	pipeline_read	manual__2026-12-19T23:53:49.679012+00:00_lWvKuXvh	-1	2026-12-19 23:53:54.74499+00	2026-12-19 23:53:54.74499+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:53:54.745744+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29146-a3d7-7cfc-afa9-addc1e15ec25	consultar	pipeline_read	manual__2026-12-20T02:27:35.294447+00:00_ssKiS6Ts	-1	2026-12-20 02:27:36.464693+00	2026-12-20 02:27:46.346879+00	9.882186	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:27:36.441603+00	2026-12-20 02:27:36.434563+00	33	2026-12-20 02:27:42.378694+00	704	\N	\\x80057d942e	2026-12-20 02:27:46.35629+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29146-a3d8-70f2-b2c7-1a2feed5465b	bronze_pipeline	pipeline_read	manual__2026-12-20T02:27:35.294447+00:00_ssKiS6Ts	-1	2026-12-20 02:27:46.546645+00	2026-12-20 02:27:48.215222+00	1.668577	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:27:46.520631+00	2026-12-20 02:27:46.513569+00	33	2026-12-20 02:27:46.711923+00	731	\N	\\x80057d942e	2026-12-20 02:27:48.228298+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290e3-615b-7a9d-ad1f-52d87a02a6d6	consultar	pipeline_read	manual__2026-12-20T00:39:10.207016+00:00_MRii0CY0	-1	2026-12-20 00:39:11.250501+00	2026-12-20 00:39:21.367125+00	10.116624	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 00:39:11.225868+00	2026-12-20 00:39:11.217416+00	33	2026-12-20 00:39:17.273349+00	401	\N	\\x80057d942e	2026-12-20 00:39:21.377642+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bb-33aa-76e7-a57e-7a41c37fc352	consultar	pipeline_read	manual__2026-12-19T23:55:17.067569+00:00_siO42aUh	-1	2026-12-19 23:55:18.052573+00	2026-12-19 23:55:29.179886+00	11.127313	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-19 23:55:18.025697+00	2026-12-19 23:55:18.018468+00	33	2026-12-19 23:55:23.957788+00	349	\N	\\x80057d942e	2026-12-19 23:55:29.18719+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bb-33ab-72d3-b3e6-fb954f9236fe	bronze_pipeline	pipeline_read	manual__2026-12-19T23:55:17.067569+00:00_siO42aUh	-1	2026-12-19 23:55:30.125702+00	2026-12-19 23:55:30.125702+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:55:30.126476+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bb-33ac-7a73-8823-abedab4a7eac	features_pipeline	pipeline_read	manual__2026-12-19T23:55:17.067569+00:00_siO42aUh	-1	2026-12-19 23:55:31.054111+00	2026-12-19 23:55:31.054111+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:55:31.054899+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bb-33a8-7e2f-bc89-3c6be595c052	sensor_silver	pipeline_read	manual__2026-12-19T23:55:17.067569+00:00_siO42aUh	-1	2026-12-19 23:55:32.0803+00	2026-12-19 23:55:32.0803+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:55:32.081006+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bb-33a9-7e70-9cfe-12f6686e5b5b	sensor_silver2	pipeline_read	manual__2026-12-19T23:55:17.067569+00:00_siO42aUh	-1	2026-12-19 23:55:32.081861+00	2026-12-19 23:55:32.081861+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:55:32.082097+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290bb-33ad-7922-b5b6-e398e58e9f8e	silver_pipeline	pipeline_read	manual__2026-12-19T23:55:17.067569+00:00_siO42aUh	-1	2026-12-19 23:55:32.872346+00	2026-12-19 23:55:32.872346+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-19 23:55:32.873081+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290e3-615c-7fdc-a7a2-3aab27b8bdfa	bronze_pipeline	pipeline_read	manual__2026-12-20T00:39:10.207016+00:00_MRii0CY0	-1	2026-12-20 00:39:26.437204+00	2026-12-20 00:39:32.326619+00	5.889415	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 00:39:21.465558+00	2026-12-20 00:39:21.458239+00	33	2026-12-20 00:39:26.474958+00	425	\N	\\x80057d942e	2026-12-20 00:39:32.333881+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290e3-615d-7492-877d-29295e6aa3a5	features_pipeline	pipeline_read	manual__2026-12-20T00:39:10.207016+00:00_MRii0CY0	-1	2026-12-20 00:39:33.367128+00	2026-12-20 00:39:33.367128+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 00:39:33.367866+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290e3-6159-796d-aae1-573dd03adbc4	sensor_silver	pipeline_read	manual__2026-12-20T00:39:10.207016+00:00_MRii0CY0	-1	2026-12-20 00:39:34.389942+00	2026-12-20 00:39:34.389942+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 00:39:34.390669+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290e3-615a-760f-9c2f-0519ac9358b5	sensor_silver2	pipeline_read	manual__2026-12-20T00:39:10.207016+00:00_MRii0CY0	-1	2026-12-20 00:39:34.391529+00	2026-12-20 00:39:34.391529+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 00:39:34.391784+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a290e3-615e-7547-8bde-99b23b7c5869	silver_pipeline	pipeline_read	manual__2026-12-20T00:39:10.207016+00:00_MRii0CY0	-1	2026-12-20 00:39:35.316647+00	2026-12-20 00:39:35.316647+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 00:39:35.31737+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29146-a3d9-7f9b-8e44-2811d471ad82	features_pipeline	pipeline_read	manual__2026-12-20T02:27:35.294447+00:00_ssKiS6Ts	-1	2026-12-20 02:27:53.26784+00	2026-12-20 02:27:59.168551+00	5.900711	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 02:27:48.273109+00	2026-12-20 02:27:48.265941+00	33	2026-12-20 02:27:53.314959+00	758	\N	\\x80057d942e	2026-12-20 02:27:59.175915+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29146-a3d5-79cf-b5d2-b13e2cf4a0ea	sensor_silver	pipeline_read	manual__2026-12-20T02:27:35.294447+00:00_ssKiS6Ts	-1	2026-12-20 02:27:59.542297+00	2026-12-20 02:27:59.542297+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:27:59.543009+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2913e-0111-7b7d-88d1-a6de9095053e	consultar	pipeline_read	manual__2026-12-20T02:18:09.334345+00:00_Cja5x5Jq	-1	2026-12-20 02:18:10.313877+00	2026-12-20 02:18:19.962009+00	9.648132	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:18:10.289424+00	2026-12-20 02:18:10.282009+00	33	2026-12-20 02:18:16.27961+00	457	\N	\\x80057d942e	2026-12-20 02:18:19.970438+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2913e-0112-70dc-9bee-0b9c0a47ca97	bronze_pipeline	pipeline_read	manual__2026-12-20T02:18:09.334345+00:00_Cja5x5Jq	-1	2026-12-20 02:18:20.374987+00	2026-12-20 02:18:21.325134+00	0.950147	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:18:20.345886+00	2026-12-20 02:18:20.337773+00	33	2026-12-20 02:18:20.413695+00	480	\N	\\x80057d942e	2026-12-20 02:18:21.332226+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2913e-010f-7dc9-8e53-c4688a9cda4d	sensor_silver	pipeline_read	manual__2026-12-20T02:18:09.334345+00:00_Cja5x5Jq	-1	2026-12-20 02:18:22.964919+00	2026-12-20 02:18:22.964919+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:18:22.965705+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2913e-0110-78d2-8953-73a9e9a8cd7c	sensor_silver2	pipeline_read	manual__2026-12-20T02:18:09.334345+00:00_Cja5x5Jq	-1	2026-12-20 02:18:22.966704+00	2026-12-20 02:18:22.966704+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:18:22.967034+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29146-a3d6-701e-a951-1525cd73ee1e	sensor_silver2	pipeline_read	manual__2026-12-20T02:27:35.294447+00:00_ssKiS6Ts	-1	2026-12-20 02:27:59.543851+00	2026-12-20 02:27:59.543851+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:27:59.544104+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29146-a3da-770d-b842-027e89313f0f	silver_pipeline	pipeline_read	manual__2026-12-20T02:27:35.294447+00:00_ssKiS6Ts	-1	2026-12-20 02:28:00.568355+00	2026-12-20 02:28:00.568355+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:28:00.569086+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2913e-0113-7161-add4-57ce13a2d5bf	features_pipeline	pipeline_read	manual__2026-12-20T02:18:09.334345+00:00_Cja5x5Jq	-1	2026-12-20 02:18:22.293978+00	2026-12-20 02:18:22.293978+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:18:22.294731+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2913e-0114-7f46-8670-03d13dc7bdc3	silver_pipeline	pipeline_read	manual__2026-12-20T02:18:09.334345+00:00_Cja5x5Jq	-1	2026-12-20 02:18:23.991538+00	2026-12-20 02:18:23.991538+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:18:23.992287+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29149-15f4-7f2e-a86e-bfcbac9e1e5a	sensor_silver2	pipeline_read	manual__2026-12-20T02:30:15.572711+00:00_eqavJC9X	-1	2026-12-20 02:30:38.578045+00	2026-12-20 02:30:38.578045+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:30:38.578296+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29140-8d90-7819-93be-cd270eded662	consultar	pipeline_read	manual__2026-12-20T02:20:56.363078+00:00_Vw02ikEo	-1	2026-12-20 02:20:56.860483+00	2026-12-20 02:21:06.532548+00	9.672065	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:20:56.834628+00	2026-12-20 02:20:56.827057+00	33	2026-12-20 02:21:02.850229+00	512	\N	\\x80057d942e	2026-12-20 02:21:06.541501+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29140-8d91-7061-bce1-751764be1079	bronze_pipeline	pipeline_read	manual__2026-12-20T02:20:56.363078+00:00_Vw02ikEo	-1	2026-12-20 02:21:06.916223+00	2026-12-20 02:21:07.87034+00	0.954117	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:21:06.891868+00	2026-12-20 02:21:06.884359+00	33	2026-12-20 02:21:06.953761+00	535	\N	\\x80057d942e	2026-12-20 02:21:07.877101+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29140-8d92-7969-aa30-d3e244bf79fe	features_pipeline	pipeline_read	manual__2026-12-20T02:20:56.363078+00:00_Vw02ikEo	-1	2026-12-20 02:21:07.935509+00	2026-12-20 02:21:07.935509+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:21:07.936231+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29140-8d8e-7cb5-9adb-a38566287e53	sensor_silver	pipeline_read	manual__2026-12-20T02:20:56.363078+00:00_Vw02ikEo	-1	2026-12-20 02:21:08.961963+00	2026-12-20 02:21:08.961963+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:21:08.96272+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29140-8d8f-77a5-aebb-5970ca559b4d	sensor_silver2	pipeline_read	manual__2026-12-20T02:20:56.363078+00:00_Vw02ikEo	-1	2026-12-20 02:21:08.963603+00	2026-12-20 02:21:08.963603+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:21:08.963837+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29140-8d93-743b-bba8-d5ed63790b71	silver_pipeline	pipeline_read	manual__2026-12-20T02:20:56.363078+00:00_Vw02ikEo	-1	2026-12-20 02:21:09.984936+00	2026-12-20 02:21:09.984936+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:21:09.985665+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29141-51af-78f9-a136-c87607d99951	consultar	pipeline_read	manual__2026-12-20T02:21:46.577851+00:00_53DXKTrs	-1	2026-12-20 02:21:47.077741+00	2026-12-20 02:21:56.801598+00	9.723857	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:21:47.050387+00	2026-12-20 02:21:47.042065+00	33	2026-12-20 02:21:53.065437+00	567	\N	\\x80057d942e	2026-12-20 02:21:56.816854+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29141-51b0-73e6-b85d-74d97cd3d4fd	bronze_pipeline	pipeline_read	manual__2026-12-20T02:21:46.577851+00:00_53DXKTrs	-1	2026-12-20 02:22:01.873373+00	2026-12-20 02:22:07.793764+00	5.920391	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:21:57.109326+00	2026-12-20 02:21:57.101856+00	33	2026-12-20 02:22:01.912004+00	591	\N	\\x80057d942e	2026-12-20 02:22:07.800816+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29141-51b1-79ac-a0a9-71dcdeb7347c	features_pipeline	pipeline_read	manual__2026-12-20T02:21:46.577851+00:00_53DXKTrs	-1	2026-12-20 02:22:08.188741+00	2026-12-20 02:22:08.188741+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:22:08.189475+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29141-51ad-7a42-8aa7-4d17ee3a4bda	sensor_silver	pipeline_read	manual__2026-12-20T02:21:46.577851+00:00_53DXKTrs	-1	2026-12-20 02:22:09.213785+00	2026-12-20 02:22:09.213785+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:22:09.214499+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29141-51ae-7c82-9143-b3e055053e95	sensor_silver2	pipeline_read	manual__2026-12-20T02:21:46.577851+00:00_53DXKTrs	-1	2026-12-20 02:22:09.215347+00	2026-12-20 02:22:09.215347+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:22:09.21559+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29141-51b2-7c60-bccd-1b4d8c989af0	silver_pipeline	pipeline_read	manual__2026-12-20T02:21:46.577851+00:00_53DXKTrs	-1	2026-12-20 02:22:10.241385+00	2026-12-20 02:22:10.241385+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:22:10.243064+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29142-b22e-785c-b6c8-f4be943c1935	consultar	pipeline_read	manual__2026-12-20T02:23:16.818696+00:00_rtJqiqzA	-1	2026-12-20 02:23:17.456471+00	2026-12-20 02:23:27.318428+00	9.861957	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:23:17.43074+00	2026-12-20 02:23:17.422796+00	33	2026-12-20 02:23:23.412651+00	623	\N	\\x80057d942e	2026-12-20 02:23:27.326894+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29142-b22f-78e4-ae85-dfee51243009	bronze_pipeline	pipeline_read	manual__2026-12-20T02:23:16.818696+00:00_rtJqiqzA	-1	2026-12-20 02:23:27.520955+00	2026-12-20 02:23:29.476916+00	1.955961	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:23:27.49202+00	2026-12-20 02:23:27.482689+00	33	2026-12-20 02:23:27.708348+00	647	\N	\\x80057d942e	2026-12-20 02:23:29.490483+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29142-b230-7d9b-8644-bd967f450aac	features_pipeline	pipeline_read	manual__2026-12-20T02:23:16.818696+00:00_rtJqiqzA	-1	2026-12-20 02:23:34.529458+00	2026-12-20 02:23:40.431979+00	5.902521	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 02:23:29.583944+00	2026-12-20 02:23:29.576091+00	33	2026-12-20 02:23:34.578143+00	672	\N	\\x80057d942e	2026-12-20 02:23:40.439608+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29142-b22c-7efe-9e59-e7c598743fc5	sensor_silver	pipeline_read	manual__2026-12-20T02:23:16.818696+00:00_rtJqiqzA	-1	2026-12-20 02:23:40.61359+00	2026-12-20 02:23:40.61359+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:23:40.614327+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29142-b22d-7b43-a5cb-d46701ea488e	sensor_silver2	pipeline_read	manual__2026-12-20T02:23:16.818696+00:00_rtJqiqzA	-1	2026-12-20 02:23:40.615285+00	2026-12-20 02:23:40.615285+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:23:40.615539+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29142-b231-7379-bd8f-b41acbef4523	silver_pipeline	pipeline_read	manual__2026-12-20T02:23:16.818696+00:00_rtJqiqzA	-1	2026-12-20 02:23:41.640279+00	2026-12-20 02:23:41.640279+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:23:41.640981+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29152-f56e-7294-956f-1eee7d78f293	consultar	pipeline_read	manual__2026-12-20T02:41:02.609945+00:00_G3Wi2vD2	-1	2026-12-20 02:41:03.638572+00	2026-12-20 02:41:13.430105+00	9.791533	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:41:03.611608+00	2026-12-20 02:41:03.603111+00	33	2026-12-20 02:41:09.529242+00	1105	\N	\\x80057d942e	2026-12-20 02:41:13.438454+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29149-15f5-7186-95e3-695365dc9df8	consultar	pipeline_read	manual__2026-12-20T02:30:15.572711+00:00_eqavJC9X	-1	2026-12-20 02:30:16.085326+00	2026-12-20 02:30:25.895399+00	9.810073	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:30:16.06109+00	2026-12-20 02:30:16.052545+00	33	2026-12-20 02:30:21.990461+00	790	\N	\\x80057d942e	2026-12-20 02:30:25.903887+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29152-f56f-72a7-bcf1-a7a387a9da64	bronze_pipeline	pipeline_read	manual__2026-12-20T02:41:02.609945+00:00_G3Wi2vD2	-1	2026-12-20 02:41:13.683649+00	2026-12-20 02:41:15.230472+00	1.546823	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:41:13.653737+00	2026-12-20 02:41:13.645815+00	33	2026-12-20 02:41:13.744537+00	1131	\N	\\x80057d942e	2026-12-20 02:41:15.240264+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29149-15f6-78ba-ad25-915f96a69b9c	bronze_pipeline	pipeline_read	manual__2026-12-20T02:30:15.572711+00:00_eqavJC9X	-1	2026-12-20 02:30:25.959816+00	2026-12-20 02:30:27.510417+00	1.550601	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:30:25.937046+00	2026-12-20 02:30:25.92923+00	33	2026-12-20 02:30:26.007855+00	814	\N	\\x80057d942e	2026-12-20 02:30:27.519086+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29149-15f7-7fb3-883f-bd42788a29af	features_pipeline	pipeline_read	manual__2026-12-20T02:30:15.572711+00:00_eqavJC9X	-1	2026-12-20 02:30:32.561502+00	2026-12-20 02:30:38.461739+00	5.900237	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 02:30:28.560189+00	2026-12-20 02:30:28.552264+00	33	2026-12-20 02:30:32.604699+00	842	\N	\\x80057d942e	2026-12-20 02:30:38.470084+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29149-15f3-771b-a360-7ddc8a97f61a	sensor_silver	pipeline_read	manual__2026-12-20T02:30:15.572711+00:00_eqavJC9X	-1	2026-12-20 02:30:38.576458+00	2026-12-20 02:30:38.576458+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:30:38.577178+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29149-15f8-7aa2-b957-52efdb878e90	silver_pipeline	pipeline_read	manual__2026-12-20T02:30:15.572711+00:00_eqavJC9X	-1	2026-12-20 02:30:39.141551+00	2026-12-20 02:30:39.141551+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:30:39.142268+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914b-6083-7160-b4a3-05af01d34087	consultar	pipeline_read	manual__2026-12-20T02:32:45.727146+00:00_n2nw2DoC	-1	2026-12-20 02:32:46.673391+00	2026-12-20 02:32:56.373242+00	9.699851	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:32:46.646697+00	2026-12-20 02:32:46.639453+00	33	2026-12-20 02:32:52.597755+00	874	\N	\\x80057d942e	2026-12-20 02:32:56.383149+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914b-6084-7d3a-af96-a9558b57546e	bronze_pipeline	pipeline_read	manual__2026-12-20T02:32:45.727146+00:00_n2nw2DoC	-1	2026-12-20 02:32:57.088207+00	2026-12-20 02:32:58.646237+00	1.55803	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:32:57.063483+00	2026-12-20 02:32:57.055803+00	33	2026-12-20 02:32:57.143922+00	898	\N	\\x80057d942e	2026-12-20 02:32:58.654258+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914b-6085-7f3f-a675-00413daeb5ad	features_pipeline	pipeline_read	manual__2026-12-20T02:32:45.727146+00:00_n2nw2DoC	-1	2026-12-20 02:33:03.697989+00	2026-12-20 02:33:04.609849+00	0.91186	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 02:32:58.835224+00	2026-12-20 02:32:58.827786+00	33	2026-12-20 02:33:03.750841+00	926	\N	\\x80057d942e	2026-12-20 02:33:04.616402+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914b-6081-7df9-a6fb-100b4f5e8791	sensor_silver	pipeline_read	manual__2026-12-20T02:32:45.727146+00:00_n2nw2DoC	-1	2026-12-20 02:33:04.707855+00	2026-12-20 02:33:04.707855+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:33:04.708626+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914b-6082-744c-a940-8a57072fbec0	sensor_silver2	pipeline_read	manual__2026-12-20T02:32:45.727146+00:00_n2nw2DoC	-1	2026-12-20 02:33:04.709599+00	2026-12-20 02:33:04.709599+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:33:04.70987+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914b-6086-729a-b8b8-de95bd7388fc	silver_pipeline	pipeline_read	manual__2026-12-20T02:32:45.727146+00:00_n2nw2DoC	-1	2026-12-20 02:33:05.737598+00	2026-12-20 02:33:05.737598+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:33:05.738296+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914d-15ba-7c16-aa07-9338f9ebd429	consultar	pipeline_read	manual__2026-12-20T02:34:37.655396+00:00_G0njBlnU	-1	2026-12-20 02:34:38.011656+00	2026-12-20 02:34:47.733882+00	9.722226	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:34:37.986059+00	2026-12-20 02:34:37.97781+00	33	2026-12-20 02:34:43.958972+00	958	\N	\\x80057d942e	2026-12-20 02:34:47.747751+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914d-15bb-71e5-87b6-686ed91ef6d3	bronze_pipeline	pipeline_read	manual__2026-12-20T02:34:37.655396+00:00_G0njBlnU	-1	2026-12-20 02:34:48.042773+00	2026-12-20 02:34:49.604264+00	1.561491	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:34:48.014115+00	2026-12-20 02:34:48.006305+00	33	2026-12-20 02:34:48.113994+00	983	\N	\\x80057d942e	2026-12-20 02:34:49.612398+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914d-15bc-75ab-ab4f-5509ff281e53	features_pipeline	pipeline_read	manual__2026-12-20T02:34:37.655396+00:00_G0njBlnU	-1	2026-12-20 02:34:54.655654+00	2026-12-20 02:34:55.542424+00	0.88677	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 02:34:50.101232+00	2026-12-20 02:34:50.093922+00	33	2026-12-20 02:34:54.714997+00	1010	\N	\\x80057d942e	2026-12-20 02:34:55.55798+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914d-15b8-7756-ba43-a9197c63a52e	sensor_silver	pipeline_read	manual__2026-12-20T02:34:37.655396+00:00_G0njBlnU	-1	2026-12-20 02:34:56.151879+00	2026-12-20 02:35:02.105231+00	5.953352	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	2	FileSensor	\N	2026-12-20 02:34:56.126024+00	2026-12-20 02:34:56.117193+00	33	2026-12-20 02:34:56.219031+00	1025	\N	\\x80057d942e	2026-12-20 02:35:02.112518+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914d-15bd-75db-a245-4d65f8303049	silver_pipeline	pipeline_read	manual__2026-12-20T02:34:37.655396+00:00_G0njBlnU	-1	2026-12-20 02:35:02.174262+00	2026-12-20 02:35:02.174262+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:35:02.175126+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2914d-15b9-7c8b-9f7d-4ab45628afde	sensor_silver2	pipeline_read	manual__2026-12-20T02:34:37.655396+00:00_G0njBlnU	-1	2026-12-20 02:34:56.183417+00	2026-12-20 02:35:02.239489+00	6.056072	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	2	FileSensor	\N	2026-12-20 02:34:56.126024+00	2026-12-20 02:34:56.117193+00	33	2026-12-20 02:34:56.564269+00	1026	\N	\\x80057d942e	2026-12-20 02:35:02.24697+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29150-f84e-733e-991f-2cf6931a032f	consultar	pipeline_read	manual__2026-12-20T02:38:52.261638+00:00_5JiJGh2w	-1	2026-12-20 02:38:53.123299+00	2026-12-20 02:38:58.559121+00	5.435822	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:38:53.090504+00	2026-12-20 02:38:53.082969+00	33	2026-12-20 02:38:58.506969+00	1071	\N	\\x80057d942e	2026-12-20 02:38:58.566416+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29150-f84c-74d5-8d01-143a722aeca9	sensor_silver	pipeline_read	manual__2026-12-20T02:38:52.261638+00:00_5JiJGh2w	-1	2026-12-20 02:39:01.090877+00	2026-12-20 02:39:01.090877+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:39:01.091641+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29150-f84d-714b-beec-4c693ec3da36	sensor_silver2	pipeline_read	manual__2026-12-20T02:38:52.261638+00:00_5JiJGh2w	-1	2026-12-20 02:39:01.092604+00	2026-12-20 02:39:01.092604+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:39:01.092847+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29150-f84f-7b65-9cb1-b1a08022be58	bronze_pipeline	pipeline_read	manual__2026-12-20T02:38:52.261638+00:00_5JiJGh2w	-1	2026-12-20 02:38:59.458316+00	2026-12-20 02:38:59.458316+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:38:59.459037+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29150-f850-7b5a-9e59-06e527acc08f	features_pipeline	pipeline_read	manual__2026-12-20T02:38:52.261638+00:00_5JiJGh2w	-1	2026-12-20 02:39:00.486232+00	2026-12-20 02:39:00.486232+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:39:00.486979+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29150-f851-7e62-8aed-dda1d2942997	silver_pipeline	pipeline_read	manual__2026-12-20T02:38:52.261638+00:00_5JiJGh2w	-1	2026-12-20 02:39:02.118118+00	2026-12-20 02:39:02.118118+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:39:02.118855+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29152-f570-7af3-9370-f70051d40e59	features_pipeline	pipeline_read	manual__2026-12-20T02:41:02.609945+00:00_G3Wi2vD2	-1	2026-12-20 02:41:15.76062+00	2026-12-20 02:41:16.60962+00	0.849	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 02:41:15.736729+00	2026-12-20 02:41:15.728319+00	33	2026-12-20 02:41:15.780452+00	1159	\N	\\x80057d942e	2026-12-20 02:41:16.626182+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29165-0e05-77b1-b056-c8731dc2283b	sensor_silver	pipeline_read	manual__2026-12-20T03:00:48.534241+00:00_AFH4iYZc	-1	2026-12-20 03:01:08.885357+00	2026-12-20 03:01:08.885357+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:01:08.88612+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29165-0e06-7ad3-9b91-607e1d152cb8	sensor_silver2	pipeline_read	manual__2026-12-20T03:00:48.534241+00:00_AFH4iYZc	-1	2026-12-20 03:01:08.887037+00	2026-12-20 03:01:08.887037+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:01:08.887298+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29152-f56c-742c-ae08-aa69c883d4de	sensor_silver	pipeline_read	manual__2026-12-20T02:41:02.609945+00:00_G3Wi2vD2	-1	2026-12-20 02:41:17.633081+00	2026-12-20 02:41:18.543148+00	0.910067	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	2	FileSensor	\N	2026-12-20 02:41:17.609186+00	2026-12-20 02:41:17.600974+00	33	2026-12-20 02:41:17.671212+00	1173	\N	\\x80057d942e	2026-12-20 02:41:18.550139+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29152-f571-7417-ab51-76ba33f5eb46	silver_pipeline	pipeline_read	manual__2026-12-20T02:41:02.609945+00:00_G3Wi2vD2	-1	2026-12-20 02:41:18.647493+00	2026-12-20 02:41:18.647493+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:41:18.648272+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29152-f56d-7668-a24a-f14873ae1b1e	sensor_silver2	pipeline_read	manual__2026-12-20T02:41:02.609945+00:00_G3Wi2vD2	-1	2026-12-20 02:41:18.575334+00	2026-12-20 02:41:19.464525+00	0.889191	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	2	FileSensor	\N	2026-12-20 02:41:17.609186+00	2026-12-20 02:41:17.600974+00	33	2026-12-20 02:41:18.623355+00	1187	\N	\\x80057d942e	2026-12-20 02:41:19.471716+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29154-9cef-7e9a-a0bb-361aead5e763	consultar	pipeline_read	manual__2026-12-20T02:42:51.026850+00:00_QPvqNnz9	-1	2026-12-20 02:42:51.894032+00	2026-12-20 02:43:01.695851+00	9.801819	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:42:51.86743+00	2026-12-20 02:42:51.858701+00	33	2026-12-20 02:42:57.924968+00	1219	\N	\\x80057d942e	2026-12-20 02:43:01.704671+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29154-9cf0-7ee5-9cd8-ea5c2f9b2fa2	bronze_pipeline	pipeline_read	manual__2026-12-20T02:42:51.026850+00:00_QPvqNnz9	-1	2026-12-20 02:43:02.043106+00	2026-12-20 02:43:03.590215+00	1.547109	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:43:02.017476+00	2026-12-20 02:43:02.00943+00	33	2026-12-20 02:43:02.064608+00	1244	\N	\\x80057d942e	2026-12-20 02:43:03.598101+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29154-9cf1-7b78-972c-e64049c953ce	features_pipeline	pipeline_read	manual__2026-12-20T02:42:51.026850+00:00_QPvqNnz9	-1	2026-12-20 02:43:03.794102+00	2026-12-20 02:43:04.697502+00	0.9034	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 02:43:03.768812+00	2026-12-20 02:43:03.76078+00	33	2026-12-20 02:43:03.833825+00	1269	\N	\\x80057d942e	2026-12-20 02:43:04.717859+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29154-9ced-7db2-bfea-9c45d7f07645	sensor_silver	pipeline_read	manual__2026-12-20T02:42:51.026850+00:00_QPvqNnz9	-1	2026-12-20 02:43:04.809465+00	2026-12-20 02:43:04.809465+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:43:04.810231+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29154-9cee-7978-b599-dedbd4e86da2	sensor_silver2	pipeline_read	manual__2026-12-20T02:42:51.026850+00:00_QPvqNnz9	-1	2026-12-20 02:43:04.811338+00	2026-12-20 02:43:04.811338+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:43:04.811614+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29154-9cf2-77c6-810f-4c3c440265fa	silver_pipeline	pipeline_read	manual__2026-12-20T02:42:51.026850+00:00_QPvqNnz9	-1	2026-12-20 02:43:05.838504+00	2026-12-20 02:43:05.838504+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:43:05.839254+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29156-269f-7ab5-9946-caa39741bdb6	consultar	pipeline_read	manual__2026-12-20T02:44:31.810891+00:00_HXUSH3rA	-1	2026-12-20 02:44:32.87858+00	2026-12-20 02:44:42.612455+00	9.733875	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:44:32.852769+00	2026-12-20 02:44:32.844873+00	33	2026-12-20 02:44:38.794692+00	1301	\N	\\x80057d942e	2026-12-20 02:44:42.621022+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29156-26a0-7ab1-a15f-42f419b08c26	bronze_pipeline	pipeline_read	manual__2026-12-20T02:44:31.810891+00:00_HXUSH3rA	-1	2026-12-20 02:44:42.992917+00	2026-12-20 02:44:44.543092+00	1.550175	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:44:42.967082+00	2026-12-20 02:44:42.956541+00	33	2026-12-20 02:44:43.039688+00	1326	\N	\\x80057d942e	2026-12-20 02:44:44.550818+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29156-26a1-70c1-b9ff-230580c8451a	features_pipeline	pipeline_read	manual__2026-12-20T02:44:31.810891+00:00_HXUSH3rA	-1	2026-12-20 02:44:45.086711+00	2026-12-20 02:44:50.977552+00	5.890841	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 02:44:45.062372+00	2026-12-20 02:44:45.053534+00	33	2026-12-20 02:44:45.109263+00	1353	\N	\\x80057d942e	2026-12-20 02:44:50.9848+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29156-269d-7819-9a4b-92eaadf1f05a	sensor_silver	pipeline_read	manual__2026-12-20T02:44:31.810891+00:00_HXUSH3rA	-1	2026-12-20 02:44:51.079507+00	2026-12-20 02:44:51.079507+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:44:51.080276+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29156-269e-73b0-88e8-2696bd492100	sensor_silver2	pipeline_read	manual__2026-12-20T02:44:31.810891+00:00_HXUSH3rA	-1	2026-12-20 02:44:51.081353+00	2026-12-20 02:44:51.081353+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:44:51.08165+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29156-26a2-75e9-afde-0005c7411e23	silver_pipeline	pipeline_read	manual__2026-12-20T02:44:31.810891+00:00_HXUSH3rA	-1	2026-12-20 02:44:52.107885+00	2026-12-20 02:44:52.107885+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:44:52.108771+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2915f-1d40-7733-8f1b-4c65ce539316	consultar	pipeline_read	manual__2026-12-20T02:54:19.241683+00:00_WVWEGBBS	-1	2026-12-20 02:54:19.703016+00	2026-12-20 02:54:29.413108+00	9.710092	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:54:19.678396+00	2026-12-20 02:54:19.66959+00	33	2026-12-20 02:54:25.632864+00	1385	\N	\\x80057d942e	2026-12-20 02:54:29.424249+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2915f-1d3e-7634-a18d-f8cdebfa0ed6	sensor_silver	pipeline_read	manual__2026-12-20T02:54:19.241683+00:00_WVWEGBBS	-1	2026-12-20 02:54:33.33247+00	2026-12-20 02:54:33.33247+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:54:33.333276+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2915f-1d3f-7793-9cb9-42babbe31f41	sensor_silver2	pipeline_read	manual__2026-12-20T02:54:19.241683+00:00_WVWEGBBS	-1	2026-12-20 02:54:33.334216+00	2026-12-20 02:54:33.334216+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:54:33.334503+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29165-0e07-7649-827a-1b77c5912b48	consultar	pipeline_read	manual__2026-12-20T03:00:48.534241+00:00_AFH4iYZc	-1	2026-12-20 03:00:49.127539+00	2026-12-20 03:00:59.050055+00	9.922516	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 03:00:49.098376+00	2026-12-20 03:00:49.089025+00	33	2026-12-20 03:00:55.045732+00	1521	\N	\\x80057d942e	2026-12-20 03:00:59.067528+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916d-7a10-7e46-b37d-53acee2a741e	consultar	pipeline_read	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	-1	2026-12-20 03:10:01.0194+00	2026-12-20 03:10:10.700043+00	9.680643	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 03:10:00.993749+00	2026-12-20 03:10:00.984548+00	33	2026-12-20 03:10:06.97243+00	1972	\N	\\x80057d942e	2026-12-20 03:10:10.708906+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a2916d-6972-712c-9c51-96735b1e2dd0
01a29165-0e08-7289-b095-6923d988d7b6	bronze_pipeline	pipeline_read	manual__2026-12-20T03:00:48.534241+00:00_AFH4iYZc	-1	2026-12-20 03:01:00.126952+00	2026-12-20 03:01:01.855515+00	1.728563	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 03:01:00.099406+00	2026-12-20 03:01:00.091707+00	33	2026-12-20 03:01:00.189451+00	1545	\N	\\x80057d942e	2026-12-20 03:01:01.862876+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2915f-1d41-7c1f-942e-ca1e69f4b3e3	bronze_pipeline	pipeline_read	manual__2026-12-20T02:54:19.241683+00:00_WVWEGBBS	-1	2026-12-20 02:54:29.895033+00	2026-12-20 02:54:31.575518+00	1.680485	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:54:29.868326+00	2026-12-20 02:54:29.860589+00	33	2026-12-20 02:54:29.922518+00	1409	\N	\\x80057d942e	2026-12-20 02:54:31.583302+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2915f-1d42-7e49-ab6b-19435ab10954	features_pipeline	pipeline_read	manual__2026-12-20T02:54:19.241683+00:00_WVWEGBBS	-1	2026-12-20 02:54:32.305294+00	2026-12-20 02:54:32.305294+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:54:32.306081+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2915f-1d43-726e-aec4-3d5406d78301	silver_pipeline	pipeline_read	manual__2026-12-20T02:54:19.241683+00:00_WVWEGBBS	-1	2026-12-20 02:54:33.663537+00	2026-12-20 02:54:33.663537+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:54:33.664393+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29165-0e09-71b7-b90f-2dd94eddd4d3	features_pipeline	pipeline_read	manual__2026-12-20T03:00:48.534241+00:00_AFH4iYZc	-1	2026-12-20 03:01:02.869168+00	2026-12-20 03:01:08.748552+00	5.879384	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 03:01:02.844015+00	2026-12-20 03:01:02.83576+00	33	2026-12-20 03:01:02.890911+00	1571	\N	\\x80057d942e	2026-12-20 03:01:08.755831+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29165-0e0a-7453-ae40-a941fea42108	silver_pipeline	pipeline_read	manual__2026-12-20T03:00:48.534241+00:00_AFH4iYZc	-1	2026-12-20 03:01:09.914871+00	2026-12-20 03:01:09.914871+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:01:09.915683+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29163-8e99-778b-9289-8eb57aef8e37	consultar	pipeline_read	manual__2026-12-20T02:59:10.358954+00:00_0VI59KAD	-1	2026-12-20 02:59:11.360764+00	2026-12-20 02:59:21.177407+00	9.816643	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 02:59:11.337534+00	2026-12-20 02:59:11.326692+00	33	2026-12-20 02:59:17.450345+00	1452	\N	\\x80057d942e	2026-12-20 02:59:21.187435+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29166-14a5-7c63-9eb4-cbfc6c9702f9	consultar	pipeline_read	manual__2026-12-20T03:01:55.780272+00:00_Bw2Nqk4K	-1	2026-12-20 03:01:56.117982+00	2026-12-20 03:02:05.863298+00	9.745316	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 03:01:56.087444+00	2026-12-20 03:01:56.079136+00	33	2026-12-20 03:02:02.065751+00	1603	\N	\\x80057d942e	2026-12-20 03:02:05.872762+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29163-8e9a-797f-ab4f-9ffb1a4af248	bronze_pipeline	pipeline_read	manual__2026-12-20T02:59:10.358954+00:00_0VI59KAD	-1	2026-12-20 02:59:21.422278+00	2026-12-20 02:59:23.023972+00	1.601694	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 02:59:21.398719+00	2026-12-20 02:59:21.390667+00	33	2026-12-20 02:59:21.442919+00	1475	\N	\\x80057d942e	2026-12-20 02:59:23.033011+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29163-8e9b-7c2b-a243-27f34b5f0409	features_pipeline	pipeline_read	manual__2026-12-20T02:59:10.358954+00:00_0VI59KAD	-1	2026-12-20 02:59:23.679801+00	2026-12-20 02:59:23.679801+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:59:23.680676+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29163-8e97-7ca0-be0a-b3a3e77f476d	sensor_silver	pipeline_read	manual__2026-12-20T02:59:10.358954+00:00_0VI59KAD	-1	2026-12-20 02:59:24.708927+00	2026-12-20 02:59:24.708927+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:59:24.709746+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29163-8e98-7095-a88d-1ffd93fb47aa	sensor_silver2	pipeline_read	manual__2026-12-20T02:59:10.358954+00:00_0VI59KAD	-1	2026-12-20 02:59:24.710822+00	2026-12-20 02:59:24.710822+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:59:24.711081+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29163-8e9c-7c2a-8542-f12bc5177561	silver_pipeline	pipeline_read	manual__2026-12-20T02:59:10.358954+00:00_0VI59KAD	-1	2026-12-20 02:59:25.734536+00	2026-12-20 02:59:25.734536+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 02:59:25.735436+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29166-14a6-7a75-a6d0-c8f6641fcffc	bronze_pipeline	pipeline_read	manual__2026-12-20T03:01:55.780272+00:00_Bw2Nqk4K	-1	2026-12-20 03:02:06.29804+00	2026-12-20 03:02:07.902872+00	1.604832	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 03:02:06.271223+00	2026-12-20 03:02:06.263633+00	33	2026-12-20 03:02:06.319582+00	1628	\N	\\x80057d942e	2026-12-20 03:02:07.910804+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29166-14a7-7ca3-a734-5c2d210ef38e	features_pipeline	pipeline_read	manual__2026-12-20T03:01:55.780272+00:00_Bw2Nqk4K	-1	2026-12-20 03:02:10.93509+00	2026-12-20 03:02:16.868622+00	5.933532	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 03:02:08.122414+00	2026-12-20 03:02:08.11493+00	33	2026-12-20 03:02:10.980837+00	1653	\N	\\x80057d942e	2026-12-20 03:02:16.876414+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29166-14a3-7044-83c2-4a7202421cc0	sensor_silver	pipeline_read	manual__2026-12-20T03:01:55.780272+00:00_Bw2Nqk4K	-1	2026-12-20 03:02:17.137915+00	2026-12-20 03:02:17.137915+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:02:17.138667+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29166-14a4-738b-b581-9086038faa91	sensor_silver2	pipeline_read	manual__2026-12-20T03:01:55.780272+00:00_Bw2Nqk4K	-1	2026-12-20 03:02:17.139562+00	2026-12-20 03:02:17.139562+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:02:17.139806+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29166-14a8-7eff-b1de-04e2967f3abd	silver_pipeline	pipeline_read	manual__2026-12-20T03:01:55.780272+00:00_Bw2Nqk4K	-1	2026-12-20 03:02:18.166909+00	2026-12-20 03:02:18.166909+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:02:18.167672+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29169-fb10-7012-b676-7d8885356ae2	consultar	pipeline_read	manual__2026-12-20T03:06:11.373398+00:00_FNMfZzUH	-1	2026-12-20 03:06:12.573492+00	2026-12-20 03:06:22.10543+00	9.531938	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 03:06:12.545413+00	2026-12-20 03:06:12.537746+00	33	2026-12-20 03:06:18.470402+00	1685	\N	\\x80057d942e	2026-12-20 03:06:22.114211+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29169-fb0e-72fd-a652-1ceea3c1c793	sensor_silver	pipeline_read	manual__2026-12-20T03:06:11.373398+00:00_FNMfZzUH	-1	2026-12-20 03:06:33.082441+00	2026-12-20 03:06:33.082441+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:06:33.083186+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29169-fb0f-7f37-a19d-a424d2277fd0	sensor_silver2	pipeline_read	manual__2026-12-20T03:06:11.373398+00:00_FNMfZzUH	-1	2026-12-20 03:06:33.084065+00	2026-12-20 03:06:33.084065+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:06:33.084308+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916d-7a11-7dc4-87cf-1372445edde6	bronze_pipeline	pipeline_read	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	-1	2026-12-20 03:10:11.085168+00	2026-12-20 03:10:12.704688+00	1.61952	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 03:10:11.057333+00	2026-12-20 03:10:11.049514+00	33	2026-12-20 03:10:11.108322+00	1996	\N	\\x80057d942e	2026-12-20 03:10:12.712289+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a2916d-6972-712c-9c51-96735b1e2dd0
01a29169-fb11-7e0e-90c4-2614f4440737	bronze_pipeline	pipeline_read	manual__2026-12-20T03:06:11.373398+00:00_FNMfZzUH	-1	2026-12-20 03:06:22.613364+00	2026-12-20 03:06:24.199729+00	1.586365	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 03:06:22.571007+00	2026-12-20 03:06:22.561822+00	33	2026-12-20 03:06:22.647592+00	1708	\N	\\x80057d942e	2026-12-20 03:06:24.207447+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916d-7a12-7505-aba1-551d2b04e90a	features_pipeline	pipeline_read	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	-1	2026-12-20 03:10:13.050003+00	2026-12-20 03:10:13.959095+00	0.909092	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 03:10:13.026824+00	2026-12-20 03:10:13.019381+00	33	2026-12-20 03:10:13.099753+00	2024	\N	\\x80057d942e	2026-12-20 03:10:13.967265+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a2916d-6972-712c-9c51-96735b1e2dd0
01a29169-fb12-7bf6-973a-ae344ce937a0	features_pipeline	pipeline_read	manual__2026-12-20T03:06:11.373398+00:00_FNMfZzUH	-1	2026-12-20 03:06:27.179055+00	2026-12-20 03:06:33.063235+00	5.88418	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 03:06:24.840962+00	2026-12-20 03:06:24.833778+00	33	2026-12-20 03:06:27.201257+00	1735	\N	\\x80057d942e	2026-12-20 03:06:33.070561+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a29169-fb13-70e5-89ba-c739fbab4fbe	silver_pipeline	pipeline_read	manual__2026-12-20T03:06:11.373398+00:00_FNMfZzUH	-1	2026-12-20 03:06:34.112634+00	2026-12-20 03:06:34.112634+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:06:34.113413+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916d-7a0e-7f5b-87cb-45a7198b51d5	sensor_silver	pipeline_read	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	-1	2026-12-20 03:10:14.058926+00	2026-12-20 03:10:15.015284+00	0.956358	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	2	FileSensor	\N	2026-12-20 03:10:14.034903+00	2026-12-20 03:10:14.026871+00	33	2026-12-20 03:10:14.158938+00	2047	\N	\\x80057d942e	2026-12-20 03:10:15.021951+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a2916d-6972-712c-9c51-96735b1e2dd0
01a2916d-7a13-753f-ad3c-cbfec9d072fb	silver_pipeline	pipeline_read	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	-1	2026-12-20 03:10:15.080161+00	2026-12-20 03:10:15.080161+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:10:15.080928+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a2916d-6972-712c-9c51-96735b1e2dd0
01a2916d-7a0f-713f-83f1-cb377974c46c	sensor_silver2	pipeline_read	manual__2026-12-20T03:10:00.479410+00:00_luxJpcrg	-1	2026-12-20 03:10:15.047341+00	2026-12-20 03:10:20.957206+00	5.909865	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	2	FileSensor	\N	2026-12-20 03:10:14.034903+00	2026-12-20 03:10:14.026871+00	33	2026-12-20 03:10:15.072694+00	2061	\N	\\x80057d942e	2026-12-20 03:10:20.967354+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a2916d-6972-712c-9c51-96735b1e2dd0
01a2916b-040d-7cf8-8180-901f370c7935	consultar	pipeline_read	manual__2026-12-20T03:07:19.211316+00:00_dOf6ImON	-1	2026-12-20 03:07:19.589331+00	2026-12-20 03:07:29.35428+00	9.764949	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 03:07:19.564372+00	2026-12-20 03:07:19.556875+00	33	2026-12-20 03:07:25.567181+00	1767	\N	\\x80057d942e	2026-12-20 03:07:29.365692+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916b-040e-729c-83a0-34ac8972a335	bronze_pipeline	pipeline_read	manual__2026-12-20T03:07:19.211316+00:00_dOf6ImON	-1	2026-12-20 03:07:30.402391+00	2026-12-20 03:07:32.062347+00	1.659956	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 03:07:30.377977+00	2026-12-20 03:07:30.370474+00	33	2026-12-20 03:07:30.428906+00	1791	\N	\\x80057d942e	2026-12-20 03:07:32.070172+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916f-7a92-750a-82b2-099a789974e0	features_pipeline	pipeline_read	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	-1	2026-12-20 03:12:23.955312+00	2026-12-20 03:12:24.852386+00	0.897074	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 03:12:23.930233+00	2026-12-20 03:12:23.922421+00	33	2026-12-20 03:12:23.993723+00	2145	\N	\\x80057d942e	2026-12-20 03:12:24.859681+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a2916d-6972-712c-9c51-96735b1e2dd0
01a2916f-7a93-7c26-a36f-213008582fe8	silver_pipeline	pipeline_read	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	-1	2026-12-20 03:12:30.596396+00	2026-12-20 03:12:30.596396+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:12:30.597134+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a2916d-6972-712c-9c51-96735b1e2dd0
01a2916b-040f-7f85-9154-2f499ec2e142	features_pipeline	pipeline_read	manual__2026-12-20T03:07:19.211316+00:00_dOf6ImON	-1	2026-12-20 03:07:32.749489+00	2026-12-20 03:07:33.668291+00	0.918802	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 03:07:32.725562+00	2026-12-20 03:07:32.717079+00	33	2026-12-20 03:07:32.805958+00	1818	\N	\\x80057d942e	2026-12-20 03:07:33.674911+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916b-040b-705a-b7e4-4d366a649b53	sensor_silver	pipeline_read	manual__2026-12-20T03:07:19.211316+00:00_dOf6ImON	-1	2026-12-20 03:07:34.369204+00	2026-12-20 03:07:34.369204+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:07:34.370007+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916b-040c-77cc-9eac-9454cea4236e	sensor_silver2	pipeline_read	manual__2026-12-20T03:07:19.211316+00:00_dOf6ImON	-1	2026-12-20 03:07:34.370906+00	2026-12-20 03:07:34.370906+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	FileSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:07:34.371151+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916b-0410-7b96-b491-d3fcee042994	silver_pipeline	pipeline_read	manual__2026-12-20T03:07:19.211316+00:00_dOf6ImON	-1	2026-12-20 03:07:34.582278+00	2026-12-20 03:07:34.582278+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:07:34.583088+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916c-5e74-7055-99e2-6c000fefeca4	consultar	pipeline_read	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	-1	2026-12-20 03:08:48.662742+00	2026-12-20 03:08:58.40131+00	9.738568	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 03:08:48.637348+00	2026-12-20 03:08:48.62964+00	33	2026-12-20 03:08:54.585639+00	1850	\N	\\x80057d942e	2026-12-20 03:08:58.410187+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916c-5e75-77b9-8363-c3557fa3b213	bronze_pipeline	pipeline_read	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	-1	2026-12-20 03:08:58.723043+00	2026-12-20 03:09:00.334831+00	1.611788	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 03:08:58.697859+00	2026-12-20 03:08:58.688794+00	33	2026-12-20 03:08:58.744538+00	1875	\N	\\x80057d942e	2026-12-20 03:09:00.343149+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916c-5e76-7eab-bcc9-53a75505283d	features_pipeline	pipeline_read	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	-1	2026-12-20 03:09:03.47578+00	2026-12-20 03:09:04.413141+00	0.937361	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	2026-12-20 03:09:00.779853+00	2026-12-20 03:09:00.771639+00	33	2026-12-20 03:09:03.524218+00	1903	\N	\\x80057d942e	2026-12-20 03:09:04.421646+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916c-5e72-7f1c-8ecf-798eda3e3149	sensor_silver	pipeline_read	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	-1	2026-12-20 03:09:05.384941+00	2026-12-20 03:09:06.27235+00	0.887409	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	2	FileSensor	\N	2026-12-20 03:09:04.713554+00	2026-12-20 03:09:04.705504+00	33	2026-12-20 03:09:05.404893+00	1926	\N	\\x80057d942e	2026-12-20 03:09:06.279736+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916c-5e77-73cf-adca-ab54ab1811df	silver_pipeline	pipeline_read	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	-1	2026-12-20 03:09:06.781101+00	2026-12-20 03:09:06.781101+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:09:06.782028+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916c-5e73-7fbb-a065-61e4157ff963	sensor_silver2	pipeline_read	manual__2026-12-20T03:08:47.893703+00:00_SRg2R7wq	-1	2026-12-20 03:09:06.310047+00	2026-12-20 03:09:12.210687+00	5.90064	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	2	FileSensor	\N	2026-12-20 03:09:04.713554+00	2026-12-20 03:09:04.705504+00	33	2026-12-20 03:09:06.332693+00	1940	\N	\\x80057d942e	2026-12-20 03:09:12.217652+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a27394-a6a0-7239-bebc-ebdcd58f73fa
01a2916f-7a90-7581-853a-9f66dec93837	consultar	pipeline_read	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	-1	2026-12-20 03:12:12.237059+00	2026-12-20 03:12:21.901734+00	9.664675	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 03:12:12.208418+00	2026-12-20 03:12:12.200382+00	33	2026-12-20 03:12:18.141783+00	2093	\N	\\x80057d942e	2026-12-20 03:12:21.910297+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a2916d-6972-712c-9c51-96735b1e2dd0
01a2916f-7a91-7cda-8d16-5198a22c356e	bronze_pipeline	pipeline_read	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	-1	2026-12-20 03:12:22.03673+00	2026-12-20 03:12:23.696251+00	1.659521	success	1	0	d94dcd6324e8	airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	2026-12-20 03:12:22.008382+00	2026-12-20 03:12:22.001161+00	33	2026-12-20 03:12:22.058659+00	2118	\N	\\x80057d942e	2026-12-20 03:12:23.704393+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a2916d-6972-712c-9c51-96735b1e2dd0
01a2916f-7a8e-7695-a9c6-a77500208459	sensor_silver	pipeline_read	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	-1	2026-12-20 03:12:28.745151+00	2026-12-20 03:12:29.660022+00	0.914871	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	2	FileSensor	\N	2026-12-20 03:12:25.580222+00	2026-12-20 03:12:25.572598+00	33	2026-12-20 03:12:28.769269+00	2168	\N	\\x80057d942e	2026-12-20 03:12:29.669409+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a2916d-6972-712c-9c51-96735b1e2dd0
01a2916f-7a8f-72bb-a67c-8b93f94c2770	sensor_silver2	pipeline_read	manual__2026-12-20T03:12:11.703993+00:00_ahlVfZeJ	-1	2026-12-20 03:12:29.696843+00	2026-12-20 03:12:30.680172+00	0.983329	failed	1	0	d94dcd6324e8	airflow	default_pool	1	default	2	FileSensor	\N	2026-12-20 03:12:25.580222+00	2026-12-20 03:12:25.572598+00	33	2026-12-20 03:12:29.790401+00	2182	\N	\\x80057d942e	2026-12-20 03:12:30.68719+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a2916d-6972-712c-9c51-96735b1e2dd0
01a29180-3677-7907-8b60-c1754711cda5	consultar	pipeline_read	manual__2026-12-20T03:30:28.368846+00:00_7tnGxuiZ	-1	2026-12-20 03:30:29.272551+00	2026-12-20 03:30:38.17269+00	8.900139	failed	1	0	59ce89abca97	airflow	default_pool	1	default	6	_PythonDecoratedOperator	\N	2026-12-20 03:30:29.194658+00	2026-12-20 03:30:29.185461+00	37	2026-12-20 03:30:30.690308+00	50	\N	\\x80057d942e	2026-12-20 03:30:38.401558+00	\N	\N	not_started	\N	\N	\N	\N	\N	consultar	01a2917e-683f-7c8e-804c-23ba09e66a36
01a29180-3678-72c3-bcc7-2a4f84f58010	bronze_pipeline	pipeline_read	manual__2026-12-20T03:30:28.368846+00:00_7tnGxuiZ	-1	2026-12-20 03:30:39.136821+00	2026-12-20 03:30:39.136821+00	0	upstream_failed	0	0		airflow	default_pool	1	default	5	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:30:39.137937+00	\N	\N	not_started	\N	\N	\N	\N	\N	bronze_pipeline	01a2917e-683f-7c8e-804c-23ba09e66a36
01a29180-3679-7323-82dc-c0af87bc237b	features_pipeline	pipeline_read	manual__2026-12-20T03:30:28.368846+00:00_7tnGxuiZ	-1	2026-12-20 03:30:40.16817+00	2026-12-20 03:30:40.16817+00	0	upstream_failed	0	0		airflow	default_pool	1	default	4	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:30:40.168954+00	\N	\N	not_started	\N	\N	\N	\N	\N	features_pipeline	01a2917e-683f-7c8e-804c-23ba09e66a36
01a29180-3675-77c5-ab77-4efae83012f6	sensor_silver	pipeline_read	manual__2026-12-20T03:30:28.368846+00:00_7tnGxuiZ	-1	2026-12-20 03:30:41.190638+00	2026-12-20 03:30:41.190638+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	PythonSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:30:41.191383+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver	01a2917e-683f-7c8e-804c-23ba09e66a36
01a29180-3676-766e-b617-96c64802ba08	sensor_silver2	pipeline_read	manual__2026-12-20T03:30:28.368846+00:00_7tnGxuiZ	-1	2026-12-20 03:30:41.191891+00	2026-12-20 03:30:41.191891+00	0	upstream_failed	0	0		airflow	default_pool	1	default	2	PythonSensor	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:30:41.19214+00	\N	\N	not_started	\N	\N	\N	\N	\N	sensor_silver2	01a2917e-683f-7c8e-804c-23ba09e66a36
01a29180-367a-7446-aba3-759367a0c29f	silver_pipeline	pipeline_read	manual__2026-12-20T03:30:28.368846+00:00_7tnGxuiZ	-1	2026-12-20 03:30:42.07936+00	2026-12-20 03:30:42.07936+00	0	upstream_failed	0	0		airflow	default_pool	1	default	1	_PythonDecoratedOperator	\N	\N	\N	\N	\N	\N	\N	\\x80057d942e	2026-12-20 03:30:42.08008+00	\N	\N	not_started	\N	\N	\N	\N	\N	silver_pipeline	01a2917e-683f-7c8e-804c-23ba09e66a36
\.


--
-- Data for Name: task_instance_history; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.task_instance_history (task_instance_id, task_id, dag_id, run_id, map_index, try_number, start_date, end_date, duration, state, max_tries, hostname, unixname, pool, pool_slots, queue, priority_weight, operator, custom_operator_name, queued_dttm, scheduled_dttm, queued_by_job_id, pid, executor, executor_config, updated_at, rendered_map_index, context_carrier, span_status, external_executor_id, trigger_id, trigger_timeout, next_method, next_kwargs, task_display_name, dag_version_id) FROM stdin;
\.


--
-- Data for Name: task_instance_note; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.task_instance_note (ti_id, user_id, content, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: task_map; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.task_map (dag_id, task_id, run_id, map_index, length, keys) FROM stdin;
\.


--
-- Data for Name: task_outlet_asset_reference; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.task_outlet_asset_reference (asset_id, dag_id, task_id, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: task_reschedule; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.task_reschedule (id, ti_id, start_date, end_date, duration, reschedule_date) FROM stdin;
\.


--
-- Data for Name: trigger; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.trigger (id, classpath, kwargs, created_date, triggerer_id) FROM stdin;
\.


--
-- Data for Name: variable; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.variable (id, key, val, description, is_encrypted) FROM stdin;
\.


--
-- Data for Name: xcom; Type: TABLE DATA; Schema: public; Owner: postgres2
--

COPY public.xcom (dag_run_id, task_id, map_index, key, dag_id, run_id, value, "timestamp") FROM stdin;
\.


--
-- Name: asset_alias_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.asset_alias_id_seq', 1, false);


--
-- Name: asset_event_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.asset_event_id_seq', 1, false);


--
-- Name: asset_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.asset_id_seq', 1, false);


--
-- Name: backfill_dag_run_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.backfill_dag_run_id_seq', 1, false);


--
-- Name: backfill_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.backfill_id_seq', 1, false);


--
-- Name: callback_request_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.callback_request_id_seq', 1, false);


--
-- Name: connection_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.connection_id_seq', 16, true);


--
-- Name: dag_run_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.dag_run_id_seq', 81, true);


--
-- Name: import_error_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.import_error_id_seq', 1, true);


--
-- Name: job_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.job_id_seq', 37, true);


--
-- Name: log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.log_id_seq', 264, true);


--
-- Name: log_template_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.log_template_id_seq', 2, true);


--
-- Name: slot_pool_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.slot_pool_id_seq', 1, true);


--
-- Name: task_reschedule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.task_reschedule_id_seq', 1, false);


--
-- Name: trigger_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.trigger_id_seq', 1, false);


--
-- Name: variable_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres2
--

SELECT pg_catalog.setval('public.variable_id_seq', 1, false);


--
-- Name: alembic_version alembic_version_pkc; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.alembic_version
    ADD CONSTRAINT alembic_version_pkc PRIMARY KEY (version_num);


--
-- Name: asset_active asset_active_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_active
    ADD CONSTRAINT asset_active_pkey PRIMARY KEY (name, uri);


--
-- Name: asset_alias_asset_event asset_alias_asset_event_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_alias_asset_event
    ADD CONSTRAINT asset_alias_asset_event_pkey PRIMARY KEY (alias_id, event_id);


--
-- Name: asset_alias_asset asset_alias_asset_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_alias_asset
    ADD CONSTRAINT asset_alias_asset_pkey PRIMARY KEY (alias_id, asset_id);


--
-- Name: asset_alias asset_alias_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_alias
    ADD CONSTRAINT asset_alias_pkey PRIMARY KEY (id);


--
-- Name: asset_event asset_event_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_event
    ADD CONSTRAINT asset_event_pkey PRIMARY KEY (id);


--
-- Name: asset asset_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset
    ADD CONSTRAINT asset_pkey PRIMARY KEY (id);


--
-- Name: asset_trigger asset_trigger_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_trigger
    ADD CONSTRAINT asset_trigger_pkey PRIMARY KEY (asset_id, trigger_id);


--
-- Name: asset_dag_run_queue assetdagrunqueue_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_dag_run_queue
    ADD CONSTRAINT assetdagrunqueue_pkey PRIMARY KEY (asset_id, target_dag_id);


--
-- Name: backfill_dag_run backfill_dag_run_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.backfill_dag_run
    ADD CONSTRAINT backfill_dag_run_pkey PRIMARY KEY (id);


--
-- Name: backfill backfill_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.backfill
    ADD CONSTRAINT backfill_pkey PRIMARY KEY (id);


--
-- Name: callback_request callback_request_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.callback_request
    ADD CONSTRAINT callback_request_pkey PRIMARY KEY (id);


--
-- Name: connection connection_conn_id_uq; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.connection
    ADD CONSTRAINT connection_conn_id_uq UNIQUE (conn_id);


--
-- Name: connection connection_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.connection
    ADD CONSTRAINT connection_pkey PRIMARY KEY (id);


--
-- Name: dag_bundle dag_bundle_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_bundle
    ADD CONSTRAINT dag_bundle_pkey PRIMARY KEY (name);


--
-- Name: dag_code dag_code_dag_version_id_uq; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_code
    ADD CONSTRAINT dag_code_dag_version_id_uq UNIQUE (dag_version_id);


--
-- Name: dag_code dag_code_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_code
    ADD CONSTRAINT dag_code_pkey PRIMARY KEY (id);


--
-- Name: dag_version dag_id_v_name_v_number_unique_constraint; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_version
    ADD CONSTRAINT dag_id_v_name_v_number_unique_constraint UNIQUE (dag_id, version_number);


--
-- Name: dag_owner_attributes dag_owner_attributes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_owner_attributes
    ADD CONSTRAINT dag_owner_attributes_pkey PRIMARY KEY (dag_id, owner);


--
-- Name: dag dag_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag
    ADD CONSTRAINT dag_pkey PRIMARY KEY (dag_id);


--
-- Name: dag_priority_parsing_request dag_priority_parsing_request_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_priority_parsing_request
    ADD CONSTRAINT dag_priority_parsing_request_pkey PRIMARY KEY (id);


--
-- Name: dag_run dag_run_dag_id_logical_date_key; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_run
    ADD CONSTRAINT dag_run_dag_id_logical_date_key UNIQUE (dag_id, logical_date);


--
-- Name: dag_run dag_run_dag_id_run_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_run
    ADD CONSTRAINT dag_run_dag_id_run_id_key UNIQUE (dag_id, run_id);


--
-- Name: dag_run_note dag_run_note_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_run_note
    ADD CONSTRAINT dag_run_note_pkey PRIMARY KEY (dag_run_id);


--
-- Name: dag_run dag_run_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_run
    ADD CONSTRAINT dag_run_pkey PRIMARY KEY (id);


--
-- Name: dag_tag dag_tag_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_tag
    ADD CONSTRAINT dag_tag_pkey PRIMARY KEY (name, dag_id);


--
-- Name: dag_version dag_version_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_version
    ADD CONSTRAINT dag_version_pkey PRIMARY KEY (id);


--
-- Name: dag_warning dag_warning_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_warning
    ADD CONSTRAINT dag_warning_pkey PRIMARY KEY (dag_id, warning_type);


--
-- Name: dagrun_asset_event dagrun_asset_event_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dagrun_asset_event
    ADD CONSTRAINT dagrun_asset_event_pkey PRIMARY KEY (dag_run_id, event_id);


--
-- Name: deadline deadline_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.deadline
    ADD CONSTRAINT deadline_pkey PRIMARY KEY (id);


--
-- Name: dag_schedule_asset_alias_reference dsaar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_schedule_asset_alias_reference
    ADD CONSTRAINT dsaar_pkey PRIMARY KEY (alias_id, dag_id);


--
-- Name: dag_schedule_asset_name_reference dsanr_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_schedule_asset_name_reference
    ADD CONSTRAINT dsanr_pkey PRIMARY KEY (name, dag_id);


--
-- Name: dag_schedule_asset_reference dsar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_schedule_asset_reference
    ADD CONSTRAINT dsar_pkey PRIMARY KEY (asset_id, dag_id);


--
-- Name: dag_schedule_asset_uri_reference dsaur_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_schedule_asset_uri_reference
    ADD CONSTRAINT dsaur_pkey PRIMARY KEY (uri, dag_id);


--
-- Name: import_error import_error_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.import_error
    ADD CONSTRAINT import_error_pkey PRIMARY KEY (id);


--
-- Name: backfill_dag_run ix_bdr_backfill_id_dag_run_id; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.backfill_dag_run
    ADD CONSTRAINT ix_bdr_backfill_id_dag_run_id UNIQUE (backfill_id, dag_run_id);


--
-- Name: job job_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.job
    ADD CONSTRAINT job_pkey PRIMARY KEY (id);


--
-- Name: log log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.log
    ADD CONSTRAINT log_pkey PRIMARY KEY (id);


--
-- Name: log_template log_template_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.log_template
    ADD CONSTRAINT log_template_pkey PRIMARY KEY (id);


--
-- Name: rendered_task_instance_fields rendered_task_instance_fields_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.rendered_task_instance_fields
    ADD CONSTRAINT rendered_task_instance_fields_pkey PRIMARY KEY (dag_id, task_id, run_id, map_index);


--
-- Name: serialized_dag serialized_dag_dag_version_id_uq; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.serialized_dag
    ADD CONSTRAINT serialized_dag_dag_version_id_uq UNIQUE (dag_version_id);


--
-- Name: serialized_dag serialized_dag_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.serialized_dag
    ADD CONSTRAINT serialized_dag_pkey PRIMARY KEY (id);


--
-- Name: slot_pool slot_pool_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.slot_pool
    ADD CONSTRAINT slot_pool_pkey PRIMARY KEY (id);


--
-- Name: slot_pool slot_pool_pool_uq; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.slot_pool
    ADD CONSTRAINT slot_pool_pool_uq UNIQUE (pool);


--
-- Name: task_instance task_instance_composite_key; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_instance
    ADD CONSTRAINT task_instance_composite_key UNIQUE (dag_id, task_id, run_id, map_index);


--
-- Name: task_instance_history task_instance_history_dtrt_uq; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_instance_history
    ADD CONSTRAINT task_instance_history_dtrt_uq UNIQUE (dag_id, task_id, run_id, map_index, try_number);


--
-- Name: task_instance_history task_instance_history_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_instance_history
    ADD CONSTRAINT task_instance_history_pkey PRIMARY KEY (task_instance_id);


--
-- Name: task_instance_note task_instance_note_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_instance_note
    ADD CONSTRAINT task_instance_note_pkey PRIMARY KEY (ti_id);


--
-- Name: task_instance task_instance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_instance
    ADD CONSTRAINT task_instance_pkey PRIMARY KEY (id);


--
-- Name: task_map task_map_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_map
    ADD CONSTRAINT task_map_pkey PRIMARY KEY (dag_id, task_id, run_id, map_index);


--
-- Name: task_reschedule task_reschedule_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_reschedule
    ADD CONSTRAINT task_reschedule_pkey PRIMARY KEY (id);


--
-- Name: task_outlet_asset_reference toar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_outlet_asset_reference
    ADD CONSTRAINT toar_pkey PRIMARY KEY (asset_id, dag_id, task_id);


--
-- Name: trigger trigger_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.trigger
    ADD CONSTRAINT trigger_pkey PRIMARY KEY (id);


--
-- Name: variable variable_key_uq; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.variable
    ADD CONSTRAINT variable_key_uq UNIQUE (key);


--
-- Name: variable variable_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.variable
    ADD CONSTRAINT variable_pkey PRIMARY KEY (id);


--
-- Name: xcom xcom_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.xcom
    ADD CONSTRAINT xcom_pkey PRIMARY KEY (dag_run_id, task_id, map_index, key);


--
-- Name: dag_id_state; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX dag_id_state ON public.dag_run USING btree (dag_id, state);


--
-- Name: deadline_idx; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX deadline_idx ON public.deadline USING btree (deadline);


--
-- Name: idx_asset_active_name_unique; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE UNIQUE INDEX idx_asset_active_name_unique ON public.asset_active USING btree (name);


--
-- Name: idx_asset_active_uri_unique; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE UNIQUE INDEX idx_asset_active_uri_unique ON public.asset_active USING btree (uri);


--
-- Name: idx_asset_alias_asset_alias_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_asset_alias_asset_alias_id ON public.asset_alias_asset USING btree (alias_id);


--
-- Name: idx_asset_alias_asset_asset_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_asset_alias_asset_asset_id ON public.asset_alias_asset USING btree (asset_id);


--
-- Name: idx_asset_alias_asset_event_alias_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_asset_alias_asset_event_alias_id ON public.asset_alias_asset_event USING btree (alias_id);


--
-- Name: idx_asset_alias_asset_event_event_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_asset_alias_asset_event_event_id ON public.asset_alias_asset_event USING btree (event_id);


--
-- Name: idx_asset_alias_name_unique; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE UNIQUE INDEX idx_asset_alias_name_unique ON public.asset_alias USING btree (name);


--
-- Name: idx_asset_dag_run_queue_target_dag_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_asset_dag_run_queue_target_dag_id ON public.asset_dag_run_queue USING btree (target_dag_id);


--
-- Name: idx_asset_id_timestamp; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_asset_id_timestamp ON public.asset_event USING btree (asset_id, "timestamp");


--
-- Name: idx_asset_name_uri_unique; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE UNIQUE INDEX idx_asset_name_uri_unique ON public.asset USING btree (name, uri);


--
-- Name: idx_asset_trigger_asset_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_asset_trigger_asset_id ON public.asset_trigger USING btree (asset_id);


--
-- Name: idx_asset_trigger_trigger_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_asset_trigger_trigger_id ON public.asset_trigger USING btree (trigger_id);


--
-- Name: idx_dag_run_dag_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dag_run_dag_id ON public.dag_run USING btree (dag_id);


--
-- Name: idx_dag_run_queued_dags; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dag_run_queued_dags ON public.dag_run USING btree (state, dag_id) WHERE ((state)::text = 'queued'::text);


--
-- Name: idx_dag_run_run_after; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dag_run_run_after ON public.dag_run USING btree (run_after);


--
-- Name: idx_dag_run_running_dags; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dag_run_running_dags ON public.dag_run USING btree (state, dag_id) WHERE ((state)::text = 'running'::text);


--
-- Name: idx_dag_schedule_asset_alias_reference_dag_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dag_schedule_asset_alias_reference_dag_id ON public.dag_schedule_asset_alias_reference USING btree (dag_id);


--
-- Name: idx_dag_schedule_asset_name_reference_dag_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dag_schedule_asset_name_reference_dag_id ON public.dag_schedule_asset_name_reference USING btree (dag_id);


--
-- Name: idx_dag_schedule_asset_reference_dag_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dag_schedule_asset_reference_dag_id ON public.dag_schedule_asset_reference USING btree (dag_id);


--
-- Name: idx_dag_schedule_asset_uri_reference_dag_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dag_schedule_asset_uri_reference_dag_id ON public.dag_schedule_asset_uri_reference USING btree (dag_id);


--
-- Name: idx_dag_tag_dag_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dag_tag_dag_id ON public.dag_tag USING btree (dag_id);


--
-- Name: idx_dag_warning_dag_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dag_warning_dag_id ON public.dag_warning USING btree (dag_id);


--
-- Name: idx_dagrun_asset_events_dag_run_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dagrun_asset_events_dag_run_id ON public.dagrun_asset_event USING btree (dag_run_id);


--
-- Name: idx_dagrun_asset_events_event_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_dagrun_asset_events_event_id ON public.dagrun_asset_event USING btree (event_id);


--
-- Name: idx_job_dag_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_job_dag_id ON public.job USING btree (dag_id);


--
-- Name: idx_job_state_heartbeat; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_job_state_heartbeat ON public.job USING btree (state, latest_heartbeat);


--
-- Name: idx_log_dttm; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_log_dttm ON public.log USING btree (dttm);


--
-- Name: idx_log_event; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_log_event ON public.log USING btree (event);


--
-- Name: idx_log_task_instance; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_log_task_instance ON public.log USING btree (dag_id, task_id, run_id, map_index, try_number);


--
-- Name: idx_next_dagrun_create_after; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_next_dagrun_create_after ON public.dag USING btree (next_dagrun_create_after);


--
-- Name: idx_task_outlet_asset_reference_dag_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_task_outlet_asset_reference_dag_id ON public.task_outlet_asset_reference USING btree (dag_id);


--
-- Name: idx_tih_dag_run; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_tih_dag_run ON public.task_instance_history USING btree (dag_id, run_id);


--
-- Name: idx_xcom_key; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_xcom_key ON public.xcom USING btree (key);


--
-- Name: idx_xcom_task_instance; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX idx_xcom_task_instance ON public.xcom USING btree (dag_id, task_id, run_id, map_index);


--
-- Name: job_type_heart; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX job_type_heart ON public.job USING btree (job_type, latest_heartbeat);


--
-- Name: ti_dag_run; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX ti_dag_run ON public.task_instance USING btree (dag_id, run_id);


--
-- Name: ti_dag_state; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX ti_dag_state ON public.task_instance USING btree (dag_id, state);


--
-- Name: ti_heartbeat; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX ti_heartbeat ON public.task_instance USING btree (last_heartbeat_at);


--
-- Name: ti_pool; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX ti_pool ON public.task_instance USING btree (pool, state, priority_weight);


--
-- Name: ti_state; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX ti_state ON public.task_instance USING btree (state);


--
-- Name: ti_state_lkp; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX ti_state_lkp ON public.task_instance USING btree (dag_id, task_id, run_id, state);


--
-- Name: ti_trigger_id; Type: INDEX; Schema: public; Owner: postgres2
--

CREATE INDEX ti_trigger_id ON public.task_instance USING btree (trigger_id);


--
-- Name: asset_dag_run_queue adrq_asset_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_dag_run_queue
    ADD CONSTRAINT adrq_asset_fkey FOREIGN KEY (asset_id) REFERENCES public.asset(id) ON DELETE CASCADE;


--
-- Name: asset_dag_run_queue adrq_dag_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_dag_run_queue
    ADD CONSTRAINT adrq_dag_fkey FOREIGN KEY (target_dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: asset_active asset_active_asset_name_uri_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_active
    ADD CONSTRAINT asset_active_asset_name_uri_fkey FOREIGN KEY (name, uri) REFERENCES public.asset(name, uri) ON DELETE CASCADE;


--
-- Name: asset_alias_asset asset_alias_asset_alias_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_alias_asset
    ADD CONSTRAINT asset_alias_asset_alias_id_fkey FOREIGN KEY (alias_id) REFERENCES public.asset_alias(id) ON DELETE CASCADE;


--
-- Name: asset_alias_asset asset_alias_asset_asset_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_alias_asset
    ADD CONSTRAINT asset_alias_asset_asset_id_fkey FOREIGN KEY (asset_id) REFERENCES public.asset(id) ON DELETE CASCADE;


--
-- Name: asset_alias_asset_event asset_alias_asset_event_alias_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_alias_asset_event
    ADD CONSTRAINT asset_alias_asset_event_alias_id_fkey FOREIGN KEY (alias_id) REFERENCES public.asset_alias(id) ON DELETE CASCADE;


--
-- Name: asset_alias_asset_event asset_alias_asset_event_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_alias_asset_event
    ADD CONSTRAINT asset_alias_asset_event_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.asset_event(id) ON DELETE CASCADE;


--
-- Name: asset_trigger asset_trigger_asset_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_trigger
    ADD CONSTRAINT asset_trigger_asset_id_fkey FOREIGN KEY (asset_id) REFERENCES public.asset(id) ON DELETE CASCADE;


--
-- Name: asset_trigger asset_trigger_trigger_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.asset_trigger
    ADD CONSTRAINT asset_trigger_trigger_id_fkey FOREIGN KEY (trigger_id) REFERENCES public.trigger(id) ON DELETE CASCADE;


--
-- Name: backfill_dag_run bdr_backfill_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.backfill_dag_run
    ADD CONSTRAINT bdr_backfill_fkey FOREIGN KEY (backfill_id) REFERENCES public.backfill(id) ON DELETE CASCADE;


--
-- Name: backfill_dag_run bdr_dag_run_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.backfill_dag_run
    ADD CONSTRAINT bdr_dag_run_fkey FOREIGN KEY (dag_run_id) REFERENCES public.dag_run(id) ON DELETE SET NULL;


--
-- Name: dag_run created_dag_version_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_run
    ADD CONSTRAINT created_dag_version_id_fkey FOREIGN KEY (created_dag_version_id) REFERENCES public.dag_version(id) ON DELETE SET NULL;


--
-- Name: dag_owner_attributes dag.dag_id; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_owner_attributes
    ADD CONSTRAINT "dag.dag_id" FOREIGN KEY (dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: dag dag_bundle_name_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag
    ADD CONSTRAINT dag_bundle_name_fkey FOREIGN KEY (bundle_name) REFERENCES public.dag_bundle(name);


--
-- Name: dag_code dag_code_dag_version_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_code
    ADD CONSTRAINT dag_code_dag_version_id_fkey FOREIGN KEY (dag_version_id) REFERENCES public.dag_version(id) ON DELETE CASCADE;


--
-- Name: dag_run dag_run_backfill_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_run
    ADD CONSTRAINT dag_run_backfill_id_fkey FOREIGN KEY (backfill_id) REFERENCES public.backfill(id);


--
-- Name: dag_run_note dag_run_note_dr_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_run_note
    ADD CONSTRAINT dag_run_note_dr_fkey FOREIGN KEY (dag_run_id) REFERENCES public.dag_run(id) ON DELETE CASCADE;


--
-- Name: dag_tag dag_tag_dag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_tag
    ADD CONSTRAINT dag_tag_dag_id_fkey FOREIGN KEY (dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: dag_version dag_version_dag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_version
    ADD CONSTRAINT dag_version_dag_id_fkey FOREIGN KEY (dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: dagrun_asset_event dagrun_asset_event_dag_run_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dagrun_asset_event
    ADD CONSTRAINT dagrun_asset_event_dag_run_id_fkey FOREIGN KEY (dag_run_id) REFERENCES public.dag_run(id) ON DELETE CASCADE;


--
-- Name: dagrun_asset_event dagrun_asset_event_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dagrun_asset_event
    ADD CONSTRAINT dagrun_asset_event_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.asset_event(id) ON DELETE CASCADE;


--
-- Name: dag_warning dcw_dag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_warning
    ADD CONSTRAINT dcw_dag_id_fkey FOREIGN KEY (dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: deadline deadline_dag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.deadline
    ADD CONSTRAINT deadline_dag_id_fkey FOREIGN KEY (dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: deadline deadline_dagrun_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.deadline
    ADD CONSTRAINT deadline_dagrun_id_fkey FOREIGN KEY (dagrun_id) REFERENCES public.dag_run(id) ON DELETE CASCADE;


--
-- Name: dag_schedule_asset_alias_reference dsaar_asset_alias_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_schedule_asset_alias_reference
    ADD CONSTRAINT dsaar_asset_alias_fkey FOREIGN KEY (alias_id) REFERENCES public.asset_alias(id) ON DELETE CASCADE;


--
-- Name: dag_schedule_asset_alias_reference dsaar_dag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_schedule_asset_alias_reference
    ADD CONSTRAINT dsaar_dag_id_fkey FOREIGN KEY (dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: dag_schedule_asset_name_reference dsanr_dag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_schedule_asset_name_reference
    ADD CONSTRAINT dsanr_dag_id_fkey FOREIGN KEY (dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: dag_schedule_asset_reference dsar_asset_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_schedule_asset_reference
    ADD CONSTRAINT dsar_asset_fkey FOREIGN KEY (asset_id) REFERENCES public.asset(id) ON DELETE CASCADE;


--
-- Name: dag_schedule_asset_reference dsar_dag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_schedule_asset_reference
    ADD CONSTRAINT dsar_dag_id_fkey FOREIGN KEY (dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: dag_schedule_asset_uri_reference dsaur_dag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_schedule_asset_uri_reference
    ADD CONSTRAINT dsaur_dag_id_fkey FOREIGN KEY (dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: rendered_task_instance_fields rtif_ti_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.rendered_task_instance_fields
    ADD CONSTRAINT rtif_ti_fkey FOREIGN KEY (dag_id, task_id, run_id, map_index) REFERENCES public.task_instance(dag_id, task_id, run_id, map_index) ON DELETE CASCADE;


--
-- Name: serialized_dag serialized_dag_dag_version_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.serialized_dag
    ADD CONSTRAINT serialized_dag_dag_version_id_fkey FOREIGN KEY (dag_version_id) REFERENCES public.dag_version(id) ON DELETE CASCADE;


--
-- Name: task_instance task_instance_dag_run_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_instance
    ADD CONSTRAINT task_instance_dag_run_fkey FOREIGN KEY (dag_id, run_id) REFERENCES public.dag_run(dag_id, run_id) ON DELETE CASCADE;


--
-- Name: task_instance task_instance_dag_version_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_instance
    ADD CONSTRAINT task_instance_dag_version_id_fkey FOREIGN KEY (dag_version_id) REFERENCES public.dag_version(id) ON DELETE CASCADE;


--
-- Name: task_instance_history task_instance_history_ti_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_instance_history
    ADD CONSTRAINT task_instance_history_ti_fkey FOREIGN KEY (dag_id, task_id, run_id, map_index) REFERENCES public.task_instance(dag_id, task_id, run_id, map_index) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: dag_run task_instance_log_template_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.dag_run
    ADD CONSTRAINT task_instance_log_template_id_fkey FOREIGN KEY (log_template_id) REFERENCES public.log_template(id);


--
-- Name: task_instance_note task_instance_note_ti_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_instance_note
    ADD CONSTRAINT task_instance_note_ti_fkey FOREIGN KEY (ti_id) REFERENCES public.task_instance(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: task_instance task_instance_trigger_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_instance
    ADD CONSTRAINT task_instance_trigger_id_fkey FOREIGN KEY (trigger_id) REFERENCES public.trigger(id) ON DELETE CASCADE;


--
-- Name: task_map task_map_task_instance_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_map
    ADD CONSTRAINT task_map_task_instance_fkey FOREIGN KEY (dag_id, task_id, run_id, map_index) REFERENCES public.task_instance(dag_id, task_id, run_id, map_index) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: task_reschedule task_reschedule_ti_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_reschedule
    ADD CONSTRAINT task_reschedule_ti_fkey FOREIGN KEY (ti_id) REFERENCES public.task_instance(id) ON DELETE CASCADE;


--
-- Name: task_outlet_asset_reference toar_asset_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_outlet_asset_reference
    ADD CONSTRAINT toar_asset_fkey FOREIGN KEY (asset_id) REFERENCES public.asset(id) ON DELETE CASCADE;


--
-- Name: task_outlet_asset_reference toar_dag_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.task_outlet_asset_reference
    ADD CONSTRAINT toar_dag_id_fkey FOREIGN KEY (dag_id) REFERENCES public.dag(dag_id) ON DELETE CASCADE;


--
-- Name: xcom xcom_task_instance_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres2
--

ALTER TABLE ONLY public.xcom
    ADD CONSTRAINT xcom_task_instance_fkey FOREIGN KEY (dag_id, task_id, run_id, map_index) REFERENCES public.task_instance(dag_id, task_id, run_id, map_index) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict T00eMbPtFNCkg1ALWBLAw3kjPL6NZxcBYCwFedee1F7LCGV1I4Dr1QtJmW1MIM3

