# Review of IrregularSingularitiesOfLinearSystems (pull request #3491 at e045dc5)

**Verdict:** needs changes

**Summary.** Changes are needed, but they are two one-line repairs: the prose target of §1.2 on a diagonalizable leading term has `P` and `P⁻¹` exchanged and is false as written, and the Summary's classification sentence is false without the normalization `G(0) = 1` that §4.1 carries. Every statement of `Suggested.lean` survived the adversarial pass (the Euler system was recomputed through Layers 1–5 and agrees with every theorem and Check). There are four small corrections and two format notes, none blocking. For the humans: the published Loday-Richaud volume and Wasow could not be read, so the page locators into them are unverified.

## R01 (P2) — The reduction of a diagonalizable leading term in §1.2 has `P` and `P⁻¹` exchanged, so the gauge it names is not a gauge of `A`.

The prose target (README line 165) says that for `A(0) = P D P⁻¹`, "`P⁻¹ T` with `T` the normal-form gauge of `P⁻¹ A P` is the unique gauge with constant term `P⁻¹`". An implementer who formalizes this sentence proves nothing, and Layers 2–4 rest on this reduction for every non-diagonal `A(0)`.

With `Ã = P⁻¹ A P` and `z^(r+1) T′ = Ã T − T Λ`, multiplying on the left by `P` gives `z^(r+1) (P T)′ = A (P T) − (P T) Λ`; so the gauge of `A` is `P T`, with constant term `P`. At order zero a gauge `S` needs `A(0) S(0) = S(0) D`, which `P` satisfies and `P⁻¹` does not. Instance: `P = [[1, 1], [0, 1]]`, `D = diag(1, 0)`, `A = P D P⁻¹ = [[1, −1], [0, 0]]` constant, `T = 1`: `A P − P D = 0`, while `A P⁻¹ − P⁻¹ D = [[0, −2], [0, 0]] ≠ 0`.

Smallest change: "`P T`, with `T` the normal-form gauge of `P⁻¹ A P`, is the unique gauge with constant term `P`".

## R02 (P2) — The Summary's classification sentence is false without the normalization `G(0) = 1`.

The Summary says: "two systems with the same normal form are holomorphically equivalent exactly when their Stokes matrices agree". A reader who stops at the Summary takes away a statement that §4.1 does not make and that fails.

Instance: the Euler system `A = [[−1, z], [0, 0]]` and its conjugate by `D = diag(2, 1)`, `A′ = [[−1, 2z], [0, 0]]`. They are holomorphically equivalent (by the constant gauge `D`), have the same `Λ = (−1, 0)`, and `T′ = D T D⁻¹ = [[1, 2Ê], [0, 1]]`, so the Stokes entry at `π` is `−4πi` for `A′` against `−2πi` for `A`. In general a holomorphic equivalence has `G(0)` constant diagonal and conjugates the Stokes matrices by it. §4.1 and its Lean statement are right: they ask for `G(0) = 1` and for `G` to carry `F` to `F′`.

Smallest change: in the Summary, "are equivalent by a holomorphic gauge with `G(0) = 1` exactly when the Stokes matrices of their sectorial solutions on a common chain agree" (and, if wished, the same qualifier in the bold title of §4.1).

## C01 — The routes of §§2.4, 2.6, 3.1 and 3.2 cite the flatness criterion of §2.1 for exponentials it does not cover when `r ≥ 2`.

§2.1 states the criterion for the monomial `exp(a z^(−r)) z^μ` on a closed arc. The routes apply it to `exp(q_i − q_j) z^(L_i − L_j)`, where `q_i − q_j` is a polynomial of degree `r` in `1/z` with lower-order terms as soon as `r ≥ 2` and `Λ` has middle coefficients. For such an exponential the closed-arc equivalence fails: with `r = 2`, `exp(i/z² − 1/z)` has modulus `exp(−1/|z|)` on the direction `φ = 0`, flat on the closed arc `[0, 0]`, although `Re(i e^(−2iφ)) = 0` there. The theorems that use it are unaffected, since they need only the open-arc form: `exp(q) z^μ` with leading term `a z^(−r)` is flat on every closed subarc of an open arc exactly when `Re(a e^(−irφ)) < 0` on the open arc (a zero of the leading term in the interior has the wrong sign on one side). Stating that form as a prose target of §2.1, and pointing the four routes at it, closes the gap.

