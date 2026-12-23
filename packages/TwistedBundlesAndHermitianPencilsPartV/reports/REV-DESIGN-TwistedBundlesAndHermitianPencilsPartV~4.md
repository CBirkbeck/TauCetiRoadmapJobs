<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42318#issuecomment-7981084125 -->
Review (claude) of df7e6a0

Verdict: accepted

**Source independence:** 15 sampled statements and 6 docstrings compared with OAI26lib, and the scale bullet with OAI26TCD (p. 56); none shared (longest common run 2 words); largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib's folders and OAI26TCD's sections: independent (the section numbers are those of the filed list, and the layers group them by what 11.1 and 12.3 need).

**Research link:** the endpoint statements and the exclusion statement are the last steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields and the Birch and Swinnerton-Dyer formula over global function fields in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean; this rests on the README's Scope section and on the source files read.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these endpoint and exclusion statements. Their field is algebraic geometry; the assembly connects them to Tate and function-field BSD. The pinned Frobenius, invertible-sheaf and degree APIs provide contact with the existing library. No refereed status is asserted for either source.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. The one finding of round 3 is repaired, and the repair holds against the texts it cites as they stand now: TwistedBundlesAndHermitianPencilsPartIV §12.1 derives compression from the three endpoint statements and the extraction statement, and RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4 give the extraction statement over every infinite field. All four small corrections of round 3 are applied. There is one small correction and two format notes, none blocking. This lane does not elaborate, and a design has no `Suggested.lean`.

Source independence: 15 sampled statements and 6 docstrings compared with OAI26lib, and the scale bullet with OAI26TCD (p. 56); none shared (longest common run 2 words); largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib's folders and OAI26TCD's sections: independent (the section numbers are those of the filed list, and the layers group them by what 11.1 and 12.3 need).

Research link: the endpoint statements and the exclusion statement are the last steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields and the Birch and Swinnerton-Dyer formula over global function fields in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean; this rests on the README's Scope section and on the source files read.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these endpoint and exclusion statements. Their field is algebraic geometry; the assembly connects them to Tate and function-field BSD. The pinned Frobenius, invertible-sheaf and degree APIs provide contact with the existing library. No refereed status is asserted for either source.

## C01 — The statement of 12.4 lists the rank test three times over, so its inputs cannot be matched to the seven of the formal term.

A reader who sets 12.4 beside the formal library's term counts nine comma-separated inputs where the term has seven, and cannot tell which are hypotheses. The statement (lines 1222–1229) names, between the push law and the score gap, "the rank test in the form that RankGapsOnThickCrossesPartII §15.3(i) takes", then "the detector exclusion (RankTestsAndBlockApproximation §8.7) with its planar input", then "the recipe exclusion from a price system with Euclidean wires". At the open head of RankGapsOnThickCrossesPartII, §15.3(i) takes one hypothesis, the recipe exclusion of RankTestsAndBlockApproximation §6.2, and uses §8.7(b) in its route; §15.3(ii) supplies the recipe exclusion from PlanarPricesInPositiveCharacteristic §6.4(c). The formal term SurfaceTate.Exclusion.functionBSD has one argument for all of this, Coding.Theorem.functionBSD (OAI26lib, Assembly/TateSurface.lean, lines 214–223 of the worker's extraction). The three phrases are therefore one input, as the Scope paragraph already says ("the rank test with its planar input (…, through RankGapsOnThickCrossesPartII §15.3)", line 1347).

The smallest change: write the three phrases as one input in 12.4, for example "the rank test with its planar input, in the form in which RankGapsOnThickCrossesPartII §15.3 takes it (the recipe exclusion of RankTestsAndBlockApproximation §6.2, the detector exclusion of §8.7 and the price system of PlanarPricesInPositiveCharacteristic §6.4)". No statement changes: 12.4 is an implication and stays true.

## N01 — Two ids that the supplier contracts name are added to SchemeAndStackFoundations by more than one open pull request: the second to merge renumbers its addition and its citations.

