# Review of NonlinearSchrodingerEquations (pull request #3289 at 0865c01)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the Check of §8.2) is repaired by an explicit standing-wave witness, which was recomputed and is correct, and the three small corrections and three format notes of that review are all repaired without introducing a new problem. No finding remains; there is one format note, not blocking. Cazenave's book, which carries the largest share of the locators (among them the two added in this change), still could not be read legally, so its locators are left to the human reviewers.

## N01 — In the second Check of §8.2 the lead clause says `2/d` and the parenthesis says `α ≤ 1` for `d = 1`

Lines 815–817: "At and below `2/d` nothing scatters: for `α ≤ 2/d` (for `α ≤ 1` when `d = 1`) …". For `d = 1` the lead clause covers `1 < α ≤ 2`, which the theorem cited (as the README states it) does not. "In the range of Cazenave's Theorem 7.5.2 nothing scatters: …" would make the sentence and its locator agree.

## Previous findings

- R01 — repaired: the Check of §8.2 now uses the standing waves `e^{iωt}φ_ω` in `d = 1`, `μ = −1`, `0 < α < 4`, with `H¹` norm tending to `0` and no global Strichartz bound; no appeal to §1.3 remains.
- C01 — repaired: §2.3 now states, for every `α > 0`, that `u_b` solves the equation with coefficient `μ(1 + bt)^{dα/2 − 2}`; the route of §10.3 cites "its form for general `α`".
- C02 — repaired: §3.3 opens "By DispersiveHarmonicAnalysis §4.3, …" and asks for the Besov form only; the supplier contract quotes §4.3 and the segment bound of §4.1 as they stand at that roadmap's head.
- C03 — repaired: all 21 line numbers now agree with Tau Ceti at `34bc930`.
- N01 — repaired: §3.3 writes `α/σ = 1/p − 1/r`, with `σ = ∞` when `p = r`.
- N02 — repaired: §10.3 cites Cazenave's (6.3.3), p. 167, at the Strauss exponent.
- N03 — repaired: §5.1 cites Tao's Proposition 3.19 "for `d = 3` and `α ≥ 1`".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.3, general `α` (new) | `u_b`, `1 + bt > 0`; `b = −1` | left side carries `(1+bt)^{−d/2−2}`, `‖u_b‖^α u_b` carries `(1+bt)^{−(α+1)d/2}`; quotient `(1+bt)^{dα/2−2}`; `b=−1`, `t′=t−1`: `1−t = ‖t′‖`, `t′ ∈ [−1,0)` | agrees; constant iff `dα = 4` (or `b = 0`) | none |
| §3.3 exponents (changed) | `p = r`; `r = ∞`; `p < r` | `α/σ = 0`, `σ = ∞`; `σ = αp`; `αpr/(r−p)` | agree | none |
| §3.3 chain-rule citation (changed) | DispersiveHarmonicAnalysis §4.3 at its head | same range `0 < s ≤ 1`, `1/p = 1/p₁ + 1/p₂`, constant `C(1+α)`; factor `‖μ‖` from `g = μ‖u‖^α u` | agrees | none |
| §8.2 Check 1 (new) | `α = 0.5, 1, 2, 3.5` at `x = 0.3, 1.7` | residual of `−φ″ + φ − φ^{α+1}` below `10^{−7}`; scaling: `ω^{1/α+1}` on both sides; `‖φ_ω‖₂² ∝ ω^{2/α−1/2}`, `‖φ_ω′‖₂² ∝ ω^{2/α+1/2}`, exponents positive iff `α < 4` | true; contradicts the conclusion of §8.2 below `4/d` | none |
| §8.2 Check 2 (new) | `α = 4/d` in `dα² + (d−2)α − 4` | `16/d + 4 − 8/d − 4 = 8/d > 0`, so `α₀(d) < 4/d`; §10.2 states the Strichartz membership for `α > α₀(d)`, `μ = 1` | agrees with §10.2 | N01 |
| §10.3 route (changed) | `μ = 1`, `b = −1` | coefficient `‖t‖^{dα/2−2}`, exponent negative for `α < 4/d`: singular at `0`; `t → 0⁻` is original time `→ ∞` | agrees with §2.3 as now stated | none |
| §5.1 Tao pointer (changed) | `p = α + 1` | `2 ≤ p < 5` is `1 ≤ α < 4` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `d8a19a9`.

- Source locators checked against the text: Tsutsumi 1985 (the transformed equation (2.17) and its power of `t`, source lines 310–321 and 649; the formulas are lost in the extraction); DispersiveHarmonicAnalysis §4.1 and §4.3 at its open head. The two new Cazenave locators could not be read.
- Library declarations opened: the 21 Tau Ceti declarations at `34bc930`, each at the file and line the README gives (for example `Analysis/PDE/Schrodinger/DualForcing.lean:252`, `:474`, `:499`, `:664`; `MeasureTheory/Integral/RieszPotential/Basic.lean:829`).
- Cross-roadmap citations resolved in the changed passages: DispersiveHarmonicAnalysis §4.1, §4.3 (open head); PDE §7.2 (main).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` (unchanged since `d8a19a9`) elaborates with `sorry` as the only warning; the signature comparison and one-tactic probe of the previous review stand.
- Automatic checks: all passed on this head. No change outside the roadmap folder.
- Pull request text: the title and description agree with this head (suppliers §1.1, §3.1, §4.3 of DispersiveHarmonicAnalysis; 15 headline theorems).
- Overlap check: read DispersiveHarmonicAnalysis, PDE, IncompressibleFluids; the power-nonlinearity chain rule is owned by DispersiveHarmonicAnalysis §4.3 and is now cited, not restated; nothing else shared. SemilinearWaveEquations (open) treats the wave equation and shares no object with the changed passages.

Source independence: changed passages only; 5 passages compared with 2 texts (Tsutsumi 1985, DispersiveHarmonicAnalysis §4), none shared; largest share Cazenave 2003, 28 of 97 citing passages; its text and contents page could not be read; no layer was added, removed or reordered.

Research link: the README's downstream section and Killip–Visan 2013 (read) place Layers 4–6 as the local theory under critical large-data scattering; §3.4, §7.1 and §9.1 state the integral-equation conservation laws of Ozawa 2006 and Machihara–Miyazaki–Ozawa 2026 (read); §6.3 is Cazenave–Fang–Han 2011 (read).

## Not verifiable

- Cazenave, *Semilinear Schrödinger Equations* (2003): no legal copy; the new locators (7.5.3) and (7.5.5), p. 224, and (6.3.3), p. 167, with the remark that his `λ` is `−μ`, were not checked, nor Theorem 7.5.2, p. 226.
- Tsutsumi 1985: the extraction of the scan loses the displayed formulas, so the exact form of his transformation was not compared with §2.3 at `b = −1`; only that his transformed equation carries a power of `t` was read.
- The other texts listed in the previous review remain unread; the change does not touch their locators.

## Source issues

- none

## For the human reviewers

- **Not tested.** Cazenave 2003 has the largest share of the locators (28 of 97 citing passages) and could not be read: the wording and arrangement checks were not made against its text, only against its section numbers.
- **Licence.** Two sources are unpublished preprints: Machihara–Miyazaki–Ozawa, arXiv:2605.16691v2 (2026), and Ikeda–Machihara–Miyazaki–Ozawa, arXiv:2510.18168 (2025); §3.4, §7.1 and §9.1 also cite published sources.
- **Pin.** The README cites 21 Tau Ceti declarations at revision `34bc930`, newer than the pinned `2fd255d` (README, "From Tau Ceti"); `Suggested.lean` imports none of them.
