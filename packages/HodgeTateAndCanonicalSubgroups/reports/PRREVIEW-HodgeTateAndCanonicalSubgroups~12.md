# Review of HodgeTateAndCanonicalSubgroups (pull request #6888 at 9edecfe)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `b7f7393`. The four rewritten lines of the supplier contract are correct at the pins of `lake-manifest.json`. The single pin pair matches the manifest, every declaration and file the contract names exists there, `TauCeti.CompactOpenSubgroups` is the right name, and `AddValuation.fittingDegree` has the definition, additivity and base-change invariance the new sentence claims, over valuation rings with no discreteness or rank hypothesis. There is no finding. There are two small corrections and one format note, none blocking: the new Fitting-degree sentence sits under a heading of declarations "not restated here", although 0.24 restates them; and two remarks on untouched text, one of them that the pinned Tau Ceti now proves the finite flat bound of 0.5 at every prime, including `p = 2`. Nothing is left for a human to decide.

## C01 — The new Fitting-degree sentence lists Fargues's degree under declarations "not restated here", although 0.24 restates them and does not say the library has them

The sentence is added to the list that line 3137 introduces as "used as they stand and are not restated here". It ends "0.24 states the degree over rank-one valuation rings" (line 3139). So an implementer who reads 0.24 (lines 459–481) finds six bullets that the pinned Tau Ceti already proves, with no pointer to the library, and 0.24's *Needs:* line still lists only the Fitting ideals. At the pin, `TauCeti/RingTheory/FittingIdeal/Degree.lean` proves the following bullets of 0.24, each over any valuation ring with an additive valuation that is nonnegative on it:
- the definition: `AddValuation.fittingDegree`;
- `deg(V/xV) = v(x)`: `AddValuation.fittingDegree_quotient_span_singleton`;
- the cyclic decomposition and its sum formula: `TauCeti.exists_linearEquiv_pi_quotient_span_singleton_of_isTorsion` and `AddValuation.fittingDegree_pi_quotient_span_singleton`;
- additivity: `AddValuation.fittingDegree_eq_add_of_exact`;
- base change: `AddValuation.fittingDegree_baseChange`;
- `deg M = 0` iff `M = 0`: `AddValuation.fittingDegree_eq_zero_iff`.

The lattice index `χ(Λ₁, Λ₂)` is not in the library. The smallest repair would add an `*In Tau Ceti:*` line to 0.24 naming these declarations, and make the clause in line 3139 say that they realise 0.24 except for its lattice index. 0.24 stays in its layer with its statements, because the README records what the library has realised. Replacing it by a citation, which the description raises as a later option, would remove an item of the README on `main`.

## C02 — Untouched text: the pinned Tau Ceti proves the finite flat bound of 0.5 at every prime, so the Suggested.lean headline is already proved, and the stated reason for excluding `p = 2` is out of date

This is untouched text that the change does not affect. Because of it, the roadmap's one Lean headline asks an implementer for nothing, and four places exclude `p = 2` for a reason the pinned library now contradicts for the finite flat statement:
- the summary, line 7;
- 0.5, line 155;
- Scope and ownership, line 3082;
- the module docstring of `Suggested.lean`.

The evidence is `TauCeti.Bialgebra.smul_mem_span_cotangentMap_groupLike` (`TauCeti/Algebra/AlgebraicGroup/Tangent/HodgeTate.lean`). It proves the same conclusion for every prime p with `‖p‖ < 1`, `p = 2` included, for a finite flat cocommutative Hopf algebra over `O_C`. It needs neither completeness of C nor the order hypothesis. A copy of `Suggested.lean` closes `HodgeTate.farguesHodgeTateCokernel_finite` with one `exact` of it, and that lemma uses only the standard axioms.

A separate pull request would name the declaration in 0.5 and remove the sorry'd restatement from `Suggested.lean`, saying in its docstring that the library proves it. It would also do one of two things: limit the `p = 2` exclusion to the p-divisible complex of 0.5, or bring `p = 2` into the finite flat conclusion.

## N01 — Untouched text: in the proof route of 5.15 (line 1575), "`X^ord` is open in `X_R`" means open in `X_R⊗𝔽_p`

`X^ord` lies in the special fibre (5.14, line 1546), so the openness is in the special fibre of `X_R`. Carried over from the previous review, unchanged.

## Previous findings

