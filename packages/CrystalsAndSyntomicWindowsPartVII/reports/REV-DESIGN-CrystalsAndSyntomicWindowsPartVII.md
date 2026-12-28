<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48210#issuecomment-8137524101 -->
Review (codex) of e23d770

Verdict: needs_changes

**Source independence:** 14 passage comparisons with 2 sources; no copied expression found. Largest share OAI26lib, 39 of 40 inline citation groups, counting the repeated references within the single Lang discussion as one paper citation. Contents compared with OAI26lib’s module headings/imports and OAI26TCD’s contents: organization follows the stated construction dependencies, not a source chapter sequence. No source table, figure, example list or numerical dataset is reused.

**Research link:** OpenAI (2026), OAI26lib OverconvergentLifts/ExactResolution.lean and Assembly/BirchSwinnertonDyer.lean, uses these deep tails to discharge the tail hypothesis of the function-field syntomic comparison and feed the BSD assembly. OAI26TCD §13.2.2 independently explains the finite-field Lang input; it does not contain the disk construction.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by ... the OpenAI mathematics collection,” covers the unrefereed formal source and its use in the new-result proof. The subject is arithmetic geometry; Package.lean and ExactResolution.lean carry the central headline and construction. The lowest layer meets native completions, schemes and affine congruence groups. The source is OpenAI (2026), not a verified journal publication.

1. **F01** (P2) The two negative Checks over arbitrary rings fail over the zero ring.

   These Checks reject valid instances admitted by the standing convention that rings are commutative rings with identity, without a nontriviality assumption. In the chart Check of 1.1(a), line 165, take the zero ring: `T⁻¹ = 0`, and this is the image of the zero power series. In the grid Check of 1.1(f), lines 292–295, take the same coefficient ring and the one-coordinate additive group: its tangent module, Laurent series module and coordinate map are zero, so every gap condition, including gap 0, holds. The assertion “not gap 0” is false. The corresponding plan tests occur at lines 44 and 190.

   Restrict these two negative-control examples to a nonzero ring; keep the theorems at their stated generality. With a nonzero ring, the coefficient of `T⁻¹` is `1 ≠ 0`, so it cannot be the image of a power series, and the vector with coordinate `u⁻¹` witnesses failure of gap 0. This is a change to the Checks, not to the filed statements.

2. **F02** (P2) The arithmetic disk need not be nonzero.

   The negative Check of 2.3, lines 618–619, asserts that Lang surjectivity fails on the arithmetic disk because that disk is nonzero. The permitted zero abelian family has empty tangent index set, every cell and disk is zero, and `x − φ^d(x)` is the map `0 → 0`, which is onto. The README itself uses precisely that family in 1.1(h) and 3.7(e), lines 339–341 and 1018–1020. The plan repeats the negative assertion in target 2.3.e.

   Make this a specified nonzero example, for instance a constant positive-dimensional abelian family, with a gap and `j > 3γ`. Its arithmetic signal space has a nonzero vector, and signal surjectivity in 2.3(c) supplies a nonzero disk element. Frobenius is the identity there, so the Lang map has image `{0}` and really does miss that element. Leave the geometric Lang theorem and its zero-family case unchanged.

3. **F03** (P2) The correction theorem remains true when the upper precision is one.

   The second sentence of the correction Check in 3.5(b), lines 850–852, incorrectly says that the reduction statement fails at `n + 1 = 1`. Then `n = 0`, and the target is `W_0 = W/(1) = 0`. Every `r ∈ W_1` satisfies `3r = 0`, and every such `r` reduces to zero in `W_0`, exactly as the theorem requires. OAI26lib, OverconvergentLifts/Row.lean, `drop_zero`, lines 49–53, quantifies over all natural `n`; Waves.lean, `Insertion.correct`, lines 94–108, likewise has no positive-`n` requirement.

   Replace the claimed failure by the failure of staying at the same precision: in `W_1` at `p = 3`, `3·1 = 0` but `1 ≠ 0`. This explains why the conclusion lowers precision, and it remains compatible with the valid boundary case `W_1 → W_0`.

4. **F04** (P2) Orders over truncated Witt vectors are only superadditive under multiplication.

   The route of 3.5(b), line 844, says that orders add under products, which is false for the coefficient rings used by that section. In the copy of `ℤ/9` inside `W_2(k̄)` for `p = 3`, put `a = 3 + u`. Then `ord(a) = 0`, whereas `a² = 6u + u²` has order 1: `1 ≠ 0 + 0`. Thus an implementation cannot use the asserted equality. The source uses the sufficient lower-bound law instead: OAI26lib, OverconvergentLifts/Waves.lean, `matrix_estimate`, lines 37–45, combines `HasOrder` bounds by multiplication and weakens the resulting bound.

   Write “lower bounds for orders add under products” in this route. On the same example the required inequality is `1 ≥ 0`, so all the subsequent matrix estimates retain their stated form. The same wording occurs in the filed text, §5 of board issue 45407: this finding corrects that mathematical claim, rather than asking the design to depart silently from it.

5. **F05** (P2) Two plan prerequisites point to Laurent rings instead of Lie base change.

   An implementer following the plan would be scheduled against a supplier section that does not provide the input those targets use. Targets 2.2.e and 2.8.a name `NeronModelsAndHeights §1.1(a)` at plan lines 348 and 511. The README’s own contract, lines 1224–1227, assigns Laurent rings and end maps to that section, and the finite locally free Lie bundle and its base change to addition (A3). The routes at README lines 474–478 and 638–642 explicitly use (A3). This distinction is also present in the supplier’s filed text, §1(a) and addition (A3), board issue 45398.

   Change those two plan prerequisite entries to `NeronModelsAndHeights` addition (A3), consistently with the README. This repairs the internal contract mismatch; it does not certify an unavailable supplier design or request that this design write the supplier addition now.

