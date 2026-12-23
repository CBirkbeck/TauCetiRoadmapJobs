<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43695#issuecomment-7986820248 -->
Review (claude) of 372cf45

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources, none shared; largest share OAI26lib, 26 of 37 locators; contents compared with OAI26lib (the file list of its folder HermitianEndpoint): independent.

**Research link:** the headline targets are the endpoint statements and the exclusion statement in the formal proof accompanying OpenAI (2026), "The Tate conjecture for divisors in positive characteristic"; through TwistedBundlesAndHermitianPencils §5.3 they serve the Tate conjecture for divisors on surfaces over finite fields. Rests on the README's Summary and on OAI26TCD §12.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math), where I read all five headlines as closed declarations; neither source is refereed. Field: algebraic geometry, mathematics. The sources' author (OpenAI) is not the pull request's.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of the first round is repaired, the repaired passages are true, and I found no new finding. All fifteen sampled targets were read again in the formal library at their locators and each supports its statement with the hypotheses written; every cited supplier section exists at its present head, and `Suggested.lean` elaborates with no message. There are one small correction and four format notes, none blocking.

## The earlier round, finding by finding

- **F01 (P2), the second example of Layer 3 gave one model in 11.1: repaired.** The passage now reads: "The route of 11.1 never takes a = 0: it takes r = p^a > (j + m)^t ≥ 2³ = 8, and with β = 1 its templates have r^β = r models div^*V ⊗ B_u|_(C_(j,m)), one for each digit u < r. For p = 2, j = m = 1 and r₀ ≤ 3 (so t = 3) this is r = 16: sixteen models, each B_u of rank 3·16 = 48 on X_1 = X. The statement of 11.1 asks only for at most (j + m)^A models." I recomputed it: `t = max(r₀, 3) = 3`, `h^t = 8`, the least power of 2 exceeding 8 is 16, the rank of `B_u` is `3r = 48` (9.2), and a limit `λ` bounds the number of models (TwistedBundlesAndHermitianPencilsPartIV §2.1: `z ≤ λ`). The added condition `r₀ ≤ 3` is needed (`r₀ = 4` gives `t = 4`, `r = 32`). The half on 9.2 is kept and true: `j ≤ p^0` forces `j = 1`, the only digit below `p^0` is 0, the rank is 3.
- **C02, the label of the example of Layer 0: repaired.** It now opens "On a dilated family over k, the morphisms [y : w] : D_μ → ℙ¹ and π : D_μ → C are the two morphisms to which 4.1 applies 0.1", which is what the route of 4.1, (positive)(1), does.
- **N02, locator names without namespace: repaired** in 8.1 ("Cost.Le, Cost.box") and in 3.1 and 4.1 ("laws, a private lemma, … and the instance …, through which it is reached"). The same pattern remains in 12.1 and 12.2 (N01 below).
- **N01, the form of the citations of the two suppliers that exist only on the board: settled as not actionable in this package.** I checked the reason: on a copy of the README with one such citation written with the section sign (in the dependency line of 7.3), the section check reports 23 lines "no roadmap has that name". The reason holds; the point is carried to the port as N02 below.
- **C01, ids shared with other additions: no edit was possible**; it stands as C01 below.
- **The question on perfectness in 4.1** is answered by the filed text, which states the laws over every perfect field; nothing to change.

The pattern of F01 (an example fixing a value the route never takes) was searched for in every Check and example that fixes `a`, `r`, `t`, `N` or a number of models: the Checks of 1.1, 1.2, 9.1, 10.1 and 11.1 and the examples of Layers 1, 2 and 4 agree with their sections (values in the table below).

## C01 — Four of the six new SchemeAndStackFoundations ids are also taken by other additions, so the second to merge renumbers its addition and its citations

The units are numbered §0.32, §2.26, §2.27, §3.9, §3.10 and §4.26, the next free ids on main today (its Layers 0, 2, 3 and 4 end at §§0.31, 2.25, 3.8 and 4.25). The package of RankGapsOnThickCrosses, a supplier of this roadmap, numbers its own additions 0.32 (fibres and the projection formula), 2.26 (étale direct images along integral morphisms) and 2.27 (Godement cochains), and other open additions take 0.32, 2.26 and 4.26 as well. The second to merge renumbers its addition and its citations. In this README every citation of one of the six ids means this package's own unit (lines 258, 265, 449, 713, 716, 736, 803, 828, 844, 900, 1084–1086 and the two lists at the end), and the sections taken from the additions of RankGapsOnThickCrosses are cited by layer and title only, so no sentence is ambiguous; the titles beside the ids keep it readable after the renumbering.

## N01 — In 12.1 and 12.2 the Locator names two private lemmas without saying so

