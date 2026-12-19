# Review of FusionCategoriesOverArbitraryFields (pull request #7101 at 5e4f43e)
**Verdict:** needs changes

**Summary.** Changes are needed: one finding. Section 2.1 plans again the monoidal, linear and rigid structure of the additive Karoubi envelope and the extension of functors along it, which the pinned Tau Ceti already has and TemperleyLieb §§7.1 and 8.1 already own. All eight findings of the previous review are repaired, the three necessity headlines are now stated in `Suggested.lean`, and no mathematical statement was found false. There are four small corrections and three format notes, none blocking; one licence question is left for a human.

## R01 (P2) — 2.1 constructs the monoidal and rigid structure of the additive Karoubi envelope and its universal property, which Tau Ceti has and TemperleyLieb §§7.1 and 8.1 own

Section 2.1 (lines 146–149) says: "extend Hom spaces and take the additive Karoubi envelope. State its universal property … Construct monoidal and rigid structures", and its `*Needs:*` line names only "Mathlib scalar extension and idempotent completion". An implementer would build the envelope's structure a second time.

At the pin, `TauCeti/CategoryTheory/Monoidal/Envelope/Mat/Basic.lean` has `CategoryTheory.Mat_.instMonoidalCategory` and its `MonoidalPreadditive` instance, `TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/Basic.lean` has `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory` and `CategoryTheory.Idempotents.toKaroubiMonoidal`, and `Envelope/Karoubi/Rigid.lean` has `RigidCategory (Karoubi C)` for rigid `C`. TemperleyLieb §7.1 ("The envelope (reusable infrastructure)", on main) records these with the linear instances and proves `MonoidalLinear S (Karoubi (Mat_ C))`; its §8.1 proves that an additive strong monoidal functor to an idempotent-complete category with finite biproducts extends along `Mat_` and `Karoubi` as a strong monoidal, `S`-linear functor, with a recognition criterion for equivalences.

The smallest change: keep in 2.1 what is new here, namely the category with Hom spaces `K ⊗ₖ Hom(X, Y)`, its `K`-linear monoidal structure and duals, the restriction of scalars in the universal property, and the comparisons for towers of fields; for the envelope of that category cite `TemperleyLieb §§7.1 and 8.1` and the Tau Ceti instances above on the `*Needs:*` line and in the supplier contracts, instead of "Construct monoidal and rigid structures". The same applies to the Karoubi envelope used for the Deligne product in the third paragraph of 2.1.

## C01 — The negative-control Check of Layer 0 uses a ring that the README never defines

The third Check of Layer 0 (lines 85–87) speaks of "the infinite monomial-correspondence ring on `ℂˣ`" and of `b_(1,1,−1)`; neither the ring nor the indexing is defined, and the name is not in the literature. Add the definition: the ℤ-span, under convolution of finite correspondences on `ℂˣ`, of the indicator functions `b_(a,b,c)` of the curves `uᵃ = c·vᵇ` (`a, b ≥ 1` coprime, `c ∈ ℂˣ`), with transposition as duality and weight `b`. The values in the Check are right: `b_(1,2,1) ∗ b_(2,1,1) = 2·1` and `b_(2,1,1) ∗ b_(1,2,1) = 1 + b_(1,1,−1)`.

## C02 — 3.2 says "construct `D_Q^+` and `D_Q^-`" without saying what they are or which sign is which

Section 3.2 (lines 215–219) lists properties (`End(X) ≃ₖ Q`, `X² = (dimₖ Q)·1`, "the two associator classes" after algebraic closure) but no construction and no rule attaching a sign to an associator class; by 3.3 the properties determine the pair only up to swapping the signs. Say that `D_Q^+` becomes `Vec_{C₂}` and `D_Q^-` becomes the category with the nontrivial associator after algebraic closure ([EG], proof of Theorem 4.3, p. 15), and name the construction in a sentence: for instance degree zero `Vec_k`, degree one the `Q`-modules, with `X ⊗ X` defined through a chosen splitting `Q ⊗ₖ Q ≅ Mₙ(k)`, which is what "independence of splitting choices" seems to refer to.

## C03 — Two definitions of `Suggested.lean` are used by no statement

