<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48443#issuecomment-8147985943 -->
Review (codex) of 1de76d4

Verdict: needs_changes

**Source independence:** 10 sampled sections' locator passages plus 6 additional prose passages compared with 2 sources; no copied prose or reused material found. Largest share OAI26lib, 39 of 40 grouped inline locator blocks. Its module organization and OAI26TCD's contents were read: dependencies explain the roadmap's arrangement.

**Research link:** The README and OpenAI (2026), OAI26lib `ExactResolution.lean` and `Assembly/BirchSwinnertonDyer.lean`, connect deep tails to the characteristic-primary Selmer/window comparison used in the function-field BSD assembly. OAI26TCD §13.2.2 connects the Frobenius argument to Lang's theorem for finite-field groups.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal-development source's non-refereed publication and authorship status. Its algebraic geometry and function-field arithmetic meet the field test; the closed TailPackage instance and BSD assembly give the research connection. The added generalities derive from those constructions and standard smooth-group congruence theory.

1. **F01** (P2) The additive-grid example needs a lower bound on its depth.

   The Layer 2 example gives an incorrect cell at depth two, although the definition and the earlier Check compute that case correctly. In `packages/CrystalsAndSyntomicWindowsPartVII/README.md`, line 799, the grid `e = u⁻¹` is said to have cells `u^(j+1)k[[u]]` without a restriction on `j`. Take `k = 𝔽₂`, `O = k[[u]]`, the one-dimensional additive group and gap `γ = 1`. Its depth-one tangent lattice is `u²O`. At `j = 2` the matching parameter is `u`, and the matching rule gives
   `cell_1(2) = u·(u²O) + u²O = u²O`, whereas the asserted expression is `u³O`. Explicitly the path `uω` in `O[ω]/(ω²−uω)` has endpoints `0,u²` and zero direction modulo `u`; thus `u²` lies in this cell and not in `u³O`. The Check of §1.1(f), lines 307–311, already records this distinction.

   Restrict this example to `j ≥ 4`: “The grid `e = u⁻¹` of `𝔾_a`, with gap `1`: levels `uⁿk[[u]]`; for `j ≥ 4`, cells `u^(j+1)k[[u]]`, attaining the lower bound of the sandwich.” The cell formula itself holds for `j ≥ 3`; using `j ≥ 4` also retains the stated hypothesis `j > 3γ` of the sandwich. At `j = 4`, both the cell and its lower bound are `u⁵O`, contained in the upper bound `u³O`. No theorem, definition or filed statement needs changing.

**Summary.** The previous finding is repaired, but an unrestricted cell formula in the Layer 2 examples is false at shallow depth. The main statements, their source locators, the supplier addition and the Lean acceptance test survive the checks below. There is one P2 finding, no small corrections and no format notes; unavailable final heads of six suppliers limit the supplier verification as recorded below.

## Previous finding and repair

| earlier finding | repaired passage and verification | status |
|---|---|---|
| F01, the zero-family arrow | §1.10, README lines 403–406: “`a_η = d_η = η_w : Spec K → U`”; its induced map to “`A ×_U Spec K = Spec K` is the identity”; “`a_U ∘ a_η = j ∘ η_w = η`”. For `U = Spec 𝔽_p[T,T⁻¹]`, the first arrow has ring map `𝔽_p[T,T⁻¹] → 𝔽_p(T)`; only the pullback map has ring map `id_K`. OAI26lib, `DualAbelianFamily.lean`, `aη`, `dη`, `aη_comp`, `dη_comp`, supports these types and compositions. | repaired |

The changed passage was tested for both arrows, the Cartesian square, composition and uniqueness: an arrow of the trivial groups over `η_w` must compose with `id_U` to `η_w`, hence equals `η_w`. The negative control with nonzero generic fibre and `a_U = 0` still fails to compose to the Néron arrow. The other zero-family passages in §§1.1, 2.3, 3.7 and the Layer 3 examples state vanishing of groups, not identities of arrows between different bases. No recurrence of F01 was found.

For unchanged statements I used only the preceding report's computed adversarial rows, and reopened all ten sampled sections and their locators. Passages previously covered only by a general assurance, especially the Layer 2 examples, were read directly; R01 is one such passage.

## Verified sound

The review covers ten numbered sections, the five clauses of the supplier addition, four Lean declarations, metadata and both manifest entries. All seven sections of the filed specification were compared. There are no maintainer notes to adjudicate. The earlier design corrections remain: additive maps in the extension criterion, lower bounds on product orders, and the correction through `i` in the periodic Lang argument.

The package extends earlier Parts and is absent from main as a roadmap of its own; it is not a second plan of an existing main roadmap. All primes are retained. The addition treats non-affine, possibly noncommutative smooth groups over local complete rings, and §2.8 treats arbitrary finite coefficient fields. No computational algorithm, sorry-defined data, `set_option`, machine path or unauthorized source-file change occurs in the reviewed deliverables. Successive approximation appears as a mathematical proof, not an executable algorithm. `metadata.toml` correctly has `topic = "math.AG"` and `core = true`. The single addition is registered under its actual heading and §2.11.

### Sources and hypotheses

