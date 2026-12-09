# Review of AbelianSurfacesModularity (pull request #4856 at 34bb553)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 2 changed lines since `6efc72c`. I checked the one sentence added to the contract for the forward singular spin transfer, the sections it cites, the passages that consume the contract (§0.3, and through it §§6.2–6.6), the sampled targets in that text (§§6.3 and 6.6), the supplier order, the build and the pull request's text. One finding: the part of the contract that the new sentence says is still missing follows from ModularityAndLanglandsExtensions §3.28, which that same sentence cites, together with two suppliers this roadmap already uses. It is also addressed to EndoscopicTransferAndUnitaryTraceComparison, which stands upstream of §3.28 and so cannot use it. There is one small correction (the Needs lines and route text that describe the contract are now out of date) and one format note on untouched text. Nothing new is left for a human to decide.

## R01 (P2) — What the narrowed contract still asks EndoscopicTransferAndUnitaryTraceComparison to supply already follows from ModularityAndLanglandsExtensions §3.28, which the same sentence cites

The new sentence in the contract for `gap:forward-singular-spin-transfer` (supplier contracts, the EndoscopicTransferAndUnitaryTraceComparison subsection, line 1176) ends: "this contract is for the rest: the exclusion of nongeneral types for a weight-two representation whose attached Galois representation is absolutely irreducible". As a result the gap stays declared and is announced to a supplier that cannot provide it without planning a later roadmap's classification a second time. Meanwhile §0.3 can already be proved from what this roadmap consumes.

How I know: ModularityAndLanglandsExtensions §3.28 (on main, unchanged by this pull request) gives a reducible compatible system for every discrete `GSp₄` representation that is not of general type, over a totally real field, with infinitesimal character that of `φ_(2;k_v−1,l_v−2)`, `k_v ≡ l_v` mod 2 and `k_v ≥ l_v ≥ 2`. That system matches `rec_GT,p(π_v ⊗ |ν|^(−3/2))` after semisimplification at almost all places (BCGP21 Lemma 2.9.1, p. 38). Weight two is `k_v = l_v = 2`, which meets all three conditions; its Hodge–Tate multiset `{0, l−2, k−1, k+l−3} = {0,0,1,1}` is that of H¹. GSp4NonregularModularityLifting §2.5 gives the attached `ρ_π`, semisimple and with the same semisimplified local match away from p, for every ordinary cuspidal weight-two π (it does not presuppose general type). ArithmeticGaloisRepresentations §5.3 (Recognition) then gives `ρ_π ≅ (that system)^ss`, which is reducible. So an absolutely irreducible `ρ_π` forces general type, and §§3.9 and 3.26 give the cuspidal transfer with every-place parameters. This is the one-line step BCGP21 itself takes (p. 247: since `ρ_(π′,p)` is irreducible, π′ is of general type), and the one BCGP25 §1.8.22 (p. 15) relies on. EndoscopicTransferAndUnitaryTraceComparison cannot be the supplier of this step. It precedes ModularityAndLanglandsExtensions in the merge order, and §3.28 needs §3.26, which needs EndoscopicTransferAndUnitaryTraceComparison §11.1. Moreover §3.26 names "the nongeneral-type extensions, six-type assembly" as its own targets.

The smallest repair is to close this gap the way the pull request closes the other 53:
- in §0.3's route (line 92), replace "the forward singular spin-transfer contract" with the deduction above;
- add ModularityAndLanglandsExtensions §§3.9 and 3.28 and ArithmeticGaloisRepresentations §5.3 to its Needs line;
- remove the contract paragraph and its gap.

If the author holds that something really is still missing (for example a normalisation between the §3.28 system and the §2.5 attachment), the alternative is to name that precise statement in place of "the exclusion of nongeneral types", together with a supplier that can own it.

## C01 — The passages that describe this contract still treat it as a forward-transfer extension and omit the sections the new sentence relies on

A reader following §0.3 cannot see from its Needs line where the six types and the reducibility come from:
- §0.3's route (line 92) names "the forward singular spin-transfer contract", and its Needs line (line 102) lists ModularityAndLanglandsExtensions §3.26 but not §§3.9 or 3.28.
- The ModularityAndLanglandsExtensions supplier subsection (line 1186) mentions §3.26 alone.
- The EndoscopicTransferAndUnitaryTraceComparison subsection (line 1174) still says "The forward singular-weight extension below retains the same local parameters and classification premises".

After the change, the contract says that ModularityAndLanglandsExtensions supplies the forward transfer, so it is no longer an extension of that transfer. The fix is to list §§3.9 and 3.28 in §0.3's Needs and in the ModularityAndLanglandsExtensions contract, and to reword line 1174 to refer to the remaining contract. If R01 is repaired by closing the gap, this correction is absorbed into that repair.

## N01 — Untouched text: README, source parentheses throughout and the Mathlib contract, line-number locators

88 lines cite a source by a line of a text extraction (for example "BCGP25 Theorem A, §1.1, pp. 2–3, line 100"), which a reader holding the arXiv version cannot resolve. The Mathlib contract (lines 1064 and 1066) gives library line numbers, four of them one line early at the pin (`Matrix.J` 59, `Matrix.symplecticGroup` 102, `alternatingGroup` 73, `card_alternatingGroup` 137). Dropping the line numbers, and keeping the theorem, page, declaration and file, fixes both.

## Previous findings

