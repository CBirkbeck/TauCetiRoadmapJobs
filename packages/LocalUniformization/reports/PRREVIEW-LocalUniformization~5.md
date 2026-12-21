# Review of LocalUniformization (pull request #7690 at dfe5efa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 94 changed lines since `18fd259`. The two added supplier sections, §0.5 and §2.6, were checked clause by clause. Every statement, every route step and every Check holds when computed on examples, including the degenerate and non-separated ones. Both sections are stated in general form, none of their content is already in Mathlib, Tau Ceti or another roadmap, and nothing on main is removed or renumbered. Accepted with one small correction (the downstream consumers do not name the roadmap the sections were added for) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The downstream consumers do not name the roadmap that §§0.5 and 2.6 were added for, so a reader cannot tell what these two sections serve.

No other section of this roadmap cites §0.5 or §2.6, and neither carries a source line. Their only user is ResolutionInPositiveCharacteristic, whose §§3.3, 5.5, 5.6, 6.1–6.3 and 7.1 cite them. The list under `## Downstream consumers` (lines 1370–1384) does not mention them. One entry in that list's form would fix this, for example: "Resolution in positive characteristic by a single blow-up (ResolutionInPositiveCharacteristic) reads an integral separated scheme inside its function field through the centres of local subrings (§0.5) and the points of a blow-up (§2.6)."

## N01 — §0.5 writes the local ring of a scheme as `𝒪_{X,x}`, but the rest of the README writes `O_{X,x}` (17 times, for example in §§3.2 and 3.4). Using one spelling would let a search find both.

## N02 — Untouched text: README §1.2 could record that `α ↦ val_{y,α}(f)` is continuous on `ℝ_{≥0}^d`.

Carried over from earlier reviews. Jonsson–Mustaţă, Proposition 3.1, states this. It also follows from the formula of §1.2, since the function is a minimum of finitely many linear functions of `α`. This is for a separate pull request and does not block this one.

## Earlier findings

The previous review of this folder had no finding. It was a review of the pull request that last revised the folder, which is now on main.

