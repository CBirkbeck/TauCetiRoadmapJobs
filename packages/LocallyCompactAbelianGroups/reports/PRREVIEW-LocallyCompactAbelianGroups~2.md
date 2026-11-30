# Review of LocallyCompactAbelianGroups (pull request #3280 at 2eebc35)

**Verdict:** accepted

**Summary.** Accepted: the four findings of the previous review are repaired, and a recomputation of every theorem, Check and worked example of the README and of all 64 statements of `Suggested.lean` found no false statement, no missing hypothesis and no unowned prerequisite. There are four small corrections and two format notes, none blocking. Left to the human reviewers: Hewitt–Ross, the source with the most locators, and the other textbooks could not be read, so their locators, wording and arrangement were not tested.

## C01 — `annihilator_range_pow` holds by unfolding the definitions

The statement `(G^(n))^⊥ = Ĝ[n]` (`Suggested.lean`, line 520) uses no topology and no hypothesis on `G`: `χ` kills every `xⁿ` exactly when `χ(x)ⁿ = (χⁿ)(x) = 1` for every `x`. On a copy of the file, `ext χ` with `map_pow` reduces both directions to the pointwise formula `(χ ^ n) x = χ x ^ n`, which closes by induction with `simp` and `rfl`. As a target it asks an implementer for nothing. Mark it as a sanity check for `annihilator`, or leave it to §3.2 of the README and keep only `annihilator_torsion_pow`, which needs §1.6.

## C02 — The two limit statements of §1.7 are stated in Lean without their ranges

§1.7 (lines 720–731) says that each map is a closed embedding "whose range is the set of" compatible families, and that clause is what makes the group a projective limit. `isClosedEmbedding_pi_mk_of_directed` and `isClosedEmbedding_restrict_of_directed` (`Suggested.lean`, lines 299 and 308) state only the closed embedding, which a proper closed subgroup of the limit also satisfies. Add the range to each (the families `y` with `y j ↦ y i` whenever `K j ≤ K i`, and the families compatible under restriction), or say in the module docstring that the range clause is left to the README.

## C03 — Several steps the README asks to prove are one application of a declaration the pinned Tau Ceti already has, and none is cited

An implementer would prove them again. Opened at the pin:

- §0.2, "A connected locally compact group is compactly generated, by any compact neighbourhood of `1`": `Subgroup.closure_eq_top_of_mem_nhds_one` (`TauCeti/Topology/Algebra/Group/Connected.lean:153`).
- §§0.6 and 2.3, "`G ≃ₜ* ker q × P`" from a continuous homomorphic section: `ContinuousMulEquiv.kerProdOfRightInverse` (`TauCeti/Topology/Algebra/ContinuousMonoidHom/KerProdEquiv.lean:56`).
- §3.1's route, "an open subgroup … contains the identity component": `Subgroup.connectedComponentOfOne_le_of_isOpen` (`TauCeti/Topology/Algebra/Group/Connected.lean:125`).
- §4.1's route, "an integrable function vanishes outside a σ-compact open subgroup": `MeasureTheory.exists_openSubgroup_isSigmaCompact_forall_ae_eq_zero` (`TauCeti/MeasureTheory/Group/SigmaCompactSupport.lean:51`), in its almost-everywhere form, with `IsSigmaCompact.exists_openSubgroup` (`TauCeti/Topology/Algebra/Group/SigmaCompact.lean`).
- §2.5, step (5 ⇒ 2): for a commutative Lie group the exponential is an open homomorphism with discrete kernel whose range is the identity component (`isOpenMap_lieExp`, `range_lieExp`, `discreteTopology_ker_lieExpAddMonoidHom` in `TauCeti/Geometry/Lie/Exponential/CommutativeGroup/Basic.lean`), which with §0.5 gives the open subgroup `ℝ^m × 𝕋^n` without passing through (5 ⇒ 1 ⇒ 2).

