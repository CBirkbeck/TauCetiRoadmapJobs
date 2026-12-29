<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48255#issuecomment-8167358865 -->
Red team round 1 pass b (claude) of 265e022

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: arithmetic geometry, mathematics. (H1), (H2) and the central notions are carried by OAI26lib (GitHub repository, not refereed), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers. Sections 1.6, 3.7, 3.8 and 3.9, the general forms the Summary gives as headlines, are by the README's own statement not in that library, and the README cites no refereed source for them; they are derived from supplier sections whose sources' venues I did not verify. No cited author matches the pull request's author. Three headlines are statable at the pins.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 6 passages compared with 2 sources (3.5(a), (b), (d), (e) and the Lean docstrings against OAI26lib lines 47–158; the route of §4.28(a) against Stacks lines 1869–1889), none shared; largest share OAI26lib, all but 3 of the README's source locators; contents compared with OAI26lib: independent as far as it could be read (the source is Lean files with no table of contents, the order of the five filed sections is forced by their *Needs:* lines, and 1.6 and 3.7–3.9 are the roadmap's own); only one of its 38 cited files could be read.

**Research link:** the finiteness of `Ш` and the Birch and Swinnerton-Dyer formula for abelian varieties over global function fields, as DivisorClassesOnSurfacesOverFiniteFields states them given named inputs; this roadmap supplies universal vector extensions and lifts of `A × A^∨` to the formal route of OpenAI's 2026 library. Rests on the README's Summary and on OAI26lib's ModelProof.lean.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the general headline statements 1.6 and 3.7–3.9 are in neither formal development and cite no refereed source. No finding: every statement, Check, route and supplier citation I could compute or open holds. Six small corrections and two format notes, none blocking.

There is no finding (no R item). The small corrections and notes follow.

## C01 — The module docstring of `Suggested.lean` says the class (BC) is not statable because the pins have no vector extension, but (BC) mentions none

In the docstring's list of headline theorems not statable at the pins (`packages/AbelianDualityAndLiftingPartII/Suggested.lean`, lines 44–48), the first bullet groups "README 1.6 and the classes (BC) and (UV) of 1.2" under one reason, the absence of vector extensions with coordinates. That reason holds for 1.6 and (UV). (BC), README 1.2(d), is cohomology and base change for `Hⁱ(X, O_X)` of a smooth projective `X` over a Noetherian domain: it uses only `Scheme.Modules.Cohomology`, its module structure over the base ring and the base-change map, and the pinned Tau Ceti has that map for an arbitrary ring map (`TauCeti.AlgebraicGeometry.Scheme.Modules.cohomologyBaseChange`, in `TauCeti/AlgebraicGeometry/Cohomology/FlatBaseChange.lean`; `bijective_cohomologyBaseChange_zero_of_subsingleton_cohomology_one` in `Cohomology/CohomologyAndBaseChange.lean` uses it with no flatness). (BC) is also not one of the four headlines of the Summary, and the README says it is a case of JacobianChallenge §C.2.

Smallest change: drop "(BC) and" from that bullet, so that it names 1.6 and (UV) only. Nothing needs to be added to the file.

## C02 — The Status line of 1.1 no longer says that (c), (d) and the statements on weak completions and dagger-finite rings are proved in the formal library

The filed text (board issue 45397, §1, Status) gives these the status "proved in the collection's Lean development, no class argument". The Status line of 1.1 (README line 200) says "Complete route" for them and keeps "proved in the formal library" for the flatness clause (v) alone, so a reader of the section takes (v) to be the only clause of 1.1 with a closed term. The status is not lost from the roadmap: the entry for OAI26lib under References says the library proves the statements of 1.1 and names the files, which is why this is a correction and not a departure. Add "proved in the formal library with no class argument" for (c), (d), (ii), (iii) and (iv) on the Status line, as the Status lines of 1.2, 2.3, 2.4 and 3.5 do.

## C03 — The *Needs:* lines name the seven added supplier sections by layer and description, while the text and the Dependencies paragraphs cite their ids

The *Needs:* lines of 1.1, 1.2, 1.6, 2.3, 2.4 and 3.5 (lines 206–207, 324–325, 357, 438–439, 556–559, 666–668) write, for example, "SchemeAndStackFoundations Layer 1 (its section on smoothness of torsors under smooth group schemes)", where the body of the same sections and the three Dependencies paragraphs write SchemeAndStackFoundations §1.35, §§4.27 and 4.28, §5.14, AbelianSchemesAndArithmeticModuli §A1.10, AdicSpacesPartIV §F1.19 and PadicDifferentialEquationsAndRigidCohomology §RD.3.56. A reader matching a *Needs:* line against the supplier has to guess the section from a description, and a whole layer is cited where one section is used. Now that the units carry ids, cite them by id on the *Needs:* lines too, with the roadmap's name and a section sign.

## C04 — 2.3(c) rests its tangent-space sentence on AlgebraicModuliForArithmeticGeometry §8.4, which the *Needs:* line and the Dependencies of 2.3 do not list

The sentence on the tangent space `H⁰(X_s, N)` of the Hilbert scheme (lines 412–414) is how the roadmap carries clause (a) of the filed Addition 3 (board issue 45397, §3), by citing AlgebraicModuliForArithmeticGeometry §8.4; I opened that section and it states the tangent space `Hom(I_C, O_C)` of a Hilbert space for a separated finitely presented morphism, which covers the use. The citation is in the supplier contracts but neither on the *Needs:* line of 2.3 (lines 437–440) nor in the Dependencies of Layer 2 (line 571). Add `AlgebraicModuliForArithmeticGeometry §8.4` to both.

## C05 — The Check of 3.8 calls `(1 + pn)²` the degree of `φ_L`, while 3.7 and 3.8 use the degree `d` whose square is the rank of the kernel

In the second Check of 3.8 (lines 751–752), `L = O((1 + pn)·0)` on an elliptic curve is given `deg φ_L = (1 + pn)²`. That is the degree of `φ_L` as an isogeny. The degree of a polarisation used in the statement and route of 3.7 and in step (1) of 3.8 is the one of AbelianSchemesAndArithmeticModuli §A2.5, `d(s) = χ(L_s)` with kernel of rank `d(s)²`, for which this example has `d = 1 + pn` (the Check of §A2.5 on `O(m·0)` gives `d = m`). Both numbers are prime to `p`, so the conclusion of the Check stands. Write "`φ_L` has degree `d = 1 + pn` (kernel of rank `(1 + pn)²`)".

## C06 — Ids of the added units that another open pull request or board package also takes

The second to merge renumbers its addition and its citations. This concerns AbelianSchemesAndArithmeticModuli §A1.10 (AbelianDualityAndLifting, a supplier of this roadmap, adds a section of that id on the isomorphism locus of a homomorphism, and it merges first), AdicSpacesPartIV §F1.19 (CrystalsAndSyntomicWindowsPartIII adds another section of that id), and SchemeAndStackFoundations §§1.35, 4.27, 4.28 and 5.14 (other open pull requests and board packages add other sections of those ids). In every case I opened, the other section is a different statement, so there is no second owner of a statement of this package.

## N01 — In the Check of 2.4 on the plane cubic, `H¹(L³)` reads as the third tensor power

At line 544, `H¹(O) → H¹(L³) = 0` means `H¹(E, L^ι)` with `ι` of three elements, the direct sum of three copies of `L`, as the Euler sequence of 2.4(d) has it. Write `H¹(L^ι)` or `H¹(L)³`.

## N02 — Line 15 of the README runs to 164 characters

The clause on series `Σ pⁿ xₙ` was appended to a wrapped paragraph without rewrapping.

## Questions for the author

- 3.7, step (3), reads the liftability condition of PELModuli §M1.5 at level `1` as "the kernel of the polarisation has type `D`". PELModuli §M5.2 says the condition is required "even when the reduced pairing is degenerate". I checked the reading by the classification of alternating forms over `ℤ_ℓ` by elementary divisors, not against the source PELModuli cites. Is the level-`1` moduli problem of §M5.2 the one 3.7 needs for every type `D` with `d_g` invertible, also at `g = 0`, where §M5.2 defines `A_(0,∅,n)` separately?

## Adversarial pass

One row per statement; the values are the ones I computed.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, cocycle sign | `X = Spec ℤ`, `t_R = 1` on fields, `0` otherwise, `φ : ℤ → ℚ` | `c_t(x, φ) = 1 − 0 = 1`; `φ_*(x, 0) = (x, 1) = (x, t_ℚ)`; cocycle identity: both sides `t_U − ψφ(t_R)` | holds | none |
| Conventions, separation sign | `δ_x(z) − δ_0(z)` for `L` on an abelian variety; `E`, `L = O(0)` | `(x+z)^*L − x^*L − z^*L = P(x, φ_L z)`; `K(O(0)) = E[1] = 0` | holds | none |
| 1.1(a) sums and test rings | `p = 0`, `p = 1`, `p = 0` in `A` | `p = 0`: `p⁰A = A`, `pⁿA = 0`, the sum is `x₀`, `W = A`; `p = 1`: `⋂ 1ⁿA = A`, so `A = 0`; `p = 0` in `A`: `a = x₀` | holds | none |
| 1.1 Checks on `ℤ`, `ℤ_(p)` | `p = 2`: `0,1,0,1,…`; squares sequence | `2 + 8 + 32 + ⋯ = 2/(1 − 4) = −2/3 ∉ ℤ`; `1 − 2·2 = −3` not a unit; `Σ p^(k²)` has non-periodic digits | holds | none |
| 1.1(iv) first case | `T` weakly complete, finite `s` meeting classes mod `pT`; `p = 0` | `a = s₀ + p a₁ = ⋯`, sum of `(sₙ)`, a sequence of products of one element of `s`; at `p = 0`, `s = T` finite and `ℤ[X_b] → T` onto | holds | none |
| 1.1(v) flatness | `p = 0`; general `p` | `p = 0`: `R′† = R′`; general: the common `p`-adic completion is flat over `R′` and faithfully flat over `R′†`, so `R′ → R′†` is flat | holds | none |
| 1.1(d) free flat modules | `ℤ[√−5]`, a local ring, the zero ring | `(2, 1 + √−5)` rank-one projective, not principal; finite flat over a local ring is free | holds | none |
| 1.2(a) torsor `P_c` | a point `x` over `R`, `t ↦ t − c(x, φ)` | transition `ψ(t) + c(φ_*x, ψ) − c(x, ψφ) = ψ(t) − ψ(c(x, φ))`: trivial over every affine; `c(x, id) = 2c(x, id)` so `0` | holds | none |
| 1.2(c) and Comparison | `A = Spec K`; elliptic curve over `𝔽_p` with `h` restricting to `tᵖ − at` | `n = 0`, all cocycles `0`; `σ = 0` and `σ = h` both additive, only `0` linear; universal over `s` iff `λ ↦ Θ_T(λ∘u)` bijective iff `u_T` iso | holds | none |
| 1.2(d) (BC) route | `K = [k[t] →(t) k[t]]`, `i = 0` | `W = k[t]/(t)`, `H⁰(K) = 0`, `H⁰(K ⊗ κ(0)) = k = Tor₁(W, κ(0))`; cokernel of `Hⁱ(K) ⊗ M → Hⁱ(K ⊗ M)` is `ker(B ⊗ M → K^(i+1) ⊗ M) = Tor₁(W, M)` | holds | none |
| 1.6 iff | `K = 0`; `K = k × k` with dimensions `1, 2`; `K = k × k` with dimensions `1, 1`; a Dedekind `K` with `ω` not free | `H¹ = 0` free; `k × k²` not free and no `n`; `K¹` free of rank `1`; not free, no coordinates | holds both ways | none |
| 2.3(a) | `ℤ_(5) → 𝔽_5`, `P = ℤ_(5)[T]/(T² + 1)`, `g(T) = 2` | `2² + 1 = 5`; disc `−4` a unit; no root of `T² + 1` in `ℚ` | holds | none |
| 2.3(b) small extensions | `k[x]/(x³) → k[x]/(x²)`; `k[x]/(x³) → k` | `ε = x²`, `x·x² = 0`; kernel `(x)`, `x·x ≠ 0` | holds | none |
| 2.3(c) (Hilb) | `X = Y ⊗ S`, `X = ∅`; kernel `J` of dimension `> 1` | `X′ = Y`, `∅`; `J` filtered by one-dimensional steps, each liftable | holds | none |
| 2.4(a) step (2) | `∧V`, `dim V = 2` | component of `Δ(e₁ ∧ e₂)` in `V ⊗ V` is `e₁ ⊗ e₂ − e₂ ⊗ e₁ ≠ 0`; in general `e_I ↦ Σ ± e_i ⊗ e_(I∖i)`, disjoint supports | holds in every characteristic | none |
| 2.4(c) separation | `p = 0`; `x` universal, `y = 0` | `z⁰ = 1` always, so the condition is `K(L) = 0`; `t_z^*L − L ∈ π^*Pic T` iff `z ∈ K(L)(T)` | holds | none |
| 2.4(c1), (c2) | `E × E` with `P`; `L = H = O(0)`, `p = char k`, and `p = 2` with `H` in place of `pH` | `δ_x(z) − δ_0(z) = P(a, z₂) + P(z₁, d)`; `E[p+1][p] = E[gcd] = 0`; `E[2][2] = E[2] ≠ 0` | holds | none |
| 2.4(d1), (d2) | plane cubic, `p ≠ 3` and `p = 3` | `p·z_v = z_(pv) = 0`; `∂¹` injective and `∂¹∘H¹(di)` onto give `H¹(di)` onto; at `p = 3`, `K(L)[3] = E[3] ≠ 0`, hypothesis fails | holds | none |
| 3.5(b), `p` composite | `p = 6`, `S = 𝔽₂[t]`, `O(3·0)`, `O(0)` | `E[3][6] = E[3] ≠ 0`; `E[1] = 0` | holds | none |
| 3.5(d) | `p = 0`; `ℤ_(5)` | kernel `0`, trivial; `5 ∈ Jac`, reduction at `5`, not henselian, not weakly complete | holds | none |
| 3.7 Checks | `y² = x³ + x`, `y² = x³ + x + 5` over `ℤ_5` | `Δ = −64`, `−16·679`, `679 = 7·97`; `j = 1728`, `6912/679` | holds | none |
| 3.8 step (3) | `K` of rank `N = ℓᵃm`, `K[ℓ] = 0` | `K = K[m]`, `m` a unit on `Lie K`, `K` étale of order `N` killed by `m`, so `a = 0` | holds | none |
| 3.8 boundary | `p = 1`; `P = O(p·0)` on supersingular `E` | `S = 0`, `R = 0`; `K(P)[p] = E[p] ≠ 0` with no field points | holds | none |
| 3.9 | `k = 𝔽_p × 𝔽_p`; `R = ℤ_p[[x, y]]`; `A` over a field with `D = A^∨` | `𝔽_p × 0` not free; local, projectives free, not a principal ideal domain; `φ_P` an isomorphism, `P ⊗ H^(pn)` ample for `n` large with degree `≡ 1` mod `p` | holds | none |
| A1.10 (I), (1), (2) | `Spec k → Spec k[ε]`; `m(u, v) = u + v + c` | not flat, iso mod `ε`, not iso; unit `−c`, both associativity composites `u + v + w + 2c` | holds | none |
| §4.27, §4.28 | a point of `𝔸¹` over `k[ε] → k`; `U = Y_A`; a point of `ℙ¹_k` | lifts `(x − aε)`, torsor under `k`; `N = 0`; `H¹(N) = 0`, `ℙ¹` smooth | holds | none |
| §5.14 | `ℙ¹`, `[1 : x]`; `ι` of one element | `(1 + εs₀, x + εs₁) ↦ x + ε(s₁ − x s₀)`; `O_X ≅ L` | holds | none |
| §F1.19(c) | `p = 0`, `p = 1` | `p` a nonzerodivisor forces `R = 0`, `k = 0` not a domain: vacuous | holds | none |
| §RD.3.56 | `n = 1` | `f = p[(b₀ + b₁) + (1 + p b₁)U + pU²]`; `u₁ = dc − c²`, degree `2 ≤ 3`; in general `deg u_(m+1) ≤ 1 + (n+1)m + (n+1)` | holds | none |
| Lean `SeparatesTorsion` | `p = 0`; `T`, `X`, `x`, `y` as in 2.4(c) | `z ^ 0 = 1`; quantifiers in the order of the README | agrees with 2.4(c) | none |
| Lean (H1), 3.8, 3.9 | each elaborated type against its README statement | binders `hp : 0 < p`, the vanishing of `p`, `HenselianRing`, Noetherian quotient, freeness hypothesis in the universe of `R`, morphisms of `AbelianScheme` are homomorphisms (`IsMonHom`) | agree with 3.5(b), 3.8, 3.9 | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, at its open head | yes | points, line classes, Lie algebra |
| 1.1 | AdicSpacesPartIV §F1.5 | yes, on main | yes | weak completion over a complete discrete valuation ring |
| 1.1 | AdicSpacesPartIV Layer F1 (the added §F1.19) | in the package | yes | by description, C03 |
| 1.1 | AbelianDualityAndLifting §1.1 | yes, at its open head | yes | commutative groups, Cartesian arrows |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | cohomology |
| 1.2 | JacobianChallenge §C.2 | yes, on main | yes | bounded complex, Grauert on a reduced base |
| 1.2 | SchemeAndStackFoundations §§1.15, 2.3, 2.6, 2.9 and 2.10 | yes, on main | yes | *quasiCoherent_topology_comparison* is in §2.10 |
| 1.2 | SchemeAndStackFoundations Layer 1 (the added §1.35) | in the package | yes | C03 |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.3, A2.1, A4.2 and A4.4 | yes, on main | yes | §A4.2 has the unique `u` and `h`; §A4.4(1) local freeness and base change |
| 1.2 | AbelianDualityAndLifting §§1.1 and 1.2 | yes | yes | |
| 1.6 | AbelianSchemesAndArithmeticModuli §§A1.3, A2.1, A4.2 and A4.4 | yes | yes | |
| 1.6 | SchemeAndStackFoundations Layer 1 (the added §1.35) | in the package | yes | C03 |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, at its open head | yes | projective morphisms are defined in that section |
| 2.3 | SchemeAndStackFoundations §§0.14, 1.31, 4.2 and 4.14 | yes, on main | yes | §4.2 defines small extensions |
| 2.3 | SchemeAndStackFoundations Layer 4 (the added §§4.27, 4.28) | in the package | yes | C03 |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.3, A3.6 and A4.4 | yes | yes | `φ_(L⊗M) = φ_L + φ_M`, `K(L)` |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A1 (the added §A1.10) | in the package | yes | C03, C06 |
| 2.4 | SchemeAndStackFoundations Layer 4 (the added §§4.27, 4.28) | in the package | yes | C03 |
| 2.4 | SchemeAndStackFoundations Layer 5 (the added §5.14) | in the package | yes | C03 |
| 2.4 | AbelianDualityAndLifting §§1.1, 1.2 and 2.4 | yes | yes | (existence), (pair), (swap), (polar) and the polarisation equation are there |
| 3.5 | JacobianChallenge §C.2 | yes | yes | |
| 3.5 | SchemeAndStackFoundations §§0.14 and 2.6 | yes | yes | *ample_serre_vanishing* |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, on main | yes | fixed twists over a Noetherian base |
| 3.5 | AdicSpacesPartIV Layer F1 (the added §F1.19) | in the package | yes | C03 |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology Layer RD.3 (the added §RD.3.56) | in the package | yes | C03 |
| 3.5 | AbelianDualityAndLifting §§1.1 and 2.4 | yes | yes | |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes | yes | |
| 3.7 | SchemeAndStackFoundations §§0.14 and 1.31 | yes | yes | smooth stacks with quasi-affine diagonal, arbitrary henselian pair |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6 and A3.6 | yes | yes | `M³` very ample and `π_*(M³)` locally free in §A2.6 |
| 3.7 | PELModuli §§M1.5, M2.4, M2.8 and M5.2 | yes, on main | yes | see the question above on level `1` |
| 3.8 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A3.6 | yes | yes | §A3.6(3): rank `χ(L_s)²` |
| 3.8 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | |
| 3.9 | AbelianSchemesAndArithmeticModuli §§A2.2 and A4.4 | yes | yes | |
| 3.9 | SchemeAndStackFoundations §2.6 | yes | yes | |
| A1.10 | SchemeAndStackFoundations §§3.8, 4.1, 4.27 and 4.28 | §§3.8 and 4.1 on main; §§4.27 and 4.28 in the package | yes | the unit added to AbelianSchemesAndArithmeticModuli; §3.8 has `Ω¹_(G/S) ≅ f^*e^*Ω¹_(G/S)` for any group scheme, §4.1 the torsor of lifts, §4.27(c) the functoriality of the obstruction, §4.28(b) the lift over a henselian pair |
| A1.10 | JacobianChallenge §C.2 | yes, on main | yes | upper semicontinuity of `s ↦ dim H^q(X_s, F_s)`, used for `h⁰(X_s, O)` |
| A1.10 | EllipticSurfacesAndUniruledness §0.4 | yes, on main | yes | coherent Künneth over a field for quasi-compact schemes with affine diagonal; with `H⁰(X_k, O) = k` it gives `H¹(X_k × X_k, O)` as the sum of the two pullbacks |
| RD.3.56 | AdicSpacesPartIV §F1.19 | in the package | yes | the unit added to PadicDifferentialEquationsAndRigidCohomology; §F1.19(a) puts `p` in the Jacobson radical and gives sums of sequences of linear growth |
| RD.3.56 | SchemeAndStackFoundations §0.14 | yes, on main | yes | *henselian_smooth_lifting*: maps from a smooth algebra to `R/I` lift over a henselian pair |

The needs lines of the seven added units cite sections of their own roadmaps, SchemeAndStackFoundations §§0.14, 1.31, 2.6, 3.8, 4.1, 4.2, 4.6, 4.14, JacobianChallenge §C.2, EllipticSurfacesAndUniruledness §0.4 and AdicSpacesPartIV §F1.5; all exist on main. The new edges make no cycle: EllipticSurfacesAndUniruledness and AdicSpacesPartIV do not cite the roadmaps that now cite them, and the two mentions of AbelianSchemesAndArithmeticModuli in SchemeAndStackFoundations and in JacobianChallenge are consumer notes.

## Mechanical checks

The dependency check printed `depcheck: 168 roadmaps, 1155 edges, 0 problem(s)`: no UPWARD and no CYCLE line.

The section check printed `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at 323d26a); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)` and `sections: 0 finding(s) against 97df4b3e0660 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

The pull request changes only the package folder (17 files: the README, `Suggested.lean`, `additions.json`, eight files under `additions/`, `metadata.toml`, `sources.toml` and four reports). I ran no Lean; the comparison of each declaration with its README statement used the elaborated types supplied with the brief, in which no declaration has lost a binder.

## Verified sound

- Declarations read: 7 of 7 in `Suggested.lean` (3 definitions, 1 instance, 3 theorems), and the one declaration of `additions/addition-1-rigidity-jacobson.lean`. No `set_option`, no `lemma`, no sorry'd data, no placeholder; the imports are individual modules that exist at the pins.
- Targets read: 9 of 9 sections (1.1, 1.2, 1.6, 2.3, 2.4, 3.5, 3.7, 3.8, 3.9) with every clause, and the 7 added units whole.
- Headlines: the four of the Summary and the two filed ones. (H1), 3.8 and 3.9 are stated; 1.6 with (UV), (H2) with (Mod), 3.5(c) and 3.7 are named in the module docstring with the missing carrier (no universal vector extension, no dual pair, no dual abelian scheme at the pins; I searched the pinned Tau Ceti for a dual and a polarisation of an abelian scheme and found neither). No padding: the three definitions and the instance are needed to state the theorems, and (H1) is the filed headline.
- Checks tested: 39 in the README and 17 in the added units, each computed, and the 6 Examples; none false, none vacuous.
- Library names: 32 checked at the pins by opening the declaration (among them `AdicCompletion.flat_of_isNoetherian`, `Module.free_of_finite_type_torsion_free`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`, `Module.Flat.projective_of_finitePresentation`, `TauCeti.Dagger.weakCompletion` and the eight lemmas on it that §F1.19 names, `TauCeti.Dagger.IsWeaklyCompleteFG`, `AdicCompletion.faithfullyFlat_of_le_jacobson`, the four henselian declarations, `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add`, `TauCeti.GroupScheme.mumfordPicardMap`, `pow_eq_one_of_finrank`, `regularVectorSection`, `AlgebraicGeometry.Scheme.Modules.cohomologyBaseModule`, `LineBundleClass.IsRelativelyAmple`, `IsProjective`, `AbelianScheme` with `AbelianScheme.prod`, `baseChangeFunctor_map_injective_of_isIso_app`, `cohomologyBaseChange`, and Mathlib's effective-epimorphism instance for flat, quasi-compact, surjective morphisms). All exist with the hypotheses the README gives them.
- Sibling citations checked: 35 rows above, all found and all stating what is used.
- Added units: each takes the next free id of its layer on main (A1.9, 1.34, 4.26, 5.13, F1.18, RD.3.55 are the last units there), in the form of the last unit; none is stated on main (I searched for the Euler sequence, smoothness of torsors, embedded deformations and relative weak completeness); each source locator they cite is one the README's References give; none carries a record line or a gap.
- Locators verified: 9 declarations of the cached file of OAI26lib, InfinitesimalLifting/ModelProof.lean (FiberSep, of_embedding, of_separates, lifts_product, hensel, model_pair, the instance of ModelExists, with their class arguments: three for the embedded form, four for (H1) and the exported case, five for the models, as the README says, and only lifts_product and the instance public), and Stacks Lemma 37.12.1 (02HX), part (4), which is the criterion §4.28(a) uses (Stacks line 1869).
- Filed text: 17 sections compared (four opening paragraphs, §§1–5, Additions 1–7, the paragraph on the manuscript); departures: none. The omission of C02 is carried elsewhere in the README; the filed homes of the additions inside existing sections became new sections at the end of the same layers, as the rules on additions require; clause (a) of Addition 3 is carried as the citation of AlgebraicModuliForArithmeticGeometry §8.4 (C04).

Source independence: 6 passages compared with 2 sources (3.5(a), (b), (d), (e) and the Lean docstrings against OAI26lib lines 47–158; the route of §4.28(a) against Stacks lines 1869–1889), none shared; largest share OAI26lib, all but 3 of the README's source locators; contents compared with OAI26lib: independent as far as it could be read (the source is Lean files with no table of contents, the order of the five filed sections is forced by their *Needs:* lines, and 1.6 and 3.7–3.9 are the roadmap's own); only one of its 38 cited files could be read.

