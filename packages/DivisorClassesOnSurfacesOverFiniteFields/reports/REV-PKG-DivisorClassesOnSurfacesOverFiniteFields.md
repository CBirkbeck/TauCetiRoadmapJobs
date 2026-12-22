<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42846#issuecomment-7953510040 -->
Review (claude) of 4f3d689

Verdict: needs_changes

**Source independence:** 41 passages compared with 11 sources, none shared beyond statements of hypotheses (longest run 13 words); largest share OAI26TCD, 26 of the 114 citations by source key in the layers; contents compared with OAI26TCD (Parts I–III, §§2–14): independent, the README's layers run from the divisor predicates and the classical consequences to the joints, the reverse of the source's order.

**Research link:** Layers 1–5 state, given the surface case, the reductions of de Jong–Morrow (2019), Ambrosi (2018) and Kahn (2023), Milne's theorems on zeta values (1975, 1986, 1988) and the Kato–Trihan theorem (2003) in the Geisser–Suzuki normalization (2020); Layers 6–10 state the top of the OpenAI manuscript (2026). Rests on the README's sources, read.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps carried by the OpenAI mathematics collection) meets the published-mathematics test for §9.1 and Layer 10, carried only by OAI26TCD and its statement files (unrefereed). Field: arithmetic geometry. Layers 1–5 rest on refereed sources read here: J. Eur. Math. Soc. 21 (2019), Essent. Number Theory 2 (2023), Amer. J. Math. 108 (1986), J. Number Theory 208 (2020). No cited author is the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of §5.3 (b) takes the adelic description of `H⁰` and `H¹` of `Lie 𝒜` from SchemeAndStackFoundations §§2.6 and 3.3, and neither section states it

   An implementer of §5.3 (b) who opens the two cited sections finds nothing about adeles, and is left to supply the step on which the factor `q^χ(B, Lie 𝒜)` of the whole formula rests. The sentence is in the route of §5.3 (line 1013): "The measure of `Lie(𝒜)(𝔸_K)/Lie(𝒜)(K)` is `q^(−χ(B, Lie 𝒜))` times that of `Lie(𝒜)(𝒪_𝔸)`, by the adelic description of `H⁰` and `H¹` of `Lie 𝒜` on `B` (SchemeAndStackFoundations §§2.6 and 3.3)".

   How I know. SchemeAndStackFoundations on main has no occurrence of "adele", "adelic" or "repartition" anywhere. Its §2.6 (quasi-coherent cohomology) states `qcoh_higherDirectImages`, Serre vanishing and finiteness; its §3.3 states the degree of a vector bundle, its additivity, Riemann–Roch and Serre duality on curves. Neither says that `H⁰(B, E)` and `H¹(B, E)` are the kernel and the cokernel of `E(K) → E(𝔸_K)/E(𝒪_𝔸)`. FunctionFieldArithmetic on main does not state it either. The source of the step, GS20, Proposition 3.2 (GS20 lines 256–300), proves it from the excision and localization sequences for Zariski cohomology with support at the closed points, the vanishing of the higher cohomology of the local rings and of `K`, and approximation `E(K)/E(O_(B,v)) ≅ E(K_v)/E(Ô_v)`; Riemann–Roch enters only GS20's Proposition 3.1, which §5.3 does not use. The sequences with supports are SchemeAndStackFoundations §2.7 (`supports_localization_triangle`), which §5.3 does not cite.

   The smallest change. State the description in §5.3 (b) as the step it is, with what gives it: for the locally free sheaf `E = Lie 𝒜` on `B`, `H⁰(B, E)` and `H¹(B, E)` are the kernel and the cokernel of `E(K) → ⊕_v E(K_v)/E(Ô_v)` (GS20, Proposition 3.2 and its proof), from the localization sequence of cohomology with supports at the closed points (SchemeAndStackFoundations §2.7), the vanishing of higher quasi-coherent cohomology on the affine schemes `Spec O_(B,v)` and `Spec K` (SchemeAndStackFoundations §2.6) and `E(K)/E(O_(B,v)) ≅ E(K_v)/E(Ô_v)`. Replace "§§2.6 and 3.3" by "§§2.6 and 2.7" in that sentence, in the `*Needs:*` line of §5.3, in the Layer 5 Dependencies, in the Scope list and in the contract "From TauCetiRoadmap.SchemeAndStackFoundations" (where §3.3 has no other use). Tested on the Check of §5.3: for `E = O` on `ℙ¹`, the kernel of `K → 𝔸_K/𝒪_𝔸` is `𝔽_q` and the cokernel is `0`, so `χ = 1` and the measure is `q^(−1)`, the value the Check uses.

**Summary.** The package needs one change before it is accepted: the route of §5.3 (b) takes the adelic description of the cohomology of `Lie 𝒜` from two sections of SchemeAndStackFoundations that do not state it, and no other roadmap or pinned declaration states it either. Everything else I checked holds: the fifteen sampled targets agree with their sources at the locators given, the worked examples recompute, the statement-file layers agree with the two statement files, `Suggested.lean` elaborates with no message and rightly states nothing, and the filed text is carried without departure. There are five small corrections and two format notes, none blocking.

## C01 — The id `SchemeAndStackFoundations §2.26` is taken by several additions at once

Three open roadmap pull requests (7673, 7685 and 7710, the ones that add TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses and RankGapsOnThickCrossesPartII) each add a section §2.26 at the end of Layer 2 of SchemeAndStackFoundations, with other subjects (the first states the `ℓ`-adic Kummer sequence), and the board packages of those three roadmaps carry the same units. Main still ends Layer 2 at §2.25, so the id this package carries is the right one today. The second to merge renumbers its addition and its citations; until then the citations of §2.26 in §10.2 (line 1531) and in the Scope list (line 1945) would, at those heads, point at another statement. Nothing to change in the package now.

