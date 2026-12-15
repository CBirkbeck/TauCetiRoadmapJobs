# Review of GL2ModularityLiftingPartII (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review read (`a3c0f35`, 0 lines), so this round read the pull request's title and description against this head and re-resolved the supplier sections the folder's change cites. Every sentence of the description that concerns this folder agrees with the head, and its counts (154 declarations, 106 new units in 27 suppliers, 51 README files and twelve Lean files) were recomputed and agree. Accepted with no finding and no small correction; four format notes carried over from the previous review, none blocking. Nothing is left for a human to decide.

## N01 — Untouched text: 67 lines of the README carry locators of the form "cg18 line N" (for example in the Conventions, line 28, and §1.1, line 370)

These are line numbers of a private text extraction that no reader can resolve. Each stands beside the lemma number and printed page, which suffice; the clauses could be dropped in a separate pull request.

## N02 — In the route of §5.2 (line 839), "rather than the stronger supplier statement" calls §3.5 stronger; it has the stronger hypothesis and is the weaker theorem

AutomorphyLiftingBeyondTaylorWiles §3.9 ends by saying that it is §3.5 when clause (ii) also holds. Wording such as "rather than §3.5, which also assumes clause (ii)" would say it.

## N03 — The same supplier layer is named two ways: "Layer 1" in six `*Needs:*` lines (§§0.1, 0.6, 0.7, 1.1, 1.3, 1.4), "§R15.1" in the Layer 0 and Layer 1 dependency paragraphs (lines 360 and 492) and in proof routes

Both resolve, since the supplier contracts map R15.1 to Layer 1 of AlgebraicModularFormsAndSerreWeights. A reader matching a `*Needs:*` line against its layer's Dependencies paragraph would be helped by one name; "Layer 1" in the two paragraphs would do it.

## N04 — Sixteen supplier contracts inherited from `main` stay declared (for example `gap:conductor-rigidified-descent` and `gap:localized-three-primary-stabilizers`)

Not new and not blocking; this pull request closes two of main's (the norm-twisted vexing selector and the non-neat Bianchi boundary) and leaves these as main has them. The repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it here when it is special to this roadmap.

## Previous findings

