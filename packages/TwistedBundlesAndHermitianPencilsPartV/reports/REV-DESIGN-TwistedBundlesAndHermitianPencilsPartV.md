<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42318#issuecomment-7937923593 -->
Review (codex) of ae72c67

Verdict: needs_changes

**Source independence:** 20 statement/route comparisons with OAI26lib, plus the manuscript's scale and interpolation comparison; no copied prose established in those comparisons. OAI26lib has all 26 target Locator blocks. Its module grouping differs from the five layers, whose Needs lines force roots → rounding → comparison and stabilisers/sampler → availability → exclusion. OAI26TCD's contents, printed page 7, run from rank tests through surface geometry to BSD; they are not the roadmap's layer sequence. Full comparison of every supporting proof-file passage remains outstanding.

**Research link:** the endpoint bundle estimates and exponent-to-exclusion argument feed the surface Tate and function-field BSD programme in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean. This connection is supported by the README and the source assembly terms, not an independently established proof of those ultimate results.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these endpoint and exclusion statements. Their field is algebraic geometry; the assembly connects them to Tate and function-field BSD. The pinned Frobenius, invertible-sheaf and degree APIs provide contact with the existing library. No refereed status is asserted for either source.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Part IV does not yet supply the contracts on which availability and compression depend.

   An implementer cannot state the sampling and compression conclusions from the supplied roadmap texts. In `packages/TwistedBundlesAndHermitianPencilsPartV/design/README.md`, lines 78–85, 993 and 1032, the dependencies include TwistedBundlesAndHermitianPencilsPartIV §§1.1–1.2, 2.1–2.4, 3.1–3.2 and 12.1; lines 1086–1087 additionally require §§0.3–0.4. The Part IV folder contains `target.md`, `filed.md`, `sources.toml` and its target report, but no design README or package README. Part IV is absent from main, the supplied open-head inventory and the merge order; the board package-head inventory supplies no alternative README. Its filed text is evidence of intent, not an existing supplier section.

   Complete Part IV's design with these contracts and place it before Part V, then resolve every citation against that text. Preserve the division of ownership: do not duplicate its templates or compression theorem in Part V merely to silence the unresolved citations. The section check confirms 21 affected dependency occurrences, listed below.

2. **F02** (P2) The six proposed supplier results remain gaps rather than numbered additions.

   The proofs of 1.1, 4.1, 8.3, 9.1 and 10.1 depend on results with no addressable supplier unit. `packages/TwistedBundlesAndHermitianPencilsPartV/design/plan.json`, lines 71, 206, 449–450, 523–524 and 575–576, uses six `gap:` prerequisites, with their descriptions at lines 985–1057. The README, lines 1441–1499, gives the proposed mathematics, but the package has neither `additions.json` nor unit files under `additions/`. In particular the general thickening theorem goes beyond the pinned affine square-zero theorem in `TauCeti/AlgebraicGeometry/Frobenius/Thickening.lean`, line 30.

   Turn these into actual additions at the ends of SchemeAndStackFoundations Layers 0 (Frobenius), 2 (general position and unit-locus covers; generation along thickenings), 3 (negative twists and kernel bundles; simultaneously nonspecial twists) and 4 (fixed-determinant deformation), with the supplier's available ids, prerequisites and the required manifest records. Replace each gap prerequisite and title-only future citation with its resulting section citation. The written statements can largely be retained; this finding concerns whether their promised ownership exists, not the choice of those statements.

3. **F03** (P2) The negative-twist estimate is not strict when the dilation line has degree zero.

   The route asserts a false inequality on an expressly allowed constant family. In the negative clause of 4.1, `packages/TwistedBundlesAndHermitianPencilsPartV/design/README.md`, line 442, the comparison is `(mp^q − 1)deg Δ + p^q deg A < p^q(m deg Δ + deg A)`. Take the constant dilated family, Δ trivial, m = 1, p = 2, q = 1 and A of degree −1 on the base projective line. The two sides both equal −2, while the hypothesis deg A < −m deg Δ is satisfied.

   Change that `<` to `≤`. The complete corrected chain is then `−2 ≤ −2 ≤ −2` on this instance, and in general still gives the required bound by `−p^q`. No theorem hypothesis needs strengthening and the vanishing conclusion is unchanged.

