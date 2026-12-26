# Review of PadicFunctionalAnalysis (pull request #9179 at e0c99e3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `f4e66f8`. The added §1.5 (shear form of orthogonalisation) is true as stated. I recomputed its route and both Checks, and checked the degenerate cases, which hypotheses are needed, its use in ResolutionInPositiveCharacteristicPartIV §8.2(v), its placement and number, and the five pinned declarations it cites. I also searched the pinned libraries and the roadmaps for the same statement, and a Lean probe of (a) and (b) elaborates under the stated hypotheses. Accepted with three small corrections and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — Three open pull requests each add a different §1.5 to Layer 1: the second to merge renumbers its addition and its citations

Pull requests #7833 (`### 1.5 Descent of max-norm distances`) and #8480 (`### 1.5 Distances for weighted max-norms`) add a section at the same place, after §1.4 and before the layer's Examples. The heads conflict in this README. The description already says this and gives the order (#7833, then #8480, then this pull request). Under that order this section becomes §1.7. Its citations in ResolutionInPositiveCharacteristicPartIV then have to follow it: Conventions line 140; 8.2 lines 1609, 1616 and 1631; the Layer 8 Dependencies, line 1696; Scope and ownership, line 1830; and the supplier contract, lines 1979–1980. Left at §1.5, they would cite another roadmap's descent or attainment statement.

## C02 — §1.5 appears in none of the roadmap's bookkeeping lists

Nothing in this README tells a reader that §1.5 has a consumer, or which pinned declarations it uses. `## Downstream consumers` (from line 1674) has no entry for ResolutionInPositiveCharacteristicPartIV, which cites §1.5(b) in its §8.2(v). The table under `## Exact supplier contracts` (lines 1760–1775) is introduced by the sentence "a section's remaining targets consume exactly these declarations", but it has no row for §1.5. Three of the four files §1.5 cites are not in the table: `TOrthogonal.lean`, `Orthogonal.lean` and `SphericallyComplete.lean`. A supplier addition may add one line to each list. For example: "ResolutionInPositiveCharacteristicPartIV consumes §1.5(b) in its §8.2(v)". And a row: "| §1.5 | `TauCeti.IsTOrthogonalFamily.finCons`, `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`, `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` | `Analysis/Normed/Module/Bases/{TOrthogonal,Orthogonal,CountableType}.lean` |".

## C03 — Untouched text: some library names in §§0.2, 4.5 and 5.4, and the record of §1.3, do not match the pin

This belongs in a separate pull request: the change does not affect these lines. All three points were re-checked at this head.

- §0.2 (line 243) and the supplier table (line 1766): `TauCeti.unitBallIdeal_le_jacobson_bot` is `TauCeti.unitBallIdeal_le_jacobson` at the pin (`Analysis/Normed/Ring/UnitBall.lean`).
- §4.5 (lines 987 and 1016) and Layer 5 (lines 1453 and 1477): `Padic.norm_exp_sub_one`, `Padic.log_exp`, `Padic.exp_log` and `Padic.log_mul` occur nowhere in the pinned sources. The pinned statements are `TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `TauCeti.exp_log_of_norm_sub_one_lt` and `TauCeti.log_mul_of_norm_sub_one_lt` (`NumberTheory/Padics/Exp/Disc.lean`).
- §1.3 (lines 407–428): the target is proved at the pin as `TauCeti.exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow` (`Analysis/Normed/Module/Bases/Orthogonal.lean`). It assumes a complete ultrametric field whose nonzero norms are powers `b^k` and a finite-dimensional ultrametric normed space, and gives an orthogonal basis. The item would keep its statement and name the declaration.

## N01 — The route's distance-0 step uses a closedness theorem that the *Needs:* line does not name

The step that attains a distance `0` relies on a fact over a complete, possibly trivially normed, field. The fact is that the span plus the closure of `0` is closed. That is `Submodule.isClosed_sup_finiteDimensional'` (Tau Ceti, `Analysis/Normed/Module/FiniteDimension/Closedness.lean`), which covers the seminormed case directly. It could be added to the *Needs:* line (line 477).

## N02 — §1.5 could point to the flag form of the same statement in [CM] §1.2

