# Review of WeaklyGroupTheoreticalBraidImages (pull request #6700 at 08d2c5b)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both small to repair. Section 0.1 says that `a_C²` is a normalized 3-cocycle, but for the roadmap's own Check instance (Vec_G^ω graded by G/N) the stated formula gives a value 16 at an argument with a neutral entry, so the cocycle is not normalized for arbitrary pair maps, and 0.2 then feeds it to a theorem that takes normalized cocycles. The `*Needs:*` line of 0.1 cites BasedRingsAndFusionGradings in a mixed layer-and-section form from which a supplier edge is lost as soon as this roadmap gains a section 3.1. Both findings of the previous review are repaired (the sign cochain, the squared data and the bound `2|G|D²` were recomputed and hold). There are four small corrections and one format note; one question is left to the human reviewers (the roadmap's corrections of its main source are not in the literature).

## R01 (P2) — `a_C²` is a 3-cocycle but not a normalized one for arbitrary pair maps; the Check of 0.1 gives an instance with value 16 at (N, N, hN)

In 0.1, lines 94–95 read "Hence a_C² is a normalized 3-cocycle, and a_C itself is one whenever D is even", for pair maps `p_f,g` that are only "fixed". Section 0.2 then applies BraidImageFiniteness §1.1, which is stated for normalized cocycles, and chooses "the normalized 2-cochain t"; an implementer is asked to prove a normalization that fails.

The instance is the one the Check of 0.1 names. Take G = C₂ × C₂, N = C₂ × 0, n = (1,0), u = (0,1), and ω = δq for the normalized 2-cochain with q(n,u) = 2 and all other values 1; ω is a normalized 3-cocycle and D = |N| = 2 is even. With δq(x,y,z) = q(y,z) q(x,y+z) / (q(x+y,z) q(x,y)), the product over x ∈ N, y ∈ N, z ∈ N+u is 2²·2²/2² = 4 (the three factors contribute at (y,z) = (n,u), at x = n with y+z = u, and at x+y = n with z = u; q(x,y) is 1 on N×N). The Check's formula, the product of `ω(x,y,z) ^ |N|` over the three cosets, therefore gives a_C(N, N, N+u) = 4² = 16 ≠ 1 with a neutral first argument, and a_C² = 256. This is consistent with the cocycle identity (a 3-cocycle on C₂ need not be normalized; the identity at (e,e,e,h) only forces a_C(e,e,e) = 1, which holds here). The reason is general: `R_e` is not the unit object, so nothing ties `p_e,g` to the unit constraints. [GN] Proposition 4.3 claims a 3-cocycle only.

The smallest change: in 0.1 write "a_C² is a 3-cocycle" (and a_C for even D), and add that the change-of-comparison 2-cochain already constructed there can be chosen so that the result is normalized (every cocycle is cohomologous to a normalized one, and rescaling `p_f,g` by an automorphism of `D R_fg` realises any 2-cochain up to the roots that an algebraically closed k has); 0.2 then applies §1.1 of BraidImageFiniteness to that normalized representative. The instance above would serve as a Check that the unnormalized formula is not normalized.

## R02 (P2) — The `*Needs:*` line of 0.1 cites "BasedRingsAndFusionGradings Layer 1 and §§2.1, 3.1", a mixed list from which a section id is dropped once this roadmap has a section of that number

Line 99. The scheduling tools read the ids after `Layer 1 and` as possibly this roadmap's own: `3.1` carries no roadmap name of its own, and it is dropped from the supplier's edges whenever this roadmap has, or later gains, a section 3.1 (this roadmap already has a 2.1). The supplier edge to the faithful-grading section, on which `FPdim(R_g) = D` and `R_f⊗R_g ≅ D R_fg` rest, is then lost without a trace. Write the roadmap's name before each kind: "BasedRingsAndFusionGradings Layer 1 and BasedRingsAndFusionGradings §§2.1, 3.1".

## C01 — BraidImageFiniteness §0.2 is cited for comparisons it does not state

The `*Needs:*` lines of 1.2 and 2.2 (lines 226, 295) cite BraidImageFiniteness §§0.1–0.2, and the supplier contract (lines 325–327) says §0.2 supplies "finite-image/summand/finite-index comparisons". At that roadmap's head §0.2 is the finite-root monomial groups `Mon_s(I,k)` and their cardinal bounds, which neither section uses. The summand and quotient comparison, the passage from pure images on tuples to full images on direct sums, and transport are all in §0.1; the finite-index step is Mathlib's, which both lines already list. Cite §0.1 alone in the two lines and correct the contract sentence.

