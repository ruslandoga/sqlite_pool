# SQLitePool

SQLitePool is an Elixir connection pool for SQLite built on
[SQLiteNIF](https://github.com/ruslandoga/sqlite_nif).
The project is in development. The current code is an unfinished reader prototype.

## Design

One pool manages a single read-write connection and a configurable number
of read-only connections to the same database file. A caller checks out a
connection, runs its queries locally, and returns the connection when done.

The read-write connection handles writes and transactions, including reads
that need to see pending changes. With write-ahead logging enabled, other
callers can read committed data on separate connections during a write.

## Roadmaps

- [Reader roadmap](https://github.com/ruslandoga/sqlite_pool/issues/1) covers concurrent reads, checkout, and statement reuse.
- [Writer roadmap](https://github.com/ruslandoga/sqlite_pool/issues/8) covers serialized writes, transactions, and recovery.

Both roadmaps belong to the same package. Earlier plans called them
SQLiteReaders and SQLiteWriter.
