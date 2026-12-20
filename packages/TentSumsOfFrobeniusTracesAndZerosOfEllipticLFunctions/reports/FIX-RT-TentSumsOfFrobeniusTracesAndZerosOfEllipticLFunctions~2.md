# FIX-RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2

Red-team round 2. Pass a was accepted with one small correction and two format notes. Pass b asked for changes, with one finding (P2), one small correction and one format note. One C and one N overlap across the passes. Nothing is disputed. Only `README.md` changed; `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are untouched.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2b/F01 (P2) — applied

5.1, second bullet: "On `Re s > 1`, `d.continuedL` agrees with `LSeries d.coeff`" → "If moreover `d` satisfies `HasMeromorphicContinuation` (it suffices that `d.completed` is meromorphic on `ℂ`), then on `Re s > 1` …". A new second Check records the reviewer's witness. Needs and the Tau Ceti contract add `HasDirichletAgreement.continuedL_eq_LSeries` and `continuedL_of_not_meromorphic`.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2a/C01, RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2b/C01 (small correction) — applied

Scope: "for a record with a functional equation the formula of 5.2 is an instance of AnalyticNumberTheoryPartI §1.8" → "… that also meets the other hypotheses of §1.8 (finitely many poles, boundedness in vertical strips, an Euler product of fixed degree with `|α_i(p)| ≤ p^c`, gamma shifts of non-negative real part) …". The differences add arbitrary shifts and order one.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2a/N01 (format note) — applied

Scope, "Not planned in any roadmap": "its Lemma 3.20" → "Lemma 3.20 of OAI26RHE", and "its Proposition 9.40" → "Proposition 9.40 of OAI26RHE". The other possessives in the same sentence are repaired the same way (chapters 2–11, the paragraph on inputs, Lemmas 11.11 and 11.15). "its Theorems 11.4 and 12.3" follows "the same manuscript", so it stays.

## RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2a/N02, RT-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions~2b/N01 (format note) — applied

Needs additions: 3.3 +3.1; 4.3 +4.1; 5.1 +3.1; 5.3 +3.1; 5.4 +4.1, 5.3; 5.5 +3.1; 5.6 +3.1, 3.2; 5.7 +1.2, 2.1, 3.1; 6.2 +5.1; 6.3 +3.1, 4.1. The Dependencies paragraphs of Layers 3–6 mark the Check-only uses. 3.2 gains the ramp transform (`LSeries a z / z²`, `Re z > 0`); 5.6 cites it.

## Evidence and the extent of each repair

- **F01.**
  - At the pin, `TauCeti/NumberTheory/LFunctions/Continued/Basic.lean` has `HasDirichletAgreement.continuedL_eq_LSeries : d.HasDirichletAgreement → Meromorphic d.completed → 1 < s.re → d.continuedL s = LSeries d.coeff s` and `continuedL_of_not_meromorphic : ¬ Meromorphic d.completed → d.continuedL = 0`. Both were confirmed with a scratch `#check`.
  - `AnalyticLFunctionData.completed` is an arbitrary field `ℂ → ℂ`, and `HasDirichletAgreement` constrains it only on `Re s > 1` (`Data/Basic.lean`), so the reviewer's record exists.
  - Pattern: every other use of the agreement (5.2, 5.3, 5.6, the record `d_E` of 5.4, `d_m` of 6.2) already assumes `HasMeromorphicContinuation`, as do the three Lean theorems on records. `IsEulerSum` reads only `d.coeff`, so no Lean change is needed.
- **C01.** I read AnalyticNumberTheoryPartI §1.8 on main. Its hypotheses are:
  - (i) `Λ_1(1 − s) = wΛ_2(s)`;
  - (ii) finitely many poles;
  - (iii) boundedness in vertical strips after removing the singular parts;
  - (iv) gamma factors `Γ(a_i s + b_i)` with `Re b_i ≥ 0` and an Euler product of fixed degree with `|α_i(p)| ≤ p^c`.

  A record's factor `Γ_ℝ(s + μ)` has `b = μ/2`, so the condition is `Re μ ≥ 0`. Under it the shift `−1/2` of 5.3 is outside §1.8.
