# Review of HodgeTateAndCanonicalSubgroups (pull request #6888 at 1fd2c94)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `9edecfe`, and a check of the title and description against this head. The new `*In Tau Ceti:*` line of 0.24 names eight declarations; all eight exist at the pinned Tau Ceti under the names written, and each states the bullet of 0.24 it stands for, so the earlier remark on the Fitting-degree sentence is repaired, and the description says what the head shows. There is no finding. One small correction and one format note remain from the previous review, both on untouched text and neither blocking: the pinned Tau Ceti already proves the one Lean headline at every prime, and a slip in the proof route of 5.15. Nothing is left for a human to decide.

## C01 — Untouched text (`Suggested.lean`, and README lines 7, 155 and 3084): the pinned Tau Ceti proves the finite flat bound of 0.5 at every prime, so the one Lean headline is already a theorem and the reason given for excluding `p = 2` no longer holds for it

The change of this round does not touch this text. `TauCeti.Bialgebra.smul_mem_span_cotangentMap_groupLike` (`TauCeti/Algebra/AlgebraicGroup/Tangent/HodgeTate.lean`) has the same conclusion for a finite flat cocommutative Hopf algebra over `O_C`, for every prime p with `‖p‖ < 1`, `p = 2` included. On a copy of `Suggested.lean` that imports that module, `exact TauCeti.Bialgebra.smul_mem_span_cotangentMap_groupLike p hp hnormp a ha x` closes `HodgeTate.farguesHodgeTateCokernel_finite`; Lean reports `hp2` (`p ≠ 2`), `horder` (the order `p^n`), `CompleteSpace C` and `CharZero C` as unused. Meanwhile the summary (line 7), 0.5 (line 155), Scope and ownership (line 3084) and the module docstring exclude `p = 2` without separating the finite flat conclusion from the p-divisible complex.

A separate pull request would name the declaration in 0.5 on an `*In Tau Ceti:*` line, take the sorry'd restatement out of `Suggested.lean` with a docstring sentence saying the library proves it, and either confine the `p = 2` exclusion to the p-divisible complex of 0.5 or state the finite flat conclusion for all p.

## N01 — Untouched text (README, proof route of 5.15, line 1577): "`X^ord` is open in `X_R`" should read open in `X_R⊗𝔽_p`

5.14 (line 1548) defines `X^ord⊂X_DP⊗𝔽_p`, so it is open in the special fibre of the Rapoport locus, not in `X_R`.

## Previous findings

- The previous review had no finding (no R-numbered remark).
- C01 (previous) — repaired: 0.24 now carries "*In Tau Ceti:* `AddValuation.fittingDegree`, … ; the lattice index `χ(Λ₁, Λ₂)` is not part of them", and the contract says "these realise 0.24 apart from its lattice index".
- C02 (previous) — not repaired (untouched text): `Suggested.lean` still states `farguesHodgeTateCokernel_finite` with `sorry` and `p ≠ 2`; written again as C01 above.
- N01 (previous) — not repaired (untouched text): line 1577 still reads "open in `X_R`"; written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 0.24 line: `AddValuation.fittingDegree`, `deg M := v(Fitt₀ M)` | `M=O_C/p^{1/2}`; `M=0` | `Fitt₀=(p^{1/2})`, degree 1/2; `Fitt₀=(1)`, degree 0; def takes any `AddValuation V Γ₀`, M finite | agrees |
| 0.24 line: `fittingDegree_quotient_span_singleton`, `deg(V/xV)=v(x)` | `x=p`; `x=0` | `v(p)=1`; lemma has no `x≠0`, gives `v(0)=⊤`, outside 0.24's domain | agrees, library wider |
| 0.24 line: decomposition `exists_linearEquiv_pi_quotient_span_singleton_of_isTorsion` with `fittingDegree_congr` and `fittingDegree_pi_quotient_span_singleton` | `M=V/p⊕V/p`; `M=V/p²` | `Σv(x_i)=1+1=2`; `2`; decomposition asks domain, valuation ring, finitely presented, torsion, gives all `x_i≠0` | agrees |
| 0.24 line: `fittingDegree_eq_add_of_exact` | `0→V/p→V/p²→V/p→0` | `2=1+1`; asks `ValuationRing V`, `IsDomain V`, `v≥0`, ends finitely presented, i injective, q surjective, exact | agrees |
| 0.24 line: `fittingDegree_baseChange` | `ℤ_p→O_C`, `M=ℤ_p/p` | 1 on both sides; asks `IsBezout V`, `w≥0`, w extends v, M finitely presented | agrees |
| 0.24 line: `fittingDegree_eq_zero_iff` | `M=0`; `M=V/p`; `v` trivial on a field | 0 ↔ zero module; 1≠0; asks `v x=0 → IsUnit x`, true for the valuation of a valuation ring | agrees |
| 0.24 line: "the lattice index is not part of them" | search of `Degree.lean` and `ValuationRing.lean` for an index of two lattices | none declared | agrees |
| Contract, line 3141: "these realise 0.24 apart from its lattice index" | the seven bullets of 0.24 against the eight names | bullets 1–6 each have a declaration; bullet 7 (`χ`) none | agrees |
| C01: `farguesHodgeTateCokernel_finite` | one-tactic probe at the pin | one `exact` closes it; `hp2`, `horder` unused | proved at the pin |

