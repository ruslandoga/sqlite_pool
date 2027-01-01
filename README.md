# SQLitePool

SQLitePool is an Elixir connection pool for SQLite built on
[SQLiteNIF](https://github.com/ruslandoga/sqlite_nif).
The project is in development. It currently supports read-only queries.

## Read from an existing database

```elixir
{:ok, pool} = SQLitePool.start_link(database: "app.db", pool_size: 2)
SQLitePool.read(pool, "SELECT :id AS id", %{":id" => 42})
# {:ok, %{columns: ["id"], rows: [[42]]}}
```

Readers open on demand. If the file is missing, the read returns a SQLite error.
The caller runs the query on a borrowed connection. Use trusted SQL because
connection settings and temporary tables can persist between checkouts.

## Roadmaps

- [Reader roadmap](https://github.com/ruslandoga/sqlite_pool/issues/1) covers concurrent reads, checkout, and statement reuse.
- [Writer roadmap](https://github.com/ruslandoga/sqlite_pool/issues/8) covers serialized writes, transactions, and recovery.

Both roadmaps belong to the same package. Earlier plans called them
SQLiteReaders and SQLiteWriter.
