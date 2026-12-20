# PORT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions

- **Branch:** `roadmap/tent-sums-of-frobenius-traces-and-zeros-of-elliptic-l-functions`
- **Head commit:** `f18bb59e2be9f29c78f063b1fa3685bb69430978`, "TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions: roadmap (README, Suggested.lean, metadata)", on `ff0b618`.
- **Folder:** `TauCetiRoadmap/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/`, holding `README.md`, `Suggested.lean` and `metadata.toml`. Nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions.Suggested`:

    Build completed successfully (9220 jobs).

There are 9 warnings, all "declaration uses `sorry`", at lines 117, 134, 146, 174, 188, 207, 229, 243 and 254. There are no other warnings and no errors.

## Gate

    gate TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

Dependency check (`gate --depcheck … --movable`). There is no UPWARD, CYCLE or `moved:` line:

    depcheck: 54 roadmaps, 186 edges, 0 problem(s)

Section check (`gate --sections … --base origin/main`):

    sections: 0 finding(s) against ff0b6189a0e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the final README finds no cross-roadmap citation or Lean name missing anywhere. Two names flagged earlier, `HW.EllipticRH` and `HW.IsLFunction`, are declarations of the external source OAI26lib, named in locators. I confirmed by grep that the pinned Mathlib and Tau Ceti lack them; they make no library claim.

## Draft pull request body

Adds the roadmap TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions (math.NT, core). For an elliptic curve `E` over `ℚ` and a width `h > 0`, it builds the tent sum `T_(E,h)(d) = Σ_(p, j) (log p) p^(−j/2) b(p^j) max(h − |d − j log p|, 0)` of the normalised Frobenius power sums `b(p^j)`. It proves that tent sums control the zeros of the completed L-function `Λ(E, s)` in both directions:

- **From bounded tent sums to the Riemann hypothesis.** A zero criterion for meromorphic functions whose negative logarithmic derivative is a Dirichlet series with tent sums of subexponential growth gives the Riemann hypothesis for `L(E, s)` from one bounded tent sum of width at most `log 2`. Over every number field it gives the zero-free form.
- **The converse, by an explicit formula.** An explicit formula for the tent sums of a Tau Ceti L-function record whose completion has order at most one gives the converse: the Riemann hypothesis for `E` is equivalent to bounded tent sums, with the centre term `−r h²` uniform in the width and the weighted count `−Σ (x − j log p)(log p) p^(−j/2) b(p^j) = (r/2)x² + (log(2π/√N) + γ)x + O(1)`.
- **Symmetric powers.** The same deduction applies to the symmetric powers of `E` under their continuation hypothesis.

The roadmap is needed because these statements are the exact interface between Frobenius-trace cancellation and the location of zeros. It makes no unconditional claim about zeros: an unrefereed manuscript asserts the tent bound, and that derivation is outside the roadmap. The layers rest on EllipticCurvePeriodsAndModularParametrizations, EllipticCurveModularity, RiemannHypothesisStatementsAndConsequences and ModularityAndLanglandsExtensions, and on Tau Ceti's L-function records, Hadamard factorization and Laplace transforms. `Suggested.lean` states the zero criterion, the elliptic and number-field statements, the explicit formula, the record and elliptic equivalences, the centre-term bound and the weighted count. The critical-line statement for symmetric powers is not statable at the pins, which have no completed symmetric-power L-function.

## Roadmaps this one depends on that are still pull requests

None. Every `*Needs:*` citation is of a roadmap on main. RankAndOrderOfVanishingForRationalEllipticCurves is named only in prose in Scope and ownership, not as a supplier.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form, and it is ported byte for byte.
- It states only headline theorems, with the 9 definitions they need, each with a real body.
- It has no sorry'd data, no `set_option` and no padding.
- Its module docstring names the one headline that is not statable (6.3).
- Every statable headline is stated: 3.4, 4.2, 4.3, 5.2, both statements of 5.3, both of 5.5, and 5.7.
- 2.3 (the finite order of `CuspForm.frickeCompletedL`) and 5.6 (the ramp sum of a record) are supporting results, not headlines. They stay README targets.

The package README was already in the upstream order:
- the `**Summary.**` overview and `## How to read the build`;
- Conventions, then Layers 1–6, each ending with Examples and Dependencies;
- Downstream consumers, Scope and ownership, Exact supplier contracts, References.

No reordering was needed.

## Supplier replacements and duplication removals

**Supplier replacements: none.** Every supplier declaration the README names exists at the pins. I checked all 81 dotted names and every undotted identifier by grep. The only names absent from the pins are this roadmap's own declarations, notation (`F_E`, `N_E`, `b_4`), and the OAI26lib source names noted above. No restatement of a supplier was found.