The rows of the previous review for untouched statements stand as in that review, of `9edecfe`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.24 (the added line) and the contract sentence of line 3141 | no roadmap | — | — | the changed lines cite Tau Ceti declarations only |

- Record against the merge base: no layer, heading or item removed, retitled or added; `Suggested.lean` unchanged; nothing changes outside the folder.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, the manifest's): the eight of the new line, seven in `TauCeti/RingTheory/FittingIdeal/Degree.lean` under `namespace AddValuation` and one in `TauCeti/Algebra/Module/ValuationRing.lean` under `namespace TauCeti`; `#check @name` on all eight elaborates with the full names as written. Also `TauCeti.Bialgebra.smul_mem_span_cotangentMap_groupLike`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry`, line 55.
- Automatic checks, rerun on this head: all pass; the one note is the bare `import Mathlib` header, form only.
- Dependency check: `depcheck: 43 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Seeded sample: none of the fifteen targets lies in a changed or affected passage, and the README flags no locator as unverified; none was read again.
- Overlap check: read PerfectoidShimuraVarieties, AutomorphicBundles, IgusaVarietiesAndTorsionConcentration; nothing shared with the changed lines. The one other open pull request that changes this folder, #5417, merges cleanly with this head, and the description names it.
- Pull-request text: title and description read against the head. One pin pair, equal to the manifest's; `TauCeti.CompactOpenSubgroups`; the Fitting-degree sentence as quoted; 0.24 kept with every statement and an `*In Tau Ceti:*` line after them naming the degree, its values on cyclic modules and their finite products, the decomposition, additivity, base change and the vanishing criterion, with no counterpart of `χ`; no section id, heading or `*Needs:*` line changed. Each sentence holds; no change is left unstated.

Source independence: changed passages only; the 3 added lines and 1 rewritten sentence compared with 1 text, the docstrings of Tau Ceti's `Degree.lean`, none shared beyond declaration names; the changed lines carry no source locator; largest share of the README's locators DLLZ-adic; contents not compared (no layer added, removed or reordered).

Research link: Layers 0–5 are the Hodge–Tate and canonical-subgroup inputs of Fargues (2010, 2011), Scholze (2015) and Birkbeck–Heuer–Williams (2019) for overconvergent Hilbert modular forms; 5.15 is Deligne–Ribet (1980); the degree of the changed sentence is that of [FAR10] §2. Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources per the README's references: Fargues, J. reine angew. Math. 645 (2010) and Ann. Sci. ÉNS 44 (2011); Scholze, Ann. of Math. 182 (2015); Birkbeck–Heuer–Williams, Ann. Inst. Fourier 73 (2023); Deligne–Ribet, Invent. math. 59 (1980), this one verified on the paper's own first page.

## Not verifiable

- [FAR10] was not opened: the changed lines cite no locator in it, and 0.24's locators are untouched.

Automatic checks set aside as false positives: none; every check passed on this head.

## Source issues

- none

## For the human reviewers

- none
