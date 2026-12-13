# Review of GL2ModularityLiftingPartII (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `cd43131`, so this round read the pull request's title and description, as they now stand, against this head. Every sentence they make about this folder agrees with the README, and the counts they give (113 declarations, 85 new units in 26 suppliers, 51 README files and seven Lean files) were recounted and hold. Accepted with no finding, no small correction and two format notes carried over from untouched text; nothing is left for a human to decide.

## N01 — Untouched text: the README carries 67 locators of the form "cg18 line N" (for example in the Conventions, line 28, and §5.2, line 839)

These are line numbers of a private text extraction that no reader can resolve. Each stands beside the theorem number and printed page, which suffice; the clauses could be dropped in a separate pull request.

## N02 — In the route of §5.2 (line 839), "rather than the stronger supplier statement" calls §3.5 stronger; it has the stronger hypothesis and is the weaker theorem

AutomorphyLiftingBeyondTaylorWiles §3.9 ends "When clause (ii) also holds this is §3.5". Wording such as "rather than §3.5, which also assumes clause (ii)" would say it.

## Previous findings

- The previous report (of `cd43131`) had no finding (no R01) and no small correction.
- Its N01 ("cg18 line N" locators) — not repaired, untouched text: written again as N01.
- Its N02 ("the stronger supplier statement" in §5.2) — not repaired, untouched text: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Description, bullet on `gap:rational-minimal-conditions`: "§2.34 states that injectivity as a deformation problem whenever inertia acts reducibly, but not that the determinant forces it" against README line 1320 | ρ̄\|I = ξ ⊕ ξ^ℓ, lift twists ξ by η of p-power order, determinant fixed gives η^(ℓ+1) = 1. p = 3, ℓ = 7; p = 3, ℓ = 5 | ℓ = 7: order of η divides gcd(3^k, 8) = 1, forced; ℓ = 5 (q ≡ −1 mod 3): η³ = 1 allowed, 3 lifts, not forced. README: "not … when q ≢ −1 mod p" | agree; the description's shorter clause is true of what §2.34 states | none |
| Same bullet: "which on `main` names the nonvexing ramified primes … without saying what is wanted there" | README line 1320 on `main` and at this head | `main`: "the case of a ramified absolutely irreducible restriction to G_ℓ that is not vexing"; head: "Definition 3.1 imposes only the Teichmüller determinant, and the contract asks for the statement that every lift …" | agree | none |
| Description: `gap:principal-local-selectors` stays declared and gains a sentence saying which part §R16.3.11 states | README line 1346 | sentence present: §R16.3.11 gives ψ(a/d) for ψ² ≠ 1 in odd residue characteristic and ψ∘det for ψ² = 1; rest = residue characteristic two and the diamond multiplicities | agree | none |
| Description, bullet on the earlier merged revision of seven READMEs: four lines of this README keep both edits | §3.6 *Needs:* (line 664), Layer 3 dependencies (672), Layer 5 dependencies (889), Scope and ownership (1245) | 664 and 672: §2.34 and §R16.3.10 both present; 889: "ALS.4 with ALS.4.15" and "§§3.5, 3.9"; 1245: "§ALS.4.15 states the non-neat specialization" and "§3.9 its residual-clause form" | agree | none |
| Title and first bullets: 113 = 95 citations + 18 consumer statements; 85 new units in 26 suppliers | table "New units", counted row by row | 26 rows; 3+2+3+14+11+1+5+1+1+8+7+1+2+1+2+4+1+1+1+1+1+1+7+2+2+2 = 85; 84 + 11 = 95; 95 + 18 = 113 | agree | none |
| "README files (51) and seven Lean files" | diff of the head against its merge base with `main` | 51 `README.md`, 7 `Suggested.lean`, no other file; 51 folders | agree | none |
| `minimal_weight_one_modularity`, `minimal_lift_finite_image` (unchanged) | elaboration at the pins | `sorry` warnings at lines 142 and 180 only | holds | none |

The rows for untouched statements stand as in the previous review, of `cd43131`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§0.5, 3.6 (unchanged since `cd43131`) | GL2AutomorphicRepresentationsAndTransfer §R16.3.10 | yes, at this head (heading "R16.3.10 Norm twists of the CDT vexing type") | yes, as the earlier reviews read it; the section's text is unchanged since `cd43131` | its consumer line names this roadmap's §§0.5, 3.6 and 4.2 |
| §§4.2, 4.6 and the contract paragraph (unchanged) | GL2AutomorphicRepresentationsAndTransfer §R16.3.11 | yes, at this head | yes; unchanged since `cd43131` | — |
| §§5.2–5.4 (unchanged) | ArithmeticLocallySymmetricSpaces §ALS.4.15 | yes, at this head (heading "ALS.4.15 Bianchi boundary at levels with stabilizers") | yes; that supplier changed since `cd43131`, but no line of §ALS.4.15 did | — |
| contract paragraph, line 1320 (unchanged) | LocalGaloisDeformationRings §2.34 | yes, on `main` and at this head | yes; unchanged since `cd43131` | — |

- Changed passages: none in the folder since `cd43131`. Against its merge base the pull request changes 52 lines of this README (26 in, 26 out), no heading, no layer and no Lean declaration.
- Seeded sample: no target lies in a changed passage, since there is none; the sampled sections stand as in the earlier reviews.
- Pull request text, read in full from the live body at this head: the five passages that concern this folder (the table rows for §ALS.4.15, §R16.3.10 and §R16.3.11; the two bullets under "Gaps that stay declared"; the bullet on four doubly edited lines) each checked against the README lines named in the table above.
- Cross-roadmap citations resolved: 4 (table above); the three supplier READMEs were compared with their state at `cd43131` section by section around the cited units.
- Overlap check: read GL2ModularityLifting, SerreWeightAndLevelOptimisation, CompletedCohomologyAndLocalGlobalCompatibility, GSp4NonregularModularityLifting; nothing shared beyond what the previous reviews recorded. No cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none; the two other open pull requests that change this folder do not conflict with it here.
- Dependency check: `depcheck: 36 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is noted and is never a finding; sixteen contracts inherited from `main` stay declared (counted in the README: sixteen distinct labels), which the description does not contradict. Elaboration of `Suggested.lean`: two `sorry` warnings only.

Source independence: changed passages only; no passage changed since `cd43131`, so none compared; largest share cg18, as in the previous reviews; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4 and corollaries); rests on the README summary and on CG18 §1, read in an earlier review.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
