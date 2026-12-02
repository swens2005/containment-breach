# 16. A key for live runs on the owner's computer

As the owner, I want to store my model API key once on my own computer,
so a live run can be started there without me typing the key each time
and without the key ever passing through a chat, a file in this repo or
a log.

## Acceptance criteria

- [x] `scripts\set-api-key.ps1` asks for the key with hidden input and
      stores it as the user environment variable `ANTHROPIC_API_KEY`.
      Nothing is printed, and nothing is written to the repo.
- [x] It refuses an empty value and a value that does not look like a
      key of this vendor, without echoing what was typed.
- [x] `-Remove` deletes the stored key.
- [x] The script says where the key is kept and that the spending
      limit belongs in the vendor's console as well.
- [x] The README of the scripts is the script's own help text; no other
      doc repeats the steps.

## Notes

- The suite's own caps stay as they are: a token limit, a cap per run
  and a cap per month (story 05, story 12). A stored key changes who
  can start a run, not what a run may spend.
- A user environment variable is readable by every program the owner
  runs. That is the trade for not typing it; `-Remove` takes it away.
- Tests and CI still never call a model.
