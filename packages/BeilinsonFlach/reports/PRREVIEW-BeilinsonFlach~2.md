# Review of BeilinsonFlach (pull request #4458 at b1a7249)

**Verdict:** needs changes

**Summary.** Needs changes, for one ownership defect: §0.1 and the Mathlib/Tau Ceti contract plan the invariant-tensor module `TSym`, its multiplication and its comparison with `DividedPowerAlgebra` as "missing", while the pinned Tau Ceti already declares the invariant submodule and AbelianSchemesAndArithmeticModuliPartII Layer P0 on main owns the rest. Both findings of the previous review are repaired, and every formula, range, sign and hypothesis checked against KLZ15, KLZ17, LZ16 and LLZ14 agrees with the sources. There are three small corrections and two format notes, none blocking; the small-prime extensions that no published source proves are left to the human reviewers.

## R01 (P2) — The symmetric-tensor module of §0.1 is not missing: the pinned Tau Ceti declares it and AbelianSchemesAndArithmeticModuliPartII Layer P0 owns its product and divided-power comparison

An implementer following §0.1 would build `TSym`, its multiplication and the map from `DividedPowerAlgebra` a second time. The contract "From Mathlib and implemented Tau Ceti" says "Section 0.1 supplies the missing symmetric-tensor adapter" and "Construct TSym as the permutation-invariant submodule of the existing tensor power, compare its graded pieces with the existing `DividedPowerAlgebra`" (lines 662–668), and §0.1 (line 91) asks to "Construct the graded comparison `TSym^k M ≃ Γ^k(M)`".

At the pin, `TensorPower.symmetricTensors R M n` in `TauCeti/LinearAlgebra/TensorPower/Symmetric.lean` is exactly the submodule of `⨂[R]^n M` fixed by every permutation, with its membership criterion and the diagonal tensors; its module docstring already distinguishes it from Mathlib's quotient `Sym[R]^n M`. On main, AbelianSchemesAndArithmeticModuliPartII (earlier in the merge order) states: P0.1 the invariant submodule `TSymⁿ_R(M)` with functoriality; P0.3 the shuffle multiplication with `v^[m]v^[n]=binom(m+n,m)v^[m+n]` (the identity of this README's Check in §0.1); P0.5 the unital graded algebra map `DividedPowerAlgebra R M → ⊕TSymⁿ_R(M)`, an equivalence for free `M`; P0.6 the multigrading.

Smallest change: in §0.1 and the contract, cite `TensorPower.symmetricTensors` and AbelianSchemesAndArithmeticModuliPartII §§P0.1, P0.3, P0.5–P0.6 for the carrier, product and divided-power comparison, add them to the `*Needs:*` line, and keep as this roadmap's own targets only what they lack: the coproduct, the extension of the comparison from free to finite locally free modules and sheaves, the determinant pairing and the Clebsch–Gordan maps with their base change, Frobenius and connection compatibilities.

## C01 — ModularForms §8.0 is not a classical–adelic dictionary

§2.1 (line 214) derives the continuation and Euler-factor comparison of `L(f,g,χ,s)` from AutomorphicLFunctionsAndLocalFactors §§AL.3.5–AL.3.6 "using the classical–adelic dictionary of ModularForms §8.0". That section defines arithmetic modular forms as rules on elliptic curves with a `μ_N`-embedding and compares them with analytic forms; it has no adelization. The passage from a newform to its cuspidal automorphic representation, with the Hecke normalization that fixes the shift in `s`, is AutomorphicFormsOnReductiveGroups §7.2 ("The GL₂ adelization and its inverse") and §7.3 ("Hecke and diamond normalization for GL₂"). Cite those in the sentence and in the `*Needs:*` line of §2.1; ModularForms §8.0 stays for the q-expansion rationality.

## C02 — The undivided regulator identity of §2.2 can only bite at `j=k=k′`, and the text hedges whether it is a target

§2.2 (line 256) says of the undivided equality: "A proof obstruction may require revising this extension; identify it explicitly." A target that may be withdrawn leaves an implementer unable to tell whether it is owed. The locus is small and can be stated: for `p∤N_fN_g` the roots have complex absolute values `p^((k+1)/2)`, `p^((k′+1)/2)`, so `p^j=α_fα_g` or `α_fβ_g` forces `j=(k+k′+2)/2>min(k,k′)`, and `β_fα_g=p^(1+j)` or `β_fβ_g=p^(1+j)` forces `j=(k+k′)/2≤min(k,k′)`, that is `j=k=k′`. So `E(f,g,1+j)` vanishes in the geometric range only at `j=k=k′` with `β_fα_g` or `β_fβ_g` equal to `p^(1+k)` (for instance `g` the conjugate of `f`), which is exactly the set KLZ17 omits in the proof of Theorem 10.2.2.

