# Review of QuantumHarmonicOscillator (pull request #3033 at c3e0212)
**Verdict:** needs changes

**Summary.** Changes are needed: the Rellich–Dixmier proof route incorrectly says that a word of arbitrary length raises the Hermite cutoff by only one. Three Ornstein–Uhlenbeck definitions duplicate the pinned library, and one supplier list leaves its section numbers ambiguously qualified. There are three P2 findings, no small corrections and no format notes. The cited Teschl pages remain for human verification; the Lean statements elaborate.

## R01 (P2) — A word of length m can raise the Hermite cutoff by m.

The bound used to invoke Nelson’s theorem is justified by a false intermediate claim. In step 5 of §2.1, `TauCetiRoadmap/QuantumHarmonicOscillator/README.md`, line 260, “Every word of length `m`” is said to send cutoff `L` into cutoff `L + 1`. In the stated Schrödinger model, take `L = 0` and the word `Q²`: `Q²h₀ = h₀/2 + h₂/√2`, which is outside the span of `h₀,h₁`. The claimed norm bound is also independent of the word length: `‖Q⁴h₀‖² = 105/16 > 2`.

Replace that sentence with: “Each of `P̄` and `Q̄` sends cutoff `L` into cutoff `L + 1`, with norm at most `√(2(L + 1))`.” Iterating this one-factor estimate gives the displayed bound `2^(m/2) √((n + m)!/n!)` that follows it; the subsequent factorial estimate can stay.

## R02 (P2) — The three copied Ornstein–Uhlenbeck definitions already exist at the pin.

The acceptance test directs implementers to private copies of objects already supplied by the pinned library. The definitions in `TauCetiRoadmap/QuantumHarmonicOscillator/Suggested.lean`, lines 145, 151 and 156, are exactly `TauCeti.Probability.noiseKernel`, `TauCeti.Probability.ouKernel` and `TauCeti.Probability.ouSemigroup`, specialized to `ι = Fin d`. Their pinned definitions are in `TauCeti/Probability/DenoisingDiffusion/NoiseKernel.lean`, line 56, and `TauCeti/Probability/OrnsteinUhlenbeck/Basic.lean`, lines 71 and 76. All three equalities elaborate with `rfl`; the ground-state theorem also accepts the native semigroup without any additional hypothesis.

Import `TauCeti.Probability.OrnsteinUhlenbeck.Basic`, use those native names, and remove these three copied definitions. Update the copying claims in the module docstring and the README’s Layer 3 introduction and supplier contracts, lines 314 and 754, to cite the library. The `mehlerKernel` definition is a separate case and is not covered by this finding.

## R03 (P2) — The supplier list in §3.1 does not qualify its section numbers unambiguously.

The dependency list can lose supplier edges when its unqualified numbers are interpreted as sections of this roadmap. The `*Needs:*` paragraph of §3.1, `TauCetiRoadmap/QuantumHarmonicOscillator/README.md`, lines 345–348, writes `OrnsteinUhlenbeckSemigroup 1.1`, followed by bare `1.2`, `2.4` and `3.3`. This roadmap itself has §1.2, whereas the density comparison used here is OrnsteinUhlenbeckSemigroup §1.2, at line 104 of that roadmap’s README on main.

Write `OrnsteinUhlenbeckSemigroup §§1.1, 1.2, 2.4 and 3.3`, retaining the explanations of what each supplies; alternatively, repeat its full name and `§` for each item. Apply R02’s native-library substitutions to the relevant entries at the same time.

## Verified sound

Numerical entries below are rounded evaluations, not proofs. Polynomial coefficients and the displayed algebraic counterexamples were computed exactly. The eight rows labelled “headline” enumerate the README’s headline theorems.