Name them in the `*Needs:*` lines of those sections and under "From Tau Ceti".

## C04 — §§0.6, 1.1 and 1.5 carry no source locator

Their targets (the splitting of open divisible subgroups and the groups locally isomorphic to a vector group; the dual of a product; the compact–open and compact–discrete correspondences) cannot be checked against any text. Add one locator per section; the previous review's remark on this was repaired for §§0.4, 4.2 and 4.5 only.

## N01 — The proposed Tau Ceti name `IsElementary` (§2.6) is taken

The Conventions say the names are suggestions for Tau Ceti declarations. `TauCeti.IsElementary` exists at the pin (`TauCeti/GroupTheory/Elementary.lean:144`, Brauer's elementary finite groups). A distinct name, for instance `IsElementaryLCAGroup`, would avoid the collision.

## N02 — Five README names carry a namespace prefix that `Suggested.lean` does not declare

`AddSubgroup.exists_basis_of_isClosed` (line 367), `PontryaginDual.isClosedEmbedding_map_mk` (565), `PontryaginDual.isOpenQuotientMap_map_subtype` (604), `PontryaginDual.isSES_map` (684) and `PontryaginDual.annihilator_connectedComponentOfOne` (1123) are declared without the prefix, as the other fifty-odd names are written in the README. Use one form.

## Questions for the author

- Have the locators into Rudin (Thms 2.1.2, 2.1.4, 2.4.1), Deitmar–Echterhoff (Prop. 3.6.1, Thm 3.6.3, Cor. 4.2.5–4.2.6), Hewitt–Ross, Morris, Armacost, Moskowitz, Reiter–Stegeman and Weil been checked against the books since the description said they were written from memory? No legal copy was available to me.
- §2.2 says that Rudin, Ch. 2, and Deitmar–Echterhoff, Ch. 3–4, take the route through a discrete free cocompact subgroup and duality. I could not open either book to confirm it.

## Verified sound

Previous findings at this head: R01 repaired (§0.4 now defines no small subgroups and owns its permanence and the Lie-group case; the three Tau Ceti names it uses exist at the pin; the absent names are gone); R02 repaired (no `set_option`); R03 repaired (the three subgroup definitions have complete proofs, the file elaborates); R04 repaired (`exists_isElementary_quotient`, `IsWeilCompatible.dual`, `poisson_summation_lattice`, and the splittings in the generality `ℝ^n × 𝕋^I` and `ℝ^n × F`). C01–C06, C08, N01, N03, N04 repaired; C07 partly (C04 above); N02 mostly (N02 above).

| Target | Instance | Side A (computed) | Side B (computed) | Result |
|---|---|---|---|---|
| 0.1 proper ⇔ strict + compact kernel | `ℝ×𝕋→ℝ`; `ℝ²→ℝ`; `ℝ_d→ℝ` | proper; not proper; not proper | strict, ker `𝕋`; strict, ker `ℝ`; not strict | iff holds |
| 0.1 compact sets lift | `ℝ→ℝ/ℤ`, `C=ℝ/ℤ`; `ℚ≤ℝ`, `C=ℝ/ℚ` | `K=[0,1]`, image `ℝ/ℤ` | `K=[0,1]`, image `ℝ/ℚ` | true; closedness of `H` used only for equality with a given `C` |
| 0.2 open compactly generated subgroup | `ℚ_p`, `C=p^(−3)ℤ_p`; `ℚ` discrete | `U=p^(−3)ℤ_p` | finite `C` generates f.g. subgroup | true |
| 0.3 Weil's lemma | `1∈ℝ`; `i∈𝕋`; `a∈ℚ_p` | `ℤ↪ℝ` closed embedding | closure finite; closure `aℤ_p` compact | disjunction holds |
| 0.4 discrete quotient | `ℝ→𝕋`; `ℤ_p×ℝ` mod `0×ℤ` | NSS both | small subgroups both | iff holds; `V³∩D={1}` suffices |
| 0.4 Lie group route | `‖X‖<r`, `m=2^k` least with `r≤m‖X‖` | `‖mX‖<2r` | `mX=Y`, `‖Y‖<r` | contradiction valid; `k≥1` |
| 0.5 closed subgroups of `ℝ²` | `ℤ×ℝ`, `ℤ²`, diagonal, `ℤ×0` | `(a,b)=(1,1),(0,2),(1,0),(0,1)` | quotients `𝕋,𝕋²,ℝ,ℝ×𝕋`; `a+b+c=2` | true |
| 0.6 local isomorphism | `L=ℝ,D=ℤ`; `L=𝕋×ℤ/2,D=1×ℤ/2`; `L=D` | `(p,q)=(0,1)`; `(0,1)`; `(0,0)` | `(a,b,Δ)=(1,0,1)`; `(0,1,ℤ/2)`; `(0,0,L)` | `a+b=p+q` each |
| 0.6 local homomorphism extends | `φ₀(x/n)^n`, `E=ℝ→𝕋`; `𝕋→ℝ` log | well defined by convexity; values commute | no extension from `𝕋` | true; vector source needed |
| 0.7 discrete free cocompact | `ℝ^a×ℤ^b×K`; `𝕋` | `N=ℤ^(a+b)`; `N=1` | quotient `𝕋^a×K`; `𝕋` | true; rank `a+b` for every `N` |
| 1.2 bi-annihilator | `ℚ≤ℝ`; `⟨2⟩≤ℤ/6` | `(H^⊥)_⊥=ℝ`; `|H^⊥|=2` | closure `ℝ`; index 2 | true |
| 1.3 dual of quotient | `ℝ/ℤ`; `G/H`, `H` dense | `e^(2πikx)`; trivial | `γ_y`, `y∈2πℤ`; `H^⊥=1` | true without T2 or closedness |
| 1.4 restriction | `ℤ≤ℝ`; `2ℤ/4≤ℤ/4` | `γ_y↦e^(iy)` onto `𝕋` | 2 extensions `=|H^⊥|` | open surjection, kernel `H^⊥` |
| 1.5 compact ⇔ open | `p^aℤ_p≤ℚ_p`; `ℤ≤ℝ`; `ℚ≤ℝ` | both; neither; not closed | `p^(−a)ℤ_p` both; `2πℤ` neither; `1` compact | true; closedness needed |
| 1.6 exactness | `ℤ→ℝ→𝕋` (`2πn`, exp); `1→ℝ_d→ℝ` | dual `k↦k`, `y↦e^(2πiy)` | `ℝ→(ℝ_d)^` not onto | true; strictness of `g` needed |
| 1.6 `isStrictMap_map_iff` | `n↦e^(in)` | not strict | dual is the same map | iff holds |
| 1.7 projective limit | `ℤ_p`, `p^nℤ_p`; `ι=∅` | embeds in `∏ℤ/p^n` | `⨅∅=⊤=⊥`, `G=1`, product a point | true incl. empty index |
| 1.7 directed union | `ℚ_p=⋃p^(−n)ℤ_p`; `ι=∅` | dual `lim ℚ_p/p^nℤ_p` | `G=1` | true; no local compactness used |
| 1.8 metrizable ⇔ σ-compact dual | `ℝ_d`; `(ℤ/2)^I` | metrizable, not σ-compact | dual compact, not metrizable; dual uncountable | both iffs hold |
| 2.1 compact NSS | `ℤ_p`; `𝕋×ℤ/2`; trivial group | small subgroups; NSS; NSS | dual not f.g.; `ℤ×ℤ/2`; `n=0,F=⊥` | true |
| 2.2 principal structure | `ℝ^×`; `ℚ_p`; f.g. discrete | `(1,0,{±1})`; not c.g. | compact elements all of `ℚ_p`; `ℤ^b×F` | true |
| 2.3 projectivity, injectivity | `𝕋` along exp; `2ℤ→ℤ`; `ℝ_d→ℝ` | no lift; no extension; no section | `Hom(𝕋,ℝ)=0`; `n↦n/2`; `ℝ` connected | negative controls hold |
| 2.3 proper `ν` | `ℝ×𝕋→ℝ`; `ℚ_p^×`, `|·|_p` | ker `0×𝕋`; ker `ℤ_p^×` | compact elements the same | true |
| 2.4 `ℝ^a×G₁` | `ℂ^×`; `ℚ_p`; `ℝ_d` | `a=1,G₁=𝕋`; `a=0`; `a=0` | `G₀/` compact part `≅ℝ`; `1`; `1` | `a` determined |
| 2.5 NSS classification | `ℝ×ℤ`; `ℝ_d`; `d=0` Lie | `(1,0,ℤ)`; `(0,0,ℝ_d)` | duals `ℝ×𝕋`, compact: c.g.; discrete is 0-dim Lie | five clauses agree |
| 2.5 quotients | `ℝ/ℤ`; `ℝ/ℚ` | `𝕋` NSS | indiscrete, not NSS | closedness needed |
| 2.6 ranks | `ℤ≤ℝ`; `⟨(1,1)⟩≤ℝ×ℤ`; `ℤ×0≤ℝ²` | `(a',b')=(0,1)` | `(a'',b'')=(0,0);(1,0);(1,0)` | `a'≤a`, `a'+b'≤a+b`, `a''≤a`, `b''≤b` |
| 2.7 approximation | `ℤ_p`; dual of `ℚ`; `ℚ_p` | `𝒩={p^nℤ_p}` | `((1/n)ℤ)_⊥`, `⊥∉𝒩`; none | true; open c.g. subgroup needed |
| 3.1 component ↔ compact elements | `𝕋×ℤ/2`; `ℝ`; `ℤ` | `G₀^⊥=0×ℤ/2`; `ℝ^⊥=1`; `{0}^⊥=𝕋` | torsion of `ℤ×ℤ/2`; compact elements of `ℝ`: `1`; of `𝕋`: all | true |
| 3.2 torsion, divisibility | `n=0`; `Πʳ[ℚ_p,ℤ_p]`; `ℤ_p` | `G[0]=G`, `^⊥=1`; `pG` dense | closure`{χ⁰}=1`; constant 1 `∉pG`; dual has `p`-torsion | true at junk index; density needed |
| 3.3 monothetic | `(ℤ/2)²`; `𝕋^n×F`; `(e^(2πi√2),e^(4πi√2))` | 3 elements of order 2 | `ℤ^n×F̂↪𝕋` iff `F` cyclic; `z₁²z₂⁻¹=1` | true |
| 4.1 Weil's formula | `ℤ≤ℝ`, count, 2·count; `H=G`; `ℝ_d×ℝ` | mass `1`, `1/2`; point mass 1 | Lebesgue on `ℝ` | true; scaling `(c,d,c/d)` |
| 4.2 dual measure | `ℤ/n` count; `ℝ`; compact mass `c` | `(1/n)`count, mass 1; `dy/2π` | `c²·c⁻¹=c` | compact and discrete rules agree |
| 4.2 double dual | `f=g*h`, `ν̂=cμ'` | `∫‖f̂‖²dν=c∫‖f‖²dμ` | `=∫‖f‖²dμ` | `c=1` |
| 4.3 Poisson | `ℝ,ℤ`, Gaussian; `H=G`, `μ_H=c⁻¹μ_G`; `1_[0,1]` | `Σe^(−π(x+n)²)`; `∫f dμ_H`; 2 at integers | `Σe^(−πk²)e^(−2πikx)`; `c⁻¹f̂(1)`; 1 | true; continuity needed |
| 4.3 a.e. coset | `ℝ×ℝ_d`, `H=0×ℝ_d` | coset null in `G/H` | outer measure `Σ2ε_y=∞` in `G` | Check true |
| 4.4 dual compatibility | `ℤ≤ℝ`; `ℤ/n`, `H=G` | `ℝ/2πℤ` mass `2π/2π=1` | (`1/n`count, mass 1, `1/n`count) | true |
| 4.4 dual Poisson form | `Ĝ,H^⊥,f̂` | `∫f̂(χη)dν` | `∫_H f(h)χ(h)dμ_H` | follows from 4.3 + double dual |
| 4.5 lattice form | `aℤ≤ℝ`; `nℤ≤ℤ`; `ℤ/2`, mass 1 | `Σe^(−πa²n²)`; `c=n`; `c=1/2` | `a⁻¹Σe^(−πk²/a²)`; `n⁻¹Σf̂(ζ)ζ^(−x)`; supplier check `c_D=1/2` | true |
| 4.5 Euclidean instance | `χ_w(x)=e^(−2πi⟨x,w⟩)` | `f̂=𝓕f`, phase `e^(+2πi⟨x,w⟩)` | Tau Ceti statement, same phase, `covolume⁻¹` | agrees |
| C01 `annihilator_range_pow` | any `G`, `n=0,1` | `χ(xⁿ)=1 ∀x` | `(χⁿ)(x)=1 ∀x` | holds by unfolding |

- Source locators checked against the text: 5 (tao2012hilbert5 lines 4049–4060: Definition 1.5.6, Exercises 1.5.6, 1.5.8; jakobsen2017 lines 344–388, §3 p. 8; jakobsen2017 lines 1614–1630, Remark 5.10 pp. 32–33; bruhat1961 lines 766–783, §9 pp. 60–61; bruhat1961 lines 93, 250, §§1–2). All support the statements cited.
- Library declarations opened at the pins: 31 Mathlib names of the contracts located; `AddMonoidHom.toRealLinearMap` (`Topology/Instances/RealVectorSpace.lean:39`), `QuotientMeasureEqMeasurePreimage` (`MeasureTheory/Group/FundamentalDomain.lean:747`); Tau Ceti `lieExp` (`Geometry/Lie/Exponential/Basic.lean:140`), `lieExp_nsmul` (175), `isLocalDiffeomorphAt_lieExp_zero` (`LocalInverse.lean:622`), `circleEquivPontryaginDualInt`, `fourierPontryaginDualEquiv`, `SchwartzMap.tsum_eq_tsum_dual_fourier` (`PoissonSummation.lean:309`): all exist with the hypotheses the README states.
- Cross-roadmap citations resolved on main: VonNeumannAlgebras Layer 11 (V11.DoubleDualEmbedding, inversion almost everywhere on `L¹` with `f̂ ∈ L¹`, Plancherel on `L²`, duality and naturality, rescaling), BanachAlgebras A7.CharactersAndUniqueness and A7.StandardDuals, AnalyticNumberTheoryPartII §§5.3g, 5.3h, 5.3k, HilbertModules/HeisenbergImprimitivity §§2.1, 2.3 (its `ℤ/2` check gives `c_D = 1/2`), ArithmeticStatisticsPartVII, OperatorKTheory, RepresentationTheory/CompactGroups Layer 5.
- Dependency check: `depcheck: 45 roadmaps, 390 edges, 0 problem(s)`; no UPWARD or CYCLE line; every supplier is on main. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 64 `sorry` warnings and nothing else. No `set_option`, no `sorry` in a definition. The elaborated types of all declarations were compared with the README; the section binders that definitions drop are unused by them, and every theorem carries its separation, local compactness and Borel hypotheses in its own signature.
- Padding probe: all 64 theorems tried with `simp`, `rfl`, `infer_instance` and `exact?`; none closes. `annihilator_range_pow` reduces by hand to a pointwise formula (C01).
- Automatic checks: all passed at this head.

Overlap check: read AmenableGroups, HilbertModules/HeisenbergImprimitivity, OperatorAlgebraDynamics; nothing shared beyond what the README cites (lattice Poisson summation is HeisenbergImprimitivity §2.3's and only compared; the Fourier isomorphism and Takai duality are OperatorAlgebraDynamics D4's and consume the same VonNeumannAlgebras Layer 11). Searched by object across main and the open heads for no small subgroups, compactly generated groups, monothetic groups, annihilators in the Pontryagin dual, Weil's formula and dual measures: ArithmeticGaloisRepresentations and Tau Ceti's `Analysis/Normed/Algebra/NoSmallSubgroups.lean` own only the case of units of a normed ring; PositiveScalarCurvature uses "a Lie group has none" in a Check and does not own it; quotient measures for second countable groups are AnalyticNumberTheoryPartII §5.3k's, cited. This roadmap is the single owner of the rest.

Source independence: 6 passages compared with 3 sources (tao2012hilbert5, jakobsen2017, bruhat1961: the definition and Checks of §0.4, the dual-measure paragraph of §4.2 and the Conventions, the covolume form of §4.5, the statement and route of §2.7, the Downstream sentence), none shared beyond the dozen words a definition forces; largest share Hewitt–Ross, 21 of 74 locators; its text and table of contents could not be read, so contents were compared by the cited section numbers only (Layer 0 uses §§5, 9; Layer 1 §§23–24; Layer 2 §§9, 24–25; Layer 4 II §31, no run in order, and §2.2 takes duality before structure, the reverse of that book): independent as far as tested.

Research link: §2.7's pairs are those Bruhat (1961, §9) uses to define Schwartz–Bruhat functions for p-adic representation theory; §0.4's notion is the hypothesis of the Gleason–Yamabe theory in Tao (2012, §1.5); §§4.3–4.5 are the subgroup Poisson formula of Jakobsen (2017, Remark 5.10). Rests on the three texts read.

## Not verifiable

- Hewitt–Ross I and II (§§5, 9, 23–25, 31): recorded as uncertified; no legal copy.
- Deitmar–Echterhoff (§§1.5, 3.6, 4.2; Prop. 3.6.1, Thm 3.6.3, Cor. 4.2.5–4.2.6): uncertified; no legal copy.
- Weil 1964 (§§2–4) and Weil, *Basic Number Theory* (Ch. VII §3): uncertified; no legal copy.
- Rudin (Thms 2.1.2, 2.1.4, 2.4.1; §§2.1, 2.4, 2.5, 2.7), Morris (Ch. 2–6), Armacost (Ch. 1–6), Moskowitz 1967 (§§2, 3), Reiter–Stegeman (§§3.3–3.4, 5.5), Bourbaki (TG III §2 no. 8, TG VII §1, Intégration VII §2), Weil, *L'intégration* (§§9, 26, 33): not in the sources cache; publishers' editions only.
- Of the fifteen sampled targets, 0.4, 2.7 and 4.5 were checked against a text; 0.1, 0.2, 0.3, 1.6, 1.7, 2.1, 2.2, 2.3, 2.5, 3.2, 4.1 and 4.4 cite only the texts above. Their mathematics was recomputed (table); their locators were not.

## Source issues

- **Misprint** in bruhat1961 at the first page of the article, p. 43: the printed running reference gives the page range as 43 to 70; it should be 43 to 75, where the article ends; affects nothing.

## For the human reviewers

- Not tested: Hewitt–Ross I/II, the source with the largest share of the locators (21 of 74), could not be read, neither text nor table of contents; wording and arrangement were not checked against it, nor against Rudin, Deitmar–Echterhoff and Morris.
- Not tested: the description states that the locators into the unread textbooks were written from memory; twelve of the fifteen sampled sections cite those books alone, so their locators are unchecked.
