# Review of GL2ModularityLiftingPartII (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 33 lines changed since `05a3627`: they lie only in the generated `STATUS.md` and `PROGRESS.md`, taken over from `main` by a merge, and the README and `Suggested.lean` are unchanged. The pull request's title and description were rewritten since the previous review (178 closed declarations, thirteen Lean files, three contracts that stay declared); their counts were recomputed and every sentence about this folder agrees with this head. Accepted with no finding and no small correction; four format notes carried over from the previous review, none blocking. Nothing is left for a human to decide.

## N01 — Untouched text: 67 lines of the README carry locators of the form "cg18 line N" (for example in the Conventions, line 28, and §1.1, line 370)

These are line numbers of a private text extraction that no reader can resolve. Each stands beside the lemma number and printed page, which suffice; the clauses could be dropped in a separate pull request.

## N02 — In the route of §5.2 (line 839), "rather than the stronger supplier statement" calls §3.5 stronger; it has the stronger hypothesis and is the weaker theorem

AutomorphyLiftingBeyondTaylorWiles §3.9 ends by saying that it is §3.5 when clause (ii) also holds. Wording such as "rather than §3.5, which also assumes clause (ii)" would say it.

## N03 — The same supplier layer is named two ways: "Layer 1" in six `*Needs:*` lines (§§0.1, 0.6, 0.7, 1.1, 1.3, 1.4), "§R15.1" in the Layer 0 and Layer 1 dependency paragraphs (lines 360 and 492) and in proof routes

Both resolve, since the supplier contracts map R15.1 to Layer 1 of AlgebraicModularFormsAndSerreWeights. A reader matching a `*Needs:*` line against its layer's Dependencies paragraph would be helped by one name; "Layer 1" in the two paragraphs would do it.

## N04 — Sixteen supplier contracts inherited from `main` stay declared (for example `gap:conductor-rigidified-descent` and `gap:localized-three-primary-stabilizers`)

Not new and not blocking; this pull request closes two of main's (the norm-twisted vexing selector and the non-neat Bianchi boundary) and leaves these as main has them. The repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it here when it is special to this roadmap.

## Previous findings

- The previous report (of `05a3627`) had no finding (no R01) and no small correction.
- Its N01 ("cg18 line N" locators) — not repaired, untouched text: written again as N01.
- Its N02 ("the stronger supplier statement" in §5.2) — not repaired, untouched text: written again as N02.
- Its N03 (two names for one supplier layer) — not repaired, untouched text: written again as N03.
- Its N04 (sixteen inherited contracts) — not repaired, untouched text: written again as N04.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions, `inertiaInvariants`, as the changed status text cites it: inertia through diag(χ, 1) with χ(g₀) − 1 a unit gives the free line A·e₂ | A a field; A = ℤ/p², χ(g₀) = 1 + p (nonunit difference); χ trivial | (a, b) fixed iff (χ(g) − 1)a = 0. Unit: a = 0, invariants A·e₂. ℤ/p²: a ∈ pA, invariants pA·e₁ ⊕ A·e₂, not free of rank one. Trivial χ: all of A² | the unit hypothesis in the status text is needed and present; agrees with the rank-one summand clause of `IsMinimalLift` | none |
| Description: title "178"; "135 … 107 … and 28"; "43 declarations closed by statements of the consumer" | sums | 107 + 28 = 135; 135 + 43 = 178 | agree | none |
| Description: "106 new units in 27 supplier roadmaps" | its list of new units, row by row | 27 rows; 4+2+3+15+15+1+5+2+1+1+16+7+1+2+1+2+6+1+1+1+1+1+2+7+2+2+4 = 106 | agree | none |
| Description: "changes 51 README files and thirteen Lean files" | files of the head against its merge base | 64 files: 51 `README.md`, 13 `Suggested.lean`, nothing else, in 51 roadmap folders | agree | none |
| Description: "3 contracts stay declared and gain one sentence", `gap:principal-local-selectors` of this roadmap among them | the bullet's list; the contract paragraph at this head (line 1346) | 1 + 1 + 1 = 3 named; the paragraph keeps its request and names §R16.3.11 | agree | none |
| Description: the rewritten last clause of `gap:rational-minimal-conditions`; four doubly edited lines of this README | contract paragraph (line 1320); §3.6 `*Needs:*`, Layer 3 and Layer 5 dependencies, Scope and ownership | head keeps the request and the sentence on §2.34; "ALS.4 with ALS.4.15" and "§§3.5, 3.9" present (lines 848, 889) | agree | none |
| `minimal_weight_one_modularity`, `minimal_lift_finite_image` (unchanged) | elaboration at the pins | `sorry` warnings at lines 142 and 180 only | holds | none |

