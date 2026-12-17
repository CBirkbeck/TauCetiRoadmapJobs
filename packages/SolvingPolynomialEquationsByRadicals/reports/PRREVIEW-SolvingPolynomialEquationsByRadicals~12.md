# Review of SolvingPolynomialEquationsByRadicals (pull request #7032 at a4e313f)
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `e4f3eac`, and a check of the pull request's title and description against this head. Accepted: no finding. The one small correction of the previous review is repaired: the supplier contracts again have their entry for Multiquadratic, and the Scope sentence says why it stays (the Checks of 3.2 and 3.3 at `n = 2` agree with Layer 0 of Multiquadratic), which is true. The description agrees with the head. No small correction, no format note; nothing new is left for a human to decide.

## Previous findings

- C01 — repaired: "### From [Multiquadratic] — Layer 0: multiquadratic fields with radicands in the base field, named in *Scope*; not used." (line 1104), and the Scope clause on the Checks of 3.2 and 3.3 at `n = 2` (lines 895–897).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Scope clause added: the Checks of 3.2 and 3.3 at `n = 2` (`ℚ(√2, √3)`, degree `4`, group `V₄`) agree with Multiquadratic Layer 0 | `d = (2, 3)` over `ℚ`; dependent `d = (2, 8)` | 2, 3, 6 non-squares ⇒ independent, Layer 0 degree `2² = 4`, group `(ℤ/2)² = V₄`; 3.2 Check: `[B : ℚ^{×2}] = 4`; 3.3 Check: `V₄`; `8 = 2·2²` ⇒ index 2, degree 2 on both sides | agree | none |
| Contract entry "Layer 0 … named in *Scope*; not used" | every mention of Multiquadratic in the README | Scope bullet, the contract entry and the link only; no *Needs:* line and no Lean import names it | true | none |

The rows of the previous review for untouched statements stand as in the previous review, of `e4f3eac`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope, **Not owned here** (Multiquadratic bullet) and `### From [Multiquadratic]` | Multiquadratic, Layer 0 | yes, `### Layer 0: the multiquadratic field` of the completed roadmap `Completed/Multiquadratic/README.md` | yes: degree `2ⁿ` under square-class independence, Galois group `(ℤ/2)ⁿ` | a boundary; nothing consumed |

- Changed passages: 2 (the Scope bullet, the contract entry); the entry is word for word the one of the README at the merge base. No section, target, source or Lean statement changes.
- Cross-roadmap citations resolved: 1 (Multiquadratic Layer 0, lines 84–94 of its README: degree and Galois group).
- Elaboration: `Suggested.lean` elaborates at the pins, 13 warnings, all `declaration uses sorry`, no error; the file did not change since `e4f3eac`.
- Dependency check: `depcheck: 39 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Nothing changes outside the folder except the pull request's own folder RulerAndCompassConstructions.
- The pull request's text against the head, sentence by sentence for this folder: Layer 6 removed with its convention, ownership clause, contract entries, provenance and locators (no `6.1`–`6.4` and no constructibility passage left; the only `6.1` is PolynomialsOverFiniteFields 6.1); the Multiquadratic bullet keeps its first sentence without the `sqrtTower` parenthesis and gains the `n = 2` clause; the contract from Multiquadratic stays; nine declarations and six imports gone (25 imports left, none of a constructibility module); layers run 1–5, 7. Each agrees with the head. The description says that the pull request adds one roadmap and revises this one.
- The seeded sample falls in no changed passage.
- Overlap check: read PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII, NumberFieldArithmetic, Multiquadratic and RulerAndCompassConstructions; the owners are as in the previous review (multiquadratic fields: Multiquadratic; ruler-and-compass constructibility: RulerAndCompassConstructions); nothing shared. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 2 passages compared with 0 sources (neither cites a source; one restores the entry of the README on main, the other is a clause on the roadmap's own Checks), none shared; no layer added, removed or reordered since `e4f3eac`, so the arrangement was not compared again (largest share Escofier, about 15 of 60 body locators, as before; its table of contents was not read).

Research link: Layer 7 is Frobenius's density theorem for factorization patterns (Stevenhagen and Lenstra, 1996, §3), the polynomial form of the Chebotarev density theorem of the Chebotarev roadmap; Layers 3 and 5 are Kummer theory and the Abel–Ruffini theorem of classical Galois theory. Rests on the README's Summary and References.

Scope: mainstream mathematics — the change adds no section, target or source. The remaining headlines rest on Stewart, Galois Theory (CRC Press, 2015), Lang, Algebra (Springer GTM 211, 2002), Escofier, Galois Theory (Springer GTM 204, 2001) and Stevenhagen–Lenstra (Math. Intelligencer 18, 1996); venues from standard bibliographic records, not re-read.

## Not verifiable

- The seeded sample (1.1–5.4, 7.1, 7.2): the change touches none of these sections, and their locators in Stewart, Escofier and Lang, books with no open copy, were not re-read.
- Escofier's table of contents was not read.

## Source issues

- none

## For the human reviewers

- The decision that Layer 6 leaves this roadmap for RulerAndCompassConstructions (6.1 is 1.1, 6.2 is 1.2, 6.3 is 2.1, 6.4 is 2.2) was applied: the head removes what it names and nothing beyond it.
- The description announces a second pull request that moves the remaining layers and removes this roadmap; PolynomialsOverFiniteFields (README line 763) cites 7.2 of this roadmap.
- Not tested: Escofier, the source with the largest share of locators, and its table of contents could not be read, so wording and arrangement were checked against it only through the README's locators.
