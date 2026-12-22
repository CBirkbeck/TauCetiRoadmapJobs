<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42318#issuecomment-7972457666 -->
Review (claude) of f9f7c39

Verdict: needs_changes

**Source independence:** 15 sampled statements and 5 docstrings compared with OAI26lib, and 6 comparison bullets with OAI26TCD (pp. 9, 49–51, 56–61); none shared (longest common run 3 words); largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib's folders and OAI26TCD's sections: independent.

**Research link:** the endpoint statements and the exclusion statement are the last steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields and the Birch and Swinnerton-Dyer formula over global function fields in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean; this rests on the README's Scope section and on the source files read.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these endpoint and exclusion statements. Their field is algebraic geometry; the assembly connects them to Tate and function-field BSD. The pinned Frobenius, invertible-sheaf and degree APIs provide contact with the existing library. No refereed status is asserted for either source.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 11.2(b) derives compression from the three endpoint statements, but the section it cites now needs a fourth input, the extraction statement, which nothing here supplies.

   A reader who follows the route of 11.2(b) (line 1054: "TwistedBundlesAndHermitianPencilsPartIV §12.1 derives the compression statement from the three named statements, which hold by (a)") arrives at an implication with one hypothesis left open, so "holds with no hypothesis" (line 1045) and the Compression headline of the Summary are not supported as written. The statement itself is true once the missing input is cited; what fails is the route and its needs.

   How I know. In the design of TwistedBundlesAndHermitianPencilsPartIV as it stands on the board (board commit 506968a, one repair round later than the one the last repair here read), §12.1 says: if Avail(k), PushGood(k), DilateVanish(k) and Extract(k) hold, then Comp(k) holds. Its Conventions (vi) count four interfaces and say that no statement of that roadmap asserts any of them; its Conventions (v) define Extract(k) as five clauses and name RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4 as the roadmap that proves them. The formal library agrees: the instance `compression` in JetCompression/Proof.lean stands under `variable [Extraction] [PushGood] [DilateVanish] [Available]` (lines 101 and 128 of the worker's extraction of that file), and the closed term Carrier.Compression.functionBSD, which the Locator line of 11.2 names, takes Coding.Extraction.functionBSD as its first argument, before the three endpoint terms (Assembly/TateSurface.lean, lines 156–163). Part IV's first design (board commit f0e50d0) had three hypotheses; its round-2 repair added the fourth. A second, smaller point in the same sentence: the form 11.2(b) writes out (U.X smooth, compressed of degree A in the sense of RankGapsOnThickCrossesPartII §15.2) is what Part IV §12.1 calls the geometric form, which it derives from Comp(k) in a separate step.

   The smallest change. In the route of 11.2(b), say that Part IV §12.1 derives Comp(k) from the three named statements and Extract(k), and its geometric form from Comp(k); and that Extract(k) holds for algebraically closed k by RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4. I opened that design (board commit 585946f): §§4.1–4.4 are stated over every field, and §6.4 gives an extractor when #k ≥ 2d, in particular for infinite k. So for algebraically closed k all four hypotheses hold and 11.2(b) follows. Add `RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4` to the *Needs:* line of 11.2, to the Dependencies of Layer 3 and to the supplier contracts. Then correct "three named statements" where it describes what compression rests on: the Summary (line 12), Scope and ownership (lines 1298 and 1312), the Part IV contract (line 1433), and the plan's Part IV supplier entry. Would you prefer not to add a supplier, the other option is to state 11.2(b) "given Extract(k)", with Conventions (v)'s reading of "given"; then the Summary's headline and the sentence "compression (11.2) is asserted" take that hypothesis too. RankTestsAndBlockApproximationPartII is, like Part IV, a design on the board only, so its citation will read as unresolved to the section check until it has a roadmap text; that is the true state of the supply.

**Summary.** Changes are needed, for one reason. Both findings of round 2 are repaired, and the repairs hold. But the design of TwistedBundlesAndHermitianPencilsPartIV has moved since: its §12.1 now derives compression from four statements, the three endpoint statements and an extraction statement, and 11.2(b) here still derives it from three, so the unconditional compression statement, a headline of this roadmap, lacks an input that nothing here cites. There are four small corrections and one format note, none blocking. This lane does not elaborate, and the design has no `Suggested.lean`.

Source independence: 15 sampled statements and 5 docstrings compared with OAI26lib, and 6 comparison bullets with OAI26TCD (pp. 9, 49–51, 56–61); none shared (longest common run 3 words); largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib's folders and OAI26TCD's sections: independent.

Research link: the endpoint statements and the exclusion statement are the last steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields and the Birch and Swinnerton-Dyer formula over global function fields in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean; this rests on the README's Scope section and on the source files read.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these endpoint and exclusion statements. Their field is algebraic geometry; the assembly connects them to Tate and function-field BSD. The pinned Frobenius, invertible-sheaf and degree APIs provide contact with the existing library. No refereed status is asserted for either source.

## C01 — DivisorClassesOnSurfacesOverFiniteFields is no longer planned: it is an open roadmap, and it does not record the route this README says it is to record.

The Summary (line 4), the Downstream consumers (line 1254) and "The formal route to the surface statement" (lines 1314–1333) call it "the planned roadmap" that "is to state" the two end theorems and "is to record" a route through a strong form and an exclusion statement whose term takes seven inputs. It is now an open roadmap pull request. At its head the surface statement is §9.1, from a planar input and three joints (§§7.3, 8.4 and 8.5); the two headlines in statement-file form are §§10.3 and 10.5; the formal route is §§10.7–10.8. No section there speaks of a strong form, an exclusion statement or seven inputs (I searched the text for each). The seven inputs are those of the formal library's term SurfaceTate.Exclusion.functionBSD (Assembly/TateSurface.lean, which I opened: seven arguments). Cite the roadmap by the sections it has, and attribute the seven-input route to the formal library. The plan's summary and consumer entry say "planned" too.

## C02 — Display (12.1) of the manuscript stands in the opening of its §12, before subsection 12.1.

The first bullet of "Comparison with the manuscript" (line 1338) says "The scales of §12.1, display (12.1) (p. 56)", and the manifest's locator says "Section 12.1 with display (12.1) (p. 56)". In OAI26TCD the display is in the opening paragraphs of Section 12 (OAI26TCD line 2823), and the heading of subsection 12.1 follows it (line 2831); both are on the page whose printed number is 56. Write "the scales of display (12.1), in the opening of §12 (p. 56)", in the README and in the manifest.

## C03 — SchemeAndStackFoundations already has a Frobenius factorisation, and the planned section does not say how it differs.

SchemeAndStackFoundations §0.26 on main states `frobenius_factors_through_universalHomeomorphism`: for a finite universal homeomorphism g : Y → X of 𝔽_p-schemes of finite type, some power of F_X factors through g. The planned section "Frobenius through a thickening" is not implied by it (it gives the exact exponent a from the vanishing of p^a-th powers, on every scheme, with uniqueness and ρ∘i = F_a^Z, and 1.1(ii) and 9.1 need the exact exponent j ≤ p^a), so it is no duplicate. But Scope and ownership (line 1277) says no roadmap on main states "Frobenius through a general thickening", and the contracts compare the new section only with the Tau Ceti lemma for affine square-zero thickenings. Add one clause, there and in the unit written at the package stage, saying how the new section differs from the one §0.26 has.

## C04 — The acceptance test planned in Conventions (viii) would state two results that name none of the roadmap's objects.

Conventions (viii) (lines 180–181) plans to state in Lean the rounding identity of 7.1, an identity in a commutative group, and the arithmetic of the scale in 11.1, a statement about natural numbers. Neither is among the headline theorems of the Summary, and both are algebra on free variables, which the rules for the acceptance test exclude; Part IV's design makes the opposite choice for its own parameter statement. At the package stage the file would better state no theorem, its docstring naming for each headline the carriers the pins lack, as the same paragraph already promises for the others. Would 0.1 be worth an attempt there? Its carriers (ample line bundles, vector bundles, quasi-coherent cohomology) are at the pins, though it is not one of the Summary's headlines.

## N01 — This design, Part IV's design and RankGapsOnThickCrosses each add sections at the ends of layers of SchemeAndStackFoundations (Part IV calls its own addition §2.26, the id RankGapsOnThickCrosses's addition has here): the second to merge renumbers its addition and its citations.

## Verified sound

### The findings of round 2

| finding | state | the passage now |
|---|---|---|
| F01 (P2), citations of Part III without a sign | repaired | 1.1 (line 276): "TwistedBundlesAndHermitianPencilsPartIII §20.1"; 4.1 (line 458): "TwistedBundlesAndHermitianPencilsPartIII §20.2", name and sign on one line; 12.2 (line 1158): "TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2"; 12.3, 12.4 (lines 1192, 1223): "§25.1"; the four Dependencies paragraphs likewise. The section check now reads all eleven (output below) |
| F02 (P2), the miscount in the Check of 8.3 | repaired | lines 732–736: "Hom(M, N) = H⁰(ℙ¹, O(1)) has the four elements 0, x, y and x + y: the zero morphism is bijective nowhere, and x, y and x + y vanish at (0 : 1), (1 : 0) and (1 : 1) respectively" |
| C01 (8.4 and the domain of sampling) | repaired | 8.4 (line 750): "all n ∈ ℕ"; Part IV §2.3 at its present head still defines sampling for n ∈ ℕ and every g ∈ Gerb(X) |
| C02 (range of n in 6.1) | repaired | Layer 2 opening (lines 511–513) and 6.1 (lines 529–530) |
| C03 (DivisorClasses spoken of as existing) | repaired then, out of date now | see C01 above |
| C04 (β_ζ over a field not algebraically closed) | repaired | 12.1 (lines 1105–1106): "For k algebraically closed and ζ pulled back from Spec k, exp_ζ(π v) = β_ζ(v)" |
| N01–N03 | applied | Conventions (vi); "Lean core `Nat.div_add_mod`" in 7.1; the parenthesis is gone from the Layer 4 Example |

The repaired patterns elsewhere: I found no citation of another roadmap without a sign on a *Needs:* line or in a Dependencies paragraph, and no other Check that counts morphisms. The new citations on the *Needs:* line of 11.2 led to R01.

### Adversarial table

Rows for the 15 sampled targets, the headlines, the passages the repair changed and the finding. Values are mine. For the 11 targets not listed (1.1, 4.1, 6.2, 6.3, 8.1, 9.1, 9.2, 10.1, 10.2, 12.1 route, 12.3) and the six planned supplier sections I rely on the rows of round 2, which carry computed values; I recomputed those marked †.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1(a) | ℙ¹, char p, f = F_e, M = O(−1), b = 0 | f^*M = O(−p^e); O(C − p^e) acyclic iff C − p^e ≥ −1, so C ≥ p^e − 1; no C for all e | C depends on f; Check true | none |
| 0.1(b) | N regular at d, A a line bundle | f^*A regular at C by (a); tensor rule: d + C + t₀ | C′ = C + t₀ | none |
| 1.2(iii) | (j, m, a) = (1, 0, 0); (1, 2, 0) | C_(1,0) = ∅, return (id, ∅ → D); x ≠ 0 on D_2, no factorisation through D | exists; none | none |
| 1.2(v) | any return | F_a∘F_q = F_(q+a); new triple (jp^q, mp^q, q + a) | matches the library's `Return.extend` | none |
| 3.1 (good), headline | p = 2, q = 3, r = 1, d = 2, χ(E) = 5 | Σ_(i<8)(5 − 2i) = 40 − 56 = −16 ≤ 3·1·64·2 = 384; rank at marks 8 layers × 8 = 64 = r·p^(2q) | consistent | none |
| 6.1(a) | n = 0; ℤ/4 with r = 2, n = 4 | gcd(r, 0) = r, so r = 1 and the claim is T ≅ T₁ from T¹ ≅ T₁¹; 2·2 = 2·0, 4·2 = 4·0, 2 ≠ 0 | holds for every n; coprimality needed | none |
| 6.1(b) | n = 0, r = 1 | α = 1, T ≅ tl(V(T)), tl(M)⁰ = 1 | holds | none |
| 7.1 | n = 3, r = 2, v = (2, 1); ceiling, v = 2 | u = (1, 0), w = (1, 2), L₁⁴L₂²·L₁⁻³ = L₁L₂²; ⌈4/3⌉ = 2 = r, w = −2 | holds; floor is right | none |
| 7.2 | n = 0, β = 0; n = 0, β = 1 | (T·tl C)⁰ = 1 = tl(O), (curv T)⁰ = 1; no digit below 0, not small | holds | none |
| 7.3 | p = 2, a = 2, n = 3, v = (2, 1) | r = 4 prime to 3; u = (⌊8/3⌋, ⌊4/3⌋) = (2, 1) < 4; w = (2, 1) < 3 | holds | none |
| 8.2 | c = 2, n = 3, t = 2, d = 7; n = 0; p = 2, n = 4 | (c + 1)(nt + 1) − (d + tnc) = 21 − 19 = 2 ≥ 0; p^q ≡ 1 mod 0 only for q = 0; 2^q mod 4 = 2, 0, 0, … | holds; empty cases as written | none |
| 8.3, Check | 𝔽₂, ℙ¹, O → O(1), points (0 : 1), (1 : 0), (1 : 1) | x = 0 at (0 : 1); y = 0 at (1 : 0); x + y = 1 + 1 = 0 at (1 : 1); 0 vanishes everywhere | four elements, none bijective at all three | none (repaired) |
| 8.3 | D given | d₁ + D + t₀ = −g₀; generated from −g₀ + g₀ = 0, acyclic at 0 ≥ −g₀; B^⊕e and E^⊕a both of rank ae | holds | none |
| 8.4 | n = 0; p ∣ n; n = 3, p = 2, q = 2 | no q ≥ 1 with p^q ≡ 1; 4 = 3 + 1, (curv T)⁴ = curv T, so matching applies; rank #I·p^(3q) | holds for n ∈ ℕ against Part IV §2.3 | none |
| 10.3 | cloud (c, p^a, y), E of rank ρ | deg F_a^*V = p^a·deg V ≤ y·c; χ(F_a^*V ⊗ E) = ρ·deg F_a^*V + y·deg E + yρ(1 − g) = y·χ(E) + ρ·deg F_a^*V | Riemann–Roch identity right | none |
| 10.1 † | r = 3, g = 1, N = 2 | rank 9; deg 2·4·3 − 2·9 = 6; r·deg V = 18 = 9·2·1 | holds | none |
| 11.1, scale | p = 2, r₀ = 3, β = 2, N = 1, h = 2 | t = 3, A = 5·3 = 15; least power of 2 above 2³ is 16; 16² = 2⁸ ≤ 2¹⁵; 3·16·16 = 768 ≤ 32768; with A = 9, 768 > 512 | holds; summand p needed | none |
| 11.1, templates | proxy rank 3r, length r^N, r^β models | b·a = 3r·r^N ≤ h^A, z = r^β ≤ h^A; M_ι a cloud (c, r, 1) since r·0 ≤ c | fits Part IV §2.1 | none |
| 11.2(b), headline | hypotheses of Part IV §12.1, k algebraically closed | Avail(k): 11.1; PushGood(k): 3.1; DilateVanish(k): 4.1; Extract(k): no section cited | one hypothesis unprovided | R01 |
| 12.2 | κ = 5, c_Δ = 2, x = −4; t = 0 | b = 8, 1 ≤ 8 ≤ 10; H²(X, D; ℤ/1) = 0, b = 1 | holds | none |
| 12.4 | the instance's inputs | 4 classes for bounded exponent + injectivity + compression + deformation = 7 | matches the library's term | none |
| 9.1, Check † | a = (3 5; 7 −3); a = (3 5; 7 4) over k[τ]/(τ²) | (1 + 3τ)(1 − 3τ) − 35τ² = 1; (1 + 3τ)(1 + 4τ) − 35τ² = 1 + 7τ | holds | none |
| 9.2 † | c bound of S, t = d₁ − c | S^∨ ⊗ H^(−t) regular at c + t = d₁; bound max(c − t, c + t) = c + \|t\| | holds | none |

### Sources: the seeded sample

All fifteen read in the worker's extractions of OAI26lib at commit 25d68c0 (files relative to FunctionFieldBSD; line numbers of each file's extraction). No locator was flagged as unverified by the author.

