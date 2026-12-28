<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48210#issuecomment-8144286978 -->
Review (claude) of 5c3ae04

Verdict: accepted

**Source independence:** 30 passages compared with 2 sources, none shared; largest share OAI26lib, 38 of 39 locator blocks; contents compared with the folder structure of OAI26lib and the contents of OAI26TCD: independent.

**Research link:** OpenAI (2026), OAI26lib, proves the class of deep tails (OverconvergentLifts/ExactResolution) and uses its closed term in Assembly/BirchSwinnertonDyer for the function-field Birch and Swinnerton-Dyer argument at the characteristic; this rests on the README's Summary and on the source files read. Lang (1956) is the classical antecedent of 2.3(e) and 2.8.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", covers the OpenAI formal development, which carries the tail package and its notions (class, instance and closed term read). It meets the published-mathematics and personal-mathematics tests here. The field is arithmetic geometry; the lowest rung meets pinned schemes, power series, adic completions and complete filtrations.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the previous round are repaired, and the adversarial pass over the repaired passages, the nine sampled sections and the headlines found no false statement, missing hypothesis or unowned prerequisite. The extension lemma for complete filtrations now requires an additive injection, and the congruence-level Lang theorem carries `d ≥ 1` in the Summary and in both plan entries. There are three small corrections (two route sentences and one Check that are imprecise about what they apply to) and no format notes; none blocks.

## C01 — The route of 1.1(b) glues maps out of `R`, which gives back `f`, not a map out of the completion

In the route of 1.1(b), line 182, the compatible family is written `R → R/𝔞ⁿ → S/𝔟ⁿ`. Mathlib's `IsAdicComplete.liftRingHom` (RingTheory/AdicCompletion/RingHom.lean) takes compatible ring maps from a ring into the quotients `S/𝔟ⁿ` and returns a map from that same ring to `S`; fed the family as written it returns `f : R → S`, and an implementer does not get the map `g` out of `AdicCompletion 𝔞 R` that the statement asks for. The family meant is `AdicCompletion 𝔞 R → R/𝔞ⁿ → S/𝔟ⁿ`, the first arrow being the evaluation `AdicCompletion.evalₐ 𝔞 n` (RingTheory/AdicCompletion/Algebra.lean); its glued map restricts to `f` because each evaluation composed with `R → AdicCompletion 𝔞 R` is the quotient map. Writing the family that way, and naming `AdicCompletion.evalₐ`, is the whole change. The statement is unaffected.

## C02 — The route of (extension) in 2.2(a) takes a limit "in `f(F)`" of a sequence that does not lie in `f(X)`

In the route of 2.2(a), lines 412–414, the sequence `c_n = b_n + y_n` has successive differences in `G(n) ∩ ker g = f(F(n))`, but its terms are elements of `Y`, in general not of `f(X)`, so the completeness of `f(F)` given by (map) does not apply to it as written. It applies to `c_n − c_i`, which is a sum of those differences and so lies in `f(X)`: with `c′` its limit and `c = c′ + c_i`, one gets `c − y_n = (c − c_n) + b_n ∈ f(F(n)) + G(n) ⊆ G(n)`. I checked this on `X = Z = ℤ_3`, `Y = ℤ_3²`, `f(x) = (x, 0)`, `g(x, y) = y`, `y_n = (0, Σ_(r<n) 3ʳ)`: `a = −1/2`, `b_n = (0, −1/2 − Σ_(r<n) 3ʳ)`, `c_n = (0, −1/2)` constant, which is not in `f(X)`, and `c = (0, −1/2)` is the limit. Saying "the limit in `f(F)` of `b_n + y_n − (b_i + y_i)`, translated back by `b_i + y_i`" would make the route apply; the route of (map) already subtracts the first term in the same way.

## C03 — The Check "`d ≥ 1` is needed" of 2.8 uses `d = 1` without saying that `q = p`

