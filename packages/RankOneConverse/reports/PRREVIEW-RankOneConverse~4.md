# Review of RankOneConverse (pull request #1805 at 279dc14)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: `Suggested.lean` no longer elaborates against the Mathlib and Tau Ceti revisions this branch pins, because the last commit moved the three declarations to a fundamental-discriminant predicate that the pinned character does not accept. The mathematics of the README, including the new opening overview, was checked again against Skinner's paper and the layers and no statement was found wrong. There are two small corrections and one format note, none blocking, and two questions for the human reviewers.

## R01 (P1) — `Suggested.lean` does not elaborate at the branch's pins: `fundamentalDiscriminantChar D hD` is given `hD : Int.IsFundamentalDiscr D`, and the pinned Tau Ceti expects `TauCeti.Multiquadratic.IsFundamentalDiscriminant D`

The Lean file is the roadmap's acceptance test, and at this head none of its three declarations type-checks, so nothing is tested. Elaborating `TauCetiRoadmap/RankOneConverse/Suggested.lean` with the branch's own `lake-manifest.json` (Tau Ceti `358314d`, toolchain v4.35.0-rc3) gives three errors and no declaration: "Application type mismatch: the argument `hD` has type `D.IsFundamentalDiscr` but is expected to have type `IsFundamentalDiscriminant D`", at lines 58, 74 and 89. At that revision `TauCeti/NumberTheory/Multiquadratic/FundamentalDiscriminant/Character.lean` line 34 reads `fundamentalDiscriminantChar (D : ℤ) (hD : IsFundamentalDiscriminant D)`. The head commit changed the binder to Mathlib's `Int.IsFundamentalDiscr`, which is what the character takes at the newer Tau Ceti revision that main pins (`2fd255d`, the same file, line 38), but the branch still carries the older `lake-manifest.json` and `lean-toolchain`: its merge base with main predates main's pin bump.

The smallest repair is to merge main into the branch, so that the manifest and toolchain are main's; the three signatures then match the character's argument as declared there. I could read that declaration at main's pin but could not elaborate the file against it, so the build has to be run after the merge. One sentence of the README moves with the same pin: in "From Tau Ceti", the two formal-group torsion lemmas are placed in `TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/Torsion.lean`, which exists at the branch's pin but not at main's, where `WeierstrassCurve.eq_zero_of_mem_kerReduction_of_nsmul_eq_zero` is in `.../FormalGroup/Point/Torsion/Free.lean`. The other seventeen library files that section and "From Mathlib" name exist at both revisions.

## C01 — The scope section describes MetaplecticAutomorphicForms as it no longer is

In "Scope and ownership" (line 458) the README says the final quadratic-twist deductions are those "which MetaplecticAutomorphicForms §8.85 and its list of downstream consumers leave to a consumer it calls RankZeroOneBSD", and adds that no roadmap of that name states them. MetaplecticAutomorphicForms on main does not contain the name RankZeroOneBSD at all; its list of downstream consumers (line 3423) says that RankOneConverse §4.1 consumes 8.85–8.87 and owns the final quadratic-twist deductions. A reader who follows the pointer finds the opposite of what is described. The ownership itself is right and now agreed on both sides: the sentence only needs to say that MetaplecticAutomorphicForms §§8.85–8.87 name §4.1 here as the owner of those deductions.

## C02 — The description's validation sentence is not true of this head

The description says "the targeted Lake build succeeds with `sorry` as the only warning". At this head it fails with the three errors of R01. Once main is merged and the build has been run again the sentence can stand; until then it should not be there. The description also does not say that the last commit moves the Lean statements from Tau Ceti's fundamental-discriminant predicate to Mathlib's `Int.IsFundamentalDiscr`, which a reader comparing with the earlier head needs: one clause after "fundamental-discriminant characters" would do ("with Mathlib's `Int.IsFundamentalDiscr` as the predicate").

## N01 — The overview says the roadmap follows a source

The second sentence of the overview reads "Following Skinner (2020), this roadmap proves converses". The layers are not arranged as the paper is (see the source-independence line), so the sentence undersells the text; "this roadmap proves the converses of Skinner (2020)" says what is meant without presenting the paper as the plan.

## Previous findings