| target | declaration opened | result |
|---|---|---|
| 0.1 | HermitianEndpoint/RegularPull.lean, regular_pull_fixed (27–40), regular_twist_pull (42–53) | two polarisations, fixed f and b, one resolution length; (b) there for quasi-coherent M, wider than the coherent N here |
| 1.2 | LatticeRepresentatives/Root.lean, Return (43–48), jet_closed, closed_jet, div_core, core_div, div_point, extend (54–91), return_exists (95–107) | 0 < j, j ≤ p^a, m ≤ p^a; all eight names exist |
| 3.1 | HermitianEndpoint/PushSpec.lean, PushLaws, PushGood (39–58); PushProof.lean, laws under `[PerfectField k]` (19–22), the instance (56) | four laws as stated; the class over algebraically closed fields, the proof over perfect ones |
| 6.1 | Root.lean, tl_iso_coprime (114), neutral_root (122), neutral_frob (135) | only r coprime to n is assumed |
| 7.1 | LatticeRepresentatives/Compare.lean, lattice, lattice_round (42–57) | 0 < n, 0 < r; quotient and remainder |
| 7.2 | Compare.lean, Small, curvature_pow (115–123) | n : ℕ arbitrary |
| 7.3 | Compare.lean, rounded (190–204) | 0 < j, 0 < m, 0 < n, p coprime to n, the base-change class in universe 1 |
| 8.2 | Compare.lean, budget (145–186) | D = c + 1; threshold p^q ≥ d after G; every n |
| 8.3 | Compare.lean, compare_jet (247–267) | algebraically closed; d₁ = −g − t − D |
| 8.4 | Compare.lean, compare_samples (300–330) | 0 < j, 0 < m, relative dimension 2, every n, T, C, M |
| 10.3 | LatticeRepresentatives/Tame.lean, cloud_regular (95), Return.tracks (164), tame (173–196) | algebraically closed, D smooth, 3 ≤ C, rank y·r |
| 11.1 | HermitianEndpoint/Spec.lean, Admissible, Samples, Abundant, Available (41–81); Proof.lean, scale (67–89), abundant (95), the instance (145) | A = (t + l)·max(b, N + 2), the exponent a + 1 from `exists_nat_pow_near` |
| 11.2 | Assembly/TateSurface.lean, Endpoint.PushGood.functionBSD (137), Endpoint.DilateVanish.functionBSD (141), Endpoint.Available.functionBSD (145), Carrier.Compression.functionBSD (156–163) | the four terms exist; the last takes the extraction term and a common-rank term besides the three (R01) |
| 12.2 | BoundedGerbeExponent/Arithmetic.lean, bound_of_exponent (57–84) | ℓ ≠ char k, sufficiency at every ℓ^t, constant R·scalar |
| 12.4 | BoundedGerbeExponent/UniformBound.lean, boundedExponent (62–70) under four classes (60), exclusion (72–74); TateSurface.lean, SurfaceTate.Exclusion.functionBSD (214–223) | seven inputs |