In the Checks of 2.8, lines 697–699, the positive half of the Check takes `d = 1`. Section 2.8 fixes `O = 𝔽_q[[u]]` with `q = p^e` and `d` a multiple of `e`, so `d = 1` is an instance of the theorem only when `e = 1`; for `q = 4` the map `φ` is not `O`-linear (`φ(α) = α² ≠ α` for `α ∈ 𝔽_4 ∖ 𝔽_2`). The computation itself is right for `𝔾_a` (with `z = y^p`, `z − φ(z) = y^p − y`), and the plan's test of the same Check already says "over `𝔽_p[[u]]`". Adding "over `𝔽_p[[u]]`" (or "for `q = p`") to the README Check makes the two agree.

## Verified sound

I read the design README, the plan (3 layers, 40 targets, 34 tests, one planned supplier addition), the manifest, all seven numbered sections of the filed text, the previous review and its repair. The supplier designs of the family were read where the board has them, on the board's main branch; the roadmaps on the content repository's main branch were read there. This lane does not elaborate, and a design has no `Suggested.lean`: nothing was elaborated, and there are no sorried declarations to probe.

### Previous findings

| Previous finding | Repaired passage, as it now reads | Result |
| --- | --- | --- |
| F01 (P2): the extension lemma of 2.2(a) needs an additive injection | 2.2(a), line 402: "(extension) if `f : X → Y` is injective and additive, `g : Y → Z` additive, `G` decreasing from `i` on `Y`, …"; the route, line 412, opens "`f(F)` is complete from `i` by (map)"; a Check (lines 424–428) records the shell bijection; plan 2.2.a states "f : X -> Y injective and additive" and has the test on the non-additive bijection. | Repaired. The source's `extension` takes `f : X →+ Y` and `g : Y →+ Z` (OAI26lib, SelmerFiltrations/Complete.lean, lines 142–148 of that file's extraction). C02 is a wording point on the new route. |
| F02 (P2): the plan's Lang theorem on levels admits `d = 0` | Plan 2.8.a: "d >= 1 a multiple of log_p q and j >= 1"; plan 2.8.b: "For G smooth separated commutative of finite type over F_q[[u]] and d >= 1 a multiple of log_p q, …"; Summary, line 34: "`d ≥ 1` a multiple of `log_p q`"; a Check (lines 697–699) and a plan test record `d = 0`. | Repaired, in all three places where the hypothesis was missing. C03 is a wording point on the new Check. |

The repaired patterns were looked for in the rest of the design. *An injection used without additivity*: (map) says "injective additive"; the only user of (extension) is 3.7(c), where the source passes the additive `P.ins n` with `insBar_injective` and the additive `P.pt n` (OAI26lib, OverconvergentLifts/Exact.lean, `Steady.complete`); 2.3(c) applies (map) to `along_P`, a composite of transports of group points; in 3.7(d) the maps `β` and `α` are deliberately bare maps, as in the source (`b : Y → Y`, `a : Z → Z` in `per_extension` and `per_lang`), and the routes use only the additivity of `f`, `g` and `i`, which is stated. *An iterate without positivity*: 2.3(e), 2.8, 3.5(a) and the Summary say `d ≥ 1`, 3.7(d) says `d > 0`; the source has `hd : 0 < d` in `disk_lang`, `band_lang` and `per_lang`. *A plan statement weaker than the README's*: I compared all 40 plan statements with their README sections; the remaining plan statements either repeat the README's hypotheses or are summaries that name the section's clauses without restating a quantifier that could be read more weakly.

### Sources: the sampled sections

OAI26lib was read as text at the manifest's commit; nothing was built. All 447 declaration names in the README's locator blocks were looked up in the file each block names: every one is declared there (the two descriptive entries, the class `TailPackage` and its instance, were opened by hand). For the nine sampled sections I then put the statement beside the declaration:

| Section | Declarations opened (OAI26lib) | Outcome |
| --- | --- | --- |
| 1.1 | SelmerFiltrations/Defs.lean (`BothGaps`, `slack`, `deep`); SelmerFiltrations/Disk.lean `slack_spec` (`[Finite I]`, Hilbert choice over both eventual gaps); GlobalFunctionFields/Lift.lean `exists_completion_factor` | The slack is a choice made once and exists for finite `I`, as 1.1(g) says. The route of (b) is C01. |
| 2.2 | SelmerFiltrations/Complete.lean: `cofinal`, `mono`, `onto_subgroup`, `onto`, `map`, `extension`; SelmerFiltrations/Depth.lean: `level_double`, `cell_le_level` | Hypotheses agree: both maps additive in `map` and `extension`; `onto_subgroup` has `B` with `f(X) ⊂ B`; `level_double` has `0 < l` and `(n : k) = 0`. |
| 2.3 | SelmerFiltrations/Disk.lean: `along_inj`, `Signal`, `signal_iff`, `disk_complete`, `disk_bij`, `signal_surj`, `Signal.next`, `disk_fixed`, `Signal.φiter`, `disk_lang` | `3*c < j` and the gap are hypotheses wherever the README has them; `disk_fixed` needs `BothGaps`, `disk_lang` only the geometric gap and `0 < d`. |
| 2.8 | no declaration (written here); its inputs: Complete.lean `onto`, the planned addition, and the supplier's Lang property | Correctly marked as written here. The supplier clause, CrystalsAndSyntomicWindows §1.1(f)(ii), reads "for every `d ≥ 1`". |
| 3.4 | OverconvergentLifts/Fast.lean (all eight declarations); Fleet.lean `Fleet`, `bound`; Tube.lean `sig'`; Germ.lean `based_exists`, `lift`, `near`, `near_adv`; Lift.lean `lift_matches`; Gather.lean `matches_product`, `gather` | `bound` is uniform in `n` and `i`; `gather` has `2*c < d i` and disks at depth `d i + c`; `lift_matches` gives `w² ∣ dev − w·a` and `w ∣ trc`. |
| 3.5 | OverconvergentLifts/Row.lean `band_step`, `row_surj`, `band_down_surj`, `band_complete`, `band_lang`; Waves.lean `matrix_estimate`, `band_sig`, `matrix_gain`, `Insertion`, `insertion`, `Insertion.correct`, `θ_insert`, `bot_gain`, `bot_bij` | `matrix_gain` uses `fast_min 16`; `Insertion` is on `band(3j/4)` with `a ≤ j`; `Insertion.correct` has precision `n+1`, `k ≤ j+1`, conclusion at precision `n`. |
| 3.6 | OverconvergentLifts/Picture.lean (`Picture`, `r`, `gap`, `key`, `key_zero`, `Reads`, `Place`, `wing`, `Accurate`, `Fidelity`, `Coherent`); Error.lean `first_order`, `second_order`, `shine`, `ticket`; Launch.lean `launch`; Coherence.lean `coherent`, `tray_exists` | Statements agree. `second_order` is proved under a larger threshold than the README's `2b′ + C·n + 1 ≤ j`; the README's threshold is sufficient (computed below). |
| 3.7 | OverconvergentLifts/Collar.lean `Ship`, `B`, `Good`, `good`; Exact.lean `Steady`, `Steady.complete`, `Steady.d_surj`, `Steady.d_exact`, `Steady.lift_inj`; Return.lean `per_shift`, `per_sub`, `per_extension`, `per_lang`; ExactResolution.lean, the instance; Package.lean `TailPackage`; SyntomicCohomology/Tail.lean `mtail`, `TailSide`, `Tail`; Assembly/BirchSwinnertonDyer.lean `Depth.TailPackage.functionBSD` | The class reads `∃ C, ∀ n, 0 < n → ∀ j, C*n ≤ j → Tail c (deep c.aBasis j) n j`; the instance takes both ends before extracting `C`; the closed term is the instance with no argument. The nine fields of `TailSide` are the nine clauses of 3.7(e). |
| 3.9 | Picture.lean `r`, `gap` (the slack enters only as `(slack_spec).2`, the geometric gap); Tail.lean `Tail` (reads `d.geo v` only) | The two facts the route rests on are as stated; no declaration states 3.9, as the README says. |

