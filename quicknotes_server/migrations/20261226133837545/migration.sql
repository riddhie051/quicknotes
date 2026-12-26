BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "notes" (
    "id" bigserial PRIMARY KEY,
    "title" text NOT NULL,
    "description" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR quicknotes
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('quicknotes', '20261226133837545', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226133837545', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
