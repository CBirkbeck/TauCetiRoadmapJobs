# Review of ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 20 lines changed since 61d121e: every one replaces the citation ZerosOfLFunctions §9.1 by §9.5, which is where the equivalence for primitive Dirichlet characters stands at this head now that Layer 9 of ZerosOfLFunctions opens with four other numbered sections; §9.5 states what 0.1 uses, and `Suggested.lean` elaborates with its statements untouched. There are no findings and no small corrections, and two format notes, both carried over. The same two facts as before are left for the human reviewers (the unrefereed formal proof behind every target, and its licence).

## N01 — Code font for three predicates that no Lean file declares

Carried over. The record form and the ray-class form of the predicate of RiemannHypothesisStatementsAndConsequences are written in code font here: `d.GeneralizedRiemannHypothesis` and `riemannZetaData.GeneralizedRiemannHypothesis` (Conventions, line 115; 0.1, lines 249 and 252; supplier contracts, line 2034) and `φ̃.character.GeneralizedRiemannHypothesis` (0.3, lines 310 and 331). That roadmap's `Suggested.lean` declares only `DirichletCharacter.GeneralizedRiemannHypothesis`. Italics in these places would match the README's own convention for proposed names.

## N02 — Two sentences still quote ExplicitPrimeCounting's placeholder for the zero count of `ζ`

Carried over. Conventions, line 175 ("the zero count that ExplicitPrimeCounting's routes take from `gap:explicit-zero-count-error`") and 2.8, line 1243, quote a placeholder token of another roadmap. Both sentences are true and both name ExplicitZetaBounds §5.2 as what gives the bound, but a reader who meets a `gap:` token here takes it for something this roadmap leaves open. "the zero count of ExplicitPrimeCounting's routes (ExplicitZetaBounds §5.2)" at line 175 and "(ExplicitPrimeCounting §2.5 takes it from ExplicitZetaBounds §5.2)" at line 1243 would say the same without it.

## Previous findings

- none: the previous review (at 61d121e) raised no finding. Its format notes N01 and N02 are not taken up and are repeated above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 0.1, route "ZerosOfLFunctions §9.5, from its (iii) to its (i)" | §9.5 at this head; `q = 1`; `χ₋₄` | (iii) is order of `L(·, χ) ≤ 0` on `Re s > 1/2`, which is §5.1's predicate; (i) is the divisor condition on `Λ_χ`; at `q = 1` (iii) allows the pole, order `−1` | holds |
| §9.5 Check on `χ₋₄` (the object 0.1 relies on) | `s = 0`, parity `1` | `Gammaℝ(1) = π^(−1/2) Γ(1/2) = 1`, `L(0, χ₋₄) = 1/2`, so `Λ_χ(0) = 1/2 ≠ 0` | holds |
| §9.5 negative control, principal character mod 2 | `s = 2πi/log 2` | `1 − 2^(−s) = 1 − e^(−2πi) = 0` on `Re s = 0`, `Gammaℝ(s)` finite nonzero there: (i) fails, so primitivity is needed, as 0.1 assumes | holds |
| `Suggested.lean`, docstring line 41 and all statements | elaboration at the pins | 13 `sorry` warnings, nothing else; only the section number in the module docstring changed | holds |

The rows for the untouched statements stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 (heading, Origin, route, Needs) | ZerosOfLFunctions §9.5 | yes, "9.5 Primitive Dirichlet characters: the completed and the uncompleted hypothesis", last unit of its Layer 9 at this head | yes: for primitive `χ` mod `q ≥ 1`, (i) ⇔ (ii) ⇔ (iii), with (i) read on the divisor of `Λ_χ`, equal to that of the record's completed function | added by this pull request; on main Layer 9 ends at §9.4. §9.1 is now "Certificates of zeros in rectangles", so the old number would have been wrong |
| 0.1 (route, Needs) | ZerosOfLFunctions §6.4a | yes | yes: the record's completed function is `q^(s/2) · χ.completedLFunction s` | — |
| 0.1 (route, Needs) | GeneralizedRiemannHypothesisFromWindowBounds §§5.1, 5.2 | yes, both headings at this head | yes (text of both sections unchanged since the previous review apart from the same renumbered citation) | — |
| 0.1 (route, Needs) | RiemannHypothesisStatementsAndConsequences §9.3 | yes, "The generalized Riemann hypothesis of a record, and `ζ`" | yes: the record predicate, its divisor form and the `ζ` bridge; it now cites §9.5 itself | — |
| 0.1 (Needs) | LFunctions Layer 4 | yes | yes (unchanged) | — |
| Layer 0 Dependencies; Scope and ownership (two items); supplier contracts, ZerosOfLFunctions | ZerosOfLFunctions §9.5 | yes | yes | follow 0.1 |

