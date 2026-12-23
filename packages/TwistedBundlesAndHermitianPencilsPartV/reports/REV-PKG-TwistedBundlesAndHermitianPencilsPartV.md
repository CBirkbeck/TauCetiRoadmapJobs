<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43695#issuecomment-7984587726 -->
Review (claude) of 4457bdd

Verdict: needs_changes

**Source independence:** 10 passages compared with 2 sources, none shared; largest share OAI26lib, 26 of 37 locators; contents compared with OAI26lib (the file list of its folder HermitianEndpoint): independent.

**Research link:** the headline targets are the endpoint statements and the exclusion statement in the formal proof accompanying OpenAI (2026), "The Tate conjecture for divisors in positive characteristic"; through TwistedBundlesAndHermitianPencils §5.3 they serve the Tate conjecture for divisors on surfaces over finite fields. Rests on the README's Summary and on OAI26TCD §12.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math), where I read all five headlines as closed declarations; neither source is refereed. Field: algebraic geometry, mathematics. The sources' author (OpenAI) is not the pull request's.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second example of Layer 3 says that 11.1 "asks templates with r^β = 1 model", but in 11.1 the number r is never 1

   A reader who uses the example to calibrate 11.1 is told that, for one line bundle `L_1 = O` and `n = 1`, the templates have a single model. That is not what 11.1 states, and it is not what its route builds. The statement of 11.1 asks only for some jet templates with allowance `c` and limit `(j + m)^A`; it fixes no number of models. The route takes `r = p^a`, the least power of `p` exceeding `(j + m)^t` with `t = max(r₀, 3)` and `j + m ≥ 2`, so `r > 2³ = 8` always, and builds `r^β` models; with `β = 1` this is `r ≥ 9` models. The Check of 11.1 itself computes `r = 16` for `p = 2`, `j + m = 2`, so the example and the Check of the same section disagree (16 models against 1). The value `a = 0` belongs to 9.2, where it is legitimate (`j ≤ p^0` forces `j = 1`, and the bundle has rank 3 on `X_1 = X`); the sentence carries it over to 11.1, where the route does not allow it.

   The smallest change is to the second half of the sentence (Layer 3, Examples, second bullet, line 1076): keep "9.2 with a = 0 gives a bundle of rank 3 on X_1 = X", and replace "and 11.1 asks templates with r^β = 1 model" by what the route gives, for instance "in 11.1 the route takes r = p^a > (j + m)^t ≥ 8 and supplies r^β = r models, each div^*V ⊗ B_u|_(C_(j,m)) with u < r; for p = 2 and j = m = 1 these are 16 models". Tested on the instance that refutes the original: `p = 2`, `r₀ ≤ 3`, `β = 1`, `j = m = 1` gives `t = 3`, `r = 16`, `r^β = 16 ≤ 2^A`.

**Summary.** The package is in good order mathematically: every sampled locator into the formal library and the manuscript was read and supports its statement, every cited supplier section exists and states what is used, the six units for SchemeAndStackFoundations are correct and general, and `Suggested.lean` elaborates with no message. One finding blocks: a worked example at the end of Layer 3 gives the number of models in 11.1 as 1, a value the route of 11.1 never takes. There are two small corrections and two format notes, none blocking.

## C01 — Three of the six new SchemeAndStackFoundations ids are also taken by a supplier that merges first, so the second to merge renumbers its addition and its citations

The package numbers its units §0.32, §2.26, §2.27, §3.9, §3.10 and §4.26, the next free ids on main. RankGapsOnThickCrosses, a supplier of this roadmap, adds in its own open pull request sections numbered 0.32 (fibres and the projection formula), 2.26 (étale direct images along integral morphisms) and 2.27 (Godement cochains), which this README also uses, by title; the board packages of TwistedBundlesAndHermitianPencilsPartIV, TwistedBundlesAndHermitianPencilsPartII and others add 2.26, 3.9 and 4.26 on other subjects. The second to merge renumbers its addition and its citations. Until then a reader holding both texts finds "SchemeAndStackFoundations §0.32" meaning two different sections (README lines 258, 265, 713, 716, 736, 803, 828, 844 and the lists under Scope and Exact supplier contracts); the README's practice of naming each of its own units by title beside the id keeps this readable.

## C02 — The example of Layer 0 is labelled "On a panel U over k" but describes a dilated family

The sentence (Layer 0, Examples, line 230) speaks of `[y : w] : D_μ → ℙ¹` and `π : D_μ → C` "of a dilated family"; a panel has no base curve `C` and no `π` to it (RankGapsOnThickCrosses §1.2 has `π : X → Spec k`), and 4.1 applies 0.1 on a dilated family. Opening the sentence with "On a dilated family over k" makes the label agree with the object.

## N01 — On the dependency lines, sections of TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII are written without the section sign