Research link: the finiteness of `Ш` and the Birch and Swinnerton-Dyer formula for abelian varieties over global function fields, as DivisorClassesOnSurfacesOverFiniteFields states them given named inputs; this roadmap supplies universal vector extensions and lifts of `A × A^∨` to the formal route of OpenAI's 2026 library. Rests on the README's Summary and on OAI26lib's ModelProof.lean.

Scope: POSSIBLY OUT OF SCOPE — field: arithmetic geometry, mathematics. (H1), (H2) and the central notions are carried by OAI26lib (GitHub repository, not refereed), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers. Sections 1.6, 3.7, 3.8 and 3.9, the general forms the Summary gives as headlines, are by the README's own statement not in that library, and the README cites no refereed source for them; they are derived from supplier sections whose sources' venues I did not verify. No cited author matches the pull request's author. Three headlines are statable at the pins.

## Not verifiable

- The 37 files of OAI26lib other than InfinitesimalLifting/ModelProof.lean: only that file is in the sources cache, and the sources service does not read the repository's raw files. The declaration names and statuses the References give for 1.1, 1.2, 2.3 and 2.4 are therefore unchecked by me; they agree with the filed text.
- Stacks Lemma 35.23.29 (02VL) and Remark 99.7.9 (0CZU): the Descent and Quot chapters are not in the cache; the tags and what they are cited for are as I know them, the lemma and remark numbers unchecked.
- Elaboration: no Lean was run. The addition's declaration `AbelianScheme.eq_of_restrict_jacobson` was read against the header of the supplier's `Suggested.lean` (its `open` lines are at file level and bring `AbelianScheme`, `Spec`, `Over.pullback` and `IsMonHom` into scope), not elaborated.
- The reading of PELModuli §M5.2 at level `1` (the question above).
- Ownership against open pull requests was checked for the 170 whose files were given and for the board's packages by name; no other was looked for.

## Source issues

- none

## For the human reviewers

- Scope: 1.6, 3.7, 3.8 and 3.9 are not in OAI26lib (README, last lines of its entry under References) and have no refereed source in the README; their routes rest on AbelianSchemesAndArithmeticModuli §A4.2, PELModuli §M5.2 and SchemeAndStackFoundations §1.31.
- Licence: OAI26lib is Apache-2.0 with an unfilled copyright line (filed text, board issue 45397). `SeparatesTorsionOnFibres` and the (H1) theorem of `Suggested.lean` have the statement shape of `FiberSep` and `of_separates` in InfinitesimalLifting/ModelProof.lean, with other names, binders and carriers.
- Not tested: OAI26lib has the largest share of the locators and only one of its 38 cited files could be read; wording and arrangement were compared with that file alone.
- Merge order: `merge-order/ORDER.txt` has no line for AbelianDualityAndLifting, which the README (lines 852 and 927) calls earlier in the merge order; it is an open pull request adding a new roadmap, and must merge first.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "265e0229fd21f5d201c86c9cd589c384325976ed", "job": "RT-AbelianDualityAndLiftingPartII~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x71"} -->
