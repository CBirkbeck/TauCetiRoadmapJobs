# Review of InjectiveMetricSpacesAndTightSpans (pull request #3911 at 1b83c0d)

**Verdict:** accepted

**Summary.** Accepted: no finding. The earlier blocking finding is repaired (the four theorems that were cited from an outside library are now targets 2.1, 2.3, 4.1 and 4.2 with their own routes), every statement was recomputed at its degenerate cases, both sources agree with the text at every locator, and all numerical Checks reproduce. There are two small corrections and one format note, none blocking; three points are left for the human reviewers (outside formalizations and their licences).

## C01 — Scope says the ℝ-tree statement "needs an ℝ-tree predicate on Mathlib metric spaces" and does not say that another open roadmap plans that predicate and the `δ = 0` four-point condition

A reader of Scope ("Not treated here", line 531) and of 4.5 cannot tell that ContinuumRandomTrees, an open roadmap, plans both neighbouring objects: its 1.1 defines `IsRealTree T` on a Mathlib `MetricSpace`, and its 1.3 defines `FourPointCondition T` as `dist x y + dist z w ≤ max (dist x z + dist y w) (dist x w + dist y z)`, which is `IsFourPointHyperbolic 0 T` here after renaming the variables (and proves real trees satisfy it, and the converse for nonempty geodesic spaces). The two predicates are distinct declarations in distinct namespaces, and that roadmap is not earlier in the merge order, so nothing is to be cited as a supplier or removed.

One sentence in Scope would do: that ContinuumRandomTrees 1.1 and 1.3 plan the real-tree predicate and the four-point condition with constant `0` on metric spaces, that `IsFourPointHyperbolic δ` here is the version with a constant on pseudometric spaces and agrees with it at `δ = 0`, and that "complete ℝ-trees are hyperconvex" stays outside this roadmap.

## C02 — `TightSpan.isometry_embed` is `TightSpan.dist_embed` at `f = embed q`, so as a separate `sorry` it asks an implementer for nothing more

In `Suggested.lean` (line 198) the statement closes in one term once `TightSpan.dist_embed` is available; this elaborates at the pins inside the file's namespace:

```lean
example : Isometry (TightSpan.embed (X := X)) :=
  Isometry.of_dist_eq fun q p => (TightSpan.dist_embed _ _).trans (dist_comm _ _)
```

The README's route for 4.1 already says so ("With `f = embed q` it gives …"). If it is kept as the headline form of the embedding, its docstring could say that it is the corollary of `TightSpan.dist_embed`; the statement itself is right and need not move.

## N01 — Two `*Needs:*` lines omit a section their route uses

4.4's route extends `e x ↦ ē x` to `J : E → T` by 2.1, which needs `T` hyperconvex (4.2); 3.1's contractibility uses "the isometry `k` of 2.3" and its `ℓ^∞` lemmas. Neither creates a cycle (4.2 is reached through 4.3; 2.3 precedes 3.1); adding "4.2" to 4.4 and "the embedding `k` of 2.3" to 3.1 would make the lines complete.

## Earlier findings