"TwistedBundlesAndHermitianPencilsPartIV 1.1, TwistedBundlesAndHermitianPencilsPartIV 1.2 and TwistedBundlesAndHermitianPencilsPartIV 3.1" (3.1, 4.1, 7.3, 8.4, 10.3, 11.1, 11.2, 12.1–12.4 and the Dependencies paragraphs) repeats the roadmap's name before every id, so no id is read as this roadmap's own: I added such a citation of "… PartIV 1.2" to the dependency line of 1.1 on a copy of the README, and the section check reported no cycle through this roadmap's 1.2. The house form is `TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1`; write it once the two roadmaps are in the tree.

## N02 — Two locator names are given without their namespace

In 8.1 the declarations are `Cost.Le` and `Cost.box` in Compare.lean (the README writes "Le, box"); in 3.1 and 4.1 "the lemma laws" is a private lemma of PushProof.lean and of DilateProof.lean, reached through the instances named beside it.

## Questions for the author

- 4.1 assumes `k` perfect. The route as written does not seem to use it: (regular, corner) lets a nonzerodivisor `s` of `O_C` act through `s^(p^q)` on a module flat over `C`, and (positive), (negative) use only affine direct images and degrees. The formal library's lemma does take a perfect field (its flatness of the base Frobenius). I did not verify the corner clause without perfectness, so this is a question: is perfectness needed for the statement, or only for the library's route?

## Verified sound

**Automatic checks.** Dependency check: `depcheck: 90 roadmaps, 380 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: citations of roadmaps not on main were read at the heads of the open pull requests that add TwistedBundlesAndHermitianPencilsPartIII, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic and RankTestsAndBlockApproximation; `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).

**Elaboration.** `lake env lean` on `packages/TwistedBundlesAndHermitianPencilsPartV/Suggested.lean`, run from the content repository: no output, no warning (the file declares nothing, so there is no `sorry`). No `set_option`, no sorry'd data, no `lemma`, 64 lines. One-tactic probe: no theorem to probe. `#check` comparison of signatures: no declaration to check.

**Headline theorems** (README Summary): good pushes (3.1), vanishing on dilated families (4.1), availability (11.1), compression (11.2(b)), the exclusion statement from bounded exponent (12.3–12.4). Each is named in the module docstring as not statable, with the carriers missing. I checked the reason at the pins: neither Mathlib nor Tau Ceti has a structure for flags, panels, boards, paths, dilated families, Gerb(X) or twisted lines (object search of both libraries; the hits for "Dilation" and "TwistedLine" are metric dilations and determinant lines of Fredholm operators). No statable headline is absent, none is forced through a stand-in, nothing is padding.