6. **F06** (P2) The Lang correction equation omits the map from the kernel parameter group.

   The route of 3.7(d), lines 977–978, asks for `w − α^d(w) = f^d(x) − x`, although its left side belongs to `Z` and its right side to `X`; the hypothesis provides a homomorphism `i : Z → X`, not an identification. Even when both carriers are `ℚ`, the displayed equation can be wrong. Take `A′ = X = Z = ℚ`, `g : X → 0`, `B = ℚ`, `i(z) = 2z`, and `f = α = (2·)`. All Lang maps on `B` are onto because `1 − 2^d ≠ 0` for `d > 0`. For the chosen lift `x = 1` and `d = 1`, the defect is 1. Its lift through `i` is `z = 1/2`, so the correct solution is `w = −1/2`, with `w − α(w) = 1/2`, not 1, and `x + i(w) = 0` is periodic. Solving the displayed equation instead gives `w = −1` and `x + i(w) = −1`, which is not periodic under multiplication by 2.

   State the two operations separately: choose `z ∈ B` with `i(z) = f^d(x) − x`; choose `w ∈ B` with `w − α^d(w) = z`; replace `x` by `x + i(w)`. OAI26lib, OverconvergentLifts/Return.lean, `per_lang`, lines 82–88, makes exactly these choices. This omission is also in the filed text, §7(d) of board issue 45407; the theorem itself and its hypotheses are carried correctly.

7. **F07** (P2) The complete-filtration carrier and graded-onto theorem already exist at the pin.

   Section 2.2(a), lines 377–400, and the acceptance-test plan at lines 135–141 would rebuild a generic API that pinned Tau Ceti already supplies. `TauCeti.IsCompleteFiltration` in `TauCeti/LinearAlgebra/Submodule/CompleteFiltration.lean:104` has precisely the decreasing, separated and sequential-limit fields. Its `comp_add_right` at line 120 supplies passage to later starting indices, and its `surjOn` at line 174 is the graded-onto criterion. The fact that the library uses modules does not exclude these abelian groups: Mathlib’s `AddSubgroup.toIntSubmodule` (`Mathlib/Algebra/Module/Submodule/Lattice.lean:412`) and `AddMonoidHom.toIntLinearMap` (`Mathlib/Algebra/Module/LinearMap/Defs.lean:708`) give the same subgroups and maps over `ℤ`.

   For the exact subgroup form in the README, apply `surjOn` to the source filtration `F(n+i)` and target filtration `B ∩ G(n+i)`. The hypothesis `f(X) ⊆ B` puts both the image and each correction residual in B; separatedness is inherited from G. The native conclusion is exactly `f(F(i)) ⊇ B ∩ G(i)`. For example, with i=2 and `F(n)=G(n)=3ⁿℤ₃`, the shifted native groups begin `9ℤ₃,27ℤ₃`, and the identity map has image `9ℤ₃`, identical to the filed conclusion at i=2. There is no extra finiteness or topology hypothesis in the native theorem.

   Use the native carrier through this simple integer-module/index-shift adapter, cite the existing graded-onto and tail-shift theorems in 2.2(a) and the supplier contracts, and keep only genuinely additional results as new targets. Preserve the filed statements as citations of these declarations; do not discard the cofinality or extension statements merely because some of the API exists. Remove the duplicated graded-onto theorem from the proposed list of new acceptance-test theorems. This is a duplication repair, not permission to delete a filed result.

**Summary.** Changes are needed because the complete-filtration carrier and graded-onto theorem duplicate pinned Tau Ceti, several Checks and explanatory claims are false, and two plan prerequisites name the wrong supplier section. The sampled source signatures support the principal construction, including the unconditional instance of deep tails; the general congruence-filtration addition is appropriately planned at design stage. There are seven P2 findings, two small corrections and one format note; verification of eight family suppliers remains limited to their filed targets because their design heads were unavailable.

