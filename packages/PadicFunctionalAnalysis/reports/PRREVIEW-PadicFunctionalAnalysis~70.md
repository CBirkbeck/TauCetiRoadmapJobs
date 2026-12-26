# Review of PadicFunctionalAnalysis (pull request #9179 at 34cbf87)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `f4e66f8`. The added §1.5 (shear form of orthogonalisation) is true as stated: I recomputed its route, both Checks and the degenerate cases, opened the five pinned declarations it cites, checked its use in ResolutionInPositiveCharacteristicPartIV §8.2(v), and elaborated a Lean probe of (a) and (b) under the stated hypotheses. The folder is unchanged since the previous review, so its three small corrections and two format notes stand, none blocking. Nothing is left for a human to decide.

## C01 — Three open pull requests each add a different §1.5 to Layer 1: the second to merge renumbers its addition and its citations

Pull requests #7833 (`### 1.5 Descent of max-norm distances`) and #8480 (`### 1.5 Distances for weighted max-norms`) add a section at the same place, after §1.4 and before the layer's Examples, and their heads conflict with this one in this README. The description says so and gives the order (#7833, then #8480, then this pull request). Under that order this section becomes §1.7, and its citations in ResolutionInPositiveCharacteristicPartIV follow it: Conventions line 140; 8.2 lines 1609, 1616 and 1631; the Layer 8 Dependencies, line 1696; Scope and ownership, line 1830; the supplier contract from line 1979. Left at §1.5 they would cite another roadmap's statement.

## C02 — §1.5 appears in none of the roadmap's own lists

A reader of this README cannot tell that §1.5 has a consumer, or which pinned files it rests on. `## Downstream consumers` (from line 1674) has no entry for ResolutionInPositiveCharacteristicPartIV, which uses §1.5(b) in its §8.2(v). The table under `## Exact supplier contracts` is introduced by "a section's remaining targets consume exactly these declarations" (line 1760) and has no row for §1.5; the files `Bases/TOrthogonal.lean`, `Bases/Orthogonal.lean` and `Topology/MetricSpace/SphericallyComplete.lean` that §1.5 cites are absent from it. A supplier addition may add one line to each list, for example "ResolutionInPositiveCharacteristicPartIV consumes §1.5(b) in its §8.2(v)" and a row "| §1.5 | `TauCeti.IsTOrthogonalFamily.finCons`, `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`, `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` | `Analysis/Normed/Module/Bases/{TOrthogonal,Orthogonal,CountableType}.lean` |".

## C03 — Untouched text: library names in §§0.2, 4.5 and Layer 5, and the record of §1.3, do not match the pin

For a separate pull request; the change does not affect these lines. Re-checked at this head.

- §0.2 (line 243) and the supplier table (line 1766): `TauCeti.unitBallIdeal_le_jacobson_bot` is `TauCeti.unitBallIdeal_le_jacobson` at the pin (`Analysis/Normed/Ring/UnitBall.lean`).
- §4.5 (lines 987 and 1016) and Layer 5 (lines 1453 and 1477): `Padic.norm_exp_sub_one`, `Padic.log_exp`, `Padic.exp_log` and `Padic.log_mul` occur nowhere at the pin; the pinned statements are `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exp_log_of_norm_sub_one_lt` and `TauCeti.log_mul_of_norm_sub_one_lt` (`NumberTheory/Padics/Exp/Disc.lean`).
- §1.3 (lines 401–428): its target is proved at the pin as `TauCeti.exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow` (`Analysis/Normed/Module/Bases/Orthogonal.lean`); the item would keep its statement and name the declaration.

## N01 — The route's distance-0 step uses a closedness theorem that the *Needs:* line does not name

Attaining a distance `0` over a complete, possibly trivially normed, field uses that the span plus the closure of `0` is closed: `Submodule.isClosed_sup_finiteDimensional'` (Tau Ceti, `Analysis/Normed/Module/FiniteDimension/Closedness.lean`), which covers the seminormed case. It could join the *Needs:* line (line 477).

## N02 — §1.5 could point to the flag form of the same statement in [CM] §1.2

