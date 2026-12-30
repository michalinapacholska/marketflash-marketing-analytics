"""Recreate and check the relational model using synthetic example records."""
import sqlite3
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def main():
    with sqlite3.connect(":memory:") as con:
        for name in ["01_schema.sql","02_demo_seed.sql","03_demo_queries.sql"]:
            con.executescript((ROOT/"sql"/name).read_text())
        tables=con.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name").fetchall()
        assert len(tables)==11
        assert con.execute("PRAGMA integrity_check").fetchone()[0]=="ok"
        assert not con.execute("PRAGMA foreign_key_check").fetchall()
        for (t,) in tables:
            assert con.execute(f'SELECT COUNT(*) FROM "{t}"').fetchone()[0]==5
        views=con.execute("SELECT name FROM sqlite_master WHERE type='view' ORDER BY name").fetchall()
        assert len(views)==10
        for (v,) in views:
            rows=con.execute(f'SELECT COUNT(*) FROM "{v}"').fetchone()[0]
            print(v, rows, "rows")
        assert con.execute("SELECT COUNT(*) FROM demo_orphan_campaigns").fetchone()[0]==0
        assert con.execute("SELECT COUNT(*) FROM demo_duplicate_campaign_names").fetchone()[0]==0
        print("Verified 11 tables, 55 synthetic records, 10 query views, zero foreign key violations.")
if __name__=="__main__":
    main()
