# Review of PresentationsOfMonoidalCategories (pull request #7930 at 5ee5fe7)
**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `20513a0`, with the title and description read against this head. Accepted: the Dependencies paragraph of Layer 4 now names what 4.5 and 4.8 take from Layer 3, in agreement with their *Needs:* lines, and the description's sentence on the other revision of this roadmap now describes the head. No finding and no small correction; one format note carried from the previous review, not blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — 3.5 (c) does not repeat the hypotheses of (b)

Part (c) (line 600) speaks of "a set of nonzero entries" and of the columns of `A`, which exist only in the setting of (b): multiplicities at most one, and entries zero or units. Over a ring that is not a field a nonzero entry need not be a unit, and then it cannot be gauged to 1. "Under the hypotheses of (b)" at the start of (c) would say it.

## Previous findings

The previous review (at `20513a0`) had no finding; its two small corrections and its format note are accounted for here.

- C01 — repaired: "Layer 1; 4.2 also needs Layer 2; 4.3 needs 3.1, 3.2 and 3.3; 4.4 needs 1.4; 4.5 and 4.8 need 3.1; Mathlib `BraidedCategory`." (line 979).
- C02 — repaired: the description now says "The README this pull request changes is main's, with the sections 1.5, 2.5, 2.6, 4.5–4.8 and Layer 7; the change adds 3.5–3.8 beside them and touches none of them except the Dependencies paragraph of Layer 4."
- N01 — not repaired: 3.5 (c) still opens "Let `S` be a set of nonzero entries" (line 600); written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 4 Dependencies (line 979) | the *Needs:* lines of 4.3–4.8 against the paragraph | Layer 3 ids on *Needs:* lines: 4.5 → 3.1 (line 863); 4.8 → 3.1 (line 959); 4.4, 4.6 → none; 4.7 → only through 4.3, 4.5. Paragraph: 3.1–3.3 for 4.3, 3.1 for 4.5 and 4.8 | Agree | none |
| 4.5 The reversed braiding and splitting bases (sampled; cited by the changed line) | its *Needs:* line against the paragraph | `§§2.5, 3.1, 4.2`: 3.1 now named for it; 2.5 falls under no clause of the paragraph, as on `main` | Layer 3 use covered | none |

The rows of the previous review for untouched statements stand as in the previous review, of `20513a0`.

The changed passage cites no other roadmap, so there is no supplier citation to tabulate; the three citations of ClassicalArithmeticCompletion (§§3.22, 3.24, 3.40) made by 3.5 were resolved again on `main` and the headings exist there.

- Source locators checked against the text: 0 in this round; the diff changes no sourced statement. Of the seeded sample only 4.5 is touched by the change (through the Dependencies paragraph), and its own text and locators are unchanged since `20513a0`.
- Cross-roadmap citations resolved: 3 (ClassicalArithmeticCompletion §§3.22, 3.24, 3.40, on `main`).
- Automatic checks: all passed. Dependency check: `depcheck: 164 roadmaps, 1089 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 83e3e2c0d9d9 (CYCLE, UNRESOLVED and HELD block)`. Nothing changes outside the folder but the pull request's own fingerprint record.
- Lean: `Suggested.lean` is unchanged by the pull request and elaborates with `sorry` warnings only (six).
- Fingerprints: 44 units, all recorded `editorial` and read so by the check. The two changed lines add a clause to a Dependencies paragraph that repeats what the *Needs:* lines of 4.5 and 4.8 already say; no hypothesis, conclusion or *Needs:* line changes, so the kind is right. `metadata.toml` has `core = true`.
- Pull request text: the title and every sentence of the description agree with this head (five headings added: 3.5–3.8 and the supplier entry for ClassicalArithmeticCompletion; no heading or Lean declaration removed; the Layer 4 Dependencies sentence as quoted; each of 3.5–3.8 says that no source is cited for its statements).
- Filed text: none found.

Overlap check: read OcneanuRigidity, PivotalSpherical, BraidedFusionAndModularData; nothing shared. The other open pull request that changes this roadmap merges cleanly with this head and adds none of the ids 3.5–3.8.

Source independence: changed passages only; 1 passage compared with 0 sources (the changed line is a list of this roadmap's own section numbers and cites no source), none shared; largest share Kitaev, 19 of 34 bracketed citations; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: 3.5–3.7 turn the classification up to gauge and relabeling (Kitaev 2006, §E.6.1; EGNO 2015, §4.10 and Proposition 2.6.1) into explicit tests and say which fusion-rule symmetries are realized (EGNO, Example 2.6.4); 3.8 gives coordinates for unitary fusion categories (EGNO, Remark 9.4.7). Rests on the README and the sources read.

Scope: mainstream mathematics — the additions rest on Kitaev, Annals of Physics 321 (2006) 2–111 (verified on the arXiv abstract page), and EGNO, AMS Mathematical Surveys and Monographs 205 (2015) (verified in the text), with the Smith normal form from ClassicalArithmeticCompletion; no cited work is the author's.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