`br_kill` and `bound_of_exponent` are private lemmas of BoundedGerbeExponent/Arithmetic.lean (namespace `Synthesis`), reached through `exclusion_of_boundedExponent`; 3.1 and 4.1 now say this of `laws`, and the same words would serve here.

## N02 — At the port, write the citations of TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII with the section sign

The dependency lines repeat the roadmap's name before each bare id (3.1, 4.1, 7.3, 8.4, 10.3, 11.1, 11.2, 12.1–12.4 and the Dependencies paragraphs). Once the two roadmaps are in the tree the house form is `TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1`; until then the signed form is refused, as checked above.

## N03 — The Check of 4.1 uses δ without introducing it

"(Δ = O_C, δ = 1)" refers to the section δ of Δ in the definition of a dilated family (TwistedBundlesAndHermitianPencilsPartIII §20.2), which Conventions (iv) and 4.1 do not list among the data; "with its section δ = 1" or dropping the clause would do.

## N04 — Nine lines of the module docstring of `Suggested.lean` exceed 100 characters

The longest has 103; rewrap.

## Verified sound

**Automatic checks.** Dependency check: `depcheck: 91 roadmaps, 384 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line), the citations of roadmaps not on main being read at the heads of the open pull requests that add TwistedBundlesAndHermitianPencilsPartIII, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic and RankTestsAndBlockApproximation.

**Elaboration.** `lake env lean` on `packages/TwistedBundlesAndHermitianPencilsPartV/Suggested.lean`, run from the content repository: exit 0, no output, no warning (the file declares nothing, so there is no `sorry`). No `set_option`, no sorry'd data, no `lemma`; 64 lines; both `TauCeti.*` imports exist and were built. One-tactic probe: there is no theorem to probe, so nothing is padding. `#check` comparison of signatures: no declaration.

**Headline theorems** (README Summary): good pushes (3.1) with vanishing on dilated families (4.1); availability (11.1); compression (11.2(b)); the exclusion statement from bounded exponent (12.3, with the instance 12.4). Each is named in the module docstring as not statable, with its missing carriers: flags, panels, paths and jets, dilated families, Gerb(X) and twisted bundles, deformation data, boards and levels, Frobenius germs. I searched both pinned libraries for these objects again: none has a carrier. No statable headline is absent, none is forced through a stand-in.

**Library names at the pins** (searched at the pinned checkouts): Tau Ceti `iterateFrobenius`, `iterateFrobenius_naturality`, `iterateFrobenius_add` (AlgebraicGeometry/Frobenius/Iterate.lean), `exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` (Frobenius/Thickening.lean), `cohomologyPushforwardIsoOfIsAffineHom` (Cohomology/PushforwardAcyclic/Affine.lean), `pushforwardTensorPullbackIso` (VectorBundle/ProjectionFormula.lean), `finrank_relativeFrobenius_of_smoothOfRelativeDimension` (Frobenius/Smooth.lean), `InvertibleSheaf` (LineBundle/Basic.lean), `LineBundleClass.IsAmple` (LineBundle/Ample.lean), `Scheme.Modules.Cohomology` (Cohomology/Basic.lean), `vectorBundleDegree` (VectorBundle/Degree.lean); Mathlib `Nat.gcd_eq_gcd_ab` (Data/Int/GCD.lean), `exists_nat_pow_near` (Algebra/Order/Archimedean/Basic.lean: `y^n ≤ x < y^(n+1)`). All exist. No backticked name of the README is presented as this roadmap's own.

**Sources: the seeded sample.** All fifteen targets were read in OAI26lib at commit 25d68c0, fetched from the publisher's repository through the sources service (the manifest is as the author recorded it). No locator was flagged by the author as unverified.

