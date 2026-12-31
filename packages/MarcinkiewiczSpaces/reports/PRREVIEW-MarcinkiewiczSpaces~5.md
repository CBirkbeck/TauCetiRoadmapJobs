# Review of MarcinkiewiczSpaces (pull request #10650 at 26ac633)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 46 changed lines since `ea3a862`. The added implementation records in §§1.1–1.3 agree with the cited Tau Ceti declarations, including their infinite-value and arbitrary-measure cases; no blocking finding remains. There is one small correction concerning six completed results still admitted in `Suggested.lean`, and no format notes. The unchanged thesis citations remain unverified; this does not prevent verifying the added implementation records.

## C01 — Six admitted rearrangement targets are now supplied by the library declarations this change records

The acceptance test still presents completed results as work to prove. In `TauCetiRoadmap/MarcinkiewiczSpaces/Suggested.lean`, lines 63, 68, 74, 80, 85 and 92, the duality, almost-everywhere invariance, equimeasurability, integral preservation, truncation and subadditivity targets match the declarations newly recorded in README §§1.1–1.3. At the pin, `TauCeti/MeasureTheory/Function/DecreasingRearrangement.lean`, lines 192, 333, 607, 750, 978 and 1163, supplies these results. The local infimum definition and the library's supremum definition are equal by the library's generalized-inverse equivalence; after proving that identification in a probe, each of the six targets closed by one `simpa only` using the corresponding library theorem.

Import `TauCeti.MeasureTheory.Function.DecreasingRearrangement`, use its native rearrangement for the remaining prescribed-measure supremum target, and remove the six completed admissions. Keep their full README statements and the new implementation references.

## Previous findings

The supplied previous report accepted the earlier roadmap and left no blocking finding. Its R01 remains repaired: §4.8, lines 478–480, says “Use BochnerSpaces §3.3 for the quotient of finite-measure measurable sets by null symmetric difference”; that supplier still states the quotient, metric and operations in `TauCetiRoadmap/BochnerSpaces/README.md`, lines 374–403. The old N01 request to replace specific Mathlib imports with `import Mathlib` is not applicable under the present import rules; the existing imports need no correction. The earlier report's statements about a different pull-request author's thesis and private formalization are not evidence about this pull request.

## Verified sound

The change adds three implementation records, not mathematical targets, sources, layers or supplier edges. Every original line survives the merge-base comparison. The source sample intersects the changed sections at §1.1; §§1.2–1.3 and the §1.5 boundary checks were also examined. The other seeded targets are unchanged and their mathematics is not reopened by these implementation annotations.

