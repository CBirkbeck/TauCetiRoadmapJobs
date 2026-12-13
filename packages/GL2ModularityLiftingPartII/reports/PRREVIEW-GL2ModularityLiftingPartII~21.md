# Review of GL2ModularityLiftingPartII (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of 12 changed lines: six `*Needs:*` lines (§§0.1, 0.6, 0.7, 1.1, 1.3, 1.4) now cite AlgebraicModularFormsAndSerreWeights as "Layer 1" where they said "§R15.1", a renaming that came in with the merge of `main`. The layer exists under that heading and states what the six sections use; no statement, Check or Lean declaration changed, and §1.1, the sampled target that lies in a changed passage, was recomputed and read against CG18. Accepted with no finding and no small correction; four format notes, none blocking (two carried over, one on the two names now in use for the same layer, one on the contracts inherited from `main`). Nothing is left for a human to decide.

## N01 — Untouched text: the README carries 67 locators of the form "cg18 line N" (for example in the Conventions, line 28, and §1.1, line 370)

These are line numbers of a private text extraction that no reader can resolve. Each stands beside the lemma number and printed page, which suffice; the clauses could be dropped in a separate pull request.

## N02 — In the route of §5.2 (line 839), "rather than the stronger supplier statement" calls §3.5 stronger; it has the stronger hypothesis and is the weaker theorem

AutomorphyLiftingBeyondTaylorWiles §3.9 ends "When clause (ii) also holds this is §3.5". Wording such as "rather than §3.5, which also assumes clause (ii)" would say it.

## N03 — The same supplier layer is now named two ways: "Layer 1" in the six `*Needs:*` lines, "§R15.1" in the Layer 0 and Layer 1 dependency paragraphs (lines 360 and 492) and in four proof routes

Both resolve: the sentence that opens the supplier contracts (line 1249) maps R15.1 to Layer 1, and the supplier's Scope and ownership keeps the old identifier. A reader matching a `*Needs:*` line against its layer's Dependencies paragraph would be helped by one name; "Layer 1" in the two paragraphs would do it.

## N04 — Sixteen supplier contracts inherited from `main` stay declared (for example `gap:conductor-rigidified-descent` on four of the lines this change touches)

Not new and not blocking. The repair offered is the same as for a new one: state each in its supplier as a new section at the end of the layer whose subject it is and cite it, or state it here when it is special to this roadmap.

## Previous findings

- The previous report (of `6844336`) had no finding (no R01) and no small correction.
- Its N01 ("cg18 line N" locators) — not repaired, untouched text: written again as N01.
- Its N02 ("the stronger supplier statement" in §5.2) — not repaired, untouched text: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §1.1, U_x = [[T_x, x⟨x⟩],[−x⁻¹, 0]] has characteristic polynomial X² − T_xX + ⟨x⟩ (its `*Needs:*` line changed) | general; x = 1; x = 2, T = 0, d = 3 over ℚ | trace T; det = 0 − (x d)(−x⁻¹) = d. x = 1: [[T,d],[−1,0]], det d. x = 2: entries 6 and −1/2, det 3 = d; transposed matrix would have 6 ↔ −1/2 | holds; the two Checks hold | none |
| §1.1 pairing matrix [[x⁻¹(x+1), T],[T, (x+1)⟨x⟩]] against the determinant x⁻¹(α−xβ)(β−xα) used in §1.3 | T = α+β, ⟨x⟩ = αβ; α = xβ; 𝔽₅ with x = 2, α = β = 1 | det = x⁻¹(x+1)²αβ − (α+β)² = x⁻¹(1+x²)αβ − α² − β²; product expands to the same. α = xβ: 0. 𝔽₅: 3·(1−2)² = 3 ≠ 0 | holds; Checks of §§1.1 and 1.3 hold | none |
| §1.1 route identities U_xπ₁* = π₁*T_x − x⁻¹V_x and U_xV_x = x⟨x⟩π₁* against CG18, proof of Lemma 3.5 | columns of U_x in the coordinates (π₁*, V_x) | column 1 = (T, −x⁻¹), column 2 = (x⟨x⟩, 0): the README's matrix and the source's matrix A (cg18 line 917); the source's count gives x terms each x⟨x⟩f over x, so x⟨x⟩ (cg18 line 913) | README agrees with the source's matrix and computation; the source's displayed second identity omits x (Source issues) | none |
| §1.4 Check at Δ = 1 (its `*Needs:*` line changed) | S = O[Δ] = O | Tor₁^O(M, O) = 0; coinvariants M ⊗_O O = M | holds | none |
| Description: "106 new units in 27 supplier roadmaps", "139" = 121 + 18, "README files (51) and seven Lean files" | table of new units summed row by row; files of the head against its merge base | 27 rows; 4+2+3+15+15+1+5+2+1+1+16+7+1+2+1+2+6+1+1+1+1+1+2+7+2+2+4 = 106; 121 + 18 = 139; 51 `README.md`, 7 `Suggested.lean`, 51 folders | agree | none |
| Description, bullet on four doubly edited lines of this README | §3.6 `*Needs:*` (664), Layer 3 dependencies (672), Layer 5 dependencies (889), Scope and ownership (1245) | 664, 672: §2.34 and §R16.3.10 both present; 889: "ALS.4 with ALS.4.15" and "§§3.5, 3.9"; 1245: both clauses present | agree | none |
| `minimal_weight_one_modularity`, `minimal_lift_finite_image` (unchanged) | elaboration at the pins | `sorry` warnings at lines 142 and 180 only | holds | none |

