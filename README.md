# mini-setup — Agent Native Summer Camp control machine

One-time setup for the Mac mini (run in YOUR everyday admin account).
The Hermes agent gets its own separate, locked-down account later.

## Run these 3 lines on the mini
```
git clone https://github.com/wihalullc-stack/mini-setup.git
cd mini-setup
bash setup.sh
```

Steps that need your password or a login are marked `[YOU]`.
The script is safe to re-run — it skips anything already done.

## What it does NOT do
It does not bring your personal blueprints (Build Ledger skill, usage
tracking, commands, hooks, global CLAUDE.md) or your `~/.claude/memory`.
Those come over by **AirDrop** from your other Mac — never GitHub.
