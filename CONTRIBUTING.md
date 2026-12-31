# Contributing

Issues are the most useful contribution: a definition that is not the right one, a statement that is weaker than it looks, a result that Mathlib already has.

Rules for Lean files:

- Mathlib's definitions wherever they exist; Mathlib's naming, docstrings and generality.
- No `sorry`, no new `axiom`, no `native_decide`. If a theorem needs something that is not proved, that is an explicit hypothesis, named in the docstring.
- Every definition comes with lemmas that show it is the right one: a comparison with Mathlib, or an example with a value that is not zero.
- A theorem that nothing else in the library uses needs an example that satisfies all its hypotheses.
- Lines of at most 100 characters, no warnings, no `import Mathlib`.
- A new file is added to `Geomlib.lean`, and its main theorems to `THEOREMS.md`.

Options are set in `lakefile.toml`. Check a single file with `lake lean <file>`; `lake env lean` does not apply them.