- R01 of the review at 3274a8d (four theorems used by the routes of 3.1, 4.2, 4.3, 4.4 were provided by nothing): repaired. They are targets now: "Prove that a hyperconvex pseudometric space is injective for pseudometric test spaces of every universe" (2.1), the retract equivalence (2.3), `TightSpan.dist_embed` and `TightSpan.isometry_embed` (4.1), `hyperconvex_tightSpan` (4.2), each with a route from [PMG] and [Lang], at pseudometric generality, and the `*Needs:*` lines of 3.1, 4.2, 4.3, 4.4 point at them.
- C01 (Scope attributed `Λ`-trees to Tau Ceti): repaired; the sentence now ends "needs an ℝ-tree predicate on Mathlib metric spaces".
- N01 (a sentence about the author's shared clones): repaired; the sentence is gone and each outside repository is named with its commit.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 extremal below admissible | empty `X`; two points at distance 1 under `(1,1)`; chain infimum `h` | empty: `f = s`; minimal set `(t, 1−t)`, `t ∈ [0,1]`; `dist x y < h x + h y + 2ε` | true | none |
| 1.2 characterisation | empty `X`; `(1,1)` on two points; equilateral `(½,½,½)`, `(1−x,1+x,1+x)`; 175 integer pseudometrics ≤ 6 | both sides vacuous; `2 > 1+ε`; `½+½ = 1`; `f b + f q ≥ 2 > 1`; criterion, equality form and minimality agree, 0 disagreements | true both ways; lemma needs `c ≥ 0`, case `c < 0` handled | none |
| 2.1 hyperconvex ⇒ injective | `t = ∅`; `b` at distance 0 from `t`; `ℓ^∞` vs Euclidean, centres `(0,0),(2,0),(1,2)`, radii `1,1,3/2` | empty family gives a point; `dist y (g a) ≤ 0`; `(1,½)` at `1,1,3/2`; Euclidean `(1,0)` at `2 > 3/2` | true, every universe `v` | none |
| 2.2 TFAE | empty `Y`; one point; two points; `Option Y` triangle inequalities; `s y = inf (r + dist c y)` | none of (1)–(3); all three; `(½,½)` not a distance function, `B[v,½] ∩ B[w,½] = ∅`; `dist c p = f c ≤ s c ≤ r` | true; universes `{u, max u v}` typecheck | none |
| 2.3 retract ⇔ hyperconvex | empty `Y` with `Z = ULift PUnit`; two points at distance 0; `{0,1} ⊆ [0,1]` | no `ρ : PUnit → ∅`; no left inverse; no continuous surjection onto two points | true; `MetricSpace` needed; `extend_lp_infty` has the form used | N01 |
| 3.1 complete, geodesic, contractible | `ℚ`, truncations of `√2`; circle, radii `π/3`; `ℓ = 0`; `H` at `t = 0` | `|xₙ−xₘ| < 10⁻ⁿ`, intersection `{√2}`; arcs tile, triple intersection empty; curve with all distances 0 satisfies `IsGeodesicSegment`; `dist y (ρ (k y)) = 0` | true | N01 |
| 3.2 fixed point | swap of two points at distance 0; `x ↦ x+1`; family `S ∪ T`; `Z ∩ B[s y, R]`; `R = 0` | no fixed point in both controls; `dist a c ≤ r ≤ r+ρ`; equals `Z` by minimality; one point | true; `diam Yₙ ≤ 2⁻ⁿ D` | none |
| 4.1 metric, `dist f (embed p) = f p`, isometry | empty `X`; triple (step 1/8); `K₂,₂` (step 1/4) | `⨆ ∅ = 0`; 13 points, legs `½`; 41 points, `f p+f q = f x+f y = 2`, distance `max(|a−a'|,|b−b'|)` on all pairs | true | C02 |
| 4.2 Isbell | `σ̄` at `f ≠ ē p` and at `ē p`; points at distance 0; empty `X`; four points `5,7,6,6,9,5` | `σ f + s p > f p − ε`; `2 s p ≥ 0`; `ē p = ē p'` harmless; `0 ≤ σ f`; 71 points, 8 vertices, sides `2, 3`, diagonal `5`, whiskers `1,2,1,2` | true | none |
| 4.3 envelope and rigidity | empty `X`; rhombus in `(ℝ², ℓ^∞)`; `g = L f` | hyperconvex `S` nonempty so `S = univ`; distances `2, 1` match `K₂,₂`; `g x ≤ f x`, so `g = f` | true | none |
| 4.4 uniqueness | two points (segment, reflection); `J ∘ I`; `E` in another universe | reflection swaps endpoints; `dist f g ≤ dist (I f)(I g) ≤ dist f g`; 2.1 is universe-free | true | N01 |
| 4.5 hyperbolicity | empty `X`, `δ = −1`; sums `16,12,10`; rhombus; tree sums `12,12,6`; both branches of the max; `v` on a segment | `0 ≤ −1` false; constant 4 on `X` and on 71 points; 2 and 2 on 41 points; 0 and 0 on 19 points; `f v < δ + ε` | true; `δ ≥ 0` only needed for empty `X` | C01 |
| Conventions: Gromov-product constant | twice the Gromov inequality | `d(x,z)+d(y,w) ≤ max(…) + 2δ'`; [PMG] p. 39 has `+ 2·δ` | `δ = 2δ'` true | none |

- Source locators checked against the text: 35 (18 into [PMG]: Def. 3.2, Ex. 3.3, 3.7, Obs. 3.9, Lemma 3.10, Obs. 3.11, Thm. 3.14, p. 37 ➊, Ex. 3.21, Prop. 3.23, Lemma 3.24, Thm. 3.27, Ex. 3.28, 3.17–3.19, 3.31, semisolutions pp. 78–81; 17 into [Lang]: Prop. 1.3 p. 4 and proof pp. 31–32, pp. 5–7, Props. 2.1–2.3, (3.1), (3.2), Prop. 3.1, 3.2, Thm. 3.3, p. 14, §4, Props. 3.7–3.8). All agree; printed page numbers agree with the files' pages.
- Library declarations opened at the pin (elaborated with `#check`): 26 names, 22 of Mathlib from the supplier contracts and 4 of Tau Ceti, all present with the stated forms and in the stated files; among them `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment` with `dist_source_apply`, `dist_apply_target` (`TauCeti/Topology/MetricSpace/Length.lean`), `TauCeti.kuratowskiEmbedding`, `TauCeti.isometry_kuratowskiEmbedding` (`TauCeti/Topology/MetricSpace/Kuratowski.lean`). The empty space is geodesic for that class, as the Check of 4.5 says. A search of both libraries for hyperconvex, tight span, Katětov, Isbell finds only injective hulls of modules.
- Cross-roadmap citations resolved: CATZeroSpaces (main; its four-point condition is a remark, not a target). No supplier roadmap.
- Dependency check: `depcheck: 48 roadmaps, 231 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the roadmap folder.
- Automatic checks: all passed. Elaboration: `sorry` is the only warning (14). Elaborated types of the 14 theorems and 11 definitions compared with the README: generality equal, no lost binder, universes as stated. One-tactic probe (`rfl`, `simp`, `simp` with the definitions, `infer_instance`) closes none of the 14; `TightSpan.isometry_embed` closes from `TightSpan.dist_embed` in one term (C02).
- Pull request text against the head: title and description agree with it (new roadmap, 14 `sorry` theorems, 11 definitions, sections 1.1–4.5, sources and locators).
- Downstream use: hyperconvex ⇔ injective ⇔ extremal functions are distance functions (Summary; `tfae_hyperconvex`), 4 clauses: `Hyperconvex`, `IsInjectiveMetric.{u, max u v}` → Layer 2 definitions; `IsExtremal` → 1.1; (1)⇒(2) → 2.1; (2)⇒(3)⇒(1) → 2.2 with 1.1, 1.2.
- Downstream use: `T(X)` is the injective envelope, unique over `X` (4.3, 4.4), 5 clauses: `TightSpan`, `embed` → 4.1; isometry → 4.1; hyperconvex → 4.2; minimality and rigidity → 4.3; unique `≃ᵢ` → 4.4. Lang's hyperbolicity (4.5), 3 clauses: `IsFourPointHyperbolic` → 4.5; `TauCeti.IsGeodesicSpace` → pinned; `dist f (embed p) = f p` → 4.1. All in `Suggested.lean`; the probe needed no hypothesis beyond the README's.

Overlap check: read CATZeroSpaces, GromovHausdorffProkhorov, ContinuumRandomTrees; the four-point condition at `δ = 0` on metric spaces and the real-tree predicate are ContinuumRandomTrees 1.3 and 1.1 (owner: ContinuumRandomTrees); the condition with a constant on pseudometric spaces is this roadmap's (C01); nothing else shared (the geodesic class and the Kuratowski embedding are Tau Ceti's).

Source independence: 17 passages compared with 2 sources, none shared (the inequality chains of 4.2 and 4.5 have the sources' letters, which the mathematics forces); largest share PMG, 18 of 35 locators; contents compared with PMG Lecture 3 (A–F) and Lang §§2–3: independent (Layer 3 ↔ PMG A placed after Layers 1–2 ↔ B–C; Layer 2 adds Lang Prop. 2.2; Layer 4 merges PMG D, E with Lang Prop. 1.3; the order 1 → 2 → 4 is forced by the `*Needs:*` lines of 2.2, 4.1 and 4.2).

Research link: Lang (2013) proves 4.5 as Prop. 1.3 and uses it, with the envelope of 4.3–4.4, for injective hulls of hyperbolic groups (his Theorem 1.4); Aronszajn–Panitchpakdi (1956) and Isbell (1964) are Layers 2 and 4. Rests on Lang's text, §1.

## Not verifiable

- Aronszajn–Panitchpakdi (1956) and Isbell (1964): not read; the README cites them only through [PMG] and [Lang].
- Outside formalizations: two files were opened on their public pages (`IsbellHull.lean` of formal-papers and `Hyperconvex.lean` of formal-papers-2020; the declarations the README names are there with the stated shapes). The other repositories and files named in Scope (formal-papers-2019, -2023, -2025, atlas-lean, `AdmissibleHull.lean`, `InjectiveHull.lean`, `GromovHyperbolic.lean`, `FiniteSubset.lean`) and the commit hashes were not opened.
- Ownership against open pull requests was checked by search over the open heads and by reading ContinuumRandomTrees, not by reading each.

## Source issues

- **Misprint** in PMG at semisolution 3.21(b), printed page 80: the source says the extremal functions on the equilateral triple take the values one plus or minus x, with x up to one half; it should be one half plus or minus x; affects nothing.

## For the human reviewers

- Licence: Scope credits six outside Lean repositories that prove parts of 2.1–4.2 in other shapes; `Suggested.lean` shares no name or definition with the two files opened. Agreement of their authors is not recorded.
- Licence: the README states formal-papers is Apache-2.0; the file opened carries no licence header and the repository's licence file was not opened. Scope (line 605) records that atlas-lean's licence restricts machine-learning use; no reuse from it seen.
- Scope: [PMG] is cited as arXiv:2007.09846v9; arXiv lists a published version (SpringerBriefs in Mathematics, 2023), whose numbering was not compared.