Both sources are the certified author-repository copies at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`; no locator in the manifest is marked unverified. The cached texts were readable, including the named code files, their standing variables and the proof steps used in the routes. No additional source or manifest change was necessary. The following table covers the entire seeded sample. Code paths are relative to OAI26lib's `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`; code declarations are locators, not printed page numbers.

| target | source opened | result and relevant hypotheses |
|---|---|---|
| 1.1(a)–(c) | `GlobalFunctionFields/Chart.lean`: `toLaur`, `chart_j`, `chart_pullback`, `iota_toLaur`; `Lift.lean`: completion lifting; `LineLocal.lean`: `seriesPt`, `series_support`, completed local ring and field comparisons | The end sign and chart coordinate agree. Completeness, the local-map hypotheses and the nonzero uniformizer used in the bijectivity criterion are retained. Coordinate-preserving uniqueness is an additional argument, identified as such. |
| 1.1(d)–(h) | `SelmerFiltrations/Point.lean`: `Joint` and point descent; `Pair.lean`: start, stop, tangent and matching; `Cell.lean`: `Grid`, `At`, `Gap`, `Hits`; `Defs.lean`: `ProbeEnd`, `BothGaps`, `slack`, `deep` | Jointness, regularity where needed, truncated subtraction, both gap conditions and the choices in the deep condition match. This is not an identification of cells with congruence levels. |
| 1.10 | `DualAbelianFamily.lean`: `Family`, `aη`, `dη`, `aη_comp`, `dη_comp`, `Pη`, `isDual` | The data and factorisation theorem match. The repaired Check now distinguishes the arrow into the window from its generic-fibre pullback. |
| 2.2(a) | `SelmerFiltrations/Complete.lean`: `Complete`, `cofinal`, `mono`, `solve`, `onto_subgroup`, `onto`, `map`, `extension` | Additivity is present. The translated sequence in the extension proof really lies in the image. The already-pinned shifted completeness and graded-surjectivity results are cited. |
| 2.2(b)–(e) | `Matches.lean`, `Finer.lean`, `Hensel.lean`, `Realize.lean`, `Cauchy.lean`; `CoherentSheaves/CutPush.lean` | The nonunit, local-domain, regularity, smoothness, noetherianity and completeness assumptions are preserved where used. The base-change assertion concerns smooth tangent modules, not arbitrary duals. |
| 2.2(f) | `SelmerFiltrations/Absorb.lean`, `Grid.lean`, `Depth.lean`: `eventually_gap`, `level_le_cell`, `Gap.complete`, `Gap.next`, `Gap.cell_bij` | Finite presentation supplies absorption; finite index set supplies existence of gaps. The cell conclusions use `3γ < j`; the next-level argument uses `3γ + 1 ≤ j`. |
| 2.3 | `SelmerComplexes/Fixed.lean`; `SelmerFiltrations/Periodic.lean`, `Disk.lean`: `returns_disk`, `disk_complete`, `Signal`, `disk_fixed`, `disk_lang` | Fixed and returning points are different predicates; positive iterate, finite generation for synchronization, both gaps for arithmetic descent and geometric gap for disk Lang are correctly distinguished. |
| 2.3, literature remark | OAI26TCD §13.2.2, proof of Lemma 13.7, printed p. 67, and reference [45] | The manuscript invokes ordinary Lang for a connected group over a finite field. It does not state the disk theorem, and the README does not attribute that theorem to it. |
| 2.8 | Written here; §2.11 of the supplier unit, the Lie-bundle addition, §2.2(a), and the polynomial argument in lines 750–753 | The tensor identification is natural, so coefficient Frobenius has the claimed action. `e ∣ d`, `d > 0` and `j ≥ 1` give the stated map. Descent uses affine charts over local rings, not affineness of the group. |
| 3.4 | `OverconvergentLifts/Ocean.lean`, `Array.lean`, `Fleet.lean`, `Fast.lean`, `Tube.lean`, `Kiss.lean`, `Germ.lean`, `Lift.lean`, `Gather.lean`; `LaurentSeries/Bound.lean` | Uniformity over the array index, regular tube parameters, the positive tick, first-order package law and `h_i > 2γ` are retained. The order bound is linear in precision. |
| 3.5 | `OverconvergentLifts/Row.lean`: digit, row, completeness and Lang; `Waves.lean`: `matrix_estimate`, `band_sig`, `matrix_gain`, `row_D`, insertion, correction and bottom estimates | Digit has positive precision. Correction uses precision `n+1` before reduction. Product orders are lower bounds, as required over truncated Witt rings. |
| 3.6 | `OverconvergentLifts/Picture.lean`: `Picture`, `key`, `Reads`, `Place`, `Tray`, `Accurate`, `Fidelity`, `Coherent`; `Reindex.lean`, `Error.lean`, `Launch.lean`, `Coherence.lean` | The two blocks of `D`, signs in the error term, positive-precision digit from §3.5 and eventual quantifiers agree. The construction uses the geometric gap. |
| 3.7 | `OverconvergentLifts/Collar.lean`, `Exact.lean`, `Return.lean`, `Enter.lean`, `ExactResolution.lean`, `Package.lean` | The collar is initially generated by ships; equality with ships uses Good. Exactness and injectivity have the extra precision/Steady assumptions. The periodic correction is through `i`, and the bounded-kernel assumption is present. |
| 3.7(e), headline status | `Package.lean`, `TailPackage`, lines 20–23; `ExactResolution.lean`, public instance, lines 120–125; `Assembly/BirchSwinnertonDyer.lean`, `Depth.TailPackage.functionBSD` | A closed instance body is present; it is not an assumption of the construction. The quantifiers are `∃ C, ∀ n > 0, ∀ j ≥ Cn`. This checks the filed textual status, not an independent build of that external development. |
| 3.9 | `SyntomicCohomology/Tail.lean`, `TailSide` and `Tail`, lines 41–55; `OverconvergentLifts/Picture.lean`, `r` and `gap`, lines 35 and 49–50 | `Tail` reads only `d.geo`. The chosen slack enters the construction through its geometric gap; fixed admissible gaps can replace it, with a new constant. The README correctly says this generalized statement is written here. |

For the headline's filed status, `OverconvergentLifts/Package.lean`, `TailPackage` (OAI26lib lines 20–23), has `∃ C, ∀ n > 0, ∀ j ≥ C*n`. The public instance in `ExactResolution.lean` (lines 120–125) has a body, and `Assembly/BirchSwinnertonDyer.lean`, `Depth.TailPackage.functionBSD` (lines 388–390), supplies it to the assembly. This is verification of the text and declared assumptions, not an independent build of the external development. The generalized §3.9 is correctly labelled as written here: `SyntomicCohomology/Tail.lean`, `TailSide` and `Tail` (lines 41–55), uses the geometric subgroup only; `Picture.lean`, `gap`, uses the chosen geometric gap.

### Computed adversarial pass

Here `O` is the power-series ring specified in the row. The table covers every sampled section, all five headlines, the repaired passage, the finding and the supplier addition. Negative controls deliberately violate a stated hypothesis. The numerical values below also preserve the useful computed coverage of unchanged passages from the earlier review.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| Conventions and §1.1(a) | `p=2`, `α³=α+1` in `𝔽₈`; infinity | `φ(α)=α²+α`, `(α²+α)²=α`, while arithmetic Frobenius gives `α²`; `T+T⁻² ↦ T⁻¹+T²`; chart coordinate `X ↦ T⁻¹ ↦ X` | Correct inverse and end sign. | none |
| §1.1(b),(c) | Local coordinate; wrong map `t↦X²` | Correct map takes the uniformizer to `X`; the wrong map has coefficient of `X¹` always `0`, missing `X` whose coefficient is `1` | Hitting the uniformizer is required, not merely being local. | none |
| §1.1(d),(e) | `R=ℤ/4`, `w=2`, additive group | `start(2ω)=stop(2ω)=0` but `2ω≠0`; matching `x=2,t=1` gives `x−wt=0∈w²R=0` | Pair-ring identification needs regularity; matching still makes sense without it. | none |
| §1.1(e) | `w=0` and `w=1`, additive group | At `0`, matching means `x=0`, with arbitrary `t`; at `1`, `x−t∈R` for every `x,t` | Junk and unit parameters agree with the actual definition. | none |
| §1.1(f) and Layer 2 example | `e=u⁻¹`, `γ=1`, `j=0,1,2,3,4` | Tangent lattice `L_j=u^(j+1)O`; cells are `O,O,u²O,u⁴O,u⁵O`, whereas the example predicts `uO,u²O,u³O,u⁴O,u⁵O` | Example fails before depth three; the earlier Check is correct. | R01 |
| §1.1(g),(h) | Rank zero; rank-one grid at `j=4` | Rank-zero tangent, cell, disk and condition are `0`; in rank one coefficient inclusion takes `u⁵` to `u⁵` in the geometric cell | Correct transport direction and degenerate case. | none |
| §1.10, changed Check | Trivial family over the torus | Ring map of `a_η` is the inclusion into `K`, not `id_K`; pullback `A×_U Spec K=Spec K` has induced map `id`; composite is `jη_w=η` | Repaired claim is correctly typed. | earlier F01 closed |
| §1.10, negative control | Nonzero `A_η`, `a_U=0` | Every composite through `a_U` is `0`; the generic-fibre identification is nonzero | The Cartesian condition excludes the wrong model. | none |
| §2.2(a), completeness and graded surjectivity | `3ⁿℤ` and `3ⁿℤ₃`; multiplication by `3` | Partial sums `(3ⁿ−1)/2` tend to `−1/2`, absent from `ℤ` and present in `ℤ₃`; multiplication by `3` gives `0` on `3ⁿ/3^(n+1)`, missing the generator | Completeness and graded surjectivity both do work. | none |
| §2.2(a), extension | Shell-preserving nonadditive bijection `ℝ[[t]]→ℝ[t]` | Compatible sums demand coefficients `(1,1,1,…)`, not a polynomial; in the additive route the residual is `(c−c_n)+b_n∈G(n)` | Additivity correction is essential; the translated route works. | none |
| §2.2(b) | `R=k[s,t]_(s,t)/(st)`, `w=a=s`, tangent `t` | `0` matches `t` because `st=0`, and belongs to `U(s²)`, but `t mod s≠0` | The domain/regularity hypothesis excludes this false converse. | none |
| §2.2(c) | Odd characteristic, `R=𝔽_p[t]_(t)`, `x²=1+t` | Modulo `t`, root `1` has derivative `2≠0`; valuation at `t+1` of `1+t` is `1`, so it is not a rational square; the formal power-series root exists | Completeness cannot be omitted. | none |
| §2.2(d),(e) | `μ_p/k[[u]]`; `ℤ/4→𝔽₂`; zero module | `μ_p(k[[u]])={1}` but tangent space is `k`; base-change kernel of `ℤ/4→𝔽₂` is `{0,2}=2M`; zero module gives kernel `0` | Smoothness is needed; the base-change assertion is a quotient, not an injection. | none |
| §2.2(f), headline | Rank one, `γ=1,j=4`; characteristic `2` | `level_5=u⁵O=cell_4⊆u³O=level_3`; `(1+uˡz)²=1+u^(2l)z²`; nonzero scalar acts invertibly on each residue, zero scalar annihilates a nonzero additive cell | Sandwich, positive-depth condition and scalar restriction agree. | none |
| §2.3(a),(b) | `α²=α+1` in `𝔽₄`; periods `2,3`; unbounded coefficient degrees | `φ(α)=α²≠α`, `φ²(α)=α`; common finite period `6`; degrees `2^i` have no common positive period | Fixed and periodic points are distinct; the periodic subring is not all series. | none |
| §2.3(c)–(e), headline | Rank-one signal at `j=4`; `𝔽₄` | `u⁵` has signal `1` and is not in `u⁶O`; `α−φ(α)=1` | Signal detects the next cell and fixes the Lang sign. | none |
| §2.8(a), headline boundaries | Constant `ℤ/2`; `d=0`; `K=𝔽₄,d=1` | At `j=0`, Lang image is `{0}` in a two-element group; for `j≥1` its level is `0`. At `d=0`, additive Lang is `0` and misses `u`. In `𝔽₄`, `φ(α)=α²≠α` | `j≥1`, `d>0`, `e∣d` are retained. | none |
| §2.8(a), natural action | Multiplicative group, `j=1`; rescale by `α∈𝔽₄∖𝔽₂` | `(1+uz)/(1+uφz)≡1+u(z−φz) mod u²`; rescaled Frobenius takes `1` to `α²≠1` | An unmarked quotient isomorphism is insufficient; supplier naturality supplies the intended one. | none |
| §2.8(b) | Additive group, `p=2,d=1,2` | Fixed coefficient equations `z²=z`, `z⁴=z` give `𝔽₂`, `𝔽₄`; fixed levels are `u^j𝔽_(2^d)[[u]]` | Descent holds in both directions and respects levels. | none |
| §3.4(a),(b) | Exponents `1,3`; unbounded exponents | Knob evaluations are `u,u³`; their inverses have orders `−1,−3`. An unbounded exponent family has no uniform lower bound for its inverse | Regularity is not invertibility; uniformity over the array index matters. | none |
| §3.4(c) | Precision shift, halving, superlinear negative control | `n+1≤2n`; `j≥2Cn⇒⌊j/2⌋≥Cn`; no fixed `C` makes `Cn≥2^n` for all positive `n` | Eventuality is linear in precision, with one constant. | none |
| §3.4(d) | `p=2`, `ω²=wω`, `σω=wω`, `δω=λω` | `(wω)²=w³ω=σ(w)σ(ω)`; both derivative expressions are `2λwω`; on the fibre `w=0`, `σω=0` | Tube relation and kiss direction are respected. | none |
| §3.4(e),(f) | First-order error `w²a`; `γ=1,h=(3,4)` | Error is `0 mod w²`; depths `h+γ=(4,5)>3γ`, cells `u⁵O,u⁶O`, signals of their generators `1,1` | The strict bound and first-order error agree. | none |
| §3.5(a) | Band vector `u^jz`; rank zero | Row is `z`; next-band membership is exactly `z=0`; at rank zero both source and target are `0` | Correct row map, kernel and empty-index case. | none |
| §3.5(b), orders and precision | `p=3`, `W₂`, `a=3+u` | `ord(a)=0`; `a²=6u+u²` has order `1>0+0`. At precision two `3r=0⇒r∈3W₂`, whose reduction is `0`; at precision one `3·1=0` but `1≠0` | Product lower bound and use of precision `n+1` are necessary. | none |
| §3.5(b), numerical estimate | `j=16,17,18,19`; negative control `5` | `2⌊3j/4⌋=(24,24,26,28)` versus `j+1+⌊j/4⌋=(21,22,23,24)`; at `5`, `6<7` | Correct eventual estimate, not an all-depth claim. | none |
| §3.6(a) | `p=3,n=2,D=diag(3,1)`, vector `(3,1)` | Key is `0`; `D(1,1)=(3,1)`; reversed blocks require `3y=1`, impossible modulo `9` | Key reads the first block. | none |
| §3.6(b)–(e) | `γ=1,n=2,C=1,j=12,h=11`; three zero places | `h−Cn=9=⌊3j/4⌋`; `2h−Cn=20≥13=j+1`; zero-place coherence defect is `−cast(0)`, absorbed by the net | Estimates and coherence do not assume the tray is additive or normalized. | none |
| §3.7(a)–(c) | Zero family, zero extension/model; general three-place defect | For zero data collar, strip and disk are `0`, kernel and image both `0`; for `a.x−b.x=d.x`, the defect `cast(a)−cast(b)−cast(d)` has class `0` modulo the net | Ships form the required subgroup using coherence. | none |
| §3.7(d), periodic extension | Shear `(x,y)↦(x,x+y)` on `ℤ²` | `f^d(1,0)=(1,d)≠(1,0)` for every `d>0`; the kernel is not killed by a positive integer | The bounded-kernel condition excludes the obstruction. | none |
| §3.7(d), typed correction | `i=2·`, `f=α=2·` on `ℚ`, `x=1` | Defect `1=i(1/2)`; `w−2w=1/2` gives `w=−1/2`; `x+i(w)=0`, fixed by `f` | The correction must pass through `i`, as it now does. | none |
| §3.7(e), headline | Zero data; end thresholds `3,5`, `n=2,j=10` | Zero data gives nine equalities `0=0` or `{0}≃{0}`; `10≥6` and `10≥10` satisfy both end bounds; generally `max(C₀,C∞)n≥C_vn` | One constant serves both ends and every positive precision. | none |
| §3.9, headline | Lattice `diag(u⁻¹,u²)O²` over `𝔽_p` and its closure | `u^γO²⊆L⊆u^(−γ)O²` exactly for `γ≥2`; intersection of the extended lattice with rational vectors is `L` | Geometric gaps descend; the constant may depend on the fixed slack pair. | none |
| Addition §2.11(i)–(iii) | `w=0`; `w=ε`, `ε²=0`; noncommutative `GL₂` | At `w=0`, groups are `{1}`, tensor quotients `0`; at square-zero `ε`, quotient is `Lie(G)⊗εR`; `(1+uA)(1+uB)=1+u(A+B) mod u²` even if `AB≠BA` | Degenerate and noncommutative cases fit. | none |
| Addition §2.11(iii),(iv) | Multiplicative group, `ℤ₃,j=1,i=2`; `ℤ₂,n=2` | `(1+3)²−1=15 mod27` versus `3+3=6`, discrepancy `9`; in the second case `−1≠1` but `(−1)²=1` | `i≤j` and invertible integer hypotheses cannot be dropped. | none |
| Addition §2.11(v) | `u↦v²`, additive group, first quotient | Class of `u` maps to `v²=0 modv²`; tensor map has the same value `0` | Naturality includes ramifying maps. | none |
| Lean helpers | Identity algebra map, ideals `0,⊤`, trivial group | Transport is `x↦x`; zero-ideal level is `{1}`, unit-ideal level is all points; trivial group gives a singleton in both cases | Native carrier definitions have the intended boundary values. | none |

The addition's non-affine argument was also checked directly. A point over a local ring factors through an affine open around its closed-point image. Compatible reductions use the same open. The cotangent module at the unit is finite free over the local base; the quadratic term disappears precisely when `𝔦²⊆𝔧`. This gives the Hom/tensor identification and its naturality, not merely an abstract group isomorphism. None of these arguments requires the whole group scheme to be affine.

### Libraries and ownership

The pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Relevant declarations were opened at those pins; paths below are relative to the respective library source roots.

| object | declaration and file/line | comparison |
|---|---|---|
| Adic compatible maps | Mathlib `IsAdicComplete.liftRingHom`, `RingTheory/AdicCompletion/RingHom.lean:48`; `AdicCompletion.evalₐ`, `Algebra.lean:131`; `surjective_of_mk_map_comp_surjective`, `Functoriality.lean:456` | Supplies the lifting/surjectivity route. `IsAdicComplete` in `Basic.lean:57` includes Hausdorffness and precompleteness, not noetherianity. |
| Smooth lifting and finite completion | Mathlib `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`, `RingTheory/Smooth/AdicCompletion.lean:97`; `AdicCompletion.ofTensorProductEquivOfFiniteNoetherian`, `AdicCompletion/AsTensorProduct.lean:324` | Correct complete-ideal and finite/noetherian hypotheses. |
| Localization and differentials | Mathlib `Module.FinitePresentation.exists_lift_of_isLocalizedModule`, `Algebra/Module/FinitePresentation.lean:368`; `KaehlerDifferential.exact_kerCotangentToTensor_mapBaseChange`, `RingTheory/Kaehler/Basic.lean:865`; `Algebra.FormallySmooth.iff_split_injection`, `Smooth/Basic.lean:289`; `KaehlerDifferential.tensorKaehlerEquiv`, `Kaehler/TensorProduct.lean:238` | Gives denominator clearing, split conormal identification and base change; finite freeness is used when dualizing. |
| Additive groups as modules | Mathlib `AddSubgroup.toIntSubmodule`, `Algebra/Module/Submodule/Lattice.lean:412`; `AddMonoidHom.toIntLinearMap`, `LinearMap/Defs.lean:708` | Same underlying sets/maps, so the filtration translation changes no hypothesis. |
| Complete filtrations | Tau Ceti `IsCompleteFiltration`, `LinearAlgebra/Submodule/CompleteFiltration.lean:104`; `comp_add_right` at 120, `surjOn` at 174; `isCompleteFiltration_pow_smul_top`, `RingTheory/AdicCompletion/CompleteFiltration.lean:33` | Already present statements are cited; cofinality and extension are not duplicate versions of these. `surjOn` needs separation, not completeness, of the target. |
| Affine congruence groups | Tau Ceti `HopfAlgebra.iInf_congruenceSubgroup_pow_eq_bot`, `Algebra/AlgebraicGroup/CongruenceSubgroup/Basic.lean:206`; `congruenceCotangentHom_surjective_of_formallySmooth`, `Quotient.lean:254`; `congruenceQuotientEquiv` at 264 | Hopf-algebra carriers restrict these to affine groups. The general supplier addition is not already this theorem. |
| Marked charts and local points | Tau Ceti `projectiveLine.polynomialChartι`, `AlgebraicGeometry/ProjectiveSpectrum/ProjectiveLine/Basic.lean:405`; `torusInclusion`, `Scaling.lean:281`, open/dominant instances at 293/299; Mathlib `SpecToEquivOfLocalRing`, `AlgebraicGeometry/Stalk.lean:390`, `Scheme.fromSpecStalk` at 63; `LaurentSeries.ratfuncAdicComplRingEquiv`, `RingTheory/LaurentSeries.lean:1033` | These provide the existing line and general completions. The target fixes their compatibility with the two marked end coordinates. |
| Tangent and Lang candidates | Tau Ceti `FunctorOfPoints.tangentSpace`, `AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean:61`; `surjective_langMap`, `AlgebraicGeometry/GroupScheme/Lang/Surjective.lean:105` | The tangent carrier does not supply the full grid/matching/family interfaces. The Lang theorem concerns geometrically connected groups over a finite field, not formal congruence levels of a group over `K[[u]]`. |

The object searches covered the pinned libraries, main roadmaps, the supplied open heads and board texts. The neighboring scopes were read: `TauCetiRoadmap/AlgebraicCurves/README.md:750` (§5.7, general completions), `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md:862` and 873 (§§1.15a–b, commutative formal groups and charts over a complete DVR), `TauCetiRoadmap/ReductiveGroupsPartII/README.md:416` and 4871 (affine congruence groups and ordinary/pro-algebraic Lang), `TauCetiRoadmap/GeometricSatakeAndFusion/README.md:323` (positive-loop congruence v-sheaves), and `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/README.md:118` (Ferrand pushouts). Their carriers and scope differ from the marked cells/disks and the general non-affine congruence unit here.

NeronModelsAndSemistableAbelianVarieties §2.6 remains the elliptic reduction comparison; §1.11 is its invariant-differential lattice. At the supplied NeronModelsAndHeights head (PR 9780), the addition §1.13 to that supplier states the general Lie bundle and arbitrary base change. Its Layer 2 addition occupies §2.10, preceding this package's §2.11. No second adder, conflicting head, dropped cited id or second copy of this roadmap was found. TransferToTheTorus is not an upward supplier: the required family definition is stated here in §1.10 and its eventual home is identified.

Overlap check: read NeronModelsAndHeights (PR 9780), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR 8864), ActivationOfProjectedProductsPartV (PR 8490), ActivationOfProjectedProductsPartIV (PR 9036), and DivisorClassesOnSurfacesOverFiniteFieldsPartII (PR 8589). NeronModelsAndHeights owns line/window/end maps and Néron models; DivisorClasses Part III owns bases, places and completions; Part II supplies field-group and line-class foundations. Part VII owns marked end comparisons, cells, disks and deep tails. The Activation Parts share vocabulary, not mathematical objects. The other two closest-roadmap lists are empty.

### Supplier order and citations

The required dependency check returned:

```text
depcheck: 161 roadmaps, 1044 edges, 0 problem(s)
```

The required section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 83e3e2c0d9d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every Needs line and supplier contract was read. The table includes all cross-roadmap Needs citations, not only those in the repaired section. “Design” means `packages/<name>/design/README.md`, the accessible supplier text; it does not certify an unavailable final package head. Open-head locations refer to `TauCetiRoadmap/<name>/README.md` at the indicated pull request. Single bare ids repeated after full roadmap names are not the ambiguous multi-id-list pattern.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | Open, PR 8864 | yes | Bases, places and completions; heading at README line 115. |
| 1.1 | NeronModelsAndSemistableAbelianVarieties §1.11 | main | yes | Invariant-differential lattice, README line 555. |
| 1.1 | NeronModelsAndHeights 1.1 | Open, PR 9780 | yes | End signs, line and torus; README line 147. |
| 1.1 | AbelianDualityAndLifting 1.1 | design | yes in text read | Groups, points and tangent modules; heading line 130, tangent clause (g). |
| 1.1 | CrystalsAndSyntomicWindows 1.1 | design | yes in text read | Coefficient rings, periodic series, end rings and operators. |
| 1.1 | CrystalsAndSyntomicWindows 2.3 | design | yes in text read | Clause (g), tangent bases natural in the test ring. |
| 1.1 | CrystalsAndSyntomicWindowsPartVI 1.1 | design | yes in text read | Clause (g), two arithmetic/geometric local subgroups. |
| 1.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | Open, PR 8864 | yes | Base and window with generic-point factorisation. |
| 1.10 | AbelianDualityAndLifting 1.1 | design | yes in text read | Clauses (a),(b), Cartesian arrows and dual pairs. |
| 1.10 | NeronModelsAndHeights 1.1 | Open, PR 9780 | yes | Torus window of the line. |
| 1.10 | NeronModelsAndHeights 2.2 | Open, PR 9780 | yes | Marked Néron model, README line 358. |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 2, congruence filtration | package addition §2.11 | yes | All five clauses of the unit were reviewed. |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1, Lie bundle | §1.13 added by PR 9780 | yes | Finite locally free Lie bundle and arbitrary base change, supplier README line 623 at that head. |
| 2.2 | CrystalsAndSyntomicWindowsPartIII 2.2 | design | yes in text read | Clause (c) is the affine-base congruence condition; heading line 366. |
| 2.2 | AbelianDualityAndLifting 1.1 | design | yes in text read | Tangent module identified with the dual of pulled-back invariant differentials. |
| 2.3 | CrystalsAndSyntomicWindows 1.1 | design | yes in text read | Returning elements and Lang on coefficients/truncated Witt vectors. |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 2, congruence filtration | package addition §2.11 | yes | Completeness, quotient identification and its naturality. |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 1, Lie bundle | §1.13 added by PR 9780 | yes | Base change of the Lie module and its finite freeness over a local ring. |
| 2.8 | CrystalsAndSyntomicWindows 1.1 | design | yes in text read | Additive Lang in clause (f); the arbitrary algebraically closed field case is argued here. |
| 3.4 | CrystalsAndSyntomicWindows 1.1 | design | yes in text read | End rings, operators and linear order bound. |
| 3.4 | CrystalsAndSyntomicWindows 1.2 | design | yes in text read | Finite projective algebras over test rings. |
| 3.4 | CrystalsAndSyntomicWindowsPartIV 3.4 | design | yes in text read | Package and first-order law (N), clause (e). |
| 3.4 | CrystalsAndSyntomicWindowsPartVI 2.2 | design | yes in text read | Probes, local probes and their morphisms; heading line 483. |
| 3.4 | CrystalsAndSyntomicWindowsPartVI 2.3 | design | yes in text read | Lift torsor, source, insertion and transport; heading line 599. |
| 3.4 | AbelianDualityAndLiftingPartII 1.1 | design | yes in text read | Weak completion relative to a subring, heading line 118. |
| 3.4 | AbelianDualityAndLiftingPartII 1.2 | design | yes in text read | Clause (c), universal vector extension. |
| 3.4 | AbelianDualityAndLiftingPartII 3.5 | design | yes in text read | Clause (e), model as a retract over a reduction. |
| 3.5 | CrystalsAndSyntomicWindows 1.1 | design | yes in text read | Truncated Witt Lang, end rings, matrix `D`. |
| 3.5 | CrystalsAndSyntomicWindowsPartVI 2.3 | design | yes in text read | Reduced torsor and its structure maps. |
| 3.6 | CrystalsAndSyntomicWindows 1.1 | design | yes in text read | First-block factor `p`, second-block factor `1`. |
| 3.6 | CrystalsAndSyntomicWindowsPartIV 3.4 | design | yes in text read | Package laws used for insertion and first-order errors. |
| 3.6 | CrystalsAndSyntomicWindowsPartVI 2.3 | design | yes in text read | `Q̄`, point, `d̄`, `θ̄`, spin and reduction. |
| 3.7 | CrystalsAndSyntomicWindows 1.1 | design | yes in text read | Periodic elements and Witt Lang. |
| 3.7 | CrystalsAndSyntomicWindowsPartIV 3.4 | design | yes in text read | Package of the model, including its tangent basis. |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 1.1 | design | yes in text read | Selmer conditions. |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 2.2 | design | yes in text read | Local probes and Frobenius. |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 2.3 | design | yes in text read | Exact sequence and operators on reduced lifts. |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 3.6 | design | yes in text read | Modules, points and window comparison inputs, heading line 912. |
| 3.7 | CrystalsAndSyntomicWindowsPartVI 3.7 | design | yes in text read | Tail vectors and all tail-side laws, heading line 1034. |
| 3.7 | AbelianDualityAndLiftingPartII 1.2 | design | yes in text read | Universal vector extension, clause (c). |
| 3.7 | AbelianDualityAndLiftingPartII 3.5 | design | yes in text read | Model, clause (e). |
| 3.9 | CrystalsAndSyntomicWindowsPartVI 1.1 | design | yes in text read | Geometric subgroup is part of a Selmer condition. |
| 3.9 | CrystalsAndSyntomicWindowsPartVI 3.7 | design | yes in text read | `Tail` depends only on the geometric subgroups; stated explicitly at lines 1045–1049. |
| addition 2.11 | SchemeAndStackFoundations §3.8 | main | yes | Invariant differentials of a group over a base, README line 7402. |

All internal edges are consistent with the mathematical progression: §1.10 supplies the family, §1.1 the matching/grid data, §2.2 their filtration estimates, §2.3 signals/Frobenius, then §§3.4–3.7 the probes, estimates, coherent tray and exact tails. The supplier unit's Needs citation was read directly: SchemeAndStackFoundations §3.8 states invariant differentials over a general base. Its pinned algebra inputs are listed above. No unowned prerequisite or missing planned addition was verified.

### Lean acceptance test and padding

Running `lake env lean` on `packages/CrystalsAndSyntomicWindowsPartVII/Suggested.lean` from the pinned content checkout exited 0. The only warning was the intended `sorry` for `level_lang` at line 86. No Tau Ceti object file had to be built. A copy with `#check @` for all four declarations also elaborated: no required binder disappeared and nothing needed changing.