- The previous review, of `9b5c88a`, had no finding; its predecessor's R01 (the lettering of Theorem B's hypotheses) stays repaired: §3.1 still reads "lettered (a)–(e) as in the source and cited elsewhere in this roadmap as B(a)–B(e)", and the letters match skinner-2020 lines 106–114 one for one.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 Irreducibility after restriction | U=(1 1;0 1) over 𝔽₅, char 2, S₃ in char 5 | U²=(1 2;0 1)≠1, fixed line (1,0); char 2: U²=1; transposition eigenvalues 1,−1, not unipotent | holds; Lemma 2.8.1 at skinner-2020 line 746, p.347 | none |
| 1.1 Rank-one localization condition | id on ℚ, zero map on ℚ, zero space, ℚ²→ℚ² | (dim, ker) = (1,0) passes; (1,ℚ) fails; (0,0) fails; (2,0) fails | definition determines its object; B(e) at line 113, p.331 | none |
| 1.2 Arithmetic rank one at every λ | d=1 rank 1; d=2 rank 2; map (x,y)↦(x,0) | 1/1=1, 2/2=1; second component 0 excluded only by eigenlogarithm | Lemma 2.2.2 at line 390, p.338; bsw-2026 Thm 1.1 line 113 p.3, Thm 2.3 line 206 p.5 | none |
| 1.3 Semilocal image | h²=0, h²=1; surjectivity | target 2+2=4; (h¹,ker)=(2,0),(3,1); image 2 both times, 2≠4 | Lemma 2.3.1 at line 402, p.338 | none |
| 1.4 Strict and one-sided kernels | diagonal image, axis image on e₁, on e₂ | finite intersection 1; 2; 0 — axis case never gives 1 | README's parity argument is correct and its own (source uses X±) | none |
| 2.1 One-sided specialization | n=2 with Ψ⁻¹ and with Ψ; S; Λ/(γ−a), a=1+p | weights (2,1),(−2,−3): two negative; swapped with Ψ; a⁻¹≠a as a²≠1 | source lines 628–639, 645–652 (pp.344–345); S={ℓ∣pND} line 632 | none |
| 2.2 Reverse divisibility | p=5: n₀=8, n₀=4; γ↦a⁻¹γ at γ=a | κ=16, 8∣16, n₀>6; n₀=4 fails; value 1 (γ↦aγ gives a²) | Prop 2.7.2 line 673; n₀>6 line 686; map line 697; wan-2020 Thm 1.2 lines 125–132 (p.385), proof line 4961 (p.480) | none |
| 2.3 Augmentation control | ℤ/p², ℚ_p/ℤ_p; cokernel ℤ/p | Tate-module dims 0, 1; corank unchanged by finite cokernel | (2.7.1) at line 729, p.347 | none |
| 2.4 Augmentation obstruction | Λ/(t²), Λ/(t−p), Λ/(p,t), Λ | coinvariant O-ranks 1, 0, 0, 1; char (t²)⊆(t), (t−p)⊄(t), (1), 0 | Prop 2.7.3 line 741, (2.7.2) line 735, p.347 | none |
| 3.1 Theorem B | d=1, d=2; factor orders (0,1),(1,0),(1,1); B(d) with (D,N)=1 | f/K order 1, A_f/K order 2 at d=2; sums 1,1,2 (last excluded); B(d) vacuous | hypotheses (a)–(e) and conclusion equal lines 104–116, p.331; §2.9 line 762, p.348 | none |
| 4.1 twist theorem and the two Lean theorems | level 11, k=2, S₀={11}: D=5, −4, 1; Δ with δ=5 | ε=i²·(−1)=+1; χ₅(11)=1, εD=5>0 admitted; χ₋₄(11)=−1 rejected; τ(2)=−24 → 24 | README and Lean statements agree; twisted sign ε·sgn δ | R01 (binder type) |
| 4.2 Auxiliary Heegner field | one ramified St⊗ξ; two inert; one inert; q St with q′ of type St⊗ξ inert | (+1)(−1)=−1; (−1)²(−1)=−1; +1; inert St⊗ξ also −1, so still −1 | matches (i)–(iv) at lines 874–890, pp.350–351; twist sign −w(f)=+1 | none |
| 4.3 Theorem A | d=1, d=2; conductor 2q both split | orders 1; 1+1=2; one odd St prime only: neither alternative | Theorem A lines 66–70, p.330; §3 line 848, p.350 | none |
| 4.4 Theorem A′ | a_q=−1, a_q=+1; one of the two primes equal to 2 | nonsplit ↔ w_q=+1 ↔ St⊗ξ; split ↔ St; fails second alternative | lines 78–83 (pp.330–331), dictionary lines 72–75 | none |
| 5.2 Odd residual-ramified prime | levels 1 and 2 | 1+1/12−1/4−1/3−1/2=0; 1+3/12−1/4−0−1=0 | source line 904, p.351 | none |
| 6.1 Derivative twist | w(f)=+1; ε(g)=−1; d=2 | twist sign (−1)/(+1)=−1; ε(g)δ<0 gives δ>0; ranks 0+2=2, Selmer dim 1 | lines 921–924, p.352 | none |
| 6.2 Theorem E | twist order 1, twist order 0; original order 2 | 1−1=0; 1−0=1 (wrong branch); 2+1=3≠1 | Theorem E lines 913–917, p.351 | none |
| Overview (new text) against §§3.1, 4.1, 4.3, 4.4, 5.3, 6.2 | each of its statements of B, A, A′, E, the twist theorem | same hypotheses and conclusions as the layers; signs ε(g)δ>0 value, <0 derivative | agrees | N01 (wording) |