§0.32 is added by RankGapsOnThickCrosses (fibres and the projection formula) and by RankGapsOnThickCrossesPartII (another subject); a §2.26 is added by RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils and DivisorClassesOnSurfacesOverFiniteFields, and by the package of Part IV. The contracts here say "§0.32, which RankGapsOnThickCrosses adds" and "§2.26, which RankGapsOnThickCrosses adds" (lines 1496, 1504). Every *Needs:* line cites these sections by layer and title, so no edge is lost; only the parenthetical ids in the contracts will need to follow.

## N02 — The plan's entry for 11.2 lists "U.X smooth over k" among the hypotheses of the whole target.

Comp(k) in 11.2(b) is for every panel; only its geometric form asks U.X smooth, as the README says. The plan's `hypotheses` array would better say so ("U.X smooth over k, for the geometric form").

## Questions for the author

- 12.3 is an implication from four inputs. At the heads I read, RankGapsOnThickCrossesPartII §15.3(ii) proves bounded exponent for every board over every algebraically closed field of prime characteristic, 11.2(b) proves compression, TwistedBundlesAndHermitianPencils §3.1 proves injectivity at the generic point, and TwistedBundlesAndHermitianPencilsPartIII §25.1 has a route. Is any of the four still a hypothesis in the sense of Conventions (v)? The filed text says that the exclusion statement is not asserted without its inputs, and the design carries that; I ask only whether a sentence saying which inputs are theorems of their sections would be true. I did not check the routes of §15.3(ii) and §25.1.

## Verified sound

### The finding and corrections of round 3

| remark | state | the passage now |
|---|---|---|
| F01 (P2), compression derived from three statements where Part IV needs four | repaired | 11.2(b), lines 1057–1063: "its clauses (i)–(iv) are RankTestsAndBlockApproximationPartII §§4.1–4.4, which hold over every field, and its clause (v) … is RankTestsAndBlockApproximationPartII §6.4, which asks #k ≥ 2d and so applies to the infinite field k for every d. TwistedBundlesAndHermitianPencilsPartIV §12.1 derives Comp(k) from the three endpoint statements, which hold by (a), and Extract(k); it derives the geometric form from Comp(k)." The *Needs:* line (1065–1069), the Dependencies of Layer 3 (1096–1100) and the contracts (1448, 1458, 1478–1484) cite the same |
| C01 (DivisorClassesOnSurfacesOverFiniteFields called planned) | repaired | Summary line 4; consumers lines 1267–1270 cite its §§9.1, 10.3, 10.5, 10.7, 10.8; lines 1338–1343 give the seven-input route to the formal library. All eight cited headings exist at its present head (6ef3960, newer than the one the repair read), and §9.1(a) there takes (P′)_p and the joints of §§7.3, 8.4, 8.5 |
| C02 (display (12.1)) | repaired | line 1362: "The scales of display (12.1), in the opening of §12 (p. 56)"; OAI26TCD line 2823 is the display, under the running number 56; the manifest's locator says the same |
| C03 (how the planned Frobenius section differs from §0.26) | repaired | lines 1293–1297 and 1526–1528; §0.26 on main states `frobenius_factors_through_universalHomeomorphism` for finite universal homeomorphisms of 𝔽_p-schemes of finite type, "some power" |
| C04 (the acceptance test) | repaired | Conventions (viii), lines 182–183: the acceptance test states no theorem |
| N01 | carried | see N01 above |