The three helpers, `pointOver`, `transport`, `congruenceLevel`, have real bodies on native scheme/Over/ideal carriers. The theorem retains prime characteristic, finite `K`, algebraically closed `k`, `#K=p^e`, `d>0`, `e∣d`, the coefficient characterization of `τ`, group and commutativity structures, smoothness, separation, quasi-compactness and `j≥1`. Smoothness with quasi-compactness gives the stated finite-type assumption. The coefficient equation determines `τ`, since Frobenius on a field is injective; it does not encode the conclusion.

| headline in the README Summary | acceptance-test coverage |
|---|---|
| Deep tails, §3.7(e) | Named in the docstring as not statable: model/package, reduced lift, Selmer condition and tail carriers are absent. |
| Every admissible slack, §3.9 | Named separately, with the same missing carriers. The distinguished-choice theorem remains a target. |
| Cells and levels, §2.2(f) | Named as not statable: grid and matching relation with the ring-varying tangent interface are absent. |
| Lang on disks, §2.3(e) | Named as not statable: family over a window, marked tangent basis, grid and disk. |
| Lang on congruence levels, §2.8(a) | Stated by `level_lang` on the actual native carriers. |

There is one sorried theorem. Replacing its proof on separate copies by `simp`, `rfl`, and `infer_instance` failed respectively with no simplification progress, a non-equality goal, and a non-typeclass existential goal. The existing finite-field Lang theorem and the returned ideal/Frobenius candidates do not have this conclusion. There is no one-library-lemma proof among the candidates read and no padding to delete. All four local names occur in the README; other code spans name defined notation, suppliers or source declarations. Imports are existing individual Mathlib modules, with no roadmap import or stand-in carrier.

