# Review of LocalUniformization (pull request #7690 at dfe5efa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 94 changed lines since `18fd259`. The head is the one the previous review read, so the two added supplier sections, §0.5 (centres of local subrings on integral schemes) and §2.6 (points of the blow-up of a submodule of a field), were recomputed independently: every statement, every step of both routes and every Check holds, on the standard and the degenerate instances, and the non-separated and `M ⊄ A` counterexamples do what the Checks say. Neither section is stated in Mathlib, Tau Ceti or another roadmap, nothing on main is removed or renumbered, and the dependency check, the section check and the elaboration are clean. Accepted with one small correction (the downstream consumers still do not name the roadmap the two sections serve) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The downstream consumers do not name the roadmap that §§0.5 and 2.6 were added for, so a reader cannot tell what these two sections serve.

No other section of this roadmap cites §0.5 or §2.6 and neither has a source line; their only user is ResolutionInPositiveCharacteristic, whose §§3.3, 5.5, 5.6, 6.1–6.3 and 7.1 cite them. The list under `## Downstream consumers` (README lines 1370–1384) is unchanged by this pull request and does not mention them. One entry in the list's own form would do, for example: "Resolution in positive characteristic by a single blow-up (ResolutionInPositiveCharacteristic) reads an integral separated scheme inside its function field through the centres of local subrings (§0.5) and the points of a blow-up (§2.6)."

## N01 — §0.5 writes the local ring as `𝒪_{X,x}` (11 times) where the rest of the README writes `O_{X,x}` (17 times, for example in §§3.2 and 3.4); one spelling would let a search find both.

## N02 — Untouched text: README §1.2 could record that `α ↦ val_{y,α}(f)` is continuous on `ℝ_{≥0}^d`.

Carried from the earlier reviews (Jonsson–Mustaţă, Proposition 3.1; it also follows from the formula of §1.2, a minimum of finitely many linear functions of `α`). For a separate pull request; it does not block.

## Earlier findings