OAI26TCD: §13.2.2 opens on the page before; the proof of Lemma 13.7 cites Lang's theorem as [45, Theorem 1] on the page whose running head prints 67 (OAI26TCD line 3321; running head at line 3309), and [45] is S. Lang, 1956, in its bibliography (line 3857). The locator in 2.3 and in the manifest is right. No locator was flagged by the author as unverified. Both cited works are in the manifest; I added nothing to it.

### Adversarial table

`O = k[[u]]`; `α ∈ 𝔽_4 ∖ 𝔽_2`, so `α² = α + 1` and `α³ = 1`.

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Conventions: direction of `φ`; end maps | `α³ = α + 1` in `𝔽_8`; `ι_∞(T + T⁻²)` | `α⁴ = α² + α`, and `a(α² + α) = α⁴ + α² = α`; `ι_∞` gives `T⁻¹ + T²` | as stated |
| 1.1(a) chart at `∞` | `toLaur_∞(X)`, then `ι_∞` and `ι_0` | `X ↦ T⁻¹ ↦ T` under `ι_∞`; under `ι_0` the coefficient in degree `−1` is `1` | as stated; the control needs `R ≠ 0` |
| 1.1(b) criterion | `t ↦ X²` | image inside `k[[X²]]`; `X` missed | hypothesis needed |
| 1.1(d)/(e) pair ring | `ℤ/4`, `w = 2`; `w = 0`; `w` a unit | `start(2ω) = 0`, `stop(2ω) = 4 = 0`; for `w = 0`, `tangent_id` is the identity of `R[ε]`, so `y = t` and `x = 0`; for a unit, `(0, x) ∈ R × R` is a path | as stated |
| 1.1(e) matching for `𝔾_a` | general `R`, also `k[s,t]_(s,t)/(st)`, `w = s` | `β = t + wc`, `x = wβ = wt + w²c`; in the second ring `0 − s·t = 0` | criterion `x − wt ∈ w²R` holds with zero divisors |
| 1.1(f) grid `e = u⁻¹` | `j = 2, 3`; gap `0` | `t = u^(j+1)a`; `cell_1(j) = u^(j+1)O + u^(2j−2)O`: `u²O` at `j = 2`, `u⁴O` at `j = 3`; `coord(1) = u⁻¹ ∉ O` | as stated |
| 2.2(a) completeness | `3ⁿℤ`, `3ⁿℤ_3`; multiplication by `3` | `2a + 1 ∈ 3ⁿℤ` for all `n` forces `2a = −1`; in `ℤ_3`, `a = −1/2`; `3ⁿ − 3x` has valuation exactly `n` for `x ∈ 3ⁿℤ_3` | as stated |
| 2.2(a) (extension), repaired | shell bijection `ℝ[[t]] → ℝ[t]`; the additive example of C02; the general route | `f(F(n)) = G(n)`, `g(G(n)) = 0`, partial sums of `Σ tʳ` have no polynomial limit; additive case: `g(c_(n+1) − c_n) = (a − g y_(n+1)) + g y_(n+1) − (a − g y_n) − g y_n = 0`, limit `(0, −1/2)`; separatedness: `g(y) ∈ ⋂H(n) = 0`, then `y = f(x)` with one `x ∈ ⋂F(n) = 0` | true with `f` additive; false without; route wording C02 |
| 2.2(b) domain hypothesis | `k[s,t]_(s,t)/(st)`, `w = a = s` | `0` matches `t` at `s`; `0 ∈ U(s²)`; `t ≠ 0` in `R/s = k[t]_(t)` | hypothesis needed |
| 2.2(c) | `x² = 1 + t` over `𝔽_p[t]_(t)`, `p` odd | `2x` a unit at `x = ±1`; `1 + t` has odd degree, not a square in `𝔽_p(t)` | completeness needed |
| 2.2(f) sandwich | `e = u⁻¹`, `γ = 1`, `j = 4` | `cell_1(4) = u⁵O = level(5)`, between `level(5)` and `level(3)` | attained at the lower end |
| 2.3(a), (d) | `𝔽_4` | `φ(α) = α² = α + 1 ≠ α`; fixed elements are the roots of `X² − X` | as stated |
| 2.3(b) | periods 2 and 3; coefficients of degree `2^i` | common period 6; no `d` is divisible by every `2^i` | as stated |
| 2.3(e) and its negative control | `d = 1`, signal `1`; arithmetic path | `α − φ(α) = α − α² = 1`; on `𝔽_p`, `z − φ^d z = 0` | onto over `k̄`, not over `𝔽_p` when `I ≠ ∅` |
| 2.8(a), repaired | `𝔾_m`, `j ≥ 1`; `𝔾_a`, `d = 0`; `ℤ/2`, `j = 0`; `q = 4`, `d = 1` | `(1 + u^j z)/(1 + u^j φ^d z) ≡ 1 + u^j(z − φ^d z)` mod `u^(2j)`; `x − φ⁰x = 0` misses `u`; `level_0 = ℤ/2` with image `0`; `φ(α) ≠ α`, so `φ` is not `𝔽_4[[u]]`-linear | true for `d ≥ 1`, `e ∣ d`, `j ≥ 1`; C03 |
| 2.8(a) twisted identification | multiplication by `α` | `α·φ(α⁻¹z) = α·α⁻²·φ(z) = α²·φ(z)`; at `z = 1`: `α² ≠ 1` | naturality (v) is needed, and used |
| 2.8(b) | fixed ring of `φ^d` on `k̄[[u]]`; levels | roots of `X^(p^d) − X` coefficientwise; `𝔽_(p^d)[[u]]/u^j → k̄[[u]]/u^j` injective, both local with the same closed point | as stated |
| 3.4(c) fast filter | `C ↦ 2C`; `2ⁿ ≤ j` | `2Cn ≥ C(n+1)` for `n ≥ 1`; `2Cn ≤ j ⇒ Cn ≤ ⌊j/2⌋`; `a(C+b)·n ≥ a(Cn + b)`; at `(n, Cn)`, `2ⁿ > Cn` for large `n` | as stated |
| 3.4(d) tube operators | `σω = w^(p−1)ω`, `δω = λω` | `(σω)² = w^(2p−1)ω = σ(w)σ(ω)`; `stop(σ(x + yω)) = σx + w^p σy = σ(x + wy)`; `stop(δ(x + yω)) = δx + wλy + wδy = δ(x + wy)`; `δσ(w) = p w^p λ` and `pσδ(w) = p w^p σ(λ)`, so `σλ = λ` as `p` and `w` are regular | consistent |
| 3.5(a) | row of `spin`; band Lang | `row_j(φx) = φ(row_j x)`; graded map `1 − φ^d` on `W_n^I`, onto for `d ≥ 1` | as stated |
| 3.5(b) inequalities | `j = 16, 17, 18, 19`; `j = 5` | `2⌊3j/4⌋ = 24, 24, 26, 28` against `j + 1 + ⌊j/4⌋ = 21, 22, 23, 24`; at `j = 5`: `6 < 7` | a lower bound on `j` is needed; `16` suffices |
| 3.5(b) correction; orders | `p = 3`, `W_2` | `3r = 0 ⇒ r ∈ 3W_2 ⇒ r ↦ 0` in `W_1`; `(3 + u)² = 6u + u²` | precision drops by one; lower bounds only |
| 3.6(c) | `C = 1`, `n = 2`, `b′ = 1`, `j = 12`, `h_i = 11` | `4(Cn + b′) = 12 ≤ 12`; order `≥ 11 − 2 = 9 = ⌊36/4⌋`; second: `2·11 − 2 = 20 ≥ 13`, and in general `2j − 2b′ − Cn ≥ j + 1 ⇔ j ≥ 2b′ + Cn + 1` | both thresholds sufficient |
| 3.7(d) (Extension) | general proof; `ℤ²` with the shear | `β(0) = g(f(0)) = 0`, so `ker g` is `f`-stable; `F^(eN)(x′) − x′ = N·Σ_(i<e) F^i(z) = 0` with `F = f^d`; `f^d(1, 0) = (1, d)` | true; `N` needed |
| 3.7(d) (Lang) | general | `f^d(x + i(w)) = x + i(z) + i(α^d w) = x + i(w)` | true, with `w ∈ B′` as in the source |
| 3.7(e) headline | zero family; two ends | all groups `0`; `C = max` of the two end constants | as stated; matches the class |
| 3.9 | lattice `diag(u⁻¹, u²)` | `v = Mw`, `w = M⁻¹v ∈ 𝔽_p((u))^I ∩ k̄[[u]]^I = 𝔽_p[[u]]^I`; gap `γ` ⇔ `u^γ O^I ⊂ Λ ⊂ u^(−γ) O^I`, least gap `2` over both fields | same gaps over `𝔽_p` and `k̄`; gaps are upward closed |
| Planned addition (iii)–(v) | `𝔾_m/ℤ_p`; `𝔾_m/ℤ_2`; filed form `x*` against `(x* − ε)` | `1 + p^j a ↦ a`; `(−1)² = 1` with `−1 ∈ G_1`; on `𝔦_e`, `ε = 0`, so the two restrictions agree | as stated |