- Source locators checked against the text: 24 (19 in skinner-2020, 3 in wan-2020, 2 in bsw-2026); printed page = file page + 328 for skinner-2020 and + 380 for wan-2020.
- Change since `9b5c88a` compared line by line: apart from the overview, the guide paragraph it replaces, the reordering of the scope and contract sections, and the two sentences on the fundamental-discriminant predicate, every line of the README is unchanged.
- Library declarations opened: 6 at the branch's pin (`fundamentalDiscriminantChar` line 34 of `.../FundamentalDiscriminant/Character.lean`; `IsFundamentalDiscriminant` line 68 of `.../FundamentalDiscriminant/Basic.lean`; `Int.IsFundamentalDiscr` line 41 of `Mathlib/NumberTheory/FundamentalDiscriminant.lean`, which includes D=1; `Newform.frickeSign` line 228 of `.../Newforms/Fricke.lean`; `analyticRank`; `frickeCompletedL_sub_eq`) and the same at main's pin; 18 cited library file paths tested at both, one missing at main's (R01).
- Cross-roadmap citations resolved on main: all 19 roadmaps the README names are on main; 51 cited sections or named targets opened there (among them AutomorphicCongruences §2.22, MetaplecticAutomorphicForms §§8.85–8.87, ModularIwasawaMainConjectures §5.4, EllipticCurveModularityPartII §6.0e, ArithmeticStatisticsPartVI's four named targets and §4.22, ArithmeticStatisticsPartI "Squarefree integers in residue classes", GrossZagierAndArithmeticHeights §§8.3, 8.17, 9.13, 9.16–9.22, HeegnerPointEulerSystems §§7.11–7.12, SelmerIwasawaCohomology §§2.12a, 2.24, 3.0, 3.16, 4.24, 4.26, 4.28, 4.29, ModularForms Layer 5); one description out of date (C01).
- Dependency check: `depcheck: 41 roadmaps, 346 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Nothing outside the roadmap folder is changed.
- Automatic checks: the text scanners report nothing; the targeted build fails (R01), confirmed by elaborating the file: three errors, no warning reached.
- Signatures: with the build failing, `#check @name` cannot be run at this head; the three statements differ from the head the previous review elaborated only in the type of `hD`, and each carries its binders explicitly (`[NeZero N]`, `hχ`, `hk`, `hε`, `hS₀`, `hN`).
- Padding: the definition has a real body; the two theorems are the two branches of the Bump–Friedberg–Hoffstein theorem and close by no single tactic; the eight headline theorems not stated are each named in the module docstring with the carrier they lack.
- Declared supplier gaps: the eleven are stated in the README under their suppliers with the same slugs; none asks for what a supplier on main already states.

Overlap check: read RankZeroOneBSDPartII, CMRankZeroConverse, HeegnerPointEulerSystems, AutomorphicCongruences, MetaplecticAutomorphicForms, ModularIwasawaMainConjectures; nothing shared (RankZeroOneBSDPartII imports §4.1 from here; MetaplecticAutomorphicForms names §4.1 here as owner of the final twist deductions; Wan's divisibility is AutomorphicCongruences §2.22 and the main-conjecture rank-zero converse ModularIwasawaMainConjectures §5.4, both cited here).

Source independence: 10 passages compared with 2 sources (9 with skinner-2020, 1 with wan-2020), none shared; largest share skinner-2020, 29 of 48 locators; contents compared with skinner-2020: independent (Layer 0 ↔ §2.8, Layer 1 ↔ §§2.2–2.3, Layer 2 ↔ §2.7, Layer 3 ↔ §2.9 is not the paper's order, §§2.4–2.6 have no layer, and §4.1 has no section there; B before A, C and E is forced by their *Needs:* lines). bfh-1990 could not be read.

Research link: the headline targets are Theorems A, A′, B, C and E of Skinner (2020), resting on Wan (2020), Bump–Friedberg–Hoffstein (1990) and Burungale–Skinner–Wan (2026); Skinner's introduction records their use in work on rank-one proportions of elliptic curves. Rests on skinner-2020 lines 60–160 and the README's references.

## Not verifiable

- bfh-1990 (Theorem (i)–(ii), pp.543–544, and §9): settled as uncertified, text not read; §4.1's sign and splitting conditions were checked only for internal consistency and against Skinner's use of the theorem (skinner-2020 lines 884–891, 921–924).
- Elaboration of `Suggested.lean` at main's pins: not run; the argument type of `fundamentalDiscriminantChar` there was read, not compiled against.
- skinner-urban-author, poonen-stoll and brooks-2015 locators: not in this round's sample and not reopened.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's reference for bfh-1990 links to a copy on wstein.org, the page of a person who is not one of the paper's authors (`TauCetiRoadmap/RankOneConverse/README.md`, References).
- **Licence.** bsw-2026 (arXiv:2603.20886v2, 2026) is an unpublished preprint; §1.2 rests the eigenlogarithm nonvanishing on its Theorems 1.1 and 2.3.
