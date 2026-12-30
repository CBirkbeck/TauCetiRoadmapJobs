# Review of PDE (pull request #10409 at 5dd6c11)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 10 lines changed since `e71ca44`, which add the *In Tau Ceti:* line of §2.3 and rewrite the Mihlin–Hörmander clause of its *Needs:* line, as the two small corrections of the previous review asked. All four declarations the new lines name exist at the pinned Tau Ceti under those names and state what the lines say of them. No finding and no small correction; one format note on text this pull request does not touch. Nothing is left for a human to decide.

## N01 — Untouched text: two line numbers in the Mathlib contract bullet (README lines 242–243) are off by one at the pin

`EReal` is defined at line 36 of `Mathlib/Data/EReal/Basic.lean`, not 35, and `UpperSemicontinuous` at line 316 of `Mathlib/Topology/Semicontinuity/Defs.lean`, not 317. The name and the file alone would stay true. For a separate pull request.

## Previous findings

The previous report (of `e71ca44`) had no finding (no R-numbered remark). Its other remarks:

- C01 — repaired: §2.3 now carries "*In Tau Ceti:* for the multiplier theorem with `⌊n/2⌋ + 1` derivatives, `TauCeti.exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le`, and, for symbols of temperate growth, `TauCeti.exists_fourierMultiplierCLM_eq_and_norm_le_of_norm_iteratedFDeriv_le`".
- C02 — repaired: the *Needs:* line reads "for Mihlin–Hörmander: Tau Ceti's `L²` Fourier multiplier `MeasureTheory.Lp.fourierMultiplierCLM`, the Calderón–Zygmund theorem under Hörmander's integral condition (Tau Ceti `TauCeti.exists_eLpNorm_le_of_hormander`) and Plancherel".
- N01 — not repaired (text this pull request does not touch): N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.3 *In Tau Ceti:* first name realises the theorem with `⌊n/2⌋ + 1` derivatives | hypothesis `finrank ℝ V < 2 * N` at `n = 1, 2, 3`, `N = ⌊n/2⌋ + 1` | `1 < 2`, `2 < 4`, `3 < 4`: holds; `N = ⌊n/2⌋` gives `1 < 0`, `2 < 2`, `3 < 2`: fails, so `⌊n/2⌋ + 1` is the least admissible `N` | agrees with the README | none |
| same declaration: operator and conclusion | signature at the pin | symbol `m' : Lp ℂ ∞`, `m' =ᵐ m`; `f : Lp F 2`; `eLpNorm (Lp.fourierMultiplierCLM F m' f) p ≤ C * A * eLpNorm f p`; `1 < p`, `p ≠ ∞`; `[Nontrivial V]` (`n ≥ 1`) | the `L²` multiplier bounded in `Lᵖ` norm, as §2.3 states; `sign ξ` admitted (no temperate growth asked) | none |
| §2.3 *In Tau Ceti:* second name is "for symbols of temperate growth" | signature at the pin | `m.HasTemperateGrowth →`, `f g : Lp F p`, `TemperedDistribution.fourierMultiplierCLM F m f = g ∧ ‖g‖ ≤ C * A * ‖f‖`; `sign ξ` excluded (discontinuous at `0`) | the README's qualifier is the declaration's hypothesis | none |
| §2.3 *Needs:* `MeasureTheory.Lp.fourierMultiplierCLM` | pin | `def fourierMultiplierCLM (m : Lp ℂ ∞ volume)` inside `namespace MeasureTheory.Lp`, `TauCeti/Analysis/Fourier/L2Multiplier/Basic.lean` | exists under the full name written | none |
| §2.3 *Needs:* `TauCeti.exists_eLpNorm_le_of_hormander` is the `Lᵖ` theorem under Hörmander's integral condition | pin; its use in the proof of the multiplier theorem | declared in `namespace TauCeti` of `TauCeti/MeasureTheory/Integral/CalderonZygmund/InnerProductSpace.lean`: operator and adjoint with kernels under Hörmander's condition, `1 < p < ∞`; called in `MihlinHormander.lean` on the truncated symbols | the route the line names is the route of the realising proof; no circular input | none |

The rows for the untouched statements of §2.3 stand as in the previous review, of `e71ca44`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | no other roadmap (this roadmap's §§2.1, 2.2; Tau Ceti declarations) | — | — | the change adds, drops or alters no cross-roadmap citation |

- Library declarations opened at the pin: 4 (the two of `TauCeti/Analysis/Fourier/MihlinHormander.lean`, `MeasureTheory.Lp.fourierMultiplierCLM`, `TauCeti.exists_eLpNorm_le_of_hormander`), and `EReal`, `UpperSemicontinuous` for N01.
- Source locators: the change adds and alters none; no target of the seeded sample lies in or depends on the changed lines.
- Record against the merge base: no layer, section or item removed, renumbered or retitled; `Suggested.lean` unchanged since the merge base. The statement of §2.3 stays in full; the new line names what realises it and deletes nothing.
- Fingerprint record: one unit, `PDE.2.3`, recorded and read as `strengthened` (the section now also asks for the standard kernel when `N > n + δ` and changes the operator's definition); only `to_fp` changed since `e71ca44`.
- Pull request text against the head: the title and the description's two points agree with the folder's change (one section, no heading, declaration or roadmap supplier added or removed).
- Automatic checks: every check passed. Dependency check: `depcheck: 165 roadmaps, 1143 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean` exits 0 with `declaration uses sorry` (22) the only warning. Changes outside the folder: none but the pull request's own fingerprint record.
- Other pull requests on this folder: #3027 conflicts with this head in `TauCetiRoadmap/PDE/README.md` among many files and states no order (it is the later to rebase; nothing asked here); #6810 merges cleanly. No id cited or dropped is affected.
- Filed text: none found.

Overlap check: read CapacityAndFinePotentialTheory, EllipticSystemsAndElasticity, RealVariableHarmonicAnalysis; nothing shared in the changed text (the Euclidean Calderón–Zygmund class and the multiplier theorem are owned by PDE §2.3, which the other two cite).

Source independence: changed passages only. 2 passages (the *In Tau Ceti:* line and the *Needs:* clause of §2.3) compared with 0 sources: they are lists of library names in the roadmap's own form and share no sentence with the module docstring of the pinned `TauCeti/Analysis/Fourier/MihlinHormander.lean`. Largest share of the README's locators: Gilbarg–Trudinger. Contents not compared: no layer added, removed or reordered.

Research link: §2.3 is the Calderón–Zygmund and multiplier theory (Mihlin 1956; Hörmander 1960; Stein 1970) under the `W^{2,p}` estimates of Layer 5 (Gilbarg–Trudinger, Theorem 9.9) and under RealVariableHarmonicAnalysis and EllipticSystemsAndElasticity; rests on the README's overview and references.

Scope: mainstream mathematics — the change is a correction and adds no target outside the multiplier theorem of Stein, *Singular Integrals* (Princeton University Press, 1970) and Grafakos, *Classical Fourier Analysis* (Springer, GTM 249, 2014); venues as the standard bibliographic record gives them, not re-read on publishers' pages. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Grafakos, *Classical Fourier Analysis*, Theorem 6.2.7 and Theorem 5.3.3, and Stein, *Singular Integrals*, Chapter IV, §3, Theorem 3: no legal open copy and no text held locally; the locators are untouched by this change and were not read against the text.

## Source issues

- none

## For the human reviewers

- none
