<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26716#issuecomment-7484019646 -->
Review (claude) of fe5345d

Verdict: accepted

**Source independence:** 23 passages compared with 4 sources (huneke-swanson, huneke-swanson-errata, temkin-2023-relative-log, stacks-algebra), none shared; largest share huneke-swanson, about 148 of 171 source mentions; contents compared with huneke-swanson: independent (four of nine layers assemble several chapters and appendices, and the order is forced by the dependency lines except for the position of Layer 7).

**Research link:** the valuative criterion, Rees valuations and the theorems of Ratliff, McAdam, Rees and Böger are the classical theory of Huneke–Swanson (2006); the README's scope names Temkin (2023), Illusie–Temkin (2014) and Ma–Schwede (2018) as work on normalized blow-ups and closures of ideals that builds on it. Rests on the README and those sources' entries in the manifest.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false or unsupported statement, no missing hypothesis and no unowned prerequisite. `Suggested.lean` elaborates at the pins with `sorry` as its only warning, states every headline theorem of the README, and none of its 18 theorems closes under the one-tactic probe. All 15 sampled targets agree with Huneke–Swanson and its errata at their locators, every cross-roadmap citation resolves, and every cited library declaration exists at the pins. There are two small corrections and two format notes, none blocking.

There are no findings.

## C01 — The route for Mori–Nagata cites §10.2 (d) without saying to which ring it is applied, and the ring one would guess is not yet known to be Krull

§10.2 (d) is stated for a Krull domain and its own height-one localizations. The route for (e) ends "…and (d) above" (the paragraph "Route for (e)", around line 1043), at a point where the ring under study is `R̄`, whose Krull property is what is being proved. A reader who applies (d) to `R̄` argues in a circle. The errata's proof (huneke-swanson-errata line 226) uses the exercise for the family `{T_Q ∩ K}`, `Q` a height-one prime of the normalization `T` of `R̂_red`, to get `R̄_p = ⋂ {T_Q ∩ K : Q ∩ R̄ ⊆ p}`.

The statement of (d) as written does suffice, and I checked how: apply (d) to each factor `Tᵢ` of `T` (Krull by (c)) with `W` the image of `R̄ ∖ p`; if `α ∈ K` lies in `W⁻¹T`, then `wα ∈ T ∩ K = R̄` for some `w ∈ W` by §10.1 (a), so `α ∈ R̄_p`. The smallest change is one clause in the route: "(d) applied to the factors of `T`, with `T ∩ K = R̄` (§10.1 (a)), gives `R̄_p = ⋂ (T_Q ∩ K)` over the height-one primes `Q` of `T` with `Q ∩ R̄ ⊆ p`".

## C02 — Two *Needs:* lines omit a section their route uses

