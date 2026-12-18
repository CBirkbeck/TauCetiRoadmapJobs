# Review of GL2ModularityLiftingPartII (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `1fc8d0f`, and this round reads the pull request's title and description as they stand now (187 closed declarations, fifteen Lean files) against this head. Their counts were recomputed and agree with the head, and nothing in the quoted text contradicts this folder's change, which remains 52 lines of the README that turn two of main's supplier contracts into citations of new supplier sections. Accepted with no finding and no small correction; four format notes carried over from the previous review, none blocking. Nothing is left for a human to decide.

## N01 — Untouched text: 67 lines of the README carry locators of the form "cg18 line N" (for example in the Conventions, line 28, and §1.1, line 370)

These are line numbers of a private text extraction that no reader can resolve. Each stands beside the lemma number and printed page, which suffice; the clauses could be dropped in a separate pull request.

## N02 — In the route of §5.2 (line 839), "rather than the stronger supplier statement" calls §3.5 stronger; it has the stronger hypothesis and is the weaker theorem

AutomorphyLiftingBeyondTaylorWiles §3.9 ends by saying that it is §3.5 when clause (ii) also holds. Wording such as "rather than §3.5, which also assumes clause (ii)" would say it.

## N03 — The same supplier layer is named two ways: "Layer 1" in six `*Needs:*` lines (§§0.1, 0.6, 0.7, 1.1, 1.3, 1.4), "§R15.1" in the Layer 0 and Layer 1 dependency paragraphs (lines 360 and 492) and in proof routes

Both resolve, since the supplier contracts map R15.1 to Layer 1 of AlgebraicModularFormsAndSerreWeights. A reader matching a `*Needs:*` line against its layer's Dependencies paragraph would be helped by one name; "Layer 1" in the two paragraphs would do it.

## N04 — Sixteen supplier contracts inherited from `main` stay declared (for example `gap:conductor-rigidified-descent` and `gap:localized-three-primary-stabilizers`)

Not new and not blocking; this pull request closes two of main's (the norm-twisted vexing selector and the non-neat Bianchi boundary) and leaves these as main has them. The repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it here when it is special to this roadmap.

## Previous findings

- The previous report (of `1fc8d0f`) had no finding (no R01) and no small correction.
- Its N01 ("cg18 line N" locators) — not repaired, untouched text: written again as N01.
- Its N02 ("the stronger supplier statement" in §5.2) — not repaired, untouched text: written again as N02.
- Its N03 (two names for one supplier layer) — not repaired, untouched text: written again as N03.
- Its N04 (sixteen inherited contracts) — not repaired, untouched text: written again as N04.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §5.2 route (cites the new ALS.4.15): torsion elements of the PGL₂ lattices over imaginary quadratic F have order 1, 2, 3, 4 or 6, so stabilizers are prime to p ≥ 5 | order n: eigenvalue ratio ζ_n with ζ+ζ⁻¹ = tr²/det − 2 ∈ F; n = 5, 8, 12; p = 3 | ℚ(ζ+ζ⁻¹) real inside F forces φ(n)/2 = 1: n ∈ {3,4,6}. n = 5: ℚ(√5); 8: ℚ(√2); 12: ℚ(√3), all excluded. p = 3 divides 3, 6 | holds; p = 3 rightly needs the separate hypothesis H₃(3) the statement keeps | none |
| Description: title "187"; "140 … 107 … and 33"; "47 declarations closed by statements of the consumer" | sums | 107 + 33 = 140; 140 + 47 = 187 | agree | none |
| Description: "changes 51 README files and fifteen Lean files" | files of the head against its merge base | 66 files: 51 `README.md`, 15 `Suggested.lean`, nothing else, in 51 roadmap folders | agree | none |
| Description: "3 contracts stay declared and gain one sentence", as it bears on this folder | the contract paragraph of `gap:principal-local-selectors` at this head | paragraph keeps its request and gains one sentence naming §R16.3.11; 16 distinct declared contracts remain, 16 "must provide" paragraphs | consistent | none |
| Description, opening sentence, against this folder's change | the 26 changed lines of the README against the merge base | two of main's contracts (norm-twisted vexing selector, non-neat Bianchi boundary) became citations of §R16.3.10 and §ALS.4.15; no heading, layer or Lean declaration removed or added | consistent | none |
| `minimal_weight_one_modularity`, `minimal_lift_finite_image` (unchanged) | elaboration at the pins | `sorry` warnings at lines 142 and 180 only | holds | none |

