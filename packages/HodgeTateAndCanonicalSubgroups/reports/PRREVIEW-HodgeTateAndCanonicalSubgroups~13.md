# Review of HodgeTateAndCanonicalSubgroups (pull request #6888 at 9edecfe)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `b7f7393`. The four rewritten lines of the supplier contract were checked against the pins of `lake-manifest.json`: the pin pair is the manifest's, every declaration and file the contract names is there, `TauCeti.CompactOpenSubgroups` is the name at the pin, and `AddValuation.fittingDegree` has the definition, the additivity and the base-change invariance the new sentence claims, with no discreteness or rank hypothesis. There is no finding. There are two small corrections and one format note, none blocking: the new Fitting-degree sentence stands in a list headed "not restated here" although 0.24 restates those facts without naming the declarations; and two remarks on untouched text, one of them that the pinned Tau Ceti already proves the roadmap's one Lean headline, at every prime. Nothing is left for a human to decide.

## C01 — The new Fitting-degree sentence stands under "used as they stand and are not restated here", but 0.24 states the same facts and names none of the declarations

The list that line 3137 opens says its entries are "not restated here"; the sentence added to it at line 3139 ends "0.24 states the degree over rank-one valuation rings". An implementer who goes to 0.24 (lines 459–481) finds six bullets the pinned library proves, no pointer to it, and a *Needs:* line that lists only the Fitting ideals, so the work looks open when it is done. At the pin, in `TauCeti/RingTheory/FittingIdeal/Degree.lean` and for any valuation ring with an additive valuation nonnegative on it:

- the definition: `AddValuation.fittingDegree`;
- `deg(V/xV) = v(x)`: `AddValuation.fittingDegree_quotient_span_singleton`;
- the cyclic decomposition and its sum: `TauCeti.exists_linearEquiv_pi_quotient_span_singleton_of_isTorsion` (`TauCeti/Algebra/Module/ValuationRing.lean`) and `AddValuation.fittingDegree_pi_quotient_span_singleton`;
- additivity: `AddValuation.fittingDegree_eq_add_of_exact`;
- base change: `AddValuation.fittingDegree_baseChange`;
- `deg M = 0` iff `M = 0`: `AddValuation.fittingDegree_eq_zero_iff`.

The lattice index `χ(Λ₁, Λ₂)` has no declaration there. The smallest repair would be an `*In Tau Ceti:*` line on 0.24 naming these, and the clause of line 3139 saying that they realise 0.24 apart from its lattice index. 0.24 keeps its place and its statements: the description's "whether it should cite the library instead" would remove an item of the README on `main`, and the item is the record of what the library realised.

## C02 — Untouched text (`Suggested.lean`, and README lines 7, 155 and 3082): the pinned Tau Ceti proves the finite flat bound of 0.5 at every prime, so the one Lean headline is already a theorem and the reason given for excluding `p = 2` no longer holds for it

The change does not affect this text. `TauCeti.Bialgebra.smul_mem_span_cotangentMap_groupLike` (`TauCeti/Algebra/AlgebraicGroup/Tangent/HodgeTate.lean`) has the same conclusion for a finite flat cocommutative Hopf algebra over `O_C`, for every prime p with `‖p‖ < 1`, `p = 2` included, with no completeness of C and no hypothesis on the rank. On a copy of `Suggested.lean` importing that module, `exact TauCeti.Bialgebra.smul_mem_span_cotangentMap_groupLike p hp hnormp a ha x` closes `HodgeTate.farguesHodgeTateCokernel_finite`; the hypotheses `p ≠ 2` and the order `p^n` are unused, and the proof rests on the three standard axioms only. Meanwhile the summary (line 7), 0.5 (line 155: "the bound at `p = 2` is outside this roadmap"), Scope and ownership (line 3082: "every written proof of the bound assumes `p ≠ 2`") and the module docstring exclude `p = 2` without separating the finite flat conclusion from the p-divisible complex.

A separate pull request would name the declaration in 0.5, take the sorry'd restatement out of `Suggested.lean` with a docstring sentence saying the library proves it, and either confine the `p = 2` exclusion to the p-divisible complex of 0.5 or state the finite flat conclusion for all p.

## N01 — Untouched text (README, proof route of 5.15, line 1575): "`X^ord` is open in `X_R`" should read open in `X_R⊗𝔽_p`

5.14 (line 1546) defines `X^ord⊂X_DP⊗𝔽_p`, so it is open in the special fibre of the Rapoport locus, not in `X_R`.

## Previous findings

