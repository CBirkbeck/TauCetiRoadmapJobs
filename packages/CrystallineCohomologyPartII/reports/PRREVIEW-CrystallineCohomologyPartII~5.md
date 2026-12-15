# Review of CrystallineCohomologyPartII (pull request #6510 at 39a3c85)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 56 changed lines since `d31cf75`. It checked the new §4.7 (Gros's logarithmic Chern classes, Gysin morphism, blow-up, self-intersection, key and Riemann–Roch formulas, and the comparison with the crystalline realization) against Gros at all 25 of its locators, checked its nine supplier citations against the cited sections, and checked the bookkeeping lines the change adds. One finding blocks acceptance. The comparison of logarithmic with crystalline Chern and cycle classes holds under only one of the two standard sign conventions for the product on logarithmic Hodge–Witt cohomology, and §4.7 does not say which one it uses. There are also three small corrections (one about untouched text) and one format note, and one fact about where §4.7 is placed is left for the human reviewers.

## R01 (P2) — The comparison in §4.7 holds under only one of the two standard sign conventions for the product on logarithmic Hodge–Witt cohomology, and the section does not fix the convention

The second paragraph of §4.7 (line 1011) says that the map H^i(X_ét, W_nΩ^i_log) → H^{2i}(X, W_nΩ^•) "induced by the inclusion W_nΩ^i_{X,log}[−i] → W_nΩ^•_X … commutes with pullback and with products". Several later statements depend on this claim:
- the identification of the images of c_i(E) with the crystalline Chern classes;
- step 3 of the proof route;
- the comparison of cycle classes (line 1019);
- the P³ Check (line 1047).

Suppose log cohomology carries the plain cup product (Čech cochains multiplied by the wedge product with no sign, which is what H^a(F) × H^b(G) → H^{a+b}(F ⊗ G) gives for sheaves) and H^i(F) is identified with H^{2i}(F[−i]) without a sign. Then the map is multiplicative only up to (−1)^{ij} on H^i(W_nΩ^i_log) × H^j(W_nΩ^j_log). Under that reading:
- the image of c_i(E) is (−1)^{i(i−1)/2}·c_i^crys(E);
- the image of cl_log(Z) is (−1)^{c(c−1)/2} times the crystalline cycle class;
- the P³ Check gives −h³, of trace −1.

**Evidence.** In the Stacks project, formula (20.25.3.2) (Cohomology, §20.25, book p. 1842) puts the sign ε(n, m, p, r) = (−1)^{(p+r)n+rp+r} on the product of Čech cochains of complexes. For two classes of Ω¹[−1] (n = m = 2, r = 1, p = 2) this sign is −1, while sheaves in degree 0 get no sign. The de Rham chapter, §50.9 (Tag 0FLE, p. 4224), records the result: c_1^dR(L_1) ∪ … ∪ c_1^dR(L_a) is represented by (−1)^{a(a−1)/2}·α_1 ∧ … ∧ α_a, where the α_k are the dlog cocycles and their plain Čech product is α_1 ∧ … ∧ α_a.

**Witness at n = 1**, where W_1Ω^• = Ω^• and crystalline cohomology is de Rham cohomology. Take X = P²_k and x = c_1^log(O(1)). Then c_2(O(1) ⊕ O(1)) = x·x. Under the plain product the image of x·x is −h², but the crystalline c_2(O(1) ⊕ O(1)) is h²: traces −1 and +1. Gros asserts the compatibility (III (2.1.5), p. 66) without stating his convention. The description of this pull request leaves the question to the human reviewers; the computation above settles it.

**Repair.** Fix the convention in the second paragraph. For example: "the product on ⊕_{i,j} H^j(X_ét, W_nΩ^i_{X,log}) is the one induced by the graded sheaf of algebras ⊕_i W_nΩ^i_{X,log}[−i] with zero differential, so that the inclusion into W_nΩ^•_X is a morphism of sheaves of differential graded algebras (the convention of Stacks §50.9 for Hodge cohomology); with the plain cup product, the map on H^i(X_ét, W_nΩ^i_{X,log}) is multiplied by (−1)^{i(i−1)/2}". State that every product in §4.7 is meant in this sense: in the Chern-class axioms, the projective-bundle formula, the projection formula and the Riemann–Roch formula. Then add a Check that pins the convention: on P², c_1(O(1))², which is the logarithmic class of a point, maps to h² of trace 1; under the plain product with the unsigned map it would map to −h², of trace −1.