**Library names at the pins** (all opened): Tau Ceti `AlgebraicGeometry.Scheme.iterateFrobenius`, `iterateFrobenius_naturality`, `iterateFrobenius_add` (AlgebraicGeometry/Frobenius/Iterate.lean); `AlgebraicGeometry.Scheme.exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` (Frobenius/Thickening.lean: affine, `I² = ⊥`, `0 < n`, as the README says); `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom` (Cohomology/PushforwardAcyclic/Affine.lean); `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso` (VectorBundle/ProjectionFormula.lean); `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` (Frobenius/Smooth.lean); `TauCeti.AlgebraicGeometry.InvertibleSheaf` (LineBundle/Basic.lean); `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple` (LineBundle/Ample.lean); `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (Cohomology/Basic.lean); `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` (VectorBundle/Degree.lean). Mathlib `Nat.gcd_eq_gcd_ab` (Data/Int/GCD.lean), `exists_nat_pow_near` (Algebra/Order/Archimedean/Basic.lean: `y^n ≤ x < y^(n+1)`, so the least power exceeding `h^t` is at most `p·h^t`), `Matrix.det`, `AlgebraicGeometry.Smooth`, `Flat`, `IsFinite`, `IsAffineHom`; Lean core `Nat.div_add_mod` (Init/Data/Nat/Div/Basic.lean). In the six units: `isUniversalHomeomorphism_iterateFrobenius`, `Spec_map_powRingHom`, `homologyCechComplexIsoCohomology`, `InvertibleSheaf.eulerDegree`, `InvertibleSheaf.subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree`, Mathlib `MvPolynomial.funext`, `Ideal.subset_union_prime`, `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen`, `SheafOfModules.GeneratingSections`, `Matrix.trace`: all exist. No backticked name in the README is presented as this roadmap's own.

**Sources: the seeded sample** (15 targets, all read in the formal library at commit 25d68c0, fetched from the publisher's repository through the sources service; the manifest is unchanged).

| target | read at | result |
|---|---|---|
| 0.1 | HermitianEndpoint/RegularPull.lean: `regular_pull_fixed`, `regular_twist_pull` | (a) and (b) as stated; the constant of (b) is `C + D` with `D` the tensor constant, the README's `C′ = C + t₀` |
| 1.1 | Frob.lean: `thickFrob`, `thickFrob_sq`, `frobD`, `jetFrob`, `jetFrobD`, `jetFrobD_sq`; Retreat.lean: `exists_retreat`, `retreat`, with `retreat_closed`, `closed_retreat` and the affine instance | (i) and (ii) as stated, hypotheses `0 < j`, `j ≤ p^a` |
| 1.2 | LatticeRepresentatives/Root.lean: `Return`, `return_exists` (`0 < j`, `j ≤ p^a`, `m ≤ p^a`), `Return.jet_closed`, `closed_jet`, `div_core`, `core_div`, `div_point`, `extend` (`Return R (j p^q) (m p^q) (q + a)`) | definition and (iii)–(v) as stated |
| 3.1 | PushSpec.lean: `PushLaws` (four fields), `PushGood` (algebraically closed); PushProof.lean: `laws` under `[PerfectField k]`, instance | the four laws, allowance 3, rank `r·(p^q)²`; general form over a perfect field |
| 4.1 | DilateSpec.lean: `TorsionFreeOver`, `DilateLaws` (`0 < m < s`, `0 < deg A`; `deg A < −m·deg Δ`), `DilateVanish`; DilateProof.lean: `laws` under `[PerfectField k]`, instance | as stated |
| 6.1 | Root.lean: `tl_iso_coprime` (`r.Coprime n`, any `n`), `neutral_root`, `neutral_frob` | (a)–(c) as stated |
| 6.2 | Root.lean: `Return.lift_root`; Gerbes/LiftRoot.lean: `lift_curv` | all seven hypotheses and the three conclusions as stated; `p` coprime to `n`; the class of étale base change in universe 1 |
| 6.3 | Root.lean: `Matches`, `Return.neutral_match`, `Return.match_line` | definition and existence as stated |
| 7.1 | LatticeRepresentatives/Compare.lean: `lattice`, `lattice_round` (`0 < n`, `0 < r`; quotient and remainder) | as stated |
| 7.3 | Compare.lean: `rounded` | digits below `p^a`, `curv T = g`, `Small L n T (lattice u)⁻¹`, `M^n ≅ 1`, matching |
| 8.1 | Compare.lean: `Cost.Le`, `Cost.box` | `∃ c ≥ 0, ∀ n, v : Fin b → Fin n`, cost `n·c` |
| 9.2 | HermitianEndpoint/Proof.lean: `shifted` | rank `3p^a`, regular at `d₁`, bound `c + |t|`, `t = d₁ − c` |
| 10.3 | LatticeRepresentatives/Tame.lean: `cloud_regular`, `Return.tracks`, `tame` (under `[IsAlgClosed k]` and `D` smooth) | `∃ C ≥ 3`, tame `(C, y·r)`, for every module isomorphic to the payload |
| 12.2 | BoundedGerbeExponent/Arithmetic.lean: `bound_of_exponent` | constant `R·D.scalar`, hypotheses `ℓ ≠ p`, bounded exponent, sufficiency at every `ℓ^t`, `f` over `Q` |
| 12.3 | Arithmetic.lean: `exclusion_of_boundedExponent`; SurfaceTate/Exclusion.lean: `Bound`, `Exclusion` | bounded exponent over every algebraically closed field of prime characteristic, as the Locator line says |

Also read: Assembly/TateSurface.lean (`Endpoint.PushGood.functionBSD`, `Endpoint.DilateVanish.functionBSD`, `Endpoint.Available.functionBSD`, `Coding.Extraction.functionBSD`, `Carrier.Compression.functionBSD` with five arguments, the fifth the common-rank term; `SurfaceTate.Exclusion.functionBSD` with seven arguments in the order of 12.4), UniformBound.lean (`boundedExponent`, instance `exclusion`), HermitianEndpoint/Spec.lean (`Admissible`, `Samples`, `Abundant`, `Available`). Manuscript locators of the comparison, all read in OAI26TCD with the printed page from the running head: display (12.1) p. 56, Lemma 12.1 p. 57, Definition 12.2 and §12.3 p. 59, §12.4 p. 61, Theorem 2.7 p. 9, Theorem 3.11 p. 21, Lemma 10.3 p. 49, Proposition 10.7 p. 51: all correct. No locator was flagged by the author as unverified.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1(a) | `ℙ¹`, `L = K = O(1)`, `b = 0`, `f = F_e`, `M = O(−1)`; `f = id` | `f_e^*M = O(−p^e)`, acyclic twists exactly for `n ≥ p^e − 1`; identity gives `C = b` | `C` depends on `f`, as stated | none |
| 1.1(ii), 1.2 | product path, `j ≤ p^a`; `j = p^a + 1`; `(j, m, a) = (1, 0, 0)`; `(1, 2, 0)` | `F_a(fτ^i) = f^(p^a) τ^(ip^a) = 0` for `i ≥ 1`; `τ^(p^a) ≠ 0` in `k[τ]/(τ^(p^a+1))`; return `(id, ∅)`; `x ≠ 0` on `D_2` | bounds sharp, `m = 0` consistent | none |
| 1.2(iv) | cancellation of monomorphisms | `i_j∘jet∘i_j = i_j∘F_a^X`; `(D⊂X)∘div∘κ = (D⊂X)∘F_a^D`; `(C⊂X_j)∘κ∘div = (C⊂X_j)∘F_a^C` | all four identities hold | none |
| 3.1 (good) | `p = 2, q = 3, r = 1, d = 2, χ(E) = 5` | `Σ_(i<8)(5 − 2i) = −16 ≤ 384 = 3·1·64·2`; twist exponent `np^q − i ≥ 3p^q − (p^q − 1) = 2p^q + 1`; rank at marks `p^q · r p^q` | fit `(3, r p^(2q))` | none |
| 4.1 | `m = 1`, `A = O_C`, `Δ = O_C`; degrees | `(mp^q − 1)deg Δ + p^q deg A ≤ p^q(m deg Δ + deg A) ≤ −p^q`; `sp^q − a > (s − m)p^q ≥ p^q`; at `deg A = −m deg Δ` the section 1 survives | strict inequality needed | none |
| 6.1 | `ℤ/4`, `x = 2, y = 0, r = 2, n = 4`; `n = 0`; `n = 1` | `2x = 2y`, `4x = 4y`, `x ≠ y`; `n = 0` forces `r = 1`; `T = T^(αr)(T^n)^β` | coprimality needed, `n = 0` harmless | none |
| 6.2, 6.3 | exponents | `(T^(p^q))^n = tl(V^(p^(q+a)))`; `W^(p^a) ≅ div^*κ^*W`; `r = p^a` prime to `n` | (L2) applies with `n` invertible on `X_j` | none |
| 7.1 | `n = 3, r = 2, v = (2, 1)`; ceiling variant | `u = (1, 0)`, `w = (1, 2)`, `L_1^4 L_2^2 · L_1^(−3) = L_1 L_2^2`; ceiling gives `u = 2 = r`, `w = −2` | floor is forced | none |
| 7.3 | charge | `(T·tl(lattice u)^(−1))^n = tl(lattice(v)^(p^a) lattice(u)^(−n)) = tl(lattice w)` | small for `(L, n, lattice(u)^(−1))` | none |
| 8.1 | `ℙ¹`, `L_1 = O(1)`; `N = 0`, `β = 0` | `O` regular at `−1`, `O(−1)` at `0` and not at `−1`; empty digit vector costs `0` | cost 1 exact; boundary cases consistent | none |
| 8.2 | `c = 2, n = 3, t = 2, d = 7`; `n = 0`; `p = 2, n = 4` | `(c+1)(nt+1) − (d + tnc) = 21 − 19 = 2`; no `q ≥ 1` with `p^q ≡ 1` | `D₀ = c + 1` once `p^q ≥ d` | none |
| 8.3 | `𝔽₂`, `ℙ¹`, three points; constants | sections `0, x, y, x + y` each fail at a point; `d₁ + D + t₀ = −g₀`, generated for `t ≥ 0` | infinite field needed; `d₁` correct | none |
| 9.1, 9.2 | `a = (3 5; 7 −3)`, `(3 5; 7 4)`; degrees | `det(1 + τa) = 1`, `1 + 7τ`; `det(S ⊗ L) = (L³ ⊗ det A)^r`; `S^∨ ⊗ H^(−t)` regular at `c + t = d₁`; bound `max(c − t, c + t) = c + |t|` | as stated | none |
| 10.1 | `r = 3, g = 1, N = 2`; `ℙ¹` | rank 9, degree `2·4·3 − 2·9 = 6`, `r·deg V = 18 = 9·2·1`; `deg(A(−ry − z)) = g − 1`, `h⁰(A(−ry)) = 1` | `C = N·g` | none |
| 10.2, 10.3 | cloud of a line bundle; degrees | `r·0 ≤ c`; `deg F_a^*V = p^a deg V ≤ y·c` | as stated | none |
| 11.1 | `p = 2, r₀ = 3, β = 2, N = 1, h = 2`; `A = 9` variant | `t = 3, A = 15, r = 16`; `16² = 2^8`, `3·16·16 = 768 ≤ 2^15`; `768 > 2^9` | scale correct; the summand `p` needed | none |
| 11.1, example of Layer 3 | `β = 1`, `p = 2`, `j = m = 1` | route gives `r = 16` models, the example says 1 | the example is wrong | R01 |
| 11.2(b) | clause (v) of the extraction statement | `#k ≥ 2d` holds for every `d` when `k` is infinite | Extract(k) holds for algebraically closed `k` | none |
| 12.1 | `N = 1`; `x = 0`; `x < 0` | `H²(X, D; ℤ/1) = 0`; `g^0 = 1`; `x·u·e = 0 ⇒ |x|·u·e = 0` | as stated | none |
| 12.2 | `t = 0`; quantifier order | `b = |x| c_Δ`, `1 ≤ b ≤ κ c_Δ`; `κ` from `A`, before `t` | bound of TwistedBundlesAndHermitianPencils §4.4 with `B = κ c_Δ` | none |
| 12.3 | objects of Excl(k) | `U.X` smooth projective integral of dimension 2, `D_U` smooth projective connected of dimension 1, `φ` an isomorphism over an open; boards for multiples of `n₀` | matches the clauses of §4.5 | none |
| unit §0.32 | `Spec k[τ]/(τ^j)`, `j ≤ p^a`; `j = p^a + 1`; `a = 0` | `Σ c_m τ^m ↦ c_0^(p^a)`; `τ^(p^a) ≠ 0`; `I = 0` | sharp | none |
| unit §2.26 | `𝔽₂` example; `ℙ²` | as in 8.3; three coordinate opens, two forms always meet | as stated | none |
| unit §2.27 | `V(t²) ⊂ 𝔸¹ × ℙ¹`, `O(1)`; elliptic curve, `O ⊂ O(P)` | `h⁰ = 4`; `H¹(O) ≠ 0` and `O(P)` not generated | hypothesis on the submodule needed | none |
| unit §3.9 | `ℙ¹`, `E = O ⊕ O(5)`; `A = O(1)`; `r = 2` | best `c = −6`; `syz = O(−1)`; determinant `O(−2z)` | as stated | none |
| unit §3.10 | elliptic curve, `L_1 = O`, `δ = 0`; `deg L_i + δ = g − 2` | `H¹(O(P − Q)) = 0`, `H¹(O) = k`; `χ = −1` | sharp | none |
| unit §4.26 | `r = 1`; the two matrices | `End⁰ = 0`; determinants `1`, `1 + 7τ` | as stated | none |