## C02 — Two `*Needs:*` lines cite the added sections by layer and title, while every other place cites their ids

The `*Needs:*` line of §5.2 reads "JacobianChallenge Layer E (its section on abelian varieties in Jacobians)" and that of §10.2 "SchemeAndStackFoundations Layer 2 (its section on universe invariance of sheaf cohomology)"; the routes, the Dependencies paragraphs, the Scope list and the contracts cite §E.8 and §2.26. A reader scheduling from the needs lines sees a whole layer where one section is used. Once the two units are in their suppliers, the two lines should read `JacobianChallenge §§E.3 and E.8` and `SchemeAndStackFoundations §§2.1 and 2.26`.

## C03 — The needs line of §5.1 omits two sections its route names

The route of §5.1 (b) is "the Leray spectral sequence of `π` for `𝔾_m`", which is SchemeAndStackFoundations §2.2 (`leray_spectral_sequence`); the needs line lists §2.1 (pullback and higher direct images) and §2.22. The route of §5.1 (a) uses that a regular scheme of finite type over a perfect field is smooth, which the contracts attribute to SchemeAndStackFoundations §4.13; §5.1 does not list it. Add §§2.2 and 4.13 to the needs line of §5.1 and to the Layer 5 Dependencies.

## C04 — "A base is good iff it is a base in the sense of the Conventions" (§10.4) does not say what is to be proved

In the comparison at the end of §10.4 (line 1655) both sides hold for every base of the statement file: the headline asserts that every base is good (OAI26CC, FunctionFieldBSD.lean, `∀ B : Curve, ∃ _ : B.Good`), and every base is a smooth projective geometrically connected curve over a finite field. The two facts meant are "every base is good" (a smooth connected scheme of dimension one over a field is integral and noetherian, its closed points have coheight one and finite residue fields) and "the bases are the curves `B` of the Conventions, with `K` the function field". Say those.

## C05 — The unit for JacobianChallenge cites the manuscript, which that roadmap's References lack

The unit `additions/abelian-variety-in-jacobian.md` cites "OpenAI, *The Tate conjecture for divisors in positive characteristic*, 2026, Proposition 13.2, proof, p. 62" (a locator this README gives in §5.2, so the citation is allowed), and Milne's *Jacobian Varieties*, which JacobianChallenge's References have. JacobianChallenge's References have no entry for the manuscript, and the Dependencies of its Layer E do not name SchemeAndStackFoundations §§2.6, 2.20 and 4.13, which the unit needs. A package carries units only, so the port adds the References entry and the Dependencies sentence (and for SchemeAndStackFoundations Layer 2 the sentence that §2.26 uses §§2.1, 2.2 and 2.5).

## N01 — A backticked name in the docstring of `Suggested.lean` is not a declaration

"the pins have gerbes on a site (`TauCeti.CategoryTheory` descent)" names a namespace. The declaration is `CategoryTheory.Pseudofunctor.IsGerbe` (TauCeti/CategoryTheory/Sites/Descent/IsGerbe.lean).

## N02 — Four Tau Ceti declarations in the contracts carry no file

`TauCeti.CoordTensor` and `TauCeti.CoordTensor.restrictLE` are in LinearAlgebra/CoordTensor/Basic.lean, `TauCeti.asymptoticSpectrum` in Algebra/Order/AsymptoticSpectrum/Spectrum.lean, `TauCeti.subsingleton_brauerGroup_of_finite` in Algebra/BrauerGroup/Trivial.lean; the other entries of "From Tau Ceti" give their files.

## Questions for the author

- §10.6, (R) ⇒ (R₀): StableReduction §4.1 proves the blow-up projective "in the sense of §2.5" of that roadmap, while (R₀) asks for a closed immersion into `X × Proj ℤ[x_i]` (§10.1). Which section passes from the one to the other for `X` projective over `k`? I read StableReduction §4.1 and the opening of its §2.5 and did not find the comparison; the route is marked as an outline, so I ask and do not require.
- WeilConjectures §7.12 on main states, for smooth proper surfaces over finite fields, the injection `Num(X_k̄) ⊗ ℚ_ℓ → H²(X_k̄, ℚ_ℓ(1))`. The route of §2.1 (b) proves the same injection in every dimension without citing it. Is the omission meant?

## Verified sound

**Elaboration.** `lake env lean packages/DivisorClassesOnSurfacesOverFiniteFields/Suggested.lean`, run from the content checkout: exit 0, no message of any kind; the file has no declaration and no `sorry`, `set_option`, `def` or `instance`. All eight imported modules exist at the pins. The one-tactic probe has nothing to try.

**Headline theorems (step 7).** From the Summary: (1) divisors and one-cycles given SurfaceTate(p) (§§3.3, 3.4); (2) one surface: Brauer group, pole order, Artin–Tate (§§2.1–2.3); (3) Birch and Swinnerton-Dyer given SurfaceTate(p) (§§5.2, 5.4); (4) SurfaceTate(p) from `(P′)_p` and J6–J8 (§9.1); and the statement-file headlines (§§10.3, 10.5, 10.8). The module docstring names each as not statable, with the carrier lacking. I checked the reasons at the pins:
- `AlgebraicGeometry.Scheme.GmEtale` and `muEtale` exist (TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean), with `powHomEtale`, `muToGmEtale_comp_powHomEtale` and the kernel fork, and no epimorphism or short exactness there;
- `AlgebraicGeometry.Scheme.kummerSequence` is a short complex of sheaves on `J.over S` (TauCeti/AlgebraicGeometry/Sites/Big/Kummer.lean);
- no declaration relates `TauCeti.AlgebraicGeometry.LineBundleClass` to `Sheaf.H` in degree one (search for `hilbert90` and for `LineBundleClass` beside `Sheaf.H`: nothing);
- TauCeti/AlgebraicGeometry/AbelianVariety has no dual abelian variety or Poincaré bundle; no root stack and no twisted bundle with a charge exists in Tau Ceti.
A scratch probe (12 lines) against the file's own imports showed one more thing: `Sheaf.H (Scheme.muEtale X (ℓ ^ n)) 2` does not elaborate there, for want of `HasSheafify X.smallEtaleTopology AddCommGrpCat`, so even the finite levels need a further instance or the lift of coefficients one universe up that the statement files use; `#check @ContinuousCohomology.tateShafarevich` gives a family `f : V → Type u_1` of fields over `K` and `A : TopRep ℤ (Field.absoluteGaloisGroup K)`, as §4.2 uses it. No statable headline is absent, and nothing is padding.