The text would be definite if it stated the identity on that locus and dropped the sentence about revision. A route that the README already has, for ordinary `g`: Theorem 10.2.2 is proved on the dense set avoiding `j=k=k′` and then holds everywhere, so specializing it at such a point through Theorems 8.1.3(b) and 8.2.8 gives the undivided identity wherever the interpolation factor of 8.2.8 is regular; this uses §5.1, which needs only the divided formula.

## C03 — The docstring of `Suggested.lean` names carriers for §6.4 that the pin partly has

For §§6.3–6.4 the docstring says the statements "need the actual Galois representations and Selmer structures". For the elliptic curve of §6.4 the pinned Tau Ceti has the `m`-Selmer group (`selmerGroup` in `TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/Basic.lean`) and `L(E,s)` (`TauCeti/AlgebraicGeometry/EllipticCurve/LFunction.lean`). What is absent for KLZ17 Theorem 11.7.4 is the Artin-twisted `L(E₀,ρ,s)` continued to `s=1` and the `ρ`-isotypic part of the `p^∞`-Selmer group over the splitting field. Naming those two would make the reason checkable when the pins move.

## N01 — Some supplier citations still carry no section, and two `*Needs:*` lines repeat an item

"ModularCurvesPartII's level-change maps" (§3.1), "AutomorphicGaloisRepresentations' classical modular realizations" (§1.2), "KatoEulerSystems … its explicit reciprocity law" (§4.1), "integral Iwasawa coefficient algebra" (§3.3), "SelmerIwasawaCohomology's derived specialization and Poitou–Tate theorem" (§6.2; these are its §§3.10 and 2.19), "PadicMeasuresIwasawaAlgebras' characteristic ideals" (§6.2; its §4.6). §4.2 lists §2.1 twice and §7.2 lists PadicFamilies §4.9 twice.

## N02 — Two small points of wording

The Summary's Selmer statement omits `p∤N_fN_g`, the exclusion of equal weights and, at `p=3`, hypothesis (H.4a), all of which §§6.1 and 6.3 impose. In §0.2 the rigid syntomic theory with coefficients is introduced in KLZ15 §2.1, so "§§2.1–2.5" is the locator.

## Questions for the author

- §§3.1–3.2 and §5.1 state the family class and reciprocity for every prime, including 2, while KLZ17 Theorem 6.3.4 is stated for `p≥3` and §7.2 onwards for `p≥5`. Which step of KLZ17 §§6.1–6.3 uses `p` odd, and is its dyadic replacement a target of §3.1 or of §3.2? I could not locate the use of `p≥3` in the source, so I could not check that the displayed class of §3.2 is the right statement at `p=2`.

## Earlier findings

