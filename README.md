# Erdős Problem 55: the sharp order r (log N)^2 for Ramsey r-complete sets

**Label: unconditional classical formalization (port) — not novel mathematics,
not statement-only, not conditional, not a reduction.**

A set A of positive integers is Ramsey r-complete if, for every r-colouring of A, every large enough integer is a sum of distinct elements of A of one colour. Conlon, Fox and Pham proved that the least possible counting function of such a set has order r (log N)^2, uniformly in r >= 2. This project contains a Lean proof of both the upper and the lower bound. The Lean proof is Boris Alexeev's formalisation from his lean-proofs repository, ported without mathematical change to a current Lean and Mathlib.

## Scope

Formalized, as Erdos55.erdos_55: an absolute C > 0 such that for every r >= 2 some Ramsey r-complete set of positive integers has at most C r (log N)^2 elements up to N for all large N; and an absolute c > 0 such that no set with at most c r (log N)^2 elements up to N for all large N is Ramsey r-complete.

The registered theorem is `Erdos55.erdos_55` (see `comparator.json`).
`Challenge.lean` is the statement and its definitions verbatim from Boris
Alexeev's [plby/lean-proofs](https://github.com/plby/lean-proofs) formalisation
at commit `8822f7ddef30fadbd92e1c6ab4ed897af356af5e`, with the proof replaced
by `sorry` as the Palomar comparator layout requires; `Solution/` is the port
of that proof to Lean/Mathlib `v4.35.0-rc2`, with every build change listed in
`PORT-CHANGES.md`. No statement and no definition was changed in the port.

Note: `google-deepmind/formal-conjectures` has no
`FormalConjectures/ErdosProblems/55.lean` file (checked against upstream
`main`, December 2026), so there is no formal-conjectures statement to
byte-match; the statement here is Alexeev's, for
[Erdős Problem 55](https://www.erdosproblems.com/55).

Attribution and provenance are recorded in `formalization.yaml`: the Lean
proof is Boris Alexeev's (AI-generated, as recorded there), the underlying
mathematics is the cited literature result, and this repository is only the
port and packaging. License: Apache-2.0 (see `LICENSE`).

## Verify

```bash
python3 scripts/check-lean-sources.py
lake exe cache get
lake build Solution
```

CI (`.github/workflows/ci.yml`) builds `Solution` and audits
`#print axioms Erdos55.erdos_55`, requiring only the standard axioms
`propext`, `Classical.choice`, `Quot.sound` and no `sorry`.