**Names at the pins (README and Lean file), each opened.** Mathlib: `CategoryTheory.Sheaf.H` (CategoryTheory/Sites/SheafCohomology/Basic.lean), `AlgebraicGeometry.Scheme.smallEtaleTopology` (AlgebraicGeometry/Sites/Etale.lean), `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean), `meromorphicOrderAt` (Analysis/Meromorphic/Order.lean), `MeasureTheory.Measure.addHaarMeasure` (MeasureTheory/Measure/Haar/Basic.lean), `AlgebraicGeometry.Scheme.ord` (AlgebraicGeometry/OrderOfVanishing/Basic.lean), `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff` (LinearAlgebra/Dual/Lemmas.lean), `AlgebraicGeometry.IsClosedImmersion`, `AlgebraicGeometry.Scheme.AffineEtale`, `CategoryTheory.IsGrothendieckAbelian`, `CategoryTheory.sheafCompose`, `AddCommGrpCat.uliftFunctor`, `ValuationSubring.decompositionSubgroup` and `inertiaSubgroup`. Tau Ceti: `TauCeti.AlgebraicGeometry.LineBundleClass`, `TauCeti.AlgebraicGeometry.AbelianVariety`, `TauCeti.IsFunctionField`, `TauCeti.Place`, `TauCeti.Place.degree`, `TauCeti.Place.Completion`, `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `TauCeti.asymptoticSpectrum`, `TauCeti.subsingleton_brauerGroup_of_finite`, `AlgebraicGeometry.Scheme.IdealSheafData.blowup` and `blowupToBase`, `AlgebraicGeometry.Scheme.preservesSheafification_smallEtaleTopology_addCommGrpCat_uliftFunctor`, `CategoryTheory.Sheaf.H.pullback`. All exist. The three `Comparator.*` names are the statement files' own, as the References say.

**Sources: the seeded sample (15 targets) and the author's flagged locators.** Read at the locator, in the cached texts:

| target | locator | what the text has there | agrees |
| --- | --- | --- | --- |
| 2.1 | MIL86, Prop. 0.3, p. 300; Remark 8.5, p. 347 | `T′(X, 1, ℓ)` for one `ℓ` gives it for all, with semisimplicity; proof completed in Remark 8.5 | yes |
| 2.1 | TAT66, Thm 5.2, p. 436 | equivalence of (i)–(iv), (iv) the multiplicity of `q` in `P_2` | yes |
| 2.1 | MOR19, Prop. 4.1 | (i) ⇔ (ii) ⇔ (iii) ⇔ (iv) for `X` geometrically connected | yes, and the README says "for `Y` geometrically connected" |
| 2.1 | OAI26TCD, §12.4, last paragraph, p. 61 | the count of the pole order | yes |
| 3.1 | MOR19, Thm 4.3, Lemma 4.2, Cor. 1.5; KAH23, Théorème 2, proof; OAI26TCD, Cor. 14.1, pp. 74–75 | threefold step, the member with multiplicity at most that of the threefold, the step `d + 1 → d ≥ 3` | yes |
| 3.3 | OAI26TCD, Main Theorem, p. 1; Cor. 14.1, pp. 74–75; CTS09, Remarques 2.2, 3, p. 5; GEI21, Cor. 5.4, pp. 21–22 | smooth proper, `ℚ_ℓ`, and `ℤ_ℓ` over finite fields; the exact sequence with finite `H¹(k, H¹)`; (1) ⇔ (2) ⇔ (3) | yes |
| 4.1 | none (definitions from suppliers) | — | — |
| 4.3 | OAI26TCD, §1.2, p. 2; GS20, §2 | `P_v` on inertia invariants with geometric Frobenius, all places | yes |
| 4.5 | OAI26TCD, (1.1), p. 2; GS20, Conj. 2.1, Prop. 4.4, Cor. 4.5 | the formula; `lim L/L*_Σ = c(A)·q^χ`; the `(1 − q^(1−s))^r` form with `Disc(h)/(log q)^r` | yes |
| 5.4 | OAI26TCD, Thm 1.2 and (1.1), p. 2 | as stated | yes |
| 7.1 | OAI26TCD, Defs 2.1–2.3, p. 8 | rank fraction, letters, the three conditions; "the codimension is the rank of `v ↦ (R_1v, …, R_Dv)`" | yes |
| 7.3 | OAI26TCD, Thm 2.7, p. 9; Lemma 2.12, p. 10; Thm 2.20, p. 15 | as stated; the source's Theorem 2.7 does not name the planar input in its statement, the README does | yes |
| 8.2 | OAI26TCD, Defs 3.5, 3.6, pp. 19–20 | cross, corner, frames, letters | yes |
| 8.3 | OAI26TCD, Defs 3.7–3.10, pp. 20–21 | roots, numerical class, finite étale monodromy, source bundles | yes |
| 8.5 | OAI26TCD, Thm 5.1, p. 25 | `h = q + 1`, `d ≥ qAR`, workspace `O(R^(2(q+1)))`, the two bounds | yes |
| 10.4, 10.8 | OAI26CC, FunctionFieldBSD.lean | `ResidueAction`, `Setup`, `LocalPolynomial`, `Continuation`, `Neron`, `LieBundle`, `VolumeData`, `Restrictions`, `Sha`, `formula`, the theorem | yes, clause by clause (nine conjuncts, nine clauses) |
| 10.6 | OAI26lib, Resolution/Statement.lean (`SupportedLogResolution`); FunctionFieldBSD/Resolution/Spec.lean (`Resolution.Available`) | (R) and (R₀) | yes |