### Duplication, ownership and suppliers

Pinned declarations opened (file and declaration; Tau Ceti unless marked): LinearAlgebra/Submodule/CompleteFiltration.lean `TauCeti.IsCompleteFiltration`, `comp_add_right`, `surjOn` (target only separated; `Set.SurjOn f (F 0) (G 0)`), and that file has `comap`, `pi` and `of_eq_bot` but no image, cofinality or extension lemma, so (cofinal), (map) and (extension) are not restatements; RingTheory/AdicCompletion/CompleteFiltration.lean `isCompleteFiltration_pow_smul_top`; Algebra/AlgebraicGroup/CongruenceSubgroup/Basic.lean `congruenceSubgroup`, `iInf_congruenceSubgroup_pow_eq_bot`; …/Quotient.lean `congruenceCotangentHom_surjective_of_formallySmooth`, `congruenceQuotientEquiv` (affine, Hopf-algebra points); AlgebraicGeometry/ProjectiveSpectrum/ProjectiveLine/Basic.lean `polynomialChartι`, …/Scaling.lean `torusInclusion`. Mathlib: `IsAdicComplete.liftRingHom`, `AdicCompletion.evalₐ`, `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`, and Algebra/QuadraticAlgebra/Defs.lean.

The planned addition: NeronModelsAndSemistableAbelianVarieties is on main; its Layer 2 is headed "special fibres and component groups" and runs §2.1–§2.9, with §2.6 the elliptic reduction filtration and nothing on a general smooth group; the statement is general (smooth separated group scheme, not assumed affine or commutative, over a local noetherian adically complete ring, with the ideal form and naturality); the README lists it under that supplier as a section the roadmap adds and cites it by layer and description. The plan's `gaps` entry agrees with the README clause by clause. It is a planned addition, reviewed as a statement, and no finding.

