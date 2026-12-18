# Review of SolvingPolynomialEquationsByRadicals (pull request #7032 at f094abb)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `f094abb`: the folder is unchanged, and this round read the pull request's title and description as they stand now against the head. Accepted: no finding, no small correction and no format note. The one small correction of the previous review (the description did not mention the changed citations of Escofier) is repaired: the description now states them, and every sentence it makes about this folder agrees with the head. Escofier's text still could not be read; nothing new is left for a human to decide.

## Previous findings

- none: the previous review, of `f094abb`, had no finding. Its small correction C01 is repaired: the description now says "In the layers that stay, only citations of Escofier change, not statements", and lists the Check of 2.2, 5.2, 5.3 and the two docstrings.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Scope clause the description cites: the Checks of 3.2 and 3.3 at `n = 2` agree with Layer 0 of Multiquadratic | `F = ℚ`, `B = ⟨2, 3⟩·ℚ^{×2}`, `μ₂ ⊂ ℚ` | `2, 3, 6` nonsquares, so `[B : ℚ^{×2}] = 4`; degree of `ℚ(√2, √3)` is `4`; `Hom((ℤ/2)², μ₂) ≅ V₄` | true | none |
| Description: "the roadmap goes from Layer 5 to Layer 7 and the id 6 is not reused" | layer headings at the head | Layers 1, 2, 3, 4, 5, 7; no heading or label opens with `6.`; sections of the other layers keep their numbers | true | none |
| Description: nine declarations and six imports leave `Suggested.lean` | the file's change against main | 2 definitions and 7 theorems removed, 0 added, 0 restated; 6 Mathlib import lines removed; 13 sorried theorems remain | true | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `f094abb`.

- Changed passages: 0. No section, target, source or Lean statement is added, removed or restated, and no changed passage cites another roadmap, so there is no supplier-citation table.
- The pull request's text against the head, sentence by sentence for this folder: Layer 6 and what belongs only to it removed (no mention of constructibility, of `TauCeti.Multiquadratic.sqrtTower` or of 6.1–6.4 remains in the README or the Lean file); the first sentence of the Multiquadratic scope bullet kept with the clause on 3.2 and 3.3 at `n = 2` (README lines 895–898); the contract from Multiquadratic kept, "named in *Scope*; not used" (line 1107); the Escofier citations as described (README lines 242–244, 535, 589, 1167; docstrings at `Suggested.lean` lines 666 and 736); line 589 keeps "in characteristic `0`" with Stewart's Theorem 18.16. The title names the roadmap the pull request adds; the description states the revision of this one. No summary block opens the description.
- "No other roadmap cites 6.1–6.4": on main one roadmap cites this one, PolynomialsOverFiniteFields (README line 763), and it cites 7.2, which the head keeps; the open heads show no citation of a dropped id.
- Elaboration: `Suggested.lean` elaborates at the pins with 13 warnings, all `declaration uses sorry`, and no error; the targeted build adds only the notices about imports of Mathlib modules, as the description says.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Outside the folder the pull request changes only its own folder RulerAndCompassConstructions (three files); the head merges cleanly with main.
- Seeded sample: no sampled section falls in a changed passage (there is none); the locators were not re-read.
- Overlap check: read PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII, NumberFieldArithmetic, Multiquadratic and RulerAndCompassConstructions as in the previous review; nothing changed in the folder; nothing shared. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change), none shared; no layer added, removed or reordered since `f094abb`, so the arrangement was not compared again (largest share Escofier, about 16 of 61 body locators; its table of contents was not read).

Research link: Layer 7 is Frobenius's density theorem for factorization patterns (Stevenhagen and Lenstra, 1996, §3), the polynomial form of the Chebotarev density theorem of the Chebotarev roadmap; Layers 3 and 5 are Kummer theory and the Abel–Ruffini theorem of classical Galois theory. Rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The remaining headlines rest on Stewart, Galois Theory (CRC Press, 2015), Lang, Algebra (Springer GTM 211, 2002), Escofier, Galois Theory (Springer GTM 204, 2001) and Stevenhagen–Lenstra (Math. Intelligencer 18, 1996); venues from standard bibliographic records, not re-read.

## Not verifiable

- Escofier, *Galois Theory* (Springer, 2001): no legal open copy (the DOI resolves only to the publisher's paywalled page). Not verified against the text: Exercise 7.3(2), p. 114, and its solution, pp. 116–117; the range pp. 184–186 of §10.7; that §12.5.4, p. 211, is stated over `ℚ`.
- The seeded sample (1.1, 1.2, 2.1, 2.2, 3.1–3.3, 4.1, 4.2, 5.1–5.4, 7.1, 7.2): the folder is unchanged since the previous review, and the locators were not re-read.
- The description's sentences about RulerAndCompassConstructions (its corrections to 1.1–2.2) belong to that folder's own review and were not checked here beyond the count of nine declarations and the topic `math.NT`.

## Source issues

- none

## For the human reviewers

- The decision that Layer 6 leaves this roadmap for RulerAndCompassConstructions (6.1 is 1.1, 6.2 is 1.2, 6.3 is 2.1, 6.4 is 2.2) was applied: the head removes what it names and nothing beyond it.
- The description announces a second pull request that moves the remaining layers and removes this roadmap; PolynomialsOverFiniteFields cites 7.2 of this roadmap.
- Not tested: Escofier, the source with the largest share of locators, and its table of contents could not be read, so wording and arrangement were checked against it only through the README's locators.