## C02 — 1.2 does not say that both gradings are faithful, which its argument needs

Line 202 states the transfer "for integral braided G-crossed C,D". The proof reads the scalar off the block `T_g(R_h) ⊠ T_g(S_h)` of the fibre product; where `D_h = 0` and `C_h ≠ 0` that block is zero and nothing is learned about the block of C, so "discard zero blocks" (line 224) does not cover it. (With D = Vec concentrated in degree e, the hypothesis is only about `(C_e)^G`.) The Conventions bullet at lines 30–31 does require faithful gradings wherever regular objects are used for every g, and 2.1 applies 1.2 only in that case; say in the statement of 1.2 that both gradings are faithful (equal supports suffice). [GN] Proposition 7.1 omits this as well.

## C03 — 2.2 asks for the canonical positive spherical structure over k, which its supplier states over ℂ and which the cited finite-order theorem does not need

Lines 276–277: "Construct the canonical positive spherical structure from weak integrality before applying that theorem." At the head of the revision the description lists, BraidedFusionAndModularData §4.1 proves that one exponent kills all double braidings for an arbitrary braided fusion category over an algebraically closed field of characteristic zero, through the pivotalization of PivotalSpherical §6.8 and with no positivity; and §4.2 states pseudo-unitarity and the canonical structure over ℂ only, while this roadmap's k is general. Either drop the sentence and cite §4.1 alone in the `*Needs:*` line of 2.2 and in the contract, or say that the structure is used over ℂ after the field-of-definition comparison of FusionArithmeticAndLifting §0.3 and list that step.

## C04 — A contract sentence attributes a target of BraidedFusionWittAndCores to BasedRingsAndFusionGradings

Lines 345–348: "BasedRingsAndFusionGradings §§2.1, 3.1, 3.3 supply regular rays, faithful grading and square classes, including the independent §4.3 core target of BraidedFusionWittAndCores." The last clause has no referent a reader can recover (the based-ring roadmap does not supply §4.3, and "independent" describes an earlier state of the supplier). End the sentence at "square classes"; the §4.3 contract is already stated at lines 341–342.

## N01 — Three sections give their source locators only in the reference list

0.1 ([GN] Propositions 4.2–4.3, Example 4.4, Remark 4.5), 1.1 ([GN] Definition 6.1, Lemma 6.3, Proposition 6.4) and 1.2 ([GN] Proposition 7.1 and the action (34) of Section 7) state their results with no locator at the claim; a parenthesis in each would let a reader match statement and source.

## Verified sound