| target | read at | result |
|---|---|---|
| 4.1 | HermitianEndpoint/DilateSpec.lean: `TorsionFreeOver`, `DilateLaws` (fields regular, regular_corner, positive with `0 < m`, `m < s`, `0 < deg A`; negative with `deg A < −(m·deg Δ)`, every corner `b n`), `DilateVanish` (algebraically closed); DilateProof.lean: `private lemma laws` under `[PerfectField k]`, public instance | as stated; the perfect-field form is the private lemma |
| 6.2 | LatticeRepresentatives/Root.lean: `Return.lift_root` (hypotheses `tv`, `tp`, `point`, `mn`, `e`, `gn`, `cg`; `p` coprime to `n`; `0 < m`); Gerbes/LiftRoot.lean: `lift_curv` (integral, universally injective, surjective `f`; `n` a unit) | the seven hypotheses and three conclusions of 6.2 |
| 6.3 | Root.lean: `Matches` (every `q`, every `g` with `g^n = 1` and pull-back `(curv T)^(p^q)`), `Return.neutral_match`, `Return.match_line` (`M^n ≅ 1` and matching) | definition and existence as stated |
| 7.1 | LatticeRepresentatives/Compare.lean: `lattice`, `lattice_round` (`0 < n`, `0 < r`; quotient and remainder of `v_i·r` by `n`) | as stated |
| 7.2 | Compare.lean: `Small` (`(T·tl C)^n = tl(lattice w)`, `w : Fin b → Fin n`, `n : ℕ`), `curvature_pow` | as stated, for every `n ∈ ℕ` |
| 8.1 | Compare.lean: `Cost.Le`, `Cost.box` (`∃ c ≥ 0`, every `n`, `v : Fin b → Fin n`, cost `n·c`; a polarised `H`) | as stated |
| 8.4 | Compare.lean: `compare_samples` under `[IsAlgClosed k]` and `[SmoothOfRelativeDimension 2 R.π]`: `Small`, `Matches`, `B` of rank `K.a`, dual regular at `d₁`, proxy tame `(c, K.a)`, proxy tracks `K.b` copies into some model ⇒ `Samples`; `n` arbitrary | as stated; no smoothness of `X` or `D` beyond the path, as in 8.4 |
| 9.1 | SteinerBundles/Theorem.lean: `stabilizers` (finite index set; `A` of rank 2; for every `e`, `S` of rank `3·p^e`, a short exact sequence `O^r → S → A^r`, lifts of `S ⊗ L` to every `X_j`, `0 < j ≤ r`, `L` in the subgroup generated) | as stated, nothing on `k` beyond its characteristic |
| 10.3 | LatticeRepresentatives/Tame.lean: `tame` under `[IsAlgClosed k]` and `D` smooth: `∃ C ≥ 3`, every return, every cloud with `(c, p^a, y)`, `B` of rank `r`, `L` trivial along `D` with bound `b`, every module isomorphic to the payload tame `(C, y·r)` | as stated |
| 11.1 | HermitianEndpoint/Spec.lean: `Admissible`, `Samples`, `Abundant` (`0 < n`, `p` coprime to `n`, finite families, limit `(j + m)^A`), `Available` (algebraically closed; path smooth of relative dimension 2; surface and curve smooth; `L_i` trivial along `D`; `∃ c A, 3 ≤ c`); Proof.lean: `shifted`, `scale` (`A = (t + l)·max(b, N + 2)`, `t = max(T, 3)`), `abundant`, instance from (EB) in universe 1 | statement and the order of the constants of the route as in 11.1; `abundant` does not use smoothness of `X`, as the Check says |
| 11.2 | Assembly/TateSurface.lean: `Endpoint.PushGood.functionBSD`, `Endpoint.DilateVanish.functionBSD`, `Endpoint.Available.functionBSD`, `Coding.Extraction.functionBSD`, `Carrier.Compression.functionBSD` (five arguments: the four named and the common-rank term) | as the Locator says |
| 12.1 | BoundedGerbeExponent/Arithmetic.lean: `br_kill` (private): a level, a root datum of order `L.N`, `g` with pair class `u • v`, not bad at `x` ⇒ `(|x|·u) • absBr z v = 0`; injectivity at the generic point as a class | as stated in the library's form; N01 |
| 12.2 | Arithmetic.lean: `bound_of_exponent` (private): `ℓ ≠ p`, bounded exponent, deformation data sufficient at every `ℓ^t`, `f.map = B.Q.hom` ⇒ `Bound B.π ℓ q f` with constant `R * D.scalar` | as stated; N01 |
| 12.3 | Arithmetic.lean: `exclusion_of_boundedExponent` (bounded exponent of every board over every algebraically closed field of prime characteristic ⇒ `Exclusion`); SurfaceTate/Exclusion.lean: `absBr`, `Bound` (`B` before `t`, `0 < b ≤ B`), `Exclusion` | the form given "in particular"; the form for one `p` follows by the same route |
| 12.4 | BoundedGerbeExponent/UniformBound.lean: `boundedExponent` from four classes, instance `exclusion` from three more; Assembly/TateSurface.lean: `SurfaceTate.Exclusion.functionBSD` with seven arguments in the order (1)–(7) | as stated |

Manuscript locators of the comparison under Scope, read again in OAI26TCD with the printed pages: display (12.1) in the opening of §12, p. 56 (`J = Q`, `L = Q²`, `m` a power of `ℓ` with `m | n` for large `t`); Lemma 12.1, p. 57; §12.2, p. 58; Definition 12.2 and §12.3, p. 59; §12.4, p. 61 (a contradiction with Theorem 2.7 under the hypothesis that the cycle map is not surjective, then the pole order). All correct.

