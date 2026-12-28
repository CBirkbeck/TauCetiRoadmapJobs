<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48443#issuecomment-8146580217 -->
Review (codex) of 46563bf

Verdict: needs_changes

**Source independence:** 16 additional prose passages and the seeded locator passages compared with 2 sources; no copied prose found. Largest share OAI26lib, 39 of 40 inline source-bearing locator blocks, counting a grouped file/declaration citation as one and excluding the bibliography. Module organization compared with OAI26lib and contents with OAI26TCD: the mathematical dependencies explain the order.

**Research link:** The README connects the tail construction to the characteristic-primary Selmer/window comparison and the BSD assembly in OpenAI (2026). OAI26lib `ExactResolution.lean` supplies TailPackage, used by `Assembly/BirchSwinnertonDyer.lean`; OAI26TCD §13.2.2 also connects the Frobenius argument to Lang's theorem.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal-development source's non-refereed publication and authorship status. Its algebraic geometry and function-field arithmetic meet the field test; the closed TailPackage instance and BSD assembly give the research connection. The added generalities derive from those constructions and standard smooth-group congruence theory.

1. **F01** (P2) In the zero family, the arrow to the family over the window is the generic-point map.

   The Check in §1.10 identifies two morphisms with different targets, obscuring the Cartesian-arrow convention that the section has just defined. In `packages/CrystalsAndSyntomicWindowsPartVII/README.md`, lines 401–403, take the stated zero family over `U = Spec 𝔽_p[T,T⁻¹]`, with `K = 𝔽_p(T)`. The arrow defined at lines 389–398 has type `a_η : Spec K → U`; its map on rings is the inclusion `𝔽_p[T,T⁻¹] → K`. The identity of `Spec K` instead has target `Spec K` and ring map `id_K`. The source agrees with the former type: OAI26lib, `DualAbelianFamily.lean`, declaration `Family.aη`, line 37, is a Cartesian arrow along the window's generic-point map.

   Replace the last clause of the Check by “`a_η = η_w : Spec K → U`; after taking the generic fibre, its induced map is the identity of the trivial group over `K`.” On this example, composing with `a_U = j` gives `j ∘ η_w = η`, exactly the arrow of the zero Néron model. No change to the definition or theorem is needed.

**Summary.** The package needs one correction to a false Check: the generic-fibre arrow of the zero family is the generic-point map into the window, not an identity with a different target. The headline statements, their quantifiers, the non-affine supplier addition and the Lean acceptance test survived the checks described below. There are no small corrections or format notes; the limits on verification of earlier suppliers are recorded separately.

## Verified sound

Reviewed all ten numbered sections, their clause statements and Checks, the supplier unit, the four Lean declarations, metadata, sources and the seven numbered sections of the filed text. There was no previous package review. Earlier design corrections were checked against their recorded mathematical witnesses rather than treated as new departures: additivity in the extension criterion, lower bounds instead of equality for orders of products, and the typed Lang correction remain in place.

The package extends the preceding Parts; it does not replace a roadmap on main. It retains all primes, both ends, non-affine smooth groups in the addition, arbitrary local noetherian complete coefficients there, and arbitrary finite coefficient fields in §2.8. No executable algorithm, sorry-defined data, `set_option`, machine path or unauthorized supplier edit occurs in the reviewed package files. `core = true` agrees with its algebraic-geometric subject. The single supplier unit is present in `additions.json` and has the advertised §2.11 and layer.

### Source checks

Both manifest entries are certified legal author-repository copies at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. No locator is flagged unverified in the manifest. The seeded sample is all ten numbered sections. I opened the cached texts at the named declarations, including their surrounding variables and the proof steps used in the README; the following is the compact locator record. Paths in this table are relative to OAI26lib's `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`.

| target | source opened | result and relevant hypotheses |
|---|---|---|
| 1.1(a)–(c) | `GlobalFunctionFields/Chart.lean`: `toLaur`, `chart_j`, `chart_pullback`, `iota_toLaur`; `Lift.lean`: completion lifting; `LineLocal.lean`: `seriesPt`, `series_support`, completed local ring and field comparisons | The end sign and chart coordinate agree. Completeness, the local-map hypotheses and the nonzero uniformizer used in the bijectivity criterion are retained. Coordinate-preserving uniqueness is an additional argument, identified as such. |
| 1.1(d)–(h) | `SelmerFiltrations/Point.lean`: `Joint` and point descent; `Pair.lean`: start, stop, tangent and matching; `Cell.lean`: `Grid`, `At`, `Gap`, `Hits`; `Defs.lean`: `ProbeEnd`, `BothGaps`, `slack`, `deep` | Jointness, regularity where needed, truncated subtraction, both gap conditions and the choices in the deep condition match. This is not an identification of cells with congruence levels. |
| 1.10 | `DualAbelianFamily.lean`: `Family`, `aη`, `dη`, `aη_comp`, `dη_comp`, `Pη`, `isDual` | The data and factorisation theorem match; the new Check has the target error R01. |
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