The repaired pattern elsewhere: every place that says what compression rests on now names the extraction statement (Summary line 13, Layer 3 opening line 819, Scope lines 1316 and 1334–1336, contract line 1458, the plan's summary and Part IV entry); I found no remaining "three named statements". No word "planned" remains in the README or the plan.

### Adversarial table

Values are mine. Rows for the 15 sampled targets, the headlines and the passages the repair changed. For the targets not listed (1.1, 6.1, 7.2, 8.1, 9.1, 9.2, 10.2, 12.1, 12.3) and the six planned supplier sections I rely on the rows of rounds 2 and 3, which carry computed values; I recomputed those marked †.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1(a), Check | ℙ¹, f = F_e, M = O(−1), b = 0 | O(n − 1) acyclic for n ≥ 0; f^*M = O(−p^e), O(n − p^e) acyclic iff n ≥ p^e − 1; no C for all e | C depends on f | none |
| 0.1(b) | N regular at d, A a line bundle | (a) gives f^*A regular at C; tensor rule: d + C + t₀ | C′ = C + t₀ | none |
| 1.2(iii) | (j, m, a) = (1, 0, 0); (1, 2, 0) | C_(1,0) = ∅, return (id, ∅ → D); on D_2 the pull-back of x is x ≠ 0 | exists; none exists | none |
| 3.1 (good), headline | p = 2, q = 3, r = 1, d = 2, χ(E) = 5 | Σ_(i<8)(5 − 2i) = 40 − 56 = −16 ≤ 384; exponent np^q − i ≥ 3·8 − 7 = 17 = 2p^q + 1; 8 layers of rank 8: 64 = r·p^(2q) | consistent | none |
| 4.1 (negative) | m = 1, deg Δ = 2, deg A = −3; Δ = O, A = O, M = O | (p^q − 1)·2 − 3p^q = −p^q − 2 ≤ −p^q; second case: section 1 ≠ 0 for every q | strict inequality needed | none |
| 4.1 (positive) | s = m + 1, a = mp^q − 1 | sp^q − a = p^q + 1 > p^q; deg(Δ^a ⊗ A^(p^q)) ≥ p^q·1 | both twists ≥ p^q | none |
| 6.2 | product path, j = m = 1, a = 0, return (id, id) | K = tl(V), T′ = T, W = T\|_D ≅ tl(M)^(p⁰) = tl(div^*M) | reduces to the hypothesis | none |
| 6.3 | n = 1, V = O, T = 1 | g = 1 forced; T′ = 1 has i^*T′ = 1 = T^(p^q); M = O_D | matches | none |
| 7.1 | n = 3, r = 2, v = (2, 1); ceiling with v = 2 | u = (1, 0), w = (1, 2); L₁⁴L₂²·L₁⁻³ = L₁L₂²; ⌈4/3⌉ = 2 = r, w = −2 | floor is right | none |
| 7.3 | a = 0; p = 2, a = 2, n = 3, v = (2, 1) | r = 1: u = 0, w = v; r = 4: u = (⌊8/3⌋, ⌊4/3⌋) = (2, 1) < 4, w = (2, 1) < 3 | holds | none |
| 8.2 | c = 2, n = 3, t = 2, d = 7; n = 0 | (c + 1)(nt + 1) − (d + tnc) = 21 − 19 = 2; p^q ≡ 1 mod 0 only at q = 0 | holds | none |
| 8.3, Check | 𝔽₂, ℙ¹, O → O(1) | x(0 : 1) = 0, y(1 : 0) = 0, (x + y)(1 : 1) = 0, and the zero map | none of 4 bijective at all three | none |
| 8.3 | D given | d₁ + D + t₀ = −g₀; generated from 0, acyclic at 0 | holds | none |
| 8.4 | n = 3, p = 2, q = 2; rank | 4 ≡ 1 mod 3, (curv T)⁴ = curv T; jet Frobenius rank p^q·p^(2q) = p^(3q) | matching applies; multiplicity right | none |
| 10.1 | r = 3, g = 1, N = 2; twists | rank 9, deg 2·4·3 − 2·9 = 6, r·deg = 18 = 9·2·1; deg(A(−ry_i − z_l)) = (r + g) − r − 1 = g − 1 | holds | none |
| 10.3 | cloud (c, p^a, y), E of rank ρ | χ(F_a^*V ⊗ E) = y·deg E + ρ·deg F_a^*V + yρ(1 − g) = y·χ(E) + ρ·deg F_a^*V; ρ·deg F_a^*V ≤ ρ·y·c | bounded by a multiple of y·ρ·d | none |
| 11.1, scale | p = 2, r₀ = 3, β = 2, N = 1, h = 2 | t = 3, A = 15, r = 16; 16² = 2⁸ ≤ 2¹⁵; 3·16·16 = 768 ≤ 32768; with A = 9, 768 > 512 | holds; summand p needed | none |
| 11.1, templates | proxy rank 3r, length r^N, r^β models | b·a = 3r·r^N ≤ r^(N+2) ≤ h^A as r ≥ 3; M_ι a cloud (c, r, 1) since r·0 ≤ c | fits Part IV §2.1 | none |
| 11.2(b), headline (repaired) | hypotheses of Part IV §12.1; k = 𝔽̄_p, d = 2, 10⁶; k = 𝔽₂, d = 2 | Avail(k): 11.1; PushGood(k): 3.1 (k perfect); DilateVanish(k): 4.1; Extract(k): §§4.1–4.4 over every field, §6.4 with ∞ ≥ 2d; over 𝔽₂, 2 < 4 and nothing is claimed | all four provided for algebraically closed k | none |
| 11.2, Locator | TateSurface.lean, lines 156–163 | arguments: Extraction, PushGood, DilateVanish, Available, Gabber | "the four before it and … the common rank" | none |
| 12.2 | κ = 5, c_Δ = 2, x = −4; t = 0 | b = 8, 1 ≤ 8 ≤ 10; H²(X, D; ℤ/1) = 0, b = 1 | holds | none |
| 12.2, geometric form | the panel of a board | RankGapsOnThickCrosses §1.3: π and D → Spec k smooth, so U.X smooth | Part IV §12.1's geometric form applies | none |
| 12.3, headline † | Y in Excl(k) and in Part III §25.1 | "surface over k that is integral" = smooth projective integral of dimension 2 (TwistedBundlesAndHermitianPencils Conventions (ii)); §25.1 takes the same Y | quantifiers agree | none |
| 12.4 | the term's arguments | 7: ExpansionLaw, PushLaw, Coding.Theorem, MasterGap, Fld.Generic, Compression, GeometricDeformation | true; the prose lists 9 | C01 |
| Scope, §0.26 versus the planned section | Spec k[τ]/(τ^j), j ≤ p^a; j = p^a + 1 | ρ^# : c ↦ c^(p^a) on k; τ^(p^a) ≠ 0 | exact exponent; differs from "some power" | none |
| planned: simultaneously nonspecial twists † | g = 1, δ = 0, L = O | deg = 0 = g − 1; subtracting a point where a section of L ⊗ A does not vanish keeps H¹ = 0 down to degree g − 1 | holds | none |

### Sources: the seeded sample

All fifteen read in the worker's extractions of OAI26lib at commit 25d68c0 (files relative to FunctionFieldBSD; line numbers of each file's extraction). The author flagged no locator as unverified.