`PositiveBasis.coeff` (line 41) and `WeakBasedRingData.HasUnitWeights` (line 68) occur in no theorem or structure of the file (`mul_nonneg` is written with `basis.repr` directly), so they make no headline statable. Use `coeff` in `mul_nonneg`, or drop it; `HasUnitWeights` can stay as README prose until the comparison with the ordinary based-ring carrier is stated.

## C04 — `metadata.toml` lacks `core = true`

The folder's `metadata.toml` has only `topic = "math.QA"`. The roadmap is algebra, and the neighbouring roadmaps on main with the same topic (PivotalSpherical, ConcreteFusionCategories, FiniteTensorAndExactModuleCategories) carry `core = true` after the topic. Add the line.

## N01 — Several `*Needs:*` paragraphs hold remarks, and one mixes a layer and sections under one roadmap name

Remarks inside needs paragraphs: "Generalize their split-simple assumptions explicitly; …" (1.3), "stated as the algebraic input here" (4.2), "which consume ClassFieldTheory's Albert–Brauer–Hasse–Noether theorem" (4.3), "The general period–index theorem belongs to RealSurfacePeriodIndex, not this section" (4.1); move them to the prose above. In 2.2, "RepresentationTheory/SemisimpleAlgebras Layer 2, §§4.1–4.3, 6.2" should name the roadmap again before the sections (this roadmap has its own §§4.1–4.3); the repository's tools do read all of it as the supplier's today (I listed the edges they extract: none goes to this roadmap's Layer 4).

## N02 — Library items named in words where a declaration exists

"rigid linear Hom equivalences" (1.2) are `tensorLeftHomLinearEquiv` and `tensorRightHomLinearEquiv` of `TauCeti/CategoryTheory/Monoidal/Rigid/Preadditive.lean`; "Mathlib categorical duality" (1.1) is `CategoryTheory.RigidCategory` with `rightAdjointMate`. Name them.

## N03 — The module docstring of `Suggested.lean` describes the state of the work

"still need carriers" (line 16) and "an open supplier absent from this head" (lines 17–18) will be out of date after the merge. Say instead which carrier each unstated headline lacks, and that the ordinary based-ring carrier is BasedRingsAndFusionGradings §0.1.

## Verified sound

Earlier findings (previous review, at 20dcf4c):

- R01 (weight symmetry false for infinite bases): repaired. 0.2 now says "Prove `d_i = d_{iᵛ}` **for finite basis with a basis unit**"; `weight_dual` carries `[Finite ι]` and `B.IsUnital`; the infinite ring is a Check (C01).
- R02 (split unit missing in 1.3 and the Summary): repaired. "For a finite semisimple rigid category **with split simple unit**"; the Summary gives `dimₖ End(S) / dimₖ End(1)` otherwise; `Vec_ℂ` over ℝ is a Check.
- R03 (fourth-power headline absent): repaired. `rank_two_fourth_power`, `rank_two_number_field`, `rank_two_real` are stated.
- R04 (classification of `Vec^ω_G` cited from the wrong roadmap): repaired. 3.2 cites PivotalSpherical §8.1 and ConcreteFusionCategories §0.1.
- R05 (Deligne product over a general field unowned): repaired. 2.1 states the product over a perfect field here and cites FiniteTensorAndExactModuleCategories §0.1 for the argument only.
- R06 (two owners of positive bases): repaired. The ownership paragraph of 0.2 delimits §§0.1 and 0.3 of BasedRingsAndFusionGradings; `BasedRingData` is no longer declared here.
- R07 (period and index): repaired. 4.1 consumes RealSurfacePeriodIndex §0.12, which states that period and index have the same prime divisors; the addition to SemisimpleAlgebras is withdrawn.
- R08 (`m = 0` in 4.2): repaired. "period dividing two, exactly two for `m ≥ 1`".
- C01–C07 and N01–N02 of that review: all applied ([EG] journal data, Mathlib Schur declarations, marking, weak fusion rings for the forgetful comparison, needs of 2.2 and 4.3, locators of 1.2, `[Simple X]` dropped).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 positive basis, `τ` | unit a basis vector; unit a sum (matrix units) | `τ` = coefficient of 1; `τ(E_ij E_ji) = 1` | agrees with EGNO Def. 3.1.1 and (3.1) | none |
| 0.2 `weight_dual`, finite unital | `R_4`; triple products | `N_ij^k d_k = N_{j kᵛ}^{iᵛ} d_i`, three times: `r_k = r_i r_j`; `b_{iᵛ} b_i b_j ≥ d_{iᵛ} b_j ≠ 0`; `r_iᵗ` finite set ⇒ `r_i = 1` | true as stated | none |
| 0.2 infinite Check | curves `uᵃ = c vᵇ`; `(1,2,1)`, `(2,1,1)` | product `= gcd(b,a')·(g curves)`; unit coefficient `b` iff `j = iᵛ`; 2·1 and `1 + b_(1,1,−1)` | Check true; ring undefined | C01 |
| 0.2 tensor weights | `τ ⊗ τ` | `d_i e_j` | true | none |
| 1.1 `End(Xᵛ) ≃ End(X)ᵐᵒᵖ` | any object; ℍ; ℂ over ℝ | finrank 4 = 4; 2 = 2; infinite-dimensional junk 0 = 0 | true without simplicity | N02 |
| `isSplitObject_iff_simpleEndWeight_eq_one` | `End = k`, ℂ over ℝ | bijective ⇔ finrank 1; ℂ: not bijective, finrank 2 | true; `simp`, `exact?` do not close it | none |
| 1.2 unit multiplicity | split unit; `Vec_ℂ` over ℝ; ℂ-ℂ-bimodules over ℝ | `Hom(1, S⊗T) ≅ Hom(Sᵛ, T)`; `2/2 = 1` in both nonsplit cases | true | none |
| 1.3 weak Grothendieck ring | `C₃` over ℝ; `Vec_ℂ` over ℝ | weights 1, 2; normalized weight 1, unnormalized 2 fails | true with split unit | none |
| 2.1 scalar extension, product | `ℂ ⊗_ℝ ℂ`; [EG] §3.1 | `ℂ × ℂ`, external product not simple; Karoubian envelope as in source | true; envelope structure owned elsewhere | R01 |
| 2.2–2.3 splitting, decomposition | `C₃` rotation; ℍ | `2 = 1²·2`; `4 = 2²·1` | true | N01 |
| 3.1 `R_n` consequences | `n = 1, 4`; orbit of size 2 | `Z_iZ_j ∝ 1` forces `Z_j ≅ Z_iᵛ` for all pairs ⇒ orbit 1; `n = ℓ²`; `End ⊗ k̄ = M_ℓ` | true; agrees with [EG] proof of 4.3 | none |
| 3.2–3.3 `D_Q^±` | `Q = k`; `Q = ℍ`; forms via `H²(Γ, μ₂)` | `Br(k)[2] × {±}`; `R_n` has only the identity automorphism | true; sign rule not stated | C02 |
| 4.1 fourth power | period 1; ℍ; biquaternion | index 1, 2, 4; dimension 1, 4, 16 | true | N01 |
| 4.2 generic quaternions | `m = 0, 1, 2` | ℂ, period 1; values of monomials distinct mod `ℤ^(2m)`: `2^(2m) = 4ᵐ` classes | true | none |
| 4.3 number fields, ℝ | ℝ, ℍ; BorelRegulators §3.2 at `a = 2` | degree ≤ 2 ⇒ `n ∈ {1, 4}`; quaternion division algebra exists | true | none |
| `rank_two_fourth_power`, `rank_two_number_field`, `rank_two_real` | `n = 0`; `Vec_{C₂}`; `D_ℍ`; nonsplit unit | `n = 0` impossible (`X ⊗ X ≠ 0`); 1 = 4⁰, finrank 1; 4, finrank 4; nonsplit unit excluded by `h1` | match the Summary and 4.1, 4.3 | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | BasedRingsAndFusionGradings §§0.1, 0.3 | yes, at the head of its open pull request (the description names the dependency) | yes: finite `BasedRingData`; `DualPositiveRingData` with finite basis and one unit | |
| 1.1 | PivotalSpherical §§3.1–3.4 | yes, on main | yes, for split objects only, as the README says | |
| 2.1 | SemisimpleAlgebras Layer 2 (the roadmap nested in the RepresentationTheory family) | yes | yes (Wedderburn decomposition) | |
| 2.1 | FiniteTensorAndExactModuleCategories §0.1 | yes | the argument only; that roadmap assumes an algebraically closed field, and the README says so | |
| 2.2 | SemisimpleAlgebras Layer 2, §§4.1–4.3, 6.2 (the roadmap nested in the RepresentationTheory family) | yes | yes | form of the list: N01 |
| 3.1 | SemisimpleAlgebras §§4.1–4.4 (the roadmap nested in the RepresentationTheory family) | yes | yes | |
| 3.2 | SemisimpleAlgebras §§6.1–6.2 (the roadmap nested in the RepresentationTheory family) | yes | yes | |
| 3.2 | PivotalSpherical §8.1 | yes | yes: `VecTwisted`, cohomologous cocycles give equivalent categories | |
| 3.2, 3.3 | ConcreteFusionCategories §0.1 | yes | yes: "prove the converse classification" | |
| 3.3 | SemisimpleAlgebras §6.1 (the roadmap nested in the RepresentationTheory family) | yes | yes | |
| 4.1 | RealSurfacePeriodIndex §0.12 | yes, on main | yes: "per(α) divides ind(α), both have the same prime divisors", any field | |
| 4.1 | SemisimpleAlgebras §4.2 (the roadmap nested in the RepresentationTheory family) | yes | yes (degree squared is the dimension) | |
| 4.3 | SemisimpleAlgebras §6.4 (the roadmap nested in the RepresentationTheory family) | yes | yes (`Br(ℝ)`) | |
| 4.3 | BorelRegulators §§3.1–3.2 | yes, on main | yes: period = index over number fields; a central division algebra of dimension `a²` for every `a ≥ 1` | |
| 2.1 (not cited) | TemperleyLieb §§7.1, 8.1 | yes, on main | states the envelope structure 2.1 constructs | R01 |

- Source locators checked against the text: 12. [EG] (arXiv v2) §3.1 (EG line 144–160), Definition 4.1 (line 525–534), Proposition 4.2 p. 14 (line 539), Theorem 4.3(i)–(vi) and proof pp. 14–15 (line 560–603), Theorem 4.4 (line 591), the names `R_{p,r}`, `S_k`, `T_k`, `S_{a,b}` (§§4.2.2 onwards); [EGNO] §4.16 printed p. 88 (extraction line 4658–4694). [EGNO] Definitions 3.1.1, 3.1.3, §§1.8, 3.8 were read in the previous round and are unchanged.
- Library declarations opened at the pin: `CategoryTheory.isIso_iff_ne_zero` and the `DivisionRing (End X)` instance (`Mathlib/CategoryTheory/Preadditive/Schur.lean`); `TauCeti.IsFiniteSemisimpleCategory` (`TauCeti/CategoryTheory/Semisimple/Basic.lean`); `TauCeti.SimpleClasses`, `simpleMultiplicities`, `SplitK0`, `fusionCoeff`; `tensorLeftHomLinearEquiv` (`TauCeti/CategoryTheory/Monoidal/Rigid/Preadditive.lean`); the `Mat_` and `Karoubi` monoidal and rigid instances (`TauCeti/CategoryTheory/Monoidal/Envelope/`).
- Cross-roadmap citations resolved: 15 rows above; the edges the repository's tools extract from the needs lines were listed and agree with the text (no edge lost, none to a wrong roadmap).
- Dependency check: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: two `UNRESOLVED` lines, both for BasedRingsAndFusionGradings §§0.1 and 0.3 at README line 78 ("no roadmap has that name"); set aside below.
- Elaboration of `Suggested.lean`: `sorry` the only warning (six theorems). `#check @name` types of all 15 declarations compared with the README: every section binder present; nothing changed. One-tactic probe (`simp`, `exact?`) on `weight_dual`, `isSplitObject_iff_simpleEndWeight_eq_one`, `simpleEndWeight_rightDual`: none closes.
- The description's statement that the pull request changes only this folder is true of the pull request's present head, which restores `RepresentationTheory/SemisimpleAlgebras/README.md`; at the head reviewed here that file still differs from the base by 18 lines (wording left from the withdrawn §6.5 and one reference entry). Nothing in this folder differs between the two heads. The other sentences of the description agree with the head (six `sorry` targets, the dependency on BasedRingsAndFusionGradings, the two unresolved references, the withdrawn addition).
- Downstream use: fourth-power restriction ([EG] Theorem 4.3(iii), Summary), 7 clauses: perfect field, characteristic not two → Mathlib `PerfectField`, `NeZero (2 : k)`; finite semisimple → `TauCeti.IsFiniteSemisimpleCategory` with finite-dimensional Homs; rigid linear monoidal → Mathlib; split unit → `IsSplitObject`; two simple classes → `Simple`, `hrank`; `[X]² = n[1]` → biproduct isomorphism; `n = 4ᵐ`, `dim End(X) = n` → 3.1 and 4.1 with RealSurfacePeriodIndex §0.12. Stated in Lean as `rank_two_fourth_power`.
- Downstream use: classification of categorifications of `R_n` ([EG] Theorem 4.3(i)), 4 clauses: `Q` central division with period dividing two → SemisimpleAlgebras §6.1; `D_Q^±` → 3.2 (C02); uniqueness → 3.3; classification of `Vec^ω_{C₂}` over the closure → PivotalSpherical §8.1 and ConcreteFusionCategories §0.1. Not statable: `D_Q^±` and scalar extension have no carrier, as the module docstring says.

Overlap check: read BasedRingsAndFusionGradings, FusionArithmeticAndLifting, PivotalSpherical, BraidedFusionAndModularData, PresentationsOfMonoidalCategories, ConcreteFusionCategories, and TemperleyLieb; finite positive bases and ordinary based rings: owner BasedRingsAndFusionGradings §0.1 (cited); classification of `Vec^ω_G`: owner ConcreteFusionCategories §0.1 (cited); monoidal additive Karoubi envelope: owner TemperleyLieb §§7.1, 8.1 (not cited, R01); PresentationsOfMonoidalCategories excludes non-split simples and FusionArithmeticAndLifting extends scalars of split models only, nothing shared.

Source independence: 9 passages compared with 2 sources, none shared; largest share EG, 11 of 18 locators; contents compared with EG (§§2–4): independent, Layers 0–1 and 4 have no counterpart section and Layer 2 precedes the material of its §4.

Research link: the headline targets are Theorem 4.3 of Etingof–Gelaki (2012) on categorifications of the weak fusion rings `R_m`, summarised in Etingof–Gelaki–Nikshych–Ostrik (2015) §4.16; they belong to the theory of forms and descent of tensor categories. Rests on both texts as read.

Scope: mainstream mathematics — Etingof–Gelaki, Int. Math. Res. Not. 2012, no. 13, 3040–3063 (publisher's DOI record) carries every headline; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205, 2015 (DOI record; authors' final version read) defines weak based rings. No cited author matches the pull request's author.

## Not verifiable

- [CatLib] `FusionRing/PositiveBasis.lean`: the README gives no address for the repository; not opened, so the Lean structures were not compared with it.
- Brauer's theorem, Merkurjev's theorem and the class field theory input were read only as quoted in [EG] (Theorems 4.4, 4.5 and the proof of 4.3(v)), not in their primary sources.
- The published (journal) pagination of [EG] was not read; the page numbers 14–15 in the README are those of arXiv v2, which the reference entry names.

Automatic checks set aside as false positives: the lead that six declarations of the Lean file lost section binders (their elaborated types carry every binder of the section); the two unresolved-citation lines for BasedRingsAndFusionGradings §§0.1 and 0.3 (that roadmap is added by an open pull request, which the description names as the supplier that merges first, and both sections exist at its head).

## Source issues

- none

## For the human reviewers

- Licence: the References keep [CatLib] (C. Shen, `FusionRing/PositiveBasis.lean`) as a "historical interface reference", and `Suggested.lean` declares a structure named `PositiveBasis`. The repository and its licence were not located.
