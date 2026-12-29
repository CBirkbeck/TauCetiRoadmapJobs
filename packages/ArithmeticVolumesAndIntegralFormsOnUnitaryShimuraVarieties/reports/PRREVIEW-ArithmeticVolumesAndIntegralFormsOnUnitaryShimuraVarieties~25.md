# Review of ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (pull request #4629 at 5ec944d)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties/`
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `84083f4`, and a check of the pull request's title and description against this head. The one change makes the supplier contract for EllipticCohomology name §1.4 in place of Layer 1, which is the small correction the previous review asked for; §1.4 exists at this head and states the ring `ℤ[c₄, c₆, Δ]/(c₄³ − c₆² − 1728Δ)` that 8.19b uses, so the contract and the *Needs:* line of 8.19b now agree. The title and description say nothing this folder's change contradicts. There is no finding, no small correction and no format note: accepted, with one question for the author carried over; nothing is left for the human reviewers.

## Questions for the author

- 8.19b step (5) applies "modular forms of level one with coefficients in a ring" to analytic functions on `ℍ` whose `q`-expansions have coefficients in a subring `R ⊂ ℂ`. EllipticCohomology §1.4 states the algebraic ring; the passage from analytic forms with integral `q`-expansions to it is EllipticCohomology §1.6 ("Comparison with analytic modular forms"), which neither the *Needs:* line nor the contract names now. Is the integrality of `P_k` meant to come through §§1.4 and 1.6, or straight from the field case (ImaginaryQuadraticClassNumber §3.1) by the triangular argument `Δ^m j^k = q^{m−k}(1 + O(q))`? The second works (weight 12: `f = a + bq + …` gives `f = Δ(a·j + (b − 720a))`), but the route does not say which is meant, so the citation cannot be settled from the text. (Asked in the previous review; the route of 8.19b is unchanged.)

## Previous findings

- none: the previous report (of `84083f4`) had no finding. Its small correction C01 — repaired: "§1.4 (Deligne's computation of the ring of integral algebraic modular forms of level one, `ℤ[c₄, c₆, Δ]/(c₄³ − c₆² − 1728Δ)` with weights `4, 6, 12`). Used in 8.19b." The repair introduced no new problem. Its question stands, above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Contract "From TauCetiRoadmap.EllipticCohomology": §1.4 states the ring with weights 4, 6, 12 | weight 12 | §1.4 ring: monomials `c₄³, c₆², Δ`, one relation, rank 2; README `Δ·P(j)`, `deg P ≤ 1`, rank 2; `dim M₁₂ = 2` | agree | none |
| same, as used in 8.19b (`f = Δ^w P(j)`, weight `12w`) | weight 36 | `4a + 6b + 12c = 36`, `b ≤ 1` after `c₆² = c₄³ − 1728Δ`: `b = 1` impossible, `b = 0` gives `c = 0..3`: rank 4; `Δ³·ℤ[j]_{≤3}`: rank 4; `dim M₃₆ = 4` | agree | none |
| same, a weight the README does not use | weight 4 | §1.4: `c₄` only, rank 1, not of the form `Δ^w P(j)`; README restricts to weights `12w` | consistent | none |
| The parenthesis describes §1.4 and not the rest of Layer 1 | §§1.1–1.6 at this head | §1.4 "Integral algebraic modular forms": the ring, weights 4, 6, 12; §1.5 Tate curve, §1.6 analytic comparison: not described by the entry | §1.4 is the section meant | none |

The rows of the previous review for untouched statements stand as in the previous review, of `84083f4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.19b | EllipticCohomology §1.4 | yes, `### 1.4 Integral algebraic modular forms (E1.4)`, at this head | yes: `ℤ[c₄,c₆,Δ]/(c₄³−c₆²−1728Δ)`, weights 4, 6, 12, stated weight by weight | the pull request's own item, unchanged since `84083f4` |
| Exact supplier contracts (EllipticCohomology entry, for 8.19b) | EllipticCohomology §1.4 | yes, same heading | yes, as above | the line changed since `84083f4`; now agrees with the *Needs:* of 8.19b |

- Change read: 1 line removed and 1 added in the README (the EllipticCohomology contract entry); against the merge base the pull request changes two lines of this folder, both the same narrowing of "Layer 1" to "§1.4"; no heading, layer, statement or Lean declaration removed, added or renumbered; the family's index files are unchanged.
- Seeded sample: of its fifteen targets only 8.19b cites the changed entry; its Damerell locator (§2, Theorem 1, printed page 290) was read again in the cached text (Damerell1970 lines 99–118) and holds. The other fourteen are untouched and unaffected.
- Supplier section opened: EllipticCohomology §1.4 at this head; EllipticCohomology is on `main`, and its numbered sections of Layer 1 are this pull request's own sectioning.
- Automatic checks: all passed. Dependency check: `depcheck: 170 roadmaps, 1195 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged): the only message is the `sorry` warning at line 68; the two declarations and their binders are as in the previous review.
- Outside the folder and the pull request's other roadmap folders, the pull request changes only its own fingerprint-change record.
- Title and description against this head: "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" matches the change (107 files: 91, 15 and 1). For this folder the paragraph **Citations.** applies ("only citations change"), and that is what its two changed lines are; the rule "Citations elsewhere of a single section's title or object name that section" now holds for both of them. This folder is not among the layers divided, the gaps closed or the changes of statement, correctly. The shared-folder list names the other open pull request that changes this folder, with the order rule.
- Filed text: none found.

Overlap check: read HeightsForLogSingularMetrics, GluedTargetAndDivisionInequality and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties (on `main`); the change adds no object, and none of the three states the ring of integral modular forms; nothing shared. The other open pull request that changes this family does not conflict with this one inside this folder, and the description gives the rule for their order.

Source independence: changed passages only; 1 passage (the contract entry) compared with 2 texts (EllipticCohomology §1.4, Damerell 1970 §2), none shared beyond the presentation of the ring, which the mathematics forces; largest share [FormalProof]; arrangement not compared, the change adds, removes or reorders no layer.

Research link: 8.5 is the Chowla–Selberg formula (Chowla–Selberg 1967) read as a Faltings height; 8.14–8.19 bring Bost's slope method and arithmetic Hilbert–Samuel to unitary Shimura varieties; 8.19b–8.19d rest on Damerell's algebraicity of CM `L`-values (1970). Rests on the README's References.

Scope: mainstream mathematics — the change adds no section, target or source (a citation narrowed, the repair asked for), so it passes without more; headline 8.5 is Chowla–Selberg, J. reine angew. Math. 227 (1967), and 8.19b rests on Damerell, Acta Arith. 17 (1970), venues read in the cached copies.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: no fingerprint report could be made, because the head conflicts with the branch it merges into and there is no merge to check; the kinds were not guessed.

## Source issues

- none

## For the human reviewers

- none
