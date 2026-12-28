# Review of AbelianVarietiesOverFiniteFields (pull request #9835 at ec8eeec)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 60 changed lines since `8c4420f`. The change is one supplier addition, §1.9 at the end of Layer 1, which NeronModelsAndHeightsPartII §1.6 consumes. I checked its statements (a)–(d), its route and its four Checks by computation on `𝔾_m`, the norm-one torus, `𝔾_a`, `W_2`, an elliptic curve and `𝔾_m × E`, and opened each of its five supplier citations on `main`; all are sound and the numbering is untouched. Accepted with no finding. There are two small corrections: the torus step of the route uses the Tate module of a torus, which nothing it cites provides, and the roadmap's own lists do not record the new section's suppliers or its consumer. There are no format notes, and nothing is left for a human to decide.

## C01 — The torus step of the §1.9 route uses `V_ℓ T = X_*(T) ⊗ ℚ_ℓ(1)` and the Frobenius action on cocharacters, and nothing on its *Needs:* line provides either

Clause (b) for a group with a toric part rests on the formula in the route (lines 379–382), and an implementer has nowhere to take it from. None of the cited sections treats the Tate module of a torus: NeronModelsAndSemistableAbelianVarieties §2.3 is Chevalley's decomposition, AdelicAlgebraicGroups §2.4 gives only the count, and WeightsInEtaleCohomology §2.1 covers abelian varieties. No roadmap on `main` states it either; I searched for it by object. The count step has a smaller mismatch in its citation. The route writes `#T(𝔽_{q^r}) = det(q^r − φ^r | X_*(T) ⊗ ℚ)` with `φ` acting on cocharacters, while AdelicAlgebraicGroups §2.4 states `#T(𝔽_q) = |det(F* − 1 | X*(T) ⊗ ℚ)|` on characters. The two agree: for the norm-one torus over `𝔽_3` both give `4`, and for `Res_{𝔽_9/𝔽_3} 𝔾_m` both give `8`. But the text does not say that they agree.

The smallest repair is one clause in the route and two names on the *Needs:* line. The clause would say that `T` splits over `K^{sep}`, so evaluating cocharacters gives a Galois-equivariant isomorphism `X_*(T) ⊗ (K^{sep})^× ≅ T(K^{sep})`, hence `T(K^{sep})[ℓ^m] ≅ X_*(T) ⊗ μ_{ℓ^m}`. The *Needs:* line would name Tau Ceti `TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterLattice` and `TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterGaloisRepresentation`, both at the pin. A half-sentence would also help: writing `F* = qθ` with `θ` of finite order, the eigenvalue multisets of `θ`, `θ⁻¹` and `φ` coincide, so the two determinant forms are equal.

## C02 — The roadmap's lists do not record §1.9: neither the suppliers its *Needs:* line adds nor the roadmap that consumes it

Layer 1's Dependencies paragraph (line 408) and the supplier contracts (From Tau Ceti, line 2427; From supplier roadmaps, line 2456) name none of the five roadmaps that §1.9 newly needs: NeronModelsAndSemistableAbelianVarieties, ReductiveGroupsPartII, AdditivePolynomialsAndWoundUnipotentGroups, AdelicAlgebraicGroups and WeightsInEtaleCohomology. They also omit `TauCeti.GroupScheme.surjective_langMap`. Downstream consumers (lines 2067–2081) does not name NeronModelsAndHeightsPartII, whose §1.6 uses §1.9 (a)–(c). A reader of those lists therefore does not learn that Layer 1 now rests on five more roadmaps, or that §1.9 has a consumer. The *Needs:* line carries the edges, so scheduling is unaffected. The repair is to add lines inside those lists, which a supplier addition may do: a sentence at the end of the Dependencies paragraph, an entry per supplier and the Lang declaration in the contracts, and a consumer entry.

## Previous findings