**Adversarial pass** (the repaired passages, the sampled targets, the headlines; values recomputed this round).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 3 example, repaired | `p = 2, j = m = 1, r₀ ≤ 3`; `p = 3`; `r₀ = 4`; `a = 0` in 9.2 | `t = 3`, `h^t = 8`, `r = 16`, rank `48`; `r = 9 > 8`; `t = 4`, `r = 32`; `j = 1`, `u = 0`, rank 3 | true, and agrees with the Check of 11.1 (`r = 16`) | none |
| Layer 0 example, repaired | the route of 4.1 (positive)(1) | `K = H ⊗ π^*R`; 0.1(b) applied to `[y : w]` and to `π` | the label names the object | none |
| 3.1 (good) | `p = 3, q = 1, r = 2, d = 3, χ(E) = 4` | `Σ_(i<3)(4 − 6i) = −6 ≤ 162 = 3·2·9·3`; `3n − i ≥ 7 = 2·3 + 1` for `n ≥ 3`; rank at marks `3·(2·3) = 18 = r·p^(2q)` | fit `(3, r·p^(2q))` | none |
| 4.1 (negative) | `m = 2, deg Δ = 1`: `deg A = −3`; `deg A = −2` | top layer degree `(2p^q − 1) − 3p^q = −p^q − 1 ≤ −p^q`; at equality `−1` for every `q`, not tending to `−∞` | strict inequality needed also when `deg Δ > 0` | none |
| 4.1 (positive) | `s = m + 1`, `deg A = 1`, `deg Δ = 0` | `sp^q − a ≥ p^q + 1`; `deg(Δ^a ⊗ A^(p^q)) = p^q` | both twists `≥ p^q` | none |
| 6.2 | exponents | `i_j^*tl(jet^*V) = tl(F_a^*V) = tl(V^(p^a)) = T^n`; `W^(p^a) ≅ div^*κ^*W ≅ tl(div^*M)^(p^a)`, `W^n = 1`, `p^a` prime to `n` | 6.1(a) applies | none |
| 6.3 | `n = 1`; `q` general | `g = 1`, `T′ = 1`; `(T^(p^q))^n = tl(V^(p^(q+a)))`, return for `(jp^q, mp^q, q + a)` | as stated | none |
| 7.1 | `n = 5, r = 3, v = (4, 2)`; `v_i = n − 1` | `u = (2, 1)`, `w = (2, 1)`: `12 = 10 + 2`, `6 = 5 + 1`; `⌊(n − 1)r/n⌋ ≤ r − 1` | as stated | none |
| 7.2 | `n = 1`; `n = 0`, `β ≥ 1`; `n = 0`, `β = 0` | `T·tl(C) = 1`; no digits below 0, nothing small; `(T·tl C)^0 = 1 = tl(O)`, conclusion `(curv T)^0 = 1` | true in every case | none |
| 8.1 | `ℙ¹`, `L_1 = O(2)`, `N = 3`, `v = 2` | `O(−2)` regular at 1 and not at 0, cost 2 on `O`; `lattice(v)^(−1) = O(−4)`, cost `4 ≤ N·c = 6` | as stated | none |
| 8.2 (used by 8.4) | `c = 1, n = 4, t = 2, d = 9` | `(c + 1)(nt + 1) − (d + tnc) = 18 − 17 = 1 ≥ 0` with `p^q = 9 ≥ d` | `D₀ = c + 1` | none |
| 8.4 | ranks, `p = 2, q = 1, #I = 3, a_K = 5` | `rank E = 3·8 = 24`; `B^⊕24` and `E^⊕5` both of rank 120; closed fibre: `p^q = 2` layers of `F_(q*)V(G ⊗ T^(−2))` | multiplicity `#I·p^(3q)`; base `B` smooth of dimension 1 (TwistedBundlesAndHermitianPencilsPartIII §20.1), total space of dimension 3 | none |
| 9.1 | `e = 0`; `r = 2` | `r = 1`, `j = 1`, `X_1 = X`; `det(S ⊗ L) = L^6 ⊗ (det A)^2 = δ^2`, `δ = L³ ⊗ det A`; ideal of `X_ν ⊂ X_(ν+1)` is `t^ν·O ≅ O_X` | as stated | none |
| 9.2 (used by 11.1) | `t = d₁ − c` of either sign | `S^∨ ⊗ H^(−t)` regular at `c + t = d₁`; bound `max(c − t, c + t) = c + |t|` | as stated | none |
| 10.3 | `y = 4`, `rank E = 3`, `deg F_a^*V = 8` | `χ(F_a^*V ⊗ E) = 4·deg E + 24 + 12(1 − g) = 4χ(E) + 3·8` | the formula of the route | none |
| 11.1 | `p = 3, r₀ = 2, β = 1, N = 2, h = 3` | `t = 3`, `A = 6·4 = 24`, `r = 81 = p·h^t`; `81 ≤ 3^24`, `3·81·81² = 3^13 ≤ 3^24`; proxy `3r`, length `r^N`, `r^β` models tame `(C, r^N·3r)` | matches `scale` and the templates of `abundant` | none |
| 11.2(b) | clause (v) of the extraction statement; the route of TwistedBundlesAndHermitianPencilsPartIV §12.1 | `#k ≥ 2d` for every `d` when `k` is infinite; common rank is a theorem there (its §7.5), so no hypothesis remains | Comp(k) holds for algebraically closed `k` | none |
| 12.1 | `x = −2, u = 3`; `x = 0`; `N = 1` | `−6·e = 0 ⇒ 6·e = 0`; `0·e = 0`; `H²(X, D; ℤ/1) = 0` | as stated | none |
| 12.2 | `t = 0`; the level of step (3) | `ℓ^0 = 1`, level `(1, 1, 1)`, `b = |x|·c_Δ ≥ 1`; `N = ℓ^t ≠ 0` in `k`, `g^N = 1`, `g|_D = 1`, `curv c = g^q/Q^*g` | a level in the sense of RankGapsOnThickCrosses §2.8; `1 ≤ b ≤ κ·c_Δ`, `κ` chosen before `t` | none |
| 12.3 | the clauses of Excl(k) | `Y` smooth projective integral of dimension 2; `U.X`, `D_U` smooth; one datum for all `t`; boards for all sufficiently divisible `n` | matches TwistedBundlesAndHermitianPencils §4.5 and TwistedBundlesAndHermitianPencilsPartIII §25.1 | none |
| 12.4 | the seven inputs | four give bounded exponent (RankGapsOnThickCrossesPartII §15.3), three more give Excl(p) by 12.3 | one argument each in the library's term | none |
| 10.1 (headline lemma) | `r = 4, g = 2, N = 2`; `g = 0` | rank 16, degree `2·6·4 − 2·16 = 16 = N·g·r^(N−1)`, `r·deg V = 64 = r^N·N·g`; `deg(A(−ry − z)) = g − 1` | `C = N·g` | none |
| unit §0.32 | `a = 0`; `Spec k[τ]/(τ^j)`, `j = p^a + 1` | `I = 0`, `ρ = i⁻¹`; `τ^(p^a) ≠ 0` | sharp | none |
| unit §2.26 | `𝔽₂`, `ℙ¹`, three points | `0, x, y, x + y` each fail at one point | infinite field needed | none |
| unit §2.27 | `V(t²) ⊂ 𝔸¹ × ℙ¹`, `O(1)` | two layers `O(1)`, `h⁰ = 2 + 2 = 4`, `H¹ = 0` | as stated | none |
| unit §3.9 | `ℙ¹`, `E = O ⊕ O(5)` | `m = 5`, `a = 1`, `c = −m·a − 1 = −6`; `H⁰(E(−5)) ≠ 0` | the constant of the route is the best one here | none |
| unit §3.10 | `deg L_i + δ = g − 2` | `χ = (g − 2) + 1 − g = −1` | sharp | none |
| unit §4.26 | `a = (3 5; 7 −3)` over `k[τ]/(τ²)`; `r = 1` | `(1 + 3τ)(1 − 3τ) − 35τ² = 1`; `End⁰ = 0` | as stated | none |