| target | declaration opened | result |
|---|---|---|
| 0.1 | HermitianEndpoint/RegularPull.lean, regular_pull_fixed (27–40), regular_twist_pull (42–53) | two polarisations, fixed f and b; the constant is a maximum over a finite interval of twists |
| 1.2 | LatticeRepresentatives/Root.lean, Return (43–48), jet_closed, closed_jet, div_core, core_div, div_point, extend (54–91), return_exists (95–107) | 0 < j, j ≤ p^a, m ≤ p^a |
| 4.1 | HermitianEndpoint/DilateSpec.lean, TorsionFreeOver, DilateLaws, DilateVanish (43–74) | 0 < m < s, 0 < deg A; deg A < −m·deg Δ; the class over algebraically closed fields |
| 6.2 | Root.lean, Return.lift_root (173–185) | p coprime to n, the base-change class in universe 1 |
| 6.3 | Root.lean, Matches (200–206), Return.neutral_match (154), Return.match_line (211–215) | M with M^n trivial and matching |
| 7.1 | LatticeRepresentatives/Compare.lean, lattice, lattice_round (42–57) | 0 < n, 0 < r; quotient and remainder |
| 7.3 | Compare.lean, rounded (190–204) | 0 < j, 0 < m, 0 < n, p coprime to n |
| 8.2 | Compare.lean, budget (145–160) | D = c + 1; threshold after G; every n |
| 8.3 | Compare.lean, compare_jet (247–262) | algebraically closed; d₁ = −g − t − D |
| 8.4 | Compare.lean, compare_samples (300–330) | relative dimension 2, every n, T, C, M |
| 10.1 | JacobianSampling/Theorem.lean, exists_sampler (106–125) | N > −χ(O), C = N·g, r·deg V = r^N·C |
| 10.3 | LatticeRepresentatives/Tame.lean, cloud_regular (95), Return.tracks (164), tame (173–196) | algebraically closed, D smooth, 3 ≤ C, rank y·r |
| 11.1 | HermitianEndpoint/Proof.lean, scale (67–89), the instance (145) | A = (t + l)·max(b, N + 2), exponent a + 1 from `exists_nat_pow_near` |
| 11.2 | Assembly/TateSurface.lean, the five closed terms (133–163) | as the Locator says |
| 12.2 | BoundedGerbeExponent/Arithmetic.lean, br_kill (43–53), bound_of_exponent (57–84) | ℓ ≠ char k, sufficiency at every ℓ^t, constant R·scalar |