Throughout this report, README line numbers refer to `packages/CrystalsAndSyntomicWindowsPartVII/design/README.md`, and plan line numbers to `packages/CrystalsAndSyntomicWindowsPartVII/design/plan.json`. OAI26lib filenames are relative to `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. Source line numbers below identify the line-numbered extraction, not printed pages. No earlier review or maintainer note was supplied.

## C01 — The consumer description obscures the allowed dependence on the slack.

The downstream-consumer sentence at lines 1088–1089 describes 3.9 as having a constant that “depends on no choice”. Section 3.9, lines 1032–1036, instead quantifies over a pair `γ` and then chooses `C` depending on it. Say that 3.9 removes the need for a distinguished choice of slack, while its bound may depend on the chosen pair. This makes the consumer description agree with the theorem without asserting a uniform bound over all gaps.

## C02 — The identity and zero-subgroup Check does not test the graded-onto criterion.

In 2.2(a), line 406, the identity example follows without the graded hypothesis, and for `B = 0` the only target is `y = 0`, lifted by `x = 0`; the conclusion is automatic, not empty. This Check may be labelled as a boundary case. A useful contrasting calculation would be multiplication by 3 on `ℤ₃` with `F(n) = G(n) = 3ⁿℤ₃`: on `F(n)/F(n+1)` its image is zero, so the graded-onto hypothesis fails and `3ⁿ` has no preimage in `F(n)`. The existing completeness counterexample with `ℤ` can stay.

## N01 — The numbering explanation retains filing terminology.

The conventions paragraph at lines 112–115 repeatedly says “filed”. The correspondence belongs in the review’s fidelity record; the mathematical document can describe its numbering without process terminology. No change to any section id or to the document’s layout is requested.

## Verified sound

The review covered all 40 plan targets, all nine sampled sections, the single planned supplier addition, the two source entries, and the seven numbered sections of the filed text. The conclusions below concern the inspected statements and sources, with the supplier-head limitations listed separately. Finite computations are negative controls and convention tests, not substitutes for proofs of the general theorems.

The main headline remains `∃ C, ∀ n > 0, ∀ j ≥ Cn, Tail(c, deep_b(j), n, j)`, with `C` allowed to depend on the family and package. OAI26lib, OverconvergentLifts/Package.lean, `TailPackage`, lines 20–23, has those quantifiers. ExactResolution.lean, lines 87–125, constructs the tail sides and supplies the instance, rather than assuming a deep-tail class. SyntomicCohomology/Tail.lean supplies the actual fields of the tail side. Assembly/BirchSwinnertonDyer.lean uses the resulting instance in the final assembly. Nothing here proves finite Tate–Shafarevich groups or BSD independently of the other named inputs.

The design retains all primes, including 2 and 3, arbitrary admissible gap constants, non-affine smooth groups in its planned addition, and the distinction between cells and congruence levels. It does not substitute an elliptic, affine or good-reduction case for the general result. It imports the other Parts’ constructions by name rather than planning them again. I found no computational algorithm, copied source passage, machine path, sorry-defined datum or `set_option` in the reviewed design. There is no `Suggested.lean` in this design: Lean-specific padding, import and elaborated-binder checks therefore have no declarations to test at this stage.

### Source verification

All cited formal-library files were readable through the sources service: 45 files under the existing OAI26lib key, at the recorded commit. No additional work or manifest key was needed. No locator was marked unverified in the design. The additions explicitly described as written here were checked as derivations, not certified as existing source declarations.

| sampled section | locators opened and what they establish | limits or correction |
| --- | --- | --- |
| 1.1 | GlobalFunctionFields/Chart.lean (`toLaur`, `chart_j`, `chart_pullback`, `map_pullback`, `iota_toLaur`); Lift.lean (`exists_completion_factor`, `Base.V.lift_completion`); LineLocal.lean (`dvr_powerSeries_bijective`, end-point and completion maps); SelmerFiltrations/Point.lean (`Joint` and point gluing); Pair.lean, Cell.lean and Defs.lean for pair paths, cells, paths, slack and deep conditions. Sign, regularity, local-ring and gap hypotheses agree. | The uniqueness clause is expressly additional. R01 concerns added Checks, not a source theorem. |
| 2.2 | Complete.lean (`Complete`, `cofinal`, `onto_subgroup`, `onto`, `map`, `extension`); Matches.lean, Finer.lean, Hensel.lean, Realize.lean, Cauchy.lean; CoherentSheaves/CutPush.lean; Absorb.lean, Grid.lean and Depth.lean. Checked local-domain versus smoothness hypotheses, finite presentation, `3γ < j`, and reduction of the tangent vector. | The non-affine congruence theorem is the planned supplier addition. C02 concerns a Check; R05 the plan pointer. |
| 2.3 | SelmerComplexes/Fixed.lean (`fixed_φk`, `fixed_φL`); SelmerFiltrations/Periodic.lean; Disk.lean (`disk_complete`, `signal_surj`, `Signal.next`, `Signal.unique`, `disk_fixed`, `disk_lang`). `disk_fixed` needs both gaps; `disk_lang` needs the geometric gap and positive iterate. | R02 is an added negative Check. |
| 2.8 | The displayed derivation uses 2.2(a), the planned smooth-group filtration and scalar Lang on each Lie graded piece; Disk.lean and Fixed.lean provide the model for the argument. Checked `d ≥ 1`, `e` dividing `d`, and `j ≥ 1` in the README. | No source declaration claims this exact non-affine `𝔽_q[[u]]` statement. The README correctly says it is written here. |
| 3.4 | Ocean.lean, Array.lean, Fleet.lean and LaurentSeries/Bound.lean; Fast.lean; Tube.lean, Kiss.lean, Germ.lean, Lift.lean, Gather.lean. Checked the uniform coordinate bound, `σ(ω) = w^(p−1)ω`, derivative weight, regularity, near-kernel divisibility and gathering condition `h_i > 2γ`. | The quantifiers in Fast.lean are `∀ a,b,C, eventually ...`, with a bound depending on these fixed constants. That is the reading used here. |
| 3.5 | Row.lean (`band_complete`, `band_lang`, `drop_zero`) and Waves.lean (`matrix_estimate`, `band_sig`, `matrix_gain`, `Insertion.correct`, `θ_insert`, `bot_gain`, `bot_bij`). Checked finite matrix index, loss from precision `n+1` to `n`, and the floor inequalities. | R03 and R04 correct commentary, while the stated correction and order estimates agree with the source. |
| 3.6 | Picture.lean (`Reads`, `Place`, `Tray`, `Accurate`, `Fidelity`, `Coherent`); Reindex.lean; Error.lean; Launch.lean (`launch`); Coherence.lean (`diff_fleet`, `coherent` and the concluding tray result). Checked the digit restriction `n > 0` and that eventual faithfulness/coherence quantify over every relevant place. | The bounds in Error.lean depend on the chosen fleet element; no uniformity over every such element is asserted. |
| 3.7 | Collar.lean, Exact.lean, Return.lean, Enter.lean, ExactResolution.lean (`side`, the `TailPackage` instance), Package.lean (`TailPackage`); SyntomicCohomology/Tail.lean. Checked Good/Steady hypotheses, the extra precision for exactness and injectivity, periodic descent, and every tail-side field. | R06 corrects the route’s missing application of `i`. No deep-tail class is an input to the instance. |
| 3.9 | Picture.lean (`r`, `gap`), the uses of the gap in Gather/Launch/Coherence/ExactResolution, and SyntomicCohomology/Tail.lean (`Tail`). The construction needs the chosen geometric gaps and eventual `3γ_v < j`; `Tail` reads the geometric condition. | This is a parameterised proof adaptation, not a source declaration. The original chosen-slack headline remains separately stated. |

OAI26TCD was opened at §13.2.2, proof of Lemma 13.7, printed p. 67 (extraction lines 3309–3335). It invokes Lang for a connected finite-field group and cites its reference [45, Theorem 1]; it does not state a disk theorem. Its bibliography identifies [45] as Lang, *American Journal of Mathematics* 78 (1956), 555–563. This checks the README’s attribution through the manuscript, not an independent reading of Lang’s article. The formal-library locators use filenames and declaration names, rather than treating extraction-page markers as printed page numbers.

### Computed adversarial pass

The entries labelled “source” also rely on the opened signatures above; the numerical tests do not purport to construct an arbitrary crystal package. In the rows on conditional package interfaces, zero-package tests and the stated scalar identities are distinguished from the general source proof.

| statement | instance or convention tested | computed values on the two sides | result / change |
| --- | --- | --- | --- |
| Frobenius convention | `p=2`, `α³=α+1` in `𝔽₈` | arithmetic image `α²`; inverse image `α⁴=α²+α`; squaring the latter gives `α` | Correct inverse convention. |
| End convention | `T+T⁻²`, end infinity | image `T⁻¹+T²`; reversing twice returns `T+T⁻²` | Correct sign. |
| 1.1(a), charts | infinity chart; also zero coefficient ring | matching end sends `X→T⁻¹→T`; over the zero ring both `T⁻¹` and the image of 0 equal 0 | Chart identity correct; negative Check R01. |
| 1.1(b), completion | `k[[t]]→k[[X]]`, `t→X²`; zero ideal | residue map is identity, image has zero coefficient of `X`, so `X` is missed; completion at 0 is the original ring | The “hits X” condition matters; no spurious nonzero-ideal requirement. |
| 1.1(c), end completion | charts at 0 and infinity | chart parameter maps to `X` in both; global `T` maps respectively to `X` and `X⁻¹` in fraction fields | Matches the marked local-field comparison. |
| 1.1(d), joint maps | `R=ℤ/4`, `w=2`, element `2ω` in Pair | start and stop are both 0, but the coefficient pair `(0,2)` is nonzero | Shows why this pair is not joint without regularity; no unrestricted jointness asserted. |
| 1.1(e), matching | additive group; `w=0`, `w=1`; multiplicative first order | additive matching means `x−wv∈w²R`; at 0 this is `x=0`, at 1 it imposes no condition; `(1+w a)(1+w b)≡1+w(a+b) mod w²` | Correct directions and first-order law. |
| 1.1(f), grid/cell | additive group with coordinate `u⁻¹`; `j=0,1,2,3` | over a field, cells are respectively `O,O,u²O,u⁴O`; at `j≥3` the formula gives `u^(j+1)O`; over the zero ring gaps 0 and 1 both hold | Natural subtraction is accounted for; R01. |
| 1.1(g), gaps and base path | rank-one lattice `uO⊂K`; scalar extension | gap inequalities are `u^γO⊂uO⊂u^(−γ)O`, true exactly for `γ≥1`; the same exponents result after extending the coefficient field | Compatible arithmetic/geometric gap conventions. |
| 1.1(h), deep condition | zero family | arithmetic disk `0`, geometric disk `0`, preimage under expansion `0` | The definition includes the zero family; relevant to R02. |
| 2.2(a), completeness and onto | `3ⁿℤ₃` versus `3ⁿℤ`; identity and multiplication by 3 | partial sums `1+3+...+3^(n−1)` have limit `−1/2∈ℤ₃`, not in `ℤ`; identity induces 1 on each graded piece, multiplication by 3 induces 0 | Completeness and graded surjectivity are genuine conditions; C02 and the native ownership correction R07. |
| 2.2(b), finer matching | additive group, `R=k[[u]]`, `w=u²`, `a=u` | with `v=1`, `x=u²` is not in `u³O` and `v mod u=1`; with `v=u`, `x=u³` is in `u³O` and `v mod u=0` | Both directions of the finer criterion agree. |
| 2.2(c), smooth lift | odd characteristic, `x²=1+t` over `𝔽_p[t]_(t)` | residue solution is 1; in the completion a root begins `1+t/2−t²/8+...`; in the rational function field the simple zero of `1+t` prevents a square root | Completeness cannot be discarded; denominators used only at odd p. |
| 2.2(d), realization | additive group, `w=u`, tangent `v=1` | pair element `ω` has start 0, stop `u`, and tangent `ε`; its coefficients map to the prescribed direction 1 | Genuine nonzero realization, consistent with the kernel `(u)Pair`. |
| 2.2(e), base change | `M=R²`, `R→R/(u)` | kernel is `uR²`, quotient `(R/(u))²`; `(u,0)` dies and `(1,0)` does not | Kernel formula correct; supplier pointer R05. |
| 2.2(f), absorption, sandwich, cells | rank-one lattice `uO`, `γ=1`, `j=4` | absorb denominator `u⁻²` after multiplying by `u^n` exactly for `n≥2`; sandwich is `u⁵O⊂cell_1(4)=u⁵O⊂u³O`; next quotient is `u⁵O/u⁶O≅k` | Correct exponents and strict depth bound. Multiplication by 2 is invertible at p=3, zero on the additive cell at p=2. |
| 2.3(a), fixed field | `p=2`, `α²=α+1` in `𝔽₄` | `φ(α)=α+1≠α`; `φ(0)=0`, `φ(1)=1` | Fixed scalars are `𝔽₂`. |
| 2.3(b), common periods | periods 2 and 3; coefficients of degrees `2^i` | iterate 6 fixes both finite-set elements; no positive integer is divisible by every `2^i` | Finite simultaneous periods do not imply periodicity of an arbitrary series. |
| 2.3(c), signals | identity grid for additive comparison, `γ=0`, `j=1` | `u+u²` has signal 1 and is not in depth 2; `u²` has signal 0 and is in depth 2 | Next-level iff and uniqueness exclude a zero signal map. |
| 2.3(d), descent | signals over `𝔽₄/𝔽₂` | signal 1 is fixed; signal `α` has image `α+1` | Fixed-signal descent has the correct Frobenius direction; source supplies lifting between disk levels. |
| 2.3(e), disk Lang | `p=2`, scalar `α∈𝔽₄`; zero family | `α−φ(α)=1`, so scalar Lang hits 1; on the zero arithmetic disk its image is the entire zero disk | Geometric route sound; R02 fixes the arithmetic non-example. |
| 2.8(a), level Lang | `G_m`, `j=1`; constant `ℤ/2`, `j=0` | `(1+uz)/(1+uφ^d z)≡1+u(z−φ^d z) mod u²`; on constant `ℤ/2`, image of Lang is `{0}` versus target `{0,1}` | Graded calculation works at p=2; `j≥1` is essential. |
| 2.8(b), fixed levels | additive group, coefficients in `𝔽_(p^d)` | `φ^d(Σa_i u^i)=Σa_i u^i` exactly when every `a_i^(p^d)=a_i`; coefficients below j remain zero on both sides | Fixed subring and level restriction agree. |
| 3.4(a), sea and twist | `u^m` at the two ends | `δ_0(u^m)=m u^m`, `δ_∞(u^m)=−m u^m`; `δ_vσ(u^m)=sgn(v)pmu^(pm)=pσδ_v(u^m)` | Sign and Frobenius commutation checked. |
| 3.4(b), arrays and fleet | coordinates with `h_i=i`, unbounded | `out_i(big(h))=u^i`, all lower orders ≥0; reciprocal coordinates have orders `−i`, no common lower bound | Coordinatewise units are not assumed to give a unit in the array Laurent ring. Empty index gives the zero ring. |
| 3.4(c), fast filter | fixed `a,b,C`; `n=1` boundary and half-depth | `K=a(C+b)` gives `a(Cn+b)≤Kn` for `n≥1`; `j≥2Cn` gives `floor(j/2)≥Cn`; `j=Kn` eventually lies below `2^n` | Constants depend on the fixed parameters; `2^n≤j` is not eventual. |
| 3.4(d), tube | `p=2`, `w=u`, `ω²=uω`, weight 1 | `σ(ω)=uω`; its square `u³ω` equals `σ(uω)`; `δ(ω²)=2uω=δ(uω)` over the Witt ring | Relation and derivation agree before reduction; tangent quotient kills the positive w factor. |
| 3.4(e), first-order lift | scalar divisibility law with `w=u`, coordinate 1 | prescribed `d` has form `u+u²b`, so `d−u=u²b`; prescribed `θ` has form `ua`, so its reduction modulo u is 0 | Correct moduli; the nonzero abstract lift is supplied by the opened source, not assumed by the test. |
| 3.4(f), gathering | `γ=1`, `h_i=3` | depth is `h_i+γ=4`, `3γ=3<4`, `wing=3>2`; tangent coordinate `uz_i` has depth 1, its residue signal is `z_i mod u` | Strict inequality and shift agree with the source gluing. |
| 3.5(a), rows and bands | `x=a u^j+b u^(j+1)`; n=0 | row j is a; membership in depth j+1 is exactly `a=0`; at n=0 both bank and every row are zero | Boundary remains valid; digit itself is only defined for n>0. |
| 3.5(b), gains and correction | `j=16`, `p=2,3`; `W_2` at p=3; n=0 | `2 floor(3j/4)=24≥21=j+1+floor(j/4)`; σ gives orders 2j,3j; `3·3=0 mod9` and `3 mod3=0`; `W_1→W_0` is zero onto zero | The estimates hold; R03 and R04 correct the two false explanatory claims. |
| 3.6(a), key and D | one coordinate in each block, p=3, n=2 | `D=diag(3,1)`; `key(3,1)=0`, `(3,1)=D(1,1)`; `key(1,0)=1` and `(1,0)` is not in the image | Key distinguishes the two blocks and requires positive precision. |
| 3.6(b), springs | source depth 5, target depth 2, one coordinate | `u²` divides `u⁵` with quotient `u³`; the reverse quotient would have exponent −3 | Correct map/divisibility direction. |
| 3.6(c), errors/ticket | `C=2,n=1,b=1,j=16,h=15` | first lower bound `h−Cn=13≥12=floor(3j/4)`; second `2h−Cn=28≥17`; a ticket with `z=1` has digit 1 at `j=h+b` | Bounds and shift agree, with constants fixed before eventuality. |
| 3.6(d), launch | `γ=1`, place depth 4; zero package | wing `4−1=3>2γ`; gathering depth `3+1=4`; for the zero package cast=0, src=0 and all row/signal values=0 | Shift checked nontrivially; existence is checked against `launch`. |
| 3.6(e), coherence | three-place defect in zero package; nonzero scalar correction | `send(0)−0−0=0∈net`; at p=3 an upper-precision row 3 reduces to 0 | No loss of the required extra precision; source handles all places uniformly. |
| 3.7(a), Good | zero package, γ=0 | for n=1,j=1 all linear maps and signals are 0 and `0<1`; at n=0 Good fails its positive-precision field | Good is not automatic at every tick. |
| 3.7(b), collar | zero package; required additive identity | `B=net=disk=0`, point image=0, kernel=0; shipping defects add as `(y−cast a)+(z−cast b)` with the cast correction in net | Degenerate exactness consistent; general shipping and stability signatures opened in Collar.lean. |
| 3.7(c), exactness | zero package; adjacent-precision row | image d=0=strip, kernel d=0=image lift; row `3∈W_2` becomes `0∈W_1` | General source uses Steady at n and n+1 as the README states. |
| 3.7(d), periodic extension | shear on `ℤ²`; Lang correction through `i=2` on `ℚ` | shear iterates `(1,0)→(1,d)`, never periodic although its quotient is; corrected rational lift is `1+2(−1/2)=0`, while the two sides of the uncorrected displayed equation are `1/2` and 1 | The bounded-kernel hypothesis matters; correction equation R06. |
| 3.7(e), deep tails | zero family; combining two end bounds C₀,C∞ | all tail-side fields reduce to zero image/kernel and identity on 0; `C=max(C₀,C∞)` gives `Cn≥C_v n` at each end | Quantifiers agree with `TailPackage`; the general closed term was inspected. |
| 3.9, arbitrary slack | lattice with least gap 1; choices 1 and 2 | both gaps work; at γ=1 strict depth begins at j=4, at γ=2 at j=7; `C≥3 max γ_v+1` forces the depth condition for n≥1 | The proof can be rerun for each pair; it does not assert a single C for all pairs. |
| planned congruence addition | `G_m/ℤ₂`, `j=1`; noncommutative `GL₃`; w=0 | `(1+2a)(1+2b)≡1+2(a+b) mod4`; `−1∈G₁` squares to 1; `[1+uE₁₂,1+uE₂₃]=1+u²E₁₃`, trivial modulo u²; for w=0 every G_j is trivial | Quotient law is additive at `1≤i≤j` even without commutativity; invertibility in (iv) is essential. |

### Libraries, duplication and ownership

The pins read were Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, as recorded in the content repository’s manifest and the plan. The following opened declarations establish the important boundaries of what is already available. Paths in this table start at the respective library root.

| declaration opened | file and line at the pin | consequence for this design |
| --- | --- | --- |
| `TauCeti.IsCompleteFiltration`; `.comp_add_right`; `.surjOn` | TauCeti/LinearAlgebra/Submodule/CompleteFiltration.lean:104, 120, 174 | These already supply the carrier, tail shift and graded-onto theorem over integer modules; R07. |
| `AddSubgroup.toIntSubmodule`; `AddMonoidHom.toIntLinearMap` | Mathlib/Algebra/Module/Submodule/Lattice.lean:412; Mathlib/Algebra/Module/LinearMap/Defs.lean:708 | The carrier sets and functions are unchanged in the integer-module reinterpretation. |
| `IsAdicComplete.liftRingHom` | Mathlib/RingTheory/AdicCompletion/RingHom.lean:48 | Glues compatible quotient maps into a complete ring; the extension from a different ring’s completion still needs the adapter of 1.1(b). |
| `surjective_of_mk_map_comp_surjective` | Mathlib/RingTheory/AdicCompletion/Functoriality.lean:456 | Requires precompleteness and Hausdorffness; supplies the last step of the DVR criterion. |
| `LaurentSeries.ratfuncAdicComplRingEquiv` | Mathlib/RingTheory/LaurentSeries.lean:1033 | The rational-function completion comparison already exists; the marked two-end compatibility is the additional statement. |
| `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete` | Mathlib/RingTheory/Smooth/AdicCompletion.lean:97 | Formal smoothness and adic completeness are actual hypotheses; the non-affine scheme use needs the affine-neighbourhood argument. |
| `AdicCompletion.ofTensorProductEquivOfFiniteNoetherian` | Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean:324 | Noetherian base and finite module give the finite-module completion used for Pair. |
| `Module.FinitePresentation.exists_lift_of_isLocalizedModule` | Mathlib/Algebra/Module/FinitePresentation.lean:368 | Supplies a common denominator for a map from a finitely presented module; the eventual absorption statement adds the powers-of-t conversion. |
| `AlgebraicGeometry.Scheme.fromSpecStalk`; `SpecToEquivOfLocalRing` | Mathlib/AlgebraicGeometry/Stalk.lean:63, 390 | Local-ring points have a support and a local stalk homomorphism; this supports the chart reduction used for lifting and descent. |
| `AlgebraicGeometry.IsSchemeTheoreticallyDominant` | Mathlib/AlgebraicGeometry/Morphisms/SchemeTheoreticallyDominant.lean:37 | Defined by vanishing of the schematic-image kernel ideal. Sheaf-section injectivity requires additional quasi-compactness later in this file; it must not be silently substituted for this definition. The Joint proof uses the kernel-ideal convention. |
| `Function.periodicPts` | Mathlib/Dynamics/PeriodicPts/Defs.lean:199 | Means existence of a strictly positive iterate; period zero is not admitted. |
| `TauCeti.AlgebraicGeometry.projectiveLine.polynomialChartι`; `.torusInclusion` | TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveLine/Basic.lean:405; Scaling.lean:281, 293, 299 | The native torus uses chart index 1, with open-immersion and schematic-dominance instances. |
| `TauCeti.HopfAlgebra.congruenceSubgroup`; `.iInf_congruenceSubgroup_pow_eq_bot` | TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/Basic.lean:70, 206 | Affine Hopf-algebra points, not arbitrary non-affine group schemes. |
| `TauCeti.HopfAlgebra.congruenceCotangentHom_surjective_of_formallySmooth`; `.congruenceQuotientEquiv` | TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/Quotient.lean:254, 264 | The quotient uses `I²≤J≤I` and point lifting, and is a cotangent Hom group. This does not duplicate the proposed non-affine construction. |
| `WeierstrassCurve.kerReduction` | TauCeti/AlgebraicGeometry/EllipticCurve/FormalGroup/Point/KerReduction.lean:69 | The native elliptic reduction kernel is already defined, with its formal-point interpretation. It is a comparison, not a proposed replacement declaration. |

Object searches used the roadmaps service as well as the pinned library trees, the supplied open-head list and the board package index. The current roadmap has no second copy on main. The generic complete-filtration API is already owned by the pinned library (R07). No competing owner of its cell, disk, tray or tail-package construction was found in the supplied open heads or main. Searches by congruence filtration also found GeometricSatakeAndFusion §0.11, `TauCetiRoadmap/GeometricSatakeAndFusion/README.md:323`: it concerns split reductive positive-loop group v-sheaves along divisors. That is a different setting, not the general local-ring non-affine theorem planned here.

For the planned addition, NeronModelsAndSemistableAbelianVarieties is on main. Its Layer 2 starts at `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md:601`, with its last existing numbered unit §2.9 at line 898; its §2.6 is the elliptic reduction filtration. Its §1.11, line 555, supplies the invariant-differential lattice. The new statement belongs to this supplier and remains general: smooth separated groups, not assumed affine or commutative, and a general local adically complete base. The plan declares `gap:congruence-filtration-smooth-group`, and the README lists the addition explicitly under that supplier. There is no design-stage requirement to write its unit or assign its final id now.

The other neighbours read were ReductiveGroupsPartII §§RG2.0.3 and RG2.3.7 (`TauCetiRoadmap/ReductiveGroupsPartII/README.md:416,4871`), HeightsRationalPointsAndObstructions §§1.15a–b (`TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md:862,873`), AlgebraicCurves §5.7 (`TauCetiRoadmap/AlgebraicCurves/README.md:750`) and NeronModelsAndSemistableAbelianVarietiesPartII §1.1 (`TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/README.md:118`). They respectively provide the affine congruence/Lang comparison, a commutative formal chart over a complete DVR, arbitrary-place completions, and geometric pinching. None states this entire non-affine congruence-filtration theorem with its general ideal quotient. The design correctly keeps them as comparisons rather than assuming the desired new theorem from them.

DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 at pull request 8864 was opened: it supplies bases, places, local DVRs and completions as cited. DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 was also opened: its points and Lie conventions agree, but its discussion of identifications with the collection describes what such comparisons would require and expressly does not assert them. This review does not treat that discussion as a proved equivalence of every native and source carrier.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864), ActivationOfProjectedProductsPartV (8490), ActivationOfProjectedProductsPartIV (9036), ExtractionOfGaussianFlagsPartVI (9390), and ArithmeticTensorProductFormulaPartVIII (8092), the five entries across the supplied three closest-roadmap lists; bases, places and completions are owned by DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 and imported here. The other four scopes concern different constructions and share no mathematical object with this design. The two other closest lists were empty. No dropped cited id, competing revision of this folder, or conflicting new supplier id was reported or found in the inspected material.

### Supplier direction and downstream use

Every Needs line and layer dependency paragraph was read. The full names and plural section signs in the Dependencies paragraphs preserve the listed edges. The planned addition is a declared design addition, not an unresolved prerequisite. The two incorrect plan pointers are R05. Verification of current heads for the eight family suppliers is limited as described under Not verifiable; the gate output is not a substitute for reading them.

The requested dependency command returned:

```text
candidate: CrystalsAndSyntomicWindowsPartVII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1068 edges, 0 problem(s)
```

The requested section command returned:

```text
sections: 0 finding(s) against 6a8afe17b874 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line was emitted. The missing order entry is normal at design stage.