The addition derives its result from the sections and pinned declarations it names; it does not falsely attribute the non-affine theorem to the affine source. The local affine chart used in its lifting proof exists around the image of the closed point. The conormal module at the unit is finite free over the local base, and `𝔦² ⊆ 𝔧` is exactly what removes the quadratic term from the group law. Naturality includes maps sending the parameter to a multiple, rather than requiring equality of parameters.

### Computed adversarial pass

The rows include every sampled section, every headline and R01. `O` below is the indicated power-series ring; additive groups use additive notation. Negative controls are evaluated outside the stated hypotheses deliberately.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| Frobenius and end conventions; 1.1(a) | `p=2`, `α³=α+1` in `𝔽₈`; both ends | `φ(α)=α²+α`, `(α²+α)²=α`, whereas `a(α)=α²`; at infinity `T+T⁻² ↦ T⁻¹+T²`, and the chart coordinate `X ↦ T⁻¹ ↦ X` | Inverse Frobenius and the sign are pinned by nontrivial values. | none |
| 1.1(b),(c), completion | Coordinate `X`; map `t↦X²` as negative control | Coordinate map sends a uniformizer to `X` and induces the identity on the residue field; `t↦X²` misses coefficient `X¹=1`, hence is not onto | Hitting `X` cannot be replaced by merely mapping the maximal ideal into `(X)`. | none |
| 1.1(d),(e), jointness and pair ring | `R=ℤ/4`, `w=2`; `G=𝔾_a` | `start(2ω)=stop(2ω)=0`, but `2ω≠0`; the pair is not joint. Matching for `𝔾_a` is `x−wt∈w²R`; `x=2,t=1` gives `0∈0` | Regularity is necessary for the pullback identification, and is stated. | none |
| 1.1(e), degenerate parameters | `G=𝔾_a`, `w=0` and `w=1` | For `w=0`, endpoints coincide and matching is `x=0` with arbitrary tangent; for `w=1`, the congruence condition is membership in the unit ideal and imposes no restriction on `x` | Definition handles the zero and unit parameters without division. | none |
| 1.1(f), truncated depths and wrong lattice | `G=𝔾_a`, coordinate `t↦u⁻¹t`, gap `γ=1` | `L_j=u^(j+1)O`; cells for `j=0,1,2,3,4` are respectively `O,O,u²O,u⁴O,u⁵O`. For `j≥1`, the exponent is `min(j+1,2(j−1))` | Cells are not levels; the shallow cases explain the depth thresholds. | none |
| 1.1(g),(h), deep condition | Rank zero; rank one with the preceding grid | Rank zero gives tangent, cell, disk and both condition groups `0`. In rank one at `j=4`, the arithmetic and geometric cells have exponent `5`; coefficient inclusion sends `u⁵` to `u⁵` | Base change has the right direction and preserves the condition. | none |
| 1.10, zero-family Check | `U=Spec 𝔽_p[T,T⁻¹]`, `K=𝔽_p(T)`, trivial groups | Actual arrow: inclusion `𝔽_p[T,T⁻¹]→K` contravariantly; claimed identity: `id_K:K→K`. Actual composite with `j` is `η` | Targets differ. The generic-fibre pullback, rather than the original arrow, is an identity. | R01 |
| 1.10, Cartesian hypothesis | Positive-dimensional `A_η`, proposed `a_U=0` | Every composite through `a_U` is `0`; the required generic-fibre identification is nonzero | The supplied negative control excludes the wrong family data. | none |
| 2.2(a), completeness and graded onto | `F_n=3ⁿℤ`; same filtration on `ℤ₃`; multiplication by `3` | Partial sums are `(3ⁿ−1)/2`; the required limit is `−1/2∉ℤ` but in `ℤ₃`. On `3ⁿℤ₃/3^(n+1)ℤ₃`, multiplication by `3` is `0`, missing the class of `3ⁿ` | Separation alone is insufficient; the graded condition tests something. | none |
| 2.2(a), extension | Shell-preserving nonadditive bijection `ℝ[[t]]→ℝ[t]`, zero quotient | Filtration images and kernels agree, but the compatible sums require coefficients `(1,1,1,…)`, not a polynomial. In the additive proof `(c_n−c_i)∈f(X)` and the residual is `(c−c_n)+b_n∈G(n)` | The recorded additivity correction and translated proof are necessary and sufficient for this obstruction. | none |
| 2.2(b), domain hypothesis | `R=k[s,t]_(s,t)/(st)`, `w=a=s`, `G=𝔾_a`, tangent `t` | `0` matches `t` since `st=0`; `0∈U(s²)` but `t mod s≠0` | The finer-level equivalence would fail without the domain/regularity condition. | none |
| 2.2(c), completeness in lifting | Odd characteristic, `R=𝔽_p[t]_(t)`, equation `x²=1+t` near `x=1` | Modulo `t`, the root is `1` and derivative is `2≠0`; `1+t` has odd valuation at `t+1`, so no rational square root. Its formal root exists in `𝔽_p[[t]]` | Smoothness alone does not give a lift to an incomplete local ring. | none |
| 2.2(d), smoothness and zero parameter | `w=0`; also `μ_p` over `k[[u]]` in characteristic `p` | At `w=0`, matching is realized by `x=0` for every tangent. For `μ_p`, points over the domain are only `1`, while its tangent space is `k`; a nonzero first-order direction is not realized at `u` | Smoothness is doing work; zero parameter is harmless. | none |
| 2.2(e), tangent base change | `M=ℤ/4`, base change to `𝔽₂`; zero module | Kernel is `{0,2}=2M`; the zero module has kernel and quotient both `0` | The quotient, rather than an unjustified injection, is the claimed object. | none |
| 2.2(f), sandwich and multiplication | Grid above, `γ=1,j=4`; `G=𝔾_m` in characteristic `p` | `level_5=u⁵O=cell_4⊆u³O=level_3` for `𝔾_a`; `(1+uˡz)^p=1+u^(p l)z^p∈level_(2l)` for `p≥2` | Sandwich direction and the characteristic bound agree, including `p=2`. | none |
| 2.3(a),(b), fixed versus returning | `α²=α+1` in `𝔽₄`; finitely many periods `2,3`; unbounded coefficient degrees | `φ(α)=α²≠α`, but `φ²(α)=α`; period `6` works for the finite pair. Coefficients of degrees `2^i` have no common positive period | A series with algebraic coefficients need not be a periodic series. | none |
| 2.3(c)–(e), signals and Lang | Rank-one grid, `j=4`; `p=2`, signal `α∈𝔽₄` | `x=u⁵` has signal `1`, and is not in next cell `u⁶O`; `α−φ(α)=1`, so the Lang map hits signal `1` | The residue test separates levels and fixes the Lang sign. | none |
| 2.8(a), generality and boundary | Constant `ℤ/2`; `G=𝔾_a`, `d=0`; `K=𝔽₄,d=1` | At `j=0`, Lang has image `{0}` in a two-element group; at `j≥1`, its congruence group is `0`. For `d=0`, Lang misses `u`. For `K=𝔽₄`, `φ(α)=α²≠α` | `j≥1`, `d>0` and `e∣d` are necessary for the stated formulation. | none |
| 2.8(a), action on graded pieces | `G=𝔾_m,j=1`; rescale a graded coordinate by `α∈𝔽₄∖𝔽₂` | `(1+uz)/(1+uφz)≡1+u(z−φz) mod u²`; rescaling conjugates `φ` to `αφ(α⁻¹z)=α²φ(z)`, with value `α²≠1` at `z=1` | The naturality clause of the addition supplies the action; an unmarked group isomorphism would not. | none |
| 2.8(b), fixed descent | `G=𝔾_a`, `d=1,2` in characteristic `2` | Fixed coefficients satisfy `z²=z` or `z⁴=z`, giving respectively `𝔽₂` or `𝔽₄`; fixed series in level `j` are exactly `u^j𝔽_(2^d)[[u]]` | Both directions and restriction to levels agree. | none |
| 3.4(a),(b), arrays and uniformity | Two exponents `(1,3)`; an unbounded family of exponents | `out_1(knob)=u`, `out_2(knob)=u³`; coefficient maps give the same two series. For unbounded exponents the inverse would have unbounded negative orders, so is not in the Laurent ring of the product | Regularity is not confused with invertibility; the uniform lower bound matters. | none |
| 3.4(c), fast filter | `n>0`, fixed `a,b,C`; precision shift and halving | `a(C+b)n≥a(Cn+b)`; `n+1≤2n`; `j≥2Cn` gives `⌊j/2⌋≥Cn`. No fixed `C` makes `Cn≥2^n` for every `n` | Eventual bounds are linear and uniform, not arbitrary eventual growth. | none |
| 3.4(d), tube algebra | `p=2`, `ω²=wω`, `σ(ω)=wω`, `δω=λω` | `(wω)²=w³ω=σ(w)σ(ω)`; `δ(ω²)=2λω²=2λwω=δ(wω)`. In the fibre, `w=0` makes `σ(ω)=0` | Frobenius and derivation preserve the defining relation; the kiss kills the infinitesimal direction. | none |
| 3.4(e),(f), prescribed direction and gathering | Error `w²a`; rank-one grid with `γ=1,h=(3,4)` | Error reduces to `0 mod w²`; trace divisible by `w` reduces to `0 mod w`. Depths are `(4,5)>3γ`, with cells `u⁵O,u⁶O` and unit residue signals for `u⁵,u⁶` | Required error order and strict inequalities are consistent. | none |
| 3.5(a), bands | `u^jz`, zero row; rank zero | `row_j(u^jz)=z`, and membership in the next band is exactly `z=0`; rank-zero source and target are both `0` | Surjectivity and next-band criterion are compatible. | none |
| 3.5(b), orders in Witt quotients | `p=3`, `W₂`, `a=3+u` | `ord(a)=0`; `a²=6u+u²` has order `1`, strictly greater than `0+0`. At precision two, `3r=0` implies `r∈3W₂`; at precision one, `3·1=0` although `1≠0` | Lower-bound formulation and the extra digit of precision are correct. | none |
| 3.5(b), eventual numerical estimate | `j=16,17,18,19`; negative control `j=5` | `2⌊3j/4⌋=(24,24,26,28)` and `j+1+⌊j/4⌋=(21,22,23,24)`; at `5`, the two sides are `6<7` | The estimate must be eventual, as stated. | none |
| 3.6(a), key and block convention | `p=3,n=2,D=diag(3,1)`, vector `(3,1)` | Its key is `0`; `D(1,1)=(3,1)`. Reversing the diagonal would require the second coordinate to be divisible by `3`, which `1` is not | The digit reads the correct block. | none |
| 3.6(b)–(e), error bounds and coherence | `γ=1,n=2,C=1,j=12,h=j−γ=11`; zero place | `h−Cn=9=⌊3j/4⌋`; `2h−Cn=20≥j+1=13`; with three zero places the coherence defect is `−cast(0)` and must lie in the net | The bounds allow the two errors to vanish where used; the net absorbs the non-normalized zero lift. | none |
| 3.7(a)–(c), collar and exactness | Zero family with zero extension and zero model; equal places with zero point difference | Every collar, strip and disk is `0` for these zero data; kernels and images are both `0`. In general the defect `cast(a)−cast(b)−cast(d)` belongs to the net when `a.x−b.x=d.x` | Ship subtraction uses coherence, not unjustified additivity of the chosen tray. | none |
| 3.7(d), bounded kernel and Lang correction | Shear `(x,y)↦(x,x+y)` on `ℤ²`; `i=2`, `f=α=2` on `ℚ` | `f^d(1,0)=(1,d)` never returns. With `x=1`, defect `1=i(1/2)`; solving `w−2w=1/2` gives `w=−1/2`, and `x+i(w)=0`, fixed by `f` | Bounded-kernel hypothesis and the repaired correction through `i` both matter. | none |
| 3.7(e), uniform tails at two ends | Zero family with zero extension and zero model; two thresholds `C₀,C∞` | All nine tail laws read `0=0` or the bijection `{0}→{0}` for these zero data. For general data `C=max(C₀,C∞)` gives `j≥Cn≥C_v n` for both ends | Quantifier order permits dependence on the family/package, not on `n,j`. | none |
| 3.9, arbitrary admissible slack | Lattice `diag(u⁻¹,u²)O²` over `𝔽_p` and over its algebraic closure | Containment between `u^γO²` and `u^(−γ)O²` holds exactly for `γ≥2` on both sides; intersection of the extended lattice with rational coefficient vectors recovers the original lattice | Geometric gap descent and dependence of `C` on the chosen pair are consistent. | none |
| Addition 2.11(i)–(iii) | `w=0`; `w=ε` square-zero; `GL₂` over `k[[u]]` | At `w=0`, all `G_j=1` and tensor quotients are `0`. For square-zero `ε`, the first quotient is `Lie(G)⊗εR`. `(1+uA)(1+uB)≡1+u(A+B) mod u²`, even when `AB≠BA` | Noncommutative groups have the stated abelian graded quotient. | none |
| Addition 2.11(iii),(iv) | `G_m/ℤ₃,j=1,i=2`; `G_m/ℤ₂`, squaring | `(1+3)²−1=15 mod 27`, whereas `3+3=6`; their difference is `9≠0`. In the second case `−1≠1` but `(−1)²=1` | `i≤j` and invertibility of the integer cannot be removed. | none |
| Addition 2.11(v) | `k[[u]]→k[[v]]`, `u↦v²`, `G=G_a`, first graded piece | The class of `u` maps to `v²=0 mod v²`; the tensor map sends its coefficient to the same zero class | Naturality covers ramifying local maps, not only parameter-preserving isomorphisms. | none |
| Lean definitions | Identity transport; ideals `0` and `⊤`; zero group | `transport(id)(x)=x`; congruence at `0` is `{1}`, at `⊤` is all points; for the zero group both are singletons | Native carriers and total-function boundary values have the intended meaning. | none |