| Statement | Instances tried | Computed left side | Computed right side | Result | Change |
|---|---|---|---|---|---|
| Conventions: CCR and Hamiltonian | `h₀,h₁` | `(PQ−QP)hₙ = −ihₙ`; `Hhₙ = (n+½)hₙ` | `−ihₙ`; coefficients `½,3/2` | Equal | None |
| 1.1 Dirac’s ladder theorem — headline | Fock vectors `h₀,h₁,h₂` | `Nhₙ`: coefficients `0,1,2`; `aⁿhₙ`: `1,1,√2` times `h₀` | `μ=n`; `aⁿ⁺¹hₙ=0` in all three cases | Equal | None |
| 1.1 adjoint hypothesis | Bilateral algebraic shift, `k=0,1` | CCR coefficient `1`; `N e₀=½e₀`; adjoint pairing `3/2` | CCR coefficient `1`; opposite pairing `1` | Negative control excludes example | None |
| 1.1 finite cutoff | Dimensions `1,2,12`, top vector | Commutator coefficients `0,−1,−11` | `1−M`: `0,−1,−11`; full CCR would give `1` | Equal; full CCR fails | None |
| 1.2 vacuum towers — headline | Unit vacuum, `n=0,1,2` | Squared norms of `bⁿh₀`: `1,1,2` | `n!`: `1,1,2` | Equal | None |
| 1.2 commutator clause | `n=0,1,2`, applied to `h₀` | `abⁿ⁺¹h₀`: `h₀,2h₁,3√2h₂` | `bⁿ⁺¹ah₀+(n+1)bⁿh₀`: same three vectors | Equal | None |
| 1.2 falling factorial | `n=2`, states `h₀,h₁,h₂,h₃` | `b²a²`: coefficients `0,0,2,6` | `N(N−1)`: coefficients `0,0,2,6` | Equal, including below cutoff | None |
| 1.2 eigenspace clause, both inclusions | `n=0,1,2` | `bⁿ(ker a)=span(hₙ)`; inverse sends `h₂` to `h₀/√2` | `ker(N−n)=span(hₙ)`; raising inverse gives `h₂` | Equal | None |
| 1.2 zero-vacuum example | `C_c^∞(ℝ)` | `aψ=0` gives `ψ=c exp(−x²/2)`; compact support forces `c=0` | All eigenspaces have dimension `0` | Consistent with ladder descent | None |
| 1.2 algebraic tensor comparison | `y⊗h₂`, `‖y‖=1`; infinite vacuum family | Image norm squared `2!/2!=1`; coefficients `2^(−k)` remain nonzero | Tensor norm squared `1`; no finite-support representation | Equal; algebraic-basis caveat necessary | None |
| CommonInvariantDomain/action/restricted | Schwartz carrier for `P,Q`; zero carrier in nonzero `H` | `action Q(h₀)=h₁/√2`; restriction has same value; closure of zero carrier is `0` | Original `Qh₀=h₁/√2`; dense carrier must close to `H` | Values tied to operators; wrong carrier excluded | None |
| 2.1 Rellich–Dixmier — headline | One Schrödinger copy, `n=0,1` | `Qh₀=h₁/√2`; `Ph₀=ih₁/√2`; `Qh₁=h₀/√2+h₂` | Basis formulas give the same three vectors | Equal | R01 concerns proof route |
| 2.1 multiplicity and zero space | `H=0`; two Schrödinger copies | `ker A` dimensions `0,2`; bases indexed by `∅`, `Fin 2` | Hilbert sums `0`, `L²⊕L²` | Equal | None |
| 2.1 essential-self-adjointness control | `C_c^∞(0,1)`, `n=1` | Multiplication `Q` has squared norm at most `1` on a unit vector | Claimed basis would give `1+½=3/2` | Missing hypothesis would contradict bound | None |
| 2.1 CCR control | `H=ℂ`, `P=Q=0` | `‖Qe₀‖²=0`; commutator `0` | Basis conclusion requires `½`; CCR requires `−i` | Excluded by CCR | None |
| 2.1 phase conversion | `j=1,2` | `(−i)^j i`: `1,−i` | `(−i)^(j−1)`: `1,−i` | Equal | None |
| 2.1 word cutoff | `L=0`, word `Q²` | `Q²h₀=h₀/2+h₂/√2`; `h₂` coefficient `1/√2` | Membership in cutoff `1` would force coefficient `0` | False | R01 |
| 2.1 word norm | `L=0`, word `Q⁴` | Squared norm `105/16` | Stated squared upper bound `2`; iterated bound `2⁴·4!=384` | First bound false; iterated bound holds | R01 |
| L2 carrier | `h₀,h₁`; zero function | Lebesgue squared norms `1,1,0` | Native `Lp ℂ 2 volume` norms squared `1,1,0` | Same carrier | None |
| noiseKernel | `a=1,0`; dimension `0` | Laws `δ_x,γ`; dimension-zero law `δ₀` | Native laws `δ_x,γ,δ₀`; equality proof `rfl` | Duplicate definition | R02 |
| ouKernel/ouSemigroup | `t=0`; `t=−1`, `He₂`, `x=0` | Identity at zero time; negative-time value `−1` | Native values identical by `rfl`; spectral extrapolation would give `−e²` | Duplicate; negative-time hypothesis necessary | R02 |
| mehlerKernel | `d=1`, `x=y=0`, `t=log 2`; `d=0` | `2/√3`; `1` | Gaussian-density normalization `2/√3`; singleton density `1` | Equal | None |
| groundStateTransform | `g=1,He₁,He₂` | `Wg=h₀,h₁,√2h₂`; squared norms `1,1,2` | Gaussian squared norms `0!,1!,2!` | Equal | None |
| 3.1 OU–oscillator comparison — headline | `g=He₂`, `t=log 2` | `W(P_tg)=√2h₂/4` | Hermite series has sole term `√2h₂/4` | Equal | R02 changes names only |
| 3.1 dilation control | `He₂` | Correct polynomial factor `2x²−1`: values `−1,1` at `0,1` | Undilated factor `x²−1`: values `−1,0` | Not proportional | None |
| 3.1 generator sign | `g=1,u,u²−1` | `W(Lg)=0,−h₁,−2√2h₂` | `−(H−½)Wg=0,−h₁,−2√2h₂` | Equal | None |
| 3.1 supplier list | Four cited external sections | Resolved content: kernel, density, eigenfunctions, hypercontractivity | Written qualification: one bare opener and three bare numbers | Content exists; qualification ambiguous | R03 |
| 3.2 heat kernel and trace — headline | `t=log 4`; diagonal Gaussian integral | Trace series `(½)/(1−¼)=2/3` | Diagonal integral and `1/(2sinh(log 2))=2/3` | Equal | None |
| 3.2 heat eigenaction | `t=1,x=.3`, `n=0,1,2` | Integrals approximately `.4355339752,.0679772842,−.0341768419` | `e^(−(n+½))hₙ(.3)` gives the same values | Equal numerically | None |
| 3.2 OU transport | `t=1,x=1,y=0` | Heat kernel `.1908674909` | Dilated OU expression `.1908674909`; undilated `.2064045842` | Equal; wrong dilation fails | None |
| 3.2 Mehler power series | Degrees `0,…,6`, after multiplying by `√π` | Degree two `2x²y²−x²−y²+½`; degree-six constant `5/16` | Same coefficients; all seven difference polynomials `0` | Exact equality through degree six | None |
| 3.2 total-function boundary | `t=0` | Lean kernel `0`; reciprocal trace expression `0` | Identity nuclear norm `∞` | Strict positivity essential | None |
| 3.2 halving and mean energy | `β=log 4` | `Z=2/3`; `−(log Z)'=5/6` | Double Hamiltonian trace `4/15`; `½coth(log 2)=5/6` | Normalization distinguished | None |
| 4.0 Schwartz expansion — headline | `f=h₃`; zero function | Coefficients `c₃=1`, other `cₙ=0`; all zero for `f=0` | Finite-set sums eventually `h₃`; identically `0` | Equal in every seminorm | None |
| 4.0 cited bounds | `h₀`; `xhₙ`, `n=0,1,2` | `p₁₀(h₀)=π^(−¼)e^(−½)`; squared norms `½,3/2,5/2` | First value `.4555806720`; `n+½=½,3/2,5/2` | Equal; uniform-in-n bound impossible | None |
| 4.0 pointwise and seminorm conventions | `h₀`, `x=0,1` | Squared values `π^(−½)`, `π^(−½)e^(−1)` | Both at most `π^(−½)<2` | Consistent with native and DLMF bounds | None |
| 4.1 unitary Mehler formula — headline | `n≤2`, three listed times and three listed positions | 27 integrals; at `(π/2,0,0)`, `.5311259660(1−i)` | 27 spectral values; maximum discrepancy `4.1·10⁻¹⁵` | Equal numerically | None |
| 4.1 square-root branch | `t=π/2`, `h₀`, `x=0` | Correct `.5311259660(1−i)` | Wrong branch `.5311259660(1+i)` | Wrong branch differs by `i` | None |
| 4.1 Fourier scaling | `t=π/2`, `h₀,h₁` | Phases `e^(−iπ/4)`, `e^(−3iπ/4)` | `e^(−iπ/4)(−i)^n`, `n=0,1` | Equal after stated dilation | None |
| 4.1 integrability control | `f=(1+|x|)⁻¹` | Squared integral `2`; absolute integral `∞` | Kernel absolute integral `∞` at every `x` | L¹ hypothesis necessary | None |
| 4.2 Heisenberg evolution — headline | `h₀`, `t=.7` | `Qφ=(.6642368153−.2424653649i)h₁`; `Pφ=(.2424653649+.6642368153i)h₁` | Both rotated expressions have these coefficients | Equal | None |
| 4.2 matrix rotation | Cutoff dimension `12`, `t=.7` | Conjugated lowering coefficient `√n e^(−.7i)` | Predicted coefficient `√n e^(−.7i)`; maximum Q/P discrepancy `1.7·10⁻¹⁵` | Equal, including top edge | None |
| 4.2 parity and period | `n=0,1,2`, `t=π,2π` | Phases at `π`: `−i,i,−i`; at `2π`: `−1,−1,−1` | `−i(−1)^n`; constant `−1` | Equal | None |
| 4.2 expectation rotation | `ψ=(h₀+h₁)/√2`, `t=π/2` | `q(t)=0`, `p(t)=−1/√2` | Initial `q=1/√2,p=0` rotated to `0,−1/√2` | Equal | None |

