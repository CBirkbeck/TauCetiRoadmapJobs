# Review of AbelianVarietiesOverFiniteFields (pull request #9835 at ec8eeec)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 60 changed lines since `8c4420f`. The change is one supplier addition, §1.9 at the end of Layer 1, used by NeronModelsAndHeightsPartII §1.6. I recomputed statements (a)–(d), the route and the four Checks on `𝔾_m`, the norm-one torus, `𝔾_a`, an elliptic curve and `𝔾_m × E`, and opened its five supplier citations on `main` and its three library declarations at the pins; all hold, and the existing numbering is untouched. Accepted with no finding. There are two small corrections, neither blocking: the torus step of the route rests on the Tate module of a torus, which nothing on the *Needs:* line provides, and the roadmap's own lists do not record the new section's suppliers or its consumer. No format notes; nothing is left for a human to decide.

## C01 — The torus step of the §1.9 route uses `V_ℓ T = X_*(T) ⊗ ℚ_ℓ(1)` and the Frobenius action on cocharacters, and the *Needs:* line names nothing that gives either

An implementer of clause (b) for a group with a toric part has no cited statement to take the formula of the route from (lines 379–382). NeronModelsAndSemistableAbelianVarieties §2.3 is the Chevalley decomposition, AdelicAlgebraicGroups §2.4 gives only the order of `T(𝔽_q)`, and WeightsInEtaleCohomology §2.1 treats abelian varieties; a search of the roadmaps on `main` and at the open heads for the Tate module of a torus found only this passage. The cited count also differs in form from the one written: the route has `det(q^r − φ^r | X_*(T) ⊗ ℚ)` with `φ` on cocharacters, AdelicAlgebraicGroups §2.4 has `|det(F* − 1 | X*(T) ⊗ ℚ)|` on characters. They agree (norm-one torus over `𝔽_3`: `3 − (−1) = 4 = |−3 − 1|`; `Res_{𝔽_9/𝔽_3} 𝔾_m`: `det(3 − swap) = 8 = #𝔽_9^×`), but the text does not say why.

The smallest repair is one clause and two names. The clause: `T` splits over `K^{sep}`, so evaluation of cocharacters is a Galois-equivariant isomorphism `X_*(T) ⊗ (K^{sep})^× ≅ T(K^{sep})`, hence `T(K^{sep})[ℓ^m] ≅ X_*(T) ⊗ μ_{ℓ^m}`; and, writing `F* = qθ` with `θ` of finite order, `θ`, `θ⁻¹` and `φ` have the same eigenvalues with multiplicity, so the two determinants are equal. The names, both at the pin, for the *Needs:* line: Tau Ceti `TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterLattice` and `TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterGaloisRepresentation`.

## C02 — The roadmap's lists do not record §1.9: neither its five new supplier roadmaps nor the roadmap that uses it

A reader of Layer 1's Dependencies (line 408) or of the supplier contracts (From Tau Ceti, line 2427; From supplier roadmaps, line 2456) does not learn that Layer 1 now rests on NeronModelsAndSemistableAbelianVarieties §2.3, ReductiveGroupsPartII §RG2.3.7, AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3, AdelicAlgebraicGroups §2.4, WeightsInEtaleCohomology §2.1 and `TauCeti.GroupScheme.surjective_langMap`: none of these is named anywhere in the README outside §1.9. Downstream consumers (line 2067) does not name NeronModelsAndHeightsPartII, whose §1.6 uses §1.9 (a)–(c). The *Needs:* line carries the edges, so nothing is scheduled wrongly. The repair is lines inside those lists, which a supplier addition may add: a sentence at the end of the Dependencies paragraph, an entry for each supplier and for the Lang declaration in the contracts, and a consumer entry.

## Previous findings