The previous review, of this same head, had no finding. Its C01 (downstream consumers) is not repaired, the head being unchanged: it is C01 above. Its N01 (spelling of the local ring) and N02 (continuity in §1.2, untouched text) stand as N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.5 preamble: centres of `V` ↔ points `x` with `𝒪_{X,x} ≤ V`, one centre per point | `X = Spec k[t]`, `V = k[t]_{(t)}`; `V = K` | closed point `(t)`: the local map `k[t]_{(t)} → V` over `K` is the inclusion, the only one; `V = K`: only the generic point, stalk `K ≤ K` | holds | none |
| §0.5 (a) | `X = 𝔸²`, `T` the order valuation ring at `0`; `T = K`; `T = k[x,y]_{(x)}` | `m_T ∩ k[x,y]` = `(x,y)`, `0`, `(x)`; localizations `k[x,y]_{(x,y)}`, `K`, `T`, each dominated by `T` (elements outside the prime are units of `T`) | holds | none |
| §0.5 (b) | `ℙ¹`, `T = k[x]_{(x)}`; doubled line; `T` with `Frac T ≠ K` (`T = k ⊂ k(x)`) | `ℙ¹`: `x⁻¹ ∉ T`, `K ⊄ T`, one centre; doubled line: two origins, both stalks `k[x]_{(x)}`; `T = k`: `T → K` injective so `Spec K → Spec T` dominant, route still applies | holds; separatedness needed | none |
| §0.5 (c) | `A = k[x]`, primes `0`, `(x)`, `(x−1)`; doubled line, second origin; `ℙ¹`, `x = ∞` | `A_𝔭 = A_𝔮` gives `𝔭 = 𝔭A_𝔭 ∩ A = 𝔮`, injective; doubled line: `k[x] ⊆ k[x]_{(x)}`, origin ∉ `U`; `ℙ¹`: `x ∉ k[x⁻¹]_{(x⁻¹)}`, hypothesis fails | holds | none |
| §2.6 route (0), first half | `R₀ = k[x,y/x]_{(x,y/x)}`, `M = (x,y)` | `R₀M = xR₀`; `x = 1·x + 0·y`, `u₁ = 1` a unit, generator `x ∈ M` | holds | none |
| §2.6 route (0), powers | same, `n = 2`, `R₀M² = x²R₀` | `m₁ = x`, `n₁′ = x⁻²·x = x⁻¹`, so `m₁n₁′ = 1`, a unit; `m = x·(m·x⁻¹)`, `m x⁻¹ ∈ R₀` for `m = x, y` | holds | none |
| §2.6 (a), (b) | `A = k[x,y]`, `M = (x,y)`; `V` = order valuation ring of `R₀` | charts `k[x,y/x]`, `k[x/y,y]`; `VM = xV`, `R₀ ≤ V`, `V ⊄ R₀` (dim 1 vs 2), so `V` fails minimality and `R₀` passes by (b) | holds | none |
| §2.6 (b), unit step | `S ≤ R`, `g/h ∈ S`, `h/g ∈ R` | `g/h` a unit of `R`; were it in `m_S = m_R ∩ S` it would lie in `m_R`; so `h/g ∈ S` and `M/g = (M/h)(h/g) ⊆ S` | holds | none |
| §2.6 (c) | `M²` at `x²` and at `xy` | `A[M²/x²] = k[x,y,y/x,y²/x²] = k[x,y/x]`; `A[M²/xy] = k[x,y/x,x/y]`, a localization of `k[x,y/x]` | holds | none |
| §2.6 (d) | `M = (x,y)`; `A = k[x]`, `M = K` | `A[M/x] = A[y/x]` finite type; `M = K` not finitely generated, chart `K` not of finite type over `k` | holds; hypothesis needed | none |
| §2.6 (e) | `S` = order valuation ring of `k[x,y]_{(x,y)}` | `SM = xS`; `m_S ∩ k[x,y/x] = (x)`; `k[x,y/x]_{(x)} = S`, a blow-up point dominated by `S` | holds | none |
| §2.6 (f) and Checks 4, 5 | `R = k[x,y]_{(x)}`; `M = A + A·(y/x)` with `R₀` | `R = k[x/y,y]_{(x/y)}`, `y` a unit, `R = A_{(x)}`; second: `R₀M = R₀`, `m_{R₀} ∩ A = (x,y)`, `y/x ∉ A_{(x,y)}` | holds; `M ⊆ A` needed | none |
| §2.6 Check 2, reversed condition | `R₀` and `V` | reversed test on `R₀`: `S = V` dominates, `V ⊄ R₀`, rejected; on `V`: only `V` dominates `V` (valuation rings are maximal), admitted | Check true | none |
| §2.6 degenerate cases | `M = A`; `A = K`; `M = A·g` | chart `A`, points the `A_𝔭`; only point `K`; chart `A[A·g/g] = A` | holds | none |
| §2.6 "by (b), the local blow-ups of §2.1 along an ideal are blow-up points" | `R = k[x,y]_{(x,y)}`, `I = m`, order valuation | `R[y/x]_V` is the localization of the chart `R[I/x]` at `m_V ∩ R[I/x]` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 | no other roadmap (§0.1; Mathlib `AlgebraicGeometry.Scheme.functionField`, `LocalSubring`, `AlgebraicGeometry.ext_of_isDominant_of_isSeparated`) | all at the pin | yes | the lemma takes a reduced source, a separated `s`, a dominant `ι`: `Spec T` reduced, `Spec K → Spec T` dominant |
| §2.6 | no other roadmap (§2.1; Mathlib `LocalSubring`, `Algebra.adjoin`, `Algebra.EssFiniteType`, `IsLocalization.AtPrime`) | all at the pin | yes | §2.1 is used by the sentence on local blow-ups only |