- none: the previous report had no finding, no small correction and no format note.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.9 (a), count identity and root bound | `𝔾_m` over `𝔽_2`, `r = 1, 2`; norm-one torus over `𝔽_3` | `𝔾_m`: counts/q^r `1/2, 3/4`; `X − 1/2` gives `1/2, 3/4`, `|1/2|² = 1/4 ≤ 1/2`. Torus: `4/3, 8/9`; `X + 1/3` gives the same | holds | C01 (route only) |
| 1.9 (a), uniqueness by Möbius inversion | `P = X − 1/2` | `f(r) = −log(1 − 2^{−r}) = Σ_k 2^{−rk}/k`; `Σ_m μ(m) f(rm)/m = Σ_n 2^{−rn}/n · Σ_{m∣n} μ(m) = 2^{−r} = p_r` | holds; `P(0) ≠ 0` excludes the root `0` | none |
| 1.9 (a), range `r ≥ 1` | `r = 0`, `deg P ≥ 1` | `∏(1 − α⁰) = 0`, count `1` | `r = 0` would fail; excluded as stated | none |
| 1.9 (b), Frobenius on `V_ℓ` | `𝔾_m`; norm-one torus (`φ = −1`); `𝔾_a`; `W_2` over `𝔽_2` | `𝔾_m`: `1/q` → `X − 1/q`. Torus: `φ⁻¹q⁻¹ = −1/q` → `X + 1/q`. Unipotent: `p`-groups, `V_ℓ = 0`, `P = 1`; `#W_2 = 4^r = q^{2r}` | agrees with (a) | C01 |
| 1.9 (c), abelian variety | `q = 5`, `P_A = T² − 2T + 5` | `q⁻¹X²P_A(1/X) = X² − (2/5)X + 1/5`; roots `(1∓2i)/5`; `P(0) = 1/5`; `P(1) = 4/5 = 4/5`; `r = 2`: `1 + 6/25 + 1/25 = 32/25` | holds | none |
| 1.9 (c), parity in route | `2g` roots vs an odd number | `∏(1 − α^{−r}) = (−1)^{2g}∏(1 − α^r)/q^{rg}`; an odd count would flip the sign | "2g even" is needed and stated | none |
| 1.9 (d), multiplicativity | `𝔾_m × E` over `𝔽_5`, `a = 2` | count `4·4 = 16`, `d = 2`, `16/25`; `(4/5)(4/5) = 16/25` | holds | none |
| 1.9 route, Lang step | kernel `μ_2` (not connected) in squaring on `𝔾_m` over `𝔽_3` | `{±1} → {1}`, not onto | connectedness of `G′` needed; (d) has it | none |
| 1.9 route, torus count vs AdelicAlgebraicGroups §2.4 | norm-one torus over `𝔽_3`; `Res_{𝔽_9/𝔽_3}𝔾_m` | `det(3 − (−1)) = 4 = |−3 − 1|`; `det(3 − swap) = 8 = #𝔽_9^×` | values agree | C01 |
| Check 1 (`𝔾_m`, direction) | `q = 2` | `X − q`: `q² = 4 > 1/2`; also `1 − q^r ≠ 1 − q^{−r}` | true | none |
| Check 2 (`𝔾_a`, trivial) | any `q`, `r` | `q^r/q^r = 1`, `1/1 = 1`; `P = 1` | true | none |
| Check 3 (elliptic) | `q = 5`, `a = 2` | `X² − (2/5)X + 1/5 = 5⁻¹X²P_E(1/X)` | true | none |
| Check 4 (`ℤ/2`, non-example) | `d = 0`, `|α| ≤ q^{−1/2}` | counts `2`; `∏(1 − α^r) → 1` | true within the root bound of (a) | none |
| Conventions, Frobenius row (affected) | §1.9 vs the row | row: geometric Frobenius only as `π_A⁻¹` in 2.1; §1.9 says it is an exception | not misleading | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.9 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes | yes | commutative case for every smooth connected commutative group over a perfect field: `L = T × U`, `G/L` abelian |
| 1.9 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | (b) `H¹(𝔽_q, H) = 1` for smooth connected `H`; (c) surjectivity on points with `H′` connected |
| 1.9 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | yes | yes | over a perfect field (S) holds (4.3); (S) of dimension `n` gives `≅ 𝔸ⁿ` (4.2) |
| 1.9 | AdelicAlgebraicGroups §2.4 | yes | yes (value) | `#T(𝔽_q) = |det(F* − 1 | X*(T) ⊗ ℚ)|`, on characters; C01 |
| 1.9 | WeightsInEtaleCohomology §2.1 | yes | yes | geometric Frobenius is `π_A⁻¹` on `V_ℓ A`, weight `−1` |