- **N02.** A script compared the section ids that each body mentions with its *Needs:* line, separately for statement, route and Checks. I also read every section for uses of a notion without a number (the tent and ramp sums of 3.1, `T_(E,h)` and `T_(W,h)` of 4.1, Euler sums of 5.1). This found five places beyond the reviews: 3.3 ("(3.1)"), 4.3 (`T_(W,h)`), 5.1 (`T_h[d]`), 5.4 (`T_h[d_E] = T_(E,h)`, "the hypothesis of 5.3"; Check-only 5.2) and 5.5 (`K_h`). The other hits are source numbers (Suz22 Theorem 4.1, OAI26RHE display (1.3), EllipticCurvePeriodsAndModularParametrizations §3.3).

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 5.1 second bullet, repaired | record with `coeff = 1`, conductor `1`, `gammaR = {0}`, `gammaC = ∅`, `completed = Γ_ℝ ζ` on `Re s > 1` and `exp(conj s)` on `Re s ≤ 1` | `coeff 1 = 1`, degree `1`, agreement holds; `exp(conj s)` is antiholomorphic, so `(s − s₀)^n exp(conj s)` is analytic at no `s₀` with `Re s₀ < 1`; `continuedL = 0`; `LSeries coeff 2 = ζ(2) ≈ 1.6449 ≠ 0` | the unrepaired bullet fails; the repaired one excludes the record | hypothesis added; Check added |
| 5.1 second bullet, repaired | `riemannZetaData` (meromorphic), `z = 3/2` | `−logDeriv ζ(2) = −ζ′(2)/ζ(2) ≈ 0.5700`; `Σ Λ(n) n^(−2) ≈ 0.5700` | holds | none |
| 3.2 ramp transform (new sentence) | `a = 1_(n=1)`; `a = 1_(n=2)` at `z = 1`; `Re z = 0` | `R = x₊`, `∫_0^∞ x e^(−zx) dx = 1/z² = LSeries a z / z²`; `∫_(log 2)^∞ (x − log 2) e^(−x) dx = 1/2 = 2^(−1)/1²`; at `Re z = 0`, `x₊` is not integrable, which is why `Re z > 0` is assumed | holds; `Re z > 0` needed | none |
| 3.2 ramp transform, Fubini bound | `σ = Re z > 0` | `∫ (x − log n)₊ e^(−σx) dx = n^(−σ) σ^(−2)`, summed: `σ^(−2) Σ |a(n)| n^(−σ) < ∞` under `LSeriesSummable a σ` | holds | none |
| 3.2 ramp, one-sided | `x ≤ 0`, `n ≥ 1` | `x − log n ≤ 0`, so `R[a](x) = 0` | holds | none |
| 5.6 route with 3.2 | `a = c(n)/√n`, `Re z > 1/2` | `c` is summable at `σ > 1`, so `a` is summable at `σ − 1/2 > 1/2 > 0`; `LSeries a z = D(z)` by 5.1 under `HasMeromorphicContinuation`, which 5.6 assumes | inputs present | 5.6 cites 3.2 and 5.1 |
| Scope: 5.2 inside §1.8 | `riemannZetaData` (shift `0`); a record with shift `−1/2`; a record with an Euler sum only | `b = 0 ≥ 0`, degree 1, `α = 1 ≤ p^0`, poles `{0, 1}` give an instance; `b = −1/4 < 0` is outside §1.8; no `α_i(p)` gives no instance | the qualified sentence holds; the old one fails on the 2nd and 3rd records | qualified |
| N02 additions | sections gate | no CYCLE; each added id is earlier than its section (5.3 < 5.4; 4.1 < 5.x, 6.3; 5.1 < 6.2) | holds | none |
| Checks named in Dependencies | read in place | 3.2 Check 3 cites 1.2; 4.2 Check 1 cites 3.1 and 3.2; 4.3 Check 1 cites 4.2; 5.1 Check 1 cites 3.3; 5.4 Check 2 cites 5.2; 6.2 Check 2 cites 2.1 and 5.4; 6.3 Check 1 cites 4.2 | positions correct | none |