Supplier citations resolved this round (the family's designs on the board's main branch; the others on the content repository's main branch):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3(e), 2.8, 3.5(a) | CrystalsAndSyntomicWindows §1.1(f)(ii) | yes | yes | "for every `d ≥ 1`", on `k`, `W`, `W_n`, with the `φ` forms |
| 3.4(d) | CrystalsAndSyntomicWindows §1.2(a) | yes | yes | finite projective algebras over weakly complete rings; dual numbers named |
| 3.7(d) | CrystalsAndSyntomicWindows §1.1(k) | yes | yes | the tail of order `j`, defined inside the clause on windows |
| 1.1(h), 3.9 | CrystalsAndSyntomicWindowsPartVI §1.1(g) | yes | yes | conditions; soundness is a separate notion there |
| 3.7(e), 3.9 | CrystalsAndSyntomicWindowsPartVI §3.7 and §3.7(a) | yes | yes | tail vectors at the section's opening (called "of depth `j`" there, as the README notes); "only the geometric half of `d` enters" |
| 3.5(b), 3.7 | CrystalsAndSyntomicWindowsPartVI §§2.3, 3.6 | yes | yes | `bot̄` in 2.3(c); `tail(n, j)` in 3.6 |
| Layer 3 | CrystalsAndSyntomicWindowsPartIV §3.4(e) | yes | yes | (L4), (L5) and (N); `θ(ins x) = ∇(Dx)` agrees with `δ(Dx) + G_δ·Dx` |
| Layer 3 | AbelianDualityAndLiftingPartII §§1.1(a), 1.2(c), 3.5(e) | yes | yes | weak completeness relative to a subring; universality; models |
| 2.2(e), 2.8 | NeronModelsAndHeights, its additions (A2), (A3) | yes | yes | both are additions to NeronModelsAndSemistableAbelianVarieties |
| 1.1(g) | NeronModelsAndSemistableAbelianVarieties §1.11 | yes (main) | yes | invariant-differential lattice |
| 1.1(g), 3.7(e) | TransferToTheTorus §1.1 | filed text only | definition matches the filed §1(a) | see Not verifiable |

Dependency check:

```text
candidate: CrystalsAndSyntomicWindowsPartVII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 168 roadmaps, 1039 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against 503d24d56c8a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The overlap listing shows no other pull request changing this roadmap, no cited id dropped by an open revision, and no second copy on main.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIV, ExtractionOfGaussianFlagsPartVI, SimultaneousFeasibilityOfPricesPartIV (the open list; the two other lists are empty); bases, places and completions `Ô_v` are owned by DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 and cited here; nothing else shared.

### Completeness, headlines and downstream use

Every section has a `*Needs:*` line and every layer its Dependencies; each theorem carries its hypotheses and a locator, or says it is written here (2.8, 3.9, the uniqueness clause of 1.1(c), the added section). Every Check I evaluated (the table above) is true and separates the statement from a wrong variant. The organisation is the roadmap's own: the layers are what the tail theorem needs worked backwards, and 2.8 and 3.9 have no counterpart in the formal library. The headlines are the deep tails (3.7(e), strengthened in 3.9), cells against levels (2.2(f)) and Lang on disks and levels (2.3(e), 2.8); the README's convention on the acceptance test says which the Lean file will state and why 3.7(e) is not statable at the pins (its carriers are planned, not pinned). The package stage owes the file.

Downstream use: deep tails (3.7(e), the filed headline), 8 clauses: prime, family → TransferToTheTorus §1.1 and 1.1(g); universal vector extension, model → AbelianDualityAndLiftingPartII §§1.2(c), 3.5(e); package and its tangent basis → CrystalsAndSyntomicWindowsPartIV §3.4(e); `deep_b(j)` → 1.1(h); `Tail` → CrystalsAndSyntomicWindowsPartVI §3.7(a); existence of one `C` → 3.4(c) with 3.7(a); "for all `n > 0`, `j ≥ C·n`" → the fast filter of 3.4(c); both ends → 3.7(e), finitely many eventual conditions.

Downstream use: Lang on levels (2.8(a), named by the consumer FunctionFieldLeadingTermsPartII with the added section), 6 clauses: smooth separated commutative group of finite type over `𝔽_q[[u]]` → Conventions; `level_j` → 2.2(b), 2.2(f); completeness from `1` → planned addition (ii); graded pieces → planned addition (iii) with NeronModelsAndHeights (A3); Frobenius on graded pieces → planned addition (v); onto on `k̄` for `d ≥ 1` → CrystalsAndSyntomicWindows §1.1(f)(ii), then 2.2(a) (onto).

### Filed text

| Filed section (board issue 45407) | In the design | Status |
| --- | --- | --- |
| §1(a)–(h), with the addition | 1.1(a)–(h); the added section at the end of the README | reworded; the conormal map is written `(x* − ε)` on the identity ideal, which equals the filed `x*` there; uniqueness in (c) and naturality (v) are additions |
| §2(a)–(f) | 2.2(a)–(f) | reworded; (extension) corrected: F01 of the previous round, as that repair's report records; (onto) and the tail clause cited to Tau Ceti |
| §3(a)–(e) | 2.3(a)–(e) | reworded; the remark on Lang's theorem carried with both citations |
| §4(a)–(f) | 3.4(a)–(f) | reworded |
| §5(a)–(b) | 3.5(a)–(b) | reworded |
| §6(a)–(e) | 3.6(a)–(e) | reworded |
| §7(a)–(e) | 3.7(a)–(e) | reworded; the headline with its status (an instance with a closed term, no class argument) as filed |

The end goal of the filed "Why it matters" (finite `Ш` and the leading-coefficient formula, stated in DivisorClassesOnSurfacesOverFiniteFields given named inputs) opens the Summary in the README's own words.

Filed text: 7 sections compared; departures: none.

Beyond the filed text: uniqueness in 1.1(c); 2.8; 3.9; clause (v) of the added section; the Checks and library comparisons.

### Copyright, licences and scope

About 25 statements were set beside the source declarations they cite (the table of the sample) and five further prose passages beside the source at their locators (the routes of 1.1(b), 2.2(a), 3.4(c), 3.7(d) and the remark on Lang's theorem). The formal library is Lean code and the README is mathematical prose: no sentence is shared, and what agrees is formulas, hypotheses and declaration names. No table, figure or data is taken over. The formal library's folders do not map one to one onto the layers: its SelmerFiltrations folder is split between Layers 1 and 2, and 2.8 and 3.9 correspond to no file; the manuscript's contents (matrix ranks, surfaces, the function-field formula) do not resemble the layers.

Source independence: 30 passages compared with 2 sources, none shared; largest share OAI26lib, 38 of 39 locator blocks; contents compared with the folder structure of OAI26lib and the contents of OAI26TCD: independent.

Research link: OpenAI (2026), OAI26lib, proves the class of deep tails (OverconvergentLifts/ExactResolution) and uses its closed term in Assembly/BirchSwinnertonDyer for the function-field Birch and Swinnerton-Dyer argument at the characteristic; this rests on the README's Summary and on the source files read. Lang (1956) is the classical antecedent of 2.3(e) and 2.8.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", covers the OpenAI formal development, which carries the tail package and its notions (class, instance and closed term read). It meets the published-mathematics and personal-mathematics tests here. The field is arithmetic geometry; the lowest rung meets pinned schemes, power series, adic completions and complete filtrations.

## Not verifiable

- Lean elaboration: this lane does not elaborate, and the design has no `Suggested.lean`. The formal library was read as text; nothing was built, so "has a closed term" is checked by reading the term, not by compiling it.
- TransferToTheTorus has no design on the board yet, only its filed text; the definition of a family used in 1.1(g) agrees with that filed text, but the section id `§1.1` is an expectation.
- The family's other suppliers are designs on the board, not roadmaps on the content repository's main branch or in its merge order; their statements were read, their eventual order of publication is not something the dependency check certifies.

Automatic checks set aside as false positives: the eight cross-roadmap citations reported as found nowhere (CrystalsAndSyntomicWindows and its Parts III, IV and VI, NeronModelsAndHeights, AbelianDualityAndLifting and its Part II, TransferToTheTorus) are citations of the family's board designs, which that check does not read; seven were opened on the board's main branch and the eighth is the item above.

## Source issues

- none

## For the human reviewers

- Scope rests on maintainers' decision 1: every headline is carried by the OpenAI formal library (not refereed, machine-written); the manuscript is cited once, for a remark.
- The family's suppliers of this roadmap are board designs, and TransferToTheTorus is only a filed text; none is on the content repository's main branch or in its merge order yet.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5c3ae0478483357f3f55c8758b039b3858eb5912", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartVII~4", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
