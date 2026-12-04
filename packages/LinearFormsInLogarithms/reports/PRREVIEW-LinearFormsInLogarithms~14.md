# Review of LinearFormsInLogarithms (pull request #3391 at 30bbd1b)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 35 lines changed since `8297569`, all in the README, and of the pull request's title and description against this head. The change removes the "Downstream consumers" section and the three sentences that repeated its claims, which settles the one open point of the previous review; the sentence that replaces them in the summary (the integral Iwasawa theory roadmap proves Baker's theorem over `ℂ_p` itself and deduces abelian Leopoldt) is true of that roadmap on main, and the description's sentences about this folder agree with the head. No finding, no small correction and no format note. One question is left for a human: which roadmap owns the statements that this roadmap and two others on main each state.

## Previous findings

- No finding (R) in the previous report, of `8297569`; its two small corrections are accounted for here.
- C01 (the description's insertion and deletion counts) — repaired: the description now gives only "a human should read the diff (21 files)"; the head changes 21 files against the merge base `e4921d5` (18 READMEs, 3 `Suggested.lean`).
- C02 (summary and "Downstream consumers" name consumers that do not consume this roadmap) — repaired: the section is gone; the summary reads "The integral Iwasawa theory roadmap proves the theorem over `ℂ_p` itself"; scope and "Coordination with Mathlib" no longer claim consumers.

## Verified sound

| Statement (place) | Instance | Values computed on each side | Result |
|---|---|---|---|
| Summary, lines 48–49: IntegralIwasawaTheory "proves the theorem over `ℂ_p` itself, by the same argument of Baker on the diagonal", cited against 8.10 (line 1162) | `p = 3`, `ℓ = 3` | `‖3‖ = 1/3 < 3^(−1/2) ≈ 0.577`: in the disc. If `exp 3` algebraic, `−3·1 + 1·3 = 0` contradicts both 8.10 and IntegralIwasawaTheory §4.1e (`bakerBrumer_expDisc`) | both give `exp 3` transcendental |
| same | `p = 2`, `ℓ = 2`; `ℓ = 4` | `‖2‖ = 1/2 = 2^(−1)`: not in the open disc, excluded by both; `‖4‖ = 1/4 < 1/2`: included by both | agree |
| same, disc hypothesis | `ℓ = 1` | `exp 1 = 0` (series diverges), `−1 + 1·1 = 0` with `β₁ = 1`: counterexample in 8.10 and in the first Check of §4.1e | agree |
| same, generality | §4.1e on main | there `Ω` any complete algebraically closed normed field of characteristic 0 over `ℚ_p`; `Ω = ℂ_p` is 8.10's carrier; §4.1d titled "Baker's auxiliary function on the diagonal" | sentence true |
| Summary: "deduces Leopoldt's conjecture for abelian fields from it" | IntegralIwasawaTheory §§4.2–4.4 on main | §4.2 applies `bakerBrumer_expDisc_linearIndependent`; §4.3 resolvents from §4.2; §4.4 `abelianLeopoldt`, `δ(E,p) = 0` for abelian `E/ℚ` | sentence true |
| Summary: DiophantineApproximationAndTranscendence "holds the effective lower bounds" | that README on main, summary and §3.5 | summary names "Baker's lower bound"; Matveev and two-logarithm constants at its lines 2237–2239, 2379 | sentence true |

The rows for the untouched statements stand as in the previous review, of `8297569`.

- The diff since `8297569`: 5 insertions, 30 deletions, README only; no layer, item, Check, worked example or Lean statement touched. Against the merge base: 9 layers before and after, one heading removed ("Downstream consumers", not a layer or tracked item), one Lean declaration removed (the 3.1 restatement, realised by the pinned library and named in the item at README line 503).
- Text the change could leave wrong: searched the README and `Suggested.lean` for "consume", "downstream", "frozen", "interfaces", "builds on", "Layers 0–8", the two roadmaps' names: no remaining claim of a consumer; the pointer to IntegralIwasawaTheory §4.1b at line 550 resolves (heading at its line 558).
- No README on main names this roadmap or links to an anchor of it (0 hits), so the removed heading breaks no link.
- Description sentences about this folder checked against the head: 14, all true (18 READMEs; three `Suggested.lean` files; 21 files; "removes one section that is not a layer"; 3.1 keeps its statement and the *In Tau Ceti:* line; the "Suggested homes" list; summary, scope and coordination sentences; import and `#check` at `Suggested.lean` lines 4 and 69; 3.5 at line 322; the `Liouville.lean` row at line 1443; `STATUS.md` listing 3.1 as absent; DiophantineApproximationAndTranscendence §3.5 and its line 257; IntegralIwasawaTheory §§4.1a–4.1e; neither names this roadmap).
- Library declaration opened at the pin: Tau Ceti `NumberTheory/Height/House.lean`, `NumberField.one_le_norm_mul_house_pow` (line 402).
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. `lake env lean` on `TauCetiRoadmap/LinearFormsInLogarithms/Suggested.lean`: exit 0, 72 `sorry` warnings, the `#check` outputs, no error and no other warning. No statement changed, so the one-tactic probe has nothing new to try.
- Outside the folder the pull request touches only the 17 other roadmap folders that are its own. The seeded sample falls in no changed passage; no locator was reopened.

Overlap check: read DiophantineApproximationAndTranscendence (main), IntegralIwasawaTheory (main), SubspaceTheorem (as in the previous review). Liouville's inequality 3.1: realised by Tau Ceti, cited by both. Siegel's lemma with a constant (3.5 and IntegralIwasawaTheory §4.1b), Baker's theorem over `ℂ_p` (8.10 and §§4.1a–4.1e), Schneider–Lang and Baker (5.7, Layer 7 and DiophantineApproximationAndTranscendence §3.5): stated on main in both, before this change; the README now says so and the description leaves the owner to a human (below). SubspaceTheorem shares nothing.

Source independence: changed passages only; 2 changed passages (the summary sentence, the scope sentence) compared with no source text, since neither restates a source: both describe other roadmaps; largest share W00, 19 of 44 `*Source:*` lines; arrangement not compared, since no layer is added, removed or reordered.

Research link: the headline targets are Baker's theorem on linear forms in logarithms (Baker 1975, ch. 2), the Schneider–Lang criterion and its corollaries (Waldschmidt 2000, ch. 4) and Brumer's `p`-adic analogue (Brumer 1967), which gives Leopoldt's conjecture for abelian fields. Rests on the README's summary and References.

## Not verifiable

- The description is cut in its "Left for a human decision" list (at S4); what follows the cut was not read.
- The open revision of DiophantineApproximationAndTranscendence and IntegralIwasawaTheory was not read from files; no id of this roadmap is reported dropped by it.

## Source issues

- none

## For the human reviewers

- Ownership. Three statements stand on main both here and elsewhere, neither side citing the other: 3.5 and IntegralIwasawaTheory §4.1b; 8.10 and its §§4.1a–4.1e; 5.7 with Layer 7 and DiophantineApproximationAndTranscendence §3.5. The description leaves the owner undecided.