The three statements selected for the downstream-use test were the deep-tail hypothesis needed by the syntomic comparison, the disk package needed by the depth/volume consumer, and the new arbitrary-slack form. These come from the summary, 3.7(e), 3.9, and the consumer list, not from an invented downstream goal.

Downstream use: deep-tail headline, 10 clauses: family and dual/Néron data → TransferToTheTorus §1.1 (filed supplier); universal extension and model → AbelianDualityAndLiftingPartII §§1.2(c),3.5(e) (filed supplier); package and tangent basis → CrystalsAndSyntomicWindowsPartIV §3.4(e) (filed supplier); deep condition → 1.1(h); local-probe carriers and Tail interface → CrystalsAndSyntomicWindowsPartVI §§2.2(f),2.3,3.7(a) (filed supplier), checked against OAI26lib Tail.lean; collar subgroup and point surjectivity → 3.7(b),(d); Frobenius stability and insertion membership → 3.7(b),(d); d-surjectivity and exactness → 3.7(c),(d); theta bound and bot bijection → 3.5(b),3.7(e); a single C for both ends and all n>0,j≥Cn → 3.4(c),3.7(e), with the quantifiers checked in Package.lean.

Downstream use: deep local disk package, 7 clauses: marked end completion → 1.1(c); pair paths and first-order direction → 1.1(e),2.2(b),(d); finite tangent lattice and gaps → 2.2(e),(f), with the Lie input assigned to NeronModelsAndHeights (A3); non-affine complete congruence filtration → the declared supplier addition; complete disks and prime-to-p divisibility → 2.2(f),2.3(c); arithmetic fixed descent → 2.3(a),(d); geometric Lang surjectivity for positive iterates → 2.3(e). The filed target does not promise the later volume and killing-index formulas themselves.

