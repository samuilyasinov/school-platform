import { DATABASE_URL } from "$app/env/private";
import pg from "pg";
import schema from "./schema_dev.sql?raw";

const globals = globalThis as typeof globalThis & { pool?: pg.Pool };

export async function open() {
    globals.pool?.end();
    const pool = new pg.Pool({ connectionString: DATABASE_URL });
    globals.pool = pool;

    await pool.query("DROP SCHEMA public CASCADE; CREATE SCHEMA public;");
    await pool.query(schema);
    return pool;
}

export const pool = await open();