OAI26TCD, every page locator of the README and the manifest, read at the page marker and the running number: Theorem 2.7 (p. 9), Theorem 3.11 (p. 21), Lemma 10.3 (p. 49), Proposition 10.7 (p. 51), display (12.1) (p. 56), Lemma 12.1 (p. 57), §12.2 (p. 58), Definition 12.2 and §12.3 (p. 59), §12.4 (p. 61). All are on the pages given; the one slip is C02.

### Library declarations opened at the pins

Mathlib: `Nat.gcd_eq_gcd_ab` (Data/Int/GCD.lean), `exists_nat_pow_near` (Algebra/Order/Archimedean/Basic.lean), `Matrix.det` (LinearAlgebra/Matrix/Determinant/Basic.lean), `AlgebraicGeometry.Smooth`, `Flat`, `IsFinite`, `IsAffineHom` (AlgebraicGeometry/Morphisms). Lean core, toolchain v4.37.0-rc1: `Nat.div_add_mod` (Init/Data/Nat/Div/Basic.lean), n·(m/n) + m % n = m. Tau Ceti: `iterateFrobenius_naturality`, `iterateFrobenius_add` (AlgebraicGeometry/Frobenius/Iterate.lean), `exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` (Frobenius/Thickening.lean), `cohomologyPushforwardIsoOfIsAffineHom` (Cohomology/PushforwardAcyclic/Affine.lean), `pushforwardTensorPullbackIso` (VectorBundle/ProjectionFormula.lean), `finrank_relativeFrobenius_of_smoothOfRelativeDimension` (Frobenius/Smooth.lean), `vectorBundleDegree` (VectorBundle/Degree.lean). All exist under the names the README gives.