Earlier findings, at this head. R01 (block bound and crossed structure false for odd D): repaired; 0.1 lines 89–97 introduce the sign cochain ε and state the identities for a_C², 0.2 lines 126–129 and 146–151 square the data and give `2|G|D²` (`|G|D²` for even D), 1.2 line 220 gives `2|G|D^(n+2)`, and Rep(C₃) over the trivial group is a negative control in 0.1 and 0.2. R02 (PivotalSpherical §§6.1–6.3): repaired; lines 100–102 and 355–357 cite PivotalSpherical §3.3 and FiniteTensorAndExactModuleCategories §0.5 (the form of the neighbouring citation is R02 above). C01–C05 and N01–N03: all repaired (line 232–233; EGNO §8.27 sub-locator gone; unused hypotheses dropped and the two theorems marked auxiliary; TensorGroupActionsAndEquivariantization §3.2 at lines 244–246 and 256; C^rev at lines 176–182; no brace scripts, pull-request numbers or missing docstrings remain).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `det_C` and its identities ([GN] Prop. 4.2) | λ·id on X; permutation π of the copies of mR | det_C(λ id) = λ^(Σ dim Hom(Z,X)·FPdim Z) = λ^FPdim X; det_C(π) = sgn(π)^(Σ_{Z∈C_g} FPdim(Z)²) = sgn(π)^D | holds | none |
| 0.1 a_C a cocycle up to ε; a_C² a cocycle ([GN] Prop. 4.3) | G = 1, C = Rep(C₃); pentagon exponents | a(e,e,e) = ±1, a² = 1; det(α⊗id) = det(α)^D matches the extra D in a_C; discrepancies are copy permutations, sign sgn^D | cocycle claim holds | none |
| 0.1 "normalized" | G = C₂×C₂, N = C₂×0, ω = δq, q(n,u) = 2 | ∏ ω over N×N×(N+u) = 4; a_C(N,N,N+u) = 16; a_C² = 256; a_C(e,e,e) = 1 | false | R01 |
| 0.1 Check ([GN] Ex. 4.4, Rem. 4.5) | Vec_H^ω over H/N; scalar ω on a regular triple | ∏ω^\|N\| (D = \|N\|); (ω^(D³))^D = ω^(D⁴) | holds | none |
| 0.2 exponents D², D³, D² and gauge D⁴ ([GN] (27)–(29), Rem. 4.6) | hexagon for R_g, R_x, R_y; Vec_C3^δq ⊠ Rep(C₂), q(1,1) = 2 | det(c_{g,xy})^D = det(c_{g,x})^D det(c_{g,y})^D·det(α)^±1, D-th power gives b and a_C; t = q⁻¹ cancels (δq)^16; t = q⁻⁸ leaves (1/2)^(−112) = 2^112 | holds; source's t^D = r wrong | none |
| 0.2 block bound 2\|G\|D² ([GN] Cor. 4.7) | G = 1: Rep(C₃), semion, C(ℤ/3,q); G = C₂, Vec_C₂^ω | det flip = −1, order 2 ∣ 18, ∤ 9; semion −i, order 4 = \|G\|D²; C(ℤ/3,q): −1; C₂: blocks ±1, order 2 ∣ 2. General: det(σ)^(D²) = ±b·v, (b·v)^(2\|G\|) = 1 after gauge by t, u with exponent 2D⁴ | holds | none |
| 1.1 C^rev ([GN] §3, Prop. 3.9) | degrees of X⊗T_{g⁻¹}(Y), X ∈ C_g, Y ∈ C_h | lies in C_{hg}; reverse degree (hg)⁻¹ = g⁻¹h⁻¹ = product of reverse degrees | consistent; matches source | none |
| 1.1 Lagrangian diagonal ([GN] Lemma 6.3, Prop. 6.4) | C_e = C(A,q) | twist q(a)q(a)⁻¹ = 1 on a⊠a; FPdim \|A\|, \|A\|² = FPdim(C_e⊠C_e^rev); (\|G\|\|A\|)² = \|G\|·\|G\|\|A\|² | holds | none |
| 1.2 paired transfer ([GN] Prop. 7.1) | scalar λ on a block of FPdim Dⁿ; G = 1; D = Vec in degree e | det = ∏ block^(D^(n−2)) up to sign, so λ^(Dⁿ·2\|G\|D²) = 1; G = 1: ker π = Bₙ, K = Pₙ; unequal supports: zero block, no information | holds for faithful gradings | C02 |
| 2.1 integral case ([GN] Thm 7.2, Prop. 3.10; Natale Thm 1.1) | chain of hypotheses | Z(B) integral and weakly group-theoretical; BraidedFusionWittAndCores §4.3 gives D_e pointed, faithful, D integral; nondegenerate neutral component by TensorGroupActionsAndEquivariantization §3.2 | holds | none |
| 2.2 square-class reduction ([GN] Thm 7.2) | Ising; zero Hom space; N = exponent of abelianization | √2·√2 = 2; pure image generated by finite-order conjugates, det on nonzero Hom(Z, X₁⊗⋯⊗Xₙ) has finite image; λ^(dim·N) = 1 | holds; ordinary determinant replaces the source's λ^(N d(X₁)⋯d(Xₙ)) | C03 |
| `scalarImage_pow_eq_one` | V = 0; N = 0 | finrank 0: a⁰ = 1; N = 0: a⁰ = 1; proved on a probe copy in six lines (`LinearMap.det_smul`, `LinearMap.det_id`, `pow_mul`); `simp_all` does not close it | true | none |
| `finite_scalarImage` | V = 0; N = 0, Γ = kˣ | V = 0: image all of k; N = 0: image kˣ; both hypotheses needed | true | none |
| BasedRingsAndFusionGradings citation of 0.1 | line 99 read by the citation reader | `3.1` after `Layer 1 and §§2.1,` has no name of its own | defect of form | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | BasedRingsAndFusionGradings Layer 1 | yes (open pull request) | yes | positive character, FP dimension of a fusion ring |
| 0.1 | BasedRingsAndFusionGradings §2.1 | yes (open pull request) | yes | regular dimension rays |
| 0.1 | BasedRingsAndFusionGradings §3.1 | yes (open pull request) | yes | equal dimensions of faithful components; form of the citation: R02 |
| 0.1 | FusionArithmeticAndLifting §0.1 | yes (open pull request) | yes | transport to categories |
| 0.1 | PivotalSpherical §3.3 | yes (main) | yes | split simple families |
| 0.1 | FiniteTensorAndExactModuleCategories §0.5 | yes (main) | yes | Frobenius–Perron dimensions |
| 0.2 | CohomologyOfGroups §6.1 | yes (main) | yes | normalized cochains |
| 0.2 | TensorGroupActionsAndEquivariantization §§0.1, 1.1, 3.1 | yes (main) | yes | actions, induction, crossed braiding |
| 0.2 | ConcreteFusionCategories §0.1 | yes (main) | yes | change of associator |
| 0.2 | BraidImageFiniteness §1.1 | yes (open pull request) | yes, for normalized cocycles | R01 |
| 1.1 | FiniteTensorAndExactModuleCategories §0.4 | yes (main) | yes | Deligne products |
| 1.1 | TensorGroupActionsAndEquivariantization §§1.1–1.2, 3.1–3.2 | yes (main) | yes | nondegeneracy criterion in §3.2 |
| 1.1 | ConcreteFusionCategories §§2.1–2.2 | yes (main) | yes | quadratic forms, centralizers |
| 1.1 | FusionArithmeticAndLifting §1.1 | yes (open pull request) | yes | Lagrangian recognition |
| 1.1 | BraidedFusionAndModularData §§0.1, 1.2 | yes (main) | yes | centralizers, nondegeneracy |
| 1.2 | BraidImageFiniteness §0.1 | yes (open pull request) | yes | summands, pure-to-full, transport |
| 1.2 | BraidImageFiniteness §0.2 | yes (open pull request) | no (monomial groups) | C01 |
| 1.2 | TensorGroupActionsAndEquivariantization §1.1 | yes (main) | yes | induction |
| 2.1 | BraidedFusionWittAndCores §4.3 | yes (open pull request) | yes | pointed neutral component, faithful, integral |
| 2.1 | TensorGroupActionsAndEquivariantization §3.2 | yes (main) | yes | nondegenerate iff faithful and neutral component nondegenerate |
| 2.1 | FusionArithmeticAndLifting §§0.2–0.3 | yes (open pull request) | yes | closure under centres, weak integrality |
| 2.1 | TensorMoritaAndCentres §§3.1–3.2 | yes (main) | yes | centre and transport |
| 2.1 | BraidImageFiniteness §§0.1, 2.1 | yes (open pull request) | yes | restriction to a full braided subcategory; group-theoretical theorem |
| 2.2 | BasedRingsAndFusionGradings §3.3 | yes (open pull request) | yes | square-class grading |
| 2.2 | FusionArithmeticAndLifting §§0.2–0.3 | yes (open pull request) | yes | products and subcategories |
| 2.2 | BraidedFusionAndModularData §4.1 | yes (open revision the description lists) | yes | common exponent for all double braidings, any braided fusion category |
| 2.2 | BraidedFusionAndModularData §4.2 | yes (same revision) | over ℂ only | C03 |
| 2.2 | BraidImageFiniteness §§0.1–0.2 | yes (open pull request) | §0.1 yes, §0.2 no | C01 |