- The previous review (of an earlier pull request, accepted) raised no finding.
- Its C01, two dangling references, is repaired on main and at this head. The first now reads "§2.5 above extends it to any field of characteristic two" (line 1166). The second reads "along the solvable totally real extension E⁺/F⁺ and the CM extension E/E⁺ of §3.1 above" (line 1146).
- Its N01, Mathlib line numbers, is not repaired: "(lines 58 and 101)", "(line 72)" and "(line 136)" are unchanged. It lies in untouched text and is carried into N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| New clause: §3.9 states the six types | §3.9 list | families (a)–(f); `S_ψ` = 1, C₂, 1, C₂, C₂, 1; general type ⇔ (a) | true | none |
| New clause: §3.26 gives general-type transfer, every-place parameters | weight (2,2) against regular weight | "every discrete π", no weight bound; `rec_GT` match at every finite place; Π, χ unitary (§3.9) | true; covers weight two | none |
| New clause: §3.28 reducible system for `k_v ≥ l_v ≥ 2` | (k,l) = (2,2), (3,3), (3,2) | (2,2): parity holds, HT {0,0,1,1}; (3,3): {0,1,2,3}; (3,2): parity fails, excluded | true; applies at weight two | none |
| Remaining contract "the exclusion" | Yoshida π from distinct weight-two f₁, f₂; ρ_π absolutely irreducible | §3.28: system of dims 2+2; §2.5 and §5.3: `ρ_π ≅ system^ss`, reducible; contradiction | already follows from the cited suppliers | R01 |
| Exclusion supplied by EndoscopicTransferAndUnitaryTraceComparison | merge order and Needs chain | positions 161 and 270; §3.28 → §3.26 → ET §11.1 | ET cannot use §3.28 | R01 |
| §0.3 "π is of general type; Π its transfer" | E₁×E₂; absolutely irreducible ρ_(A,p) | E₁×E₂: hypothesis fails, r = 2 witness; irreducible: general type by row 4; twist exponent (1−4)/2 = −3/2 | true by the derived route | C01 |
| §6.3 against BCGP25 Theorem A (sample) | hypotheses (1)–(3), conclusion | surjective onto GSp₄(𝔽₃); Frob₂ polynomial ≠ (x²±x+2)² ⇔ class ∉ {4C,12C}; no repeated root at 3; pp. 2–3; §9.5 p. 206 | matches | none |
| §6.6 against BCGP25 Theorem 9.5.5 (sample) | hypotheses (1)–(4) | 15 subgroups and End = ℤ; unramified at 2; ordinary, distinguished at 3; bad at 2; pp. 208–209; Remark 9.5.6 p. 209 | matches | none |

The rows for statements the change does not touch stand as in the earlier reviews.

- Downstream use: §0.3 general type and transfer, 5 clauses: weight-two cuspidal π, semisimple ρ_π with local match → GSp4NonregularModularityLifting §2.5; nongeneral ⇒ reducible → ModularityAndLanglandsExtensions §3.28; recognition → ArithmeticGaloisRepresentations §5.3; transfer with every-place parameters → ModularityAndLanglandsExtensions §§3.9, 3.26 (ET §11.1); twist to the algebraic normalisation → this roadmap.
- Source locators checked against the text: 9. BCGP25 Theorem A (line 100), §9.5 opening (line 9559), Theorem 9.5.5 (line 9671), Remark 9.5.6 (line 9700), Theorem 1.8.17 (line 641), §1.8.22 (lines 704–727). BCGP21 Lemma 2.9.1 (line 1909, p. 38), proof of Corollary 7.9.6 (line 10629), p. 247 (line 11864).
- Cross-roadmap citations resolved: ModularityAndLanglandsExtensions §§3.9, 3.26 and 3.28 on main (identical at this head); EndoscopicTransferAndUnitaryTraceComparison §§11.0h and 11.1 at this head; GSp4NonregularModularityLifting §§2.5–2.6; ArithmeticGaloisRepresentations §5.3; merge-order positions of all four.
- Library declarations opened at the pin: 4 in Mathlib (`Matrix.J`, `Matrix.symplecticGroup`, `alternatingGroup`, `card_alternatingGroup`).
- Supplier order: `depcheck: 48 roadmaps, 207 edges, 0 problem(s)`; no UPWARD or CYCLE line. No supplier is added or dropped by the change.
- Automatic checks: every check passed; the only note is the bare `import Mathlib`, which is form and not raised.
- Elaboration of `Suggested.lean`: exit 0, no output; unchanged by the pull request; no declarations, so no signature comparison and no one-tactic probe applies. Its module docstring still names each headline as not statable.
- Record and scope of the change: no layer or heading removed, retitled or added; no file outside the 37 roadmap folders the pull request owns. Two other open pull requests that edit this README touch other lines and merge here without conflict. The title and description name this gap among those that stay declared, which matches the head.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty), and for the change ModularityAndLanglandsExtensions §§3.9, 3.26 and 3.28 and EndoscopicTransferAndUnitaryTraceComparison §11.1. One object is shared: the exclusion of nongeneral types at weights `k_v ≥ l_v ≥ 2`. ModularityAndLanglandsExtensions §§3.26 and 3.28 own it, but the contract hands it to EndoscopicTransferAndUnitaryTraceComparison (R01). Nothing else is shared.

Source independence: changed passages only. One passage (the added sentence) was compared with 2 sources (BCGP21 Lemma 2.9.1, BCGP25 §1.8.22) and with the wording of the cited supplier sections; nothing shared beyond standard names. Largest share: BCGP25, 171 of 200 source-key mentions. The diff adds, removes or reorders no layer, so the contents were not compared again (previous result: independent).

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9. The roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text. None lies in a changed or affected passage.

## Source issues

- **Misprint** in BCGP25 at §1.8.22, p. 15: the source says the Galois representations of a non-general-type π are reducible for regular algebraic π; it should be for weights `k_v ≥ l_v ≥ 2`, which the cited BCGP21 Lemma 2.9.1 covers and the paper's weight-two use needs; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with 171 of 200 source-key mentions, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.