Downstream use: arbitrary admissible slack, 4 clauses: geometric gaps at both ends → 1.1(f),(g),2.3(c); associated Selmer condition → 1.1(h),3.9; tail construction for each chosen pair → 3.4–3.7 with Picture.gap in place of the distinguished slack; bound chosen after the pair and uniform in n,j → 3.9 and the fast-filter maximum argument. C01 corrects only the consumer description of this quantifier order.

The README also identifies the complete-filtration/cell and Lang results as substantive headlines, and proposes native completion, pair-ring, complete-filtration and absorption signatures for the eventual Lean file. R07 removes the already-proved graded-onto theorem from that proposed acceptance list and assigns its carrier to the pinned library. No stand-in for the tail theorem is proposed. Elaboration: **not available (this lane does not elaborate)**. There is no file on which to run one-tactic probes or `#check` binders, so no passing build or “sorry is the only warning” claim is made.

### Fidelity to the filed text

The comparison is against the seven numbered sections of board issue 45407, including their clause letters, statuses, quantifier order, routes and citations. The original chosen-slack headline remains a target beside the added generalization. The status remains a closed source term for the source’s universe-0 objects, with T1/T2 describing the proposed routes; it is not converted into a conditional deep-tail axiom.

| filed text, board issue 45407 | design location | comparison |
| --- | --- | --- |
| §1(a)–(h), including the congruence-filtration addition | 1.1(a)–(h), supplier contract at lines 1254–1296 | Reworded; original completion existence retained, with uniqueness additionally identified; addition planned at the end of the existing supplier layer. Native ring constructions are cited. |
| §2(a)–(f) | 2.2(a)–(f) | Reworded; finite presentation, smoothness, local/domain hypotheses, nonunit and nonzero conditions, gap inequalities and prime-to-characteristic condition retained. R05 concerns plan routing; R07 requires carrying the existing generic API by citation. Neither licenses dropping a filed statement. |
| §3(a)–(e) | 2.3(a)–(e) | Reworded; periodicity, fixed descent with BothGaps, and geometric Lang with positive iterate retained. The ReductiveGroupsPartII comparison and paper attribution remain. |
| §4(a)–(f) | 3.4(a)–(f) | Reworded; fleet bound uniform in coordinates, tube formulas, divisibility and gathering depth retained. |
| §5(a)–(b) | 3.5(a)–(b) | Reworded; bands, insertion, correction and bot theorem retained. The filed route’s order-additivity sentence is itself corrected by R04. |
| §6(a)–(e) | 3.6(a)–(e) | Reworded; tray, positive-precision digit, eventual faithfulness and coherence retain their quantifiers. |
| §7(a)–(e) | 3.7(a)–(e) | Reworded; Good/Steady, extra precision, periodic descent and unconditional TailPackage instance retained. The filed correction equation itself needs R06. |