In the table, `R_f(t)` denotes the rearrangement and `I_f(t)` its integral over `(0,t]`. Unless otherwise indicated, `f = 3·1_A` with `μ(A)=2`. Values at nonpositive real arguments use `ENNReal.ofReal` as specified in the Conventions.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.1 infimum definition versus native supremum | `t=1,2`; zero measure | Both definitions give `3,0`; zero measure gives `0` | Equivalent; bridge elaborates | C01 |
| §1.1 distribution antitonicity at real thresholds | thresholds `−1,1,3` | `d_f=2,2,0`; each later value is at most the earlier | Matches cited restriction | None |
| §1.1 right continuity of distribution on ENNReal | threshold `3`; threshold `∞` | `d_f(3)=0=lim_{a↓3}d_f(a)`; `d_f(∞)=0` and right domain is singleton | Matches cited theorem | None |
| §1.1 rearrangement antitonicity | `t=1,2,3` | `R_f=3,0,0` | Matches | None |
| §1.1 rearrangement right continuity | cutoff `t=2` | `R_f(2)=0`; right limit `0`, left limit `3` | Correct side of continuity | None |
| §1.1 non-strict duality | `(t,s)=(1,2),(1,3),(2,0)` | Both sides respectively false (`3≤2;2≤1`), true (`3≤3;0≤1`), true (`0≤0;2≤2`) | Both directions agree | C01 |
| §1.1 strict duality | `(t,s)=(1,2),(1,3),(2,0)` | Both sides respectively true (`2<3;1<2`), false (`3<3;1<0`), false (`0<0;2<2`) | Both directions agree | None |
| §1.1 almost-everywhere monotonicity | `f=3·1_A`, `g=4·1_A`, `t=1` | `R_f=3≤4=R_g`; at `t=2`, `0≤0` | Matches | None |
| §1.1 almost-everywhere invariance | Alter `f` to `∞` at one Lebesgue-null point | Superlevel measures unchanged: `2` below `3`, `0` above; rearrangements equal `3` at `t=1` | Matches | C01 |
| §1.1 shifted sum bound | Disjoint unit indicators of mass one; `s=t=1/2` | `(f+g)*(1)=1≤1+1=2` | Bound, not an equality | None |
| §1.1 scalar multiplication, including infinity | Scalars `0,2,∞`; `t=1,2` | Both sides respectively `(0,0)`, `(6,0)`, `(∞,0)`; at `t=2`, `∞·0=0` | Infinite scalar is valid | None |
| §1.1 monotone convergence | `f_n=(1−1/(n+1))1_A` | At `t=1`, both limits `1`; at `t=2`, both `0` | Matches | None |
| §1.1 countable directed supremum | Same increasing family | `R_(sup f_n)(1)=1=sup R_(f_n)(1)`; at `2`, `0=0` | Directedness retained | None |
| §1.2 equimeasurability | Thresholds `1,3,∞` | Rearranged superlevel measures and original measures both `2,0,0` | No measurability hypothesis needed | C01 |
| §1.2 integral preservation | `3·1_A`; mass-∞ point with `f=1` | Both integrals `6`; on infinite atom both `∞` | No sigma-finiteness needed | C01 |
| §1.2 power-integral derivation | `p=2`, `f=3·1_A` | Both power integrals `18`; layer cake `2·∫₀³2t dt=18` | Matches proof and exponent hypothesis | None |
| §1.2 ENNReal layer cake | `f=∞` on a mass-one atom, `p=1` | Left `∞`; right `∫₀^∞1 dt=∞` | Extended values covered | None |
| §1.3 integrated rearrangement definition | `t=0,1,3` | Native integral and prescribed interval integral both `0,3,6` | Same interval convention | None |
| §1.3 infimum formula | `t=1`, `f=3·1_A` | Objective `2(3−c)₊+c`; minimum `3` at `c=3`, equal to `I_f(1)` | Matches | C01 |
| §1.3 bound at every threshold | `t=1`, thresholds `0,2,3,4,∞` | Left `3`; right `6,4,3,4,∞` | Correct inequality | None |
| §1.3 attainment at the rearranged threshold | `t=1,2,3` | Thresholds `3,0,0`; objective and integral both `3,6,6` | Includes plateau endpoint | None |
| §1.3 attainment at infinite threshold | `f=∞` on mass-one atom; `t=1/2` | `R_f(t)=∞`; integral `∞`; objective `0+(1/2)∞=∞` | No finite-threshold hypothesis | None |
| §1.3 lower bound by `t R_f(t)` | Same infinite-value example; ordinary `f` at `t=1` | `∞≤∞`; `3≤3` | Supports stated infinite case | None |
| §1.3 nonpositive cutoff | `t=0,−1`, including `f=∞` | Interval empty: `I_f=0`; `ofReal(t)·∞=0` | No division-by-zero issue | None |
| §1.3 subadditivity for arbitrary functions | Two-point space, trivial sigma-algebra, mass one; complementary singleton indicators | At `t=1/2`, `I_(f+g)=1/2≤1/2+1/2=1` | Tests nonmeasurable functions | C01 |
| §1.3 truncated-difference layer cake | Mass-one atom, `(f,g)=(3,1)` and `(∞,∞)` | Both sides `2`; both sides `0` for `∞−∞` | Cited s-finite hypothesis retained | None |
| §1.3 two excluded intermediate formulas | `f=3·1_A`, `t=1`, `c=2` | Objective `4=2+∫₂³2 da`; integrated minimum `3=∫₀³1 da` | True formulas; not claimed as named implementations | None |
| §1.5 infinite-atom Check | Mass-∞ point, `f=1`, `t=1` | Objective `∞` for `c<1`, `c` for finite `c≥1`; infimum `1=I_f(1)` | Matches annotations | None |
| Headline §4.6 finite endpoint criterion | `ψ=min(t,1)` on `(0,1)`, dilation `2` | Zero-end ratio `2>1`; resulting space `L∞` is Grothendieck | Unchanged sanity check | None |
| Headline §4.6 half-line criterion | `ψ=min(t,1)` on `(0,∞)` | Endpoint ratios `2,1`; `L¹∩L∞` has disjoint indicators with convex-combination norm at least `1` | Infinity gap necessary | None |
| Headlines §§4.11–4.12 transfer and weak `L²` | Zero measure; `ψ(t)=√t` | Zero space, norm `0`, dual sequences `0→0`; power ratio `√2>1` at both endpoints | Boundary and power normalization agree | None |