## C01 — The logarithmic Gysin morphism of §4.7 is derived from a transpose that §4.2 already constructs, but the section cites only §4.1

The Gysin paragraph (line 1015) obtains f_* from "the transpose of f^*: WΩ^•_X → Rf_*WΩ^•_Y under Ekedahl's duality (§4.1)". For proper morphisms between smooth schemes of any relative dimension, that transpose is the pushforward constructed in §4.2 (step 1 of its route gives the derived map, CR12 Proposition 2.3.3). §4.1, by contrast, states a trace only between schemes of the same pure dimension (its property (5)). The paragraph would cite §4.2 here, and §4.2 would be added to the *Needs:* line (line 1023). At present §4.7 reaches §4.2 only indirectly, through §4.3.

## C02 — §4.7 states its Chern classes for every smooth X, but Layer 4 assumes all its schemes are quasi-projective

The opening of Layer 4 (line 807) and Convention 10 make every finite-type k-scheme in the layer quasi-projective. The hypotheses of §4.7 (line 1021) instead give the Chern classes, their comparison and the Gysin morphism for every smooth X, and add quasi-projectivity only "for coherent sheaves and the Riemann–Roch formula"; the first and third paragraphs repeat that clause. A reader cannot tell which generality §4.7 has. One fix is to say that §4.7 is an exception to the layer's standing hypothesis (Gros works with all smooth k-schemes). Another is to drop the separate quasi-projectivity clauses.

## C03 — Untouched text: Exact supplier contracts, *From TauCetiRoadmap.SchemeAndStackFoundations*: four supplier gaps are still written as requests to SchemeAndStackFoundations

The paragraphs "What SchemeAndStackFoundations must provide" leave four gaps open: gap:qcqs-frobenius-factorization, gap:reduced-flattening-by-blowup, gap:quasi-coherent-kunneth and gap:admissible-invariant-quotient-gluing. This pull request did not introduce them. Each would become a new section of SchemeAndStackFoundations, appended at the end of the layer that holds §0.26, §4.12, §2.6 and §1.17 respectively, and cited from here; alternatively it can be stated in this roadmap. This does not block and belongs in a separate pull request.

## N01 — §4.7 uses TeX-style braces outside code spans