For the joint-family route in §1.1(d), I also checked the native meaning of scheme-theoretic dominance: `Mathlib/AlgebraicGeometry/Morphisms/SchemeTheoreticallyDominant.lean`, line 37, uses the ideal-sheaf kernel. Its sheaf-component injectivity result at line 73 requires quasi-compactness. An infinite family of reductions is used via the former notion/equalizer argument; it is not being asserted to satisfy the latter stronger conclusion without that hypothesis.

### Library and duplication audit

Pins read: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. In this table, paths begin inside the corresponding pinned library.

| object | declarations and locations opened | comparison |
|---|---|---|
| Adic compatible maps and surjectivity | `Mathlib/RingTheory/AdicCompletion/RingHom.lean:48`, `IsAdicComplete.liftRingHom`; `Algebra.lean:131`, `AdicCompletion.evalₐ`; `Functoriality.lean:456`, `surjective_of_mk_map_comp_surjective` | The route uses evaluations out of the completion. The target is the chart-specific identification, not another definition of completion. |
| Formal smooth lifting and finite completion | `Mathlib/RingTheory/Smooth/AdicCompletion.lean:97`, `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`; `AdicCompletion/AsTensorProduct.lean:324`, `AdicCompletion.ofTensorProductEquivOfFiniteNoetherian` | The noetherian/finite hypotheses in realization and complete quotient in lifting are present. |
| Localization and tangent duals | `Mathlib/Algebra/Module/FinitePresentation.lean:368`, `Module.FinitePresentation.exists_lift_of_isLocalizedModule`; `RingTheory/Kaehler/Basic.lean:865`, conormal exactness; `Smooth/Basic.lean:289`, `iff_split_injection`; `Kaehler/TensorProduct.lean:238`, `tensorKaehlerEquiv` | These give the stated denominator clearing, conormal identification and base-change inputs. The finite-free hypothesis legitimizes dual base change. |
| Abelian groups as modules | `Mathlib/Algebra/Module/Submodule/Lattice.lean:412`, `AddSubgroup.toIntSubmodule`; `Algebra/Module/LinearMap/Defs.lean:708`, `AddMonoidHom.toIntLinearMap` | Same underlying sets and functions, so the dictionary loses no hypotheses. |
| Complete filtrations | `TauCeti/LinearAlgebra/Submodule/CompleteFiltration.lean:104`, `IsCompleteFiltration`; lines 120 and 174, `comp_add_right`, `surjOn`; `TauCeti/RingTheory/AdicCompletion/CompleteFiltration.lean:33`, `isCompleteFiltration_pow_smul_top` | Already-owned completeness and onto statements are cited. `surjOn` requires only separation on the target, as the README explains. Cofinal change and extension are not these declarations. |
| Affine congruence groups | `TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/Basic.lean:206`, separated intersection; `Quotient.lean:254`, lifting, and line 264, `TauCeti.HopfAlgebra.congruenceQuotientEquiv` | These have a Hopf-algebra/affine carrier and do not already state the non-affine supplier unit. |
| Charts and local points | `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveLine/Basic.lean:405`, `polynomialChartι`; `Scaling.lean:281`, `torusInclusion`, and its open-immersion and dominance instances; `Mathlib/AlgebraicGeometry/Stalk.lean:390`, `SpecToEquivOfLocalRing`; `RingTheory/LaurentSeries.lean:1033`, `ratfuncAdicComplRingEquiv` | Existing projective line and completion are used; end coordinates and their marked compatibility remain the target. |
| Available tangent and Lang results | `TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean:61`, tangent carrier and module constructions later in the file; `GroupScheme/Lang/Surjective.lean:105`, `surjective_langMap` | A functor tangent space is not the entire ring-varying tangent/grid/matching interface. The Lang result concerns geometrically connected groups over a finite field, not congruence levels over the power-series base. |

