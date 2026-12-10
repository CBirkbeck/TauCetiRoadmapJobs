# Review of StableHeightProcess (pull request #5303 at 8937099)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since main is merged into the branch and `Suggested.lean` now builds, with `sorry` in its 41 targets as the only message of the file. The two small corrections are repaired as well: the description lists StableSupremumLadder as merged, and unbounded variation is cited from SpectrallyPositiveLevyProcesses §1.2 and §4.3, which state it. There is no finding, no small correction and no format note; the questions for the human reviewers stand as before.

## Previous findings

- R01 — repaired: main is merged into the branch, `TauCetiRoadmap/StableSupremumLadder/` is present and identical to main's, and `lake build TauCetiRoadmap.StableHeightProcess.Suggested` completes; the file gives 41 `sorry` warnings and nothing else.
- C01 — repaired: the description reads "StableSupremumLadder (merged, #5302)" and "`main` is merged into the branch, so StableSupremumLadder … is in it".
- C02 — repaired: §2.1 step 1 reads "unbounded variation (its §1.2)", step 3 "with `d = 0` (its §4.3, since `X` has unbounded variation, its §1.2)"; the supplier contracts list §1.2 and §4.3 for it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.1 step 3, `d = 0` by SpectrallyPositiveLevyProcesses §§1.2, 4.3 | `ψ(λ) = λ^α`, `α = 3/2`, `α = 2`; control `N_t − 2t`; `Φ(q) = q^{1/α}` | `ψ(λ)/λ = λ^{α−1}`: `100` at `λ = 10⁴` for `α = 3/2`, `λ` for `α = 2`, so `→ ∞`; control `ψ(λ)/λ → 2`, `d = 1/2`; `Φ(q)/q = q^{1/α−1} → 0 = d` | holds | none |
| §2.1 step 1, no excursion starts by a jump | stable case against §§1.2, 4.3 of the supplier; control `N_t − 2t` | unbounded variation by the row above, so `ω(0) = 0` `n`-a.e. (its §4.3); control: excursions start with a unit jump, as its §4.3 Check says | holds | none |
| `Suggested.lean`, build | targeted build at head; the file elaborated alone | build completes; 41 `sorry` warnings, no other message from the file | passes | none |

The rows for the statements the change does not touch stand as in the previous review, of `9ce5528`.

Supplier citations of the changed passages, resolved on main (the branch's copy of the supplier is main's):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | SpectrallyPositiveLevyProcesses §1.2 | yes | yes | "`ψ(λ)/λ → ∞` iff unbounded variation, otherwise `ψ(λ)/λ → δ > 0`" |
| §2.1 | SpectrallyPositiveLevyProcesses §4.3 | yes | yes | `d ≥ 0`, zero iff unbounded variation, `Φ(q) = dq + n(1 − e^{−qζ})`; `IsExcursionMeasure.ae_apply_zero` under unbounded variation |
| §2.1 | SpectrallyPositiveLevyProcesses §§4.2, 2.2 | yes | yes | unchanged; as in the previous review |
| §2.1 | SpatialPointProcessFoundations §5.2 | yes | yes | unchanged; as in the previous review |
| supplier contracts | SpectrallyPositiveLevyProcesses §§1.2, 1.4, 4.3 | yes | yes | §1.4 is now cited for the stable process, its scaling and its Lévy measure only, which it states |

Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read StableSupremumLadder (on main), StableLevyTrees, SpectrallyPositiveLevyProcesses; nothing shared, as in the previous review; the change adds, removes and renames no section.

- Source locators checked against the text: 0; the seven changed lines carry no source locator (the seeded target §2.1 falls in them, with supplier citations only).
- Cross-roadmap citations resolved: the 5 rows above, read in `TauCetiRoadmap/SpectrallyPositiveLevyProcesses/README.md` (§1.2, §1.4, §4.3) on main.
- Library declarations opened: none; the change touches no Lean statement.
- Elaboration: the targeted build completes; the file gives 41 `sorry` warnings and no other message. No `set_option`, no `lemma`.
- Changes outside the folder: none against the merge base with main; the folders of the two imported suppliers are identical to main's.
- Pull request text read against the head: title and prose agree with it (new roadmap, four layers, 41 targets, suppliers on main).

Source independence: changed passages only; 3 passages compared with 0 sources (the changed lines cite a supplier roadmap, no source), none shared; largest share DLG, as in the previous review; the change adds, removes and reorders no layer, so the arrangement was not compared again. LGLJ and D03 could not be read.

Research link: Layers 1–3 are Chapter 1 of Duquesne–Le Gall (2002) at `ψ(u) = u^α`; Layer 4 is Lemma 3.4 and Corollary 3.5 of Duquesne–Le Gall (2005), which that paper uses for the fractal properties of Lévy trees; Layer 2 is the height under the normalized excursion used by Duquesne (2003) and Kortchemski (2013). Rests on the README's sources, read.

## Not verifiable

- LGLJ (Le Gall–Le Jan 1998) and D03 (Duquesne 2003): not read, as in the previous reviews; the change touches none of their locators.

Automatic checks set aside as false positives: the fifteen hits for TeX-only syntax are braces inside inline code spans that run over a line break, where ASCII is allowed; the two names reported as undeclared stand in the Prior work section and are declarations of an external library, as the sentence says; the names reported as found nowhere are declared in the `Suggested.lean` files of this roadmap and of its suppliers, not in the pinned libraries.

## Source issues

- none

## For the human reviewers

- Policy: `Suggested.lean` states its theorems on carriers declared in other roadmaps' `Suggested.lean` files (lines 2–3), not in the pinned Tau Ceti; SpectrallyPositiveLevyProcesses and StableSupremumLadder on main do the same. Whether acceptance tests may import roadmap modules is yours to decide.
- Licence: the README's Prior work section names the author's own Lean library random-trees-lean (Apache-2.0), with `heightApprox` and `exploration` on other path types. That repository was not opened.
- Not tested: LGLJ and D03 could not be read (Project Euclid); wording and locators were not compared with them. The source with the largest share, DLG, was read for the cited pages in the earlier reviews.
