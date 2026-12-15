# Review of CrystallineCohomologyPartII (pull request #6510 at 2461105)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 59 changed lines since `d31cf75`. It checked whether this head repairs the previous review's finding and remarks on §4.7, recomputed the sign statements and the new P² Check of the product convention, read the two Stacks sections the repair cites, and resolved §4.7's eleven citations (two internal, nine of other roadmaps) again at this head. The finding is repaired: §4.7 now fixes the product on logarithmic Hodge–Witt cohomology as that of the graded algebra `⊕_i W_nΩ^i_log[−i]`, under which the map to crystalline cohomology is multiplicative, and every sign it states was recomputed and holds. Accepted, with one small correction about untouched text and one format note, neither blocking; the one fact left for the human reviewers is the placement of §4.7.

## C01 — Untouched text: Exact supplier contracts, *From TauCetiRoadmap.SchemeAndStackFoundations*: four supplier gaps are still written as requests to SchemeAndStackFoundations

The four paragraphs "What SchemeAndStackFoundations must provide" (lines 1863–1869) leave open gap:qcqs-frobenius-factorization, gap:reduced-flattening-by-blowup, gap:quasi-coherent-kunneth and gap:admissible-invariant-quotient-gluing. This pull request did not write them and its change does not touch them. Each would become a new section of SchemeAndStackFoundations, appended at the end of the layer that holds §0.26, §4.12, §2.6 and §1.17 respectively and cited from here, or be stated in this roadmap. This is for a separate pull request.

## N01 — §4.7 writes proposed names of SchemeAndStackFoundations in code font

