# Review of InjectiveMetricSpacesAndTightSpans (pull request #3911 at 3274a8d)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the routes of 3.1, 4.2, 4.3 and 4.4 rest on four theorems (a hyperconvex space is injective and an absolute retract; the embedding into the tight span is isometric with `dist f (embed p) = f p`; the tight span is hyperconvex) that the roadmap cites from an outside Lean repository and does not plan, so nothing Tau Ceti can import provides them. Every statement that is a target was recomputed and is correct, both sources agree with the text at every sampled locator, and all numerical Checks reproduce. There are one small correction and one format note, neither blocking; two points are left for the human reviewers.

## R01 (P1) — Four theorems that the routes of 3.1, 4.2, 4.3 and 4.4 use are provided by no layer, no supplier roadmap and no pinned library

The README declares, in Layer 2 and 4.1 under "Cited, not targets" and again in Scope, that these are proved in google-deepmind's formal-papers and "therefore not targets": (i) a hyperconvex metric space has `1`-Lipschitz extensions from subsets of pseudometric spaces of every universe; (ii) it has a `1`-Lipschitz left inverse for every isometric embedding; (iii) `embed` is an isometry and `dist f (embed p) = f p`; (iv) `TightSpan X` is hyperconvex. An implementer in Tau Ceti cannot use them: Tau Ceti does not depend on that repository, and the pinned Mathlib and Tau Ceti contain no hyperconvex space, injective metric space or tight span (a search of both for `hyperconvex`, `tight span`, `IsbellHull`, `Katětov` finds only injective hulls of modules). Yet the geodesic and contractible parts of 3.1 use (i) and (ii) (lines 279–285), 4.2 uses (i), (iii), (iv) (lines 412–419), 4.3 uses (i) and (iv) (lines 438–441), 4.4 uses (iii) (line 478), and the Summary's "hyperconvex, injective and an absolute retract together or not at all" needs (i) and (ii). So six of the seven headline targets cannot be proved from what the roadmap plans. Even with that repository at hand the routes would not go through as written: its hull is a structure over functions with an approximate-equality predicate and its hyperconvexity is another predicate, so the transport along `TightSpan X ≃ Metric.IsbellHull X` and the agreement of the two hyperconvexity predicates, described in prose at lines 176–178 and 372–380, are themselves unplanned work. The repository's contributing rules ask a roadmap for mathematics formalised elsewhere to be written so that it can be implemented fresh, with the existing work as a cited source.

The smallest change: make (i)–(iv) targets, keep the paragraph on formal-papers in Scope as prior formalisation, and point the `*Needs:*` lines of 3.1, 4.2, 4.3, 4.4 at the new sections instead of "(PaperLib)". For instance 2.3 "hyperconvex spaces are injective, for test spaces of every universe" with (ii) as its corollary ([Lang, Prop. 2.3, p. 7]; [PMG, Thm. 3.14, (c)⇒(a), pp. 35–36]: one-point extensions through the balls `B[f a, dist a b]`, then Zorn), needing nothing; in 4.1, (iii) from 1.2 ([Lang, (3.2), p. 10]; [PMG, p. 37]); and Isbell's theorem (iv) ([Lang, Prop. 3.1–3.2, pp. 10–12], or [PMG, Prop. 3.23 with Lemma 3.24, pp. 38–39], which needs 2.1's first step, 1.2 and (iii)). All are statable on the definitions already in `Suggested.lean`; this elaborates at the pins when appended inside its namespace:

```lean
theorem Hyperconvex.isInjectiveMetric {Y : Type u} [MetricSpace Y] (hY : Hyperconvex Y) :
    IsInjectiveMetric.{u, v} Y := by sorry
theorem Hyperconvex.isAbsoluteLipschitzRetract {Y : Type u} [MetricSpace Y]
    (hY : Hyperconvex Y) : IsAbsoluteLipschitzRetract.{u, v} Y := by sorry
theorem hyperconvex_tightSpan (X : Type u) [MetricSpace X] : Hyperconvex (TightSpan X) := by sorry
theorem TightSpan.dist_embed {X : Type u} [MetricSpace X] (f : TightSpan X) (p : X) :
    dist f (TightSpan.embed p) = f p := by sorry
theorem TightSpan.isometry_embed {X : Type u} [MetricSpace X] :
    Isometry (TightSpan.embed (X := X)) := by sorry
```

The first and third are the Aronszajn–Panitchpakdi theorem and Isbell's theorem, headline results of the subject, and belong in `Suggested.lean` with the converses already there; the Summary's second paragraph and the module docstring's last sentence then change accordingly.