- Library verification: 27 distinct added declaration locators opened in the four cited files at Tau Ceti `cfcbe3fb`, and present at cited commit `38ecd6e1`; their relevant signatures agree. Representative locations: `DecreasingRearrangement.lean:170,192,397,444,520,607,750,781,931,950,978,1163`; `Continuity.lean:88`; `LayerCake.lean:375,588`; `Analysis/SpecialFunctions/Pow/Integral.lean:772`.
- Literature context: de Pagter–Sukochev, arXiv v1, §2 equation (1), Theorem 5.6 (p. 19), Proposition 6.2 (pp. 20–21), Theorem 6.3 and Corollary 6.4 (p. 23) read; no new literature locator is added.
- Original `Suggested.lean`: elaborates with exactly 12 `sorry` warnings and no errors; the supplied targeted build passed. All 16 original declaration types were also printed with `#check @name` in a scratch copy and compared with the prose; no lost binder was found.
- Duplication probe: the infimum/supremum bridge and six library-derived proofs elaborate; unused-argument warnings reflect the library's stronger generality. `rfl`, closing `simp_all`, and `infer_instance` did not discharge the other six admissions.
- Dependency check output: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against ea3a8629d98c (CYCLE, UNRESOLVED and HELD block)`.
- Remaining automatic checks: targeted build and supplier-gap check passed; the sole reported form failure concerns multiline code spans, addressed below. The outside-folder diff is empty after excluding the declared fingerprint record; `core = true` is present.
- Record and description: all four layers and every original item remain; all three `editorial` fingerprint entries preserve the required results. The title and description accurately identify the implementation references and their exceptions; no supplier or headline was added or removed.
- Filed text: none found.

No changed section has an inter-roadmap supplier citation: §1.1 needs the libraries, §1.2 needs §1.1, and §1.3 needs §§1.1–1.2. The previous ownership repair was checked against today's BochnerSpaces §3.3. The other standing supplier locations inspected were SchattenClassesAndSchurMultipliers §7.1, VonNeumannAlgebras Layer 2, and BanachSpaceTheory §§1.2–1.3, 2.1, 2.6, 5.4 and 5.7.

Overlap check: read TypeCotype, SchattenClassesAndSchurMultipliers and BanachSpaceTheory on main; their open versions in #6810, BanachSpaceTheory in #3027, and HilbertTransformAndLittlewoodPaleyTheory's scope in #6810. Scalar rearrangement remains MarcinkiewiczSpaces' record, implemented in Tau Ceti; TypeCotype consumes it and the principal-ideal representation. Atomlessness and Sierpiński belong to SchattenClassesAndSchurMultipliers §7.1; weak compactness and continuous duality belong to BanachSpaceTheory; Hilbert-transform multipliers are separate. Also read BochnerSpaces §3.3 and VonNeumannAlgebras Layer 2 for the measure-algebra boundary. The other edit of this folder in #6810 changes the atomless-classification module pointer, not §§1.1–1.3; no conflicting ownership or edit was found.

Source independence: changed passages only; eight groups of explanatory clauses compared against four pinned Tau Ceti source files, with no copied nontechnical expression found. The added records contain 27 distinct declaration locators. Among unchanged literature citation groups in the layers, the thesis has the largest share, 32 of 42; its text was unavailable. No layer was added, removed or reordered, so arrangement was not re-reviewed.

Research link: The unchanged endpoint and transfer theorems are de Pagter–Sukochev's characterization of Grothendieck Marcinkiewicz spaces (2020), including Lotz's weak-Lp result. Their introduction and Theorems 5.6, 6.3 and Corollary 6.4 connect the rearrangement theory to Banach-lattice weak convergence; the added records implement that existing foundation.

Scope: mainstream mathematics — implementation records only, adding no target. Functional analysis; de Pagter–Sukochev, Indagationes Mathematicae 31 (2020), 791–808, carries the unchanged endpoint and transfer results ([publisher's record](https://www.sciencedirect.com/science/article/pii/S0019357720300185)). No contributor-created notion is added; the recorded foundation already exists at the pin.

## Not verifiable

- The unchanged van den Bosch thesis locators in §§1.1–1.3 were not verified against the thesis: no readable cached text was supplied; the earlier access attempt at the TU Delft repository was unsuccessful. The added records were independently checked against the pinned library.
- Untouched source locators elsewhere, including those of the other seeded targets, were not recertified in this review of the change.

Automatic checks set aside as false positives: the two TeX-outside-code reports at README lines 135–136; both formulas are enclosed in backtick code spans, the first spanning a line break, which Markdown permits.

## Source issues

- none

## For the human reviewers

- **Not tested.** The unchanged thesis is the largest literature source (32 of 42 citation groups). Its wording and contents were not compared; the three added implementation records were checked against Tau Ceti instead.