- R01 (complex `L(f,g,χ,s)` had no provider): repaired. §2.1 now reads "First construct the classical complex Rankin L-function … in the normalization of KLZ17 §2.7", with AutomorphicLFunctionsAndLocalFactors §§AL.3.5–AL.3.6, AL.3.15, which exist. One pointer inside the repair is wrong (C01).
- R02 (Kuga–Sato compactification credited to ModularCurves): repaired. "Use WeightsInEtaleCohomology §§5.2, 5.5 for the smooth projective Kuga–Sato compactifications and Scholl projector", with the comparison to the Lieberman projector made a target.
- C01 locators: repaired (§§2.2, 3.2, 5.1; Theorem 4.4.4; §§9.1–9.5; Definition 6.5.5). C02: repaired, the identity is displayed with exponent `k+k′` and recomputed below. C03: repaired ("For newforms f,g with p∤N"). C04: repaired (CohomologyComparisons §4.8 named as owner). C05: repaired (memoir cited by its own data). C06: repaired ("generator ξ … resulting nonzero scalar Ω"). C07: repaired in wording, but see R01 of this review. C08: repaired (pole-controlled slices are a target of §7.2). N01: repaired. N02: partly (N01 here).
- Both earlier questions are answered in §2.2 (`p=2,3` through KLZ15 Theorem 3.5.3; the undivided identity declared an extension), see C02.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 0.1 TSym, product, Γ comparison | a=b=1; pin; main | `v^[1]v^[1]=2v^[2]` = KLZ15 (3.1.1); `TensorPower.symmetricTensors` at pin; P0.1, P0.3, P0.5 on main | already owned | R01 |
| 0.1 Clebsch–Gordan | KLZ15 Def. 5.1.1 | target `TSym^k⊗TSym^k′⊗det^(−j)`, source weight `k+k′−2j`; same | agrees | none |
| 0.2 realizations | KLZ15 §§2.1, 3.2; suppliers | Lieberman: `H^(i+k)(E^k,ℚ(j+k))(ε_k)`; WeightsInEtaleCohomology §5.2 has `W_r`, `r≥1`, level `M≥3` | agrees | N02 |
| 0.3 fp-cohomology | P=1−aX, Q=1−bX | `P⋆Q=1−abX`; `PQ=1−(a+b)X+abX²`; KLZ15 Def. 2.5.1: `P∈1+Tℚ_p[T]`, Def. 2.5.3 uses ⋆ | agrees | none |
| 1.1 Eisenstein symbols | KLZ15 §§4.1–4.5, KLZ17 §3.1, §§4.1–4.3 | headings match subjects; `N≥4` in KLZ17 §3.1 | agrees | none |
| 1.2 degree, twist, square | k=k′=j=0; general | `H¹(…(1))` → CG twist −j → Gysin (+2,+1) = `H³(…(2−j))`; KLZ15 Def. 5.3.1 same; Prop. 5.4.1 needs `p∤N` | agrees | none |
| 2.1 classical L-function | good ℓ | Dirichlet factor `(1−χ²ε_fε_g(ℓ)ℓ^(r+r′−2−2s))⁻¹` cancels numerator `1−α₁α₂β₁β₂χ²ℓ^(−2s)`: degree-4 factor as stated | agrees | C01 |
| 2.2 regulator formula | (0,0,0); (2,1,1) | `(−1)^(k′−j+1)k′!·binomial(k,j)` = −1; −2; KLZ17 Thm 3.3.4 same; KLZ15 Thm 3.5.3 has no bound on p | agrees | none |
| 2.2 undivided identity | absolute values of roots | first two factors never vanish for `j≤min`; last two only at `j=k=k′` | locus `j=k=k′` | C02 |
| 3.1 Iwasawa classes | KLZ17 §§4–5 | three norm relations: Thms 5.3.1, 5.4.1, 5.5.1; moment comparison Thm 4.4.4 | agrees | none |
| 3.2 class, moments | KLZ17 Thms 6.3.4, 8.1.3(b) | `c` prime to `6mNp`; denominator `(−1)^j j!·binomial(k,j)binomial(k′,j)`; four p-factors; `c²−c^(2j−k−k′)ε⁻¹ε⁻¹` | agrees | question |
| 3.2 `Q_ℓ` identity | coefficients of X⁰…X⁴ | with `P_ℓ=∏(1−α_iβ_jX/ℓ)`: −1; `a_ℓb_ℓ`; `(ℓ+1)ℓ^(k+k′)ε−ℓ^kε_fb²−ℓ^(k′)ε_ga²`; `ℓ^(k+k′)εab`; `−ℓ^(1+2k+2k′)ε²` both sides | exponent `k+k′` holds | none |
| 3.3 smoothing | LLZ14 Lemma 6.8.9, Cor. 6.8.10 | conductor of `ε_fε_g` ∤ `mp^∞`; height-one primes not containing p; class in `H¹_Iw⊗ℚ` | agrees | none |
| 4.1 differentials, `I_a` | KLZ17 Thm 7.2.3 proof, §13 | twist `1+k+ε_N`, `d↦⟨d⁻¹⟩_N`; `I_a` image of modular forms, unit at arithmetic points | agrees | none |
| 4.2 Hida function | KLZ17 Thms 7.7.2, 2.7.4 | target `(I_a⊗̂Λ_g⊗̂Λ_Γ)⊗ℤ[μ_N]`; Thm 2.7.4 `p≥5`, range `r′≤s≤r−1` | agrees; p=2,3 are extensions | humans |
| 5.1 reciprocity | KLZ17 Thm 10.2.2 | `λ_N(a)⁻¹(−1)^(1+j)(c²−c^(−(k+k′−2j))ε⁻¹ε⁻¹)L_p(a,g,1+j)`; dense set omits `j=k=k′` | agrees | none |
| 6.1 hypotheses, core rank | rank T=4, c-eigenspaces 2+2 | `T^(∅)`: 3−2=1; `T^(f)`: 2−2=0; Hyp. 11.1.1 `p≥5`; (H.4a)/(H.4b) in EulerSystemsAndKolyvaginSystems §1.12 | agrees | none |
| 6.2 bounds | KLZ17 Thms 11.4.3, 11.6.4, 11.6.6 | H² factor a unit under NEZ; rank ≤ order of vanishing; length ≤ `v(L_p/Ω)`; ξ in Def. 11.6.3 | agrees | none |
| 6.3 critical range | (r,r′)=(2,1),(4,2),(3,3) | {0}; {1,2}; empty; Def. 11.7.1 `r′−1≤j≤r−2`; NEZ automatic for `r≠r′` | agrees | none |
| 6.4 elliptic–Artin | KLZ17 Thm 11.7.4 | (i)–(vi) all present, `p≥5`; weights (2,1), j=0; `E[p^∞]⊗ρ*≅T^∨(1)` | agrees | C03 |
| 7.1 Coleman class | LZ16 Def. 4.6.3, Thm 5.4.2, Thm 4.7.2 | noble = p-regular + non-critical; order `λ₁+λ₂`, `h≥⌊λ₁+λ₂⌋`; finite flat cover at weight one; p odd | agrees | none |
| 7.2 geometric L-function | LZ16 Def. 9.1.1, §9.3, Thm 9.3.2; t=0,1 | `k≥0`, `k′≥−1`, `(k+k′+1)/2≤j≤k`; poles along `{0,…,2t−2}`: empty; {0} | agrees | none |

