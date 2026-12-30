# Review of IntegralLattices (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `ff00df2`: accepted, with no finding. The one changed sentence, the Dependencies paragraph of Layer 0, came in with a merge of `main` and is `main`'s text word for word; it is true of the supplier table it points at and changes no statement, no citation and no section. One small correction remains, in text this pull request does not touch (two successor roadmaps named as owners that exist nowhere), and there are no format notes. For the human reviewers there is only what was already recorded on this folder.

`README.md` means `TauCetiRoadmap/IntegralLattices/README.md`.

## C01 — Untouched text: `README.md`, Layers 5, 6 and 8 and the closing sections, assign results to `IntegralLatticesPartII` and `IndefiniteThetaAndSiegelWeil`, which exist nowhere

This text is not part of the change, and a repair of this review leaves it alone. Lines 2111, 2323, 2728, 3445, 3478, 3486, 3554, 3583 and 3889 name `IntegralLatticesPartII`, and lines 3103, 3489, 3569, 3592 and 3613 name `IndefiniteThetaAndSiegelWeil`. Several state ownership or consumption in the present tense (line 3486: "`IntegralLatticesPartII` consumes Layers 1, 3, 4 and 5 here"), but neither roadmap is on `main`, in an open roadmap pull request, in a board package or in the merge order, so a reader who looks for the owner finds nothing. The overview already says it correctly ("planned for a Part II that would build on both"). A separate pull request would say the same at each of these places and keep what each planned roadmap would consume.

## Previous findings

The previous report (at `ff00df2`) had no finding; its one small correction is accounted for here.

- C01 (successor roadmaps that exist nowhere) — not repaired: untouched text, C01 above; the fourteen lines stand as they were.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 0 Dependencies (line 283): every row of *From Tau Ceti* with a Layer 0 label is consumed as stated there | the table's "consumed by" column, labels 0A–0G | ten rows carry a Layer 0 label (lines 3726, 3727, 3732–3738, 3790); each of 0A, 0B, 0C, 0D, 0E, 0F, 0G occurs; Layer 0 has no numbered section, so "None" is right | pass | none |
| Layer 0 example cited beside it: `U ⊕ ⟨1⟩ ≅ ⟨1⟩ ⊕ ⟨−1⟩ ⊕ ⟨1⟩ = I_{2,1}` | basis `e, f, g` with `e·f = 1`, `g² = 1` | `(e+g)² = 1`; its complement `⟨e, f−g⟩` has Gram `!![0,1;1,1]`, det `−1`; `(f−g)² = 1`, `(e−f+g)² = −2+1 = −1`, `(e−f+g)·(f−g) = 1−1 = 0`: three orthogonal vectors of norms `1, 1, −1` | pass | none |
| `U ≇ ⟨1⟩ ⊕ ⟨−1⟩` (same example) | parity | `U`: `(ae+bf)² = 2ab`, even; `⟨1⟩ ⊕ ⟨−1⟩` has a vector of norm 1 | pass | none |

The rows of the previous review, of `ff00df2`, stand for the untouched statements.

- The change: one sentence of the Layer 0 Dependencies paragraph. `main` has the same sentence at the same line, and the pull request's own change of the folder against its merge base (106 lines, Layer B) does not contain it: it is `main`'s text, brought in by the merge.
- Source locators checked against the text: none; the change cites no source. The sampled statement (the characteristic signature of Layer 6) lies outside the changed passage and stands as recomputed in the previous review.
- Library declarations opened at the pins: none new; the changed sentence names no declaration. The changed section cites no other roadmap, so there is no supplier-citation table to give.
- Record against the merge base: 0 headings removed, 8 added (B1–B8); no layer removed or retitled; `Suggested.lean` unchanged; `metadata.toml` has `core = true`.
- Dependency check: `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s)`. The worker's automatic checks all passed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 15 warnings, all "declaration uses `sorry`", and no error; no `set_option`.
- Outside the folder: beyond the pull request's own roadmap folders, only its fingerprint-change record file. The pull request's text on this roadmap (Layer B's labels become headings B1–B8, B3 needs B4 and B6, the rows of B4 and B8) agrees with this head. No open pull request drops an id this README cites; the other open pull request listed as changing this roadmap shows no difference in this folder against its merge base with `main`.
- Filed text: none found.

Overlap check: read OrthogonalTamagawaAndLatticeMass, ThetaSeries and OrthogonalSpinGroups; nothing shared. The change adds no object.

Source independence: changed passages only: 1 changed passage (a sentence of bookkeeping that cites no source) compared with 0 sources; none shared. Largest share Nikulin 1979, 57 mentions, not in the cache. Contents not compared: no layer added, removed or reordered.

Research link: Layer B is the Gauss–Dirichlet theory of binary forms through quadratic orders (Cox 1989; `cohen1993` §5), whose rank-2 mass in the Conway–Sloane (1988) normalization OrthogonalTamagawaAndLatticeMass consumes; the headline targets are the classification of indefinite unimodular lattices and Nikulin's (1979) discriminant-form theory. Rests on the README's overview and References.

Scope: mainstream mathematics — the diff adds no section, target or source to a roadmap on main. Headlines: Serre, *A Course in Arithmetic* (Springer GTM 7, 1973) and Milnor–Husemoller (Springer Ergebnisse 73, 1973), publisher read from the manifest's DOIs; Nikulin (Izv. Akad. Nauk SSSR 43, 1979) as the README gives it, not opened. No cited work is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- Serre, *A Course in Arithmetic*, V.2.1 Theorem 2 with its corollaries, and Milnor–Husemoller, Chapter II (the sampled target of Layer 6): both uncertified, no text in the sources cache; the passage is unchanged since the previous review, which recomputed it.
- The kinds in the pull request's fingerprint-change record: the worker's fingerprint report could not be made, so they were not compared with the change.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of the README's locators is Nikulin 1979 (57 mentions), then O'Meara (`omeara1963`, 51). Neither text could be read, so wording and arrangement were not compared against them. The change adds no prose from any source.