The object search included main, the supplied open heads and board texts, using the roadmap search service as well as the pinned files. The nearest broader owners were opened: `TauCetiRoadmap/AlgebraicCurves/README.md:750` (§5.7, general completions), `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md:862` and 873 (§§1.15a–b, commutative formal groups over a complete DVR), `TauCetiRoadmap/ReductiveGroupsPartII/README.md:416` and 4871 (§§RG2.0.3 and RG2.3.7, affine congruence groups and ordinary/pro-algebraic Lang), and `TauCetiRoadmap/GeometricSatakeAndFusion/README.md:323` (§0.11, positive-loop congruence v-sheaves for split reductive groups). Their extra structure and different bases do not duplicate the non-affine local-ring unit or the marked cells and disks. The elliptic reduction filtration in NeronModelsAndSemistableAbelianVarieties §2.6 and the pinching theorem in its Part II §1.1 remain comparisons, not re-planned generic constructions.

No conflicting head, removed cited id or second copy of this roadmap was found in the supplied overlap data and the texts read. The addition follows the existing Layer 2 material and the §2.10 unit carried by NeronModelsAndHeights; §2.11 is not a second adder's occupied id. The six board-only family suppliers were read as designs, not misrepresented as available final package heads.

Overlap check: read NeronModelsAndHeights (PR 9780), DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR 8864), ActivationOfProjectedProductsPartV (PR 8490), ActivationOfProjectedProductsPartIV (PR 9036), and DivisorClassesOnSurfacesOverFiniteFieldsPartII (PR 8589); the first owns the base line/window and Néron models, Part III owns bases/places/completions, Part II owns field-group and line-class foundations, and this Part VII owns marked end charts/cells/disks and deep tails. Activation Parts IV–V share words such as fleet and bank but no mathematical object. The other two closest-roadmap lists contain no entries.