`K0.toG0_bijective` (the *Needs:* line of §4.7, the Layer 4 Dependencies paragraph and the supplier contract), with `K0`, `G0` and `projectiveBundle` in the contract, are names that SchemeAndStackFoundations §§5.4 and 5.7 propose in its README and declare in no Lean file (it writes *K0.toG0_bijective* in italics and says so in its *Lean:* line). A reader who searches for them finds no declaration. They would be written as that roadmap writes them, or cited by section and title alone.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| ¶2: product of `⊕_i W_nΩ^i_log[−i]` is graded commutative for total degree i + j | classes of bidegree (1,1)×(1,1); (1,0)×(0,1) | (1,1)×(1,1): total degrees 2, 2, sign +1; (1,0)×(0,1): sign −1, where the unsigned product gives +1 | holds; Stacks Lemma 50.5.1 states it for Hodge cohomology | none |
| ¶2: with the unsigned product the map is multiplicative up to `(−1)^{ii′}` | i = i′ = 1; (i, i′) = (2, 1); a factors of bidegree (1,1) | Stacks §50.9: a-fold product = `(−1)^{a(a−1)/2}`·wedge cocycle; a = 2: −1 = (−1)^{1·1}; (3·2/2) − (2·1/2) − 0 = 2 = 2·1 | holds | none |
| ¶2: unsigned-product classes map to `(−1)^{i(i−1)/2}`·c_i^crys | i = 1, 2, 3; Whitney for h + m = i | ε_1 = 1, ε_2 = −1, ε_3 = −1; ε_h·ε_m·(−1)^{hm} = ε_{h+m} (exponent difference hm) | holds; both conventions give Whitney classes, differing by ε_i | none |
| ¶2: images of c_i(E) are the crystalline Chern classes | E = O(1)² on P², n = 1 | signed product: c_2 = x·x ↦ h², crystalline c_2(O(1)²) = h², Tr 1; unsigned: −h² | holds under the convention now fixed | repaired (was R01) |
| Check on P²: c(O_pt) = 1 − x², cl_log(pt) = x·x ↦ h² | Koszul 0 → O(−2) → O(−1)² → O → O_pt | (1 − 2x)(1 + 2x + 3x²) = 1 − x² mod x³; c_2 = −x²; (−1)^{2−1}·1! = −1, so cl = x²; image h², Tr 1; unsigned −h², Tr −1 | holds, and separates the two conventions | none |
| ¶3: `c_c(i_*O_Z) = (−1)^{c−1}(c−1)!·cl_log(Z)` in the fixed convention | c = 2 point of P²; c = 3 point of P³ | −x² = −cl; 2h³ = 2!·cl with cl = h³ (signed x³ ↦ h³, Tr 1; unsigned x³ ↦ ε_3·h³ = −h³) | holds in the signed convention; fails by ε_c in the unsigned one for c = 2, 3 | none |
| ¶4: projection formula and `π_*(ξ^{r′}·π^*x) = x` | P² → pt, r′ = 2; shift of f_\* in total degree | f_\* shifts (q, j) to (q + r, j + r): total degree 2r, even, so left and right linearity agree; π_\*(ξ²) = Tr(h²) = 1; unsigned ξ² gives −1 | holds in the signed convention | none |
| ¶4: Gysin from the pushforward of §4.2 | f proper, Y → X smooth pure-dimensional, r = dim X − dim Y | §4.2: bidegree (q, i) ↦ (q − r′, i − r′), r′ = dim Y − dim X = −r, so (q + r, i + r): matches `W_nΩ^{q+r}_log[r]` | consistent; §4.2 covers any relative dimension | repaired (was C01) |
| ¶5: `i^*i_*(y) = y·c_c(N^∨)`, N = J/J² | line in P² (c = 1); MotivesAndAlgebraicCycles §2.9 (a) | degree +1 = L·L with N^∨; §2.9 (a) writes c_r of (J/J²)^∨: the same bundle; c_c has even total degree, so central | holds, agrees with §2.9 | none |
| Hypotheses: X quasi-projective throughout (Convention 10) | flag bundle, projective bundle, blow-up of quasi-projective X | each is projective over X, hence quasi-projective over k; uniqueness argument stays inside the class | consistent with the layer | repaired (was C02) |
| §4.3 (cited; sampled): Gros's class of an integral Y | Gro85 II Définition 4.1.7 | printed p. 50 (Gro85 line 1483, page number at line 1485); image of the class of the smooth locus under (4.1.6); crystalline class on p. 51 (lines 1490–1492) | locator and statement hold | none |
| Summary guide (line 9), Scope, contracts, Dependencies lines | each against §4.7 at this head | name §4.7's objects and the sections its *Needs:* lists (§4.2 is internal); MotivesAndAlgebraicCycles §2.9 still owns the realization and its cycle map after its own repair | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.7 | MotivesAndAlgebraicCycles §2.4, `cycleClassFromChern` | yes, at this head (line 397) | yes: cycle map from a first Chern class through the Chern character, leading-term formula | — |
| 4.7 | MotivesAndAlgebraicCycles §2.9, crystalline realization | yes, at this head (line 511), new in this pull request | yes: `H^*_crys(X/W)⊗K₀` on smooth projective k-schemes, cycle map §2.4's for CR.3.3's c₁ | its repair removed only the zeta formula, which §4.7 does not use |
| 4.7 | CrystallineCohomology §CR.3.2, *Proper smooth crystalline perfectness and reductions* | yes (line 2851) | yes: perfectness and reduction to W_n, part (3) | — |
| 4.7 | CrystallineCohomology §CR.3.3, *The crystalline first Chern class and the hyperplane class* | yes (line 2915) | yes | — |
| 4.7 | CrystallineCohomology §CR.3.6, *Crystalline projective-bundle formula* | yes (line 3555), new in this pull request | yes: level W_n for smooth X | — |
| 4.7 | CrystallineCohomology §CR.4.7, *Finite and infinite crystalline de Rham–Witt comparison* | yes (line 6625) | yes | — |
| 4.7 | CrystallineCohomology §CR.4.8, *Logarithmic Hodge–Witt sheaves* | yes (line 7158) | yes: image sheaf on X_ét, sections closed | — |
| 4.7 | SchemeAndStackFoundations §5.4, projective bundles | yes, on main (line 9077) | yes | — |
| 4.7 | SchemeAndStackFoundations §5.7, `K0.toG0_bijective` | yes, on main (line 9358), a proposed name | yes: regular Noetherian with the resolution property; quasi-projective schemes have it | N01 |