**Supplier citations** (every item of a `*Needs:*` line that cites another roadmap; "PR head" is the head of the open pull request that adds the roadmap, "RGTC head" the head of the pull request of RankGapsOnThickCrosses, which adds the cited sections of SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry; "design" is the accepted design on the board).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle, with uniform constants) | RGTC head, §1.8 | yes: regular resolutions of every length, tensor rule (c), pull-back rule (d) with `q(b + C)` | |
| 0.1 | SchemeAndStackFoundations §2.6 | main | yes: Serre vanishing | |
| 1.1 | SchemeAndStackFoundations §0.29 | main | yes | |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius through a thickening) | unit of this package | yes | C01 |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | RGTC head, §0.34 | yes: (b), for `m ≥ 1` | |
| 1.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | PR head | yes: paths, `τ`, jets | |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1; RankGapsOnThickCrosses §1.2 | PR heads | yes: fibre inclusion; panels and marked points | |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV 1.1, 1.2, 3.1 | design | yes: x-flat, fit, good; iterated extensions; the push laws, word for word | |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1; RankGapsOnThickCrosses §1.2 | PR heads | yes: `x` a nonzerodivisor, `(π, [y:w])` finite flat of rank `d`, `2d` distinct rational marks | |
| 3.1 | SchemeAndStackFoundations Layer 0 (fibres, projection formula, ranks, duality) | RGTC head, §0.32 | yes | |
| 3.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | RGTC head, §0.34 | yes: (a), (b), (e) | |
| 3.1 | SchemeAndStackFoundations Layer 2 (divisor sequences) | RGTC head, §2.28 | yes: layers `M|_D ⊗ O(−jD)` | |
| 3.1 | SchemeAndStackFoundations §§2.6 and 3.3 | main | yes | |
| 3.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | RGTC head, §1.8 | yes: (a) | |
| 3.1 | NashBlowups §5.3 | main | yes: perfect field, closed point, free of rank `p^d` | |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV 3.2 | design | yes: the dilation laws, word for word | |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | PR head | yes: `deg Δ ≥ 0`, `H ⊗ H_x⁻¹ ≅ π^*Δ`, flag over `π` | |
| 4.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | PR head | yes | |
| 4.1 | SchemeAndStackFoundations Layer 0 (two sections), Layer 2 (divisor sequences) | RGTC head | yes | |
| 4.1 | SchemeAndStackFoundations §§2.6, 3.2 and 3.3 | main | yes: degree `> 2g − 2` acyclic | |
| 4.1 | SchemeAndStackFoundations Layer 3 (negative twists and kernel bundles) | unit of this package | yes | C01 |
| 4.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | RGTC head, §1.8 | yes | |
| 6.1 | RankGapsOnThickCrosses §§2.2 and 2.3 | PR head | yes: `curv` a homomorphism, class of `L_M`, 2.3(i) | |
| 6.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | RGTC head, §0.34 | yes: (a) | |
| 6.2 | RankGapsOnThickCrosses §§2.2, 2.3 and 2.8; Conventions (iii) | PR head | yes: (L2) with its curvature clause, `n ≥ 1` invertible | |
| 6.2 | EtaleCohomologyFoundations §F.0.4 | main | yes | |
| 7.2 | RankGapsOnThickCrosses §2.2 | PR head | yes | |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIV 2.2 | design | yes: admissibility, every `r` prime to `n`, `g|_D = 1` | |
| 8.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | RGTC head, §1.8 | yes: (a), (c) | |
| 8.2 | RankGapsOnThickCrosses §2.3 | PR head | yes | |
| 8.2 | SchemeAndStackFoundations Layer 0 (two sections) | RGTC head, §§0.32, 0.34 | yes | |
| 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | PR head | yes: total space flat over the base | |
| 8.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | RGTC head, §1.8 | yes: (b), (c) | |
| 8.3 | SchemeAndStackFoundations Layer 2 (general position; generation along thickenings) | units of this package | yes | C01 |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV 2.1, 2.2, 2.3 | design | yes: covering with a proxy, sampling with multiplicity `#I·p^(3q)` | |
| 8.4 | RankGapsOnThickCrosses §§2.3 and 2.6 | PR head | yes | |
| 8.4 | SchemeAndStackFoundations §0.29; Layer 0 (two sections) | main; RGTC head | yes: (e), rank `p^(ne)` | |
| 9.1 | SchemeAndStackFoundations §2.6 | main | yes | |
| 9.1 | SchemeAndStackFoundations Layer 2 (covers by unit loci), Layer 4 (deformation with fixed determinant) | units of this package | yes | C01 |
| 9.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | RGTC head, §0.34 | yes: (a) | |
| 9.2 | RankGapsOnThickCrosses §§2.6 and 3.1 | PR head | yes: 3.1(i) | |
| 10.1 | SchemeAndStackFoundations §§3.2 and 3.3 | main | yes: degree `≥ 2g`, `> 2g − 2`, `≥ g` | |
| 10.1 | SchemeAndStackFoundations Layer 3 (kernel bundles; nonspecial twists) | units of this package | yes | |
| 10.2 | RankGapsOnThickCrosses §1.2 | PR head | yes | |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV 1.1 and 2.1 | design | yes: tame `(c, r)` | |
| 10.3 | RankGapsOnThickCrosses §§2.6 and 3.1 | PR head | yes: 3.1(vii) | |
| 10.3 | SchemeAndStackFoundations §3.3; Layer 2 (top cohomology) | main; RGTC head, §2.29 | yes: (a), (c) | |
| 10.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | RGTC head, §1.8 | yes | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartIV 2.4 | design | yes: Avail(k), same statement | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | PR head | yes: "trivial along" a closed subscheme | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV Conventions (v), 0.3, 2.4, 3.1, 3.2, 12.1 | design | yes: Extract(k); Comp(k) from the four statements; the geometric form for `U.X` smooth | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | PR head | yes | |
| 11.2 | TwistedBundlesAndHermitianPencils Conventions (iii), §4.4 | PR head | yes | |
| 11.2 | RankGapsOnThickCrossesPartII §15.2 | PR head | yes: compressed of degree `c` | |
| 11.2 | RankTestsAndBlockApproximationPartII 4.1, 4.2, 4.3, 4.4, 6.4 | design | yes: 6.4 for `#k ≥ 2d` | |
| 12.1 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | PR head | yes | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV 0.3, 0.4, 0.7 | design | yes: 0.7 on a noetherian integral regular scheme with `n` invertible | |
| 12.1 | RankGapsOnThickCrosses §§1.3 and 2.8 | PR head | yes: boards have `π` and `D` smooth; levels, badness | |
| 12.2 | TwistedBundlesAndHermitianPencils §§3.1, 4.3, 4.4; TwistedBundlesAndHermitianPencilsPartIV 0.3, 12.1; TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2 | PR heads; design | yes | |
| 12.2 | RankGapsOnThickCrosses §§1.3 and 2.8; RankGapsOnThickCrossesPartII §§15.2 and 15.3 | PR heads | yes: 2.8(i); admissible families; bounded exponent with `κ` before `L`, `r`, the family | |
| 12.3 | TwistedBundlesAndHermitianPencils §§3.1, 4.1, 4.3, 4.4, 4.5 | PR head | yes: Excl(k) over integral surfaces (smooth projective by its Conventions (ii)) | |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIV 12.1; TwistedBundlesAndHermitianPencilsPartIII §25.1 | design; PR head | yes: one datum for all `t`, `U.X` and `D_U` smooth | |
| 12.3 | RankGapsOnThickCrosses §§1.2 and 1.4; RankGapsOnThickCrossesPartII §15.3 | PR heads | yes: 1.4(ii) | |
| 12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1, 15.3 | PR head | yes: 15.3(i) from the recipe exclusion | |
| 12.4 | RankTestsAndBlockApproximation §§6.2 and 8.7; PlanarPricesInPositiveCharacteristic §6.4 | PR heads | yes | |
| 12.4 | TwistedBundlesAndHermitianPencils §§3.1, 4.5; TwistedBundlesAndHermitianPencilsPartIV 12.1; TwistedBundlesAndHermitianPencilsPartIII §25.1 | PR head; design | yes | |

