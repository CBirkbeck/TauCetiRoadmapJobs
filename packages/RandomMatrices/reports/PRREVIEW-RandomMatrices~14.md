# Review of RandomMatrices (pull request #5276 at 21b200d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `9c39f15`. The change replaces the strict inequality for the effective potential outside the equilibrium support in §9.4 by `≥`, with a pointer to the authors' correction sheet, and rewords the Check at `x = 3`; I read the correction sheet at items 19–20, recomputed the Check, tested the changed statement against §9.5 and against a potential for which equality is attained off the support, and reran the automatic checks, the dependency check and the elaboration. There is no finding: the folder is accepted, with one format note that does not block, and nothing is left for a human to decide.

## N01 — The correction sheet is cited by item number without its date

In §9.4 (line 1214) the pointer reads "items 19–20" of a sheet the authors may still extend or renumber. The sheet I read is dated January 24, 2019; adding that date after "authors' errata" would keep the item numbers findable. An offer, not a requirement.

## Previous findings

- The previous review (at head 4b81714 of an earlier pull request) raised no finding. Its remark on untouched text, that §9.4's "exceeds `C` at every `x` outside the support" is false for general confining potentials, is **repaired**: line 1212 now reads "is at least `C` at every `x` outside the support", and the Check at line 1223 now reads "the bound is strict in this Gaussian example" instead of calling it "the strict inequality of (2.6.10)".
- Its two carried remarks on untouched text (the lettering of the item of [V] Proposition 2.7.1 cited in §2.1; "variance proxy `K`" in the docstring of `hanson_wright` against `K²` in §2.4) lie in text this change does not touch or affect, and are not raised here.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 9.4 variational characterization, as changed (`= C` μ-a.e., `≥ C` off the support) | `V = x²/2`, `μ = SC`; `V′ = x²/2 − (Φ − 1)h`, `h` a bump at `3` with `0 ≤ h ≤ 1` | Gaussian: `Φ = 1` on `[−2,2]`, `Φ(3) = 2.429`; for `V′` the minimizer is still `SC` and `Φ′(3) = 1 = C` | `≥` true; `>` false for `V′`, so the change is needed | none |
| 9.4 "at every `x`" off the support | `Φ` off the support | `V` continuous, `∫log|x−y|dμ` continuous off `supp μ`; the exceptional set of the Frostman inequality has empty interior | "every", not only "quasi-every", is right | none |
| 9.4 Check at `x = 3` | closed form and derivative | `U(3) = 9/4 − 1/2 − 3√5/4 + log((3+√5)/2)`; `Φ(3) = 1 + 3.3541 − 2·0.9624 = 2.4293`; `Φ′(x) = √(x²−4) > 0` for `x > 2` | value right; "strict in this Gaussian example" true | none |
| 9.5 rate against the changed 9.4 (affected: 9.5 needs §9.4) | `x = 3`; `x = 2` | `∫₂³√(t²−4)dt = 3√5/2 − 2log((3+√5)/2) = 1.4293 = Φ(3) − 1`, so `J_β = (β/2)(Φ − C)`; `J_β(2) = 0 = Φ(2) − 1` | consistent; 9.5 uses no strictness of the general bound | none |
| 9.4 locator: correction sheet items 19–20 | sheet dated January 24, 2019 | item 19: printed p. 73, (2.6.10), `>` becomes `≥`; item 20: printed p. 75, the clause on strict inequality is removed | supports the statement as written | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.4 | no other roadmap (*Needs:* §9.2, §3.3 of this roadmap) | — | — | §9.2 (energy, minimizer) at line 1188 and §3.3 are present at this head |

- Source locators checked against the text: 2 (correction sheet items 19 and 20, read on the page of one of the authors; `cormat line 42` and `line 43`). AGZ Lemma 2.6.2(e) itself was read at its locator in the previous review; its page number 73 agrees with item 19.
- Seeded sample: none of the fifteen sampled sections lies in or is affected by the changed passage.
- Library: no logarithmic capacity or equilibrium measure with external field in the pinned Mathlib or Tau Ceti (grep by object); `Suggested.lean` is unchanged and states nothing of §9.4.
- Cross-roadmap: the open new roadmap AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials cites RandomMatrices §§9.2, 9.4 as owner of the external-field variational characterization and uses no strict inequality; the citation stays valid. The two open tree-wide revisions that touch this folder merge cleanly with this head.
- README at the merge base against the head: 11 layers, none removed, retitled or added; no item removed; no heading or Lean declaration changed.
- Automatic checks rerun at this head: all pass. Dependency check: `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/RandomMatrices/Suggested.lean`: exit 0, 18 `declaration uses sorry` warnings and nothing else.
- Pull request text: title and description agree with the head (one README, two edits in §9.4, no Lean change); nothing outside the folder changes.

Overlap check: read FreeProbability, DysonBrownianMotion, MathematicalStatisticsHighDimensional; nothing shared (none states an equilibrium measure, effective potential or capacity; RandomMatrices §§9.2, 9.4 remains the single owner of the external-field problem on `ℝ`, and the open AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials cites it for that).

Source independence: changed passages only; 2 passages compared with 1 source (the AGZ correction sheet), none shared; largest share AGZ, about 47 of the README's locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layers 4–10 state the semicircle, Marchenko–Pastur, Tracy–Widom, large-deviation and circular laws as in Anderson–Guionnet–Zeitouni (2010), Bai (1999), Rudelson–Vershynin (2008) and Tao–Vu (2008, 2010); §9 is the Ben Arous–Guionnet large-deviation theory in AGZ §2.6. Rests on the README's sources and AGZ §2.6 as read.

## Not verifiable

- none in the changed passage. (BLM, PB, Johansson 1998 and Simon 2005 have no open copy, as earlier reviews record; the change cites none of them.)

## Source issues

- **Error** in AGZ at Lemma 2.6.2(e), (2.6.10), printed p. 73: the source says the effective potential is strictly above the equilibrium constant at every point off the support; it should be at least the constant there, since a potential lowered by a bump off the support attains equality; affects a stated result; corrected in print at the authors' correction sheet of January 24, 2019, items 19–20.

## For the human reviewers

- none