The rows for untouched statements stand as in the previous review, of `05a3627`.

No section of the README changed since `05a3627`; the citations that the pull request's change to this folder introduced were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§0.5, 3.6 | GL2AutomorphicRepresentationsAndTransfer §R16.3.10 | yes ("Norm twists of the CDT vexing type") | yes | supplier README unchanged since `05a3627` |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer §R16.3.11 | yes ("Principal-series selectors") | partly, as the README says: the Bianchi-level diamond multiplicities stay under the declared contract | unchanged since `05a3627` |
| §§5.2, 5.3 | ArithmeticLocallySymmetricSpaces §ALS.4.15 | yes ("Bianchi boundary at levels with stabilizers") | yes | unchanged since `05a3627` |
| §3.6 | LocalGaloisDeformationRings §2.34 | yes ("Rank-two minimal conditions with Teichmüller determinant: invariant summands and vexing primes") | yes | that README gained §1.26 and one consumer sentence since `05a3627` (from `main`); §2.34 untouched |
| §5.2, Layer 5 dependencies | AutomorphyLiftingBeyondTaylorWiles §§3.5, 3.9 | yes | yes | unchanged since `05a3627` |

- Changed passages since `05a3627`: 33 lines, all in the generated `STATUS.md` and `PROGRESS.md`, which the merge of `main` brought; at this head both files are identical to `main`'s, and the pull request's own change to the folder remains 52 lines of the README (no heading, layer or Lean declaration removed or added).
- The status text says the library has the inertia invariants and the scalar twist; the Tau Ceti pinned here does not yet have `MonoidHom.inertiaInvariants` (searched the pinned tree), so the definition in `Suggested.lean` duplicates nothing at the pin.
- Seeded sample: none of the fifteen sampled sections lies in a changed passage; they stand as in the earlier reviews. Source locators checked against the text this round: 0; the venues of cg18 and cg20 were read from their first pages for the scope line.
- Cross-roadmap citations resolved: 5 (table above). Library declarations opened: none (no Lean statement or library citation changed).
- Pull request text: title and description read in full against this head; the passages on this folder (the list of new units, the bullet on the three contracts that stay declared, the bullet on `gap:rational-minimal-conditions`, the bullet on four doubly edited lines, the shared-folder line) agree with it.
- Overlap check: read SerreWeightAndLevelOptimisation, AutomorphyLiftingBeyondTaylorWiles, CompletedCohomologyAndLocalGlobalCompatibility, GSp4NonregularModularityLifting; nothing shared beyond what the previous reviews recorded. No cited id is dropped by an open pull request, none is defined only by an open revision, this pull request drops none; the one other open pull request that changes this folder merges cleanly with it. Four ids this pull request adds to other suppliers are also added by another open pull request: the second to merge renumbers its addition and its citations; none is cited by this folder.
- Dependency check: `depcheck: 42 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is noted and is never a finding. Elaboration of `Suggested.lean`: two `sorry` warnings only.

Source independence: changed passages only; 0 passages compared (the changed lines are generated status text that cites no source); largest share cg18, as in the previous reviews; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4 and corollaries); rests on the README summary and on CG18 §1, read in an earlier review.

Scope: mainstream mathematics — headline targets are theorems of Calegari–Geraghty, Invent. math. (Springer, DOI 10.1007/s00222-017-0749-x, accepted 2017, published 2018), with their Duke Math. J. paper (DOI 10.1215/00127094-2019-0044) beside it; both venues read from the papers' first pages. The revision adds no target; no cited author matches the pull request's author.

## Not verifiable

- none

## Source issues

- **Misprint** in cg18 at the proof of Lemma 3.5, second displayed operator identity (printed p. 318): the source says U_x composed with V_x equals π₁* composed with ⟨x⟩; it should be x⟨x⟩π₁*, as its own count of x terms and its matrix A on the next page give; affects nothing.

## For the human reviewers

- none
