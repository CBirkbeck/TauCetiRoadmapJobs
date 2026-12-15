# FIX-PKG-CoarseGeometryOfGroupsDictionary~3: repair of REV-PKG-CoarseGeometryOfGroupsDictionary~2

One review with two findings (F01, F02). It lists no small corrections and no format notes. Both
findings are right and both are applied. The review's text calls them "R01" and "R02" in its
summary and tables; these are the same two findings.

## F01 (P2) — applied

2.2, the bullet on geometric actions: "With the discrete topology on `G` this is also Mathlib's
`ProperSMul` (…)" → "If `X` is moreover Hausdorff (a metric space), then with the discrete topology
on `G` proper discontinuity is also Mathlib's `ProperSMul` (…, which asks for a Hausdorff `X` with
`X × X` compactly coherent; here `X × X` is metrisable, hence compactly coherent)". Added a 2.2
Check for the counterexample (two points at distance `0`) and listed that space under 2.2 Examples.

Evidence that the finding is right:

- At the Mathlib pin, `properlyDiscontinuousSMul_iff_properSMul`
  (`Mathlib/Topology/Algebra/ProperAction/CompactlyGenerated.lean`, line 95) takes `[T2Space X]`
  and `[CompactlyCoherentSpace (X × X)]` from the section's variables (line 39–40). I wrote a
  scratch probe with `[Group G] [TopologicalSpace G] [DiscreteTopology G] [IsIsometricSMul G X]
  [ProperSpace X]`. With `[MetricSpace X]` the lemma elaborates (instance search finds compact
  coherence for `X × X`). With `[PseudoMetricSpace X]` it fails: "failed to synthesize instance
  `T2Space X`".
- The statement is false as well as unproved. Take the trivial group acting on `X = {a, b}` with
  `d(a, b) = 0`. The action is geometric and properly discontinuous. The image of
  `(g, x) ↦ (g·x, x)` is the diagonal `{(a, a), (b, b)}`, which is not closed in the indiscrete
  square. A proper map is closed, so the action is not `ProperSMul`. Here `X × X` is finite, hence
  compactly coherent, so the Check pins down the Hausdorff hypothesis alone.
- `isGeometricAction_iff` does not mention `ProperSMul`. Its README statement and Lean statement are
  unchanged.

Pattern: I checked every other library-lemma claim in the README against the hypotheses of its
section. `isOpenMap_quotient_mk'_mul` (2.1) needs `ContinuousConstSMul`, and the bullet assumes
an action by homeomorphisms. `Topology.RelCWComplex.isCompact_closedCell` (2.1) needs no
separation axiom at the pin (`Mathlib/Topology/CWComplex/Classical/Basic.lean`, line 341).
`SimpleGraph.nonempty_ends_of_infinite` (1.5) already lists its hypotheses. The bullet on
`TopologicalSpace.nhds_mkOfNhds` (3.2) is a statement this roadmap proves, not a library use. No
other case found.

## F02 (P2) — applied

Deleted `stabilizerCompl` from `Suggested.lean`. `IsParabolicPoint` now reads
`ProperlyDiscontinuousSMul (MulAction.stabilizer G p) (SubMulAction.ofStabilizer G p)` and imports
`Mathlib.GroupTheory.GroupAction.SubMulAction.OfStabilizer`. In README 5.3, "this action is
`stabilizerCompl G p`" → "this action is Mathlib's `SubMulAction.ofStabilizer G p`". The *Needs:*
line, the Layer 5 Dependencies, Scope ("Stated elsewhere") and the Mathlib contract now name it.

Evidence that the finding is right: at the pin,
`Mathlib/GroupTheory/GroupAction/SubMulAction/OfStabilizer.lean`, line 54, defines
`SubMulAction.ofStabilizer (G) (a : α) : SubMulAction (stabilizer G a) α` with `carrier := {a}ᶜ`.
In a scratch copy of the old definition, `example : stabilizerCompl G p = SubMulAction.ofStabilizer
G p := rfl` elaborates. The new `IsParabolicPoint` is therefore definitionally the old one. Its
statement, `IsParabolicPoint.not_isLoxodromic` and every Check of 5.3 and 5.4 are unchanged.

The reviewer notes that the library's conjugation maps carry the invariance argument of 5.3. At
the pin, `SubMulAction.ofStabilizer.conjMap (hg : b = g • a)` (line 111) is the map `x ↦ g • x`
from the complement of `a` to the complement of `b`. It is equivariant along
`MulAction.stabilizerEquivStabilizer hg`, which is conjugation by `g`, and it is bijective
(`conjMap_bijective`, line 157). So the 5.3 route now adds one sentence: "As an equivariant
bijection this map is Mathlib's `SubMulAction.ofStabilizer.conjMap`". The Mathlib contract also
lists `conjMap`.

