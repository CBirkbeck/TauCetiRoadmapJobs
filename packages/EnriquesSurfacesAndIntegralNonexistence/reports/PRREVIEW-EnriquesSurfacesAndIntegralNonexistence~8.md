# Review of EnriquesSurfacesAndIntegralNonexistence (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `e63e000`. The change replaces the declared α₂ nonlifting contract by a citation of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 (b), which this pull request adds; I checked that section's statement and proof at this head, its fit with §8.2 (L = α₂ over an algebraically closed field of characteristic two), the changed *Needs:* and Layer 8 Dependencies lines, the new supplier-contract entry and the count of remaining contracts. There is no finding; two small corrections (one about untouched text) and no format note, none blocking. One gap in DI21's own proof of Proposition 4.2 is recorded under source issues and does not affect the route used here. One question of scope, on unchanged text, is left to the human reviewers.

## C01 — Five supplier contracts inherited from `main` are still declared, and one of them is partly stated on `main` already

§§2.3, 3.2, 3.3, 3.13, 8.2, 8.3 and 8.4 still rest on statements no roadmap owns: numerical-contraction-descent, picard-flatness-betti, one-obstruction-regularity, differential-w2-nonlifting and fontaine-low-degree-hodge, each a "What … must provide" paragraph under "Supplier extension contracts" (README lines 1899–1915). The changed §8.2 line keeps the picard-flatness-betti token, which it did not introduce. The repair is the one this pull request applies to the α₂ contract: state each in its supplier as a new section at the end of the right layer and cite it, or state it here when it is special to Enriques surfaces.

For numerical-contraction-descent the field case can be cited now. AlgebraicModuliForArithmeticGeometryPartII §3.7 (descent of contractions under constant Num, SCH23 Theorem 1.3), §§4.8–4.10 (fibre dual graphs, reducible-fibre points, labels, SCH23 Theorem 2.1) and §§0.3, 1.1, 1.3 state it, and that roadmap's Downstream consumers paragraph says so by name; only the family version with flat Pic^τ would remain declared.

## C02 — Untouched text: the README and `Suggested.lean` name pins the manifest no longer uses, and two library line numbers have moved