## C02 — The Checks cite `notes/check_formal.out` and `notes/check_stokes.out`, which are not in the folder.

About twenty Checks give these files as the record of their numerical values (for example the Check of §1.2 at line 179 and of §3.1 at line 555). The folder holds only the README, `Suggested.lean` and `metadata.toml`, so a reader cannot follow the pointer. Either drop the file names (the values stand on their own; those I recomputed agree) or say where the outputs are kept.

## C03 — Five declarations of `Suggested.lean` restate README Checks, and `eulerSeries` is the sibling's Euler series under a second name.

The section "Checks with a Lean name" (`eulerSystem`, `eulerSeries`, `isFormalGauge_eulerSystem`, `not_exists_formalBlockSplitting_rank_zero`, `exists_laurent_solution_X_pow_succ`) mirrors the Checks of §§1.1–1.3; none closes in one tactic, but each is a single small computation and none is a headline. They are already marked as Checks, which is the main thing. Two options: keep them in the README only, or keep the Euler gauge alone as the one worked instance. Separately, `eulerSeries` has the coefficients of BorelSummabilityAndResurgence §4.4 (`eulerCoeff`); a clause in its docstring naming that owner would avoid two unrelated definitions of one series.

## C04 — The hypothesis `hA` of `monodromy_eq_mul_inv_prod_stokes` is used by neither the statement nor its route.

The route of §3.3 uses only that `W` and the `F ν E` are holomorphic and that the Stokes relations hold; the differentiability of `W` and of the `F ν` is given by `hW` and `hF`, and nothing needs `A` holomorphic on the punctured disc. The Conventions (line 98) describe the hypothesis as if it carried weight. Drop it, or say that it is there only to keep the statement within the roadmap's standing setting.

## N01 — The module docstring lists the prose headlines but does not say what the `r`-summability of §5.1 lacks at the pins.

One clause would do: its statement needs the sibling's `k`-summability, which the pinned libraries do not have.

## N02 — "Stokes matrix" in §3.1 is the wide sense (any two overlapping sectorial solutions).