**Supplier additions.** All six `gaps` entries of the accepted plan have a record and a unit; no gap wording, no "must provide", no HTML comment, no record line, no source line. Each unit takes the next free id of its layer on main (after §§0.31, 2.25, 3.8, 4.25), in the form of the layer's last unit; main's README mentions none of these ids after a bare section sign. Each is stated in the supplier's generality (every scheme of characteristic `p`; a scheme over an infinite field; a noetherian scheme with an ample line bundle; a proper integral curve over a field; a square-zero thickening), cites only sections of SchemeAndStackFoundations on main (§§0.23, 0.29; 2.2, 2.6; 2.6; 2.6, 3.1, 3.3; 3.2, 3.3; 2.2, 4.1) and pinned declarations, and derives its statement in its route. I checked each route: the factorisation and `ρ∘i = F_a^Z` by cancelling the monomorphism `i`; the determinant polynomial over `κ(z_i)` reduced to one over `k`; `dim W_m ≤ δ − m`; the snake lemma for kernel bundles; the induction for `syz(A/A(−rz))`; the descent of the degree one point at a time; `det(g(1 + a)) = det g·(1 + tr a)`. None is stated already: an object search of the roadmaps on main for kernel bundles of evaluation, nonspecial twists, lifts with fixed determinant, traceless endomorphisms and covers by unit loci found only other subjects (Galois deformations with fixed determinant, kernels of differential operators), and AlgebraicCurves places nonspecial refinements outside its scope. 0.1 is rightly a section of this roadmap: it rests on regular resolutions that AlgebraicModuliForArithmeticGeometry gains only with the pull request of RankGapsOnThickCrosses, and it says where it belongs.