### Downstream use

The statements chosen are the deep tails used with the syntomic window comparison, the version for every admissible slack, and Lang on congruence levels. They come from the Summary and the downstream-consumer section. Each is checked clause by clause; this does not claim to have compiled the consumers or their absent carriers.

Downstream use: deep tails, 8 clauses: prime and two ends → Conventions, NeronModelsAndHeights §1.1; family and generic-fibre arrows → §1.10; universal extension and model → AbelianDualityAndLiftingPartII §§1.2(c), 3.5(e); package with tangent basis → CrystalsAndSyntomicWindowsPartIV §3.4(e); deep condition → §1.1(h); all tail-side laws → §3.7 and CrystalsAndSyntomicWindowsPartVI §3.7(a); one constant for both ends and every positive precision → §§3.4(c), 3.7(e); comparison using the supplied hypothesis → CrystalsAndSyntomicWindowsPartVI §3.7(e).

Downstream use: every admissible slack, 5 clauses: fixed pair of geometric gaps → §§1.1(f), 3.9; corresponding condition → §1.1(h); construction with that choice → §§3.4–3.7 and the geometric-gap use in §3.6(a); geometric half alone enters Tail → CrystalsAndSyntomicWindowsPartVI §3.7(a), confirmed by OAI26lib `SyntomicCohomology/Tail.lean`; `∃ C(γ), ∀ n>0, ∀ j≥Cn` → §§3.4(c), 3.9. No uniformity across all choices of gaps is claimed.