OAI26TCD: display (12.1) (line 2823, p. 56), Lemma 12.1 (p. 57) and Definition 12.2 (p. 59) read at the running numbers; the other page locators were read in round 3 and are unchanged.

### Library declarations opened at the pins

Mathlib: `Nat.gcd_eq_gcd_ab` (Data/Int/GCD.lean), `exists_nat_pow_near` (Algebra/Order/Archimedean/Basic.lean). Tau Ceti: `AlgebraicGeometry.Scheme.iterateFrobenius`, `iterateFrobenius_add`, `iterateFrobenius_naturality` (AlgebraicGeometry/Frobenius/Iterate.lean); `exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` (Frobenius/Thickening.lean: affine, I² = ⊥, 0 < n, as the contract says); `Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom` (Cohomology/PushforwardAcyclic/Affine.lean); `Scheme.Hom.pushforwardTensorPullbackIso` (VectorBundle/ProjectionFormula.lean); `finrank_relativeFrobenius_of_smoothOfRelativeDimension` (Frobenius/Smooth.lean); `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` (VectorBundle/Degree.lean); `LineBundleClass.IsAmple` (LineBundle/Ample.lean); `Scheme.Modules.Cohomology` (Cohomology/Basic.lean). A search of the pinned Tau Ceti and Mathlib for a structure `Panel` or a definition `Gerb` finds none, as Conventions (viii) says.

### Supplier citations resolved