**Duplication and ownership.** No statement of the README is in Mathlib or Tau Ceti; `exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` is the affine square-zero case of the new §0.32, and the README says so. The named statements Avail(k), PushGood(k), DilateVanish(k) and Comp(k) are defined in TwistedBundlesAndHermitianPencilsPartIV, which names this part as the owner of their routes; Excl is defined in TwistedBundlesAndHermitianPencils, bounded exponent in RankGapsOnThickCrossesPartII. No open pull request changes this roadmap or drops an id it cites; the roadmap is not on main, so there is no second copy.

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartIII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils (none on main is close); shared objects and owners: hits at marked points on C_(j,m), the push and dilation laws, availability and compression as statements — TwistedBundlesAndHermitianPencilsPartIV, their routes and the unconditional compression — this roadmap; panels, boards, twisted lines, levels — RankGapsOnThickCrosses; bounded exponent — RankGapsOnThickCrossesPartII; paths, dilated families, deformation data — TwistedBundlesAndHermitianPencilsPartIII; Excl and the bound — TwistedBundlesAndHermitianPencils. Ownership against the open pull requests was checked at their heads with the roadmap search.

**Completeness.** Every section has a `*Needs:*` line, a locator and a status; every layer has Examples and Dependencies; every Check was recomputed and is true, and each tests something (a sharp bound, a wrong variant, a boundary case). The organisation is the roadmap's own: layers are named by their mathematics, and the order is forced by the dependency lines (11.1 needs 7.3, 8.4, 9.2, 10.2, 10.3; 8.4 needs 3.1, 6.3, 8.2, 8.3; 12.3 needs 12.2 needs 12.1). No process words, pull-request numbers, machine paths, LaTeX delimiters or `gap:` tokens in the README, the Lean file, the manifest or the units. `metadata.toml` has `topic = "math.AG"` and `core = true`. Both cited works are in the manifest.

