# Review of FiniteTensorAndExactModuleCategories (pull request #6418 at b7ef552)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 4 lines of §0.6 changed since `0ea6730`. The previous report had no findings; its two small corrections and its format note are all taken up: the unnamed-predicate sentence is gone, the description no longer names a stale revision head, and §0.6 now states that each diagonal block `C_ii` is a finite tensor category with unit `𝟙_i`, which is true and is what DistinguishedObjectsAndQuasiHopfIntegrals §3.3 uses. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report (of `0ea6730`) had no findings (R); its other remarks:

- C01 — repaired: the second paragraph of §0.6 (line 178) now ends "…as splitting of every `0→𝟙→E→𝟙→0`, and compare with the native Ext group."; the Check keeps the `(k,0)` against `(k,k)` instance.
- C02 — repaired: the description no longer carries a "Revision head:" line; its last paragraphs are the validation paragraph and the author line.
- N01 — repaired: §0.6 (line 176) reads "Each diagonal block `C_ii` is a finite tensor category with unit `𝟙_i`."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.6 (new clause): for finite multitensor `C`, each `C_ii` is a finite tensor category with unit `𝟙_i` | `Vec_k⊕Vec_k`; `(k×k)`-bimodules; one unit index; general argument | `C_11=C_22=Vec_k`, units `(k,0)`, `(0,k)`; bimodules: `C_11=Vec_k·k_11`; one index: `C_11=C`; `𝟙_i` simple so `End=k` (k algebraically closed), duals of `C_ii` in `C_ii`, direct summand of a finite category | holds; EGNO Remark 4.3.4(3)–(4) (EGNO lines 3770–3772), Exercise 4.3.3 for `𝟙_i⊗𝟙_i≅𝟙_i` | none |
| §0.6: `Ext¹_C(𝟙,𝟙)=0` in characteristic zero (paragraph shortened, statement unchanged) | `Vec_k`; `Rep_k(C_p)` in characteristic `p` | `Vec_k`: 0; `H¹(C_p,k)=Hom(C_p,k⁺)=k≠0` | holds with the characteristic hypothesis; the Check is true | none |
| §0.6 Check: `(k,0)` is not a sum of copies of `(k,k)` (now stands without the removed sentence) | `n=0`, `n≥1` | `𝟙^0=0≠(k,0)`; `𝟙^n=(kⁿ,kⁿ)`, second component `kⁿ≠0` | true | none |

The rows for the untouched statements stand as in the previous review, of `0ea6730`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.6 | no other roadmap (*Needs:* Mathlib APIs and this roadmap's §§0.1–0.2) | n/a | n/a | the changed section cites no other roadmap |

- Change since `0ea6730`: 4 lines of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/README.md` (two sentences of §0.6); `Suggested.lean` unchanged. Against `main` the folder changes by 14 lines (the one new section §0.6 and the [EGNO] reference entry); no layer or item of main is removed or retitled. No file outside the pull request's eight roadmap folders changes.
- Source locators checked against the text: 2 in EGNO for the new clause (Remark 4.3.4(3) and (4), Exercise 4.3.3), at the numbers the Source line of §0.6 gives; the other five locators of §0.6 stand as checked at `0ea6730`. Seeded targets 0.1–0.5 and 1.1–3.3 are untouched text.
- Library declarations: none cited by the changed text.
- Citations of §0.6 from the pull request's other folders: DistinguishedObjectsAndQuasiHopfIntegrals §3.3 (*Needs:* line) — the diagonal-block clause it uses is now stated.
- Elaboration of `TauCetiRoadmap/FiniteTensorAndExactModuleCategories/Suggested.lean`: four `sorry` warnings (lines 66, 72, 82, 90), nothing else.
- Dependency check output: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed; one note about form (`import Mathlib`), not raised.
- Pull request text: read at its live state against this head; its sentence on this folder ("It also extends the existing finite-tensor … roadmaps"; "The diagonal multitensor blocks … are explicit") agrees with the change.
- Overlap: the one other open pull request changing this folder merges cleanly with this head; no cited id dropped, none dropped here.

Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, BraidedFusionAndModularData; nothing shared.

Source independence: changed passages only; 2 passages of §0.6 compared with 1 source (EGNO §4.3), none shared (the new clause is a dozen-word statement in the roadmap's own notation); largest share EGNO, 22 of 28 bracketed citations; contents not compared (no layer added, removed or reordered).

Research link: §0.6 is the Deligne–Milne semisimplicity of the unit and the Etingof–Ostrik absence of unit self-extensions as given in Etingof–Gelaki–Nikshych–Ostrik (2015, §§4.3–4.4); Layers 2–3 are their exact module categories, with Douglas–Schommer-Pries–Snyder (2014), prerequisites of tensor Morita theory; rests on the README's sources, both read.

## Not verifiable

- None.

## Source issues

- none

## For the human reviewers

- none