The summary retains the stated end goal of finite Sha and the BSD rank and leading-coefficient formula through the named comparison/leading-term programme. Parent-part citations are expanded to full roadmap names with the layer/minor-section convention explained in the README. The available family filed targets support that correspondence; the unavailable design heads are not independently certified here.

Filed text: 7 sections compared; departures: none.

### Beyond the filed text

The additions are the chart-compatible uniqueness clause in 1.1(c), the general congruence-level Lang/descent theorem 2.8, the arbitrary-admissible-slack theorem 3.9, explicit Checks and convention witnesses, native-library ownership comparisons, and the proposed acceptance-test selection. The convention allows matching universes while expressly retaining the source’s universe-0 assertions. Sections 2.8 and 3.9 are marked as new derivations, rather than attributed to nonexistent formal declarations. R01–R03 concern added Checks; R04 and R06 also identify errors already present in filed route prose.

### Source independence and research scope

For wording, I compared the nine sampled sections at their cited definitions/theorems and five further passages: the completion route in 1.1(b), the joint-family route in 1.1(d), the matching definition in 1.1(e), the first-order realization route in 2.2(d), and the periodic-extension/Lang route in 3.7(d). These are predominantly prose explanations of formal statements, not translations of a source chapter. An additional word-run comparison against all 45 files’ comments found no run of nine consecutive alphabetic words shared with the README. This is corroborating evidence only; mathematical formulas and forced terminology were assessed separately.