Downstream use: Excl(p) from bounded exponent (12.3), 6 clauses: algebraically closed `k` algebraic over `𝔽_p` → TwistedBundlesAndHermitianPencils §4.1; integral surface `Y` → its Conventions (ii); `X`, `g`, `D` → TwistedBundlesAndHermitianPencilsPartIII §25.1 with RankGapsOnThickCrosses §1.2; germs `F_n` and boards → RankGapsOnThickCrosses §1.4(ii); the bound for `(F_n, ℓ, p^n)` → 12.2 with TwistedBundlesAndHermitianPencils §4.4; bounded exponent → RankGapsOnThickCrossesPartII §15.3.
Downstream use: Avail(k) (11.1), 5 clauses: panel and path with smooth total space → RankGapsOnThickCrosses §1.2, TwistedBundlesAndHermitianPencilsPartIII §20.1; line bundles trivial along `D` → TwistedBundlesAndHermitianPencilsPartII Conventions (i); admissible gerbes → TwistedBundlesAndHermitianPencilsPartIV §2.2; jet templates with allowance and limit → its §2.1; sampling at `n` → its §2.3, provided by 8.4.
Downstream use: Comp(k) and its geometric form (11.2), 5 clauses: deformation data and sufficiency → TwistedBundlesAndHermitianPencilsPartIII §§24.1–24.2; curve-zero `α` → TwistedBundlesAndHermitianPencils §4.4; `g` carrying `c_Δ·α` → TwistedBundlesAndHermitianPencilsPartIV §0.3; compressed of degree `A` → RankGapsOnThickCrossesPartII §15.2; the four inputs → 3.1, 4.1, 11.1 and RankTestsAndBlockApproximationPartII §§4.1–4.4, 6.4.
In Lean: none of the three is statable; no carrier of a panel, a path or Gerb(X) exists at the pins, so no trial statement could be written against them.