[CM] §1.2 is already cited in Layer 1's Dependencies. It proves the flag-compatible form by the same induction (Proposition 1.2.30, p. 71). There, `α`-orthogonal bases compatible with a complete flag are built for `α<1`, and for `α=1` over spherically complete fields. A clause in §1.5 citing "[CM] §1.2" would place it in the literature for a reader.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
| --- | --- | --- | --- | --- | --- |
| `C`-orthogonal = `IsTOrthogonalFamily K (1/C)` | one vector, `‖b₁‖=1` | README: `‖a‖≤C‖a‖`, true iff `C≥1` | Lean def: `(1/C)·‖a•b₁‖≤‖a•b₁‖`, same condition (`‖a•b‖=‖a‖‖b‖` over a field) | agree | none |
| §1.5(a), `m=0,1` | empty family; `x=(x₁)` | empty: vacuous | `span ∅=0` forces `y₁=x₁`; `‖a x₁‖≤C‖a x₁‖` for `C≥1` | holds | none |
| Route of (a), one step | `y_i=x_i−z`, `‖x_i−z‖≤λ·dist`, `λ>1`, constant `D≥1` | `‖a_iy_i+s‖≥‖a_i‖dist≥λ⁻¹‖a_iy_i‖`; `‖s‖≤max(‖a_iy_i+s‖,‖a_iy_i‖)≤λ‖a_iy_i+s‖` | `j<i`: `‖a_jy_j‖≤D‖s‖≤λD‖Σ‖`; `i`: `≤λ≤λD` | `λD`-orthogonal; product `≤C/C′` keeps the segment | none |
| Completeness of `K` needed | `K=ℚ` with `|·|_p`, `E=ℚ_p`, `x=(1,u)`, `u∈ℤ_p∖ℚ` | `dist(u,ℚ)=0` not attained; any shear `(1,u−q)` has `‖u−q‖>0` | `inf_a‖a+u−q‖=0`: no `C` works | hypothesis needed, stated | none |
| (b) needs spherical completeness | `K=ℂ_p`, `ξ` in its spherical completion `Ω∖ℂ_p`, `E=ℂ_p+ℂ_pξ⊂Ω`, `x=(1,ξ)` | a `1`-orthogonal shear `(1,ξ−a)` needs `‖ξ−a+b‖≥‖ξ−a‖` for all `b` | immediate extension: some `c∈ℂ_p` has `|ξ−a−c|<|ξ−a|` | no `1`-orthogonal shear; hypothesis needed | none |
| §1.5(c) | `y=(x₁,x₂+u x₁)` | change of basis `[[1,u],[0,1]]`, det `1` | `span(y₁)=span(x₁)`, `span(y₁,y₂)=span(x₁,x₂)` | holds | none |
| Route of (a), rescaling | `x=((1,0),(2,0),(0,1))` in `K²` | `x₂∈span(x₁)`: take `y₂=0`, `y₂−x₂=−x₂∈span(x₁)` | `e₃=c(0,1)+(lower)`, `c≠0` since the spans are equal; `e₃/c` is a shear vector | constant unchanged, zero allowed | none |
| First Check | `ℚ_p²`, max norm; `p=2`, `a=(1,1)`; `a=(1,−1/p)` | `‖x₂−x₁‖=p⁻¹<1`; `y₂−x₂=−x₁` | `(1,3)`: `1≥max(1,½)`; `(1,0)`: `1≥max(1,1)` | true | none |
| Second Check | `1`-orthogonal family, `C>1` | `1/C≤1`, so it is `C`-orthogonal (`mono`) | kept segment: `C′=1<C` in (a); a `1`-orthogonal segment in (b) | true | none |
| Consumer: ResolutionInPositiveCharacteristicPartIV §8.2(v) | `D` spherically complete, `L` an ultrametric normed `D`-algebra, reduced monomials | `D` complete; `L` an ultrametric normed `D`-space; family finite and independent by 8.2(i) | (b) gives a `1`-orthogonal shear, nonzero by (c); upper unitriangular after reversal | the citation is covered | none |
| Lean probe of (a), (b) | statements over `NormedField`, `SeminormedAddCommGroup`, `IsUltrametricDist`, `SphericallyCompleteSpace` | both elaborate, `sorry` the only warning | no hypothesis beyond the README's needed | statable at the pin | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.5 | Tau Ceti `TauCeti.IsTOrthogonalFamily` | yes, `Analysis/Normed/Module/Bases/TOrthogonal.lean` | yes: `t·max‖a_i•e_i‖≤‖Σa_i•e_i‖` over finsets | no roadmap is cited |
| §1.5 | Tau Ceti `TauCeti.IsTOrthogonalFamily.finCons` | yes, same file | yes: a best-approximated vector joins a `1`-orthogonal family | normed `E`; seminormed via the separation quotient, as the route says |
| §1.5 | Tau Ceti `Submodule.exists_infDist_eq_dist_of_sphericallyComplete` | yes, `Bases/Orthogonal.lean` | yes: distance to a finite-dimensional subspace is attained | `K` spherically complete and ultrametric, `E` normed |
| §1.5 | Tau Ceti `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` | yes, `Bases/CountableType.lean` | yes: `t<1`, same initial spans, complete `K`, seminormed `E` | finite family extended by `0` |
| §1.5 | Tau Ceti `TauCeti.SphericallyCompleteSpace` | yes, `Topology/MetricSpace/SphericallyComplete.lean` | yes, the class | — |

