# Review of GL2ModularityLiftingPartII (pull request #4856 at 1d53fcf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 33 lines changed since `0383a67`. The six README lines that changed repair the previous small correction: §4.2 and the Layer 4 Dependencies now cite GL2AutomorphicRepresentationsAndTransfer §R16.3.11 for the principal-series selectors and keep `gap:principal-local-selectors` for ψ² ≠ 1 at places of residue characteristic two, which agrees with that section and with the contract. Accepted with no finding, one small correction (the description's account of #4867, which has since merged and now conflicts with this head on four lines of this README, not one) and one format note on untouched text; nothing is left for a human to decide.

## C01 — The description treats #4867 as open and names one conflicting line in this README; #4867 is on `main` and a merge of `main` into this head conflicts on four

The description says "the two heads conflict in three of them, each on one layer's dependencies line" and, for this roadmap, names Layer 5 only, with "Whichever of the two merges second keeps both edits". #4867 has merged (`a75b331` on `main`), and this head does not contain it: its merge base with `main` is `75253ee`. A trial merge of `main` into `1d53fcf` (`git merge-tree`) conflicts in this README on four lines: the *Needs:* line of §3.6 (line 664), the Layer 3 Dependencies (line 672), the Layer 5 Dependencies (line 889) and the ArithmeticLocallySymmetricSpaces paragraph of Scope and ownership (line 1245). The other hunks of #4867 in this README merge cleanly, and with them `gap:selected-root-residual-only` and `gap:taylor-wiles-sets` leave the merged text.

The text that would be right: "#4867 is on `main`; this pull request merges `main` and keeps both edits on four lines of GL2ModularityLiftingPartII: in the *Needs:* line of §3.6 and the Layer 3 Dependencies, §R16.3.10 in place of `gap:vexing-norm-twist-selector` beside LocalGaloisDeformationRings §2.34; in the Layer 5 Dependencies, ALS.4.15 beside AutomorphyLiftingBeyondTaylorWiles §§3.5, 3.9; in Scope and ownership, §ALS.4.15 for the non-neat comparison beside §3.9 for the residual-clause form."

## N01 — Untouched text: the README carries 66 locators of the form "cg18 line N" (for example §0.5 line 238, §5.3 line 856)

These are line numbers of a private text extraction that no reader can resolve. Each stands beside the theorem number and printed page, which suffice; the clauses could be dropped in a separate pull request.

## Questions for the author

- At places of residue characteristic two, what does the remaining part of `gap:principal-local-selectors` ask for? By the Casselman count in §R16.3.11's route, ψ(a/d) on Γ₀(v^(a(ψ))) has multiplicity a(ψ) − a(ψ²) + 1 in the matching principal series, which is 2 in that section's ℚ₂ Check (a(ψ) = 4, a(ψ²) = 3). Does the contract ask for that multiplicity, or for another level at those places? I recomputed the one example and did not settle the general case.

## Previous findings