In §7.5 the route for (d) uses that `I` is a reduction of `I + (r)` when `r ∈ Ī` (cited to HS Proposition 1.1.7, which is the base's §1.3 for the finitely generated ideal `I`), but the *Needs:* line (around line 601) lists only the base's §1.5. In §10.1 the route for (a) uses §5.2 ("§5.2 for `R̂ → R̂_red`", line 989), but the *Needs:* line (line 998) lists §§5.4, 5.5, 8.1. An implementer who reads the *Needs:* line as the build order is not told about these inputs. Add base §1.3 to the first and §5.2 to the second. Neither creates a cycle.

## N01 — "From Mathlib" does not list every Mathlib declaration the layers name

`MvPolynomial.ringKrullDim_of_isNoetherianRing_of_finite` (§8.3), `Ideal.exists_ideal_over_prime_of_isIntegral` (§§7.1, 10.1), `IsLocalRing.depth` and `Ideal.IsPrime.comap` (§10.1), `IsDiscreteValuationRing`, `GradedRing` and `IsLocalization` are named in *Needs:* lines but absent from the contract list. All exist at the pin; add them to the list.

## N02 — Wording of the route for §6.4 (a)

"A single nonzero term `bᵢrⁿ⁻ⁱ` must cancel `rⁿ`" (line 358) reads as if only one term were nonzero. What is used is that the graded piece of degree `n·deg r` is one-dimensional, so every nonzero `bᵢrⁿ⁻ⁱ` is a scalar multiple of `rⁿ`, and at least one is nonzero. Would "some term `bᵢrⁿ⁻ⁱ` is a nonzero scalar multiple of `rⁿ`" be acceptable?

## Verified sound

**Elaboration.** `lake env lean` on `packages/IntegralClosureOfIdealsAndReductionsPartII/Suggested.lean` at the pins: 18 warnings, all `declaration uses sorry`; no error, no `set_option`, no sorried data (14 definitions, all with real bodies). Imports: `import Mathlib` and `TauCeti.RingTheory.UniversallyCatenary`, which is used (`TauCeti.Excellence.IsUniversallyCatenary` in the TFAE).

**One-tactic probe.** On a copy of the file each of the 18 `sorry`s was replaced by `first | rfl | infer_instance | (simp; done) | (intros; simp_all; done) | exact?`: none closed. No declaration restates a definition, mirrors a Check or treats a boundary case. No padding.

**Signatures.** I compared each of the 32 elaborated types with its README statement; every theorem carries its hypotheses in its own signature (`[IsNoetherianRing R]`, `[IsLocalRing R]`, `hI`, `hR`), and no binder was lost. README generality equals Lean generality in all 18 theorems (for instance §12.2 (a) "no prime both minimal and maximal contains `I`" is `hI : ∀ P ∈ minimalPrimes R, P.IsMaximal → ¬ I ≤ P`; §12.5 (a) "with `n ≥ 1`" is `x : Fin (n + 1) → R`).

**Headline theorems (README summary) against `Suggested.lean`.** Valuative criterion, all rings / Noetherian / `v̄_I(r) ≥ c` (3 theorems); existence and uniqueness of Rees valuations, `v̄_I` through them and its rationality, asymptotic primes (5); Ratliff's two theorems and the dimension-formula TFAE (3); `ht I ≤ ℓ(I) ≤ dim R`, Burch, McAdam (3); Rees and Böger (2); also Mori–Nagata and Rees's finiteness characterization (2). All 18 are stated; the module docstring's claim that none is unstatable is correct.

**Names.** All 32 Lean names occur in the README. The backticked names the README attributes to others exist where cited: `IsReductionOf`, `IsMinimalReductionOf`, `fibreConeSubalgebra` in the base's `Suggested.lean`; `Ring.IsJapanese.of_complete_local`, `Ring.IsNagata.of_complete_local`, `exists_linear_normalization` in SchemeAndStackFoundations §§0.20, 0.7a. The six definitions repeated from the base have the same bodies as there (and `hilbertSamuelFunction`, `multiplicityCoefficient` as in DeformationAndDerivedPatchingAlgebra), in a different namespace.

**Library declarations opened at the pins** (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`, the revisions of `lake-manifest.json`). Mathlib: `LocalSubring.exists_le_valuationSubring`, `iInf_valuationSubring_superset` (`RingTheory/Valuation/LocalSubring.lean`; the statement is for the integral closure of `Subring.closure s`, as the README says); `IsDiscreteValuationRing.TFAE` (assumes `¬ IsField R`), `tfae_of_isNoetherianRing_of_isLocalRing_of_isDomain` (`RingTheory/DiscreteValuationRing/TFAE.lean`); `TensorProduct.toIntegralClosure_bijective_of_smooth` (`RingTheory/Smooth/IntegralClosure.lean`); `Algebra.Smooth.flat` (`RingTheory/Smooth/Flat.lean`); `Ideal.Filtration.Stable`, `Ideal.Filtration.submodule_fg_iff_stable` (hypothesis: every piece finitely generated), `Ideal.exists_pow_inf_eq_pow_smul`, `Ideal.iInf_pow_eq_bot_of_isLocalRing` (`RingTheory/Filtration.lean`); `Polynomial.isIntegral_iff_isIntegral_coeff`; `Algebra.finite_adjoin_of_finite_of_isIntegral`; `MvPolynomial.mem_ideal_span_monomial_image`; `convexHull_eq_union`; `Ideal.height_le_spanFinrank`, `Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown` (`RingTheory/Ideal/KrullsHeightTheorem.lean`); `Algebra.trdeg`; `Valuation.leIdeal`; `Matrix.det_vandermonde`, `Matrix.adjugate_mul`; `Submodule.eq_bot_of_le_smul_of_le_jacobson`; `exists_finite_inj_algHom_of_fg`; `reesAlgebra.fg`; `Submodule.spanFinrank`; `IsLocalRing.depth`; `Ideal.IsPrime.comap`; `Ideal.exists_ideal_over_prime_of_isIntegral`; `MvPolynomial.ringKrullDim_of_isNoetherianRing_of_finite`. Tau Ceti: `TauCeti.coeffSubalgebra`, `TauCeti.AlgebraicGeometry.submoduleBlowup.gradedRing`, `TauCeti.IsIntegralClosure.isNoetherianRing`, `TauCeti.ringKrullDim_eq_of_isIntegral_of_faithfulSMul`, `TauCeti.ringKrullDim_tensorProduct_field_of_finiteType`, `AdicCompletion.faithfullyFlat_of_isLocalRing`, `Ideal.isNoetherianRing_adicCompletion`, `TauCeti.Excellence.IsUniversallyCatenary` (a class containing Noetherianity, algebras in the universe of `R`) and `.isCatenary_of_finiteType`, `TauCeti.forall_isDomain_and_isIntegrallyClosed_iff_satisfiesSerreR_one_and_satisfiesSerreS_two`, `TauCeti.Ring.IsN1`, `TauCeti.Ring.IsJapanese`, `TauCeti.Ring.IsNagata`, `TauCeti.Ring.IsNagata.quotient`. All present, with the namespaces the README gives.

**Duplication by object.** Neither pinned library has a Krull domain, a Rees valuation, the asymptotic Samuel function, formal equidimensionality, the dimension formula for rings, the analytic spread or the integral closure of an ideal (searched by object; the only "dimension formula" hits are for modular forms). The dimension inequality is DeformationAndDerivedPatchingAlgebraPartII §K3.6's, which states the inequality only ("no catenarity hypothesis"); §8.1 (a) cites it and adds the equality. The height-one intersection theorem is LogicAndDefinabilityInNumberTheoryPartII §6.3's and is cited. On main, "Krull domain" occurs only as a hypothesis (AutomorphicCongruences), and no roadmap on main or open states Mori–Nagata, Rees valuations, the asymptotic Samuel function or Böger's theorem.

**Cross-roadmap citations resolved** (each opened as it is now). IntegralClosureOfIdealsAndReductions (open, new roadmap): Conventions, §§1.1–1.6, 2.1–2.3, 3.1–3.3, 4.1 exist with the cited content (§4.1 is for a finite module `M`; §2.2's Checks contain the `𝔽₂` and `𝔽₄` examples; §3.3's Check contains `εtⁿ`). On main: DeformationAndDerivedPatchingAlgebra §§3.11, 3.12 (scaling `e(Iʳ) = rᵈe(I)`, completion, flat local and finite local maps), 3.13 (superficial elements over an infinite residue field, `A(t)`, formally unmixed with "implication to equidimensionality", equality for Cohen–Macaulay modules); DeformationAndDerivedPatchingAlgebraPartII §K3.6 (both statements); SchemeAndStackFoundations §§0.7a, 0.16 (with *IsCatenary.test_nagata*), 0.17, 0.20 (the four named targets), 0.21 (*excellent_examples*, including complete Noetherian local rings), 4.13; AdicSpacesPartIII §R2.10 (*adic-local-flatness-criterion*, stated there without Noetherian hypotheses, with the two topological conditions the contract mentions); PadicLocalLanglandsForGL2Qp §0.5 (associativity formula); GroebnerGeometry §4.2 (extended Rees ring in Laurent polynomials, quotient by `t⁻¹`); LogicAndDefinabilityInNumberTheoryPartII §6.3; ClassicalAdicEtaleCohomology §5.3 (`V(T) = Localization.AtPrime (𝔪V[T])`, residue field `κ(T)`); TorsionCohomologyInfrastructure §0.7; LocalFieldsRamificationPartII, Conventions; AdicCoefficientsAndComparisonsPartII §4.2. No citation is broken, none points upward.

**Supplier order.** The dependency check prints `depcheck: 51 roadmaps, 253 edges, 0 problem(s)`: no UPWARD or CYCLE line. Every supplier except the base is on main; the base is an open pull request that adds a new roadmap folder. No gaps are declared and I found no dependency that should have been one.

Overlap check: read IntegralClosureOfIdealsAndReductions, DeformationAndDerivedPatchingAlgebra, DeformationAndDerivedPatchingAlgebraPartII, SchemeAndStackFoundations; the closure of an ideal, reductions, fibre cone and analytic spread are owned by IntegralClosureOfIdealsAndReductions and cited here; Hilbert–Samuel multiplicity, superficial elements for `m`-primary ideals and formally unmixed rings by DeformationAndDerivedPatchingAlgebra; the finite-type dimension inequality by DeformationAndDerivedPatchingAlgebraPartII; catenary, Japanese and Nagata rings by SchemeAndStackFoundations; nothing has two owners. The base's "Not treated" list (Rees's converse theorem, `ht I ≤ ℓ(I) ≤ dim R`, Rees valuations, the valuative criterion) is exactly what this roadmap owns. No other open pull request changes this roadmap and it drops no id.

**Sources, the seeded sample** (all read at the locator in the operator's text of Huneke–Swanson, with the errata).

| Target | Locators checked | Result |
|---|---|---|
| 5.1 | Definition 1.1.1; Remark 1.1.3 (2), (4)–(9); Remark 1.3.2 (2)–(4) (huneke-swanson lines 496–545, 729–740) | agree; "normal ideal" is the source's term |
| 5.2 | Proposition 1.1.4, Remark 1.3.2 (1), Proposition 1.1.5 (1) (lines 547–586) | agree |
| 5.4 | Proposition 1.5.2 (line 995: any ring integrally closed in its total ring of fractions, not necessarily Noetherian); Definition 2.1.14; Lipman §5 Remark (e); Temkin Lemma A.1.1 (temkin-2023-relative-log line 2885) | agree |
| 6.4 | Definitions 1.4.1, 1.4.3, 1.4.7; discussion before 1.4.2; Propositions 1.4.2, 1.4.6; Theorem 1.4.10; Theorem A.2.1; the example after 1.4.6 (lines 799–968) | agree |
| 6.6 | Proposition 5.2.5 (line 4670; Noetherian) | agrees |
| 7.2 | Proposition 6.8.1, Lemma 6.3.2 (lines 6223–6232) | agree |
| 7.3 | Propositions 6.8.2, 6.8.4, Theorem 6.8.3, Table (11) (lines 220–225, 6234–6282) | agree; the two corrections are justified (see Source issues) |
| 9.2 | Theorem 8.2.1 (Noetherian), Corollary 8.2.2 with the errata, Definitions 8.2.3, 8.3.1 (lines 7130–7149, 7190) | agree |
| 9.4 | Proposition 8.3.3, Example 8.3.4, Theorem 8.3.5 and Corollary 8.3.6 (marked in the text with their exchanged print numbers), Proposition 8.3.8 and the remark after it (lines 7215–7323) | agree |
| 10.2 | Definition 4.10.1, Propositions 4.10.2–4.10.4, Theorem 4.10.5, errata proof and Exercise 4.30 (lines 4146–4200; errata lines 164–261) | agree; see C01 |
| 11.4 | Stacks 0334 (Proposition 10.162.15), 03GH (Lemma 10.162.2: `R` Nagata, `S` reduced essentially of finite type) | agree |
| 12.1 | Definition 10.1.1, Remark 10.1.4, Lemma 10.1.5, Theorem 10.1.6 ("Let `R` be a ring"; errata: Noetherian not needed), Example 10.1.2 (lines 8580–8709) | agree |
| 12.2 | Lemma 10.2.1, Theorem 10.2.2, Proposition 10.2.3, Proposition 10.2.5 with the errata, Example 10.3.2 | agree; the correction to 10.2.2 (1) is justified |
| 13.2 | Theorem 11.3.1 (line 10320; proof attributed to Schaub) | agrees |
| 13.3 | Corollary 11.3.2 (line 10392) | agrees; `J ⊆ √I` is implicit in the source |

Beyond the sample I confirmed that each of the other Huneke–Swanson locators the README names (over ninety) exists in the text, and read the statements of 5.2.4, 5.4.1, 5.4.2, 5.4.5, 5.4.6, 5.4.7, 6.8.11, 6.8.12, 6.8.14, 6.9.1–6.9.3, 8.3.9, 8.4.3, 8.6.6, 9.2.2, 10.2.4, 10.3.5 and the passage after it, 10.4.3, B.3.2–B.3.4, B.4.5, B.4.6, B.5.1; Stacks 00P8, 00PH, 02IJ, 032Y, 0331; Lejeune-Jalabert–Teissier 0.2.1–0.2.4; Das–Roy Lemma 3.1; Lipman Definition (5.1). The author flagged no locator as unverified; the manifest records all 13 cited works.

**Adversarial table** (values computed in this review).

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| 5.1 colon Check | `I = (x², y²)`, `J = (x, y)` | `I : J`: `xy·x, xy·y ∈ I`, `x·y ∉ I`, so `(x, y)²`; `Ī : J = (x, y)² : (x, y) = (x, y)` | strict inclusion, as stated |
| 5.2 reduced ring | `k[x, ε]/(ε², εx)`, `I = (x²)` | `R_red = k[x]`, closure `(x²)`, preimage `(x², ε)` | holds |
| 5.4 (a) | `(xI)‾`, `I = (x², y²)`; cusp `k[t², t³]` | `(x²y)² = x³·xy²`, both factors in `xI`; `t⁶ = t⁴·t² ∈ (t²)²`, `t ∉ R` | holds; normality needed |
| 5.4 (b) | `J̄ = tR` in a local normal domain | `J = tJ′`, `(J′)‾ = R`, `1 ∈ √J′` | holds |
| 6.4 (b) | `(X⁴, XY², Y³)`; `(X³, XY, Y²)` | lower hull `(0,3),(1,2),(4,0)`, slopes `−1, −2/3`; `(3,1)`: `1 ≥ 2/3` in, `(2,1)`: `1 < 4/3` out; second ideal: `(2,0)` has `a + 2b = 2 < 3`, closed | holds |
| 6.4 (c) | `d = 1`, `d = 2` | hypothesis empty; `(Xⁿ)` normal | holds |
| 6.6 | `k[ε]/(ε²)`, `I = 0`; `(x², y²)` | `0·(ε) = 0 ≠ (ε)`; degree `2n + 2 ≥ 4` forces `a ≥ 2` or `b ≥ 2`, `I·R = I ≠ (x, y)²` | holds |
| 7.2 | `(x², y²)` | not integrally closed, so not `{v ≥ γ}` | holds |
| 7.3 (b), Lean | zero ring; field, `I = 0`, `r = 1` | `p = 1` makes all integral, no map to a domain; `id : k → k`, `1 ∉ 0` | iff holds |
| 7.3 (c), Lean | field, `I = 0`, `r = 1` | `V = k` Noetherian valuation ring refutes; with discrete valuation rings only the right side is vacuous | field case needed |
| 7.5 (e) | `k[ε]/(ε²)`, `I = 0`, `r = ε`; `c = 0` | `1·ε^m = 0` for `m ≥ 2`; `c = 0` in the minimal prime is excluded | holds |
| 7.6 criterion, Lean | `c = 0`; `I = ⊤`; `I = 0`, `c ≥ 1`; `(x²) ⊆ k[x]`, `r = x` | both sides true; both true (`⊤/(n+1) = ⊤`); both say `r` nilpotent; `⌊n/2⌋/n → 1/2 < 1`, `x ∉ (x²)` | iff holds |
| 8.1 (c) definition | `k ⊆ k[x, y]`, `Q = (x)`; `k[x] ⊆ k[x, x⁻¹]`, `Q = (x − 1)` | `1 + 1 = 0 + 2`; `1 + 0 = 1 + 0` | holds |
| 9.2 | `(x², y²) ⊆ (x, y)²` | `JI = (x, y)⁴ = I²`, `J ≠ I`: `r_J(I) = 1` | holds |
| 9.4 (b) Check | `k[X², X³]/(X⁵, X⁶)` | basis `1, X², X³, X⁴`; `I² = (X⁴)`, `I³ = 0`; `J ∩ mI = (X⁴)`, `mJ = (X⁵, X⁶, X⁷) = 0` | holds |
| 9.6, Lean | `I = 0`; `k[ε]/(ε²)`, `I = 0`; `I = R = k` | `0 ≤ 0 ≤ dim`; `ht ⊥ = 0 = ℓ = dim`; `ℓ = 1 > 0`, excluded by `I ≠ ⊤` | holds |
| 9.7 last Check | coprime quadratic forms `q₁, q₂` | map of pairs of quadrics (dim 6) to quartics (dim 5), kernel `(cq₂, −cq₁)` of dim 1: onto | reduction number 1 |
| 10.2 `IsKrullDomain` | field; rank-two valuation ring; `k[x₁, x₂, …]` | no height-one prime, premise vacuous, map onto; `R_P ⊋ R`; factorial, height-one primes `(f)` | true, false, true |
| 10.3 (d) | route without catenarity | `dim S/pS = dim S/q = dim S`; `dim R/p = dim S − dim S/mS = dim R` | holds without the source's extra hypothesis |
| 10.3 (e) converse | `k[x,y,z]_{(x,y,z)}/(yz, z² − x²z)` | ideal `= z·(y, z − x²)`; initial ideal `z·(y, z) = (yz, z²)`, one minimal prime `(z)`; degree 2: `6 − 2 = 4 = #{x², xy, y², xz}`; `R` has components of dimensions 2, 1 | converse fails, as stated |
| 11.4 | `ℤ[x]`, `I = (2x)`; `k[ε]/(ε²)` | principal in a normal domain, `k = 0`; `εtⁿ` integral, not finite | holds; reducedness needed |
| 12.1 `IsReesValuationSet` | `I = ⊤`; field, `I = 0`; `{v, v²}`; `k × k[x]`, `I = k × 0` | only `S = ∅`; `v ≤ 1` on a field is trivial so `S = ∅`, which fails at `n = 1`, `x = 1`; redundant; `{ord_x ∘ pr₂}`: `v(x) ≤ v(a) = 0` iff `x ∈ I`, irredundant | definition determines the rings up to equivalence |
| 12.1 (c), Lean | `S = ∅` against `T ≠ ∅` | `w_S = ∞`, all closures `R`, every member of `T` omissible | holds |
| 12.2 (a), Lean | field; `k × k`; `k × k[x]` | hypothesis forces `I = R`; same; `I = k × 0` allowed and has the set above | hypothesis needed and sufficient in these cases |
| 12.3 threshold, Lean | `p = 0`; `I = (x²)`, `p = 1`, `q = 2`; swapped | `0 ≤ …` and `a = 1`; `2 ≥ 2`; `1 ≥ 4` false | holds; exponents as stated |
| 12.4, Lean | `I = ⊤`; `(x) ⊆ k[x]`; `(x², xy)` | both sets empty; `{(x)}` both; `(Iⁿ)‾ = xⁿ(x, y)ⁿ`, primes `(x), (x, y)` | holds |
| 12.5 (a) colon, Lean | `n = 0`; `k × k`, `x = ((1,0), (0,1))`; unit ideal in general | trivial; `r₂ = 0` both sides; `1 = j′ + sxₙ`, `j′ ∈ Jᵐ`, gives `r ∈ (Jᵐ)‾` | holds, unit ideal included |
| 12.5 (a) heights, Lean | `m = 0`; `n = 0` | no associated prime; minimal primes, height 0 | holds |
| 12.5 (f) Check | `k[[x, y]]/(xy)`, `I = (x)` | `(xⁿ) ≅ k[[x]]`, `(xⁿ)/(xⁿ⁺¹) = k`; `gr = k[[y]][X]/(yX)`, both quotients of dimension 1 | holds |
| 12.6 (c), Lean | field; `k[ε]/(ε²)`, `I = 0`; `k[[x]]`, `I = 0`, `(x)` | `ℓ = 0 = dim`, `Ass = {m}`; same; `ℓ = 0 ≠ 1`, `Ass = {0}`; `ℓ = 1`, `Ass = {m}` | iff holds |
| 12.6 (c) Check | `k[[x,y,z]]/(xy, xz)`, `I = (x + y)` | `yⁿ + x` restricts to `yⁿ` on the plane and to `x ∉ (xⁿ)` on the line, so `ord_x` is not omissible; `ℓ = 1 < 2` | equidimensionality needed |
| 12.6 (d), Lean | Artinian `R`, proper `I` | `ℓ = 0 = dim`, `R/(Iⁿ)‾ ≠ 0` Artinian, `Ass = {m}` | holds |
| 12.9 | `(X³, XY, Y²)` | edges `a + b = 2`, `a + 2b = 3`; `X³Y²`: `9 ≥ 9`, `8 ≥ 6`, but `v₁ = 5 < 6` | holds |
| 13.1 (b) Check | `k[[x, y]]/(x², xy)` | `λ(R/mⁿ) = n + 1`, `e = 1`; `λ(R/y) = 2` | Cohen–Macaulay needed |
| 13.2, Lean | field; `k[ε]/(ε²)`, `I = 0`, `J = (ε)`; `k[[x,y,z]]/(xy, xz)`, `I = (y, z, x²)` | `I = J = 0`; lengths `2, 2`, `J ⊆ 0̄`; `e = 1 = 1` but image of `I` in `k[[x]]` is `(x²) ∌ x` | iff holds; equidimensionality needed |
| 13.3, Lean | `I = ⊤`; `k[ε]/(ε²)`; `(x², xy) ⊆ (x)` in `k[[x, y]]` | `ℓ = 1 ≠ ∞` excluded; both sides true; `I_P = J_P` at `P = (x)` but `Ī = x(x, y) ∌ x`, and `ht = 1 < 2 = ℓ` | iff holds; `ℓ = ht` needed |

Downstream use: valuative criterion (README "Downstream consumers", spaces of valuations), 4 clauses: ring `R`, ideal `I`, element `r` → Mathlib; `Ī` → `idealIntegralClosure` (base, Conventions and §1.1); "every ring map to a valuation ring" → Mathlib `ValuationRing`, in the universe of `R`, which §7.3 (b) says and justifies; equivalence → §7.3 (b), `mem_idealIntegralClosure_iff_forall_valuationRing`.

Downstream use: Rees valuations and `v̄_I = minᵢ vᵢ/vᵢ(I)` (same consumers), 6 clauses: Noetherian `R` → Mathlib; `I` in no minimal prime → `minimalPrimes`; valuations `R → ℤᵐ⁰` → Mathlib `Valuation`; the set → `IsReesValuationSet` (§12.1); existence and uniqueness → §§12.2 (a), 12.1 (c); `v̄_I` → `asymptoticSamuelFunction` (§7.6), the formula through its rational thresholds → §12.3, `IsReesValuationSet.div_le_asymptoticSamuelFunction_iff`.

Downstream use: Rees's multiplicity theorem (README summary), 5 clauses: Noetherian local `R` → Mathlib; formally equidimensional → `IsFormallyEquidimensional` (§10.3) on Mathlib's `AdicCompletion`; `m`-primary `I ⊆ J` → `hI`, `hJ`, `hIJ`; `e(I)` → `IsHilbertSamuelPolynomial` with `multiplicityCoefficient` (DeformationAndDerivedPatchingAlgebra §§3.11–3.12); equivalence → §13.2. The Lean file's own elaboration is the scratch statement for all three: each needed only the instance arguments the README names.

**Principles.** No route-specific shortcut (statements are at the generality of the sources or wider, with the degenerate cases corrected); the base is cited, not re-planned; supply is one-directional; no algorithm; no sorried data; no `set_option`; no machine path, pull-request number or process narrative in the four files.

**Copyright.** I put the README's routes and definitions beside the source at the 15 sampled locators and at these further passages: §5.1 (colon ideal) against Remark 1.3.2 (2); §6.4 (a) against the discussion before Proposition 1.4.2; §7.3 (a) against the proof of Proposition 6.8.2; §10.3 (d) and (e) against the proofs of Lemmas B.4.5 and B.4.6; §5.4 (b) against Temkin's proof of Lemma A.1.1; §12.1's definition against Definition 10.1.1; the docstrings of `IsKrullDomain` and `IsReesValuationSet`. Each follows the mathematical argument in the roadmap's own, shorter wording; the longest run of shared consecutive words I found is under ten (a formula's verbal frame). No table, figure or exercise list is taken over. Arrangement: Huneke–Swanson has about 148 of the README's 171 source mentions. Its chapters 1, 6, 8, 9, 11 are the main source of Layers 5, 7, 9, 11, 13 respectively, but the layers are not a run of its chapters: Layer 6 draws on §§1.4, 2.3, 5.2, 5.3 and Chapter 19; Layer 8 on Appendix B, §5.1 and §4.2; Layer 10 on §§4.7–4.10 and §B.4; Layer 12 on Chapter 10 with §§5.4, 9.3, B.5; Chapters 2, 3, 7 and 12–18 have no layer. The dependency lines force `5 < 6 < 7`, `6 < 8 < 9 < 11`, `8 < 10`, and `12`, `13` last; only the position of Layer 7 among 8–11 is free.

Source independence: 23 passages compared with 4 sources (huneke-swanson, huneke-swanson-errata, temkin-2023-relative-log, stacks-algebra), none shared; largest share huneke-swanson, about 148 of 171 source mentions; contents compared with huneke-swanson: independent (four of nine layers assemble several chapters and appendices, and the order is forced by the dependency lines except for the position of Layer 7).

Research link: the valuative criterion, Rees valuations and the theorems of Ratliff, McAdam, Rees and Böger are the classical theory of Huneke–Swanson (2006); the README's scope names Temkin (2023), Illusie–Temkin (2014) and Ma–Schwede (2018) as work on normalized blow-ups and closures of ideals that builds on it. Rests on the README and those sources' entries in the manifest.

## Not verifiable

- `flenner-manaresi` is recorded as uncertified (paywalled). The README cites it only under "Outside this roadmap", so no statement depends on it.
- I did not reread the full proofs behind three corrections the README makes to proofs in the source (the second paragraph of Theorem 8.6.6, the proof of Lemma B.4.7, the flatness step in the proof of Theorem B.5.2); I read the statements and checked that the README's replacement routes use only stated inputs. The stated results are unaffected.
- The public formalisation named in the base's README (google-deepmind `formal-papers`) was not opened; see the last section.

## Source issues

- **Error** in huneke-swanson at Theorem 6.8.3 (3), p. 140: the source says that in a Noetherian ring membership in the closure is tested by rank-one discrete valuation rings alone; it should include the residue fields `κ(P)` (a field has no such ring, so `1 ∈ 0̄` would follow); affects a stated result.
- **Error** in huneke-swanson at Proposition 6.8.4, p. 140 (and the last sentence of Proposition 6.8.2, p. 139): the source says the closure of an ideal of any Noetherian domain is cut out by discrete valuation rings; it should assume the domain is not a field; affects a stated result.
- **Error** in huneke-swanson at Proposition 5.2.4, p. 102: the source says the formula for the closure of the Rees algebra in its total ring of fractions holds for every ring; it should assume a domain (or reduced with finitely many minimal primes); for `k[ε]/(ε²)` and the zero ideal it fails; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.2.2 (1), p. 200: the source says every ideal of a Noetherian ring has Rees valuations; it should exclude ideals inside a prime that is both minimal and maximal (the zero ideal of a field has none); affects a stated result.
- **Error** in huneke-swanson at Corollary 10.2.4, p. 202: the source says for every ideal the associated primes of the closures of powers are the centres of the Rees valuations; it should assume the ideal lies in no minimal prime (zero ideal of a domain: `{0}` against a nonzero centre); affects a stated result.
- **Error** in huneke-swanson at Lemma B.4.6, p. 417: the source says a universally catenary local ring is equidimensional exactly when its associated graded ring is; only "ring equidimensional implies graded ring equidimensional" holds (plane with a tangent parabola: the graded ring has one minimal prime); affects a stated result.

## For the human reviewers

- Licence: `huneke-swanson` and `huneke-swanson-errata` are recorded as `operator-local` in `packages/IntegralClosureOfIdealsAndReductionsPartII/sources.toml`; the manifest's note says the authors' book-page address was not accepted and the operator's copy was read.
- Scope: about 148 of 171 source mentions in the README are to one monograph (huneke-swanson, Cambridge University Press 2006); the subject is refereed commutative algebra. Whether one dominant source is acceptable is yours to decide.
- Licence: the base roadmap's README records a public formalisation (google-deepmind `formal-papers`, Apache-2.0) containing a valuative criterion, minimal reductions and the Rees-algebra criterion for reductions, which §§7.3, 9.2, 9.4 here state. The Lean names here differ from the names quoted there; I did not open that repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fe5345dbda708ed7964bd18048a4515229105749", "job": "REV-PKG-IntegralClosureOfIdealsAndReductionsPartII", "model": "fable", "worker": "chris-x55"} -->