4. **F04** (P2) The design omits filed cases with a zero thickening or an empty digit family.

   The filed text, board issue 40793, §1(b)(iii), permits m = 0 in the existence of a return; its §8(a) quantifies over every N. The design's 1.2 starts with j, m ≥ 1 (README line 290), and 8.1 restricts N ≥ 1 (line 644), without retaining the filed forms as targets. These are genuine cases: for j = 1, m = 0 and a = 0, C_(1,0) is empty and the unique empty-scheme map together with id_X is a return. For β = 0 and N = 0 there is one empty digit vector, its lattice is O, and its twisting cost is 0 = N·c.

   Allow m = 0 for the definition and existence clause of 1.2, keeping m ≥ 1 on the clauses using κ and marked points. Restore N ∈ ℕ in 8.1; for N = 0 either no digit vector exists or the lattice is the identity. These forms agree with OAI26lib `Root.lean`, `return_exists` (line 95 of its extraction), and `Compare.lean`, `Cost.box` (line 95). This is a fidelity finding even though the positive-parameter statements are true.

**Summary.** Changes are needed because the design consumes Part IV before its cited sections exist and leaves six supplier additions as gaps. There is also a false strict inequality in the negative-vanishing route and a departure from the filed zero-parameter cases. Two small corrections and one format note follow; elaboration is unavailable in this lane, and the limitations below prevent treating this report as a complete certification of the remaining proofs.

## C01 — The source comparison theorem retains an algebraic-closedness assumption.

The status sentence of 8.3, README lines 718–719, says the formal form is for every field. In OAI26lib `HermitianEndpoint/LatticeRepresentatives/Compare.lean`, line 244 declares `[IsAlgClosed k]`; `compare_jet`, lines 246–267, omits only the prime-characteristic instance and uses `hit_copies`. Say that this declaration is over an algebraically closed field in arbitrary characteristic, while the design gives an infinite-field extension by general position. This changes the attribution, not the design's infinite-field argument or its filed algebraically closed special case.

## C02 — The regular-resolution paragraph confuses the first presentation with a resolution of arbitrary length.

In 0.1, README lines 204–214, the single interval `[b + C₀, b + C₀ + e − 1]` is used for all terms of every length, with constants said to depend only on the polarised scheme and b. AlgebraicModuliForArithmeticGeometry §1.8, as added by pull request 7685, distinguishes that first presentation from the iterated resolution: its constants also depend on the chosen length. OAI26lib `RegularPull.lean`, lines 30–40, chooses the cohomological-dimension length first and then bounds all twists in the resulting finite interval. Make that order explicit here and let the interval depend on that fixed length. The final C may still depend only on the data already allowed in 0.1.

## N01 — Use the numbered ids of the supplier additions already present at the dependency head.

For example, the regularity section is AlgebraicModuliForArithmeticGeometry §1.8 and the Frobenius-on-lines section is SchemeAndStackFoundations §0.34 in pull request 7685; these are more precise than repeated Layer-and-title references. Record that dependency's additions when preparing the merge description.

## Verified sound

