# SQLiteWriter

SQLiteWriter will let Elixir callers share one SQLite write connection.
The caller will run each query or transaction while it holds the connection.

The library is in planning. Follow the [roadmap on GitHub](https://github.com/ruslandoga/sqlite_writer/issues).
See [SQLiteReaders](https://github.com/ruslandoga/sqlite_readers) for concurrent reads
and [SQLiteNIF](https://github.com/ruslandoga/sqlite_nif) for the SQLite bindings.