The largest source is a formal library, with module headings and imports rather than a book’s table of contents. Its relevant module headings/imports were inspected. The roadmap groups charts and matching as inputs, complete filtrations/cells as the lifting mechanism, and arrays/estimates/coherence as the construction of the final tail side. Its explicit dependencies force the order 1.1 → 2.2 → 2.3 → 3.4 → 3.5 → 3.6 → 3.7. The separately stated 2.8 and 3.9 are not a copy of a run of source chapters. The paper’s contents and §13.2.2 do not supply this organization.

Source independence: 14 passage comparisons with 2 sources; no copied expression found. Largest share OAI26lib, 39 of 40 inline citation groups, counting the repeated references within the single Lang discussion as one paper citation. Contents compared with OAI26lib’s module headings/imports and OAI26TCD’s contents: organization follows the stated construction dependencies, not a source chapter sequence. No source table, figure, example list or numerical dataset is reused.

Research link: OpenAI (2026), OAI26lib OverconvergentLifts/ExactResolution.lean and Assembly/BirchSwinnertonDyer.lean, uses these deep tails to discharge the tail hypothesis of the function-field syntomic comparison and feed the BSD assembly. OAI26TCD §13.2.2 independently explains the finite-field Lang input; it does not contain the disk construction.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by ... the OpenAI mathematics collection,” covers the unrefereed formal source and its use in the new-result proof. The subject is arithmetic geometry; Package.lean and ExactResolution.lean carry the central headline and construction. The lowest layer meets native completions, schemes and affine congruence groups. The source is OpenAI (2026), not a verified journal publication.