There are 26 numbered targets. The following computations test the sampled targets, headlines and the findings; they are local checks, not substitutes for proofs of the general statements.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 0.1 | P¹, M = O(−1), p = 2, e = 1, 2 | pullbacks O(−2), O(−4); least regularity 1, 3 = 2^e − 1 | dependence on f necessary | C02 concerns the route |
| 1.1 | F₂[t]/(t²), F₂[t]/(t³), a = 1 | t² = 0 in the first; t² ≠ 0 in the second | factorisation threshold separates cases | none |
| 1.2 | product path j = 1, m = 0, a = 0 | jet = id; C_(1,0) = empty; both compatibility maps empty → X | filed case exists | R04 |
| 3.1 | p = 2, q = 3, r = 1, d = 2, χ(E) = 5 | 8 layers of rank 8 give 64; sum(5−2i) = −16 ≤ 384 | stated rank and Euler bound agree | none |
| 4.1 | Δ = O, deg A = −1, m = 1, p^q = 2 | −2 versus −2 in claimed strict comparison | fails | R03 |
| 6.1 | additive Z/4, x = 2, y = 0, r = 2, n = 4 | rx = ry = 0, nx = ny = 0, x ≠ y | confirms need for coprimality | none |
| 6.2 | trivial gerbe, V = O, T = 1, M = O, product path | curvature 1 = g; pullback 1 = T; restriction 1 = tl(div*O) | compatible root and lift | none |
| 6.3 | same trivial data, arbitrary q, n = 1 | 1^(p^q) = 1, all required restrictions = 1 | matching holds for every q | none |
| 7.1 | n = 3, r = 2, v = (2,1) | u = (1,0), w = (1,2); exponent vector (4,2)−(3,0) = (1,2) | equality and both digit bounds | none |
| 7.2 | β = 0, n = 1, T·tl(C) = 1 | empty lattice = 1; curv(T)^1 = 1 | defining equality gives curvature claim | none |
| 7.3 | p = 2, a = 1, n = 3, v = (2,1) | u = (1,0) < 2; residual exponents (1,2) < 3 | rounding orientation agrees with inverse offset | none |
| 8.1 | β = 0, N = 0 | lattice = O; inverse twist is identity; cost = 0 = N·c | filed boundary omitted | R04 |
| 8.2 | c = 2, n = 3, t = 2, d = 7 | (c+1)(nt+1) = 21; d+tnc = 19 | margin 2 ≥ 0 | none |
| 8.3 | O → O(1) on P¹(F₂), all three rational marks | nonzero forms x,y,x+y each have one zero; zero form has three | generated Hom need not have an invertible value at all marks over a finite field | C01 attribution only |
| 8.4 | product threefold, p = 2, q = 1, index size 1 | rank = 2³ = 8 = 2·4; surface-only value would be 4 | jet direction is necessary | none |
| 9.1 | matrices (3,5;7,−3), (3,5;7,4) over k[τ]/τ² | determinants 1 and 1+7τ; traces 0 and 7 (including reduction mod p) | square-zero determinant convention agrees | none |
| 9.2 | bound c = 4, requested d₁ = 1 | t = −3; dual regularity c+t = 1; bound c+abs(t) = 7 | sign agrees with inverse dual twist | none |
| 10.1 | r = 3, g = 1, N = 2 | rank 9; degree 6; r·degree = 18 = 9·2 | degree formula | none |
| 10.2 | V = a degree-zero line, y = 1, c = 0 | r·deg V = 0 = y·c; identity tracks one copy | cloud witness exists | none |
| 10.3 | V = O_D, y = 1, B = O, rank 1 | payload O; degree 0; χ(O⊗O) = χ(O)+0 | tensor/Euler convention agrees | none |
| 11.1 | p = 2, h = 2, r₀ = 3, β = 2, N = 1 | r = 16; A = 15; 256,768 ≤ 32768; 768 > 512 for A = 9 | scale witness agrees | none |
| 11.2 | trivial charge, scalar c_Δ = 1 | each charge 1^i = 1; carried zero class stays zero | typing of charge family consistent; compression contract unavailable | R01 |
| 12.1 | x = −2, u = 3, β of order 6 | abs(x)u = 6; 6β = 0 and xuβ = −6β = 0 | sign removal valid | none |
| 12.2 | κ = 4, c_Δ = 3, abs(x) = 2 | b = 6; 1 ≤ 6 ≤ 12 = κc_Δ | positive uniform bound arithmetic | none |
| 12.3 | Frobenius scale p^n, p = 2, n = 2 | board scale 4 = claimed eigenvalue scale 2² | normalisations agree | unresolved Part IV contract |
| 12.4 | κ = 2^n, n = 3, c_Δ = 3 | bounded-exponent constant 8; resulting bound 24 | assembly arithmetic agrees | unresolved Part IV contract |
| six additions | square-zero ideal; P¹ kernel of evaluation on O(r); elliptic curve | ε²=0; kernel rank r, determinant O(−r); h¹(O)=1 but h¹(O(P−Q))=0 for P≠Q | basic controls support the intended additions | R02 supplies their ownership |

The source sample was read at the following declarations (line numbers here refer to the extraction of the named file, all under OAI26lib at commit 25d68c0). These are file/declaration locators, so no printed-page or theorem-number claim is needed for the Lean files.