A reader who opens the cited lines at the pinned library finds other code. The manifest pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`; "Exact supplier contracts" (README lines 1862 and 1870) and the module docstring of `Suggested.lean` (lines 15–16) name `1b1ccf4` and `2fd255d`. At `f98bd9c`, "`TauCeti/NumberTheory/LocalField/SquareClass.lean` line 128" (README line 1895) lies in the docstring of `natCard_squareClassGroup_dyadic`, while `card_squareClasses_padic_two` is declared at line 136; "`TauCeti/LinearAlgebra/IntegralLattice/Basic.lean` lines 63–73" (line 1870) starts inside the `IntegralLattice` structure, which opens at line 58. The declarations exist. Citing the file and the declaration name without line numbers, and updating or dropping the hashes, would fix it; this is for a separate pull request.

## Verified sound

### Adversarial table

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §8.2 route (changed): apply §R07.6.12 (b) to L = α₂ | p = 2, n = 1, supersingular Y | L_lr = 0, L_ll = α₂ = W_1^1; b₁ = 0 = 2(h¹(O) − h²(O)) = 2(1 − 1) | Hypotheses of (b) and DI21 Thm 4.3 met; none |
| §8.2: W₂-lift of Y gives finite flat lift of α₂ | R = W₂(k), Henselian, dimension 0 | Pic⁰ = Pic^τ = α₂, reduced part 0; proper flat component with finite closed fibre is finite flat | Matches supplier's hypothesis (finite flat 𝒢, closed fibre ≅ G); none |
| Supplier §R07.6.12, binomial step | (p,n) = (2,1), (2,2), (3,1), (3,2) | C(2,1)=2; v₂C(4,s)=2,1,2; C(3,s)=3,3; v₃C(9,s)=1 only at s=3,6; formula n − v_p(s) | Survivors mod p² are s = jp^{n−1}, 0<j<p; none |
| Supplier §R07.6.12, (u+pD)^{pⁿ} = u^{pⁿ} | n = 1, p = 2 | cross term 2·u·2D = 4uD = 0, (2D)² = 0 in W₂ | Holds for n ≥ 1; none |
| Supplier §R07.6.12, degree contradiction | p = 2, n = 1: b = b₀ + b₁x | Δb − b⊗1 − 1⊗b = −b₀(1⊗1), degree 0; right side x⊗x, degree 2 | No b exists; none |
| Supplier §R07.6.12, p-torsion of base | perfect k; k[ε]/ε² | p(a₀,a₁) = (0,a₀^p): kernel V(k), image V(k^p), equal iff k perfect; over k[ε], p = 0 and constant lift exists | Perfectness used and present; algebraically closed k is perfect |
| Supplier (b): summand of L_ll is a factor of L | local L | local ⇒ L = L_lr ⊕ L_ll (R07.2.1, rr and rl parts zero) | Retraction exists; none |
| Contract entry (changed) vs DI21 Prop. 4.2 | ground field | DI21: perfect k (p. 15); entry: algebraically closed; supplier: perfect | Entry a special case of both; none |
| "These five Part II contracts" (changed) | count of paragraphs and tokens | 5 "must provide" paragraphs; 5 distinct gap slugs in the README; 0 occurrences of the closed slug | Count right; C01 |
| Layer 8 Dependencies (changed) | against §8.2 *Needs:* | both name R07.1 and §R07.6.12 and keep picard-flatness-betti | Consistent; none |
| DI21 Prop. 4.2 proof, uniqueness of algebra lift | W₂[T]/(T^p − p) | lift t = a₁T + … gives t^p = a₁^p·p ≠ 0, so not ≅ W₂[T]/(T^p) | Source gap; supplier's proof allows x̃^{pⁿ} = pa |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.2 route and *Needs:* | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 (b) | yes, at this head (new, last unit of Layer R07.6; absent on `main`) | yes: perfect k, finite commutative local L with α_{pⁿ} summand of L_ll, no finite flat W₂(k)-lift; covers L = α₂ | its *Needs:* R07.2.1, R07.2.4 exist and state the decomposition and W_1^n |
| §8.2 *Needs:* | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1 | yes (Layer R07.1, incl. R07.1.34 Oort–Tate) | yes | unchanged item |
| §8.2 *Needs:* | AlgebraicModuliForArithmeticGeometry §7.6.1–§7.6.1a | yes | yes: relative Picard sheaf, base change | unchanged item |
| §8.2 *Needs:* | ComplexComparisonPartII C3.2d.2 | yes | yes: relative Picard algebraic space | unchanged item |
| §8.2 *Needs:* | SchemeAndStackFoundations §§4.1–4.6 | yes | yes: thickenings and deformation theory | unchanged item |
| Layer 8 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1, §R07.6.12 | yes | yes, as above | none |

### Counts

- Previous review (same head): accepted, no finding to repair. Its remark on unstated merge order is not repeated: the six other pull requests that conflict here (#4172, #4186, #4189, #4349, #4355, #4396) carry one identical README and the five later ones contain #4172's commits; #4629 contains #4628, which contains #4172. The description's order (this → #4172 → #4628) covers the chain.
- Source locators checked: 3 in the changed text, DI21 Proposition 4.2 (printed pp. 15–16; DI21 lines 677–718), Theorem 4.3 with proof (pp. 16–17; lines 724–752). No target of the seeded sample lies in a changed or affected passage.
- Record: README at the merge base against the head: 9 layers kept, 0 headings removed or retitled, 0 items removed; one contract paragraph removed, its content now the citation. `Suggested.lean` unchanged.
- Library at the pin (Tau Ceti `f98bd9c`): `card_squareClasses_padic_two`, `natCard_squareClassGroup_dyadic` (SquareClass.lean) and `IntegralLattice` (Basic.lean) opened.
- Elaboration of `Suggested.lean`: 4 `declaration uses sorry` warnings (lines 51, 69, 117, 123), 0 errors.
- Automatic checks rerun: all counters 0 except the one set aside below. Dependency check: `depcheck: 30 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The pull request changes 19 files, all READMEs of its own 19 folders; trial merge of this head with `main` is clean.
- Duplication: a search of the roadmaps on `main` and at the open heads finds the W₂ nonlifting of α_{pⁿ} only in FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 and its use in §8.2 here.
- Overlap check: read EnriquesSurfaces, K3Surfaces, K3SurfacesAndSymplecticBoundedness; nothing shared with the changed passages. The α_{pⁿ} nonlifting has one owner, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12. No open pull request drops an id this README cites.

Source independence: changed passages only; 3 passages compared with 1 source (DI21 Proposition 4.2 and Theorem 4.3), longest shared run 4 words ("as a direct summand", forced by the mathematics); largest share SCH23, 99 of 127 linked locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 8 and the integral endpoint carry Schröer's theorem that there is no Enriques surface over ℤ (SCH23, 2020) and the W₂ nonlifting of supersingular and exceptional Enriques surfaces (Schröer, DI21, 2019, §§4 and 7; Ekedahl–Shepherd-Barron, ESB21). Rests on the README's summary and on DI21 §4, read here.

## Not verifiable

- CDL2021, BM1977 and Fontaine are waived, CD89 and LLR04 uncertified; no locator into them is changed.
- The seeded sample was not read: none of its fifteen targets lies in a changed or affected passage.

Automatic checks set aside as false positives: the check for changes outside the roadmap's folder, when rerun for this folder alone, reports README changes in sibling folders that are this pull request's own and have reviews of their own.

## Source issues

- **Gap** in DI21 at Proposition 4.2, proof, printed p. 16: the source says vanishing of Ext¹(Ω¹, H̄) makes all W₂-lifts of the truncated polynomial algebra isomorphic; it should be allowed that t^{pⁿ} lies in pH, since W₂[T]/(T^p − p) is another lift; affects the proof.

## For the human reviewers

- Scope, unchanged text: README line 5 says both nonexistence theorems rest on two classification results beyond SCH23; line 1332 calls the Layer 5 exclusions "a new proof target", with no source cited that proves them.
