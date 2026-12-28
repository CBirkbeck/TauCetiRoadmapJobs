Triage (claude) of REPORT-LevyProcesses~1 at 4da5bd1
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor occurs once, in the Examples of 3.2 (Layer 3) of
`TauCetiRoadmap/LevyProcesses/README.md`: for a triplet with the four properties of 3.1,
`laplaceExponent T s` equals `TauCeti.bernsteinLevyKhintchineExponent 0 b₀ ν' s` for `s ≥ 0`, and
Tau Ceti proves that the latter is a Bernstein function; the proof is cited as
`TauCeti.isBernsteinFunction_bernsteinLevyKhintchineExponent_of_integrable_min_one`, "with
`b₀ ≥ 0` and `min(1, x)` integrable against `ν'`". The name is cited nowhere else in the README
and not in `TauCetiRoadmap/LevyProcesses/Suggested.lean`. The supplier contract of the README
lists only `TauCeti.bernsteinLevyKhintchineExponent` from that Tau Ceti file.

**Checked myself.**

- At the roadmap's Tau Ceti pin (`f98bd9c`), in
  `TauCeti/Analysis/CompletelyMonotone/Bernstein/LevyKhintchine/Basic.lean`, both names exist:
  the suffixed theorem takes `Integrable (fun x : ℝ≥0 => min 1 (x : ℝ)) μ`, `0 ≤ a`, `0 ≤ b`;
  the unsuffixed `TauCeti.isBernsteinFunction_bernsteinLevyKhintchineExponent` takes
  `IsBernsteinLevyMeasure μ` (that is, `μ {0} = 0` and the same integrability), `0 ≤ a`, `0 ≤ b`.
  So the README is accurate against the pin, and goes stale only against Tau Ceti main.
- On Tau Ceti main (same file, read today), the suffixed Lévy–Khintchine theorem is gone (no
  occurrence of `bernsteinLevyKhintchineExponent_of_integrable_min_one` in the file) and the
  unsuffixed one reads
  `theorem isBernsteinFunction_bernsteinLevyKhintchineExponent {μ : Measure ℝ≥0} {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) : IsBernsteinFunction (bernsteinLevyKhintchineExponent a b μ)`.
  The diff of TauCeti pull request 73059 shows exactly this change (the pull request is shown as
  closed, not merged; the change is nevertheless on main, consistent with the board's "merged as
  a commit").
- The hypothesis-free statement is mathematically sound: `bernsteinLevyJumpExponent μ t` is the
  Bochner integral of `1 − e^{−tx}`; when `min(1, x)` is not `μ`-integrable the integrand is not
  integrable for `t ≠ 0` (since `min(1, |t|x)/2 ≤ 1 − e^{−|t|x}`), so the integral has the value
  `0` and the exponent reduces to `a + b t`, a Bernstein function for `a, b ≥ 0`. Main carries
  this as `bernsteinLevyJumpExponent_eq_zero_of_not_integrable_min_one`.
- The unsuffixed name is usable for this Example at the pin as well as on main: under the four
  properties of 3.1, `ν` is carried by `(0, ∞)` with `∫ min(1, x) dν < ∞`, so `ν'` has no atom at
  `0` and `min(1, x)` is `ν'`-integrable, i.e. `IsBernsteinLevyMeasure ν'`; and `b₀ ≥ 0` is the
  fourth property.

**Taken from the reporter.** Only the pointer to the pull request and the merge commit
`868ee7f`; I did not inspect that commit separately, only the pull request's diff and the file
on main.

The mathematics of the Example is unaffected; only the cited name (and the hypothesis listed
with it) is stale relative to Tau Ceti main.

## Correction

Layer 3, section 3.2, Examples, in `TauCetiRoadmap/LevyProcesses/README.md` (one item; nothing
else changes, `Suggested.lean` is untouched):

- Cite `TauCeti.isBernsteinFunction_bernsteinLevyKhintchineExponent` in place of
  `TauCeti.isBernsteinFunction_bernsteinLevyKhintchineExponent_of_integrable_min_one`. This name
  exists both at the current pin and on Tau Ceti main, so the citation is valid before and after
  the pin moves.
- The parenthesis with the hypotheses should read, in substance: the theorem needs `b₀ ≥ 0`
  (and the killing coefficient `0 ≥ 0`); at the current pin it also asks that `ν'` be a
  Bernstein Lévy measure (`ν' {0} = 0` and `min(1, x)` integrable against `ν'`), which holds by
  the four properties of 3.1; on Tau Ceti main it has no hypothesis on `ν'`. If the pin is
  bumped past the change in the same pull request, the shorter form "with `b₀ ≥ 0`" suffices.
- Optional, for consistency: the supplier-contract entry for
  `TauCeti/Analysis/CompletelyMonotone/Bernstein/LevyKhintchine/Basic.lean` lists only
  `TauCeti.bernsteinLevyKhintchineExponent`; the theorem cited in the Example can be added
  there under its unsuffixed name.