| design target | source opened | result |
|---|---|---|
| 0.1 | HermitianEndpoint/RegularPull.lean, regular_pull_fixed, lines 27–40; regular_twist_pull, 42–53 | fixed f and b, two polarisations; second declaration even permits quasi-coherent coefficients |
| 1.1 | HermitianEndpoint/Frob.lean, thickFrob and thickFrob_sq, 33–51; jetFrobD_sq, 104–112; Retreat.lean, exists_retreat, 24–30 | factorisation matches; formal zero-scheme square uses its regular-section carrier, while the design cites a general supplier |
| 6.1 | LatticeRepresentatives/Root.lean, tl_iso_coprime, neutral_root, neutral_frob, 114–141 | powers and coprimality match |
| 6.2 | Root.lean, Return.lift_root, 173–197, standing context 151 | includes coprimality and EtIntegralBC in universe 1 |
| 6.3 | Root.lean, Matches and Return.match_line, 200–227 | q is universally quantified and the same M is used |
| 7.1 | LatticeRepresentatives/Compare.lean, lattice_round, 44–58 | positive n,r and finite digit functions match |
| 7.2 | Compare.lean, Small and curvature_pow, 115–123 | equality of cochains, not merely an isomorphism |
| 7.3 | Compare.lean, rounded, 190–204 | the offset is the inverse lattice line; EB is explicit |
| 8.3 | Compare.lean, compare_jet, 244–267 | algebraically closed field in arbitrary characteristic; C01 |
| 9.1 | SteinerBundles/Theorem.lean, stabilizers, 63–92 | A precedes e; S precedes j,L; ranks 2 and 3p^e |
| 10.2 | LatticeRepresentatives/Tame.lean, Cloud, 80–89; sampler, 202–220 and following | degree inequality and one tracked witness match |
| 10.3 | Tame.lean, tame, 173–196; context 113 | algebraic closure and smooth D retained |
| 11.1 | HermitianEndpoint/Spec.lean, Available, 74–81; Proof.lean, abundant, 91–146 | uniform c,A precede j,m,n and the finite family; EB explicit |
| 12.2 | BoundedGerbeExponent/Arithmetic.lean, bound_of_exponent, 55–84 | κ chosen after A and before t; scalar positive |
| 12.4 | BoundedGerbeExponent/UniformBound.lean, boundedExponent and exclusion, 60–74; Assembly/TateSurface.lean, Exclusion.functionBSD, 214–223 | four bounded-exponent inputs plus generic injectivity, compression and deformation |

Additional source comparisons: the return equations (Root.lean 43–107), twist cost and budget (Compare.lean 64–104 and 145–186), shifted stabilisers (Proof.lean 36–65), and the curve sampler (JacobianSampling/Theorem.lean 24–27 and 106–125). The source uses universe 0; the design explicitly retains that form as a special case. Closed proof bodies occur in the named files, but they were not rebuilt or transitively checked for axioms.

Pinned declarations opened: `Nat.gcd_eq_gcd_ab`, Mathlib/Data/Int/GCD.lean:125; `exists_nat_pow_near`, Mathlib/Algebra/Order/Archimedean/Basic.lean:198; `AlgebraicGeometry.Scheme.iterateFrobenius`, TauCeti/AlgebraicGeometry/Frobenius/Iterate.lean:51; its addition and naturality declarations at lines 75 and 148; the square-zero affine factorisation, TauCeti/AlgebraicGeometry/Frobenius/Thickening.lean:30; `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`, TauCeti/AlgebraicGeometry/VectorBundle/ProjectionFormula.lean:187; `FixedRank.vectorBundleDegree`, TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean:206. The latter is defined using truncated Euler characteristic without properness assumptions; its mathematical degree interpretation requires the curve/properness hypotheses, present in 10.1–10.3. The projection formula accepts a finite locally free tensor factor, as used here.

Headline inventory: good pushes, dilation vanishing, availability, compression, and exclusion from bounded exponent (the first two share one summary bullet). There is no Suggested.lean in this design, so no sorried declarations, imported roadmap modules, sorry-valued data, set_option, binder-loss test or one-tactic probe could be run. Elaboration: not available (this lane does not elaborate; say so in the report). The proposed rounding and scale signatures in Convention (viii) are auxiliary results, not tests of these geometric headlines; the package must assess statability on native carriers and list unavailable headlines explicitly rather than treating those signatures as certification of the geometry.