### Supplier order and section resolution

The two required checks returned:

```text
depcheck: 161 roadmaps, 1044 edges, 0 problem(s)
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against a74223d1fb64 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

I also read the Needs lines and the supplier contracts. The pass is not inferred merely from these outputs: in particular, the checker does not certify the unavailable package heads of the board-only suppliers. In the table, “design” means the actual `packages/<name>/design/README.md` read in this checkout. “Open” means the indicated supplied roadmap head, with section numbers checked there. Repeated full names followed by one bare id do not contain the unsafe multi-id list pattern described in the rubric.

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

The additional comparison citations resolve to the sections listed in the duplication audit. TransferToTheTorus is not used as a supplier: §1.10 has moved the needed family notion earlier, at the generality of any base and window, and records where it belongs. The supplied package index contains no additional package heads; this is not evidence that those suppliers do not exist.

### Lean acceptance test and headline coverage

From the pinned content checkout, `lake env lean` on `packages/CrystalsAndSyntomicWindowsPartVII/Suggested.lean` exited successfully. Its only warning was the intended `sorry` in `level_lang`. No Tau Ceti import required building. A separate copy with `#check @` for all four declarations also elaborated; no required binder disappeared. The actual statement retains prime characteristic, finite `K`, algebraically closed `k`, the cardinality equation, `d>0`, `e∣d`, coefficient characterization of `τ`, commutative group-object structure, smoothness, separation, quasi-compactness and `j≥1`. Smoothness plus quasi-compactness expresses the finite-type condition in the prose.