Pattern: I grepped the pinned Mathlib and Tau Ceti for the objects of the other 14 definitions
(cocompact, cobounded, metrically proper, geometric and convergence actions, loxodromic and
parabolic points, distinct triples, collapsing sets, limit sets, Gromov and Rips hyperbolicity,
quasiconvexity). No other match. `distinctTriples` stays, for the reviewer's reason: Mathlib's
`Fin 3 ↪ Y` carries no topology.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 new `ProperSMul` sentence (metric `X`) | Lean probe; infinite group on a point; trivial group on a point | probe elaborates on `MetricSpace`. Point, infinite `G`: properly discontinuous fails (`K = L = {pt}` meets every `g`); `ProperSMul` fails (the preimage of `{(pt, pt)}` is infinite discrete `G`). Point, trivial `G`: both hold | both sides agree | new text |
| 2.2 new `ProperSMul` sentence (pseudometric `X`) | Lean probe; two points at distance `0`, trivial `G` | probe fails on `T2Space X`; diagonal `{(a,a),(b,b)}` not closed in the indiscrete `X × X`, so not proper | Hausdorff clause needed | new Check |
| 2.2 new Check | the same space | proper (balls are all of `X`, finite); isometric; metrically proper (`G` finite); cobounded (`B = X`); nonempty, so geometric; `X × X` finite, so compactly coherent | Check true; isolates the `T2Space` hypothesis | added |
| 2.2 `isGeometricAction_iff` | unchanged; elaborated type re-read | binders `ProperSpace`, `Nonempty`, `IsIsometricSMul` present | unchanged | none |
| 5.3 `IsParabolicPoint` through `SubMulAction.ofStabilizer` | `rfl` against the old definition; `ℤ` on `OnePoint ℝ` at `∞`; dilations at `0` | `rfl` elaborates. `∞`: stabiliser `ℤ` infinite, acting on `ℝ`; `(K + n) ∩ L ≠ ∅` forces `|n| ≤ diam(K ∪ L)`, so finitely many `n`. `0`: the stabiliser contains `x ↦ 2x`, whose powers all fix `∞`, so it is not properly discontinuous | same object; Checks unchanged | none |
| 5.3 route sentence on `conjMap` | the map from the complement of `p` to the complement of `gp`, `hg : g • p = g • p` | `conjMap_apply`: `x ↦ g • x`; equivariant along conjugation by `g`; `conjMap_bijective` | true | added sentence |
| 5.3 `IsParabolicPoint.not_isLoxodromic` | loxodromic `g` with fixed points `p, q` | powers `gⁿ` are distinct (`orderOf g = 0`), all in `G_p`, all send `{q}` to `{q}`: infinitely many | unchanged and true | none |

## Checks run

- `lake env lean packages/CoarseGeometryOfGroupsDictionary/Suggested.lean` from the content
  repository: exit 0. The only output is 10 warnings "declaration uses `sorry`", on the 10 headline
  theorems. The Tau Ceti module `TauCeti.Topology.MetricSpace.Length` already had its object file.
- `#check @name` for all 24 declarations (25 before; `stabilizerCompl` deleted), in a scratch copy of
  the file. I compared each elaborated type with the earlier signatures and the README statements.
  Every binder is kept, including `ProperSpace`, `Nonempty` and `IsIsometricSMul` (2.2), `0 ≤ δ` and
  `IsGeodesicSpace` (3.3), `Finite ι` (1.4), and `CompactSpace`, `T2Space` and
  `ContinuousConstSMul` (5.1). `IsParabolicPoint` keeps the type
  `(G : Type u_1) → {Y : Type u_2} → [Group G] → [MulAction G Y] → [TopologicalSpace Y] → Y → Prop`.
  Nothing else changed.
- The dependency check (`gate --depcheck … --movable`) printed exactly:

      depcheck: 27 roadmaps, 112 edges, 0 problem(s)

  There is no UPWARD or CYCLE line. The review saw 26 roadmaps and 109 edges. My edits add no
  roadmap citation (only Mathlib names), so the difference comes from main having moved since then.
- Package gate on a scratch copy (`gate . CoarseGeometryOfGroupsDictionary --base HEAD~1`):
  `set_option=0 blob=0 latex=0 … statement-hygiene=0 … readme-ids-missing=0 … depcheck=0 gaps=0 …
  OK`.

## For the maintainer

- `stabilizerCompl` is gone from the package. No roadmap on main or at an open head cites it: the
  package is not yet on main and the name appears only in this package.
- `additions.json` stays `{"additions": []}`. `plan.json`, `sources.toml` and `metadata.toml` are
  unchanged. No source was fetched; both findings were settled against the pinned Mathlib.
- Ownership against open pull requests: neither repair adds a construction another roadmap could
  own. Both replace this roadmap's text by Mathlib names. The review's search over the open heads
  stands.
- I found no suspicious instruction in the review text.