**Duplication sweep, by object.**
- I searched for tent sums, tent kernels, ramp sums, screw functions, triangle test functions, Euler sums of a record and explicit formulas. The search covered main and the open heads, with `roadmaps grep` and the 56 sibling checkouts. I also read SelbergClassZeros (#7253) with `roadmaps show`.
- No roadmap states tent sums, Euler sums of a record, the elliptic logarithmic derivative, or the finite order of `frickeCompletedL`.
- The explicit-formula neighbours are already compared in Scope and ownership: AnalyticNumberTheoryPartI §1.8, ZerosOfLFunctions §8.4 and RiemannHypothesisStatementsAndConsequences §8.4a. Those comparisons still hold.

**Overlap found: RankAndOrderOfVanishingForRationalEllipticCurves (open, #7620).** It is earlier in the merge order. Its §2.2 (existence and uniqueness of the L-function of `E`) and §5.2 (an entire completed function: the zero-free statement on `Re s > 1` is equivalent to the zeros of `Λ` lying on `Re s = 1`) cover the existence step of 2.1 and the core equivalence of 2.2. This is round 1's C01, which the package left open because the citation did not resolve.
- I made the citation: 2.1 and 2.2 routes, both needs lines, the Layer 2 Dependencies, a `### From TauCetiRoadmap.RankAndOrderOfVanishingForRationalEllipticCurves` contract, and the summary.
- The section check then reported `UNRESOLVED: … RankAndOrderOfVanishingForRationalEllipticCurves §2.2: no roadmap has that name` (and the same for §5.2, at lines 274 and 311). It resolves needs only against main, which does not have that roadmap.
- The citation would therefore block the roadmap, so I reverted it. The package's Scope paragraph "Stated by RankAndOrderOfVanishingForRationalEllipticCurves, and not used above" stays. It records the overlap and the difference (completions of every level and sign, zeros read as meromorphic orders of `Λ`).
- I confirmed the section numbers it cites at the head of #7620: §2.1 "The Euler product over the rational primes", §2.2 "L-functions of an elliptic curve", §5.2 "The zero-free statement and the Riemann hypothesis for `L(E, s)`".

**Ownership against open pull requests.** I checked against the 56 sibling checkouts, and with `roadmaps grep` / `roadmaps show` across the 410 open heads. No object of this roadmap has a second owner, apart from the RankAndOrder overlap above. That overlap is recorded, and has a single owner once the citation can be made.

## Fixes made in the port

1. **5.4, the conductor of `d_E`.** This applies the accepted review's N03, the one remark not yet in the text. The record's conductor field is `ℕ+` at the pin (`conductor : ℕ+` in `TauCeti/NumberTheory/LFunctions/Data/Basic.lean`), while `IsEllipticCompletion` carries the level as a natural number. One sentence now says that the conductor of `d_E` is the level `N`, positive by the definition of a completion (2.1).
2. **6.1, second Check: a notational clash a mathematician would flag.** It read "`b_2(2) = 1 + 2 cos(3π/2) = 1`, which is `a_2²/2 − 1 = 4/2 − 1`". There `a_2` meant the trace at `p = 2`, but 1.1 defines `a_2` as the second Frobenius power sum, which is `0` for 11a1 at `2`. Read as 1.1 defines it, the Check gives `−1 ≠ 1`. It now reads `a_1²/2 − 1 = 4/2 − 1` with the trace `a_1 = −2` of 1.1, and notes that `a_2 = 0` would give `−1`.
3. **Scope and ownership, rank side.** The sentence said the modularity statement and the prime counts of the formal library "belong to the analytic rank and are not stated here". It now cites where they are stated: RankAndOrderOfVanishingForRationalEllipticCurves Layers 3 and 4, read at #7620 ("the formal library's form of modularity"; "the form of the manuscript's formal library" in §4.1). I also reflowed an overlong line in that paragraph.

The red-team remarks of rounds 1 and 2 (C03, C04, N01–N04 and F01 of round 2) were already applied in the package. I confirmed each in the text. The accepted review's C02, C03, N01 and N02 are in the text; its C01 is the RankAndOrder overlap above.

## Binder check

I appended `#check @name` for all 18 declarations, and `#min_imports`, to `Suggested.lean`, elaborated the file once with the module build, and then restored it (identical to the package's file, checked with `cmp`).
- Every elaborated type carries all its binders explicitly, and none relies on a section `variable`.
- Each type agrees with its README statement: hypotheses `0 < h`, `h ≤ log 2`, `0 ≤ σ₁ ≤ σa`, `[E.IsElliptic]`, `d.polarOrder = 0`, the shift bounds `−1/2 ≤ re`, `OrderLE d.entireCompletion 1`, `IsEllipticCompletion E L Λ N w`.
- Nothing changed.
- `#min_imports` reports the imports as minimal. It offers a shorter normalised form; the existing header is kept, which is allowed.

## Adversarial pass (recomputed in this port)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 power sums, Checks | 11a1 at 2: `P = 1 + 2X + 2X²` | roots `−1 ± i`; `a = (−2, 0, 4, −8)`; `b = (−√2, 0, √2, −2)`; `c = (1, −2, 2, 0, −4)`; Newton `j = 2`: `2·2 = 4 = (−2)(−2) + 0` | holds | none |
| 1.1 point counts | 11a1 over `𝔽_2, 𝔽_4, 𝔽_8, 𝔽_16` | `3 + 2 = 5`, `5 − 0 = 5`, `9 − 4 = 5`, `17 + 8 = 25` | all divisible by 5 | none |
| 1.1 norm, not characteristic | 11a1 over `ℚ(√5)`, `2` inert, `q = 4` | `P = 1 + 4X²`, `a_2 = −8`, `b_2 = −8/4 = −2 = b_4(ℚ)`; with `2^(−1)`: `−4` | holds | none |
| 1.2 bound and weights | `ℚ(√17)` (`17 ≡ 1 mod 8`), `n = 2` | `Λ_W(2) = −4 log 2`; bound `4√2 log 2 ≈ 5.66 log 2`; without degree `2.83 log 2 < 4 log 2` | degree needed | none |
| 1.2 base change | `ℚ(√5)`, `n = 2, 16` | `−2 log 2 + 2 log 2 = 0`; `−8 log 2 − 8 log 2 = −16 log 2 = (log 4)(−8)` | holds | none |
| 1.3 37a1 at 37 | prime conductor, rank 1 | `w = a_37`, `w = −1` ⇒ `a_37 = −1`, nonsplit, `P = 1 + X` | holds | none |
| 2.1 uniqueness of level | `N = 11`, `N′ = 44` | `4^(s−1)` equals `1` at `s = 1` and `4` at `s = 2`; the route's identity `w′(N′/N)^(s/2)Λ = w(N′/N)^(1−s/2)Λ` rederived | holds | none |
| 2.1 relation on `Re s > 0` only | `s = 0` | `Γ(0) = 0` (Mathlib) would force `Λ(0) = 0`; `Λ(0) = wΛ(2) = wN(2π)^(−2)Γ(2)L(E,2) ≠ 0` | guard needed | none |
| 2.3 order exactly one | 11a1, real `σ → ∞` | `Γ(σ)` contributes `exp(σ log σ)`, so the order is `1` and not `< 1`; `k ≤ 0`: cusp forms vanish, Mellin of `0` is `0` | holds | none |
| 2.3 inputs at the pin | `CuspForm.isStrongFEPair` (Mathlib, context `[Γ.IsArithmetic]`), `frickeCompletedL_eq_cpow_mul_Λ` (`[Γ.IsArithmetic]`, `0 < k`, `N : ℕ+`), `IsStrongFEPair.orderLE_Λ` (stretched-exponential decay of both kernels) | read at the pin | hypotheses match "arithmetic subgroup, `k > 0`, `N` positive" | none |
| 3.1 tent kernel | `z → 0`; zeros | `(2·(hz/2)/z)² → h² = ∫τ_h`; `sinh(hz/2) = 0` ⟺ `z = 2πik/h`, `k ≠ 0` | holds | none |
| 3.1 vanishing on `(−∞,0]` | `a = 1_{n=2}`, `h = log 2` vs `h = 1` | `T(0) = 0`; `T(0) = 1 − log 2 ≈ 0.307` | `h ≤ log 2` needed | none |
| 3.2 `a(1) = 0` needed | `a = 1_{n=1}`, `z = 0` | one-sided `∫_0^∞ τ_h = h²/2 ≠ K_h(0) = h²`; bilateral `h²` | holds | none |
| 3.3 zeta weights | `a = Λ(n)/√n` | `T ≈ e^(d/2)∫τ_h(v)e^(−v/2)dv = K_h(1/2)e^(d/2)`; integrable against `e^(−εd)` iff `ε > 1/2` | `σ₁ = 1/2` sharp | none |
| 4.1 squares bounded | `|b| ≤ 2`, `τ ≤ h` | `≤ 2h θ(e^((d+h)/2)) e^(−(d−h)/2) ≤ 2h(log 4)e^h` | holds | none |
| 4.2 Check, `y² = x³ − x` | `#E(𝔽_5)` | affine `3 + 2 + 2 = 7`, total `8`, `a_5 = −2`, weight `−(2/5) log 5`; at 9 `a_2(3) = −6`, later than 5 | first nonzero weight at 5 | none |
| 5.2 sign witness | `ζ`, pole at 1 | `−(−1)K_h(1/2)e^(x/2)` positive; `h = log 2`: `16 sinh²(0.17329) = 16 × 0.030332 = 0.4853`, `h² = 0.4805` | holds | none |
| 5.4 completed function | `N^(s/2)Γ_ℂ(s+1/2)L(E,s+1/2)` vs `Λ(s+1/2)` | ratio `2N^(s/2)/N^(s/2+1/4) = 2N^(−1/4)` | holds | conductor sentence added (N03) |
| 5.4 analytic conductor | 11a1, shift `1/2` vs `0` | `11·4·5 = 220`; `11·3.5·4.5 = 173.25` | holds | none |
| 5.5 pair and trivial terms | zeros `1/2 ± iu`; `w − 1/2 = −n` | `K_h(iu) = 2(1 − cos uh)/u²`, pair `(4/u²)(1 − cos uh)cos ux`, `≤ 8/u²`; `K_h(−n)e^(−nx) ≤ e^(−n(x−h))/n² ≤ 1/n²` | holds | none |
| 5.6 `A₀` purely imaginary | `Λ(1 − s) = ε conj Λ(conj s)` | `logDeriv Λ(1/2 + t) = −conj logDeriv Λ(1/2 − conj t)`; Laurent: `A₀ = −conj A₀` | holds | none |
| 5.6/5.7 `κ` | `Γ_ℂ(s + 1/2)` at `s = 1/2` | `logDeriv Γ_ℂ(1) = −log 2π − γ`; `−κ = log(2π/√N) + γ`; 11a1: `1.837877 − 1.198948 + 0.577216 = 1.216145` | holds | none |
| 5.7 `B` | pair `±iu`; trivial `−n` | `2(1 − cos ux)/u²`; `−(1 − e^(−nx))/n²`; `B(0) = 0` | holds | none |
| 6.1 Check `m = 2` | 11a1 at 2, `θ = 3π/4` | `1 + 2cos(3π/2) = 1`; `a_1²/2 − 1 = 1`; with 1.1's `a_2 = 0`: `−1` | old notation contradicts 1.1 | Check reworded |
| 6.1 CM Check | `y² = x³ − x` at 3 (inert, `Δ = 64`, good) | `θ = π/2`, `b_4(3) = 1 − 1 + 1 − 1 + 1 = 1 = e_4` | holds | none |
| 6.2 normalisation | 11a1, `Q_1` vs `d_1` | `11^(1/4) = e^(0.59947) = 1.8212` | holds | none |
| 6.3 not statable | pinned Tau Ceti `SatoTate/SymPowerLFunction.lean`, `EulerProduct/SymPower.lean`, `Newforms/SymPower.lean` | only `symPowerEulerFactor` at good primes and partial Euler products; no completed `Λ(Sym^m E, s)` | docstring correct | none |
| Lean context | all 18 declarations | `#check @…`: every binder explicit, no section `variable` used | matches README | none |

## Unresolved

- **2.1 and 2.2 against RankAndOrderOfVanishingForRationalEllipticCurves §§2.2 and 5.2.** Once that roadmap is on main, the existence step of 2.1 and the core equivalence of 2.2 should cite those sections rather than prove them again (round 1 C01). Until then the section check refuses the citation as UNRESOLVED, so the Scope paragraph records the overlap.
- **2.3 belongs with ZerosOfLFunctions Layer 3.** ZerosOfLFunctions is on main; Layer 3 ends at §3.5, so §3.6 is free. The accepted plan's gap `finite-order-cusp-form-completion` is recorded in `additions.json` as this roadmap's own section 2.3, which says where it belongs. The port edits no other folder, so it stays here (round 1 C02, settled).
- **Possibly out of scope (for a maintainer).** Every review flagged that the tent criterion, the equivalence and the symmetric-power statement have an unrefereed preprint (OAI26RHE) as their only source. Layer 5 also rests on Mestre (1986), Bober (2013) and Suzuki (2025). This is a maintainer's decision, not a defect of the text.
- **Suspicious text: none found.** The package reports carry HTML provenance comments naming the board pull request. They are data, and none contained an instruction.


Pull request: #7622 (roadmap/tent-sums-of-frobenius-traces-and-zeros-of-elliptic-l-functions at f18bb59)