The rows of the first round's table for the targets outside this round's sample (0.1, 1.1, 1.2, 6.1, 7.3, 8.3) carry computed values and their text is unchanged; I reread those sections and found nothing to add.

**Supplier citations.** Every cited section id resolves at the present heads (the section check above). "re-read" means I read the section at that head this round; the others were read in the first round and are confirmed to exist under the same id and title. The sections of SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry cited by layer and title are additions of RankGapsOnThickCrosses, whose record gives them the titles used here (its §§0.32, 0.34, 2.26, 2.28, 2.29 and §1.8). TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII were read in their accepted designs on the board.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle); SchemeAndStackFoundations §2.6 | addition of RankGapsOnThickCrosses; main | yes | |
| 1.1 | SchemeAndStackFoundations §0.29; Layer 0 (Frobenius through a thickening); Layer 0 (Frobenius on line bundles, thickenings and fibres) | main; unit of this package; addition of RankGapsOnThickCrosses | yes | C01 |
| 1.1, 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1; RankGapsOnThickCrosses §1.2 | open heads | yes: base smooth of relative dimension 1, `τ` cutting out a `k`-point, proper `π`, fibre inclusion | re-read (§20.1) |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV 1.1, 1.2, 3.1 | design | yes: x-flat, fit, good; iterated extensions; the four push laws | re-read |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1; RankGapsOnThickCrosses §1.2; NashBlowups §5.3 | open heads; main | yes | |
| 3.1 | SchemeAndStackFoundations Layer 0 (two sections), Layer 2 (divisor sequences), §§2.6 and 3.3; AlgebraicModuliForArithmeticGeometry Layer 1 | additions of RankGapsOnThickCrosses; main | yes | §3.3 re-read |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV 3.2; TwistedBundlesAndHermitianPencilsPartIII §20.2; RankGapsOnThickCrosses §§1.1 and 1.2 | design; open heads | yes: the four dilation laws; `deg Δ ≥ 0`, `H ⊗ H_x⁻¹ ≅ π^*Δ` | re-read (3.2, §20.2) |
| 4.1 | SchemeAndStackFoundations Layer 0 (two sections), Layer 2 (divisor sequences), §§2.6, 3.2, 3.3, Layer 3 (negative twists and kernel bundles); AlgebraicModuliForArithmeticGeometry Layer 1 | as above; unit of this package | yes | C01 |
| 6.1 | RankGapsOnThickCrosses §§2.2 and 2.3; SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | open head; addition | yes | |
| 6.2 | RankGapsOnThickCrosses §§2.2, 2.3, 2.8, Conventions (iii); EtaleCohomologyFoundations §F.0.4 | open head; main | yes: (L2) with its uniqueness and curvature clauses, `n` invertible | re-read (§2.8) |
| 7.2 | RankGapsOnThickCrosses §2.2 | open head | yes | |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIV 2.2 | design | yes: `g^n = 1`, `g|_D = 1`, a root for every `r` prime to `n` | re-read |
| 8.1 | AlgebraicModuliForArithmeticGeometry Layer 1 | addition | yes | |
| 8.2 | RankGapsOnThickCrosses §2.3; SchemeAndStackFoundations Layer 0 (two sections) | open head; additions | yes | |
| 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1; AlgebraicModuliForArithmeticGeometry Layer 1; SchemeAndStackFoundations Layer 2 (general position; generation along thickenings) | open head; addition; units of this package | yes | C01 |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV 2.1, 2.2, 2.3 | design | yes: covering with a proxy `Q^⊕e` hitting `E^⊕a`; sampling with multiplicity `#I·p^(3q)` | re-read |
| 8.4 | RankGapsOnThickCrosses §§2.3 and 2.6; SchemeAndStackFoundations §0.29 and Layer 0 (two sections) | open head; main; additions | yes | |
| 9.1 | SchemeAndStackFoundations §2.6; Layer 2 (covers by unit loci); Layer 4 (deformation with fixed determinant); Layer 0 (Frobenius on line bundles) | main; units of this package; addition | yes | C01 |
| 9.2 | RankGapsOnThickCrosses §§2.6 and 3.1 | open head | yes | |
| 10.1 | SchemeAndStackFoundations §§3.2 and 3.3; Layer 3 (kernel bundles; nonspecial twists) | main; units of this package | yes | units re-read |
| 10.2 | RankGapsOnThickCrosses §1.2 | open head | yes | |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV 1.1 and 2.1; RankGapsOnThickCrosses §§2.6 and 3.1; SchemeAndStackFoundations §3.3 and Layer 2 (top cohomology); AlgebraicModuliForArithmeticGeometry Layer 1 | design; open head; main; additions | yes | 1.1, 2.1 re-read |
| 11.1 | TwistedBundlesAndHermitianPencilsPartIV 2.4; TwistedBundlesAndHermitianPencilsPartII Conventions (i) | design; open head | yes: Avail(k), the same statement | re-read (2.4) |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV Conventions (v), 0.3, 2.4, 3.1, 3.2, 12.1 | design | yes: Extract(k) with its five clauses; Comp(k) from the four statements; the geometric form from Comp(k) | re-read |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2; TwistedBundlesAndHermitianPencils Conventions (iii), §4.4; RankGapsOnThickCrossesPartII §15.2; RankTestsAndBlockApproximationPartII 4.1–4.4, 6.4 | open heads; design | yes | §4.4 re-read |
| 12.1 | TwistedBundlesAndHermitianPencils §§3.1, 4.3, 4.4; TwistedBundlesAndHermitianPencilsPartIV 0.3, 0.4, 0.7; RankGapsOnThickCrosses §§1.3 and 2.8 | open heads; design | yes: 0.7 on a noetherian integral scheme with regular local rings and `n` invertible; levels and badness | 0.3, 0.4, 0.7, §2.8, §4.4 re-read |
| 12.2 | 12.1's suppliers; TwistedBundlesAndHermitianPencilsPartIV 12.1; TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2; RankGapsOnThickCrossesPartII §§15.2, 15.3 | open heads; design | yes: bounded exponent with `κ` chosen from `c` before the level, `r` and the family | §15.3 re-read |
| 12.3 | TwistedBundlesAndHermitianPencils §§3.1, 4.1, 4.3, 4.4, 4.5; TwistedBundlesAndHermitianPencilsPartIV 12.1; TwistedBundlesAndHermitianPencilsPartIII §25.1; RankGapsOnThickCrosses §§1.2, 1.4; RankGapsOnThickCrossesPartII §15.3 | open heads; design | yes | §§4.5, 25.1 re-read |
| 12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1, 15.3; RankTestsAndBlockApproximation §§6.2, 8.7; PlanarPricesInPositiveCharacteristic §6.4; TwistedBundlesAndHermitianPencils §§3.1, 4.5; TwistedBundlesAndHermitianPencilsPartIV 12.1; TwistedBundlesAndHermitianPencilsPartIII §25.1 | open heads; design | yes: §15.3(i) from the recipe exclusion, (ii) through the planar input | §15.3 re-read |

