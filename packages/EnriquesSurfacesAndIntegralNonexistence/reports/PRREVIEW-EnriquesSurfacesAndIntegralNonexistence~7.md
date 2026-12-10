# Review of EnriquesSurfacesAndIntegralNonexistence (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `e63e000`. The change drops the declared α₂ nonlifting contract and cites FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 (b) instead, a section this pull request adds. I checked that section at this head against DI21 Proposition 4.2 and against its use in §8.2 (L = α₂ over an algebraically closed field of characteristic two), and also checked the changed *Needs:* and Layer 8 Dependencies lines, the new supplier-contract entry and the count of the remaining contracts. There is no finding: three small corrections (two of them about text the change did not touch) and no format notes, none blocking. One gap in DI21's own proof of Proposition 4.2 is recorded under source issues; the supplier's proof does not depend on it. The one question for the human reviewers concerns unchanged text.

## C01 — Five supplier contracts inherited from `main` are still declared as gaps

The roadmap still asks other roadmaps for numerical-contraction-descent, picard-flatness-betti, one-obstruction-regularity, differential-w2-nonlifting and fontaine-low-degree-hodge. They appear as "What … must provide" paragraphs under "Supplier extension contracts" (README lines 1899–1915) and as tokens in §§2.3, 3.2, 3.3, 3.13, 8.2, 8.3, 8.4 and the Layer 8 Dependencies. Until each is stated somewhere, §§2.3, 3.2–3.3, 3.13 and 8.2–8.4 rest on statements that no roadmap owns. The change keeps the picard-flatness-betti token in the §8.2 line it rewrites, but did not introduce it. The fix for each is the same as for the contract this pull request closes: state it in the named supplier as a new section at the end of the right layer and cite it, or state it here if it is special to Enriques surfaces.

For one of the five, part of the work is already on `main`. AlgebraicModuliForArithmeticGeometryPartII §3.7 (descent of contractions under constant Num, SCH23 Theorem 1.3), §§4.8–4.10 (fibre dual graphs, reducible-fibre points and labels, SCH23 Theorem 2.1) and §§0.3, 1.1 and 1.3 (the field and relative numerical group) state the field part of numerical-contraction-descent. Its Downstream consumers paragraph says so and names this roadmap. That part can be cited now, so the contract would shrink to the family version with flat Pic^τ.

## C02 — Five other open pull requests conflict with this head in this README, and no order is stated for them

When two of these merge, the second has to redo its edits to this README, and the description does not say which one gives way. #4186, #4189, #4349, #4355 and #4396 each change `TauCetiRoadmap/EnriquesSurfacesAndIntegralNonexistence/README.md` and conflict with this head; each merges cleanly with the others. The description's shared-folder line for this folder orders only #4172 and #4628, and its prose covers #4628 and #4629. Add the five to that line ("this pull request → #4172 → …"), or say that whichever merges second takes `main` and re-applies only its own change.

## C03 — Untouched text: the README and `Suggested.lean` name pins the manifest no longer uses, and two library line numbers have moved

A reader who opens the cited lines at the pinned library finds other code. The manifest on `main` and at this head pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. The README (Exact supplier contracts, lines 1862 and 1870) and the module docstring of `Suggested.lean` (lines 15–16) still name `1b1ccf4` and `2fd255d`.

At `f98bd9c`, "`TauCeti/NumberTheory/LocalField/SquareClass.lean` line 128" (README line 1895) falls inside the docstring of `natCard_squareClassGroup_dyadic`, and `card_squareClasses_padic_two` is at line 136. "`TauCeti/LinearAlgebra/IntegralLattice/Basic.lean` lines 63–73" (line 1870) points into the middle of the five-field `IntegralLattice` structure, which now runs over lines 58–68. The declarations themselves still exist. Cite file and declaration name without line numbers, and update or drop the commit hashes. This is for a separate pull request.

## Verified sound