- Eight sampled targets examined: §§1.1, 1.2, 2.1, 3.1, 3.2, 4.0, 4.1, 4.2. Four source-locator checks completed: Dixmier p. 264; Théorème 1, p. 265 and proof pp. 265–267; DLMF 18.18.28; DLMF 18.14.9. Teschl’s two locators remain unverified.
- Eight headline theorems are present in `Suggested.lean`; all 19 actual declarations were inspected with `#check @name`. No section hypothesis disappeared; in particular completeness, formal adjointness, time inequalities and L¹ integrability remain explicit. The two native seminorm bounds are correctly cited rather than restated.
- Thirty-two Tau Ceti declarations compared, including `TauCeti/Analysis/SpecialFunctions/Hermite/Function/Ladder.lean:109`, `TauCeti/Analysis/SpecialFunctions/Hermite/Function/Schwartz/Seminorm.lean:222`, `TauCeti/Analysis/SpecialFunctions/Hermite/Function/Schwartz/Complex.lean:91`, `TauCeti/Analysis/SpecialFunctions/Hermite/Function/HilbertBasis.lean:101`, `TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Diagonal.lean:77`, `TauCeti/Analysis/OperatorIdeal/Nuclear/Basic.lean:54`, and the three definitions in R02.
- Four Mathlib definition bodies checked at `Mathlib/Analysis/InnerProductSpace/LinearPMap.lean` (lines 72 and 150), and `Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean` (lines 738 and 1339): formal adjointness alone asserts no density; the adjoint uses a zero fallback without density; multiplication uses a zero fallback without temperate growth; Schwartz-to-Lp uses a measure of temperate growth. The hypotheses and polynomial multiplier here avoid those fallbacks.
- Fourteen supplier-use entries resolved below against main, with scope/consumer citations also read; no missing supplier section, upward edge, cycle or newly introduced supplier gap found. R03 concerns the written qualification of existing sections.
- All worker automatic checks passed, including the targeted build, dependency check and supplier-gap check. Independent elaboration of the original file passed with eight `sorry` warnings only. The native OU module build and the three `rfl` comparisons passed.
- All eight admitted theorems retained their admissions under separate `simp`, `rfl` and `infer_instance` attempts; the library candidates inspected provide no single-lemma replacement for a whole headline. No padding correction. The PR description describes the new folder and its eight theorems accurately; no changes outside this folder were present.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | UnboundedOperators §5.3 | Yes, README line 842; Suggested line 304 | Yes | Common invariant domains and Nelson’s mixed-word factorial criterion; R01 repairs the application. |
| 2.1 | VonNeumannAlgebras V10.ClosedOperators | Yes, README line 2691 | Yes | Closed densely defined operators, positive self-adjoint products and polar decomposition. |
| 2.1 | SelfAdjointSpectralTheory SA-E01 | Yes, README line 1463 | Yes | Self-adjoint spectral measure, without a separability restriction. |
| 2.1 | SelfAdjointSpectralTheory SA-E03 | Yes, README line 1474 | Yes | Spectral projections. |
| 2.1 | SelfAdjointSpectralTheory SA-E08 | Yes, README line 1522 | Yes | Support on the spectrum. |
| 2.1 | SelfAdjointSpectralTheory SA-E09 | Yes, README line 1525 | Yes | Self-adjoint restriction to spectral subspaces. |
| 2.1 | SelfAdjointSpectralTheory SA-E10 | Yes, README line 1528 | Yes | Resolvent in a gap of spectral support. |
| 2.1 | SelfAdjointSpectralTheory SA-E13 | Yes, README line 1554 | Yes | Form bounds, including a singleton support. |
| 2.1 Check | UnboundedOperators §5.6 | Yes, README line 915 | Yes | Finite Hermite-span and Schwartz oscillator cores. |
| 3.1 | OrnsteinUhlenbeckSemigroup §1.1 | Yes, README line 77 | Yes | Kernel and semigroup; native definitions supersede the copies, R02. |
| 3.1 | OrnsteinUhlenbeckSemigroup §1.2 | Yes, README line 104 | Yes | Density with respect to the standard Gaussian, for positive time. |
| 3.1 | OrnsteinUhlenbeckSemigroup §2.4 | Yes, README line 267 | Yes | Hermite-product eigenfunctions, for nonnegative time. |
| 3.1 | OrnsteinUhlenbeckSemigroup §3.3 | Yes, README line 375 | Yes | Hypercontractivity includes p=q=2; native contraction also exists. |
| 3.2 | OrnsteinUhlenbeckSemigroup §1.2 | Yes, README line 104 | Yes | The same density and Mehler kernel used in transport. |