**Supplier additions.** The six units are unchanged since the first round; `additions.json` has one record for each planned statement and no other. I read the six again: each is at the end of its layer of SchemeAndStackFoundations under the next free id on main, in the form of the layer's last unit, is stated in the supplier's generality, cites only sections of that roadmap on main (§§0.23, 0.29; 2.2, 2.6; 2.6; 2.6, 3.1, 3.3; 3.2, 3.3; 2.2, 4.1) and pinned declarations, carries no record line, no source line and no gap wording, and derives its statement in its route. 0.1 is rightly a section of this roadmap with the sentence saying where it belongs, since the regular resolutions it uses are an addition another open roadmap makes. An object search of the roadmaps on main for kernel bundles of evaluation, nonspecial twists, lifts with prescribed determinant and regularity under pull-back found no statement of them (AlgebraicCurves places nonspecial refinements outside its scope; the other hits are unrelated subjects).

**Duplication and ownership.** Nothing the README states is in Mathlib or Tau Ceti. The named statements Avail(k), PushGood(k), DilateVanish(k), Extract(k) and Comp(k) are defined in TwistedBundlesAndHermitianPencilsPartIV, which names this part as the place of the routes of the first three; Excl is defined in TwistedBundlesAndHermitianPencils; bounded exponent in RankGapsOnThickCrossesPartII, whose §15.3(ii) proves it; the geometric deformation statement in TwistedBundlesAndHermitianPencilsPartIII. No open pull request changes this roadmap or drops an id it cites; the roadmap is not on main, so there is no second copy. The ids that an open revision also defines are the shared ids of C01.

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartIII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils (none on main is close, and no roadmap is close in results and headings); shared objects and owners: panels, boards, twisted lines, levels — RankGapsOnThickCrosses; bounded exponent, compressed families — RankGapsOnThickCrossesPartII; paths, dilated families, deformation data, the geometric deformation statement — TwistedBundlesAndHermitianPencilsPartIII; line bundles trivial along a subscheme — TwistedBundlesAndHermitianPencilsPartII; Excl and the bound — TwistedBundlesAndHermitianPencils; the endpoint statements and compression as statements — TwistedBundlesAndHermitianPencilsPartIV, their routes — this roadmap.