- Its C01 (that pull request's description listed a supplier as still open) is about another pull request's text and does not apply here.
- Its N01 (continuity in §1.2) has not been taken up. It lies in untouched text that this change does not affect, and is N02 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.5 preamble: centres of `V` correspond to points `x` with `𝒪_{X,x} ≤ V`, one centre per point | `X = Spec k[t]`, `V = k[t]_{(t)}`; the map `t ↦ t²` | point `(t)` gives the inclusion `k[t] ⊆ V`, a centre; `t ↦ t²` restricts on `Spec K` to `t ↦ t²` and not to `fromSpecStalk`, so it is not a centre | holds (with the strict `IsCentre`) | none |
| §0.5 (a) | `X = 𝔸²`, `T` the order valuation ring at the origin; `T = K` | `m_T ∩ k[x,y] = (x,y)` and `k[x,y]_{(x,y)} ≤ T`; for `T = K` the prime is `0`, the generic point | holds | none |
| §0.5 (b) | `ℙ¹` and `T = k[x]_{(x)}`; the doubled line; `T = K` | on `ℙ¹`: `x⁻¹ ∉ T` and `K ⊄ T`, so `0` is the only centre; doubled line: both origins have stalk `k[x]_{(x)}`; `T = K`: only the generic point | holds; separatedness needed | none |
| §0.5 (c), last clause | doubled line, `U` = first chart, `x` = second origin; `ℙ¹`, `U = Spec k[x]`, `x = ∞` | doubled line: `k[x] ⊆ k[x]_{(x)}` but `x ∉ U`; `ℙ¹`: `x ∉ k[x⁻¹]_{(x⁻¹)}`, so the hypothesis fails at `∞` | holds | none |
| §2.6 route (0) | `A = k[x,y]`, `M = (x,y)`, `R₀ = k[x,y/x]_{(x,y/x)}`, `n = 2` | `R₀M = xR₀` with `x ∈ M`; `R₀M² = x²R₀`; `x² = x·x` gives `m₁n₁′ = 1`, a unit, so `R₀M = xR₀` | holds | none |
| §2.6 (a), (b) | same `A`, `M`; `V`, the order valuation ring of `R₀` | the charts are `k[x,y/x]` and `k[x/y,y]`; `VM = xV`, but `R₀ ≤ V` with `R₀ ≠ V` (dimensions 2 and 1), so `V` is not a point | holds | none |
| §2.6 (c) | charts of `M²` at `x²` and at `xy` | `A[M²/x²] = k[x,y/x]`; `A[M²/xy] = k[x,y/x,x/y]`, the localization of `k[x,y/x]` at `y/x`; same points as for `M` | holds | none |
| §2.6 (d) | `M = (x,y)`; `A = k[x]`, `M = K` | the chart `k[x,y/x]` is of finite type; `K` is not finitely generated over `A`, and its chart `K` is not of finite type over `k`, so the hypothesis is needed | holds | none |
| §2.6 (e) | `S = V₀`, the order valuation ring of `k[x,y]_{(x,y)}`, with `M = (x,y)` | `V₀M = xV₀`; `m_{V₀} ∩ k[x,y/x] = (x)`; `k[x,y/x]_{(x)} = V₀`, dominated by `S` | holds | none |
| §2.6 (f) and its Checks | `R = k[x,y]_{(x)}`; `M = A + A·(y/x)` with `R₀` | `y` is a unit and `R = A_{(x)}`; for the second, `m_{R₀} ∩ A = (x,y)` and `y/x ∉ A_{(x,y)}`, so `M ⊆ A` is needed | holds | none |
| §2.6, degenerate cases | `M = A`; `A = K`; `M = A·g` | `M = A`: the points are the `A_𝔭`, the chart is `A`; `A = K`: the only point is `K`; principal `M`: the chart is `A` | holds | none |
| §2.6, direction of minimality (Check 2) | the reversed condition | valuation rings are maximal for domination (Mathlib `ValuationSubring.isMax_toLocalSubring`), so the reversed condition admits `V` and rejects `R₀` | Check true | none |
| §2.6: "by (b), the local blow-ups of §2.1 along an ideal are blow-up points" | `R = k[x,y]_{(x,y)}`, `I = m`, the order valuation | the local blow-up `k[x,y/x]_{(x)}` is a localization of the chart `R[I/x]` at a prime | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 | no other roadmap (§0.1; Mathlib `AlgebraicGeometry.Scheme.functionField`, `LocalSubring`, `AlgebraicGeometry.ext_of_isDominant_of_isSeparated`) | all at the pin | yes | the separatedness lemma takes a reduced source, a separated `s : Y ⟶ Z` and a dominant `ι`, as the route of (b) uses it |
| §2.6 | no other roadmap (§2.1; Mathlib `LocalSubring`, `Algebra.adjoin`, `Algebra.EssFiniteType`, `IsLocalization.AtPrime`) | all at the pin | yes | §2.1 is used only by the sentence on local blow-ups |

- Scope of the additions: both sections are standard facts in general form. The local rings of a blow-up are the localizations of its affine charts (HS06 Definition 5.6.2, printed p. 114; stacks, Divisors Lemma 33.2, Tag 0804). The blow-up is an isomorphism off the centre (Lemma 33.4, Tag 02OS) and has a universal property (Lemma 33.5, Tag 0806). Neither section cites the pull request author's own material.
- Placement and numbering: §0.5 comes after §0.4 and §2.6 after §2.5, each before its layer's Examples. The diff has 94 insertions and no deletions. The README at the merge base mentions neither id.
- Library declarations opened at the pin (6), in Mathlib's `AlgebraicGeometry/Morphisms/Separated.lean`, `AlgebraicGeometry/FunctionField.lean`, `RingTheory/LocalRing/LocalSubring.lean`, `RingTheory/EssentialFiniteness.lean` and `RingTheory/Localization/AtPrime/Basic.lean`. Searched Tau Ceti for both statements: neither is in `RingTheory/Valuation/LocalSubring.lean`, `RingTheory/Valuation/ZariskiRiemann.lean` or the blow-up chart files.
- Duplication: searched the roadmaps on main and at the open heads for blow-up points, local rings of blow-ups, charts `R[I/a]` and centres of local rings. Hits: IntegralClosureOfIdealsAndReductionsPartII uses `R[I/r]` in routes only; DeformationAndDerivedPatchingAlgebraPartII has chart modules, not points; AdicSpacesPartII and AdicEtaleGeometry treat centres on adic spaces. None states either section.
- Dependency check: `depcheck: 70 roadmaps, 258 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD block)`. The worker's run passed every check. This review's own rerun was not told the pull request's folders, so it reported only the new consumer folder as outside the folder; that folder belongs to this pull request.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 warnings, all `sorry`, and no error. The file is unchanged since the merge base. As a probe, §2.6's definition and its (b) and (e) were stated against Mathlib in a scratch file; they elaborate with two `sorry` warnings.
- Description: its sentence on supplier additions is true for this folder (only the README changes: two new sections at the ends of Layers 0 and 2). No file outside the pull request's five folders changes.
- Filed text: none found.

Overlap check: read NormalizedLinksAndModelFunctions (its §2.6, the map from the Zariski–Riemann space), AdicCoefficientsAndComparisonsPartII (Layer PA.1, valuative points and Riemann–Zariski spaces), WeakFactorizationOfBirationalMaps and DefectOfValuedFields; nothing shared. None of them states centres of local subrings or the points of a blow-up inside a field. No other open pull request adds an id to this roadmap.

Downstream use: ResolutionInPositiveCharacteristic §6.1, 3 clauses on centres. A local localisation of `A_i ∨ A_j` has a centre in `U_i` and one in `U_j` → §0.5 (a); the two agree on separated `X` → §0.5 (b); `O_x` is a localisation of `A_i` → §0.5 (c).

Downstream use: ResolutionInPositiveCharacteristic §6.3, 3 clauses. Blow-up point → §2.6 definition; points off the centre → §2.6 (b); the point `y` is unique on separated `Y` → §0.5 (b).

Source independence: changed passages only. 12 passages of §§0.5 and 2.6 (statements, definitions, routes, Checks) compared with 2 sources (stacks, Divisors Lemmas 33.2, 33.4, 33.5; HS06 §5.6); no wording shared. The change adds no locator, so the largest share stays with KK05, as in the previous review. Contents were not compared again: no layer was added, removed or reordered.

Research link: Layers 5 and 7 state Knaf–Kuhlmann (2005), Cutkosky (2022) and the height-one reductions of Novacoski–Spivakovsky (2014) and Temkin (2024), which are current approaches to local uniformization in positive characteristic. The added §§0.5 and 2.6 serve a resolution roadmap in positive characteristic. Rests on the README and on KK05, NS14 and T24.

Scope: mainstream mathematics — the roadmap on main states Knaf–Kuhlmann (Ann. Sci. ÉNS 38, 2005, verified on the article's first page) and Huneke–Swanson (Cambridge University Press, LMS LNS 336, 2006, title page); added §§0.5, 2.6 are standard facts on centres and blow-up charts (HS06 Definition 5.6.2; stacks Tags 0804, 0806).

## Not verifiable

- The description's sentence on AI assistance (the number of review and red-team rounds): not checked.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