Downstream use: three-variable reciprocity (§5.1; KLZ17 Theorem B), 7 clauses: Hida families → PadicFamilies §§0.17–0.18, 4.1–4.2, IntegralIwasawaTheory §9.0; class → §3.2; big logarithm → PadicFamilies §4.6; `η_a`, `ω_g`, `I_a` → §4.1; `λ_N` → §2.1; smoothing factor → §3.2; `L_p(a,g)` → §4.2.
Downstream use: Bloch–Kato vanishing (§6.3; KLZ17 Theorem 11.7.3), 7 clauses: newforms → ModularForms; `T` and filtration → PadicFamilies §§4.1–4.2, §6.1; Hyp. 11.1.1 with (H.4a), Hyp(BI) → §6.1, EulerSystemsAndKolyvaginSystems §1.12; critical τ → Conventions; `L(f,g,χ⁻¹,1+j)` → §2.1; `H¹_f` → SelmerIwasawaCohomology §4.9; duality → SelmerIwasawaCohomology, ArithmeticGaloisDuality.
Downstream use: elliptic curve with odd Artin twist (§6.4; KLZ17 Theorem 11.7.4), 6 clauses: `E₀` and Selmer → EllipticCurves, pinned `selmerGroup`; ρ and lattice → ArithmeticGaloisRepresentations; modularity → EllipticCurveModularity, SerreModularityByCompatibleSystems S7; big image → §6.4; `L(E₀,ρ,1)` → §2.1; transport to `T^∨(1)` → §6.4. Not statable at the pins: no continued `L(E₀,ρ,s)` (C03).

- Source locators checked against the text: about 50 (KLZ17 30, KLZ15 12, LZ16 7, LLZ14 2); none wrong; three source misprints.
- Library declarations opened at the pins: `TensorPower.symmetricTensors` (`TauCeti/LinearAlgebra/TensorPower/Symmetric.lean`), `SymmetricPower` (`Mathlib/LinearAlgebra/TensorPower/Symmetric.lean`), `DividedPowerAlgebra` (`Mathlib/RingTheory/DividedPowerAlgebra/Init.lean`), `TauCeti.ContCohomology.H1`, elliptic `selmerGroup`; Mathlib's Petersson file exists.
- Cross-roadmap citations resolved at this head: about 52 section ids in 21 roadmaps, all present; one cited for content it lacks (C01); CohomologyComparisons §6.2 does hold the small-Hasse canonical subgroups.
- Dependency check: `depcheck: 48 roadmaps, 231 edges, 0 problem(s)`; no upward or cyclic edge.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no error, no warning; it has one import and a docstring, so there was no declaration for the one-tactic probe or the signature comparison; no `set_option`, no sorried data.
- Headlines (§2.2, §5.1, §§6.3–6.4, §§7.1–7.2): none statable at the pins; each is named in the docstring.
- Changes outside the folder: only AutomorphicCongruences, EulerSystemsAndKolyvaginSystems and PadicFamilies, the pull request's own. Title and description agree with the head (new roadmap, four folders, no Lean declarations, small-prime extensions declared as targets).
- No second copy: main has no BeilinsonFlach folder.