- Filed text: none found.
- Change since the merge base: 60 insertions to `README.md` (§1.9), 0 deletions; no list line added; `Suggested.lean` unchanged; no layer or item removed, retitled or renumbered; §1.9 is the next free id after 1.8.
- Source locators checked against a text: 0. §1.9 cites no source, and the other 14 seeded targets lie in untouched text the change does not affect. Five supplier sections were resolved on `main`, all of them earlier in the merge order or on `main` (ReductiveGroupsPartII); none cites this roadmap.
- Library declarations opened at the pins: `TauCeti.GroupScheme.surjective_langMap` (`TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.lean`), `TauCeti.TateModule` (`TauCeti/Algebra/Module/Torsion/TateModule.lean`), Mathlib `FiniteField.algEquivExtension` (`Mathlib/FieldTheory/Finite/Extension.lean`), `TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterLattice` and `cocharacterGaloisRepresentation` (`TauCeti/Algebra/AlgebraicGroup/MultiplicativeType/Cocharacter.lean`).
- Dependency check: `depcheck: 166 roadmaps, 1130 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 8c4420fa5c26`.
- Automatic checks: all passed at this head in the worker's run. My own run of the gate finds nothing in any check, the dependency check, the supplier-gap check and the section check included, except three files it calls changes outside the folder: the three files of NeronModelsAndHeightsPartII. That is the roadmap this pull request adds, one of its own folders, so nothing changes outside them. `lake env lean` on `Suggested.lean`: four `declaration uses sorry` warnings, no error.
- Duplication by object: no roadmap on `main`, and none of NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFields (Parts I–III), FunctionFieldLeadingTerms or AbelianDualityOnTori at their open heads, states a Frobenius polynomial of a commutative group over a finite field or the Tate module of a torus. NeronModelsAndHeightsPartII §1.1 defines its fitted polynomial and its §1.6 derives the theorem from §1.9.
- Pull request text for this folder: "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes" holds (one section, before Layer 1's Examples). The 8 changed files all lie in folders the pull request owns.

Overlap check: read CurvesOverFiniteFields, FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli. Nothing is shared: CurvesOverFiniteFields' uniqueness from counts (its 1.11) is for `q`-Weil polynomials, not for polynomials with roots in the disc of radius `q^{−1/2}`, and the other two state no point count of tori or unipotent groups. No id this roadmap cites is dropped by an open pull request. No other pull request adds a §1.9 here. The one other open pull request changing this folder merges cleanly with this one.

Downstream use: NeronModelsAndHeightsPartII §1.6 (the theorem of its §1.1 (b) for every good group), 4 clauses: fitted polynomial exists and is unique → §1.9 (a) with Mathlib `FiniteField.algEquivExtension`; `G(Ω)[ℓ]` finite → §1.9 (b) plus that section's descent to the algebraic closure of `k` in `Ω`; characteristic polynomial of `σ_*` on `V_ℓ G(Ω)` → §1.9 (b); degree `2d` and `P(0) = q^{−d}` → §1.9 (c). The hypotheses agree: smooth, separated and quasi-compact is finite type.

Source independence: changed passages only. The 60 added lines cite no source text (their inputs are supplier sections), so 0 passages were compared with a source. The route and Checks share wording with NeronModelsAndHeightsPartII §§1.1 and 1.6 of the same pull request, which is the project's own text. Arrangement not compared (no layer added, removed or reordered).

Research link: The headlines are Waterhouse's elliptic list (Waterhouse 1969), the classification of isomorphism classes in an isogeny class by ideals of orders (Deligne 1969, Centeleghe–Stix 2015, Marseglia 2018) and polarizations (Howe 1995). §1.9 is the Frobenius-polynomial input of the local Euler factors in the Birch–Swinnerton-Dyer formula over global function fields (NeronModelsAndHeightsPartII §1.6, used in its §2.2). Rests on the README's Summary and References and on that roadmap.

Scope: mainstream mathematics — headline sources Waterhouse (Ann. Sci. ÉNS (4) 2, 1969), Deligne (Invent. Math., 1969), Howe (Trans. AMS 347, 1995), venues read from the cached texts. No cited author matches the pull request's author. §1.9 is the standard point-count theorem from Chevalley's and Lang's theorems.

## Not verifiable

- The 14 seeded targets other than 1.9 lie in untouched text the change does not affect; this review of a change did not read them again.
- The venues of the sources behind the cited supplier sections (Conrad for Chevalley's theorem, Milne's *Algebraic Groups* for Lang's theorem, Dudas–Michel for the torus count) were not opened; §1.9 itself cites none of them.
- Centeleghe–Stix: the cache holds the arXiv text, so its journal venue was not verified.

## Source issues

- none

## For the human reviewers

- none