- The previous review had no finding and no small correction. Its N01 is not repaired: "which is smooth because `X^ord` is open in `X_R` (H2.5–H2.6)" is unchanged at line 1575, in untouched text the change does not affect. It is carried over as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Pin sentence, line 3092 | README versus `lake-manifest.json` and the package checkouts | Mathlib `9a422c5…` and Tau Ceti `f98bd9c…` on both sides; the checkouts are at those commits | agrees |
| Fitting-degree sentence, line 3139: degree equals v of a generator of `Fitt₀` | `V=O_C`, `M=O_C/p^{1/2}`; `M=0`; `M=V` | `Fitt₀=(p^{1/2})`, degree 1/2 (`fittingDegree_quotient_span_singleton`), length infinite; `Fitt₀=(1)`, degree 0; `Fitt₀=0`, library ⊤, outside 0.24's domain | agrees |
| Additivity, line 3139 | `0→V/p→V/p²→V/p→0` | `Fitt₀` multiplicative: `(p)(p)=(p²)`, so 2 = 1 + 1; the lemma needs `ValuationRing V`, `IsDomain V`, A and C finitely presented | agrees |
| Base-change invariance, line 3139 | `ℤ_p→O_C`, `M=ℤ_p/p` | `deg=1` on both sides; the lemma needs `IsBezout V`, w ≥ 0 extending v, M finitely presented | agrees |
| "no discreteness hypothesis" against 0.24's rank one | rank-two valuation ring with value group `ℤ×ℤ` ordered lexicographically | library lemmas need only a valuation ring (Bézout) and `v≥0`, so they apply; 0.24 is stated for rank one | library more general, as the sentence says |
| `TauCeti.CompactOpenSubgroups`, line 3144 | `G_i=ℚ_p` for every i; `G_i=ℝ` | `ℤ_p` in each factor is an element; `ℝ` has no compact open subgroup, so the type is empty; it is in namespace `TauCeti` (Basic.lean, structure under `namespace TauCeti`) and no `RestrictedProducts` namespace exists at the pin | agrees |
| 5.14–5.15 list, lines 3146–3152 | the five declarations in their named files | 5 of 5 found with the stated kind (and 42 of 42 in the first list) | agrees |
| C01: 0.24 against Tau Ceti `Degree.lean` | the seven bullets of 0.24 | bullets 1–6 have declarations (listed in C01); `χ(Λ₁,Λ₂)`: no declaration at the pin | 6 of 7 realised |
| C02: `farguesHodgeTateCokernel_finite` | one-tactic probe; `p=2`, `A=O_C[t]/(t²−1)` (μ₂) | `exact smul_mem_span_cotangentMap_groupLike p hp hnormp a ha x` closes it; for μ₂, `ω=O_C/2` is generated by `[t−1]`, t is group-like, so the span is all of ω | headline proved at the pin |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contract, lines 3092–3152 (changed lines) | no roadmap | — | — | the changed lines cite only Mathlib and Tau Ceti declarations |

- Record against the merge base: no layer, heading or item removed, retitled or added. 4 lines changed, all in `## Exact supplier contracts`. No `*Needs:*` line or section id changes. `Suggested.lean` is unchanged, and no file outside the folder changes.
- Library declarations opened at the pins: 47 in the first list and the 5.14–5.15 list, matched by script to their files and kinds. Also opened by hand: the 11 in the "further supplies" bullets; `AddValuation.fittingDegree` with 7 of its lemmas; `TauCeti.CompactOpenSubgroups`; `TauCeti.Bialgebra.smul_mem_span_cotangentMap_groupLike`. All 44 `TauCeti/`/`Mathlib/` paths of the README exist at the pin, and the README cites no line numbers.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at line 55. `#check @` of both declarations: the types are as the README states 0.5 (odd p, p-power order, `‖a‖^{p−1} ≤ ‖p‖`), and no binder is lost.
- Automatic checks: all pass on this head (rerun). The only note is the bare `import Mathlib` header, which is form only.
- Dependency check: `depcheck: 39 roadmaps, 153 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Seeded sample: none of the fifteen targets lies in a changed or affected passage, so none was read again. The README flags no locator as unverified.
- Overlap check: read PerfectoidShimuraVarieties, AutomorphicBundles and IgusaVarietiesAndTorsionConcentration. They share nothing with the changed lines. The degree of modules is this roadmap's 0.24, realised by Tau Ceti `AddValuation.fittingDegree`. PadicFamiliesPartII cites §§0.6–0.8 only as a consumer. The one other open pull request that changes this folder (#5417) merges cleanly with this head. Two open progress reports touch only `PROGRESS.md`.
- Pull-request text: every sentence checked against the head holds. That covers the two pin pairs at the merge base, the single pair from the manifest, the renamed family, the Fitting-degree sentence, no id or *Needs:* change, and the gate and dependency results.

Source independence: changed passages only. The 4 changed lines were compared with 1 text, the docstring of Tau Ceti's `Degree.lean`, and share no wording beyond forced terms. The changed lines carry no source locator. Largest share of the README's locators: DLLZ-adic, 43 of 227 bracketed citations. Contents were not compared, since no layer is added, removed or reordered.

Research link: Layers 0–5 are the Hodge–Tate and canonical-subgroup inputs of Fargues (2010, 2011), Scholze (2015) and Birkbeck–Heuer–Williams (2019) for overconvergent Hilbert modular forms. 5.15 is Deligne–Ribet (1980) Theorem (4.5). The module degree in the changed sentence is Fargues's degree of [FAR10] §2. This rests on the README's summary and references.

## Not verifiable

- The description's count "113 citations: 58 with a file, 55 by name alone" gives no counting method. By two methods, this review counts 70 distinct library names (197 occurrences) and 50 entries of the form name (kind, file). Not raised.
- [FAR10] was not opened. The changed lines cite no locator in it, and 0.24's locators are untouched.

Automatic checks set aside as false positives: none (every check passed on this head). Two Lean names flagged as found nowhere, at README line 25, are this roadmap's own `Suggested.lean` declarations, which the resolver does not search.

## Source issues

- none

## For the human reviewers

- none