Downstream use: availability, 5 clauses: panel/path → RankGapsOnThickCrosses §1.2 and Part III §20.1; smoothness and trivial lines → 11.1 hypotheses; uniform c,A → 9.2, 10.2–10.3 and 11.1; finite admissible family → Part IV §2.2 (R01); sampling and size bounds → Part IV §§2.1–2.4 (R01), 8.4 and 11.1.

Downstream use: compression, 4 clauses: deformation data and sufficient n → Part III §§24.1–24.2; curve-zero relative class → base §4.4; carriers and compressed family → Part IV §§0.3 and 12.1 (R01) and RankGapsOnThickCrossesPartII §15.2; unconditional endpoint inputs → 3.1, 4.1 and 11.1.

Downstream use: exclusion, 4 clauses: uniform board exponent → RankGapsOnThickCrossesPartII §15.3; positive scalar and all powers → Part III §§24.1–25.1; Brauer annihilator → 12.1–12.2 with Part IV §§0.3–0.4 (R01); surface quantifiers and Frobenius germ → base Conventions (ii) and §§4.1–4.5, then 12.3. In particular the base's word “surface” includes smoothness and projectivity; 12.3 is not an arbitrary singular-surface theorem.

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation; panels/cochains/levels belong to RankGapsOnThickCrosses, compressed families and bounded exponent to its Part II, the Kummer/Brauer exclusion predicate to TwistedBundlesAndHermitianPencils, price systems to PlanarPricesInPositiveCharacteristic and detector/recipe exclusions to RankTestsAndBlockApproximation. Part V supplies the endpoint proofs and the implication to exclusion. No second copy on main was found. The two other closest-roadmap lists are empty.

The dependency-order command returned:

```
candidate: TwistedBundlesAndHermitianPencilsPartV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 74 roadmaps, 271 edges, 0 problem(s)
```