FunctionFieldBSD.lean and the two Resolution files are not in the cached extraction of OAI26CC and OAI26lib (which hold TateDivisorsSurface.lean and Comparator.lean); I read them from the same commit of the authors' repository through the sources service, without changing the manifest. Further locators checked beside the sample: KAH23, Proposition 2, Lemme 3, Théorème 1 and the end of the proof of Proposition 2 (§3.2); MOR19, Theorem 1.4 and Corollary 1.5 with its proof (§3.5); GS20, Conjecture 2.2, Propositions 3.2, 4.1–4.3 (§5.3); MIL86, Lemma 9.1, p. 349, and Remark 8.7, p. 348; MIL75, Theorems 4.1, p. 525, and 6.1, p. 528; MILJV, Theorem 10.1, p. 198; OAI26TCD, Lemma 13.1 and Proposition 13.2, pp. 62–63. All agree. Every cited work has a manifest entry (16 entries).

**Adversarial table** (sampled targets, headlines, the target of R01, the additions).

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Frobenius and the twist | `μ_n(k̄)` under pullback along `Spec σ`; `ℙ¹` | pullback of `ζ` is `σ(ζ)`, so `σ ↦ (id × Spec σ)^*` is a left action and arithmetic Frobenius is `q` on `ℤ_ℓ(1)`; geometric Frobenius is `1` on `H²(ℙ¹, ℤ_ℓ(1))` and `q` untwisted | consistent with §1.1 Check and with `P_v` of §4.3 | none |
| 1.2 (c), first half | Enriques, `ℓ = 2` | torsion of `HZ` is `ℤ/2 = ⟨cl(ω)⟩`, `ω` over `k`, so in the `ℤ_2`-span | holds | none |
| 1.3 | `ℙ¹/𝔽_(q²)` over `𝔽_q` | `HQ = ℚ_ℓ²`, swap, fixed part `ℚ_ℓ(1, 1) = ℚ_ℓ·cl(O(1))` | holds | none |
| 2.1 (b) | `ℙ²`; `ℙ¹ × ℙ¹`; `E × E` ordinary; `ℙ²/𝔽_(q²)` over `𝔽_q` | multiplicity of `q`: 1, 2, 4 (eigenvalues `q, q, α², q, q, ᾱ²`, `α² ≠ q`), 1 (`1 − q²T² = (1 − qT)(1 + qT)`); `ρ`: 1, 2, `2 + 2`, 1 (while `ρ(Y_k̄) = 2`) | equal in each | none |
| 2.1 (b), semisimplicity | `(F − 1)²u = 0` | `⟨(F − 1)u, c′⟩ = ⟨Fu, Fc′⟩ − ⟨u, c′⟩ = 0` | `c = 0` | none |
| 2.3 | `ℙ²`; `E × E′`, traces `a ≠ b` | `1 = 1`; left `q^(−4)·q²·Res = q^(−4)·q²·q(a − b)² = (a − b)²/q`, with `Res(x² − ax + q, x² − bx + q) = ∏ (a − b)α_i`; right `#Br/q` | `#Br = (a − b)²` | none |
| 3.1 | hypotheses against MOR19, Thm 4.3 and Lemma 4.2; `ℙ³` | the README assumes surfaces over every finite extension of `k`, which the member over `k″` needs; plane class ↦ `(1, 1)` on a quadric | supported | none |
| 3.3 (b) | `𝔾_m` over `𝔽_q` | `E = ℤ_ℓ`, `P = 0`, `E/P = ℤ_ℓ = T_ℓ Br`, torsion-free and nonzero; first term `H¹(Γ, ℤ_ℓ) = ℤ_ℓ` infinite | the route needs properness; the statement holds | none |
| 3.3 (b), proper case | exact sequence | `E/P ≅ T_ℓ H²(X, 𝔾_m)` torsion-free; `HZ^Γ/M` torsion by (a); kernel finite | `E = P` | none |
| 3.3 (c) | quadric with swapped rulings | `F = [[0, 1], [1, 0]]`, eigenvalues `±1`, `F² = 1`; `(1, −1) ∉ ℚ_ℓ(1, 1)` | span must be over `k_2` | none |
| 3.4 | `ℙ² ⊔ ℙ¹` | `H² = ℚ_ℓ ⊕ ℚ_ℓ`, one-cycles give `ℚ_ℓ ⊕ 0` | pure dimension needed, and assumed | none |
| 3.5 (c) | conics `x² + y² − 2z²`, `x² + 2y² − 3z²` over `𝔽₅` | common points `y² = z²`, `x² = z²`: four; `O(E_i)|_Y` of degree 1 against 4 | ratio `1/4` | none |
| 4.3 | `E₀ ⊗ 𝔽_q(t)`; `q = 2`, trace 1 | `(1 − α)(1 − ᾱ) = N₀`, `(1 − α/q)(1 − ᾱ/q) = N₀/q`, `L(A, 1) = q/N₀² = 1/2`; `Σ_v q_v^(1/2 − s)` converges for `Re s > 3/2` | holds | none |
| 4.5 | `A = 0`; `E₀ ⊗ 𝔽_q(t)` | `1 = 1`; `q/N₀² = #Ш·q^1/N₀²`, so `#Ш = 1`; with `q^(−χ)`, `#Ш = q²` | sign of `χ` pinned | none |
| 5.3 (b) | `U = ℙ¹`; `U = 𝔸¹` with `ω₀` and with `tω₀`; `U = 𝔾_m` | `vol = q = 1·q·1`; `vol = N₀ = 1·q·(N₀/q)`; `tω₀`: `qN₀ = 4` against `2` for `q = 2`; `N₀²/q = q(N₀/q)²` for both forms | holds; against GS20, Props 4.2–4.3 | R01 (the citation of the `q^(−χ)` step) |
| 5.4 and the Summary | hypotheses of §§5.2, 5.3 | SurfaceTate(p) ⇒ `Br(Y)` finite ⇒ `Ш(J)` finite ⇒ `Ш(A)` finite ⇒ one primary part finite ⇒ BSD(A) | same hypotheses in Summary and layer | none |
| 6.1 | `#S = 2`; three points with the flattening rank | `a = ‖x − y‖`; values `2, 2, 1`, so `a, a, 0` | `(P′)_p` constrains `F` | none |
| 6.2 | unit square | `V₁ = 2`, `Φ = √2`, `Φ = 2^(√2/2) = 1.632… ≤ 2` | holds | none |
| 7.1 | `π₅, π₆ → π₈` on `κ^16`; `π_j ⊗ π_k` | `(3 + 2)/32`; `jk/256` | holds | none |
| 7.2 | `n = 27`, `H_t = 9ℤ/27` | `27 − 3 = 24` charged values of `ξ` | holds | none |
| 8.2 | `1 + xE₂₁ + xyE₁₂` on `Z₂` | mod `y`: `1 + xE₂₁`; mod `x`: `1`; `u₁₁ = E₁₂` seen only on the corner | holds | none |
| 9.1 (a) | `d = t^14`, `R < q·t^13`, `s < 2t²`; `q = 4`, `A = C = 1` | `qAR < q²A·t^13 ≤ t^14` for `t ≥ q²A`; `Cs/R < 2C·t^(−11) ≤ t^(−10)` for `t ≥ 2C`; `16·t^13 ≤ t^14` at `t = 16`; `log dim W = O(log t)` | J6 applies | none |
| 10.4 | `A = Spec K`; `(num, den) = (0, 1)`; variable change | formula `= 1`; `L = 0` violates `L(s) ≠ 0`; `P_v(q_v^(1−s))` of the file is `P_v(q_v^(−s))` of §4.3 | holds | C04 (wording) |
| 10.6 | `X` smooth, `a = O_X`; a curve | `I = O_X`, `f = id`, `E = ∅`, empty family with product `1`; normalisation finite and an isomorphism over `U` | holds | none |
| 10.7, 10.8 | clauses against the file | nine conjuncts of the conclusion, in the file's order, as (1)–(9) | same | none |
| addition §2.26 | degree 0 on a point with `G = ℤ` | `ℤ` against `ULift ℤ ≅ ℤ`; the zero map is no isomorphism | Check true and discriminating | none |
| addition §E.8 | `g = 1`; `E₁ × E₂`; the Koszul degrees | biduality; `h⁰ = Γ²/2 ≥ 5`, genus `1 + Γ²/2 ≥ 6 > 2`; terms `H^j(M(−jH))`, `1 ≤ j ≤ g − 1 < g`, vanish, and `H^g` does not, so restriction is bijective on `H⁰` and only injective on `H¹` | statement and route hold | C05 (list lines) |