- Source locators checked against the text: 13 of GN (Section 3 before Prop. 3.9, Prop. 3.9, 3.10, 4.2, 4.3, Ex. 4.4, Rem. 4.5, 4.6, Cor. 4.7, Def. 6.1, Lemma 6.3, Prop. 6.4, Prop. 7.1, Thm 7.2; GN lines 387–694) and 3 of Natale (Thm 1.1, 4.1, 4.2; Natale lines 80, 590, 625). Venues from Crossref: GN, J. Algebra Appl. 20 (2021), DOI 10.1142/S0219498821502108; Natale, Internat. J. Math. 29 (2018), DOI 10.1142/S0129167X1850012X.
- Library at the pin: Tau Ceti has the braid group, `permHom` and `pureSubgroup` (TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean) and no fusion, group-theoretical or equivariantization carrier, so the headline theorem is not statable, as the module docstring says.
- Dependency check: `depcheck: 101 roadmaps, 431 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: two lines, `UNRESOLVED: TauCetiRoadmap/WeaklyGroupTheoreticalBraidImages/README.md:295: BraidedFusionAndModularData §4.1: not in the README` and the same for §4.2; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (two). The three elaborated types were compared with 2.2: no binder lost. One-tactic probe: `simp_all [scalarImage]` closes neither theorem.
- No change outside the folder; `metadata.toml` has `core = true` (math.QA, algebra). The description was read against the head: it says the pull request adds the roadmap, lists the open suppliers including the revision of BraidedFusionAndModularData, and its revision notes agree with the head; nothing contradicted.
- Downstream use: [GN] Theorem 7.2 (Summary and 2.2), 4 clauses: braided fusion category over algebraically closed characteristic-zero k → Conventions and the library suppliers; weakly group-theoretical → FusionArithmeticAndLifting §0.2; braid representation and property F for every object and n → BraidImageFiniteness §0.1; the theorem → 2.2 through 2.1, 1.2, 1.1, 0.2, 0.1. Not statable in Lean at the pins (no carrier for the second and third clauses).
- Overlap check: read BraidedFusionWittAndCores, WeaklyGroupTheoreticalCompositionSeries, FusionArithmeticAndLifting, BraidImageFiniteness, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization; pointed-core presentation → BraidedFusionWittAndCores §4.3; finite-root cocycle gauge and the group-theoretical theorem → BraidImageFiniteness (its scope excludes the [GN] extension); finite-order double braidings → BraidedFusionAndModularData §4.1; crossed fibre products, the reverse crossed category, integral determinants and the weakly group-theoretical theorem are stated only here.
- Filed text: none found.

Source independence: 9 passages compared with 2 sources (GN, Natale), none shared beyond forced formulas; largest share GN, 20 of 26 locators; contents compared with GN (§4 ↔ Layer 0, §6 and Prop. 7.1 ↔ Layer 1, Thm 7.2 ↔ Layer 2; its §§2, 3, 5 are in suppliers): the order is forced by the Needs lines 1.2 → 0.2, 1.1; 2.1 → 1.2; 2.2 → 2.1: independent.

Research link: The headline is Green–Nikshych (2021), Theorem 7.2: property F for weakly group-theoretical braided fusion categories, a case of the Naidu–Rowell conjecture, extending Etingof–Rowell–Witherspoon (2008) and using Natale's core theorem (2018); rests on the README's references and the GN text read.

Scope: mainstream mathematics — tensor categories (algebra). Headline: Green–Nikshych, J. Algebra Appl. 20 (2021); inputs: Natale, Internat. J. Math. 29 (2018); Etingof–Rowell–Witherspoon, Pacific J. Math. 234 (2008). The first two venues verified through Crossref; no cited author matches the pull request's author; lowest rung sits on roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of [GN] (J. Algebra Appl. 20 (2021)) is behind a paywall; whether it corrects Remark 4.6, Corollary 4.7 or the proof of Theorem 7.2 was not checked. The README cites arXiv v1 explicitly.
- EGNO §§3.5 and 9.8 (reference list) were not reopened this round; the previous review checked them.

Automatic checks set aside as false positives: the section check — its two UNRESOLVED lines are for BraidedFusionAndModularData §§4.1 and 4.2, which the README on main lacks and which exist, stating what 2.2 uses, at the head of the open revision of that roadmap that the description lists among the suppliers that merge first; the citation is right at that head and wrong only until that revision merges.

## Source issues

- **Error** in GN at Remark 4.6, p. 12: the source says a 2-cochain t with t^D = r changes the determinant cocycle by d(r); it should be t^(D⁴) = r, by the source's own Remark 4.5; affects the proof.
- **Error** in GN at Corollary 4.7 and the sentence after (29), p. 12: the source says the determinant functions form a crossed structure on a pointed category, so block determinants become |G|D²-th roots of unity; it should allow the signs of summand permutations (trivial G, Rep(ℤ/3): determinant −1, exponent 9); affects the proof.
- **Error** in GN at Section 7, before Proposition 7.1, p. 14: the source says the kernel of the action on G^(2n) lies in the pure braid group; it should exclude trivial G or intersect with the pure braid group; affects nothing.
- **Gap** in GN at Proposition 7.1, pp. 14–16: the source says the transfer holds for any two integral braided G-crossed categories; it should assume equal supports of the two gradings, since a zero block of the fibre product says nothing about the factor; affects the proof.
- **Gap** in GN at Theorem 7.2, proof, p. 17: the source says the determinant of a scalar is λ to the product of the dimensions d(X₁)⋯d(Xₙ), which need not be integers; it should use an ordinary determinant on a nonzero Hom space; affects the proof.

## For the human reviewers

- Scope: the sign cochain ε, the squared determinant data and the bounds `2|G|D²` and `2|G|D^(n+2)` (0.1, 0.2, 1.2) correct [GN] arXiv v1 and appear in no published source or erratum found; the headline theorem itself is published.
- Licence: the published version of [GN] could not be read; the README's locators and corrections refer to arXiv v1 only.
