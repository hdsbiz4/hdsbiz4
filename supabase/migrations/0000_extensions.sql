-- Migration 0000 — Layer 0: Extensions
-- PostgreSQL extensions used across the platform.

create extension if not exists pgcrypto with schema extensions;   -- gen_random_uuid()
create extension if not exists "uuid-ossp" with schema extensions; -- uuid helpers
create extension if not exists pg_trgm with schema extensions;     -- fuzzy text search