**Supplier citations.** Every cited roadmap is on main except SpectralPointsOfPlacedTensors and ArithmeticTensorPricesPartII, read at the heads of the open pull requests that add them; both are earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | EtaleCohomologyFoundations §§0.9, F.3, F.4.2, F.4.4, F.4.5, F.4.6 | yes, main | yes | Kummer class, finiteness, limits, integral and rational finiteness, continuous action |
| 1.1 | SchemeAndStackFoundations §3.4 | yes, main | yes | Picard groups |
| 1.2 | MotivesAndAlgebraicCycles §§2.4, 2.7, 7.2 | yes, main | yes | `cycleClassFromChern`; étale realization; "Over a finite field, prove rational divisor Tate implies integral divisor Tate" |
| 1.2 | SchemeAndStackFoundations §§3.4, 5.1; PurityForFlatCohomology §7.4; EtaleCohomologyFoundations §§F.3, F.4.2, F.4.4, F.4.6 | yes, main | yes | `Pic = CH¹`; regular local rings factorial |
| 1.3 | MotivesAndAlgebraicCycles §7.2 | yes, main | yes | "finite-extension restriction/norm" in its API |
| 1.4 | EtaleCohomologyFoundations §0.11; MotivesAndAlgebraicCycles §2.7; FunctionFieldArithmetic §0.2 | yes, main | yes | trace normalized on `c₁(O(1))`; `exists_divisor_degree_eq_one` |
| 2.1 | MotivesAndAlgebraicCycles §§2.2, 2.7; AlgebraicModuliForArithmeticGeometryPartII §§1.2, 2.12; WeilConjectures §§1.4, 3.2 | yes, main | yes | Poincaré pairing; `Num` free of finite rank; §2.12 (b); determinant expression; integral `ℓ`-independent factors of modulus `q^(i/2)` |
| 2.2 | SchemeAndStackFoundations §§2.11, 2.15, 2.22; EtaleCohomologyFoundations §F.3 | yes, main | yes | Kummer (`fppf_kummer_sequence` included), Hochschild–Serre, `Br′` |
| 2.3 | MotivesAndAlgebraicCycles §0.4; SchemeAndStackFoundations §§2.11, 5.10; ReductiveGroupsPartII §RG2.3.7; AlgebraicModuliForArithmeticGeometryPartII §2.12; WeilConjectures §3.2 | yes, main | yes | `hodge_index`; Lang's theorem |
| 2.4 | CrystallineCohomology §§CR.4.7, CR.4.8; SchemeAndStackFoundations §§2.10, 2.11; PadicDifferentialEquationsAndRigidCohomology §RD.7.7; MotivesAndAlgebraicCycles §2.9 | yes, main | yes | logarithmic Hodge–Witt sheaves; Katz–Messing; (b), (c) of §2.9 |
| 3.1 | LefschetzPencilsAndVanishingCycles §§3.4, 3.5, 5.11; DeligneWeightsAndPurity §9.12; EtaleCohomologyFoundations §F.7; CrystallineCohomology §CR.3.5; PadicDifferentialEquationsAndRigidCohomology §RD.7.7; MotivesAndAlgebraicCycles §2.9 | yes, main | yes | pencils after Veronese; Frobenius polynomials of the fibres; `etaleWeakLefschetz`; crystalline weak Lefschetz |
| 3.2 | MotivesAndAlgebraicCycles §7.2; SchemeAndStackFoundations §§0.9, 3.5, 4.12, 4.13, 4.16, 4.19; EtaleCohomologyFoundations §§0.8, F.0.4, F.6, G.2; DeligneWeightsAndPurity §§7.12, 8.3, 9.6 | yes, main | yes | §0.8 has the finite locally free trace, "multiplication by rank" and the norm on Kummer classes; §9.6 has the Galois-equivariant form |
| 3.3 | EtaleCohomologyFoundations §§0.9, F.4.2, F.4.4, F.4.6; SchemeAndStackFoundations §§2.11, 2.15; DeligneWeightsAndPurity §7.15 | yes, main | yes | §7.15 (ii), proper smooth |
| 3.4 | DeligneWeightsAndPurity §9.6; EtaleCohomologyFoundations §F.0.4; MotivesAndAlgebraicCycles §2.7 | yes, main | yes | |
| 3.5 | MotivesAndAlgebraicCycles §2.9; CrystallineCohomology §§CR.3.2, CR.3.3, CR.3.4; EtaleCohomologyFoundations §F.7; SchemeAndStackFoundations §§0.12, 0.14, 0.15, 3.5, 4.13, 4.19, 5.1, 5.7 | yes, main | yes | (b′) of §2.9; `sectionNorm`; `bertini_smoothness`; `chow_blowup_formula` is in §5.7 |
| 4.1 | HeightsRationalPointsAndObstructions §1.0a; JacobianChallenge §§E.3, E.4; NeronModelsAndSemistableAbelianVarieties §§1.1, 1.9 | yes, main | yes | |
| 4.2 | SchemeAndStackFoundations §§0.14, 0.15, 0.31, 2.10, 2.15 | yes, main | yes | §0.31 for a `ℤ`-algebra of finite type |
| 4.3 | ArithmeticGaloisRepresentations §6.3; NeronModelsAndSemistableAbelianVarieties §5.6; InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3; EtaleCohomologyFoundations §F.4.5 | yes, main | yes | §6.3 "Local Euler factors": any nonarchimedean local field of residue characteristic `≠ ℓ`, geometric `Φ_v`, degree `≤ 2g` |
| 4.4 | HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10, 1.11; JacobianChallenge §E.3 | yes, main | yes | curve weights `[k(D):k]`; Poincaré comparison |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §§1.9, 1.11, 2.2; SchemeAndStackFoundations §2.6 | yes, main | yes | `ω_M` locally free of rank `g` |
| 5.1 | AdicCoefficientsAndComparisonsPartII §0.11; JacobianChallenge §D.8; SchemeAndStackFoundations §§2.1, 2.22 | yes, main | yes | C03: the route also uses §§2.2 and 4.13 |
| 5.2 | JacobianChallenge §E.3; JacobianChallenge §E.8 | §E.3 on main; §E.8 is this package's unit (Layer E ends at §E.7 on main) | yes | C02 |
| 5.2 | AbelianSchemesAndArithmeticModuli §§A6.3, A6.5 | yes, main | yes | over the original field, imperfect included |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §§1.11, 2.2, 2.3; ReductiveGroupsPartII §RG2.3.7 | yes, main | yes | Chevalley over a perfect field |
| 5.3 | SchemeAndStackFoundations §§2.6, 3.3 | yes, main | **no** | R01 |
| 6.1 | AsymptoticSpectra §§1.2, 3.1 | yes, main | yes | |
| 6.2 | ArithmeticTensorPrices §§8.5, 9.2, 9.3 | yes, main | yes | §9.2 (b), §9.3 (b), (c) |
| 6.3 | SpectralPointsOfPlacedTensors §§1.1, 1.2, 1.3 | yes, open head | yes | |
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes, open head | yes | short elements, dual tests, asymptotic order with `m ≥ 1`, the laws, (d) in characteristic 0 only |
| 8.1 | AlgebraicModuliForArithmeticGeometry §§4.1–4.3 | yes, main | yes | |
| 8.3 | SchemeAndStackFoundations §1.21 | yes, main | yes | |
| 9.1, 10.3 | ArithmeticTensorPrices §8.5 | yes, main | yes | |
| 10.2 | EtaleCohomologyFoundations §0.9; SchemeAndStackFoundations §2.1; SchemeAndStackFoundations §2.26 | §§0.9, 2.1 on main; §2.26 is this package's unit (Layer 2 ends at §2.25 on main) | yes | C01, C02 |
| 10.4, 10.5, 10.7 | NeronModelsAndSemistableAbelianVarieties §§1.1, 1.9, 2.2 | yes, main | yes | |
| 10.6 | SchemeAndStackFoundations §4.13; StableReduction §4.1 | yes, main | yes | see the first question |
| addition §E.8 | JacobianChallenge §§D.8, E.1–E.4; SchemeAndStackFoundations §§2.6, 2.20, 4.13 | yes, main | yes | cube and square, dual, biduality; Serre vanishing and duality; Bertini |
| addition §2.26 | SchemeAndStackFoundations §§2.1, 2.2, 2.5 | yes, main | yes | `Sheaf.H.pullback`; Čech spectral sequence; slice sites |

