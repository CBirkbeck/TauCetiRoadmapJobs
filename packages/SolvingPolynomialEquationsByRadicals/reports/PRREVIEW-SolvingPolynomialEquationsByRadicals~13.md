# Review of SolvingPolynomialEquationsByRadicals (pull request #7032 at f094abb)
**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `a4e313f`. Accepted: no finding. The change refines citations of Escofier only (page ranges, an exercise cited for the conjugate `α² − 2` in the Check of 2.2, and the qualifier "over `ℚ`" on §12.5.4 in 5.2 and 5.3 and in two docstrings); no statement, target or Lean signature changes, and the mathematics the changed Check asserts was recomputed. One small correction, on the description, which does not mention these citation changes; no format note. Escofier's text could not be read, so the new locators themselves are not verified; nothing new is left for a human to decide.

## C01 — The description does not say that the citations of Escofier in the layers that stay were changed

The description lists what changes in this folder as the removal of Layer 6 "together with what belongs only to it". A reader who compares the folder with main now also finds changes in Layers 2 and 5 and in the references: the Check of 2.2 on `X³ − 3X + 1` cites Escofier, Exercise 7.3(2), p. 114, with its solution, pp. 116–117 (README line 243), the fixed-field item of 5.2 and the Abel–Ruffini item of 5.3 mark Escofier, §12.5.4 as "over `ℚ`" (lines 535 and 589), and two docstrings of `Suggested.lean` follow. One sentence in the description would cover it, for example: "In the layers that stay, the citations of Escofier gain page ranges, the exercise that computes the conjugate in the Check of 2.2, and the qualifier 'over `ℚ`' on §12.5.4; no statement changes."

## Previous findings

- none: the previous review, of `a4e313f`, had no finding, no small correction and no format note open (its C01 of the review before was repaired there and stays repaired: the contract entry for Multiquadratic and the Scope clause at `n = 2` are unchanged).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Check of 2.2: for a root `α` of `X³ − 3X + 1`, `α² − 2` is a conjugate | substitute `α² − 2`, reduce by `α³ = 3α − 1` | `α⁶ − 6α⁴ + 9α² − 1` with `α⁶ = 9α² − 6α + 1`, `α⁴ = 3α² − α`: sum `0`; `α = 2cos(2π/9)` gives `2cos(4π/9)` | true | none |
| Check of 2.2: the resolvent `(ω, α)` is nonzero with cube in `ℚ(ω)` | `s₁ = 0`, `s₂ = −3` | `(ω, α)(ω², α) = s₁² − 3s₂ = 9 ≠ 0`; `σ(r) = ω⁻¹r` so `σ(r³) = r³` | true | none |
| 5.2 fixed field, 5.3 Abel–Ruffini: scope qualifiers of the citations against the statements "over every field" | qualifier per source, lines 535, 585, 589 | Stewart "in characteristic `0`", Escofier "over `ℚ`", statement "over every field" stated separately; line 585 already read "over `ℚ`" at the merge base | consistent; no statement narrowed | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `a4e313f`.

- Changed passages: 5 (README lines 242–244, 535, 589, 1167–1169; docstrings at `Suggested.lean` lines 665–666 and 736–737). No section, target, source or Lean statement is added, removed or restated; no changed passage cites another roadmap, so there is no supplier-citation table.
- References entry against the body: every Escofier locator of the body (§10.5, §10.6, §10.7, §10.8, §12.5.4, Exercise 7.3(2) with its solution) is in the entry, and the entry lists nothing the body does not cite.
- Elaboration: `Suggested.lean` elaborates at the pins, 13 warnings, all `declaration uses sorry`, no error; only two docstrings changed since `a4e313f`.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Outside the folder the pull request changes only its own folder RulerAndCompassConstructions; this head merges cleanly with main.
- The pull request's text against the head: each sentence about this folder agrees with the head (Layer 6 and what belongs to it removed, layers 1–5 and 7, nine declarations and six imports gone, the Multiquadratic contract kept); one omission, C01.
- Seeded sample: 2.2, 5.2 and 5.3 fall in changed passages; their changed locators are all into Escofier, which could not be read (below).
- Overlap check: read PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII, NumberFieldArithmetic, Multiquadratic and RulerAndCompassConstructions as in the previous review; the change touches no ownership; nothing shared. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 5 passages compared with 0 sources (each is a locator, a page range or a three-word qualifier, and Escofier could not be read), none shared; no layer added, removed or reordered since `a4e313f`, so the arrangement was not compared again (largest share Escofier, about 16 of 61 body locators; its table of contents was not read).

Research link: Layer 7 is Frobenius's density theorem for factorization patterns (Stevenhagen and Lenstra, 1996, §3), the polynomial form of the Chebotarev density theorem of the Chebotarev roadmap; Layers 3 and 5 are Kummer theory and the Abel–Ruffini theorem of classical Galois theory. Rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The remaining headlines rest on Stewart, Galois Theory (CRC Press, 2015), Lang, Algebra (Springer GTM 211, 2002), Escofier, Galois Theory (Springer GTM 204, 2001) and Stevenhagen–Lenstra (Math. Intelligencer 18, 1996); venues from standard bibliographic records, not re-read.

## Not verifiable

- Escofier, *Galois Theory* (Springer, 2001): no legal open copy (the DOI resolves only to the publisher's paywalled page). Not verified against the text: Exercise 7.3(2), p. 114, and its solution, pp. 116–117; the range pp. 184–186 of §10.7; that §12.5.4, p. 211, is stated over `ℚ`.
- The rest of the seeded sample (1.1, 1.2, 2.1, 3.1–3.3, 4.1, 4.2, 5.1, 5.4, 7.1, 7.2): the change touches none of these sections, and their locators were not re-read.

## Source issues

- none

## For the human reviewers

- The decision that Layer 6 leaves this roadmap for RulerAndCompassConstructions (6.1 is 1.1, 6.2 is 1.2, 6.3 is 2.1, 6.4 is 2.2) was applied: the head removes what it names and nothing beyond it.
- The description announces a second pull request that moves the remaining layers and removes this roadmap; PolynomialsOverFiniteFields cites 7.2 of this roadmap.
- Not tested: Escofier, the source with the largest share of locators, and its table of contents could not be read, so wording and arrangement were checked against it only through the README's locators.
