# Flag stale departure boards

**Railway information** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3902) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#flag-stale-departure-boards)

**Which board is showing old data?** A station board can display a perfectly formatted departure from an old feed. A freshness test lets staff find boards that have stopped updating on time.

Set the clock to minute sixty. Each board has its own allowed age, because some feeds refresh less often.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-flag-stale-departure-boards.git
cd example-flag-stale-departure-boards
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | updated_min | budget |
| --- | --- | --- |
| Town | 53 | 5 |
| Harbour | 57 | 5 |
| City | 48 | 15 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.boards` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, 60 - updated_min AS age
FROM unishop.boards
ORDER BY id;
```

Subtract the update minute from sixty. Town is seven minutes old. City is older still at twelve minutes.

### 2. Answer the question

```sql
SELECT id
FROM unishop.boards
WHERE 60 - updated_min > budget;
```

Compare each age with its budget. Town exceeds five minutes. City is still inside its fifteen minute allowance.

```json
[
  {
    "id": "Town"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Advance the clock to minute sixty four. Recalculate the list before calling a feed stale.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
