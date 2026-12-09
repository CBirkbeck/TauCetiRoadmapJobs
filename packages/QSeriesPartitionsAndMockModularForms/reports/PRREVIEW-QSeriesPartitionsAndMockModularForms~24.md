# Review of QSeriesPartitionsAndMockModularForms (pull request #4856 at 1d53fcf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `dcd4f41`. They arrive with the merge of `main` and follow a move of two Tau Ceti modules: the import of `Suggested.lean` and the two module names in the Tau Ceti supplier contract now read `Erf.Basic` and `IncompleteGamma.Basic`; both modules exist at the pinned Tau Ceti with every declaration the contract lists, and the file elaborates. No statement changed and the previous review had no finding. No finding; two small corrections, both about text this pull request did not write, and no format note. Nothing is left for a human to decide.

## C01 — Untouched text: the README's source locators carry line numbers of a text extraction that a reader does not have

Throughout the README the parenthesised locators end with "line N" or "lines N–M", for example in 5.3 (line 751): "Zwegers2002, Definition 1.6 and Lemma 1.7, p. 11, lines 485–505". These numbers count lines of a plain-text extraction of the source, so a reader who holds the thesis cannot use them; the definition, lemma and page numbers before them suffice. A separate change could delete the "line N" and "lines N–M" parts and keep the rest of each locator. This pull request did not write that text and nothing in its change depends on it.

## C02 — The supplier contracts still name the earlier library commits, at which the two renamed modules do not exist

Under "From Mathlib" (line 1689) the README says "Mathlib pin: `1b1ccf4b088b32fa3f23f2de1127433254a81e1e`" and under "From Tau Ceti" (line 1714) "Tau Ceti pin: `2fd255d997f47c0b5d834ee416c7015d55444ce5`". The repository's `lake-manifest.json` now pins Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The two paragraphs that follow line 1714 name `TauCeti/Analysis/SpecialFunctions/Erf/Basic.lean` and `TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Basic.lean`, which exist at `f98bd9c` but not at `2fd255d` (there the files are `Erf.lean` and `IncompleteGamma.lean`), so a reader who checks out the commit the README names finds neither module. The text on `main` is the same, so this is not this pull request's change; replacing the two hashes by the manifest's, here or in a separate change, makes the paragraph agree with itself.

## Previous findings

- none: the previous report (of `dcd4f41`) had no finding. Its small correction is written again as C01, the text being unchanged.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / other side | Result |
|---|---|---|---|---|
| 5.3 adapter E(x)=erf(√π·x), cited by the changed Erf contract and used by `zwegersR` | x=0.3, 1 | erf(√π·x)=0.5479420148, 0.9878111178 | 2∫₀ˣexp(−πu²)du=0.5479420148, 0.9878111178 | holds |
| 5.3 adapter β(t)=erfc(√(πt)), t≥0 including 0 | t=0, 0.5 | erfc(√(πt))=1, 0.0763192495 | ∫_t^∞u^(−1/2)exp(−πu)du=1.0000000000, 0.0763192495 | holds |
| 8.4 H_k(w)=exp(−w)(Γ(1−k)−γ(1−k,−2w)) for k<1, w<0, cited by the changed IncompleteGamma contract | (k,w)=(0,−1), (1/2,−0.7), (−3/2,−2) | 0.3678794412, 0.3364560578, 1.5346354982 | exp(−w)∫_(−2w)^∞exp(−t)t^(−k)dt: 0.3678794412=e⁻¹, 0.3364560578, 1.5346354982 | holds |
| Erf contract: nine names in the renamed module | pinned `TauCeti/Analysis/SpecialFunctions/Erf/Basic.lean` | `erf`, `erfc`, `erf_zero`, `erfc_zero`, `erf_neg`, `hasDerivAt_erf`, `erf_pos`, `erf_lt_one`, `abs_erf_lt_one` in `TauCeti.Real` | all nine declared there; `erf x = 2/√π·∫₀ˣ exp(−t²)`, `erfc = 1 − erf` as the contract says | agrees |
| IncompleteGamma contract: four names and their hypotheses | pinned `TauCeti/Analysis/SpecialFunctions/IncompleteGamma/Basic.lean` | integral for x≥0; derivative needs s>0, x>0; limit Γ(s) for s>0 | `lowerIncompleteGamma_eq_integral (hx : 0 ≤ x)`, `hasDerivAt_lowerIncompleteGamma (hs) (hx : 0 < x)`, `tendsto_lowerIncompleteGamma_atTop (hs)` | agrees |

The rows for the statements the change does not touch stand as in the previous review, of `dcd4f41`.

- Source locators checked against the text: 1 (5.3, the sampled target the changed contract cites: Zwegers2002 Definition 1.6 and Lemma 1.7, Zwegers2002 line 485–505, with Lemma 1.7 at line 496). The other fourteen sampled targets lie in text the change neither alters nor affects.
- Library declarations opened at the pinned Tau Ceti (`f98bd9c`): the 13 of the two renamed modules; also `CuspFormClass.eichlerIntegral_slash_apply` in `TauCeti/NumberTheory/ModularForms/EichlerIntegral/Transformation.lean` and `modFormCharSpace`, `cuspFormCharSpace` with their two nebentypus criteria in `TauCeti/NumberTheory/ModularForms/DiamondOperators.lean`, all present.
- Cross-roadmap citations resolved: MetaplecticAutomorphicForms §2.8a at this head; since `dcd4f41` its statement is unchanged, it gained a locator and its Fourier-inversion input is now AnalyticNumberTheoryPartII §5.3g, earlier in the merge order. The scope sentence still counts two declared contracts (`gap:analytic-elliptic-regularity`, `gap:vector-bundle-dolbeault`).
- Record: against `main` the folder differs by the 22 README lines of the previous review; the 6 lines changed since then are identical to `main`. 11 layers at the merge base, 11 at the head; no heading or Lean declaration removed, added or restated.
- Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QSeriesPartitionsAndMockModularForms/Suggested.lean`: 19 `sorry` warnings, no error, nothing else. The worker's automatic checks all passed. No declaration's signature changed.
- The pull request's text: its statements about this folder hold at the head (README only against `main`; the gap closed by MetaplecticAutomorphicForms §2.8a; the conflict with the open revision that closes the analytic number theory gaps is named with its order).
- Overlap check: read HalfIntegralWeightModularForms, PartitionFunctionAsymptotics, HabiroNahmSeries; nothing shared (on main they consume §§5.2 and 6.1; 2.4, 3.5 and 4.3; §§1.6, 2.4, 3.3 and 5.2 respectively, all left in place by the change, and none restates them).

Source independence: changed passages only; 2 passages compared (the two module-name sentences of the Tau Ceti contract) with 1 source (Zwegers2002 Definition 1.6 and Lemma 1.7), none shared beyond the defining formulas; largest share Zwegers2002, 26 of 83 locators; arrangement not compared, as no layer is added, removed or reordered.

Research link: Layers 5–6 and 10–11 state Zwegers' completion of Appell–Lerch sums (Zwegers 2002, Theorem 1.11) and its use by Bringmann–Ono (2006) for rank generating functions as harmonic Maass forms; Layer 4 states the Watson (1938) and Atkin (1967) congruences and the Andrews–Garvan (1988) crank. Rests on the README summary and Zwegers2002 §1.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