The three helper definitions have real bodies on native carriers. The coefficient equation fixes `τ` uniquely because Frobenius is injective in a field; it is not a free predicate standing for the conclusion. All four names occur in the README, including `pointOver` at line 735. Other mathematical labels in code spans are locally defined notation or source locators, not a claimed catalogue of implemented declarations.

| headline from the Summary | Lean coverage |
|---|---|
| Deep tails, §3.7(e) | Explicitly identified as not statable: missing package/model, Selmer-condition, reduced-lift and tail carriers. |
| Deep tails for every admissible slack, §3.9 | Explicitly identified with the same missing carriers; the README retains the distinguished-choice theorem separately. |
| Cells between levels, complete with invertible scalar action, §2.2(f) | Explicitly identified as not statable: ring-varying tangent module/transport, grid and matching interface. |
| Lang on geometric disks, §2.3(e) | Explicitly identified as not statable: family, marked tangent basis, grid and disk. |
| Lang on congruence levels, §2.8(a) | Stated as `level_lang` on `Over (Spec K[[u]])`. |

There is one sorried theorem. On copies, replacing its proof by `simp`, by `rfl`, and by `infer_instance` failed respectively with no progress, an inappropriate equality goal, and a non-typeclass goal. The library candidates were compared by object, including the existing finite-field group-scheme Lang theorem; none is a single lemma proving this formal-level statement. There is no padding theorem to delete and no weakened substitute for the unstatable headlines.