[CM] Proposition 1.2.30 (already within the Layer 1 Dependencies' "[CM] §1.2") gives `α`-orthogonal bases compatible with a complete flag, for `α<1` and for `α=1` over spherically complete fields. A clause citing it would place §1.5 in the literature.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
| --- | --- | --- | --- | --- | --- |
| `C`-orthogonal = `IsTOrthogonalFamily K (1/C)` | one vector; two vectors with `a_2=0` | README: `‖a‖‖b‖≤C‖ab‖`, true iff `C≥1` | pinned def: `(1/C)·sup_{i∈s}‖a_i•e_i‖≤‖Σ_{i∈s}a_i•e_i‖`; finset form = zeroed coefficients | agree | none |
| §1.5(a), `m=0,1` | empty family; `x=(x₁)` | vacuous | `span ∅=0` forces `y₁=x₁`; `‖ax₁‖≤C‖ax₁‖` | holds | none |
| Route of (a), one step | `y_i=x_i−z`, `‖y_i‖≤λ·dist`, constant `D` | `‖a_iy_i+s‖≥‖a_i‖dist≥λ⁻¹‖a_iy_i‖`; `‖s‖≤max(‖a_iy_i+s‖,‖a_iy_i‖)≤λ‖a_iy_i+s‖` | `j<i`: `‖a_jy_j‖≤D‖s‖≤λD‖Σ‖`; `i`: `≤λ‖Σ‖` | `λD`-orthogonal; `span(y_<i)=span(x_<i)` so `y` is a shear | none |
| Distance 0 | `x_i` in the closure of the span | span + closure of `0` closed (`K` complete) | `x_i=z+n`, `‖n‖=0`, `y_i=n` | attained | none |
| Completeness of `K` needed | `K=ℚ`, `|·|_p`, `E=ℚ_p`, `x=(1,u)`, `u∉ℚ` | every shear `(1,u−q)` has `‖u−q‖>0` | `inf_a‖a+u−q‖=0` | no `C` works; hypothesis stated | none |
| (b) needs spherical completeness | `K=ℂ_p`, `ξ∈Ω∖ℂ_p` (spherical completion), `x=(1,ξ)` | needs `‖ξ−a+b‖≥‖ξ−a‖` for all `b` | immediate extension: some `c` with `|ξ−a−c|<|ξ−a|` | no `1`-orthogonal shear | none |
| (b), seminormed `E` | separation quotient | distance attained at the image of `z`; `‖x−z‖` unchanged by the quotient | `finCons` with constant `1` on the quotient; `IsTOrthogonalFamily` reads norms only | holds | none |
| §1.5(c) | `y=(x₁,x₂+ux₁)` | matrix `[[1,u],[0,1]]`, det `1` | `span(y₁)=span(x₁)`, `span(y₁,y₂)=span(x₁,x₂)` | holds | none |
| Route, rescaling | `x=((1,0),(2,0),(0,1))` | `x₂∈span(x₁)`: `y₂=0`, `y₂−x₂=−x₂∈span(x₁)` | `e₃=c·x₃+lower`, `c≠0`; `e₃/c−x₃∈span(x_<3)`; scaling and zeroing keep `t` | shear, same constant | none |
| First Check | `ℚ_p²`, max norm; `a=(−1,1)`; `a=(1,−1/p)` | `‖x₂−x₁‖=‖(0,p)‖=p⁻¹<1=‖x₁‖`; `y₂−x₂=−x₁` | `‖(1,0)‖=1≥max(1,1)`; if `|a₂p|>|a₁|` then `|a₁+a₂p|=|a₂p|` | true | none |
| Second Check | `1`-orthogonal family, `C>1` | `1/C≤1`, `mono` gives `C`-orthogonal | kept segment with `C′=1<C` in (a); (b) keeps it | true | none |
| Consumer: ResolutionInPositiveCharacteristicPartIV §8.2(v) | `D` spherically complete, monomials finite and independent | (b) with `C=1` gives the orthogonal shear | (c): shear of an independent family is independent, so nonzero; unitriangular after reversal | citation covered | none |
| Lean probe of (a), (b) | `NormedField`, `CompleteSpace` or `SphericallyCompleteSpace`, `SeminormedAddCommGroup`, `IsUltrametricDist` | both elaborate, `sorry` the only warning | no further hypothesis needed | statable at the pin | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.5 | Tau Ceti `TauCeti.IsTOrthogonalFamily` | yes, `Analysis/Normed/Module/Bases/TOrthogonal.lean` | yes | no roadmap is cited |
| §1.5 | Tau Ceti `TauCeti.IsTOrthogonalFamily.finCons` | yes, same file | yes: best-approximated vector joins a `1`-orthogonal family | normed `M`; seminormed through the separation quotient, as the route says |
| §1.5 | Tau Ceti `Submodule.exists_infDist_eq_dist_of_sphericallyComplete` | yes, `Bases/Orthogonal.lean` | yes | `K` ultrametric, spherically complete; `E` normed ultrametric |
| §1.5 | Tau Ceti `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` | yes, `Bases/CountableType.lean` | yes: `t<1`, same initial spans | `K` complete, `E` seminormed ultrametric; sequence, finite family extended by `0` |
| §1.5 | Tau Ceti `TauCeti.SphericallyCompleteSpace` | yes, `Topology/MetricSpace/SphericallyComplete.lean` | yes, the class | — |

- Previous review (at `e0c99e3`): no findings. The folder is identical at this head, so its C01–C03 and N01–N02 are not repaired and are carried above, each re-checked.
- Downstream use: ResolutionInPositiveCharacteristicPartIV §8.2(v), 5 clauses: `D` spherically complete → §1.5(b); `L` ultrametric normed over `D` → §1.5's `E`; finite independent monomials → its §8.2(i); `1`-orthogonal shear → §1.5(b); nonzero vectors and unitriangular matrix → §1.5(c).
- Placement and record: §1.5 follows §1.4, the last unit of Layer 1, before the layer's Examples, as a `###` heading with the next free id; 38 insertions, 0 deletions; no list line, record line, gap or HTML comment; no layer or item removed or retitled. The seeded sample meets the change only at §1.5, which carries no source locator; its statement is derived from the cited declarations by the route recomputed above.
- Overlap check: read CompactOperators, LocallyAnalyticDistributions, PadicMeasuresIwasawaAlgebras; nothing shared. The roadmaps' READMEs were searched for a shear or unitriangular orthogonalisation: only this section and its consumer state it. Mathlib's Gram–Schmidt is for inner-product spaces; Tau Ceti has orthogonal bases and same-span `t<1` families, not the shear form or the kept segment.
- Automatic checks: all passed. Dependency check: `depcheck: 164 roadmaps, 888 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f4e66f83ce6e`. No fingerprint change; `metadata.toml` unchanged with `core = true`. Outside this folder only ResolutionInPositiveCharacteristicPartIV, the pull request's own, changes.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PadicFunctionalAnalysis/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else; the file is unchanged by the pull request, and §1.5 is not a headline.
- Library declarations opened: 8 (the five of the table, `Submodule.isClosed_sup_finiteDimensional'`, `TauCeti.unitBallIdeal_le_jacobson`, `TauCeti.exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow`). Source locators checked: [CM] Proposition 1.2.30 (CM line 3019). The description's supplier-addition paragraph agrees with this folder's change.
- Filed text: none found.

Source independence: changed passages only; 4 passages (definitions, statement, route, Checks of §1.5) compared with 1 source ([CM] Proposition 1.2.30), none shared beyond the inequality the mathematics forces; largest share of the README's locators [Col], 16 of 68, as counted in the previous review; the diff adds no layer, so the contents were not compared.

Research link: Amice's theorem and the analytic levels of weights (Layers 4–5) feed overconvergent cohomology and eigenvarieties (Johansson–Newton 2016; Liu–Wan–Xiao 2014) and p-adic L-functions (Rodrigues Jacinto–Williams 2023). §1.5 is the shear form of the ultrametric Gram–Schmidt process (Chen–Moriwaki 2020, Proposition 1.2.30), used in ResolutionInPositiveCharacteristicPartIV §8.2(v). Rests on the README and [CM].

Scope: mainstream mathematics — §1.5 is the shear form of Chen–Moriwaki, *Arakelov geometry over adelic curves*, Proposition 1.2.30 (Springer LNM 2258, 2020; venue verified on the publisher's listing). The roadmap's headline sources are Amice, Bull. SMF 92 (1964), and Serre, Publ. IHÉS 12 (1962), as cited. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Sch] and [BGR] are settled as uncertified; §1.5 cites neither.

## Source issues

- none

## For the human reviewers

- none