## Supplier citations of the changed sections

The changed *Needs:* lines and Dependencies paragraphs add only ids of this roadmap. These are the other-roadmap citations they keep, and the scope sentence of C01:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes (`### 3.2 The Euler product and nonvanishing on Re s > 3/2`) | yes | every number field |
| 4.3 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes (`### 3.3 The continuation hypothesis`) | yes | continuations on convex domains |
| 4.3 (Check) | EllipticCurveModularity Layer R29.6 | yes | yes | quadratic base change factorisation |
| 5.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | shifts of real part at least `−1/2` |
| 5.4 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes | translation clause |
| 5.4 | LFunctions Layer 0 | yes | yes | normalisation translation |
| 5.4 (Check) | ZerosOfLFunctions §2.4 | yes | yes | analytic conductor convention |
| 5.5 | EllipticCurveModularity Layer R29.6 | yes | yes | entire completed function |
| 5.5 (Check) | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes | ranks of 11a1, 37a1 |
| 6.2 | ModularityAndLanglandsExtensions §4.17 | yes | yes | completed symmetric power L-function |
| 6.3 | RiemannHypothesisStatementsAndConsequences §9.3 | yes | yes | as 5.3 |
| 6.3 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes | `RiemannHypothesis` |
| Scope (5.2) | AnalyticNumberTheoryPartI §1.8 | yes | yes, under the hypotheses now named | scope comparison only, not a need |

## Checks

- **Elaboration** (`lake env lean …/Suggested.lean` from the content checkout): exit 0. The only messages are 9 warnings "declaration uses `sorry`", at lines 117, 134, 146, 174, 188, 207, 229, 243 and 254. `Suggested.lean` is unchanged in this round.
- **Binder check:** a scratch copy of the file with `#check @name` for all 18 declarations elaborated with exit 0 and printed 18 types. These agree with `signatures.md` and the README statements, and nothing changed. A second scratch file confirmed the pinned `HasDirichletAgreement.continuedL_eq_LSeries`, `continuedL_of_not_meromorphic` and `HasMeromorphicContinuation.meromorphic`.
- **Dependency check:** `depcheck: 53 roadmaps, 184 edges, 0 problem(s)`. There is no UPWARD and no CYCLE line, and the counts are unchanged from the review head.
- **Section check:** `sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Full gate on a scratch repository** (old README as base, new README, Suggested.lean, metadata.toml): every count is 0 and the result is `OK`. The gate's own section check was skipped there (no `check_sections.py` in a scratch repository); the brief's section check above covers it.
- **Worker checks run locally:**
  - citation-sign check `depgraph.sign_problems` (touched lines and whole file): 0 problems;
  - `additions.package_problems`: `[]`.
- **`roadmaps resolve`:** one lead, RankAndOrderOfVanishingForRationalEllipticCurves §2.1 in Scope prose. That roadmap is still a board design, settled in round 1 and not re-raised by either pass.
- **Ownership against open pull requests:** no ownership changed. The ramp transform added to 3.2 is the ramp analogue of this roadmap's own 3.2 and stays here.

## For the maintainer

- **No Lean name changed,** and no section was added, renumbered or removed. Other roadmaps cite no name that changed.
- **5.1's agreement bullet now carries `HasMeromorphicContinuation`.** A consumer reading `continuedL = LSeries` from 5.1 must supply it, as every statement on records here already does.
- **Scheduling:** 5.4 now lists 5.3. This adds no edge across roadmaps.