**The two additions.** Each belongs to its supplier and layer and is stated in the supplier's generality (any site with an essentially small dense subsite; any abelian variety over an infinite field). Each is in the form of the last unit of its layer (a `###` heading, prose, an inline needs line, `**Checks.**`), carries the next free id (§2.25 and §E.7 are the last on main) and no record line or gap. Neither is stated already: SchemeAndStackFoundations §2.9a and §2.10 define the lift of coefficients and the comparison with the pro-étale site but no comparison of `Sheaf.H` across universes, and NeronModelsAndSemistableAbelianVarieties §3.10 has the isogeny form (`JacobianIsogenyFactor`), not the closed immersion. §2.26 cites no source and derives its statement from §§2.1, 2.2, 2.5 in its route; §E.8 cites only locators this README gives.

**Duplication and ownership.** Searched by object on main and at the open heads: the Artin–Tate formula, the Kato–Trihan theorem, the variational Tate conjecture, the pole order against the Picard number, duality for logarithmic Hodge–Witt sheaves, `Ш` over a function field: no other owner. TwistedBundlesAndHermitianPencils (open) reaches the conclusion "Tate in codimension one" in its §5.3 and says in its Scope that the predicate `(C_ℚ)` is this roadmap's; RankGapsOnThickCrosses, RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic (open) define their own objects (boards, tilts, detectors, residue readings) and none defines crosses, letters, tests or simultaneous approximation in the manuscript's form, which RankTestsAndBlockApproximation mentions as "the manuscript's form" only. MotivesAndAlgebraicCycles §7.2 owns the Tate predicate and is cited, not restated.

Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, ArithmeticTensorPricesPartII, ArithmeticTensorPrices, LefschetzPencilsAndVanishingCycles (scope and the cited sections); the predicate `(C_ℚ)`: this roadmap (TwistedBundlesAndHermitianPencils says so); dual-test prices: ArithmeticTensorPricesPartII §8.4, cited by §6.3; geometric prices: ArithmeticTensorPrices §8.5, cited; Lefschetz pencils: cited; nothing shared without an owner.