- Earlier review: it read pull request #8480's head and had no findings. Its small corrections C01–C04 concern that pull request's §1.5, which this head does not contain, and its C05 (untouched text) is repeated here as C03, re-checked.
- Downstream use: ResolutionInPositiveCharacteristicPartIV §8.2(v), 5 clauses: `D` spherically complete → §1.5(b) (spherical completeness implies completeness); `L` ultrametric normed over `D` → §1.5's `E`; finite independent monomials → its §8.2(i); `1`-orthogonal shear → §1.5(b); nonzero vectors and unitriangular `g` → §1.5(c).
- Placement and record: §1.5 follows §1.4, the last unit of Layer 1, before the layer's Examples. It is a `###` heading with the next free id; `main` names no §1.5 and ends Layer 1 at §1.4. The diff is 38 insertions and 0 deletions, with no list line, no record line, no gap and no HTML comment. No layer or item is removed or retitled. The seeded sample does not touch the change (§1.5 has no locator).
- Overlap check: read CompactOperators, LocallyAnalyticDistributions and PadicMeasuresIwasawaAlgebras (closest lists), plus MetricUltraproductsOfNormedRings (#7675, the consumer's supplier) and #7833's and #8480's §1.5; none states the shear form. Mathlib's `GramSchmidtOrtho` covers inner-product spaces only. In Tau Ceti, the shear form, the kept segment and the flag form with constant `1` are not stated.
- Automatic checks: all passed (one note, the bare `import Mathlib`, never a finding). Dependency check: `depcheck: 155 roadmaps, 804 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f4e66f83ce6e`. No fingerprint change; `metadata.toml` unchanged, with `core = true`. Outside this folder only ResolutionInPositiveCharacteristicPartIV, the pull request's own, changes.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PadicFunctionalAnalysis/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else. The file is unchanged by the pull request, and §1.5 is not a headline (the file states the headlines of Layers 4–5).
- Library declarations opened: 9 (the five of the table above, `exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`, `Submodule.isClosed_sup_finiteDimensional'`, `TauCeti.unitBallIdeal_le_jacobson`, `exists_basis_isTOrthogonalFamily_one_of_norm_eq_zpow`). Source locators checked: [CM] Proposition 1.2.30 and its proof (CM lines 3019–3072), Lemma 1.2.29, and the chapter's standing hypothesis that `k` is complete and possibly trivially valued (CM line 495). The description's supplier-addition paragraph holds for this folder.
- Filed text: none found.

Source independence: changed passages only; 4 passages (the definitions, the statement, the route, the Checks of §1.5) compared with 1 source ([CM] Proposition 1.2.30 and its proof), none shared beyond the inequality the mathematics forces. The largest share of the README's citations is [Col], 16 of 68. The diff adds no layer, so the contents were not compared.

Research link: Amice's theorem and the analytic levels of weights (Layers 4–5) feed overconvergent cohomology and eigenvarieties (Johansson–Newton 2016; Liu–Wan–Xiao 2014) and p-adic L-functions (Rodrigues Jacinto–Williams 2023). §1.5 is the shear form of the ultrametric Gram–Schmidt process (Chen–Moriwaki 2020, Proposition 1.2.30), used in ResolutionInPositiveCharacteristicPartIV §8.2(v). This rests on the README and [CM].

Scope: mainstream mathematics — §1.5 is the shear form of Chen–Moriwaki, *Arakelov geometry over adelic curves*, Proposition 1.2.30 (Springer LNM 2258, 2020; venue verified on the publisher's listing). The roadmap's headline sources are Amice, Bull. SMF 92 (1964), and Serre, Publ. IHÉS 12 (1962), as cited. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Sch] and [BGR] are settled as uncertified; §1.5 cites neither.
- The OAI26lib file that ResolutionInPositiveCharacteristicPartIV names for the shear was not opened; §1.5 is proved by its own route, checked above.

## Source issues

- none

## For the human reviewers

- none