### Downstream-use check

The chosen statements are the deep-tail input used by FunctionFieldLeadingTermsPartIII and PartIV, its arbitrary-slack form used with the deep-local-condition construction, and the native congruence-level theorem. Their use is supported by this README's Summary and consumer section, the filed FunctionFieldLeadingTerms texts, and OAI26lib's assembly term; no claim is made to have compiled those consumers.

Downstream use: deep tails, 8 clauses: prime and two ends → Conventions and NeronModelsAndHeights §1.1; family with generic-fibre identification → §1.10; universal extension and model → AbelianDualityAndLiftingPartII §§1.2(c), 3.5(e); package and induced tangent basis → CrystalsAndSyntomicWindowsPartIV §3.4(e); deep condition → §1.1(h); all tail-side laws → §3.7(a)–(e) and CrystalsAndSyntomicWindowsPartVI §3.7(a); one constant for both ends and every positive precision → §§3.4(c), 3.7(e); input to the window comparison → CrystalsAndSyntomicWindowsPartVI §3.7(e). The providers available only as designs are identified in the table above.

Downstream use: every admissible slack, 5 clauses: arbitrary fixed pair of geometric gaps → §§1.1(f), 3.9; the resulting Selmer condition → §1.1(h); invariance of the construction under that choice → §§3.4–3.7 and the geometric-gap use in §3.6(a); only geometric groups enter Tail → CrystalsAndSyntomicWindowsPartVI §3.7(a), confirmed by OAI26lib `SyntomicCohomology/Tail.lean`; `∃ C(γ), ∀ n>0, ∀ j≥Cn` → §§3.4(c), 3.9. This gives exactly the quantifier order needed; it does not assert uniformity in all gap choices.

Downstream use: Lang on congruence levels, 6 clauses: native finite-field algebra and power-series points → `pointOver`; transport fixing the base → `transport` and `e∣d`; level → `congruenceLevel`; natural graded action → supplier §2.11(iii),(v) and the Lie-bundle addition; onto on graded pieces → the polynomial argument in §2.8(a); passage to the complete level → §2.2(a) and supplier §2.11(ii). The actual native signature elaborates with these hypotheses; no additional hidden condition was needed.

### Filed text comparison

The specification is the filed text of board issue 45407. Its seven numbered sections, statuses, quantifier orders and supplier citations were compared. The change in section ids follows the stated part/layer numbering; moving a prerequisite to its actual owner is distinguished from substituting another result.