The two operator-theory suppliers above are `TauCetiRoadmap/OperatorTheory/UnboundedOperators` and `TauCetiRoadmap/OperatorTheory/SelfAdjointSpectralTheory`; the other supplier folders are directly under `TauCetiRoadmap`.

Downstream use: Rellich–Dixmier uniqueness, seven clauses: complex Hilbert carrier → Mathlib inner-product space and completeness; dense invariant domain → UnboundedOperators §5.3 and the copied structure; symmetry → `LinearPMap.IsFormalAdjoint`; CCR and essential self-adjointness → explicit §2.1 hypotheses; self-adjoint closures and Hilbert-basis matrices → §2.1. All are expressed by `rellich_dixmier`; the zero-space case uses an empty multiplicity type.

Downstream use: the heat kernel and partition function, six clauses: complex Lebesgue L² → native `Lp`; oscillator spectral action → the Hermite basis and QuantumFoundations §9.2 with the factor ½; positive time → §3.2; everywhere absolute integrability and L² equality → §3.2 via §3.1 and OrnsteinUhlenbeckSemigroup §1.2; trace gauge and diagonal integral → §3.2 and the native diagonal-operator API; Gaussian transport → §3.2. `heat_eq_mehlerHeatKernel` states all six.

Downstream use: oscillator propagation and Schwartz rotation, six clauses: complex L² and Schwartz carriers → Mathlib; spectral action → native Hermite basis and QuantumFoundations §9.2; kernel time interval and L¹ condition → §4.1; kernel equality → §4.1; Schwartz preservation → §4.2 using §4.0 and native seminorm bounds; both signed Q/P identities → §4.2. `propagator_eq_mehlerPropagatorKernel` and `heisenberg_rotation` state these clauses.