- Cross-roadmap citations resolved for the changed passages: 6 rows above. No citation of ZerosOfLFunctions §9.1 remains in the README or the Lean file; the remaining "§9.5" tokens at lines 1368 and 1876 cite RiemannHypothesisStatementsAndConsequences §9.5, untouched.
- Source locators checked against the text: 0 this round; the change adds no locator.
- Library declarations opened at the pins: none new.
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else; no declaration changed, so the elaborated types are those compared in the previous review.
- Automatic checks: all pass but one report, set aside below (and N02). The dependency check gives `depcheck: 36 roadmaps, 157 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Every file changed against the base lies in a roadmap folder named as this pull request's own.
- The pull request's text: the description's quoted heading of 0.1 already reads "ZerosOfLFunctions §9.5"; part 3 (the old → new numbers, the four unchanged statements, the four definitions) holds at this head. Nothing in it is contradicted by the change.
- Seeded sample: none of the fifteen targets falls in the changed passages (0.1 is not among them); they stand as checked before.

Overlap check: read GeneralizedRiemannHypothesisFromWindowBounds (head), ExplicitPrimeCounting and ExplicitZetaBounds (main), ZerosOfLFunctions (main and head); nothing shared beyond what the previous reviews recorded: the equivalence of §9.5 is owned by ZerosOfLFunctions and applied in 0.1, the main theorems by GeneralizedRiemannHypothesisFromWindowBounds §§5.1–5.3. No other open pull request changes this folder, and none drops an id it cites.

Source independence: changed passages only: 9 changed passages compared with 0 sources, each change being one section number of a supplier and carrying no wording of a source; largest share johnston-yang-2023, 5 of about 66 reference locators, as in the previous review; contents not compared again, the change adding, removing and reordering no layer.

Research link: The targets are the unconditional forms of published conditional theorems, among them von Koch (1901), Littlewood (1928), Weil (1952), Schoenfeld (1976), Bach–Sorenson (1996), Li (1997), Dudek (2015), Carneiro–Milinovich–Soundararajan (2019), Grenié–Molteni (2019) and Garcia–Grenié–Lee–Molteni (2026); the hypothesis comes from GeneralizedRiemannHypothesisFromWindowBounds §§5.1–5.3. Rests on the README and the six sources read in an earlier review.

## Not verifiable

- Davenport (2000), chapters 9 and 12, behind 0.1 and ZerosOfLFunctions §9.5, was not opened this round: only the supplier's section number changed.
- The items the earlier reviews listed (the further ordinates of *ZetaZeroReciprocalLowRange*, the numerical tests of 2.4, 2.9 and 3.3, the unopened books and Littlewood (1928), Schoenfeld (1976), Hoffstein (1980/81)) are in untouched text and were not taken up again.

Automatic checks set aside as false positives: the report of a supplier gap at line 175, where the README quotes the placeholder token that ExplicitPrimeCounting's own text on main uses for the zero count of `ζ` and says which section of ExplicitZetaBounds gives it, so the sentence describes another roadmap's file and leaves nothing to be provided.

## Source issues

- none

## For the human reviewers

- Decision applied (move of 2026-11-24): GeneralizedRiemannHypothesisFromWindowBounds at this head ends at §5.3; its former §§5.4–5.6 and 6.1–6.32 are sections 0.1–0.8, 1.1–4.7 here, as the description lists. Nothing beyond the decision.
- Decision on family sections stated in general roadmaps: nothing in this folder falls under it.
- Scope: every target rests on GeneralizedRiemannHypothesisFromWindowBounds §§5.1–5.3, whose source is a formal Lean proof announced on 20 November 2026 (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/README.md`), not a refereed publication. The conditional theorems discharged here are published, except the preprints the Origin labels mark.
- Licence: the family index says the formal proof was published without a licence; this roadmap cites it only through GeneralizedRiemannHypothesisFromWindowBounds and takes no declaration from it.