The rows for untouched statements stand as in the previous review, of `6844336`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | AlgebraicModularFormsAndSerreWeights Layer 1 | yes ("Layer 1: Geometric forms and comparison") | yes: §1.1 fine models, Hodge line and cusp divisor; the conductor-level descent is the inherited contract declared on the same line | the supplier keeps R15.1 as a name of Layer 1 |
| §0.1 | GlobalGaloisDeformations §§5.1–5.8 | yes (5.1 Taylor–Wiles data … 5.8 generator counts) | yes; untouched clause | — |
| §0.1 | LocalGaloisDeformationRings §§2.1–2.5, 2.19 | yes | yes; untouched clause | — |
| §0.6 | AlgebraicModularFormsAndSerreWeights Layer 1 | yes | yes: §1.1 sections on the fine model and its descent presentation | — |
| §0.7 | AlgebraicModularFormsAndSerreWeights Layer 1 | yes | yes: §§1.1, 1.3 section modules and coefficient maps | — |
| §1.1 | AlgebraicModularFormsAndSerreWeights Layer 1 | yes | yes: §1.1; descent through the common fine refinement is the inherited contract on the line | — |
| §1.1 | AlgebraicModularFormsAndSerreWeights §§2.1, 2.5, 2.12 | yes (q-expansion principle; integral geometric Hecke operators; Hecke on torsion coherent cohomology) | yes; untouched clause | — |
| §1.3 | AlgebraicModularFormsAndSerreWeights Layer 1 | yes | yes, as for §1.1 | — |
| §1.4 | AlgebraicModularFormsAndSerreWeights Layer 1 | yes | yes for the Hodge sheaf and fine models; the Cartan–Leray descent is the inherited contract on the line | — |

- Changed passages: six `*Needs:*` lines, each "§R15.1" → "Layer 1" for one supplier; no heading, statement, Check, layer or Lean declaration changed. The supplier's Layer 1 was read at this head: §1.1 (geometric forms), §1.4 (level-one and level-two descent), §1.7 (logarithmic Kodaira–Spencer, with KS(ω_can²) = n dt/t on Tate(tⁿ), which agrees with the README's 2 dt/t on Tate(t²)).
- Seeded sample: one target, §1.1, lies in a changed passage; its locators (CG18 Lemma 3.5 and Lemma 3.6) were read at cg18 lines 856–972 and 974–990 and support the matrices, the two operator identities and the determinant as written. The other fourteen sampled sections are untouched and stand as in the earlier reviews.
- Source locators checked against the text: 2. Library declarations opened: none (no Lean statement or library citation changed).
- Cross-roadmap citations resolved: 9 (table above). The four suppliers this README cites that changed since `6844336` (AlgebraicModularFormsAndSerreWeights, GL2AutomorphicRepresentationsAndTransfer, ArithmeticLocallySymmetricSpaces, LocalGaloisDeformationRings) changed only in how their own `*Needs:*` lines name other sections; §R16.3.10, §R16.3.11, §ALS.4.15 and §2.34 are unchanged.
- Pull request text, read in full: the passages that concern this folder (the table rows, the two bullets under the contracts that stay declared, the bullet on four doubly edited lines) agree with this head; the renaming in the six lines is `main`'s and is no change of this pull request against its merge base (52 lines there, as before).
- Overlap check: read SerreWeightAndLevelOptimisation, AutomorphyLiftingBeyondTaylorWiles, CompletedCohomologyAndLocalGlobalCompatibility, GSp4NonregularModularityLifting; nothing shared beyond what the previous reviews recorded. No cited id is dropped by an open pull request, none is defined only by an open revision, this pull request drops none; the one other open pull request that changes this folder merges cleanly with it.
- Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is noted and is never a finding. Elaboration of `Suggested.lean`: two `sorry` warnings only.

Source independence: changed passages only; 1 passage (the route of §1.1, whose `*Needs:*` line changed) compared with 1 source, none shared beyond formulas; largest share cg18, as in the previous reviews; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4 and corollaries); rests on the README summary and on CG18 §1, read in an earlier review.

## Not verifiable

- none

## Source issues

- **Misprint** in cg18 at the proof of Lemma 3.5, second displayed operator identity (printed p. 318): the source says U_x composed with V_x equals π₁* composed with ⟨x⟩; it should be x⟨x⟩π₁*, as its own count of x terms and its matrix A on the next page give; affects nothing.

## For the human reviewers

- none