Downstream use: congruence-level Lang, 6 clauses: finite-field/power-series points → `pointOver`; base-fixing coefficient transport → `transport`, `e∣d` and `hτ`; actual kernel of reduction → `congruenceLevel`; natural graded action → supplier §2.11(iii),(v) and Lie-bundle §1.13; graded surjectivity → polynomial argument of §2.8(a); passage to complete levels → §2.2(a) and supplier §2.11(ii). The native signature itself elaborates with these hypotheses.

### Fidelity to the filed text

The seven sections of the filed text of board issue 45407 were compared with their package counterparts, including statuses and citations. The stated numbering convention translates the filed minor section ids; it does not discard their content.

| filed section | carried at | comparison |
|---|---|---|
| §1(a)–(h), including its supplier addition | §§1.1(a)–(h), 1.10 and addition §2.11 | Reworded. Families over windows are carried explicitly with their intended home named; the marked completions and original four addition clauses remain. Naturality is additional. |
| §2(a)–(f) | §2.2(a)–(f) | Reworded; corrected: F01 of the recorded design repair, adding additivity in the extension criterion. Pinned completeness/onto facts are carried by citation. |
| §3(a)–(e) | §2.3(a)–(e) | Reworded, T1 retained. Ordinary Lang is a comparison, not a substitute for the disk theorem. |
| §4(a)–(f) | §3.4(a)–(f) | Reworded, T2 retained, including uniform array bounds, the first-order statement and the strict gathering inequality. |
| §5(a)–(b) | §3.5(a)–(b) | Reworded; corrected: F04 of the recorded design repair, replacing equality of product orders by addition of lower bounds. |
| §6(a)–(e) | §3.6(a)–(e) | Reworded, T2 retained: an accurate tray, eventually faithful and coherent. |
| §7(a)–(e) | §3.7(a)–(e) | Reworded; corrected: F06 of the recorded design repair, the Lang correction through `i`. Closed-instance status and the unconditional deep-tail conclusion are retained. |