### Adversarial table

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §8.2 route (changed): apply §R07.6.12 (b) to L = α₂ | p = 2, n = 1; supersingular Y | L_lr = 0, L_ll = α₂ = α_{2¹}, a summand; h¹(O)=h²(O)=1, b₁ = 0 = 2(1−1) | Hypotheses of (b) and of DI21 Theorem 4.3 hold; none |
| §8.2: "a W₂-lift would induce a finite flat lift of α₂" | R = W₂(k), Henselian of dimension 0 | Pic⁰ = Pic^τ = α₂, reduced part 0; proper flat identity component with finite closed fibre is finite flat | Holds (via gap:picard-flatness-betti, inherited); none |
| Supplier §R07.6.12, binomial step | (p,n) = (2,1), (2,2), (3,1), (3,2) | v₂C(4,s) = 2,1,2 (s=1,2,3); v₃C(9,s) = 1 only at s = 3, 6; v_p = n − v_p(s) | Only s = jpⁿ⁻¹ survive mod p²; none |
| Supplier §R07.6.12, base | W₂(k) vs k[ε]/ε²; perfect vs imperfect k | k[ε]: constant lift exists, p = 0; W₂(k): p-torsion V(k) equals pW₂(k) = V(k^p) iff k perfect | Algebraically closed k is perfect; none |
| Supplier first Check (Oort–Tate witness, n = 1) | α₂ over W₂(k) | α₂ has pair (0,0); lift a,b ∈ 2W₂ ⇒ ab ∈ 4W₂ = 0; w₂ = 2·unit ≠ 0 | Consistent with R07.1 citation; none |
| Supplier "direct factor, not subquotient" Check | supersingular E[p], order p² | α_p × α_p killed by F; ker F_E has order p | E[p] has no α_p factor; consistent with §8.2's need |
| Contract entry (changed, README line 1890) vs DI21 Prop. 4.2 | ground field | DI21 sets k perfect (p. 15); entry says algebraically closed; supplier says perfect | Entry is a special case of both; none |
| "These five Part II contracts" (changed) | contract paragraphs; inherited gaps | 5 paragraphs (lines 1899, 1909, 1911, 1913, 1915); 5 slugs inherited | Count right; C01 |
| Layer 8 Dependencies (changed) | against §8.2 and §8.3 *Needs:* | both list R07.1 and §R07.6.12 for §8.2; §8.3 cites §8.2 only | Consistent; none |
| Headline `firstLattice_discriminant_group` | Gram matrix of 6.1 | det −4; Smith form 1⁸, 2² ⇒ (ℤ/2)², order 4, exponent 2 | Holds; unchanged |
| Headline `secondLattice_discriminant_group` | D₈(−1) ⊕ U | det −4; Smith form 1⁸, 2² | Holds; unchanged |
| Headline `dyadic_square_classes` | units mod 8, valuation parity | ±1, ±5 ≡ 1, 7, 5, 3 mod 8, distinct; times 2^a gives 8 classes | Holds; unchanged |
| Headline `positive_cone_decomposition` | U part: h = d = e + f | h² = 2 > 0; d₁ = e, d₂ = f, squares 0, pairings with h equal 1 | Witness satisfies conclusion; unchanged |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.2 route and *Needs:* | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 (b) | yes, at this head (added here, end of Layer R07.6) | yes: perfect k, finite commutative local L with α_{pⁿ} summand of L_ll; covers L = α₂ | its Needs R07.2.1, R07.2.4 exist; proof checked |
| §8.2 *Needs:* | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1 | yes (Layer R07.1; R07.1.34 Oort–Tate) | yes: α₂, Cartier duality, Oort–Tate | unchanged item |
| §8.2 *Needs:* | AlgebraicModuliForArithmeticGeometry §7.6.1–§7.6.1a | yes | yes: relative Picard sheaf and rigidified representatives | unchanged item |
| §8.2 *Needs:* | ComplexComparisonPartII C3.2d.2 | yes | yes: relative Picard algebraic space | unchanged item |
| §8.2 *Needs:* | SchemeAndStackFoundations §§4.1–4.6 | yes | yes: thickenings, deformation functors, obstructions | unchanged item |
| Layer 8 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1, §R07.6.12 | yes | yes, as above | none |

