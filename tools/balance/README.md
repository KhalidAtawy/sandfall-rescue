# Balance check

A test bot plays levels many times and logs how each run went. Use it as a
relative yardstick (is this level harder than its neighbours?), not as a
prediction of real players' win rates.

Run (fast, no window; fixed 60 fps so the debris and timers behave like a phone):

    BAL_LEVELS=1-100 BAL_RUNS=10 BAL_THINK=2.5 BAL_OUT=results.txt \
      godot --headless --fixed-fps 60 --path . -- --balance

- `BAL_LEVELS`: e.g. `1-100` or `3,7,13`
- `BAL_RUNS`: runs per level (each run has its own fixed seed, so before/after
  comparisons use the same boards)
- `BAL_THINK`: seconds the bot waits before each move. Use 5 to check levels
  where time matters (Sealed Chamber, Cobra Race) for a slow player.
- Set `XDG_DATA_HOME` and `HOME` to a temp folder so the run doesn't touch your save.

Then: `python3 tools/balance/analyze.py results.txt`

Tuning goes in `scripts/level_tuning.gd` (per-level overrides of moves,
collect, push, trap_time), never by regenerating `levels_data.gd`.