- The previous review read this same head and had no finding. Its C01 (the Fitting-degree sentence against 0.24), C02 (the headline is proved at the pin) and N01 (line 1575) are not repaired, the text being unchanged; each was checked again here and stands as C01, C02 and N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Pin sentence, line 3092 | README against `lake-manifest.json` and the two package checkouts | Mathlib `9a422c5…`, Tau Ceti `f98bd9c…` in all three places | agrees |
| Line 3139: degree = v of a generator of principal `Fitt₀` | `M=O_C/p^{1/2}`; `M=0`; `M=V` | `Fitt₀=(p^{1/2})`, degree 1/2; `Fitt₀=(1)`, degree 0; `Fitt₀=0`, library value ⊤ (its own `example`), outside 0.24's domain | agrees |
| Line 3139: additivity | `0→V/p→V/p²→V/p→0` | `(p)(p)=(p²)`, so 2 = 1 + 1; lemma asks `ValuationRing V`, `IsDomain V`, `v≥0`, ends finitely presented | agrees |
| Line 3139: base change | `ℤ_p→O_C`, `M=ℤ_p/p` | 1 on both sides; lemma asks `IsBezout V`, `w≥0` extending v, M finitely presented | agrees |
| Line 3139: "no discreteness hypothesis" | value group `ℤ×ℤ` lexicographic (rank two); `O_C` (nondiscrete) | the lemmas' hypotheses hold in both; 0.24 is stated for rank one only | library more general, as written |
| Line 3144: `TauCeti.CompactOpenSubgroups` | `G_i=ℚ_p`; `G_i=ℝ` | `ℤ_p` in each factor gives an element; `ℝ` has no compact open subgroup, type empty; structure declared under `namespace TauCeti`, no `RestrictedProducts` namespace in the library | agrees |
| Lines 3146–3152: the 5.14–5.15 list | 5 declarations in the named files | 5 of 5 found with the stated kind | agrees |
| C01: 0.24 against `Degree.lean` | the seven bullets | six have declarations (named in C01); `χ(Λ₁,Λ₂)` has none | 6 of 7 realised |
| C02: `farguesHodgeTateCokernel_finite` | one-tactic probe; `p=2`, `A=O_C[t]/(t²−1)` | one `exact` closes it; for μ₂, `ω=O_C/2` is generated by `[t−1]` with t group-like, so the span is all of ω | proved at the pin |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier contract, lines 3092–3146 (the changed lines) | no roadmap | — | — | the changed lines cite Mathlib and Tau Ceti declarations only |

- Record against the merge base: no layer, heading or item removed, retitled or added; 4 lines changed, all under `## Exact supplier contracts`; no section id and no *Needs:* line changes; `Suggested.lean` unchanged; nothing changes outside the folder.
- Library declarations at the pins: the 47 entries of the form name (kind, file) matched by script to file and kind, 47 of 47; all 44 `TauCeti/` and `Mathlib/` paths of the README exist; no line number of a library file is cited. Opened by hand: the Fitting-ideal declarations of line 3139, `AddValuation.fittingDegree` with seven of its lemmas, `TauCeti.CompactOpenSubgroups`, `TauCeti.RootsOfUnityGroup.groupScheme`, `PadicTateTwist`, the monogenic different lemma, `TauCeti.Bialgebra.smul_mem_span_cotangentMap_groupLike`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry`, line 55. The elaborated types of both declarations agree with 0.5 as the README states it (odd p, order `p^n`, `‖a‖^{p−1} ≤ ‖p‖`); no binder is lost.
- Automatic checks, rerun on this head: all pass; the one note is the bare `import Mathlib` header, form only.
- Dependency check: `depcheck: 43 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Seeded sample: none of the fifteen targets lies in a changed or affected passage, and the README flags no locator as unverified; none was read again.
- Overlap check: read PerfectoidShimuraVarieties, AutomorphicBundles, IgusaVarietiesAndTorsionConcentration; nothing shared with the changed lines (the module degree is this roadmap's 0.24, realised by Tau Ceti's `AddValuation.fittingDegree`; no other README on main names that declaration). The one other open pull request that changes this folder, #5417, merges cleanly with this head.
- Pull-request text: each sentence of the title and description checked against the head holds (two pin pairs at the merge base, one at the head and equal to the manifest's; the renamed family; the Fitting-degree sentence; no id or *Needs:* change; 0.24 left as it is).

Source independence: changed passages only; the 4 changed lines compared with 1 text, the module docstring of Tau Ceti's `Degree.lean`, none shared beyond forced terms; the changed lines carry no source locator; largest share of the README's locators DLLZ-adic; contents not compared (no layer added, removed or reordered).

Research link: Layers 0–5 are the Hodge–Tate and canonical-subgroup inputs of Fargues (2010, 2011), Scholze (2015) and Birkbeck–Heuer–Williams (2019) for overconvergent Hilbert modular forms; 5.15 is Deligne–Ribet (1980); the degree of the changed sentence is that of [FAR10] §2. Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources per the README's references: Fargues, J. reine angew. Math. 645 (2010) and Ann. Sci. ÉNS 44 (2011); Scholze, Ann. of Math. 182 (2015); Birkbeck–Heuer–Williams, Ann. Inst. Fourier 73 (2023); Deligne–Ribet, Invent. math. 59 (1980), this one verified on the paper's own first page.

## Not verifiable

- The description's count "113 citations: 58 with a file, 55 by name alone" gives no counting rule; this review counts 47 entries of the form name (kind, file) and 44 distinct file paths, and could not reproduce 113. Not raised.
- [FAR10] was not opened: the changed lines cite no locator in it, and 0.24's locators are untouched.

Automatic checks set aside as false positives: none; every check passed on this head.

## Source issues

- none

## For the human reviewers

- none