Heads read: TwistedBundlesAndHermitianPencilsPartIV, now a package on the board (board commit b6e1d3c, later than the design the repair read); TwistedBundlesAndHermitianPencilsPartIII, package on the board (3fc6a2f); RankTestsAndBlockApproximationPartII, design on the board (9e41f61); the open heads of RankGapsOnThickCrosses (0eaa575), RankGapsOnThickCrossesPartII (ba2c7a7, newer), TwistedBundlesAndHermitianPencils (2c3f882), TwistedBundlesAndHermitianPencilsPartII (ebd44f1), DivisorClassesOnSurfacesOverFiniteFields (6ef3960, newer), RankTestsAndBlockApproximation (1531293), PlanarPricesInPositiveCharacteristic (031ad26); SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry, EtaleCohomologyFoundations and NashBlowups on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV Conventions (v) | yes | yes: Extract(k) as clauses (i)–(v), "the statements of RankTestsAndBlockApproximationPartII §§4.1, 4.2, 4.3, 4.4 and 6.4 read over k" | |
| 11.2, 12.2–12.4 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | yes | yes: "if Avail(k), PushGood(k), DilateVanish(k) and Extract(k) hold, then Comp(k) holds", and "Comp(k) implies its geometric form" | |
| 11.2 | RankTestsAndBlockApproximationPartII §§4.1–4.4 | yes | yes: goodness from layers; extensions when D obeys the laws, ranks added; products, ranks added; Iter, rank times n; k arbitrary (its Conventions) | d ≥ 2 there, as for panels (RankGapsOnThickCrosses §1.2) |
| 11.2 | RankTestsAndBlockApproximationPartII §6.4 | yes | yes: "if #k ≥ 2d, in particular if k is infinite, an extractor for k and q exists" | |
| 3.1, 4.1, 8.4, 10.3, 11.1 | TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2, 2.1–2.4, 3.1, 3.2 | yes | yes: fit, good; iterated extensions and hits; jet templates with a, b ≥ 1, z ≤ λ, b·a ≤ λ; admissibility; sampling for n ∈ ℕ with multiplicity #I·p^(3q); Avail(k); the four push laws and the four dilation laws as restated here | unchanged from the design |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §§0.3, 0.4, 0.7 | yes | yes | |
| 1.1–8.3 | TwistedBundlesAndHermitianPencilsPartIII §§20.1, 20.2 | yes | yes: affine smooth B with τ cutting out a k-point, proper π with a split flag, jets; C, Δ with deg Δ ≥ 0, H ⊗ H_x⁻¹ ≅ π^*Δ | |
| 11.2, 12.2, 12.3 | TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2, 25.1 | yes | yes: scalar c ≥ 1; sufficiency at n ≥ 1; Y smooth projective integral of dimension 2, data sufficient at every ℓ^t | |
| 6.2, 12.1, 12.2 | RankGapsOnThickCrosses §§1.2, 1.3, 2.8 | yes | yes: d ≥ 2; boards with π and D smooth, scale q; (L2) with its third clause; levels with curv c = g^q/Q^*g | |
| 12.2–12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1, 15.2, 15.3 | yes | yes: compressed of degree c; admissible family for (L, c, r); bounded exponent with κ after c; (i) and (ii) | see C01 |
| 12.1–12.3 | TwistedBundlesAndHermitianPencils Conventions (ii), (iii), §§3.1, 4.1, 4.3, 4.4, 4.5 | yes | yes | |
| consumers, Scope | DivisorClassesOnSurfacesOverFiniteFields §§7.3, 8.4, 8.5, 9.1, 10.3, 10.5, 10.7, 10.8 | yes | yes | prose only, no supplier edge |
| Layers 0–3 | SchemeAndStackFoundations §§0.26, 0.29, 2.6, 2.11, 3.2, 3.3, 4.6; AlgebraicModuliForArithmeticGeometry Layer 1; EtaleCohomologyFoundations §F.0.4; NashBlowups §5.3 | yes, on main; §§0.32, 0.34, 2.26, 2.28, 2.29 and AlgebraicModuliForArithmeticGeometry §1.8 at the head of RankGapsOnThickCrosses | yes | N01 |

The six planned additions: each has a `gaps` entry in the plan, names SchemeAndStackFoundations (on main) and a layer whose heading exists there (Layer 0: schemes and morphisms; Layer 2: sites and scheme cohomology; Layer 3: curves, divisors and Picard objects; Layer 4: deformations, formal schemes, models and alterations), is stated in the supplier's generality, and is listed under that supplier in the contracts as a section the roadmap adds. Searches of main and the open roadmap pull requests for nonspecial twists, kernel bundles of evaluation, deformation of bundles with fixed or prescribed determinant and regularity under a fixed pull-back found no statement of them (AlgebraicCurves puts nonspecial refinements outside its scope; LefschetzPencilsAndVanishingCycles has the kernel bundle of evaluation of linear forms at a point, a special case in another setting).

### The checks

Dependency check:

```
candidate: TwistedBundlesAndHermitianPencilsPartV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 85 roadmaps, 343 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Section check: 37 lines, every one `UNRESOLVED: … no roadmap has that name`: 23 for TwistedBundlesAndHermitianPencilsPartIV, 11 for TwistedBundlesAndHermitianPencilsPartIII and 3 for RankTestsAndBlockApproximationPartII (README lines 277, 316, 382–383, 458–459, 649, 726, 778, 980, 1020, 1066–1067, 1069, 1131, 1171, 1205, 1236). It closes:

```
sections: 37 finding(s) against 434b47fac179 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and no unresolved line for any other roadmap. The 23 lines were settled in round 1 as not actionable in this package, the 11 in round 3 on the same ground; the 3 new ones are the citation that round 3 asked for. All three suppliers exist on the board with the cited sections (table above), and none has a roadmap text the check can read. I do not raise them; they are reported to the human reviewers.