- The previous report (of `0383a67`) had no finding (no R01).
- Its C01 (§4.2 and §R16.3.11) — repaired: line 702 now reads "by GL2AutomorphicRepresentationsAndTransfer §R16.3.11 and, for ψ²≠1 at places of residue characteristic two, by gap:principal-local-selectors"; line 721 and the Layer 4 Dependencies (line 807) add "§R16.3.11 (principal-series selectors)". The repair introduced no new problem.
- Its N01 ("cg18 line N" locators) — not repaired, untouched text: written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.2 selector sentence (line 702), ψ²≠1, odd residue characteristic → §R16.3.11 | ℚ₇, ψ cubic on 𝔽₇×; a(ψ)≥2 with q odd | a=1, a(ψ²)=1, c(Π′)=1: dim 1−1+1=1; squaring is bijective on 1+𝔭, so a(ψ²)=a and dim 1 | holds | none |
| §4.2 selector sentence, ψ²≠1, residue characteristic two → gap | ℚ₂, ψ(−1)=1, ψ(5)=i | ψ trivial on 1+16ℤ₂, ψ² on 1+8ℤ₂: a=4, a(ψ²)=3, dim 4−3+1=2 ≠ 1; §R16.3.11 excludes it, gap needed | holds | none |
| §4.2 selector sentence, ψ²=1 → §R16.3.11 in every residue characteristic | ψ=1; ψ quadratic; Steinberg | ψ(a²)=1 so ψ∘det descends to PGL₂; unramified principal series 1, Steinberg 0; second item of §R16.3.11 has no parity condition | holds | none |
| Line 702 against the contract (line 1344) | the two remainders named on each side | sentence: gap for ψ²≠1 at residue characteristic two; contract: that selector and the prime-to-p diamond multiplicities; the *Needs:* line keeps the gap whole | consistent | none |
| §4.2 *Needs:* (line 721) and Layer 4 Dependencies (line 807) | §R16.3.11 at this head; supplier's consumer list | heading "R16.3.11 Principal-series selectors" at line 774 of the supplier README; its line 3336 names §4.2 as a user | resolves | none |
| Supplier direction of the new citation | merge order; `main` | GL2AutomorphicRepresentationsAndTransfer is on `main` and earlier in the merge order; no return citation of a Part II section as supplier | holds | none |
| This head against `main` | trial merge with `9862bad` | 4 conflict hunks in this README (lines 664, 672, 889, 1245); description names 1 | out of date | C01 |
| `minimal_weight_one_modularity`, `minimal_lift_finite_image` (unchanged, cited by nothing changed) | elaboration at the pins | `Suggested.lean` identical to the merge base; `sorry` warnings at lines 142 and 180 only | holds | none |

The rows for untouched statements stand as in the previous review, of `0383a67`.

- Changed passages: 6 README lines (3 removed, 3 added: lines 702, 721, 807). `PROGRESS.md` and `STATUS.md` changed only by the merge of `main` at `75253ee`; they are identical to the merge base and are no part of this pull request's change (`git diff origin/main...HEAD` shows the README only, 25 insertions and 25 deletions).
- Seeded sample: none of the fifteen targets lies in or cites a changed passage; not rechecked. Source text opened this round: CG18 §§5.2–5.2.1 (cg18 lines 3020, 3051; printed pp. 371–372), which §4.2 cites and which has no counterpart of the changed clause.
- Cross-roadmap citations resolved at this head: GL2AutomorphicRepresentationsAndTransfer §R16.3.11 (statement, route, three Checks read; the ℚ₇ and ℚ₂ values recomputed) and its consumer list.
- Overlap check: read GL2ModularityLifting, SerreWeightAndLevelOptimisation, AutomorphyLiftingBeyondTaylorWiles, GSp4NonregularModularityLifting; the one object the change hands over (principal-series selectors in odd residue characteristic and for ψ²=1: owner GL2AutomorphicRepresentationsAndTransfer §R16.3.11) is owned once; nothing else shared. No id this README cites is dropped by an open pull request, and this pull request drops none. #4628 and #4629 are reported as conflicting with this pull request in this README; their heads were not available for a trial merge, and the description states an order for both pull requests, so no remark.
- Dependency check: `depcheck: 34 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is noted and is never a finding. Elaboration of `Suggested.lean`: two `sorry` warnings only.
- Pull request text: the sentences on this folder's own change (`gap:principal-local-selectors` stays declared and gains a sentence; README only; no Lean change) agree with the head; the account of #4867 is out of date (C01). The pull request had a later head than `1d53fcf` when this report was written; it was not read.
- No file outside the roadmap folders of this pull request is changed against its merge base.

Source independence: changed passages only; 3 changed passages compared with 1 source (CG18 §§5.2–5.2.1), none shared (the passages are supplier citations with no counterpart in the source); largest share cg18, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4 and corollaries); rests on the README summary and on CG18 §1, read in the previous review.

## Not verifiable

- Whether the heads of #4628 and #4629 conflict with this one inside this README: their heads were not at hand for a trial merge.

## Source issues

- none

## For the human reviewers

- none