Overlap check: read KatoEulerSystems, ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, AutomorphicCongruences, and by object AbelianSchemesAndArithmeticModuliPartII, AutomorphicPadicLFunctionsPartII, PadicFamilies; invariant tensors, shuffle product and divided-power comparison — AbelianSchemesAndArithmeticModuliPartII Layer P0 (R01); Siegel units — PadicFamilies §4.0.1 and KatoEulerSystems Layer 0 (cited); Greenberg descent — EulerSystemsAndKolyvaginSystems §§8.40–8.41 (cited); CM/Shapiro specialization — AutomorphicCongruences §2.15 (consumer); Kuga–Sato compactification — WeightsInEtaleCohomology §5.2 (cited); Eisenstein–Kronecker classes of AutomorphicPadicLFunctionsPartII are a different object from §1.1's Eisenstein symbols; finite-polynomial cohomology, Rankin–Eisenstein and Beilinson–Flach classes have no other owner on main or in the open pull requests searched.

Source independence: 17 passages compared with 4 sources, none shared beyond formulas and forced lists of hypotheses; largest share KLZ17, 47 of 91 source mentions; contents compared with KLZ17: independent (Layer 3 merges its §§4–6, 8.1 and 11.4, Layer 4 its §§7, 9 and 10.1, Layers 0 and 2 come from KLZ15, Layer 7 from LZ16; the order of Layers 2–6 is forced by the `*Needs:*` lines of §§5.1 and 6.2).

Research link: The headline targets are Theorems A and B and the Selmer bounds of Kings–Loeffler–Zerbes (2017), the regulator formula of Kings–Loeffler–Zerbes (2015) and the Coleman-family results of Loeffler–Zerbes (2016), building on Lei–Loeffler–Zerbes (2014); AutomorphicCongruences §§2.15–2.16, 2.20 consume them. Rests on the README and the sources read.

## Not verifiable

- MR04 (Mazur–Rubin, *Kolyvagin systems*), §5.3 and Appendix A: no legal copy was read; the hypotheses (H.0)–(H.6) were read only as EulerSystemsAndKolyvaginSystems §1.12 states them.
- The Kings, Bannai–Kings, Hida and Loeffler (image theorem) papers: cited only through KLZ15 and KLZ17; not read.
- LLZ14 in the Annals numbering: read as arXiv:1212.4056v2, whose Lemma 6.8.9 and Corollary 6.8.10 carry the numbers the README cites.
- The statements at `p=2` and `p=3` of §§3–5 and the undivided identity of §2.2 have no source to check against; only their consistency with the cited statements was checked.

## Source issues

- **Misprint** in KLZ17 at Remark 8.1.4, arXiv v6 p. 41: the source says the rewriting of Q_ℓ through the Euler factor P_ℓ has a term with ℓ to the power k+k′+2; it should be ℓ to the power k+k′, as Theorem 8.1.3(a) gives coefficient by coefficient; affects nothing.
- **Misprint** in KLZ17 at Remark 2.7.1, arXiv v6 p. 12: the source says the untwisted Rankin L-function of f and g equals the automorphic L-function twisted by χ; it should be the χ-twisted Rankin L-function on the left; affects nothing.
- **Misprint** in KLZ17 at §11.4, paragraph after the proof of Theorem 11.4.1, arXiv v6 p. 57: the source says the smoothing factor has the nebentypus values at c uninverted; it should be their inverses, as in Theorem 8.1.3(b); affects nothing.

## For the human reviewers

- Scope: the family and reciprocity targets at `p=2` and `p=3` (§§3.2, 4.1–4.2, 5.1), the Selmer theorems at `p=3` (§§6.1–6.4) and the undivided identity of §2.2 are stated beyond KLZ15/KLZ17, which assume `p≥5` from §7.2 on; no refereed source states them.
- Merge order: AutomorphicCongruences stands before BeilinsonFlach in the candidate order, while at this head its §§2.15–2.16 and 2.20 consume BeilinsonFlach; that edge belongs to the review of AutomorphicCongruences.
- Not tested: MR04 was not read (no legal copy found); nothing in this folder states a result on its authority alone.