### Supplier citations of the changed sections

Heads read: TwistedBundlesAndHermitianPencilsPartIV, design on the board (board commit 506968a); TwistedBundlesAndHermitianPencilsPartIII, package on the board (board commit 3c9022b); the open heads of RankGapsOnThickCrosses (0eaa575, newer than the last round's), RankGapsOnThickCrossesPartII (8de18a3), TwistedBundlesAndHermitianPencils (2c3f882), PlanarPricesInPositiveCharacteristic (031ad26, newer), RankTestsAndBlockApproximation (1531293).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 3.1, 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes: affine smooth B of relative dimension 1, τ cutting out a k-point, π proper with a split flag, jets X_j | |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes | yes: C, Δ with δ and deg Δ ≥ 0, ample bundle on X, flag over π, H ⊗ H_x⁻¹ ≅ π^*Δ | |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2, 3.1 | yes | yes: x-flat, fit, good; iterated extensions; the four push laws, word for word | |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV §3.2 | yes | yes: the four dilation laws | |
| 6.1 | RankGapsOnThickCrosses §§2.2, 2.3 | yes | yes | head moved, ids unchanged |
| 6.1, 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | §0.34 at the open head of RankGapsOnThickCrosses | yes: (a) F^*L ≅ L^(p^e); (b) for m ≥ 1; (e) rank p^(ne) | |
| 7.1 | Lean core `Nat.div_add_mod` | yes | yes | |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV §§2.1, 2.2, 2.3 | yes | yes: templates with a, b ≥ 1, z ≤ λ, b·a ≤ λ; admissibility; sampling for n ∈ ℕ and every g, with multiplicity #I·p^(3q) | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §§0.3, 2.4, 3.1, 3.2 | yes | yes | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | yes | no: it derives Comp(k) from four statements, not three, and the form stated in 11.2(b) is its geometric form | R01 |
| 11.2, 12.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2 | yes | yes: deformation data with their scalar; sufficiency at n ≥ 1 | |
| 11.2 | TwistedBundlesAndHermitianPencils Conventions (iii), §4.4 | yes | yes: root data; curve-zero classes over algebraically closed k | |
| 11.2, 12.2 | RankGapsOnThickCrossesPartII §15.2 | yes | yes: compressed and admissible families | |
| 12.1 | TwistedBundlesAndHermitianPencils §§3.1, 4.3, 4.4 | yes | yes: β_ζ(v) := exp_ζ(π v) for ζ on Spec k, k algebraically closed | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §§0.3, 0.4, 0.7 | yes | yes: powers of pair classes, the class 0; §0.7 on noetherian integral schemes with regular local rings | |
| 12.1, 12.2 | RankGapsOnThickCrosses §§1.3, 2.8 | yes | yes: boards; (L2), levels, badness, (i) | |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | yes | yes, as a hypothesis ("given"): the geometric form with A before n, z, α | |
| 12.2–12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1, 15.3 | yes | yes: §15.3 defines bounded exponent with κ after c; (i) and (ii) | |
| 12.3, 12.4 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes | yes: Y smooth projective integral of dimension 2, data sufficient at every ℓ^t | |
| 12.3 | TwistedBundlesAndHermitianPencils §§4.1, 4.5; RankGapsOnThickCrosses §§1.2, 1.4 | yes | yes: Excl(k), Excl(p); boards of scale p^n for multiples of n₀ | |
| 12.4 | RankTestsAndBlockApproximation §§6.2, 8.7; PlanarPricesInPositiveCharacteristic §6.4 | yes | yes: §6.4(c) over every field | head moved, id unchanged |

### The checks

Dependency check:

```
candidate: TwistedBundlesAndHermitianPencilsPartV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 84 roadmaps, 340 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Section check: 34 lines, every one `UNRESOLVED: … no roadmap has that name`, 23 for TwistedBundlesAndHermitianPencilsPartIV and 11 for TwistedBundlesAndHermitianPencilsPartIII, at README lines 276, 315, 381 (three), 382, 457, 458, 648, 725, 777 (three), 978 (two), 1018, 1057 (five), 1058 (two), 1119 (three), 1158 (four), 1192 (two) and 1223 (two); it closes:

```
sections: 34 finding(s) against b7ac6c7e4d6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no unresolved line for any other roadmap. The 23 lines are F01 of round 1, settled as not actionable in this package; the 11 are the edges that the repair of round 2's F01 made visible. Neither is raised again: both suppliers exist on the board with the cited sections (table above), and neither has a roadmap text the check can read. They are reported to the human reviewers below.

### Duplication, headlines, downstream use

Duplication by object: searched the open roadmap pull requests and main for nonspecial twists, kernel bundles of evaluation, deformation with fixed or prescribed determinant, regularity under a fixed pull-back and a factorisation of Frobenius through a thickening. One neighbour found, and it is not a duplicate (C03). AlgebraicCurves puts nonspecial refinements outside its scope, as the README says. What RankGapsOnThickCrosses adds to SchemeAndStackFoundations (§§0.32, 0.34, 2.26, 2.28, 2.29) and to AlgebraicModuliForArithmeticGeometry (§1.8) is still there under those ids at its newer head, and is cited, not planned again.

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils, TwistedBundlesAndHermitianPencilsPartII, DivisorClassesOnSurfacesOverFiniteFields (the two other lists are empty); panels, boards, the cochain model and levels are RankGapsOnThickCrosses's; compressed families and bounded exponent RankGapsOnThickCrossesPartII's; the bound and Excl are TwistedBundlesAndHermitianPencils's; DivisorClassesOnSurfacesOverFiniteFields owns the surface statement from the manuscript's joints and shares no object with this roadmap (C01 is about how it is described).

Headlines (from the Summary): good pushes and vanishing (3.1, 4.1), availability (11.1), compression (11.2), exclusion from bounded exponent (12.3). There is no `Suggested.lean` at the design stage, so no elaboration and no one-tactic probe; C04 is about the plan for it.

Downstream use: availability (Part IV §2.4), 6 clauses: k algebraically closed, panel → RankGapsOnThickCrosses §1.2; path with smooth total space → Part III §20.1; L_i trivial along D → Part II Conventions (i); abundance, admissibility, sampling, jet templates → Part IV §§2.1–2.4; (c, A) before (j, m, n, family) → 11.1 route (scale, 9.2, 10.2, 10.3); the sampling conclusion → 8.4.

Downstream use: compression (Part IV §12.1, geometric form), 6 clauses: deformation data and sufficiency → Part III §§24.1, 24.2; root datum, curve-zero class → TwistedBundlesAndHermitianPencils Conventions (iii), §4.4; carried pair class → Part IV §0.3; compressed of degree A → RankGapsOnThickCrossesPartII §15.2; the three named statements → 11.1, 3.1, 4.1; the extraction statement → no provider cited (R01).

Downstream use: Excl(p) (TwistedBundlesAndHermitianPencils §4.5), 5 clauses: X, g, D for an integral surface Y → Part III §25.1; board of scale p^n with tilt F_n → RankGapsOnThickCrosses §1.4(ii) and TwistedBundlesAndHermitianPencils §4.1; bounded exponent → RankGapsOnThickCrossesPartII §15.3; the bound for (F_n, ℓ, p^n) → 12.2 with 12.1; B before t → κ·c_Δ in 12.2.

Organisation: the layers are named by their mathematics, and their order is forced by the needs (6.2 needs 1.2; 7.3 needs 6.3; 8.4 needs 6.3, 7.2, 8.2, 8.3; 11.1 needs 7.3, 8.4, 9.2, 10.2, 10.3; Layer 4 needs none of Layers 0–3). No machine path, no pull-request number and no gap token is in the README.

Filed text: 13 sections compared; departures: none. 11.2 and Layer 0 are additions beyond the filed text, and R01 is about the route of the first; the filed §12 takes compression as a named input, which 12.2–12.4 still do. The filed §13(a) cites DivisorClassesOnSurfacesOverFiniteFields §§6–8 and 11 (board issue 40793), which that roadmap's text does not have under those numbers (C01).

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and there is no `Suggested.lean` to elaborate.
- The designs of Part IV and of RankTestsAndBlockApproximationPartII and the package of Part III were read at one board commit each; all three are under review, and a later head may state the cited sections otherwise. Part IV moved once between the last repair here and this review.
- The proofs inside OAI26lib were read as text at the declarations listed, not built. The files of SteinerBundles and JacobianSampling beyond their Theorem.lean, DilateProof.lean and Jet.lean were not reopened this round.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Order: 34 citations resolve only against board texts under review (Part IV's design, 23; Part III's package, 11), and Part IV is not in the merge order; the repair of R01 adds RankTestsAndBlockApproximationPartII, also a board design only.
- Licence: OAI26lib and OAI26TCD are in a repository under Apache-2.0 whose copyright line is not filled in (sources.toml, both entries); the design quotes neither.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f9f7c395cef80d0352c4be9e8f4ead53eca35b8c", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