| filed section | location now | result |
|---|---|---|
| §1(a)–(h), and the congruence-filtration addition | §1.1(a)–(h), §1.10 and supplier §2.11 | Reworded; family prerequisite carried in §1.10 with its intended home named. Addition (i)–(iv) retained; naturality is added. End completion and its marked chart maps are retained. |
| §2(a)–(f) | §2.2(a)–(f) | Reworded; corrected: F01 in the recorded design repair, requiring both maps in the extension criterion to be additive. The same nonadditive shell-bijection witness still refutes the uncorrected form. Pinned completeness/onto statements are carried by citation. |
| §3(a)–(e) | §2.3(a)–(e) | Reworded, T1 retained; ordinary Lang stays a comparison and is not substituted for disk Lang. |
| §4(a)–(f) | §3.4(a)–(f) | Reworded, T2 retained, including the uniform array bound, first-order lift and strict gathering inequality. |
| §5(a)–(b) | §3.5(a)–(b) | Reworded; corrected: F04 in the recorded design repair, product orders supply a lower bound. The `W₂`, `3+u` witness still distinguishes the two formulations. |
| §6(a)–(e) | §3.6(a)–(e) | Reworded, T2 retained; accurate tray with eventual fidelity/coherence remains the target. |
| §7(a)–(e) | §3.7(a)–(e) | Reworded; corrected: F06 in the recorded design repair, typed Lang correction through `i`. The closed TailPackage instance and its unconditional status remain as filed. |

The end goal in the filed motivation is carried in the opening Summary, through the window comparison and FunctionFieldLeadingTerms to the named BSD input. The additional general results have not displaced the filed headlines.

Filed text: 7 sections compared; departures: none.

### Source independence and scope

Compared the sampled source-bearing statements with their source signatures and surrounding text, and separately compared 16 prose passages: chart description, completion route, joint-point gluing, pair ring, family definition, filtration extension route, smooth lifting, fixed/returning distinction, Lang literature remark, fleet description, tube calculation, row correction, picture definition, collar route, arbitrary-slack explanation and the Lean module docstring. No copied prose or clause-by-clause paraphrase of a source exposition was found; shared formulas and names specify the mathematical objects. There is no copied table, exercise collection or numerical dataset. The sole theorem signature does not reproduce an external formalization's name and binders.

The code source has a module arrangement rather than a book table of contents. Its import/module organization was compared with the three mathematical layers. The dependency chain from matching/grids to cells, then signals, estimates and collar exactness forces the order; §1.10 and the general §§2.8, 3.9 also have no matching place in a run of the source's sections. The preprint's contents and §13.2.2 concern a much larger proof, not these three layers.

Source independence: 16 additional prose passages and the seeded locator passages compared with 2 sources; no copied prose found. Largest share OAI26lib, 39 of 40 inline source-bearing locator blocks, counting a grouped file/declaration citation as one and excluding the bibliography. Module organization compared with OAI26lib and contents with OAI26TCD: the mathematical dependencies explain the order.

Research link: The README connects the tail construction to the characteristic-primary Selmer/window comparison and the BSD assembly in OpenAI (2026). OAI26lib `ExactResolution.lean` supplies TailPackage, used by `Assembly/BirchSwinnertonDyer.lean`; OAI26TCD §13.2.2 also connects the Frobenius argument to Lang's theorem.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal-development source's non-refereed publication and authorship status. Its algebraic geometry and function-field arithmetic meet the field test; the closed TailPackage instance and BSD assembly give the research connection. The added generalities derive from those constructions and standard smooth-group congruence theory.

## Beyond the filed text

The additions are: an explicit general family-over-window definition and factorisation theorem (§1.10); coordinate-preserving uniqueness at the end (§1.1(c)); the general finite-field congruence-level Lang and descent theorem (§2.8); tails for every admissible pair of gaps (§3.9); naturality of the general supplier quotient (§2.11(v)); the native Lean statement of level Lang; and the added negative controls. They were reviewed on their own merits. R01 concerns an added Check, not a required departure from the filed statement.

## Not verifiable

- The external OpenAI development was read at the recorded commit, not built. The closed terms and their declared assumptions were inspected; the report does not independently certify their kernel checking or the larger BSD proof.
- For CrystalsAndSyntomicWindows, its Parts III, IV and VI, AbelianDualityAndLifting and its Part II, the supplied checkout exposes the cited design texts but no final package README/Suggested.lean heads, and the supplied package-head index adds none. Their contracts resolve in the designs read, but drift between those designs and an unavailable package head cannot be excluded. NeronModelsAndHeights and the two DivisorClasses suppliers were read at their supplied open heads.
- The missing carriers prevent a native Lean probe of the tail or disk headline itself. The full native probe is the congruence-level theorem; coverage of the other statements is by the explicit source and supplier comparisons above.

Automatic checks set aside as false positives: the six unresolved-name leads for the board-only family suppliers do not establish nonexistent owners; their available design sections are identified above. No dependency- or section-check error was suppressed.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "46563bf61b1db9753fb1c2b8ab8464c32b20ddf6", "job": "REV-PKG-CrystalsAndSyntomicWindowsPartVII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