The recorded mathematical corrections still pass the separating examples in the adversarial table, so reverting to the filed false formulations would be wrong. The opening Summary retains the filed BSD end goal and the chain through the window comparison and FunctionFieldLeadingTerms. R01 concerns an added example, not a departure from the specification.

Filed text: 7 sections compared; departures: none.

### Source independence and scope

In addition to the ten sampled sections' locator passages, six prose passages were compared with their source context: the chart explanation, joint-point gluing, family factorization, additive filtration-extension route, tube calculation and Lean module docstring. There is no copied exposition or clause-by-clause paraphrase; common mathematical formulas and conventional hypotheses do not reproduce a source's expression. No table, figure, exercise list or dataset was reused. The lone theorem signature is not an external formalization's declaration with the same name and binders.

OAI26lib supplies 39 of 40 grouped inline source-bearing locator blocks (bibliography excluded). Its module/import organization and the preprint's contents were compared with the roadmap. The order matching → grids → cells → signals → estimates → coherent trays → exact tails is forced by the stated Needs, rather than by a borrowed chapter sequence. The general family section, congruence-level theorem and arbitrary-slack target are organized around the final interfaces. The source's larger BSD/Tate assembly is not reproduced as the roadmap's contents.

Source independence: 10 sampled sections' locator passages plus 6 additional prose passages compared with 2 sources; no copied prose or reused material found. Largest share OAI26lib, 39 of 40 grouped inline locator blocks. Its module organization and OAI26TCD's contents were read: dependencies explain the roadmap's arrangement.