### Counts

- Previous review (of the earlier pull request): accepted with no open finding; nothing to repair.
- Source locators checked: 3 of the changed text, DI21 Proposition 4.2 (printed pp. 15–16; DI21 lines 668–718), Theorem 4.3 and proof (pp. 16–17; lines 724–752), Theorem 7.2 proof (p. 24; lines 1035–1042). No seeded-sample target falls in a changed or affected passage.
- Record: merge-base README against head: 9 layers kept, 0 headings removed or retitled, 0 items removed; only a gap contract paragraph is removed. Section ids: §R07.6.12 is new (no occurrence on `main`).
- Library at the pin (Tau Ceti `f98bd9c`): `card_squareClasses_padic_two` (SquareClass.lean), `exists_eq_neg_one_pow_mul_five_pow_mul_sq` and `isSquare_coe_iff_mem_unitsPrincipal_three` (SerreSigns.lean), `IntegralLattice` (Basic.lean), `FiniteLocallyFreeCommAffineGroupSchemeCat.cartierDuality` (CartierDuality/FiniteLocallyFree.lean) opened; all exist.
- Elaboration of `Suggested.lean` (unchanged): 4 `declaration uses sorry` warnings (lines 51, 69, 117, 123), 0 errors.
- Automatic checks: the worker's run passed every check; rerun here, every counter 0 except the one set aside below. Dependency check: `depcheck: 30 roadmaps, 150 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No change outside the pull request's own folders.
- Duplication: no roadmap on `main` or at an open head states DI21 Proposition 4.2. FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.1.34's Checks give nonlifting of α_p to ℤ_p only; FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII (Dieudonné displays) does not state it.
- Overlap check: read EnriquesSurfaces, K3Surfaces, K3SurfacesAndSymplecticBoundedness; nothing shared with the changed passages. The α_{pⁿ} nonlifting is owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 and cited here. No open pull request drops an id this README cites.

Source independence: changed passages only; 4 passages compared with 1 source (DI21 Proposition 4.2 and Theorem 4.3). The longest shared run is "as a direct summand" (4 words, forced by the mathematics). Largest share SCH23, 99 of 127 linked locators. The arrangement was not compared again: no layer was added, removed or reordered.

Research link: Layer 8 and the integral endpoint carry Schröer's theorem that no Enriques surface exists over ℤ (SCH23) and the W₂ nonlifting of supersingular and exceptional Enriques surfaces (Schröer, DI21, §§4 and 7; Ekedahl–Shepherd-Barron, ESB21). This rests on the README's summary and on DI21, which I read.

## Not verifiable

- CDL2021, BM1977 and Fontaine are waived, and CD89 and LLR04 are uncertified; no locator into them changed.
- The seeded sample was not read again: none of its fifteen targets lies in a changed or affected passage.

Automatic checks set aside as false positives: the check for changes outside the folder, run by hand, flags the README changes in fifteen sibling folders that are this pull request's own and are reviewed separately.

## Source issues

- **Gap** in DI21 at Proposition 4.2, proof, printed p. 16: the source says that Ext¹(Ω¹, H̄) = 0 makes every W₂-lift of k[T]/(T^{pⁿ}) isomorphic to W₂[T]/(T^{pⁿ}); it should be noted that T¹ = H̄ ≠ 0 here (W₂[T]/(T^p − p) is another lift), so t^{pⁿ} ∈ pH must be allowed, as FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 does; affects the proof.

## For the human reviewers

- Scope, unchanged here: README line 5 says both nonexistence theorems rest on two classification results beyond SCH23; line 1332 calls the §5.7 exclusions "a new proof target", citing no source that proves them.
