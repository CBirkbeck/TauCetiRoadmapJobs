# Review of DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request #8864 at 7eb372a)
**Verdict:** accepted

**Summary.** Accepted with no findings. This is a second full reading at the same head as the earlier review, which had no findings either: the three headlines (4.2, 5.1, 5.2), all fifteen sampled sections and the seven supplier additions were recomputed and hold, and `Suggested.lean` rightly states nothing because the étale sheaf of a group scheme and the strong property are not statable at the pins. There are two small corrections (the pull request's description, unchanged since the earlier review, and a source line in the new NeronModelsAndSemistableAbelianVarieties §6.16) and three format notes, none blocking. One fact, the conditional form of 5.1 and 5.2 against the filed text, is left to the human reviewers.

## C01 — The description's account of the Lean files and its opening sentence do not match this head

This was the earlier review's one small correction, and the description is unchanged. A reader who trusts it expects headline statements in the roadmap's `Suggested.lean` and no Lean change in the supplier folders. At this head the roadmap's `Suggested.lean` declares nothing (its docstring says why none of 4.2, 5.1, 5.2 is statable) and elaborates with no warning. The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and "`sorry` as the only warning". It also says of the supplier folders "nothing else in those folders changes", while `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gains three imports and the theorem `TauCetiRoadmap.SchemeAndStackFoundations.Picard.lineBundleClass_pullback_surjective_of_flat_mono` for §3.9. The summary block opens "it proves finiteness of one primary part of Ш", without the two named hypotheses of 5.2(c).

Text that would be right: "`Suggested.lean` states no declaration: none of the three headlines is statable at the pins (its docstring says why)"; "the targeted build succeeds with no warning"; "and, for §3.9, one theorem with its imports in SchemeAndStackFoundations' `Suggested.lean`"; "it proves, given the strong property and Jacobian retracts, finiteness of one primary part of Ш".

## C02 — The source line of the new NeronModelsAndSemistableAbelianVarieties §6.16 cites Milne for a statement Milne makes only for abelian varieties

A reader who opens the three places finds less than the section states. §6.16 is stated for every commutative group scheme locally of finite presentation over `K` ("Neither smoothness nor separatedness of `A` enters") and ends "Sources: Milne, *Arithmetic Duality Theorems*, II, Lemma 5.5 and (5.5.1) …; I, Remark 3.10 …; III, Proposition 9.2". In the text, Remark 3.10 (p. 47) is for an abelian variety over the fraction field of an excellent henselian discrete valuation ring with finite residue field, Lemma 5.5 (pp. 201–202) for an abelian scheme over `U`, and Proposition 9.2 (pp. 295–296) for the Néron model of an abelian variety over a curve over a finite field. The general case rests on the section's own route, which is complete.

The roadmap's 2.1 already words this correctly ("Compare Milne … for an abelian scheme over an open subscheme"). In §6.16, "Sources, for abelian varieties and abelian schemes: Milne, …" would say the same.

## N01 — SchemeAndStackFoundations §§2.26–2.28 and 3.9 are also added, with other content, by other open pull requests; the second to merge renumbers its addition and its citations

§2.26 is also added by #7673, #7685, #7710, #8015, #8224 and #8268, §2.27 by #7685 and #8268, §2.28 by #7685, §3.9 by #8224 and #8268. Here the citations that would follow are those of 2.1, 2.3, 3.2, 3.4 and 4.1, the supplier contracts, and NeronModelsAndSemistableAbelianVarieties §6.16.

## N02 — Two names in the new SchemeAndStackFoundations §3.9 cannot be searched for

The theorem added to that roadmap's `Suggested.lean` for §3.9 is named nowhere in the section, unlike the other declarations of that file, and the *Needs* line writes `LineBundleClass` without its namespace (`TauCeti.AlgebraicGeometry.LineBundleClass`). Naming the theorem in the sentence of §3.9 and writing the full name would match the rest of that README.

## N03 — Two *Needs* lines of the additions list a section used only in a comparison

GaloisActionOnEtaleCohomology §2.7 lists SchemeAndStackFoundations §3.6, which appears only in "this extends SchemeAndStackFoundations §3.6"; NeronModelsAndSemistableAbelianVarieties §6.16 lists its own 6.4b, which appears only in the two comparison sentences. A *Needs* line is read as prerequisites, so dropping the two entries (the remarks stay) removes edges nothing uses.

## Verified sound

**The earlier review.** It had no finding. Its small correction (C01 here) and its three format notes (N01–N03 here) are not repaired: the head is the same commit and the description is the same text.

**Adversarial table.**

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Conventions, `M[ℓ^∞]` | `ℤ/12`; `ℓ = 6, 1, 0` | `6² = 36 ≡ 0 (12)`, so `M[6^∞] = M = ℤ/4 ⊕ ℤ/3`; `M[1^∞] = 0`; `0¹` kills all, `M[0^∞] = M` | holds | none |
| Conventions, maps over `η` | `B = ℙ¹_k`, `𝔾_m` | `Γ(B, 𝔾_m) = k^×`, `Γ(η_*𝔾_m) = k(t)^× ∋ t`: adjunct not onto; both stalks at `K^s` are `(K^s)^×` | holds | none |
| 1.1 | `ℙ¹/𝔽_4`; places of degree 1, 3; `T` over `η` | `deg B = 2`; `q_v = 4, 64`, `deg v = 2, 6`; `T ×_B Spec K → T` flat, quasi-compact, surjective mono, so iso | holds | none |
| 1.1(c) | Frobenius `B → B`; `R = 𝔽_p[ε]`, `X` affine | purely inseparable cover: generic square still cartesian (`K ⊗ K` along `F` is `K`); ring maps from a finitely generated ring to a finite ring are finite in number | holds | none |
| 1.2 | `A = 𝔾_m`; `A = 0` | stalk over `v` is `(O^sh_v)^×`, larger than `κ(v)^(s×)` by `1 + 𝔪`; `Ш(𝔾_m) ⊆ Pic K = 0` | holds | none |
| 1.3 | `A = 0`; against DivisorClassesOnSurfacesOverFiniteFields §10.7(b) | `Ш = 0`, every `ℓ ≠ p`; §10.7(b) reads "a prime `ℓ ≠ char K` with the `ℓ`-primary part of `Ш(A/K; R)` finite", for all completions and `R` | holds | none |
| 2.1(a),(b) | `κ(v) = 𝔽_q`, `Ô_v = 𝔽_q[[t]]`; `F = 𝔾_m` | Teichmüller section exists; `H¹(Ô_v, 𝔾_m) = 0 = H¹(κ, i⁻¹𝔾_m)` (`H¹(Ẑ, (O^sh)^×) = Pic O^h = 0`) | holds | none |
| 2.1(d) | `F = 𝔾_(m,B)`; `F = η_*𝔾_m` | `nis(𝔾_m) = Pic B ↠ ℤ ≠ 0` against `Ш(𝔾_m) = 0`: identification needed; `H¹(B, η_*𝔾_m) ↪ 0`, and `K^× → ⊕ℤ → Pic B → 0` | holds | none |
| 2.2 | `F = (i_v)_*ℤ/n`; `F = 0`; infinitely many closed points | `H¹ = H¹(𝔽_(q_v), ℤ/n) = ℤ/n`, pullback the identity; `0`; a section's support is a closed set of closed points in a noetherian space, finite | holds | none |
| 2.3(b) | `U = B`, `G = E₀ × ℙ¹` | étale `V/U` is one-dimensional, `V_K` its generic points, extension is the valuative criterion; `H¹(B, G) ≅ Ш = 0` | holds | none |
| 2.3(c) | `K′/K` purely inseparable | `K′ ⊗_K K_w = (O′ ⊗ Ô_w)[1/ϖ] = ∏_(v∣w) K′_v` for the finite flat `O′`; direct image along `Spec K′ → Spec K` exact | holds | none |
| 3.1 definition | `T` with an open `U ∋ t`, `U ≠ T` | the open immersion `U → T` has no section, so a `T` strictly local at `t` is local with closed point `t` | holds | none |
| 3.1(a) | closed point `→ B`; absolute Frobenius; flat mono `Z → Y` | `κ(v)^s` against the DVR `O^sh_v`; `a ↦ a^p` misses `ϖ`; `Z_T → T` surjective since `T` is generisations of `t` | holds | none |
| 3.1(b) | nodal cubic; DVR | two minimal primes in `O^sh`, pullback of the generic point two fields; `O^sh_v ⊗ K = O^sh_v[1/ϖ] = Frac O^sh_v` | holds | none |
| 3.1(c),(d) | `ℙ¹ × S → S`; closed point of a base | stalk `Pic ℙ¹_(O^sh) = ℤ`; `j⁻¹𝔾_(m,X)` has stalks of dimension-2 local rings, `𝔾_(m,X′)` of dimension 1 | holds | none |
| 3.2(c),(d) | `f = id`; `ℙ¹_k → Spec k`; conic `x²+y²+z²=0` over `ℝ` | `R(id) = 0`; `ℤ → ℤ` bijective, `Hom_cont(G_k, ℤ) = 0`; conic: image `2ℤ` in `ℤ`, not onto | holds | none |
| 3.2(e) | `res ∘ edge_f = edge_g ∘ j^*` | right side onto (`edge_g` by (c), `j^*` by hypothesis), so the map on `H⁰` is onto | holds | none |
| 3.3 | `f = id` | `S_x̄ = Spec O^sh`; test is `G_x̄ → F_x̄` | holds | none |
| 3.4 | `C₀ ×_k B` with a rational point; generic geometric point | `Γ(X′, O) ⊆ Frac O^sh`, section forces `O^sh`; at `K^s`, `X′ = Y_(K^s)`, `Γ = K^s`; `Pic X′ ↠ Pic Y′` for regular `X′` | holds | none |
| 3.5 | `(C, 0, n)`; `(C, Jac C, 1)`; `σ : t ↦ t²` | `b∘a = 0 = n·x`; `b(L) = L − deg L·[c]`, `b∘a = 1`; `σ^*` fixes `deg` and `[c]` | holds | none |
| 4.1 | `n = 0`; `ℓ = 6`, `z` of order 12·5; `P = A_K`, `F = η_*A_K` | `gcd(0, ℓ) = ℓ = 1`, `Ш[1^∞] = 0`; `z = z′ + z″`, order of `z″` is 5, `d(z″)` is 6-primary and killed by 5, so 0; `n(x₁ − x₂) = 0` and `(n, ℓ) = 1` give `x₁ = x₂` | holds | none |
| 4.2 (headline) | `E₀ × ℙ¹`, `n = 1`; `ℓ = p` | `br X = Br E₀ = 0`, so `H¹(B, R(f)) = 0` and `Ш[ℓ^∞] = 0 = Ш`; no step inverts `ℓ` | holds | none |
| 5.1 (headline) | `∅`, `Spec k`, `ℙ²_k`; non-split quadric; `H¹(1)` | `br = 0`, `T_ℓ = 0`, strong by TwistedBundlesAndHermitianPencils §4.2 (last bullet); invariants `ℚ_ℓ(a+b)`; eigenvalue `α/q` of absolute value `q^(−1/2) ≠ 1`, so `coker(1 − φ)` on `H¹(ℤ_ℓ(1))` finite | holds | none |
| 5.2 (headline) | `n = 0`; `n = 6`, `p = 5`; `A = 0` | every prime divides 0; `13 > 11`, `13 ∤ 30`; `(C, 0, 1)` a witness, every `ℓ ≠ p` | holds | none |
| 5.3 | OAI26TCD pp. 62–63 | Lemma 13.1 (one prime, finite `Br`), Proposition 13.2: closed immersion `A → J`, model by resolving an excellent surface, `Ш(J/K) ≃ Br(Y)`, Mordell–Weil for `J/A` | holds | none |
| SchemeAndStackFoundations §2.26 | `f = id`; `ℙ¹_k`; real conic; spectral sequence | `H¹ ↠ 0`, `0 ↪ H²`; `ℤ ↠ ℤ`; `2ℤ ⊊ ℤ`; split edges give `E_∞^(n,0) = E_2^(n,0)`, so `d_2 : E_2^(0,1) → E_2^(2,0)` and `d_2 : E_2^(1,1) → E_2^(3,0)` vanish | holds | none |
| SchemeAndStackFoundations §2.27 | `R` a field; `R = ℤ_p`, `𝔾_m` | identity; `H¹`: `0 = 0`; `H⁰`: `ℤ_p^×` both sides, `𝔽_p^×` for the residue sheaf | holds | none |
| SchemeAndStackFoundations §2.28 | `Spec 𝔽_q`, `ℤ`, `d = 0`; `d = 0` base case; nodal curve, `ℤ`, `d = 1` | `H⁰ = ℤ` not torsion; `H² = ℚ/ℤ`; `V = 0` for `d = −1`; `H¹ = ℤ` not torsion but `1 ≯ 1` | holds | none |
| SchemeAndStackFoundations §3.9 and its Lean | `Spec Frac O → Spec O`; quadric cone | `0 → 0`; `Pic X = 0`, `Pic U = ℤ/2`; the Lean binders (`IsLocallyNoetherian X`, domain and UFD stalks, `IsNoetherian Y`, `Flat`, `Mono`) are the README's | holds | none |
| NeronModelsAndSemistableAbelianVarieties §6.16 | `A = 0`; `𝔾_m`; constant quadratic `ℤ/2` class; open of `Spec 𝒪_F` | `0`; `0 ↪ 0`; nonzero at `κ(v)` iff `[κ(v):k]` odd iff nonzero over `K_v`; second group is `L_B(A)` of 6.4b (finite places of `B` only) | holds | C02 |
| GaloisActionOnEtaleCohomology §2.7 | `Spec k`, `ℤ/m`; `ℤ`; real conic; `(ℚ ⊗ M)^G` | `H¹ = ℤ/m`; fails for `ℤ` (`0` against cokernel `ℤ`); `ℤ → ℤ` is `×2`; orbit sum `S` of `L` has `1 ⊗ S = m(1 ⊗ L)` | holds | N03 |
| MotivesAndAlgebraicCycles §7.28 | `Spec k`; `ℙ¹_k`; `E × E` ordinary | `0`, `Br k = 0`; `ℤ_ℓ c₁(O(1))`; eigenvalues on `H²(1)`: `1` four times, `α²/q`, `ᾱ²/q ≠ 1`; `ρ(Y) = 2 + 2 = 4` | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes (open head) | yes | base, good base, places |
| 1.2 | SchemeAndStackFoundations §0.14 | yes | yes | `henselian_smooth_lifting` |
| 1.2 | SchemeAndStackFoundations §2.1 | yes | yes | pullback, higher direct images |
| 1.2 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` (Check) |
| 1.2 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_galois_comparison` |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes (open head) | yes | Ш over all places |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes (open head) | yes | restriction data; `Ш(A/K; R)` is `Ш(A/K)` for every `R` |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes (open head) | yes | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.7 | yes (open head) | yes | conclusion of joint (b) |
| 2.1 | SchemeAndStackFoundations §2.1 | yes | yes | |
| 2.1 | SchemeAndStackFoundations §2.27 | yes (this pull request) | yes | |
| 2.1 | NeronModelsAndSemistableAbelianVarieties §6.16 | yes (this pull request) | yes | a base is integral, regular, one-dimensional, of finite type over `ℤ` |
| 2.2 | SchemeAndStackFoundations §2.5 | yes | yes | `cohomology_filtered_colimits` |
| 2.2 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact` |
| 2.3 | SchemeAndStackFoundations §0.14 | yes | yes | |
| 2.3 | SchemeAndStackFoundations §0.31 | yes | yes | regular completion map of a G-ring |
| 2.3 | SchemeAndStackFoundations §1.15 | yes | yes | torsors |
| 2.3 | SchemeAndStackFoundations §2.3 | yes | yes | torsor classes and `H¹` |
| 2.3 | SchemeAndStackFoundations §2.11 | yes | yes | |
| 2.3 | SchemeAndStackFoundations §2.27 | yes (this pull request) | yes | |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §6.16 | yes (this pull request) | yes | applied to a window |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | (b): `H¹(F_q, H) = 1` for smooth connected `H`, not only affine |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes (open head) | yes | Check only |
| 3.1 | SchemeAndStackFoundations §2.1 | yes | yes | `higherDirectImage_iso_sheafify` |
| 3.1 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_cohomology_limits` |
| 3.2 | SchemeAndStackFoundations §2.1 | yes | yes | |
| 3.2 | SchemeAndStackFoundations §2.2 | yes | yes | `leray_spectral_sequence` with edge maps |
| 3.2 | SchemeAndStackFoundations §2.11 | yes | yes | |
| 3.2 | SchemeAndStackFoundations §2.26 | yes (this pull request) | yes | |
| 3.4 | AlgebraicModuliForArithmeticGeometry §7.2 | yes | yes | `universal_functions` |
| 3.4 | PurityForFlatCohomology §7.4 | yes | yes | regular local rings are factorial |
| 3.4 | SchemeAndStackFoundations §3.9 | yes (this pull request) | yes | |
| 3.5 | SchemeAndStackFoundations §2.15 | yes | yes | |
| 3.5 | JacobianChallenge §D.8 | yes | yes | Check only |
| 4.1 | SchemeAndStackFoundations §2.1 | yes | yes | |
| 4.1 | SchemeAndStackFoundations §2.15 | yes | yes | |
| 4.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | yes (open head) | yes | (a): proper flat, regular, projective, with a section |
| 4.2 | JacobianChallenge §D.8 | yes | yes | |
| 5.1 | TwistedBundlesAndHermitianPencils §4.2 | yes (open head) | yes | strong at `ℓ`; `T_ℓ = 0` implies strong |
| 5.1 | TwistedBundlesAndHermitianPencils §5.3 | yes (open head) | yes | (a), for every smooth projective `X₀`, connected or not |
| 5.1 | DeligneWeightsAndPurity §4.3 | yes | yes | weight `i`, componentwise |
| 5.1 | EtaleCohomologyFoundations §F.3 | yes | yes | proper finiteness |
| 5.1 | GaloisActionOnEtaleCohomology §2.7 | yes (this pull request) | yes | (a) with `μ_(ℓⁿ)` |
| 5.1 | MotivesAndAlgebraicCycles §7.28 | yes (this pull request) | yes | |
| 5.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | yes (open head) | yes | the model is a smooth projective surface over `𝔽_q` |
| 5.2 | TwistedBundlesAndHermitianPencils §4.2 | yes (open head) | yes | |
| NeronModelsAndSemistableAbelianVarieties §6.16 | SchemeAndStackFoundations §0.13 | yes | yes | `henselization_recognition` |
| NeronModelsAndSemistableAbelianVarieties §6.16 | SchemeAndStackFoundations §0.14 | yes | yes | |
| NeronModelsAndSemistableAbelianVarieties §6.16 | SchemeAndStackFoundations §0.15 | yes | yes | Néron–Popescu |
| NeronModelsAndSemistableAbelianVarieties §6.16 | SchemeAndStackFoundations §0.31 | yes | yes | |
| NeronModelsAndSemistableAbelianVarieties §6.16 | SchemeAndStackFoundations §2.2 | yes | yes | five-term sequence |
| NeronModelsAndSemistableAbelianVarieties §6.16 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_cohomology_limits` |
| NeronModelsAndSemistableAbelianVarieties §6.16 | SchemeAndStackFoundations §2.27 | yes (this pull request) | yes | |
| GaloisActionOnEtaleCohomology §2.7 | SchemeAndStackFoundations §2.5 | yes | yes | |
| GaloisActionOnEtaleCohomology §2.7 | SchemeAndStackFoundations §2.11 | yes | yes | |
| GaloisActionOnEtaleCohomology §2.7 | SchemeAndStackFoundations §3.6 | yes | used only in a remark | N03 |
| MotivesAndAlgebraicCycles §7.28 | SchemeAndStackFoundations §2.11 | yes | yes | Kummer sequence |
| MotivesAndAlgebraicCycles §7.28 | SchemeAndStackFoundations §2.15 | yes | yes | Hochschild–Serre |
| MotivesAndAlgebraicCycles §7.28 | EtaleCohomologyFoundations §F.3 | yes | yes | |

- Source locators checked against the text: 27. OAI26lib: the 15 locator lines, 50 cited declarations found in the cached files of commit 25d68c0 (for example `nis` and `sha_equiv_nis` in Nis.lean, `Pointed.low` in RelPic.lean, `finite_sha_primary` in Lift.lean, class `SurfaceBr`, the eleven arguments of `MinSha.functionBSD`). OAI26TCD Lemma 13.1 and Proposition 13.2, printed pp. 62–63. MilneADT I Remark 3.10 (p. 47), II Lemma 5.5 and (5.5.1) (pp. 201–202), III Proposition 9.2 (pp. 295–296), printed pages read from the running heads. Stacks 03Q9, 03QO, 0DV3, 09ZH, 09ZI. TAT66 Theorem 3.1 (p. 424) and the remark after it (p. 425), the scan having one cover page.
- Library declarations: 16 elaborated with `#check` at the pin (among them `AddCommGroup.primaryComponent : (G) → [AddCommGroup G] → ℕ → AddSubgroup G`, `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`, `Algebra.FormallySmooth.exists_kerProj_comp_eq_id`, `AlgebraicGeometry.Scheme.GmEtale`, `CategoryTheory.Functor.sheafHigherDirectImage`); 28 more of Tau Ceti located by declaration, namespace and file at the pin (for example `lerayEdge_one_injective` in Leray/Edge/Basic.lean, `isZero_rightDerived_sheafSections_localClosedPoint_succ` in Sites/Etale/StrictlyHenselian.lean, `LineBundleClass` in LineBundle/Class.lean, `TauCeti.StrictHenselization.isRegularLocalRing` in RegularLocalRing/StrictHenselization.lean). None missing.
- Cross-roadmap citations resolved: the 59 rows above, on main and at the open heads of DivisorClassesOnSurfacesOverFiniteFields (6ef3960) and TwistedBundlesAndHermitianPencils (2c3f882); DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a) read at its open head (integer `n ≠ 0`, infinite `k`), and the prose citations of ResolutionInPositiveCharacteristic §§8.1, 9.2, 9.3 resolve to headings at its open head.
- Automatic checks: all passed. Dependency check: `depcheck: 128 roadmaps, 613 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9b8bfb474af4`. `lake env lean` on the roadmap's `Suggested.lean`: exit 0, no output (no declaration, so no one-tactic probe and nothing to compare with `#check`). `lake env lean` on SchemeAndStackFoundations' `Suggested.lean`: exit 0, `sorry` warnings only.
- Downstream use: the minimal finiteness statement at `p` given Strong(p) and JR (5.2(c), the conclusion of DivisorClassesOnSurfacesOverFiniteFields §10.7(b)), 9 clauses: `p` prime → Mathlib; base `B` → 1.1, DivisorClassesOnSurfacesOverFiniteFields §10.4; `K`, places, `K_v` → 1.1(a),(b); abelian variety → Tau Ceti `AbelianVariety`; `A_K`, `res_v` → 1.2; `Ш[ℓ^∞]` finite → 1.2, `AddCommGroup.primaryComponent`; `∃ ℓ ≠ p` → 5.2(b); Strong(p) → Conventions, TwistedBundlesAndHermitianPencils §4.2; JR(K) → Conventions, 3.5(b). Not statable at the pins (`A_K` and the maps to `A_(K_v)`), as the docstring says.
- Downstream use: the `ℓ`-primary implication 4.2(a), 9 clauses: `B` → 1.1; `A` → Conventions (`GrpObj`, `IsCommMonObj`); `C` with a `K`-point → Tau Ceti `IsProjective`, Mathlib smooth and geometrically connected morphisms; `f` proper flat, `X` regular, generic fibre `C` → Mathlib, 1.1(a); `R(g)`, `R(f)` → 3.2, `sheafHigherDirectImage`, `GmEtale`; `a`, `b`, `b∘a = n` → maps of sheaves, 3.5(c); `(ℓ, n) = 1` → Mathlib; `H²(X, 𝔾_m)[ℓ^∞]` → `Sheaf.H`, `primaryComponent`; `Ш(A/K)[ℓ^∞]` → 1.2. Not statable (`A_K`), as the docstring says.
- Filed text: 10 sections compared (§§1–10 of board issue 41545, with its notation, class paragraph and seven additions); departures: none. §9(c) and §§3(a), 9(a) are carried given Strong(p) (and JR): the filed text writes statements "without" the classes the formal library takes and says that nothing in it asserts those classes, and the strong statement is the one class input of §9(c) that no cited theorem replaces. The filed addition to NeronModelsAndSemistableAbelianVarieties is stated at the generality its filed route names, with the filed case as 2.1(d). The filed MotivesAndAlgebraicCycles addition (ii) is 4.2 here, since its route is Layers 2–4. The filed model through (R₀) is recorded as the library's route; 5.2(a) takes the model from DivisorClassesOnSurfacesOverFiniteFields §5.1(a), and 5.3(v) says so.
- Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencils, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencilsPartIII, PurityForFlatCohomology, SchemeAndStackFoundations, TateShafarevichFiniteness. Shared objects and owners: Jacobian retracts, DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a) (a named hypothesis here); `Br ≅ Ш(J)`, DivisorClassesOnSurfacesOverFiniteFields §5.1(b) (here only the `ℓ`-primary embedding); the strong property and Tate in codimension one, TwistedBundlesAndHermitianPencils §§4.2, 5.3; finiteness of all of `Br` and of `Ш`, DivisorClassesOnSurfacesOverFiniteFields §§2.2, 5.2; the `ℓ`-adic Kummer sequence that the route of MotivesAndAlgebraicCycles §7.28 rederives is the SchemeAndStackFoundations section that TwistedBundlesAndHermitianPencils' pull request adds, which an addition to a roadmap on main cannot cite while that pull request is open. TateShafarevichFiniteness is over number fields: nothing shared. A search of the open roadmaps and main for "Jacobian witness", "minimal finiteness statement", "isomorphisms of strict localisations", "split low-degree" and "Frobenius fibre sequence" finds this pull request only.