With the native OU module loaded alongside the acceptance test, these comparison statements elaborated:

```lean
open TauCetiRoadmap.QuantumHarmonicOscillator
example (d : ℕ) (a : ℝ) :
    noiseKernel (d := d) a = TauCeti.Probability.noiseKernel (ι := Fin d) a := rfl
example (d : ℕ) (t : ℝ) :
    ouKernel (d := d) t = TauCeti.Probability.ouKernel (ι := Fin d) t := rfl
example (d : ℕ) (t : ℝ) (f : EuclideanSpace ℝ (Fin d) → ℝ) :
    ouSemigroup t f = TauCeti.Probability.ouSemigroup t f := rfl
```

The ground-state expansion with `TauCeti.Probability.ouSemigroup` substituted also elaborated by the existing theorem, with exactly `0 ≤ t` and `MemLp g 2 (stdGaussian _)`, and no additional hypothesis.

Dependency-check output:

```text
depcheck: 155 roadmaps, 802 edges, 0 problem(s)
```

Overlap check: read FractionalFourierTransform (#3283), SegalBargmannSpaceAndCoherentStates (#3282), OrnsteinUhlenbeckSemigroup (main and #6810), SchrodingerOperatorsAndSpectralTypes (main and #6810), and QuantumFoundations (main and #4629). FractionalFourierTransform consumes these kernel and rotation results; SegalBargmannSpaceAndCoherentStates owns holomorphic Fock/coherent-state constructions and consumes the abstract ladder. OrnsteinUhlenbeckSemigroup owns the Gaussian kernel and Hermite eigenfunctions; the oscillator transport belongs here. QuantumFoundations owns the closed oscillator and functional calculus. SchrodingerOperatorsAndSpectralTypes owns general spectral-type and Schrödinger-operator theory, with no shared headline. The native duplication is R02; no competing owner of these eight headline statements was found.

Source independence: 14 passages compared across the eight numbered sections and the Lean docstrings with Dixmier and DLMF; no copied prose or borrowed examples found. DLMF has the largest share: 5 of 12 inline locator occurrences, excluding the bibliography. Its §18.18 contents run through polynomial-series identities, not these layers; Dixmier’s introduction/one-degree/multiple-degree structure is also different. The dependencies force 1.1 → 1.2 → 2.1 and 3.1 → 3.2, with 4.0 → 4.2 independent of both. Teschl’s text was unavailable for wording comparison; its public contents were read.

Research link: Dixmier (1958), Théorème 1, establishes uniqueness for canonical commutation relations, the research problem served by Layers 1–2. Layers 3–4 provide the spectral and harmonic analysis used by the fractional Fourier and metaplectic consumers named in the README; Teschl’s AMS monograph places these operators in Schrödinger spectral theory. [Dixmier](https://www.numdam.org/item/CM_1956-1958__13__263_0/), [Teschl](https://www.mat.univie.ac.at/~gerald/ftp/book-schroe/).

Scope: mainstream mathematics — Spectral and harmonic analysis: Dixmier, Compositio Mathematica 13 (1956–1958); Teschl, AMS (2014); NIST/DLMF’s Cambridge University Press handbook (2010). Venues verified from [Numdam](https://www.numdam.org/item/CM_1956-1958__13__263_0/), [Teschl’s author page](https://www.mat.univie.ac.at/~gerald/ftp/book-schroe/) and [NIST](https://www.nist.gov/publications/nist-handbook-mathematical-functions).

The cited literature’s authors do not match brettkoonce; the author’s earlier OrnsteinUhlenbeckSemigroup roadmap supplies standard published mathematics, not a personal new notion. The lowest rung uses existing complex inner-product spaces, partial operators and Hermite Hilbert bases. The headline claims are mathematical operator and convergence theorems, despite their physical notation.

## Not verifiable

- Teschl, second edition, §8.3 p. 213 and Theorem 8.6 pp. 214–215: the source service rejected the verified author-page PDF URL; no alternate copy was sought, and no finding relies on its unread text.
- The section check is unavailable in this checkout: `.github/scripts/check_sections.py` is absent. No substitute checker was used.
- Rellich (1946) was checked only through Dixmier’s account on p. 264, as the README cites it.

## Source issues

- **Gap** in dixmier at Théorème 1, proof, printed p. 266: the source says the polar-decomposition argument forces `ker T ≠ 0` without separating the zero Hilbert space; it should first dispose of `H = 0`, then use nonempty spectrum for `H ≠ 0`; affects the proof.

## For the human reviewers

- Verify Teschl’s §8.3 p. 213 and Theorem 8.6 pp. 214–215 from a legally supplied copy. His author page confirms permission for the PDF, but the source service rejected its URL; these locator checks remain incomplete.
