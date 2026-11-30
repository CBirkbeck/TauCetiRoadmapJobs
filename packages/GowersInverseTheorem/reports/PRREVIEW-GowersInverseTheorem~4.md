# Review of GowersInverseTheorem (pull request #3273 at 3f4338f)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, and its one format note is now repaired. The *Needs* line of 8.3 and the contract "From TauCetiRoadmap.AlmostPeriodicityAndBohrSets" both cite section 6.1 of that roadmap for the regular Bohr sets of the `s = 2` route, and 6.1 exists there with that subject. There are no findings, no small corrections and no format notes. The provenance of the Lean development and the arrangement of Layers 4–8 remain for the human reviewers.

## Previous findings

- C01 — repaired: the description now ends its list of derivations with "the route sketches in 1.2 and 1.5, and the case of small `N` in 7.3 (a two-variable interpolation)".
- N01 — repaired: 8.3 reads "*Needs:* 0.1–0.3, 7.3, 8.1–8.2; GowersUniformityNorms 4.1, 6.3; AlmostPeriodicityAndBohrSets 3.4, 5.4–5.5, 6.1", and the contract lists "6.1 (regular Bohr sets, in the `s = 2` route of 8.3)".

The previous report had no finding (R01, …) to account for; the three of the review before it were recorded there as repaired, and the passages they concern are unchanged.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 8.3 *Needs*, citation of AlmostPeriodicityAndBohrSets 6.1 | that roadmap's README at its open head, "6.1 Regularity" | defines regular Bohr sets, Bourgain's theorem (a dilate `ρ ∈ [1/2, 1]` is regular), two translation consequences; needs only its 5.4 | resolves, subject as cited | none |
| 6.1 in the setting of the `s = 2` route | `G = ZMod Ñ'`, `Ñ'` prime; rank `0`; rank `≤ C L^C` | finite, so second countable as its Layer 6 asks; `r(B) = max 1 rank = 1` at rank `0`, no `1/0`; `κ ≤ 1/(200 C L^C)`, width loss per narrowing `≥ 1/(400 C L^C)` | applicable; bounds stay quasi-polynomial | none |
| Contract "From TauCetiRoadmap.AlmostPeriodicityAndBohrSets" | sections 3.4, 5.4, 5.5, 6.1, 7.1, 7.2; names `BohrSet`, `BohrSet.chordSet` | all six headings present at its head; `structure BohrSet` at line 177 and `def chordSet` at line 191 of its `Suggested.lean` | matches | none |
| 8.3 theorem (statement untouched; its *Needs* changed) | `s = 1, 2, ≥ 3` | Fourier route; Green–Tao route with 5.5 and now 6.1; 7.3 with 8.1–8.2: each input is a section here or a named supplier section | holds | none |

The rows of the previous review, of `85655ad`, stand for every statement not listed here.

- Source locators read at the text this round: 0; the change adds no locator, and no target of the seeded sample falls in a changed passage (8.4 is adjacent and unchanged).
- Library declarations opened at the pin: 0; the change names none.
- Cross-roadmap citations resolved: AlmostPeriodicityAndBohrSets 3.4, 5.4, 5.5, 6.1, 7.1, 7.2 at its open head; `relGowersNorm_freimanIso` at line 343 of the `Suggested.lean` of GowersUniformityNorms at its open head.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not yet in the merge order and is placed after its last supplier.
- Elaboration of `TauCetiRoadmap/GowersInverseTheorem/Suggested.lean` at the pins: passes, nine `sorry` warnings, all theorems. The file is unchanged since `85655ad`, so the comparison of elaborated types and the one-tactic probe of the earlier reviews stand.
- The change since `85655ad` is to `README.md` only (3 insertions, 3 deletions); nothing changed outside the roadmap folder.
- The description was read against this head: its supplier list already names AlmostPeriodicityAndBohrSets for Bohr sets, and the change adds no supplier, section or statement that it leaves unstated.
- Overlap check: read NilmanifoldsAndNilsequences, GowersUniformityNorms, NilsequenceEquidistribution; nothing shared. Regularity of Bohr sets is owned by AlmostPeriodicityAndBohrSets 6.1 and is cited, not restated, here.

Source independence: changed passages only; 2 passages compared (a *Needs* entry and a contract line), which are section numbers and a five-word gloss and share nothing with a source; largest share LSS, 55 of 74 locators in the earlier count, plus 11 of Green–Tao's `U^3` paper; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: 8.3 is the inverse theorem of Leng, Sah and Sawhney (2024), quantifying Green, Tao and Ziegler (2012); it is the input to Leng–Sah–Sawhney's bound for sets without `k`-term progressions (LSS, Theorem 1.3) and to counts of linear patterns in primes. Rests on the README's Downstream consumers and LSS §1.

## Not verifiable

- Green–Tao's `U^3` paper was not opened again this round: that its Theorem 2.7 (i) and Lemma 9.4 use regular Bohr sets is taken from the previous review's reading of arXiv:math/0503014v4, whose numbering was not compared with the printed version.
- Green–Tao–Ziegler, `U^4` paper, and Green–Tao, *Linear equations in primes*, §11: cited only as the sources cite them; not opened.
- Sanders 2012 (cited by the supplier for regularity): input to a supplier, not to a statement here; not opened.
- openai/math at `adc7f124` (Provenance): not read, so the Lean declarations were not compared with it.

Automatic checks set aside as false positives: the report that a code-font name of the README is not declared in the Lean file, for the Freiman-invariance theorem of GowersUniformityNorms, which the README lists among that supplier's names and which shares a prefix with a definition restated here; and the report that the roadmap is not in the merge order, which holds of every roadmap before its design is placed.

## Source issues

- none

## For the human reviewers

- **Licence.** The Provenance section of the README says the roadmap was extracted from a Lean development partly derived from openai/math (Apache-2.0, commit `adc7f124`); that repository was not read, so `Suggested.lean` was not compared with it.
- **Scope.** Layers 4–8 run parallel to LSS §§6–12 (two pairs of sections merged); the order is the one the proof's dependencies force. LSS is an arXiv preprint (v3, 2024); GTZ is Ann. of Math. 2012.
- **Not tested.** Green–Tao's `U^3` paper, on which 3.1 and the `s = 2` case of 8.3 rest, was read in its arXiv version (v4, 2023), not in the journal's numbering.