- Previous review: R01 repaired (¶2 "Every product of logarithmic classes in this section … is the cup product of the sheaf of graded algebras", with the P² Check); C01 repaired ("obtained from the pushforward of §4.2", and §4.2 in *Needs:*); C02 repaired ("as everywhere in this layer (Convention 10), quasi-projective"); N01 repaired (the expressions are in code spans); C03 not repaired, untouched text (C01 here).
- Source locators: Stacks Section 50.5, tag 0FM4, with Lemma 50.5.1, and Section 50.9, tag 0FLE, read in the de Rham chapter (the cocycle with the sign `(−1)^{a(a−1)/2}` represents both the de Rham and the Hodge product); Gro85 II Définition 4.1.7 and §4.1, pp. 50–51. The other 24 Gro85 locators of §4.7 are unchanged since the previous review checked them.
- Library: `Suggested.lean` is unchanged from `main`; `lake env lean` gives five `sorry` warnings and nothing else. §4.7 adds no headline statable at the pins (no logarithmic Hodge–Witt or crystalline carrier there).
- Dependency check: `depcheck: 34 roadmaps, 138 edges, 0 problem(s)`. All three supplier roadmaps are on `main` and earlier in the merge order.
- Record: no layer or item of the README at `d31cf75` is removed or renumbered; one heading (4.7) is added at the end of Layer 4. Nothing changes outside the six folders that are this pull request's own.
- Automatic checks on this head: all passed; the four inherited gaps are C01.
- Pull-request text: the §4.7 bullet (pushforward of §4.2, the product convention, the P² Check, quasi-projectivity), the table of new sections and the Stacks sections under "Sources read" match this head.
- Seeded sample: of the fifteen targets, only §4.3 is cited by the changed text; it was checked above. The other fourteen lie in untouched text the change does not affect.

Overlap check: read CrystallineCohomology, PadicDifferentialEquationsAndRigidCohomology and SchemeAndStackFoundations (and MotivesAndAlgebraicCycles §§2.4, 2.9); crystalline c₁, projective-bundle formula and Gysin maps: CrystallineCohomology §§CR.3.3, CR.3.6, CR.3:duality.1 (cited); the crystalline realization, its cycle map and the crystalline blow-up, self-intersection and Riemann–Roch formulas: MotivesAndAlgebraicCycles §2.9 (cited); K_0 = G_0 and projective bundles: SchemeAndStackFoundations §§5.4, 5.7 (cited); logarithmic Chern classes, the logarithmic Gysin morphism and the comparison: this roadmap's §4.7 alone. The one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 6 passages (the convention paragraph, the Gysin sentence, the hypotheses paragraph, the P² Check and two API bullets) compared with 2 sources (Stacks §§50.5 and 50.9, Gro85 II §§1.2 and 4.1), none shared beyond forced formulas; largest share CR12, about 102 of 295 source mentions; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3 and 6 state the Berthelot–Bloch–Esnault slope < 1 comparison (BBE07, 2005) and Esnault's rational-point theorem (ESN03, 2002); Layer 5 states Chatzistamatiou–Rülling's Witt-rational singularities (CR12, 2011), used by Gongyo–Nakamura–Tanaka (GNT19) and Hacon–Witaszek (HW23); §4.7 is Gros (1985). Rests on the README's Summary and References.

## Not verifiable

- Jouanolou's Riemann–Roch without denominators, whose Chow-ring proof Gros transports for IV Théorème 3.1.3: no source is recorded for it, so the sufficiency of §4.7's listed inputs rests on the two differences Gros names on p. 85.
- Which product convention Gros himself uses: he does not state it. The signed convention the README now fixes is the one under which his Riemann–Roch sign and his crystalline comparison both hold (computed above for c = 2, 3).

## Source issues

- none

## For the human reviewers

- Scope: no other section of this roadmap cites §4.7; it stands here rather than in CrystallineCohomology (owner of §CR.4.8) because its comparison cites MotivesAndAlgebraicCycles §2.9, which itself cites CrystallineCohomology §§CR.3.2–CR.3.6.