- The previous review of this head had no finding. Its two small corrections (the torus step; the lists) stand at this unchanged head and are C01 and C02 above: not repaired, not blocking.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.9 (a), count identity and root bound | `𝔾_m` over `𝔽_2`, `r = 1, 2`; norm-one torus over `𝔽_3`, `r = 1, 2` | `𝔾_m`: `1/2, 3/4`; `X − 1/2` gives `1/2, 3/4`; `1/2 ≤ 2^{−1/2}`. Torus: `4/3, 8/9`; `X + 1/3` gives `4/3, 8/9` | holds | none |
| 1.9 (a), uniqueness (Möbius) | `P = X − 1/2`, general `r` | `f(r) = Σ_k 2^{−rk}/k`; `Σ_m μ(m)f(rm)/m = Σ_n 2^{−rn}/n·Σ_{m∣n} μ(m) = 2^{−r} = p_r` | holds; double series absolutely convergent | none |
| 1.9 (a), degenerate | trivial group `d = 0`; `r = 0` | trivial: counts `1`, `P = 1`, empty product `1`. `r = 0`: `∏(1 − α⁰) = 0 ≠ 1` when `deg P ≥ 1` | `r ≥ 1` as stated is needed | none |
| 1.9 (b), Frobenius on `V_ℓ` | `𝔾_m`; norm-one torus (`φ = −1`); `𝔾_a` | `𝔾_m`: arithmetic `q`, geometric `1/q`. Torus: `(−1)⁻¹/3 = −1/3`. `𝔾_a`: `p`-group, `V_ℓ = 0`, `P = 1` | agrees with (a) | C01 (route) |
| 1.9 (c), abelian variety | `q = 5`, `P_A = T² − 2T + 5` | `X² − (2/5)X + 1/5`; value at `0`: `1/5`; at `1`: `4/5 = 4/5`; `r = 2`: roots squared `(−3∓4i)/25`, product `800/625 = 32/25` | holds | none |
| 1.9 (c), parity in the route | `2g` roots | `∏(1 − α^{−r}) = (−1)^{2g}∏(1 − α^r)/q^{rg}`; an odd number of roots would change the sign | evenness needed and stated | none |
| 1.9 (d), multiplicativity | `𝔾_m × E` over `𝔽_5`, `a = 2` | count `4·4 = 16`, `d = 2`: `16/25`; `(1 − 1/5)(4/5) = 16/25` | holds | none |
| 1.9 route, Lang step | squaring on `𝔾_m` over `𝔽_3`, kernel `μ_2` | `{±1} → {1}`, misses `−1` | connected `G′` needed; (d) and the route have it | none |
| 1.9 route, torus count against AdelicAlgebraicGroups §2.4 | norm-one torus over `𝔽_3`; `Res_{𝔽_9/𝔽_3}𝔾_m` | `4 = |−3 − 1|`; `det(3 − swap) = 9 − 1 = 8` | equal values, different form | C01 |
| Check 1 (`𝔾_m`) | `q = 2` | `X − q`: `q² = 4 > 1/2`, bound fails; `1 − 2 = −1 ≠ 1/2` | true, separates conventions | none |
| Check 2 (`𝔾_a`, trivial) | any `q, r` | `q^r/q^r = 1`; `1/1 = 1` | true | none |
| Check 3 (elliptic) | `q = 5`, `a = 2` | `5⁻¹X²(X⁻² − 2X⁻¹ + 5) = X² − (2/5)X + 1/5` | true | none |
| Check 4 (`ℤ/2`) | `d = 0` | counts `2` for all `r`; `∏(1 − α^r) → 1` when all `|α| < 1` | true | none |
| Conventions, Frobenius row (affected) | row against §1.9 | row allows geometric Frobenius only as `π_A⁻¹` in 2.1; §1.9 declares itself the exception | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.9 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes (on `main`; unchanged by this pull request) | yes | commutative case stated for every smooth connected commutative group over a perfect field: `L = T × U`, quotient abelian |
| 1.9 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | (b) `H¹(𝔽_q, H) = 1`, (c) surjectivity on points with `H′` connected |
| 1.9 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | yes | yes | 4.3: (S) over a perfect field; 4.2: (S) of dimension `n` gives `𝔸ⁿ` |
| 1.9 | AdelicAlgebraicGroups §2.4 | yes | yes (value) | `#T(𝔽_q) = |det(F* − 1 | X*(T) ⊗ ℚ)|`, on characters; C01 |
| 1.9 | WeightsInEtaleCohomology §2.1 | yes | yes | geometric Frobenius on `V_ℓ A` is `π_A⁻¹`, weight `−1` |