The 2014 preprint of the main source (LodayRichaud2016 lines 3304–3313) reserves the term for the matrices attached to anti-Stokes directions, which here is §3.2. A clause in §3.1 saying that the wide sense is meant would spare a reader of the source a moment of doubt.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 block splitting | `[[1,X],[0,0]]` at `r = 0, 1`; `A₀ = 1` two blocks; empty `ι`; empty labels | `r=0`: `t₁ = t₁ + 1`; `r=1`: `T₀₁ = −∑(n−1)! zⁿ`; `A₁` off-diagonal `≠ 0 = B₁` | true; needs `r ≥ 1` and coprimality |
| 1.2 normal form | Euler system; `diag(2,−1)+z[[1,2],[3,4]]+z²[[0,1],[−1,0]]` | `X²Ê′ + Ê = X`; `B₁ = (1,4)`, `B₂ = (2,−2)`, `T₀₁ = −2/3, −11/9` | true; Checks agree |
| 1.2 diagonalizable target | `P=[[1,1],[0,1]]`, `D=diag(1,0)` | `AP − PD = 0`; `AP⁻¹ − P⁻¹D = [[0,−2],[0,0]]` | false as written: R01 |
| 1.3 scalar, classification, isotropy | `c = m X^r`, `c = X^r/2`, `c = X^(r+1)`; `r = 0` pairs | `v X^r + X^(r+1)u′/u = c`; `r=0`: `X·(−X⁻²) = −X⁻¹` | true for all `r`; isotropy needs `r ≥ 1` |
| 1.4 fundamental solution (sample) | derivative of exponent | `L + ∑_{k<r} Λ_k e^(−(r−k)ζ) = e^(−rζ) Λ(e^ζ)` for `deg ≤ r` | true; source supports |
| 1.5 determinant (sample) | Euler; `n = 0` | `det = 1`; Liouville `X^(r+1)(det T)′ = (tr A − tr B) det T` | true for all `r` |
| 2.1 flatness (sample) | `a = 0`; empty arc; `Re = 0` direction; `r = 0`; non-monomial `r = 2` | ratios `24.2`, `801`, `215` reproduced; `exp(i/z² − 1/z)` flat at `φ = 0` | stated iff true; C01 for its uses |
| 2.2 arcs | Euler; `r = 2`, `ev = (1,0)`; length `> 2π/r` | directions `kπ`; `kπ` and `π/2 + kπ`; interval of length `> π/r` meets lattice | true |
| 2.3 local existence (sample) | `H`-equation; path cases | `z^(r+1)H′ = ΛH − HΛ − G⁻¹K(1+H)` rederived; `Re q_jk` monotone on each path | statement standard; route plausible |
| 2.4 gluing (sample) | Euler arcs at `0.3`, `π ∓ 0.3`; `m = 0` | flat arc of a pair contains left or right arc; angle-threshold sets closed under composition | true |
| 2.5 existence with Gevrey bound (sample) | empty arc; `n ≤ 1`; arc `(−3π/2, 3π/2)` of Euler | vacuous; convergent `T`; non-generic arc still carries a solution (no converse claimed) | true |
| 2.6 uniqueness (sample) | opening exactly `π/r`: `f + c e^(1/z)` | flat on closed subarcs of `(π/2, 3π/2)` | true; sharp |
| 2.7 expansion (sample) | `F = 0`; `F D` | `U = T⁻¹c` solves isotropy equation, `U(0) = 1` so `U = 1` | true; needs `c₀ = 1` |
| 2.8 Gevrey order (sample) | `z³f′ = f + z` | `|f_{2k+1}| = (2k−1)!!`; ratio `0.1496` at `n = 11`; order `1/3` fails (`≈ −1319` then positive) | true |
| 3.1 Stokes matrices | Euler at `π` | residue gives `f₂ − f₁ = −2πi e^(1/z)`, `S₀₁ = −2πi`; `−cos φ > 0` near `π` | true; conventions consistent |
| 3.2 direction and rotation (sample) | overlap `(α ± π/(2r))` | only pairs with direction `α` flat; `S̃ = e^(−2πiL) S e^(2πiL)` rederived | true |
| 3.3 monodromy (sample) | Euler, `L = 0`; `m = 0`; `deg Λ > r` | `f(ζ+2πi) = f + 2πi e^(1/z)` from `E₁`; formula rederived; vacuous at `m = 0` | true; `hA` unused (C04) |
| 3.4 triviality (sample) | convergent `T`; `n ≤ 1`; Euler | sum of `T` continues to `|z| < ρ`; periodic gluing gives bounded function | true both ways |
| 4.1 classification (sample) | `A′ = DAD⁻¹`, `D = diag(2,1)`; long arcs | `S′₀₁ = −4πi`; `G = F′F⁻¹` consistent on `sector 0 ∩ sector ν`, periodic on sector `m` | Lean and §4.1 true; Summary false (R02) |
| 4.2 realization (sample) | all `S = 1`; `S₁₀ ≠ 0` at `π`; constant term `M` | `A = diag Λ`; excluded by pattern; `M⁻¹F` normalizes `T(0) = 1` | true |
| 5.1 summability (sample) | Euler; `θ` not anti-Stokes | closed arc of length `π/r` contains a Stokes arc only if `θ = α` | true |
| Local copies | `logSector`, `HasAsymptoticExpansion` | bodies identical to the owners' | verbatim |