The rows for untouched statements stand as in the previous review, of `1fc8d0f`.

No section of the README changed since `1fc8d0f`; the citations that the pull request's change to this folder introduced were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§0.5, 3.6 | GL2AutomorphicRepresentationsAndTransfer §R16.3.10 | yes ("Norm twists of the CDT vexing type") | yes | that README changed one `*Needs:*` line elsewhere since `1fc8d0f`; §R16.3.10 untouched |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer §R16.3.11 | yes ("Principal-series selectors") | partly, as the README says: the Bianchi-level diamond multiplicities stay under the declared contract | untouched since `1fc8d0f` |
| §§5.2, 5.3 | ArithmeticLocallySymmetricSpaces §ALS.4.15 | yes ("Bianchi boundary at levels with stabilizers") | yes | that README changed one sentence of ALS.4.14 since `1fc8d0f`; §ALS.4.15 untouched |
| §3.6 | LocalGaloisDeformationRings §2.34 | yes ("Rank-two minimal conditions with Teichmüller determinant: invariant summands and vexing primes") | yes | README unchanged since `1fc8d0f` |
| §5.2, Layer 5 dependencies | AutomorphyLiftingBeyondTaylorWiles §§3.5, 3.9 | yes | yes | README unchanged since `1fc8d0f` |

- Changed passages since `1fc8d0f`: none in the folder (0 lines); the pull request's own change to it remains 52 lines of the README (26 in, 26 out).
- Pull request text: the title and the quoted description read against this head; the description is longer than the quote, and what follows the cut was not checked. The quoted part does not name this folder; its totals and its general sentences agree with the head (rows above).
- Seeded sample: none of the fifteen sampled sections lies in a changed passage; they stand as in the earlier reviews. Source locators checked against the text this round: 0.
- Cross-roadmap citations resolved: 5 (table above). Library declarations opened: none (no Lean statement or library citation changed).
- Overlap check: read SerreWeightAndLevelOptimisation, AutomorphyLiftingBeyondTaylorWiles, CompletedCohomologyAndLocalGlobalCompatibility, GSp4NonregularModularityLifting; nothing shared beyond what the previous reviews recorded. No cited id is dropped by an open pull request, none is defined only by an open revision, this pull request drops none; the one other open pull request that changes this folder merges cleanly with it. Four ids this pull request adds to other suppliers are also added by another open pull request: the second to merge renumbers its addition and its citations; none is cited by this folder.
- Dependency check: `depcheck: 43 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is noted and is never a finding. Elaboration of `Suggested.lean`: two `sorry` warnings only.

Source independence: changed passages only; 0 passages compared (the folder did not change); largest share cg18, as in the previous reviews; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4 and corollaries); rests on the README summary and on CG18 §1, read in an earlier review.

Scope: mainstream mathematics — headline targets are theorems of Calegari–Geraghty, Invent. math. (Springer, DOI 10.1007/s00222-017-0749-x, accepted 2017, published 2018), with their Duke Math. J. paper (DOI 10.1215/00127094-2019-0044) beside it; both venues read from the papers' first pages. The revision adds no target; no cited author matches the pull request's author.

## Not verifiable

- The part of the pull request's description after the cut of the quoted text: not available to this review.

## Source issues

- **Misprint** in cg18 at the proof of Lemma 3.5, second displayed operator identity (printed p. 318): the source says U_x composed with V_x equals π₁* composed with ⟨x⟩; it should be x⟨x⟩π₁*, as its own count of x terms and its matrix A on the next page give; affects nothing.

## For the human reviewers

- none
