Triage (claude) of REPORT-StableRegularity~1 at 302b900
Verdict: rejected

## Evidence

**What the roadmap asserts.** The anchor is the second check of §2.1 (Layer 2) of
`TauCetiRoadmap/StableRegularity/README.md`; the report also names the third check
(`K_{3,3}`). `README.md` is unchanged between the commit the reporter read (`ce63b9147a02`) and
main (`302b900`): the diff of the folder touches only `PROGRESS.md`, `STATUS.md` and
`metadata.toml`.

The README's Conventions section, which governs every later statement, has the bullet
"**Tolerances.** `ε, δ, η, γ, u` are reals in `(0, 1/2)`", with the only stated exception being
§§4.1–4.2 (`η` any real, `γ` any positive real). The checks of §2.1 are not in that exception. So
"for every `ε`" in the anchor and in the `K_{3,3}` check quantifies over `ε ∈ (0, 1/2)`; the
roadmap does not assert anything for `ε ≤ 0`. The hypothesis `0 < ε` that the report offers as a
correction is already part of the statement as written.

**The statement is true as written** (checked by hand against the definitions in
`TauCetiRoadmap/StableRegularity/Suggested.lean`: `disagree`, `IsGood`, `IsUniformPair`,
`IsExcellent`).

- Singleton good: for `P = {a}` and any vertex `b`, take `v = decide (G.Adj a b)`. Then
  `disagree G {a} b v = ∅`, and `0 < ε · 1` since `ε > 0`.
- Singleton excellent: let `B` be `ε`-good. Goodness of `B` applied to the vertex `a` gives a
  vote `σ` of `a` on `B`. With this `σ` the set of elements of `{a}` failing to have vote `σ` on
  `B` is empty, and `0 < ε · 1`. So `IsUniformPair G ε {a} B` holds, for every good `B`.
- `K_{3,3}` with parts `X, Y`: a vertex of `X` is adjacent to no element of `X`, so vote `false`
  has empty disagreement; a vertex of `Y` is adjacent to all of `X`, so vote `true` has empty
  disagreement; `0 < 3ε`. Every vertex is in `X` or `Y`.

Each argument uses only `0 < ε`, which the convention supplies.

**What is taken from the reporter.** Their observation that the claims fail for `ε ≤ 0` when a
vertex exists is correct mathematics (the left side of the vote inequality is `≥ 0`, the right
side `≤ 0`), but it concerns a range of `ε` that the roadmap's convention excludes. That the
formalised lemmas (`isGood_singleton`, `isExcellent_singleton`, as named in the report; not read
here, since nothing rests on them) carry `0 < ε` as an explicit hypothesis is the expected Lean
rendering of the convention, not a divergence from the roadmap. `Suggested.lean` pins no
statement of these checks, so there is no pinned statement to be unprovable; the pinned theorems
that involve a tolerance needing positivity state `0 < ε` or `0 < δ` explicitly.

No correction is required. (A reader could be spared the lookup by writing "for every `ε > 0`" in
the two checks, but that is an optional clarification of a statement that is right under the
README's own conventions.)