- Filed text: none found.
- Change: 60 insertions in `README.md` (§1.9, after 1.8 and before Layer 1's Examples), 0 deletions; no list line; `Suggested.lean` and `metadata.toml` unchanged; no layer or item removed, retitled or renumbered; no fingerprint change. No hidden text or HTML comment in the added lines.
- Source locators checked against a text: 0. §1.9 cites no source (its statement is derived in its route from the sections of its *Needs:* line); the other 14 seeded targets lie in untouched, unaffected text. Cross-roadmap citations resolved: 5, all on `main`, none citing this roadmap back.
- Library declarations opened at the pins: `TauCeti.GroupScheme.surjective_langMap` (`TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.lean`), `TauCeti.TateModule` (`TauCeti/Algebra/Module/Torsion/TateModule.lean`), Mathlib `FiniteField.algEquivExtension` (`Mathlib/FieldTheory/Finite/Extension.lean`), `TauCeti.MultiplicativeTypeCommHopfAlgCat.cocharacterGaloisRepresentation` (`TauCeti/Algebra/AlgebraicGroup/MultiplicativeType/Cocharacter.lean`).
- Dependency check: `depcheck: 168 roadmaps, 1162 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c4420fa5c26`. Elaboration of `Suggested.lean`: four `declaration uses sorry` warnings, no error. The worker's automatic checks all passed at this head; my own run differs only in listing the three files of NeronModelsAndHeightsPartII, the roadmap this pull request adds, as outside the folder.
- Duplication by object: no roadmap on `main` or at an open head states a Frobenius polynomial of a general smooth connected commutative group over a finite field; NeronModelsAndHeightsPartII §§1.1 and 1.6 (same pull request) cite §1.9 for it and do not restate it. No Mathlib or Tau Ceti declaration states it.
- Pull request text for this folder: "new sections at the end of a layer, cited from this roadmap; … nothing else in those folders changes" agrees with the head.

Overlap check: read CurvesOverFiniteFields, FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli; nothing shared (CurvesOverFiniteFields recovers `q`-Weil polynomials of curves from counts, not polynomials of commutative groups with roots in the disc of radius `q^{−1/2}`; the other two state no point counts of tori or unipotent groups). No cited id is dropped by an open pull request; no other pull request adds a §1.9 here; the one other open pull request that changes this folder merges cleanly with this one.

Downstream use: NeronModelsAndHeightsPartII §1.6, 4 clauses: unique fitted polynomial → §1.9 (a); finiteness of `ℓ`-torsion → §1.9 (b); characteristic polynomial of geometric Frobenius on `V_ℓ` → §1.9 (b); degree `2d` and constant term `q^{−d}` for abelian varieties → §1.9 (c).

Source independence: changed passages only; the 60 added lines cite no source, so 0 passages were compared with a source; arrangement not compared (no layer added, removed or reordered).

Research link: The headlines are Waterhouse's elliptic list (Waterhouse 1969), the classification of isomorphism classes in an isogeny class by ideals of orders (Deligne 1969, Centeleghe–Stix 2015, Marseglia 2018) and polarizations (Howe 1995). §1.9 is the Frobenius-polynomial input of the local Euler factors in the Birch–Swinnerton-Dyer formula over global function fields (NeronModelsAndHeightsPartII §1.6, used in its §2.2). Rests on the README's Summary and References and on that roadmap.

Scope: mainstream mathematics — headline sources Waterhouse (Ann. Sci. ÉNS (4) 2, 1969), Deligne (Invent. Math., 1969), Howe (Trans. AMS 347, 1995), venues read from the cached texts. No cited author matches the pull request's author. §1.9 is the standard point-count theorem from Chevalley's and Lang's theorems.

## Not verifiable

- The 14 seeded targets other than 1.9 lie in untouched text the change does not affect; a review of the change does not read them again.
- The sources behind the cited supplier sections (Conrad for Chevalley's theorem, Milne for Lang's theorem, Dudas–Michel for the torus count) were not opened; §1.9 cites none of them itself.

## Source issues

- none

## For the human reviewers

- none