Source independence: 11 passages compared with 5 sources (OAI26TCD Lemma 13.1 and Proposition 13.2 with its proof against 5.3; MilneADT Remark 3.10, Lemma 5.5, Proposition 9.2 against 2.1, 2.3(b) and §6.16; TAT66 Theorem 3.1 and its remark against 3.2 and 4.2; Stacks 03Q9 against 3.1(c); the docstrings and signatures of OAI26lib Spec.lean, SurfaceBr.lean and FiniteField.lean against 1.3, 2.3 and 5.1), none shared; largest share OAI26lib, 15 of 27 locators; contents compared with OAI26lib's TateShafarevich folder: independent (3.1 draws on Strict.lean and Surface.lean, Layer 2 on Nis.lean and PointSupport.lean, and the order is the one the *Needs* lines force: 2.1 → 1.2, 3.2 → 3.1, 3.4 → 3.1–3.3, 4.1 → 2.1–2.2, 4.2 → 3.4, 3.5, 4.1, 5.2 → 4.2, 5.1).

Research link: Layers 2–4 give the `ℓ`-primary, sheaf-level half of the Artin–Tate comparison of the Brauer group of a fibred surface with Ш of the Jacobian (Tate, Séminaire Bourbaki 306, 1966, Theorem 3.1); 5.2 is the input that OpenAI (2026), Proposition 13.2, and its formal library use for finiteness of Ш over global function fields. Rests on the README, TAT66 §3 and OAI26TCD §13.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and fit: headlines 4.2, 5.1, 5.2, the strong property and Jacobian witnesses are carried by OAI26lib FunctionFieldBSD and OAI26TCD §13.1, neither refereed. Field: arithmetic geometry. No source author matches the pull request's author. Fit: Birch–Swinnerton-Dyer over function fields (Tate, Séminaire Bourbaki 306, 1966).

## Not verifiable

- OAI26lib TateShafarevich/Approx.lean, Cont.lean and HenselCompare.lean, named in the remark of 2.1 on the library's own route: not among the texts available for this review, so those three file names were not checked.
- OAI26lib KummerCohomology/HOne.lean, Descent.lean and FinishSurfaceProof.lean, named in 5.1's locator: the files are present; their contents were not read against the one-line descriptions 5.1 gives.

## Source issues

- none

## For the human reviewers

- 5.1, 5.2 and the minimal statement are stated given Strong(p) (TwistedBundlesAndHermitianPencils §4.2) and JR; the filed §9(c) is written without a hypothesis, with the library's strong statement as a class input. The formal library closes both by its own terms (OAI26lib Assembly/BirchSwinnertonDyer.lean, `MinSha.functionBSD`); the roadmap does not claim that proof.