## C01 — Scope attributes `Λ`-trees to Tau Ceti, and the pinned Tau Ceti has none

In Scope (line 530), "Tau Ceti's `Λ`-trees use a `Λ`-valued metric of their own" sends a reader to an object that is not there: a search of the pinned Tau Ceti for `Λ`-tree, lambda tree, `ℝ`-tree and real tree finds no such declaration. If a roadmap's planned `Λ`-trees are meant, name the roadmap and section; otherwise the sentence can end at "needs an ℝ-tree predicate on Mathlib metric spaces".

## N01 — One sentence of Scope describes the author's workspace

"The shared clones of cslib-frontier, LeanPool, …" (lines 582–584) refers to copies a reader cannot see and reads as a record of a search. Either name the repositories with the commits searched, as is done for the two above it, or drop the sentence.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 extremal below admissible | empty `X`; two points at distance 1 below `(1,1)`; chain infimum | empty: `f = s`; minimal set `(t, 1−t)`, `t ∈ [0,1]`; `h x + h y + 2ε > dist x y` | true | none |
| 1.2 characterisation | empty `X`; `(1,1)` on two points; equilateral `(½,½,½)`, `(1−x,1+x,1+x)`; 175 integer pseudometrics ≤ 6 | both sides vacuous; `2 > 1+ε`; `½+½ = 1`; `f b + f q ≥ 2`; three-point criterion agrees on all 175 | true both directions | none |
| 2.1 injective ⇒ hyperconvex | empty `Y`; two points; `(ℝ², ℓ^∞)` vs Euclidean, centres `(0,0),(2,0),(1,2)`, radii `1,1,3/2` | empty fails both; `(½,½)` not a distance function; `ℓ^∞` point `(1,½)` at `1,1,3/2`; Euclidean `(1,0)` at `2 > 3/2` | true; universes `{u, max u v}` elaborate | none |
| 2.2 retract ⇒ hyperconvex | empty `Y` (`Z = PUnit`); two points at distance 0; `{0,1} ⊆ [0,1]` | no `ρ : PUnit → ∅`; no left inverse; no continuous surjection | true; `MetricSpace` needed | none |
| 3.1 complete, geodesic, contractible | `ℚ` with truncations of `√2`; circle, three points, radii `π/3`; `ℓ = 0` | `|xₙ−xₘ| < 10⁻ⁿ`, intersection `{√2}`; arcs tile, third centre at `π`; constant curve | true given R01's (i), (ii) | R01 |
| 3.2 fixed point | two points at distance 0 with swap; `x ↦ x+1` on `ℝ`; `S∪T` family; `diam Y' ≤ R` | no fixed point in either control; `dist a c ≤ r ≤ r+ρ`; `Z ∩ B[s y, R] = Z` by minimality | true; uses only 3.1's completeness | none |
| 4.1 supremum distance | empty `X`; equilateral triple (step 1/8); `K₂,₂` (step 1/4); generic four points (step 1/2) | `0 = 0`; 13 points, legs `½`; 41 points, all `f p + f q = f x + f y = 2`; 71 points, rectangle `2×3`, whiskers `1,2,1,2` | true | none |
| 4.2 envelope and rigidity | empty `X`; rhombus in `(ℝ², ℓ^∞)`; rigidity chain | `S ≠ ∅ ⇒ S = univ`; distances `2,1` match `K₂,₂`; `g x ≤ f x` | true given R01's (i), (iii), (iv) | R01 |
| 4.3 uniqueness | two points (segment, reflection); `J∘I` | reflection swaps endpoints; `dist f g ≤ dist (I f)(I g) ≤ dist f g` | true given R01's (i), (iv) | R01 |
| 4.4 hyperbolicity | empty `X` with `δ = −1`; four-point space sums `16,12,10`; rhombus; tree sums `12,12,6`; Lang's chain | `0 ≤ −1` fails; constants `4` and `4`; `2`; `0` on 19 points; both branches of the max bounded as stated | true; `δ + ε` is what Lang's proof gives | none (uses (iii)) |
| Conventions: Gromov-product constant | `δ = 2δ'`; [PMG] `+2δ` | four-point form of `(x|z)_w ≥ min − δ'` is `+2δ'`; PMG p. 39 prints `+ 2·δ` | true | none |