**Completeness.** Every section has a `*Needs:*` line, a locator and a status; every layer ends with Examples and Dependencies; the Checks were recomputed where the table shows values and each tests something (a sharp bound, a wrong variant, a boundary case). The organisation is the roadmap's own: the layers are named by their mathematics and their order is forced (11.1 needs 7.3, 8.4, 9.2, 10.2, 10.3; 8.4 needs 3.1, 6.3, 8.2, 8.3; 12.4 needs 12.3 needs 12.2 needs 12.1). The Summary opens with the end goal and the chain to it. No process words, pull-request numbers, machine paths, LaTeX delimiters, HTML comments or gap wording in the README, the Lean file, the manifest or the units. `metadata.toml` has `topic = "math.AG"` and `core = true`. Both cited works are in the manifest.

Downstream use: Excl(p) from bounded exponent (12.3), 6 clauses: `k` algebraically closed and algebraic over `𝔽_p` → TwistedBundlesAndHermitianPencils §4.1; the surface `Y` → its Conventions (ii); `X`, `g`, `D` → TwistedBundlesAndHermitianPencilsPartIII §25.1 with RankGapsOnThickCrosses §1.2; germs `F_n` and boards of scale `p^n` → RankGapsOnThickCrosses §1.4(ii); the bound for `(F_n, ℓ, p^n)` → 12.2 with TwistedBundlesAndHermitianPencils §4.4; bounded exponent → RankGapsOnThickCrossesPartII §15.3.
Downstream use: Avail(k) (11.1), 5 clauses: panel and path with smooth total space → RankGapsOnThickCrosses §1.2 and TwistedBundlesAndHermitianPencilsPartIII §20.1; line bundles trivial along `D` → TwistedBundlesAndHermitianPencilsPartII Conventions (i); admissible gerbes → TwistedBundlesAndHermitianPencilsPartIV §2.2; jet templates with allowance and limit → its §2.1; sampling at `n` → its §2.3, provided by 8.4.
Downstream use: Comp(k) and its geometric form (11.2(b)), 5 clauses: deformation data and sufficiency → TwistedBundlesAndHermitianPencilsPartIII §§24.1–24.2; curve-zero `α` → TwistedBundlesAndHermitianPencils §4.4; `g` carrying `c_Δ·α` → TwistedBundlesAndHermitianPencilsPartIV §0.3; compressed of degree `A` → RankGapsOnThickCrossesPartII §15.2; the four inputs → 3.1, 4.1, 11.1 and RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4.
In Lean: none of the three is statable; with no carrier of a panel, a path or Gerb(X) at the pins there is nothing to write a trial statement against, and the docstring's reasons hold at the suppliers as they are now (none is on main with a `Suggested.lean` declaring such a carrier).

