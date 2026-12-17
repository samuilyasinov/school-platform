import Database from "better-sqlite3";
import { existsSync, readFileSync, rmSync } from "node:fs";

const DB_PATH = "lms.sqlite";

export function open() {
    rmSync("lms.sqlite", { force: true });
    const isNew = !existsSync(DB_PATH);
    const db = new Database(DB_PATH);

    if (isNew) {
        db.exec(
            readFileSync(new URL("./schema_dev.sql", import.meta.url), "utf-8"),
        );
    }

    return db;
}

export const db = open();