- Supplier-addition rules: both sections end their layers (§0.5 after §0.4, §2.6 after §2.5, each before `### Examples`); 94 insertions, 0 deletions; no list line added; no record line, no gap wording, no hidden text in the added lines; neither section is shaped by its consumer (general integral `X`, general `A ⊆ K` and submodule `M`).
- Library declarations opened at the pin (6): Mathlib `AlgebraicGeometry/Morphisms/Separated.lean` (`ext_of_isDominant_of_isSeparated`), `AlgebraicGeometry/FunctionField.lean`, `RingTheory/LocalRing/LocalSubring.lean` (the order is inclusion with a local inclusion map), `RingTheory/EssentialFiniteness.lean`, `RingTheory/Localization/AtPrime/Basic.lean`, `Algebra/Algebra/Subalgebra/Lattice.lean`.
- Duplication: searched all roadmaps on main and at the open heads for blow-up points, centres of local subrings and local rings of a blow-up: only this pull request's own folders hit. Tau Ceti's `RingTheory/Valuation/LocalSubring.lean` and its `AlgebraicGeometry/Blowup/` files state neither section. The README at the merge base and the head agree layer by layer (8 layers, none removed or retitled).
- Dependency check: `depcheck: 70 roadmaps, 258 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed. The lead on `AdicCoefficientsAndComparisonsPartII §PA.1.3` (untouched text) was checked: that roadmap on main has the unit "1.3 Valuative points of a pointed scheme" in Layer PA.1.
- Elaboration: `lake env lean` on `TauCetiRoadmap/LocalUniformization/Suggested.lean`: 11 warnings, all `sorry`, no error. The file is unchanged since the merge base, so no padding probe and no signature comparison was repeated; the change adds no Lean declaration and no headline.
- Description: its sentence on supplier additions is true of this folder (README only, two new sections at the ends of Layers 0 and 2); no path changes outside the pull request's five folders. Fingerprints: no unit of the folder changes.
- Filed text: none found.

Overlap check: read NormalizedLinksAndModelFunctions, AdicCoefficientsAndComparisonsPartII (Layer PA.1, valuative points: centres of valuation rings only, cited by the Conventions), WeakFactorizationOfBirationalMaps, DefectOfValuedFields; nothing shared. The id SchemeAndStackFoundations §0.32 that three open pull requests add belongs to another folder's review.

Downstream use: ResolutionInPositiveCharacteristic §6.1, 3 clauses: a centre in each chart → §0.5 (a); the centres agree on separated `X` → §0.5 (b); the local ring is a localization of the chart → §0.5 (c).

Downstream use: ResolutionInPositiveCharacteristic §§3.3 and 6.3, 3 clauses: blow-up point → §2.6 definition and (a), (b); points off the centre → §2.6 (f); uniqueness of the point on a separated scheme → §0.5 (b).

Source independence: changed passages only. 12 passages of §§0.5 and 2.6 compared with 2 sources (stacks, Divisors Lemmas 33.2, 33.4, 33.5; HS06 §5.6), none shared; the change adds no locator, so the largest share stays with KK05; contents not compared again, no layer added, removed or reordered.

Research link: Layers 5 and 7 state Knaf–Kuhlmann (2005), Cutkosky (2022) and the height-one reductions of Novacoski–Spivakovsky (2014) and Temkin (2024), current approaches to local uniformization in positive characteristic; the added §§0.5 and 2.6 serve a positive-characteristic resolution roadmap. Rests on the README and on KK05, NS14 and T24.

Scope: mainstream mathematics — the roadmap on main states Knaf–Kuhlmann (Ann. Sci. ÉNS 38, 2005, verified on the article's first page) and Huneke–Swanson (Cambridge University Press, LMS LNS 336, 2006, title page); added §§0.5, 2.6 are standard facts on centres and blow-up charts (HS06 Definition 5.6.2; stacks Tags 0804, 0806).

## Not verifiable

- The description's sentence on AI assistance (the number of review and red-team rounds): not checked.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