### Duplication, headlines, downstream use, organisation, filed text

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils, DivisorClassesOnSurfacesOverFiniteFields (the two other lists are empty); panels, boards, the cochain model and levels are RankGapsOnThickCrosses's; compressed families and bounded exponent RankGapsOnThickCrossesPartII's; line bundles trivial along a subscheme TwistedBundlesAndHermitianPencilsPartII's; the bound and Excl TwistedBundlesAndHermitianPencils's; DivisorClassesOnSurfacesOverFiniteFields owns the surface statement from the manuscript's joints and shares no object with this roadmap. No other open pull request changes this roadmap, and none drops an id it cites.

Headlines (from the Summary): good pushes and vanishing (3.1, 4.1), availability (11.1), compression (11.2), exclusion from bounded exponent (12.3). Each is stated in its layer with the hypotheses of the Summary. There is no `Suggested.lean` at the design stage, so no elaboration and no one-tactic probe; Conventions (viii) plans a file that states no theorem.

Downstream use: availability (Part IV §2.4), 6 clauses: k algebraically closed, panel → RankGapsOnThickCrosses §1.2; path with smooth total space → Part III §20.1; L_i trivial along D → Part II Conventions (i); abundance, admissibility, sampling, jet templates → Part IV §§2.1–2.4; (c, A) before (j, m, n, family) → the constants of 11.1 (8.4, 9.2, 10.2, 10.3, the scale); the sampling conclusion → 8.4.

Downstream use: compression (Part IV §12.1, Comp(k) and its geometric form), 6 clauses: deformation data and sufficiency → Part III §§24.1, 24.2; root datum and curve-zero class → TwistedBundlesAndHermitianPencils Conventions (iii), §4.4; carried pair class → Part IV §0.3; compressed of degree A → RankGapsOnThickCrossesPartII §15.2; the three endpoint statements → 11.1, 3.1, 4.1; the extraction statement → RankTestsAndBlockApproximationPartII §§4.1–4.4, 6.4.

Downstream use: Excl(p) (TwistedBundlesAndHermitianPencils §4.5), 5 clauses: X, g, D for an integral surface Y → Part III §25.1; board of scale p^n with tilt F_n → RankGapsOnThickCrosses §1.4(ii) and TwistedBundlesAndHermitianPencils §4.1; bounded exponent → RankGapsOnThickCrossesPartII §15.3 (a hypothesis of 12.3); the bound for (F_n, ℓ, p^n) → 12.2 with 12.1; B before t → κ·c_Δ in 12.2.

Organisation: the layers are named by their mathematics and their order is forced by the needs (6.2 needs 1.2; 7.3 needs 6.3; 8.4 needs 6.3, 7.2, 8.2, 8.3; 11.1 needs 7.3, 8.4, 9.2, 10.2, 10.3; 11.2 needs 3.1, 4.1, 11.1; Layer 4 needs none of Layers 0–3). No machine path, no pull-request number, no gap token and no "must provide" line is in the README, the plan or the manifest. The manifest records both cited works.

Filed text: 13 sections compared; departures: none. Layer 0 and 11.2 are additions beyond the filed text. The filed §13(a) (board issue 40793) cites DivisorClassesOnSurfacesOverFiniteFields §§6–8 and 11; the citation follows that roadmap's text to the ids it has now (§§7.3, 8.4, 8.5, 9.1), as the repair report records.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and there is no `Suggested.lean` to elaborate.
- The package of Part IV, the package of Part III and the design of RankTestsAndBlockApproximationPartII were read at one board commit each; all three are under review, and a later head may state the cited sections otherwise. Part IV moved from design to package between the repair and this review; the cited sections are unchanged.
- The proofs inside OAI26lib were read as text at the declarations listed, not built. The files behind 9.1 (SteinerBundles) and the route of 4.1 (DilateProof.lean and its companions) were not reopened this round beyond the statements.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Order: 37 citations resolve only against board texts under review (Part IV's package, 23; Part III's package, 11; the design of RankTestsAndBlockApproximationPartII, 3), and neither Part IV nor RankTestsAndBlockApproximationPartII is in the merge order.
- Licence: OAI26lib and OAI26TCD are in a repository under Apache-2.0 whose copyright line is not filled in (sources.toml, both entries); the design quotes neither.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "df7e6a0eddeff5b569048b1a0ea2c4131e26fbb4", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartV~4", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