Seventeen lines of §4.7 (1009–1048) write `W_nΩ^i_{X,log}`, `H^{2i}`, `⊕_{i=0}^{r}`, `c_{c−1}(F^∨)` and similar expressions as plain text. The rest of the README puts such expressions in code spans (for example §4.1's `K_{X,n}`). Either put them in backticks or write them without braces.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.7 ¶1: three properties determine c_i (with c_i(L) = 0, i ≥ 2) | c′ = ∏(1 + x_j + x_j²) on Chern roots; L = O(1) on P² | c′ is functorial and Whitney, with c′_1(L) = c_1(L); c′_2(L) = h² ≠ 0 vs c_2(L) = 0 | the README's vanishing is needed and present; Gros (1.1.2)–(1.1.4) omits it | none (source issue) |
| ¶1: logarithmic projective-bundle formula | X = Spec F_p, E = k^{r+1}; (j, q) = (r, r) and (1, 0) | H^r(P^r, W_nΩ^r_log) = H⁰(F_p, ℤ/pⁿ)h^r = ℤ/pⁿ; H¹(P^r, ℤ/pⁿ) ⊇ H¹(F_p, ℤ/pⁿ) = ℤ/pⁿ | formula holds; Gros (2.1.18) wrong at j = q + 1 | none (source issue) |
| ¶1: c extends to K_0; Check on P³ | Koszul complexes for a point on P³ and on P² | P³: (1−h)⁻³(1−2h)³(1−3h)⁻¹ = 1 + 2h³; P²: (1−h)⁻²(1−2h) = 1 − h² | c_3 = 2h³ and c_2 = −h², as computed | none |
| ¶2: map log → crystalline multiplicative | P², n = 1, x = c_1(O(1)); plain vs dga product | plain: x·x ↦ −h² (Stacks ε(2,2,2,1) = −1); dga: x·x ↦ h²; crystalline c_2(O(1)²) = h² | holds under one convention only | R01 |
| ¶2: c_1 ↦ crystalline c_1 | P¹, n = 1, cocycle dlog(T_1/T_0) | log class ↦ h, Tr 1 (CR.3.3, Check dt/t); a = 1 gives no sign | holds | none |
| ¶2: uniqueness via CR.3.6 at level n | X = Spec k and E = k^{r+1}; X smooth affine | H*_crys(P^r/W_n) = ⊕ W_n h^i, so pullback from X is injective; CR.3.6 (1)–(3) need no properness | holds | none |
| ¶3: Riemann–Roch, c_c(i_*O_Z) = (−1)^{c−1}(c−1)!·cl | c = 1 divisor; c = 2 point on P²; c = 3 point on P³ | c_1(O_D) = c_1(O(D)); −h² = (−1)·1!·h²; 2h³ = 2!·h³; Gros IV 3.1.1: (−1)^r r!, r + 1 = codim | holds | none |
| ¶4: f_*(1) = −c_1(J); π_*(ξ^{r′}π^*x) = x; f_*f^* = id | hyperplane in P^r; P¹ → pt; Bl_p P² → P² | −c_1(O(−1)) = h = cl(H); π_*(h) = Tr h = 1; f_*(1) = 1 | holds; Gros II 2.5.1, 2.6.1, 2.7.1 | none |
| ¶5: blow-up isomorphism | Z = point in P²_k̄ (c = 2); c = 1 | H¹(X′, W_nΩ¹_log) = ℤ/pⁿ ⊕ ξ·ℤ/pⁿ, matching Pic(Bl_p P²) ≅ ℤ²; c = 1: empty sum, X′ = X | holds; Gros IV 1.3.6 | none |
| ¶5: i^*i_*(y) = y·c_c(N^∨) | line L ⊂ P² | i^*i_*(1) = c_1(O_L(1)), degree 1 = L·L; with N, degree −1 | holds; Gros IV 2.1.1 has Ň (rendered page) | none |
| ¶5: key formula, F^∨ | Z = point in P², E ≅ P¹, F = O_E(−1) | c_1(F^∨) = ξ gives f^*[p] = class of a point (Fulton, excess bundle); with F, −[pt] | holds; Gros Lemma 2.1.3 has F̌ | none |
| Comparison ¶: image of cl_log(Z) = cycle class of MotivesAndAlgebraicCycles §2.9 | point on P³ | dga: c_3 = 2h³ ↦ 2h³, so cl ↦ h³, Tr 1 = §2.9's class; plain: ↦ −h³, Tr −1 | holds under one convention only | R01 |
| Hypotheses: c = 0 | Z = X connected; X = Spec k ⊔ Spec k with Z one point | 1 vs 1; (1, 0) vs (1, 0) | holds | none |
| Check: divisor | hyperplane D ⊂ P² | Gros cl(D) = c_1(O(1)) = h; §2.4: c_1([O_D]) = c_1(O) − c_1(O(−1)) = h | holds | none |
| Check: Euler sequence | P¹ | c(T) = (1 + h)², h² = 0, so c_1 = 2h with Tr 2; the sign-reversed variant gives −2 | holds | none |
| Route step 4: H^c(X) → H^c(X ∖ Z_sing) injective | nodal curve in P² (c = 1); general codim(Z_sing) ≥ c + 1 | H^c_{Z_sing}(X, W_nΩ^c_log) = 0 since c < codim (Gros II 4.1.1) | holds | none |
| Route step 5: H^{2c}_crys(X/W) = lim_n | P¹; the CR.3.2 torsion surface | H¹_crys(P¹/W_n) = 0; K perfect, so H^{2c−1}(K ⊗^L W_n) has finite length and lim¹ = 0 | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.7 | MotivesAndAlgebraicCycles §2.4, `cycleClassFromChern` | yes, at this head | yes: cl = ch_H ∘ ch_CH⁻¹ from c_1 and the projective-bundle formula; leading-term formula for r ≥ 1 | rests on SchemeKTheoryOperations §§7.1–7.2 |
| 4.7 | MotivesAndAlgebraicCycles §2.9, crystalline realization | yes, new in this pull request | yes: H*_crys(X/W) ⊗ K₀ on smooth projective k-schemes; cycle map = §2.4's for CR.3.3's c_1 | K₀ is this README's K |
| 4.7 | CrystallineCohomology §CR.3.2, *Proper smooth crystalline perfectness and reductions* (3) | yes | yes: K perfect, K ⊗^L W_n ≅ RΓ(X/W_n); the limit formula is derived in step 5 | — |
| 4.7 | CrystallineCohomology §CR.3.3, *The crystalline first Chern class and the hyperplane class* | yes | yes: c_1 at every level W_n; (4) pins the dlog cocycle | — |
| 4.7 | CrystallineCohomology §CR.3.6, *Crystalline projective-bundle formula* | yes, new in this pull request | yes: level W_n, X smooth, either convention; W and K for X proper | — |
| 4.7 | CrystallineCohomology §CR.4.7, *Finite and infinite crystalline de Rham–Witt comparison* | yes | yes: Ru_{r*}O ≅ W_rΩ^• for X smooth over k, compatible in r | Zariski statement; étale equals Zariski for W_rΩ^q left implicit |
| 4.7 | CrystallineCohomology §CR.4.8, *Logarithmic Hodge–Witt sheaves* | yes | yes: W_rΩ^q_log on X_ét, with closed sections | — |
| 4.7 | SchemeAndStackFoundations §5.4, projective bundles | yes, on main | yes: `projectiveBundle`, pullback, splitting principle | — |
| 4.7 | SchemeAndStackFoundations §5.7, `K0.toG0_bijective` | yes, on main (italic proposed name) | yes: K_0 ≅ G_0 for regular Noetherian schemes with the resolution property; quasi-projective schemes have it | — |

- Gro85: 25 locators checked at printed pp. 13–15, 24, 27–33, 50–51, 60–61, 64–66, 71, 77–78 and 83–85 (each PDF page is the printed page + 1, as the References entry says). Three pages were rendered: I (2.1.18), III Théorème 1.1.1, and IV Théorème 2.1.1 with Lemme 2.1.3. Every locator supports §4.7 as written.
- Stacks book: formula (20.25.3.2) (pp. 1842–1843) and §50.9, Tag 0FLE (pp. 4223–4224), for the sign in R01.
- Library at the pins: no crystalline, de Rham–Witt or logarithmic Hodge–Witt carrier (Tau Ceti has only the prismatic `IsCrystalline` in `TauCeti/RingTheory/Prismatic/Prism.lean` and the Kähler `dlog` in `TauCeti/RingTheory/MilnorK/DifferentialSymbol.lean`). §4.7 therefore adds no statable headline; `Suggested.lean` is unchanged and its docstring stands.
- Record: the README at d31cf75 loses no layer or item and has nothing renumbered; §4.7 is appended after §4.6, and the Layer 4 Dependencies paragraph, Scope, contracts and References are extended in place.
- Checks run on this head: the brace-syntax form check (N01) and the four inherited gaps (C03) were the only flags. Dependency check: `depcheck: 33 roadmaps, 138 edges, 0 problem(s)`. `lake env lean` on `TauCetiRoadmap/CrystallineCohomologyPartII/Suggested.lean`: five `sorry` warnings, nothing else; the elaborated signatures match the accepted file and lose no binder. Nothing changed outside the six folders named as this pull request's own. `K0.toG0_bijective`, reported as found nowhere, is SchemeAndStackFoundations §5.7's proposed name.
- The previous review (of an earlier pull request, at edf9add) raised no finding. Its deferred item, on convergent-coefficient descent, concerns untouched Scope text that this change does not affect. All fifteen seeded targets (§§0.1, 0.8, 1.6, 2.3, 2.4, 4.4, 5.1, 5.5, 5.8–5.12, 6.2, 6.12) lie in untouched, unaffected text.
- Pull-request text: the §4.7 bullet, the new-sections table, the order of supply and the effect on stated needs all match the head. No supplier roadmap is added or dropped (the new citations are sections of MotivesAndAlgebraicCycles, CrystallineCohomology and SchemeAndStackFoundations, which were already suppliers).
- Ownership: all open heads and main were searched for logarithmic Chern classes, Gros's Gysin morphism and log Hodge–Witt cohomology. §4.7 is the only owner. Riemann–Roch without denominators in Chow and K-theory (SchemeKTheoryOperations) and in crystalline cohomology (MotivesAndAlgebraicCycles §2.9 (a)) are other theories' versions.

Overlap check: read CrystallineCohomology, PadicDifferentialEquationsAndRigidCohomology and SchemeAndStackFoundations (and MotivesAndAlgebraicCycles §§2.4, 2.9). Owners of the shared objects:
- crystalline c_1, the projective-bundle formula and Gysin maps: CrystallineCohomology §§CR.3.3, CR.3.6, CR.3:duality.1 (cited);
- Chow Chern classes, projective bundles and K_0 = G_0: SchemeAndStackFoundations §§5.4, 5.7 (cited);
- the crystalline realization and its cycle map: MotivesAndAlgebraicCycles §2.9 (cited);
- logarithmic Chern classes, the logarithmic Gysin morphism and the comparison: this roadmap's §4.7, stated nowhere else.

Source independence: changed passages only. Twelve passages of §4.7 (its six paragraphs, five route steps and the Checks) were compared with Gro85 at 25 locators and with Stacks §§20.25 and 50.9. No wording is shared or translated beyond forced formulas and hypothesis lists. The largest share is CR12, 102 of about 295 source mentions. No layer was added, removed or reordered (a section was added at the end of Layer 4), so the arrangement was not compared.

Research link: Layers 3 and 6 state the Berthelot–Bloch–Esnault slope < 1 comparison (BBE07) and Esnault's rational-point theorem (ESN03). Layer 5 states Chatzistamatiou–Rülling's Witt-rational singularities (CR12), which Gongyo–Nakamura–Tanaka (GNT19) and Hacon–Witaszek (HW23) use in the positive-characteristic MMP. §4.7 is Gros (1985). Based on the README's Summary, Downstream consumers and References.

## Not verifiable

- Jouanolou's *Riemann–Roch sans dénominateurs* (Gros's reference [24]), whose Chow-ring proof Gros transports for IV Théorème 3.1.3, was not opened because no source for it is recorded. Whether §4.7's listed inputs suffice was checked only against the two differences Gros names on printed p. 85.
- The crystalline Chern classes of Berthelot–Illusie (Gros's [4]) and Berthelot's crystalline cycle class (Gros's [2]) were not opened; the sign question of R01 was settled from the Stacks project instead.

## Source issues

- **Gap** in Gro85 at III, Théorème 1.1.1, p. 60: the source claims uniqueness from functoriality, normalization and additivity alone; it should also require c_i(E) = 0 for i > rank E, since ∏(1 + x_j + x_j²) satisfies the three conditions; affects nothing.
- **Error** in Gro85 at I, Corollaire 2.1.17, (2.1.18), p. 14: the source says H^j(P^r_k, W_nΩ^i_log) vanishes for i ≠ j over any perfect k; it should say that for i ≤ r it is H^{j−i}(k_ét, ℤ/pⁿ)·c_1(O(1))^i, which is nonzero for j = i + 1 when k is finite; affects nothing.

## For the human reviewers

- Scope: no other section of this roadmap cites §4.7. It stands here rather than in CrystallineCohomology, which owns the logarithmic Hodge–Witt sheaves (§CR.4.8), because its comparison cites MotivesAndAlgebraicCycles §2.9, and §2.9 itself cites CrystallineCohomology §§CR.3.2–CR.3.6.