Research link: The README and OpenAI (2026), OAI26lib `ExactResolution.lean` and `Assembly/BirchSwinnertonDyer.lean`, connect deep tails to the characteristic-primary Selmer/window comparison used in the function-field BSD assembly. OAI26TCD §13.2.2 connects the Frobenius argument to Lang's theorem for finite-field groups.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal-development source's non-refereed publication and authorship status. Its algebraic geometry and function-field arithmetic meet the field test; the closed TailPackage instance and BSD assembly give the research connection. The added generalities derive from those constructions and standard smooth-group congruence theory.

## Beyond the filed text

The additions are the explicit general family definition and factorization (§1.10), marked-coordinate uniqueness (§1.1(c)), congruence-level Lang and descent (§2.8), arbitrary admissible slack (§3.9), naturality of the supplier quotient (§2.11(v)), the native Lang signature, and negative-control Checks. These were reviewed separately from fidelity. R01 is in the added examples.

## Not verifiable

- The OpenAI formal development was read as text at the recorded commit, not built. Closed terms and their declared assumptions were inspected; their kernel checking and the entire BSD assembly were not independently certified.
- CrystalsAndSyntomicWindows, Parts III, IV and VI, AbelianDualityAndLifting and Part II have accessible design texts but no final package README/Suggested.lean heads in the supplied checkout or package-head index. The table certifies those design contracts only; drift at an unavailable final head cannot be excluded. The named NeronModelsAndHeights and DivisorClasses open heads were read.
- Missing model/package/tail and grid/disk interfaces prevent native Lean probes of those headlines. The complete native statement checked here is congruence-level Lang; the other headlines are checked through their explicit mathematical statements, sources and available suppliers.

Automatic checks set aside as false positives: six unresolved supplier-name leads refer to the accessible family designs, not demonstrably nonexistent owners. No dependency- or section-check failure was set aside.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "1de76d4628e2241c63e3a21b432f91f0304215d5", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartVII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