**Supplier order.** Dependency check:

```
depcheck: 80 roadmaps, 312 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 55436c05a3b7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No upward citation, no cycle; every section has a needs line; no gap token and no "must provide" line anywhere in the package.

**Completeness and organisation.** 38 sections in 10 layers, each with a needs line and each layer with Examples and Dependencies. The layers are the roadmap's own: objects, one variety, reductions, function-field objects, the formula, then inputs, joints, the deduction and the statement-file forms; the source cited most (OAI26TCD) runs the other way, from rank tests through the geometry to the formula and the main theorem last. No process words, pull-request numbers, LaTeX delimiters or machine paths in the README, the Lean file, the units or the manifest. `metadata.toml` has `topic = "math.AG"` and `core = true`, which is right for algebraic geometry.

**Downstream use.**
- Downstream use: BSD(A) for every `A` over a global function field given SurfaceTate(p) (§5.4, the Summary's third headline), 7 clauses: `K`, places, completions → Conventions, Tau Ceti `TauCeti.IsFunctionField`, `TauCeti.Place`, `TauCeti.Place.Completion`; `A`, `A^∨`, `𝒜` → §4.1 (JacobianChallenge §E.3, NeronModelsAndSemistableAbelianVarieties §1.9); `Ш(A/K)` → §4.2 (Mathlib `ContinuousCohomology.tateShafarevich`); `L(A, s)` and its order → §4.3; `Reg` → §4.4; `c_v`, `χ(B, Lie 𝒜)` → §4.5; SurfaceTate(p) → §1.2. Every clause has a provider; the step of R01 is inside the proof, not a clause.
- Downstream use: divisor Tate in characteristic `p` given SurfaceTate(p) (§3.3), 4 clauses: `Pic X` → Tau Ceti `LineBundleClass`; `H²(X_(K^s), ℚ_ℓ(1))` with its Galois action → §1.1 and EtaleCohomologyFoundations §§F.4.2–F.4.6; the Kummer class → EtaleCohomologyFoundations §0.9; Tate in codimension one → MotivesAndAlgebraicCycles §7.2.
- Downstream use: the divisor headline of the statement file given a geometric price and J6–J8 for every `p` (§10.3 (c), the filed headline), 5 clauses: packages → §§10.1, 10.2; geometric price → ArithmeticTensorPrices §8.5; J6, J7, J8 → §§7.3, 8.4, 8.5; dimension at most one → §1.4; the integral form → §1.2 (c) with MotivesAndAlgebraicCycles §7.2.
- In Lean: none of the three is statable at the pins, as the docstring says and as checked above; the scratch probe is described under the headline theorems.

**Copyright.** Wording compared by longest common runs between the README (and the two units) and the texts of OAI26TCD, MOR19, GS20, MIL86, GEI21 and FunctionFieldBSD.lean, and by reading the passages of the tables above side by side. Outside titles in the References, the longest runs shared with OAI26TCD are 13 words (the list "a simple normal crossings boundary transverse to the branches, and a pole bound `D₀`" of Theorem 3.11, OAI26TCD line 1107) and 12 words (clause (i) of the same theorem, line 1113); with MOR19 the hypotheses of Theorem 1.4 (line 253). These are hypotheses of theorems that are being stated, not prose; proofs and remarks are in the README's own words, and the routes of §§3.2, 5.1 and of the unit §E.8 follow the ideas of their sources' proofs with other wording and with the suppliers' sections in place of the sources' references. No table, figure or list of examples is taken over; the Checks are the README's own (the rounding example uses `κ^16`, the source's `k^128`). `Suggested.lean` has no declaration, so nothing can agree with a public formalisation.

Source independence: 41 passages compared with 11 sources, none shared beyond statements of hypotheses (longest run 13 words); largest share OAI26TCD, 26 of the 114 citations by source key in the layers; contents compared with OAI26TCD (Parts I–III, §§2–14): independent, the README's layers run from the divisor predicates and the classical consequences to the joints, the reverse of the source's order.

Research link: Layers 1–5 state, given the surface case, the reductions of de Jong–Morrow (2019), Ambrosi (2018) and Kahn (2023), Milne's theorems on zeta values (1975, 1986, 1988) and the Kato–Trihan theorem (2003) in the Geisser–Suzuki normalization (2020); Layers 6–10 state the top of the OpenAI manuscript (2026). Rests on the README's sources, read.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps carried by the OpenAI mathematics collection) meets the published-mathematics test for §9.1 and Layer 10, carried only by OAI26TCD and its statement files (unrefereed). Field: arithmetic geometry. Layers 1–5 rest on refereed sources read here: J. Eur. Math. Soc. 21 (2019), Essent. Number Theory 2 (2023), Amer. J. Math. 108 (1986), J. Number Theory 208 (2020). No cited author is the pull request's author.

Filed text: 14 sections compared; departures: none. Board issue 40539, §§1–3 are §§10.1, 10.2, 10.4; §4 is §§6.1–6.3, with `(P′)_p`, `(P_L)` named inputs; §5 is §10.6; §§6–8 are §§7.1–7.3, 8.1–8.5, each a named input with the filed hypotheses (the error bound of §6 (a) is carried as the rank of `v ↦ (R_1v, …, R_Dv)`, the same number); §9 is §9.1 (b), with the lemma (★) as the unit for SchemeAndStackFoundations; §10 is §1.2; §11 is §10.3 (c), its integral half through the cited target of MotivesAndAlgebraicCycles §7.2; §§12, 13 are §§10.7 (a), (b) and 10.8, word for word in content; §14 is Layers 2, 3 and 5. The statuses are carried: nothing filed as given a named input is asserted, and nothing is made conditional on more than filed.

**Beyond the filed text.** The classical proofs behind the filed §14 (Layers 2, 3, 5 with their routes and Checks, including §§2.4 and 3.5), the function-field objects of Layer 4, the comparison at the end of §10.4, §10.5, §10.7 (c), the two units for suppliers, and the Downstream consumers list. I reviewed them with the rest; R01 is in this part.

## Not verifiable

- KT03 (Kato–Trihan): recorded as uncertified, not read. §5.3 (a) rests on its statement as GS20, Conjecture 2.2, and OAI26TCD, §1.1, report it; I checked those two.
- GAB83 (Gabber): recorded as waived, not read. §2.2 states the case used and cites MIL86, proof of Proposition 6.3, for its application; I did not open that proof.
- The files of OAI26lib behind §6.3 and §10.7 (TensorPrice/Basic.lean, SpectralPrices/Spec.lean, LFunctions/KatoTrihan.lean, TateShafarevich/Spec.lean) are outside the sample and were not opened; §6.3 was compared with ArithmeticTensorPricesPartII §8.4 instead, with which it agrees.
- MIL88, Proposition 6.4 and Remarks 6.5, 6.7 (§2.3) and MIL86, Theorem 1.14 and Proposition 1.15 (§2.4): locators outside the sample, not opened; the formula of §2.3 was checked on two examples and against OAI26TCD, p. 76.
- The proofs of the joints J6–J8, of `(P_L)` and of (R) are outside the roadmap and were not examined.

Automatic checks set aside as false positives: the lead that JacobianChallenge has no §E.8 (it is this package's unit), and the three `Comparator.*` names found nowhere in the pinned libraries (they are names of the statement files, cited as locators).

## Source issues

- **Gap** in MOR19 at Corollary 1.5, proof, pp. 8–9: the source places a smooth ample divisor in a pencil inside its own linear system and uses one exceptional divisor; it should assume or produce a pencil and allow one exceptional divisor for each component of the base locus; affects the proof.

## For the human reviewers

- Scope: the headline of §9.1 and all of Layer 10 are carried only by an unrefereed, machine-written manuscript and its Lean files (OAI26TCD, OAI26CC, OAI26lib); the `Scope:` line applies the maintainers' decision 1 to them.
- Licence: OAI26TCD, OAI26CC and OAI26lib are recorded as `author-page` under the repository's Apache-2.0 licence, whose copyright placeholder is not filled in (filed text, board issue 40539, licence field).
- Not tested: KT03 and GAB83 were not read (uncertified and waived); two results of Layers 2 and 5 rest on them through other sources' reports.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4f3d6897a90d619fa53853ed760cbc6fc5c6db20", "job": "REV-PKG-DivisorClassesOnSurfacesOverFiniteFields", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