- The previous report (of `a3c0f35`) had no finding (no R01) and no small correction.
- Its N01 ("cg18 line N" locators) — not repaired, untouched text: written again as N01.
- Its N02 ("the stronger supplier statement" in §5.2) — not repaired, untouched text: written again as N02.
- Its N03 (two names for one supplier layer) — not repaired, untouched text: written again as N03.
- Its N04 (sixteen inherited contracts) — not repaired, untouched text: written again as N04.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.5, n_x = max(m_x, a(λ)) = c_x/2, against GL2AutomorphicRepresentationsAndTransfer §R16.3.10 (cited by the folder's change) | x = 5, a(θ₀) = 1, a(λ) = 2; unramified λ | n = 2; a(θ₀·λ∘N) = 2, conductor of Ind θ = 2·2 = 4, c/2 = 2. det of level-2 congruence subgroup ⊆ 1+25ℤ₅, where λ is trivial. Unramified λ: n = m | holds; agrees with the supplier's Checks | none |
| §4.2 and the sentence appended to the principal-selector contract, against §R16.3.11 | ψ cubic on 𝔽₇×; ℚ₂ with ψ(−1) = 1, ψ(5) = i | ℚ₇: a = 1, a(ψ²) = 1, dim = 1−1+1 = 1. ℚ₂: ψ(25) = −1, ψ(625) = 1 so a(ψ) = 4; ψ²(25) = 1 so a(ψ²) = 3; dim = 4−3+1 = 2 | README's "in odd residue characteristic" is needed and present | none |
| §5.2, boundary vanishing "for every p ≥ 3" by ArithmeticLocallySymmetricSpaces §ALS.4.15 | hypotheses of §ALS.4.15 against §5.2 | supplier: F imaginary quadratic, p ≥ 3 unramified, no neatness, no ♠, no Hecke-valued lift; all degrees; finitely generated O[Δ]-modules. §5.2 asks the same | covers the use | none |
| Description: "154", "129 … 107 … and 22", "25 declarations closed by statements of the consumer" | sums | 107 + 22 = 129; 129 + 25 = 154, the title's number | agree | none |
| Description: "106 new units in 27 supplier roadmaps" | list of new units summed row by row | 27 rows; 4+2+3+15+15+1+5+2+1+1+16+7+1+2+1+2+6+1+1+1+1+1+2+7+2+2+4 = 106 | agree | none |
| Description: "changes 51 README files and twelve Lean files" | files of the head against its merge base | 63 files: 51 `README.md`, 12 `Suggested.lean`, nothing else | agree | none |
| Description: "6 contracts stay declared and gain one sentence", with `gap:principal-local-selectors` of this roadmap among them | the bullet's list; the contract paragraph at this head | 1+1+2+1+1 = 6 named; the paragraph keeps its request and gains the sentence on §R16.3.11 | agree | none |
| Description: the rewritten last clause of `gap:rational-minimal-conditions` | contract paragraph, line 1320 | head: Definition 3.1 imposes only the Teichmüller determinant at a nonvexing ramified prime with absolutely irreducible decomposition representation; asks injectivity on ρ(I_ℓ); §2.34 does not state that the determinant forces it | agree | none |
| Description: four doubly edited lines of this README | §3.6 `*Needs:*`, Layer 3 and Layer 5 dependencies, Scope and ownership | §2.34 and §R16.3.10 both present; "ALS.4 with ALS.4.15" and "§§3.5, 3.9"; §3.9 and §ALS.4.15 both named | agree | none |
| `minimal_weight_one_modularity`, `minimal_lift_finite_image` (unchanged) | elaboration at the pins | `sorry` warnings at lines 142 and 180 only | holds | none |

The rows for untouched statements stand as in the previous review, of `a3c0f35`.

No section of the folder changed since `a3c0f35`; the citations that the pull request's change to this folder introduced were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§0.5, 3.6 | GL2AutomorphicRepresentationsAndTransfer §R16.3.10 | yes ("Norm twists of the CDT vexing type") | yes: stable lattice of Θ(θ₀)⊗(λ∘det) on GL₂(ℤ/xⁿℤ), n = max(m, a(λ)), its dual, multiplicity one for the fixed inertial type | unchanged since `a3c0f35` |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer §R16.3.11 | yes ("Principal-series selectors") | partly, as the README says: the local selectors and rank-one lattices; the Bianchi-level diamond multiplicities stay under the declared contract | unchanged since `a3c0f35` |
| §§5.2, 5.3 | ArithmeticLocallySymmetricSpaces §ALS.4.15 | yes ("Bianchi boundary at levels with stabilizers") | yes: localized boundary vanishing in all degrees and the Borel–Moore comparison, p ≥ 3, no neatness | unchanged since `a3c0f35` |
| §3.6 | LocalGaloisDeformationRings §2.34 | yes ("Rank-two minimal conditions with Teichmüller determinant: invariant summands and vexing primes") | yes | that README gained §§6.36, 6.37, 8.20 since `a3c0f35`; §2.34 untouched |

- Changed passages since `a3c0f35`: none in the folder. Of the suppliers this README cites, GL2AutomorphicRepresentationsAndTransfer changed in two sentences of its own supplier contracts (a scalar Hecke completion now cited from AnalyticNumberTheoryPartI §2.3a) and LocalGaloisDeformationRings gained three sections and their list entries; no section this roadmap cites changed.
- Seeded sample: none of the fifteen sampled sections lies in a changed passage; they stand as in the earlier reviews. Source locators checked against the text this round: 0.
- Library declarations opened: none (no Lean statement or library citation changed).
- Cross-roadmap citations resolved: 4 (table above).
- Pull request text: title and description read in full against this head; the passages on this folder (the list of new units, the bullet on contracts that stay declared, the bullet on `gap:rational-minimal-conditions`, the bullet on four doubly edited lines, the shared-folder line) agree with it. The folder's change against the merge base is 52 lines of the README, no heading, layer or Lean declaration removed or added.
- Overlap check: read SerreWeightAndLevelOptimisation, AutomorphyLiftingBeyondTaylorWiles, CompletedCohomologyAndLocalGlobalCompatibility, GSp4NonregularModularityLifting; nothing shared beyond what the previous reviews recorded. No cited id is dropped by an open pull request, none is defined only by an open revision, this pull request drops none; the one other open pull request that changes this folder merges cleanly with it.
- Dependency check: `depcheck: 31 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is noted and is never a finding. Elaboration of `Suggested.lean`: two `sorry` warnings only.

Source independence: changed passages only; 0 passages compared (the folder did not change since `a3c0f35`); largest share cg18, as in the previous reviews; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4 and corollaries); rests on the README summary and on CG18 §1, read in an earlier review.

## Not verifiable

- none

## Source issues

- **Misprint** in cg18 at the proof of Lemma 3.5, second displayed operator identity (printed p. 318): the source says U_x composed with V_x equals π₁* composed with ⟨x⟩; it should be x⟨x⟩π₁*, as its own count of x terms and its matrix A on the next page give; affects nothing.

## For the human reviewers

- none