**Copyright.** I put the README beside the formal library at eleven places: the docstrings of `lattice`, `Cost.Le`, `Small`, `rounded` and `Cross` (Compare.lean) against 7.1, 8.1, 7.2, 7.3 and 8.3; of `Return` and `neutral_frob` (Root.lean) against 1.2 and 6.1; the module text of Spec.lean against 11.1; the docstrings of `shifted` (Proof.lean) and `stabilizers` (SteinerBundles/Theorem.lean) against 9.2 and 9.1; the module text of DilateSpec.lean against 4.1; and beside the manuscript at three: the opening of §12 with display (12.1), Definition 12.2 and §12.4 against the comparison under Scope. No sentence is shared; the longest common run is three words. The README's sections do not map one to one onto the files of the library's folder (Compare.lean carries 7.1–8.4, Root.lean 1.2 and 6.1–6.3, Proof.lean 9.2 and 11.1), and a folder has no order. Nothing is taken over as it stands; `Suggested.lean` declares nothing.

Source independence: 14 passages compared with 2 sources, none shared; largest share OAI26lib, 26 of 37 locators; contents compared with OAI26lib (the file list of its folder HermitianEndpoint): independent.

Research link: the headline targets are the endpoint statements and the exclusion statement in the formal proof accompanying OpenAI (2026), "The Tate conjecture for divisors in positive characteristic"; through TwistedBundlesAndHermitianPencils §5.3 they serve the Tate conjecture for divisors on surfaces over finite fields. Rests on the README's Summary and on OAI26TCD §12.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math), where I read all five headlines as closed declarations; neither source is refereed. Field: algebraic geometry, mathematics. The sources' author (OpenAI) is not the pull request's.

Filed text: 13 sections and the opening paragraphs compared (board issue 40793); departures: none. §1 is 1.1–1.2; §2 is Conventions (ii), cited to TwistedBundlesAndHermitianPencilsPartIV; §3 is 3.1 and §4 is 4.1, each over a perfect field as the filed text also states, with the filed algebraically closed form kept as the named statement; §5 and §11 are 11.1, word for word in its hypotheses and constants; §6 is 6.1–6.3; §7 is 7.1–7.3; §8 is 8.1–8.4 (8.3 over an infinite field with the filed form kept); §9 is 9.1–9.2; §10 is 10.1–10.3; §12 is 12.1–12.4 (12.1 over any field and 12.3 for one `p`, each with the filed form kept "in particular"); §13 is under Scope and ownership, its citations of DivisorClassesOnSurfacesOverFiniteFields following that text to its present ids (§§7.3, 8.4, 8.5, 9.1, which exist at its head). Statuses are as filed; the end goal the filed text opens with is the one the Summary names. The repair of the first round touched no filed statement.

## Not verifiable

- TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII exist only on the board; I read their accepted designs. A later package of either could renumber a cited section, which the port must follow.
- The files of the formal library named in Locator lines outside this round's sample and not read in the first round (the folders SteinerBundles and JacobianSampling beyond their Theorem.lean, LatticeRepresentatives/Jet.lean, DilatePolarize.lean, DilateCorner.lean, Vanishing.lean) were not opened; they are named as the places of proof steps of T2 routes, not as locators of statements.
- Library names were checked by opening their source files at the pins; only the two imports of `Suggested.lean` were elaborated.

## Source issues

- none

## For the human reviewers

- Licence: the manifest's version note gives the repository openai/math as Apache-2.0; I did not read its LICENSE file. The library files were fetched from the publisher's own repository.
- 12.3 and 12.4 are implications; at the heads read, each named input is stated as a theorem in its own roadmap (bounded exponent in RankGapsOnThickCrossesPartII §15.3(ii), compression in 11.2(b) here). The README asserts no unconditional exclusion statement.
- Two suppliers exist only on the board (TwistedBundlesAndHermitianPencilsPartIV, RankTestsAndBlockApproximationPartII) and six more are open pull requests; the port depends on all of them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "372cf4516e7f9beebd13eb6160abc4795979c01b", "job": "REV-PKG-TwistedBundlesAndHermitianPencilsPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