**Copyright.** Compared the README's wording with the sources at ten places: the docstrings of `regular_pull_fixed`, `Return`, `shifted`, `lattice`, `Cost.Le`, `rounded` in the formal library against 0.1, 1.2, 9.2, 7.1, 8.1, 7.3, and the manuscript at display (12.1), Lemma 12.1, Definition 12.2 and §12.4 against the comparison under Scope. No sentence is shared; the longest run of shared words is three ("twisting by" with "cost"), forced by the notion. The sections do not map one to one onto the files of the library's folder (Compare.lean carries 7.1–8.4, Root.lean 1.2 and 6.1–6.3, Proof.lean 9.2 and 11.1), and a folder has no order. Nothing is taken over as it stands; `Suggested.lean` declares nothing, so no declaration agrees with a public formalisation.

Source independence: 10 passages compared with 2 sources, none shared; largest share OAI26lib, 26 of 37 locators; contents compared with OAI26lib (the file list of its folder HermitianEndpoint): independent.

Research link: the headline targets are the endpoint statements and the exclusion statement in the formal proof accompanying OpenAI (2026), "The Tate conjecture for divisors in positive characteristic"; through TwistedBundlesAndHermitianPencils §5.3 they serve the Tate conjecture for divisors on surfaces over finite fields. Rests on the README's Summary and on OAI26TCD §12.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math), where I read all five headlines as closed declarations; neither source is refereed. Field: algebraic geometry, mathematics. The sources' author (OpenAI) is not the pull request's.

Filed text: 13 numbered sections and the four opening paragraphs compared (board issue 40793); departures: none. Section by section: §1 is 1.1–1.2, same; §2 is Conventions (ii), cited to TwistedBundlesAndHermitianPencilsPartIV; §3 is 3.1 and §4 is 4.1, each with the filed algebraically closed form kept beside the perfect-field form the filed text also states; §5 and §11 are 11.1; §6 is 6.1–6.3 (6.1 for every `n ∈ ℕ`, the filed range kept); §7 is 7.1–7.3; §8 is 8.1–8.4 (8.3 over an infinite field, the filed algebraically closed form kept "in particular"); §9 is 9.1–9.2; §10 is 10.1–10.3; §12 is 12.1–12.4 (12.1 over any field with the filed form kept; 12.3 for one `p` with the filed form for every prime kept); §13 is under Scope and ownership, its citations of DivisorClassesOnSurfacesOverFiniteFields following that text to its present numbers (§§7.3, 8.4, 8.5, 9.1). Statuses are as filed. The filed additions to SchemeAndStackFoundations are the six units; the filed addition to AlgebraicModuliForArithmeticGeometry is 0.1, stated here with the sentence saying where it belongs. Beyond the filed text: Layer 0 as a section, 11.2, the Checks, the general forms named above.

## Not verifiable

- TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII are on the board only. I read their accepted designs; the package of TwistedBundlesAndHermitianPencilsPartIV, whose review asked for changes, was not in the checkout, so its present numbering could not be compared.
- The remaining files of the formal library named in Locator lines outside the sample (the folders SteinerBundles and JacobianSampling, LatticeRepresentatives/Jet.lean, PathLayers.lean, DilatePolarize.lean, DilateCorner.lean, Vanishing.lean) were not opened.
- The object files of some Tau Ceti modules were not built, so the library names were checked by opening their source files at the pin, not by `#check`.

## Source issues

- none

## For the human reviewers

- Scope rests on maintainers' decision 1: both sources (OAI26TCD, OAI26lib) are unrefereed; the manifest records them as a preprint and a machine-written library of the repository openai/math.
- Licence: the manifest's version note gives the repository as Apache-2.0; I did not read its LICENSE file. The library files were fetched from the publisher's own repository.
- 12.3 and 12.4 are implications. At the heads read, each named input is stated as a theorem in its section (RankGapsOnThickCrossesPartII §15.3(ii), 11.2(b) here); the README asserts no unconditional exclusion statement.
- Two suppliers exist only on the board (TwistedBundlesAndHermitianPencilsPartIV, RankTestsAndBlockApproximationPartII); six more are open pull requests. The port depends on all of them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4457bddbc2b79de57e055b626bf599e4b255d55a", "job": "REV-PKG-TwistedBundlesAndHermitianPencilsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