- Source locators checked against a text: 11 (Sabbah2013 line 6591; LodayRichaud2016 lines 709, 1006, 3026, 3228, 3299, 3688, 4347, 4863, 4959, and the definitions at 3091, 3127 and 3190), all in content; the published numbering of Loday-Richaud could not be confirmed.
- Library declarations opened at the pin (Mathlib 1b1ccf4): 9 files, `PowerSeries/Derivative.lean:50`, `LaurentSeries.lean:177`, `Charpoly/Basic.lean:222`, `HahnSeries/Basic.lean:358`, `SpecialFunctions/Exp.lean:419`, `Calculus/MeanValue.lean:558`, `Matrix/Block.lean:363`, `Analytic/Uniqueness.lean:224`, `RemovableSingularity.lean:101`; all exist as cited.
- Pinned Tau Ceti (2fd255d) and Mathlib searched for asymptotic expansions, sectors, Gevrey, Stokes matrices, Taylor power series: no duplicate of a target.
- Cross-roadmap citations resolved: AsymptoticExpansions §§1.1, 1.5, 1.6, 10.4; PainleveEquations §§1.1, 4.1; PadicDifferentialEquationsAndRigidCohomology §RD.6.52a; FormalConnectionsOpers §6.2; ComplexComparisonPartII C5.6 (all on main); BorelSummabilityAndResurgence §§2.1, 2.6, 3.1, 4.3, 4.4, 5.3 (open, adds a new folder). All state what is consumed.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and no error; `#check @name` signatures compared with the README; the only binders dropped are unused `Fintype`/`DecidableEq` instances on definitions.
- One-tactic probe (`simp`, `rfl`) on all 20 sorried theorems: none closes.
- Pull-request text against the head: counts (17 + 3 theorems, 16 + 2 + 2 definitions, 10 prose headlines), suppliers and pins agree.

Overlap check: read BorelSummabilityAndResurgence, AsymptoticExpansions, PainleveEquations, SpecialFunctionsHeun, QDifferenceIsomonodromy, TurningPointsAndUniformAiryExpansions; `logSector`, Gevrey asymptotics, `k`-summability and the Euler series: BorelSummabilityAndResurgence; `HasAsymptoticExpansion` and the rank-one second-order theory: AsymptoticExpansions; rank-two family statements: PainleveEquations; general `n`: this roadmap.

Source independence: 12 passages compared with 2 sources (the 2014 preprint of Loday-Richaud and Sabbah), none shared; largest share Loday-Richaud, 31 of 39 mentions; contents compared with the preprint's table of contents: independent (Stokes matrices precede the classification here and follow it there; Layer 2 draws on three chapters and on Wasow). The published volume and Wasow were not read.

Research link: The headline targets are the Malgrange–Sibuya classification and the single-level summability of formal solutions as in Loday-Richaud 2016, with the sectorial lifting that Sabbah 2013 uses for the Riemann–Hilbert correspondence; rests on the README's references and the two texts read.

## Not verifiable

- Loday-Richaud, LNM 2154 (2016): the published text is behind a paywall. The sources service found no legal copy; the author's 2014 HAL preprint (hal-01011050) was read instead, with chapters numbered one higher and a shorter chapter on systems. Every page number, and the locators with no counterpart there (p. 103; Lemma 3.4.3 and its remark; Lemma 3.5.13 and pp. 104–105; Proposition 3.5.8; Theorem 3.5.14; §3.5.4; Definition 7.3.4 and Theorem 7.3.5), are unverified; this covers the sampled §§2.4, 2.6, 3.2 and the proof cited in §4.2.
- Wasow, *Linear Turning Point Theory* (1985): paywalled; §2.3 p. 16 and Theorem 3.3-1 with pp. 42–44 (sampled §2.3, and §1.1) are cited by locator only.
- Sabbah, Theorem 12.5: read in arXiv v5, where it is on printed pp. 176–177; page 181 of the published volume was not checked.
- The numerical values of the Checks beyond those in the table (for example the constant `0.389 · 3ᴺ` of §2.5 and the 30-digit agreements) were not recomputed.

Automatic checks set aside as false positives: the section comment "Supplier contracts from Mathlib" of `Suggested.lean` was flagged as a header with no declaration under it; it heads the `#check` lines that pin library declarations, which is their permitted use.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators (Loday-Richaud, LNM 2154) was read only in the author's 2014 HAL preprint, whose numbering and section structure differ; wording and arrangement were compared with that preprint, not the published volume.
- **Licence.** The README's "Prior formalization" names the author's repository lean-CKMA (Apache 2.0) and says none of the material is formalized there; the repository was not opened.
- **Scope.** PainleveEquations §4.1 on main owns the rank-two family versions of §§1.3, 2.3–2.6, 4.1–4.2; this roadmap states general `n` and says so in "Not owned here". Whether that split is the wanted one is yours to confirm.