The section command returned 21 UNRESOLVED occurrences, all for Part IV: at README line 374 (§§1.1,1.2,3.1), 449 (§3.2), 635 (§2.2), 752 (§§2.1,2.2,2.3), 953 (§§1.1,2.1), 993 (§2.4), 1032 (§§12.1,2.4,3.1,3.2), 1086 (§0.3), 1087 (§0.4), 1126 (§§0.3,12.1), 1160 (§12.1), 1191 (§12.1). Each diagnostic says `no roadmap has that name`. Its closing output was:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153); RankGapsOnThickCrossesPartII (#7710 at d83d5bb); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 21 finding(s) against 7c6feffdfb46 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier citation ledger follows. “Present” confirms the cited text was located, not that its entire proof has been certified. The open supplier additions in pull request 7685 are distinguished from main; Parts II and III were read in their board design READMEs.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle, with uniform constants) | §1.8 at PR 7685 | yes, with C02 | README line 881 at that head; absent on main |
| 0.1 | SchemeAndStackFoundations §2.6 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 1.1 | SchemeAndStackFoundations §0.29 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 1.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 1.1 | frobenius-through-a-thickening | no numbered unit | not supplied | R02; proposed text exists in supplier-contract prose |
| 1.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board design | yes | §20.1 line 518; §20.2 line 550; §24.1 line 1147; §24.2 line 1171; §25.1 line 1200 |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board design | yes | §20.1 line 518; §20.2 line 550; §24.1 line 1147; §24.2 line 1171; §25.1 line 1200 |
| 1.2 | RankGapsOnThickCrosses §1.2 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV §1.1 | no | not supplied | R01; filed target only |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV §1.2 | no | not supplied | R01; filed target only |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV §3.1 | no | not supplied | R01; filed target only |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board design | yes | §20.1 line 518; §20.2 line 550; §24.1 line 1147; §24.2 line 1171; §25.1 line 1200 |
| 3.1 | RankGapsOnThickCrosses §1.2 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 3.1 | SchemeAndStackFoundations Layer 0 (its section on fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 3.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 3.1 | SchemeAndStackFoundations Layer 2 (its section on divisor sequences and Euler characteristics along nilpotent ideals) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 3.1 | SchemeAndStackFoundations §2.6 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 3.1 | SchemeAndStackFoundations §3.3 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 3.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle, with uniform constants) | §1.8 at PR 7685 | yes, with C02 | README line 881 at that head; absent on main |
| 3.1 | NashBlowups §5.3 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV §3.2 | no | not supplied | R01; filed target only |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII 20.2 | board design | yes | §20.1 line 518; §20.2 line 550; §24.1 line 1147; §24.2 line 1171; §25.1 line 1200 |
| 4.1 | RankGapsOnThickCrosses §1.1 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 4.1 | RankGapsOnThickCrosses §1.2 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 4.1 | SchemeAndStackFoundations Layer 0 (its section on fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 4.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 4.1 | SchemeAndStackFoundations Layer 2 (its section on divisor sequences and Euler characteristics along nilpotent ideals) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 4.1 | SchemeAndStackFoundations §2.6 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 4.1 | SchemeAndStackFoundations §3.2 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 4.1 | SchemeAndStackFoundations §3.3 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 4.1 | negative-twists-and-kernel-bundles-on-curves | no numbered unit | not supplied | R02; proposed text exists in supplier-contract prose |
| 4.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle, with uniform constants) | §1.8 at PR 7685 | yes, with C02 | README line 881 at that head; absent on main |
| 6.1 | RankGapsOnThickCrosses §2.2 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 6.1 | RankGapsOnThickCrosses §2.3 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 6.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 6.2 | RankGapsOnThickCrosses §2.2 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 6.2 | RankGapsOnThickCrosses §2.3 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 6.2 | RankGapsOnThickCrosses §2.8 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 6.2 | RankGapsOnThickCrosses Conventions (iii) | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 6.2 | EtaleCohomologyFoundations §F.0.4 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 7.2 | RankGapsOnThickCrosses §2.2 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIV §2.2 | no | not supplied | R01; filed target only |
| 8.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle, with uniform constants) | §1.8 at PR 7685 | yes, with C02 | README line 881 at that head; absent on main |
| 8.2 | RankGapsOnThickCrosses §2.3 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 8.2 | SchemeAndStackFoundations Layer 0 (its section on fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 8.2 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 8.3 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board design | yes | §20.1 line 518; §20.2 line 550; §24.1 line 1147; §24.2 line 1171; §25.1 line 1200 |
| 8.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle, with uniform constants) | §1.8 at PR 7685 | yes, with C02 | README line 881 at that head; absent on main |
| 8.3 | generation-along-thickenings | no numbered unit | not supplied | R02; proposed text exists in supplier-contract prose |
| 8.3 | general-position-and-unit-locus-covers | no numbered unit | not supplied | R02; proposed text exists in supplier-contract prose |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV §2.1 | no | not supplied | R01; filed target only |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV §2.2 | no | not supplied | R01; filed target only |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV §2.3 | no | not supplied | R01; filed target only |
| 8.4 | RankGapsOnThickCrosses §2.3 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 8.4 | RankGapsOnThickCrosses §2.6 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 8.4 | SchemeAndStackFoundations §0.29 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 8.4 | SchemeAndStackFoundations Layer 0 (its section on fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 8.4 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 9.1 | SchemeAndStackFoundations §2.6 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 9.1 | general-position-and-unit-locus-covers | no numbered unit | not supplied | R02; proposed text exists in supplier-contract prose |
| 9.1 | deformation-with-fixed-determinant | no numbered unit | not supplied | R02; proposed text exists in supplier-contract prose |
| 9.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 9.2 | RankGapsOnThickCrosses §2.6 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 9.2 | RankGapsOnThickCrosses §3.1 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 10.1 | SchemeAndStackFoundations §3.2 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 10.1 | SchemeAndStackFoundations §3.3 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 10.1 | negative-twists-and-kernel-bundles-on-curves | no numbered unit | not supplied | R02; proposed text exists in supplier-contract prose |
| 10.1 | simultaneously-nonspecial-twists | no numbered unit | not supplied | R02; proposed text exists in supplier-contract prose |
| 10.2 | RankGapsOnThickCrosses §1.2 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV §1.1 | no | not supplied | R01; filed target only |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV §2.1 | no | not supplied | R01; filed target only |
| 10.3 | RankGapsOnThickCrosses §2.6 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 10.3 | RankGapsOnThickCrosses §3.1 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 10.3 | SchemeAndStackFoundations §3.3 | main | not fully audited | no missing-section finding inferred from tooling alone |
| 10.3 | SchemeAndStackFoundations Layer 2 (its section on top cohomology, Euler characteristics under injections and generically bijective maps) | supplier additions at PR 7685 | partially checked | direct images §0.32; Frobenius §0.34; remaining cohomology contracts require full follow-up |
| 10.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (its section on regularity for an ample line bundle, with uniform constants) | §1.8 at PR 7685 | yes, with C02 | README line 881 at that head; absent on main |
| 11.1 | TwistedBundlesAndHermitianPencilsPartIV §2.4 | no | not supplied | R01; filed target only |
| 11.1 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | board design | trivialisation convention | not an open-head README |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §2.4 | no | not supplied | R01; filed target only |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §3.1 | no | not supplied | R01; filed target only |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §3.2 | no | not supplied | R01; filed target only |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | no | not supplied | R01; filed target only |
| 12.1 | TwistedBundlesAndHermitianPencils §3.1 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.1 | TwistedBundlesAndHermitianPencils §4.3 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §0.3 | no | not supplied | R01; filed target only |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §0.4 | no | not supplied | R01; filed target only |
| 12.1 | RankGapsOnThickCrosses §1.3 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 12.1 | RankGapsOnThickCrosses §2.8 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 12.2 | TwistedBundlesAndHermitianPencils §3.1 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.2 | TwistedBundlesAndHermitianPencils §4.3 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.2 | TwistedBundlesAndHermitianPencils §4.4 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV §0.3 | no | not supplied | R01; filed target only |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | no | not supplied | R01; filed target only |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII 24.1 | board design | yes | §20.1 line 518; §20.2 line 550; §24.1 line 1147; §24.2 line 1171; §25.1 line 1200 |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII 24.2 | board design | yes | §20.1 line 518; §20.2 line 550; §24.1 line 1147; §24.2 line 1171; §25.1 line 1200 |
| 12.2 | RankGapsOnThickCrosses §1.3 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 12.2 | RankGapsOnThickCrosses §2.8 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 12.2 | RankGapsOnThickCrossesPartII §15.2 | PR 7710 | yes for §15.3; other clauses partially checked | bounded exponent at README line 1767 |
| 12.2 | RankGapsOnThickCrossesPartII §15.3 | PR 7710 | yes for §15.3; other clauses partially checked | bounded exponent at README line 1767 |
| 12.3 | TwistedBundlesAndHermitianPencils §3.1 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.3 | TwistedBundlesAndHermitianPencils §4.1 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.3 | TwistedBundlesAndHermitianPencils §4.3 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.3 | TwistedBundlesAndHermitianPencils §4.4 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.3 | TwistedBundlesAndHermitianPencils §4.5 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | no | not supplied | R01; filed target only |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIII 25.1 | board design | yes | §20.1 line 518; §20.2 line 550; §24.1 line 1147; §24.2 line 1171; §25.1 line 1200 |
| 12.3 | RankGapsOnThickCrosses §1.2 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 12.3 | RankGapsOnThickCrosses §1.4 | PR 7685 | partially checked | panel/board, cochains, bounds and root-lifting owners located |
| 12.3 | RankGapsOnThickCrossesPartII §15.3 | PR 7710 | yes for §15.3; other clauses partially checked | bounded exponent at README line 1767 |
| 12.4 | RankGapsOnThickCrossesPartII §8.3 | PR 7710 | yes for §15.3; other clauses partially checked | bounded exponent at README line 1767 |
| 12.4 | RankGapsOnThickCrossesPartII §14.3 | PR 7710 | yes for §15.3; other clauses partially checked | bounded exponent at README line 1767 |
| 12.4 | RankGapsOnThickCrossesPartII §15.1 | PR 7710 | yes for §15.3; other clauses partially checked | bounded exponent at README line 1767 |
| 12.4 | RankGapsOnThickCrossesPartII §15.3 | PR 7710 | yes for §15.3; other clauses partially checked | bounded exponent at README line 1767 |
| 12.4 | RankTestsAndBlockApproximation §6.2 | PR 7661 | headline and named section match | recipe/detector inputs, not reproved here |
| 12.4 | RankTestsAndBlockApproximation §8.7 | PR 7661 | headline and named section match | recipe/detector inputs, not reproved here |
| 12.4 | PlanarPricesInPositiveCharacteristic §6.4 | PR 7654 | headline and named section match | Euclidean price-system existence |
| 12.4 | TwistedBundlesAndHermitianPencils §3.1 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.4 | TwistedBundlesAndHermitianPencils §4.5 | PR 7673 | yes for conventions and exclusion interface | generic-injectivity proof not independently re-reviewed |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | no | not supplied | R01; filed target only |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIII 25.1 | board design | yes | §20.1 line 518; §20.2 line 550; §24.1 line 1147; §24.2 line 1171; §25.1 line 1200 |

Filed text: 13 sections compared; departures: R04. Sections 1, 6–10 and 12 are carried in their numbered subdivisions, §2 by supplier citations, §3–4 with their perfect-field forms beside the filed algebraically closed forms, §5 and §11 together at 11.1, and §13 in Scope and ownership. Filed citations of Part I §6(c)–(d) follow the base roadmap's deferral to Part IV §§0.3–0.4; the target remains unavailable under R01. Generalisation is accompanied by the filed special case except for the zero-parameter omissions identified in R04.

Source independence: 20 statement/route comparisons with OAI26lib, plus the manuscript's scale and interpolation comparison; no copied prose established in those comparisons. OAI26lib has all 26 target Locator blocks. Its module grouping differs from the five layers, whose Needs lines force roots → rounding → comparison and stabilisers/sampler → availability → exclusion. OAI26TCD's contents, printed page 7, run from rank tests through surface geometry to BSD; they are not the roadmap's layer sequence. Full comparison of every supporting proof-file passage remains outstanding.

Research link: the endpoint bundle estimates and exponent-to-exclusion argument feed the surface Tate and function-field BSD programme in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean. This connection is supported by the README and the source assembly terms, not an independently established proof of those ultimate results.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these endpoint and exclusion statements. Their field is algebraic geometry; the assembly connects them to Tate and function-field BSD. The pinned Frobenius, invertible-sheaf and degree APIs provide contact with the existing library. No refereed status is asserted for either source.

## Beyond the filed text

Added 0.1 as a separate local target, 11.2 as the assembly of endpoint statements into compression, the perfect/infinite/general-field variants, the hitting/tracking API and the numerical Checks. Their preservation of filed special cases was checked with the exceptions in R04. The added strict inequality in the vanishing route is R03.

## Not verifiable

- Elaboration is not available in this lane. There is no Suggested.lean to probe; no claim of a passing build or complete headline statability audit is made.
- The exhaustive ownership search failed with `roadmaps grep: fatal: unable to resolve revision: refs/open/7627`. The five named closest roadmaps were read individually, but ownership against every open pull request was not verified.
- The source's subsidiary files in the SteinerBundles and JacobianSampling proof routes, the full push/dilation proof files, and the entire list of claimed pinned declarations were not independently audited. The source table certifies only the declarations and contexts expressly listed, and the supplier ledger marks partial checks explicitly. This report must not be reused as evidence that untouched passages received a complete adversarial pass.
- The current Part IV contracts cannot be read because its design/package README does not exist in the provided material. Parts II and III are available as board designs; their final package-head statements were not provided by the package-head index.
- No unresolved legal-source request remains: the initially refused author-host fetch succeeded after declaring the verified OpenAI author host. Existing manifest entries were retained.

## Source issues

- none

## For the human reviewers

- The exhaustive open-head search failed on unavailable revision refs/open/7627. The ownership audit is limited to the individually opened suppliers and closest roadmaps.
- The formal sources were read as text, not rebuilt; this report does not establish their transitive axiom closure or validate every subsidiary proof. The source and supplier audit limitations above require follow-up before acceptance.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "ae72c67f466a21147d11cb5ebefcade03b65977e", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartV", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