- Source locators checked against the text: 21 (Lang: Prop. 1.3 p. 4 and proof pp. 31–32, pp. 5–7, Props. 2.1–2.3, (3.1), (3.2), Prop. 3.1–3.2, Thm. 3.3, p. 14, Props. 3.7–3.8; PMG: Def. 3.2, Ex. 3.3, 3.7, Obs. 3.9, Lemma 3.10, Obs. 3.11, Thm. 3.14, p. 37 ➊, Ex. 3.21, Prop. 3.23, Thm. 3.27, semisolutions pp. 78–81). All agree.
- Library declarations opened at the pin: `TauCeti.IsGeodesicSegment`, `dist_source_apply`, `dist_apply_target`, `TauCeti.IsGeodesicSpace` (`TauCeti/Topology/MetricSpace/Length.lean`), `TauCeti.kuratowskiEmbedding` (`TauCeti/Topology/MetricSpace/Kuratowski.lean`), `LipschitzOnWith.extend_lp_infty`, `zorn_le_nonempty₀`, `contractible_iff_id_nullhomotopic`, `LipschitzWith.of_le_add`, `Metric.gromovProduct`; all as the README says.
- Outside library: `PaperLib/Topology/MetricSpace/IsbellHull.lean` at `73c76b4ba` read; the eight cited declarations exist with the hypotheses the README gives, no `sorry`.
- Cross-roadmap citations resolved: CATZeroSpaces (main) only; its four-point condition is a remark, not a target.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `sorry` is the only warning (10). Elaborated types of all 21 declarations compared with the README: no lost binder, generality equal. One-tactic probe (`rfl`, `simp`, `simp` with the definitions, `infer_instance`, `aesop`, `exact?`) closes none of the 10 theorems.
- Downstream use: hyperconvex ⇔ injective ⇔ absolute retract (Summary), 5 clauses: `Hyperconvex` → Layer 2 definition; `IsInjectiveMetric`, `IsAbsoluteLipschitzRetract` → Layer 2 definitions; ⇐ → 2.1, 2.2; ⇒ → no provider (R01).
- Downstream use: `T(X)` is the injective envelope, unique over `X` (4.2, 4.3), 5 clauses: `TightSpan`, `embed` → 4.1; `Isometry embed` → no provider (R01); `Hyperconvex (TightSpan X)` → no provider (R01); minimality → 4.2; unique isometry → 4.3. Lang's hyperbolicity (4.4), 3 clauses: `IsFourPointHyperbolic` → 4.4; `TauCeti.IsGeodesicSpace` → pinned; `dist f (embed p) = f p` → no provider (R01).

Overlap check: read CATZeroSpaces, GromovHausdorffProkhorov, L1MetricsAndTheCutCone; nothing shared (the geodesic class is Tau Ceti's; L1MetricsAndTheCutCone excludes tree metrics and the four-point condition).

Source independence: 16 passages compared with 2 sources, none shared (the inequality chain of 4.4 has Lang's letters, which the mathematics forces); largest share a tie, PMG and Lang 13 each of 26 locators; contents compared with PMG Lecture 3 (A–F) and Lang §§2–3: independent (Layer 3 ↔ PMG A after Layers 1–2 ↔ B–C, Layer 4 merges PMG D, E with Lang Prop. 1.3; the order 1 → 2 → 4 is forced by the `*Needs:*` lines of 2.1 and 4.1).

Research link: Lang (2013) proves 4.4 and uses it for injective hulls of hyperbolic groups (his Theorem 1.4); Isbell (1964) and Aronszajn–Panitchpakdi (1956) are the envelope and the hyperconvexity characterisation. Rests on Lang's text, §1 and Prop. 1.3.

## Not verifiable

- Aronszajn–Panitchpakdi (1956) and Isbell (1964): not read; the README cites them only through [PMG] and [Lang].
- The licence of formal-papers: the file read carries no header; the repository's licence file was not opened.
- Ownership against open pull requests was checked by search over the open heads, not by reading each.

## Source issues

- **Misprint** in PMG at semisolution 3.21(b), p. 80: the source says the extremal functions on the equilateral triple take the values one plus or minus x, with x up to one half; it should be one half plus or minus x; affects nothing.

## For the human reviewers

- Licence: the README (Scope) records that atlas-lean's licence file restricts machine-learning use; the roadmap cites that repository and reuses none of it that I could see.
- Licence: `Suggested.lean` differs from formal-papers' `IsbellHull.lean` in names, definitions and statements (minimality against approximate equality, a subtype of `X →ᵤ ℝ` against a structure); no adaptation seen. Coordination with its authors, which the contributing rules ask for, is not recorded.