## Not verifiable

- The current design heads of CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV, CrystalsAndSyntomicWindowsPartVI, NeronModelsAndHeights, TransferToTheTorus, AbelianDualityAndLifting and AbelianDualityAndLiftingPartII were unavailable. The board has their filed targets, but no design README at the cited paths; the supplied board-head index contains no entries for them, the supplied open-head list contains none, and the roadmaps service reports no main/open roadmap for each name. Their filed definitions can be compared, but their claimed current plan ids, additions and compatibility cannot be certified. This is not a claim that those board targets do not exist, nor a finding that the declared congruence addition must already be written.
- Consequently, the downstream-use lines above identify providers and compare the available formal-source interfaces, but do not certify that all eight native supplier interfaces have already been delivered. A later review with their readable heads must resolve each citation against those heads.
- The formal library was read as source text; neither it nor a proposed acceptance file was built in this lane. The source’s successful-proof status is retained as the repository’s account, as the filed text requires.
- Lang’s original 1956 article was not separately opened. The checked claim here is what the opened OAI26TCD manuscript invokes and what the opened ReductiveGroupsPartII comparison states.
- No public author identity for the design operator was supplied, so a personal-author-name comparison is not possible. The actual headline source is the OpenAI collection covered by the maintainers’ scope decision.

No source text needed for the sampled formal locators remained missing. No automatic refusal was set aside as a false positive; both requested checks returned zero problems.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "e23d770143e86e1979270576ab7f65bc306056ff", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartVII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-31"} -->
