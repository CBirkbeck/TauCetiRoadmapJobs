# Review of AutomorphicBundles (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines changed since `9b33c79`: all of them lie in the folder's generated `STATUS.md` and `PROGRESS.md`, which arrived with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and so are the pins. No statement, citation or declaration changed, the checks and the elaboration pass, and there is no finding, so the folder is accepted. Three format notes are carried from the previous review, none blocking; the one earlier small correction, on the description, is on record as deferred, and nothing is left for the human reviewers.

## N01 — The gloss of ShimuraData Layer 2 in 5.3a names a subject the layer's title does not

Unchanged at this head: 5.3a (line 1651), the Dependencies of Layer 5 and the table of suppliers cite "ShimuraData Layer 2 (the Hermitian symmetric domain)"; that layer is titled "uniqueness of the complex structure", and what 5.3a uses is its §2.2. Citing §2.2 would let a reader land on it.

## N02 — AlgebraicModularFormsAndSerreWeights is cited in two forms

The `*Needs:*` lines of 5.7, 11.10, 12.14 and 12.20 say "Layer 1" and "Layer 2"; eleven other lines (the prose of 11.10 and 12.14, the scope paragraphs, the table of suppliers) still say "R15.1" and "R15.2". Both resolve, but a reader meets two names for one layer inside one section. One form throughout would do; the section numbers are more exact than either.

## N03 — The page range of the Diamond locator in 12.20 runs one page long

Proposition 6.5.1, equation (6.1) and Remark 6.5.2 stand on pp. 27–28 of the text; p. 29 opens §6.6, which 12.20 does not use. Line 5261 says "pp.27–29"; "pp.27–28" is the range.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

The previous review raised no finding. Its remarks, against this head:

- C01 — not repaired: deferred (D02)
- N01 — not repaired: "ShimuraData Layer 2 (the Hermitian symmetric domain)" at line 1651; written again as N01.
- N02 — not repaired: "Layer 1"/"Layer 2" in four `*Needs:*` lines, "R15.1"/"R15.2" in eleven others; written again as N02.
- N03 — not repaired: "pp.27–29" at line 5261; written again as N03.

## What was checked

All automatic checks passed on this head; the dependency check reports `depcheck: 29 roadmaps, 145 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean` is unchanged since `9b33c79` and elaborates with `sorry` (line 82) as its only warning. Since `9b33c79` the folder changed only in `STATUS.md` and `PROGRESS.md`, both byte-identical to `main`'s; against `main` the folder's change is still `README.md` (138 lines added, 4 removed) and the module docstring of `Suggested.lean`. The files changed outside the folder since `9b33c79` are `main`'s own, brought in by the merge, and repairs in the pull request's other roadmap folders; the pull request changes no file outside its own roadmap folders.

No section of the README changed, so there is no changed section that cites another roadmap, and the table of citations has no row:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none changed) | — | — | — | the rows of the previous review, of `9b33c79`, stand |

The description's two passages on this roadmap were read in the live text against the head: the folder gains §§5.3a–5.3b with ArakelovGeometryAndAbelianHeights §§5.1a–5.1d and CharacteristicClasses C4.1–C4.2 as suppliers (true at this head), and only the module docstring of `Suggested.lean` changes, to say that 5.3a–5.3b are not statable at the pins (true: the diff of the file against `main` is that one docstring paragraph). The sentence on the cases unitary only on `K_∞ ∩ G(ℝ)¹` is unchanged and is the deferred D02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.1 `finiteTensorStabilizer` (cited by the new progress entry as still unproved) | `SL₂ ⊂ GL₂`, tensor `e₁⊗e₂ − e₂⊗e₁`; `A = k[ε]`, `g = 1 + εX` | `g·t = det(g)·t`; fixed iff `det g = 1`; over `k[ε]` iff `tr X = 0`, the Lie algebra `𝔰𝔩₂` | holds, also on nonreduced points |
| 1.1, scalars `𝔾_m ⊂ GL₂` | tensors `e_i⊗e_j* ∈ V⊗V∨`, four of them | `g` fixes all iff `g E_ij g⁻¹ = E_ij` for all `i, j` iff `g` scalar | holds |
| 1.1, reductivity needed | Borel `B ⊂ GL₂` | a `B`-fixed tensor has orbit map `GL₂/B = ℙ¹ →` affine space, constant; stabilizer of all `B`-fixed tensors is `GL₂ ≠ B` | excluded by the hypothesis `hH` |
| `mixedTensorAction`: `g` on `V`, `(g⁻¹)∨` on duals | identity tensor `Σ e_i⊗e_i*`, `g = diag(2,1)` | with `g⁻¹` on duals: `Σ ge_i ⊗ e_i*∘g⁻¹ ↔ g·1·g⁻¹ = 1`, fixed; with `g∨` instead: `g² = diag(4,1) ≠ 1` | convention right |
| Check of 1.1 for `GL(V)` | empty family, `n = 0` | left side of the iff vacuous, true for all `g`; right side all of `GL(V)(A)` for the standard representation | consistent |

The rows of the previous reviews for untouched statements stand as in the previous review, of `9b33c79`.

- Source locators checked against the text: 0; no passage with a locator changed.
- Seeded sample: none of the fifteen targets falls in a changed passage (the change is in generated files only).
- Library at the pin: Tau Ceti `f98bd9c`, unchanged since `9b33c79`; the projector-stabilizer declarations the new progress entry links (`TauCeti.HopfIdeal.exists_finite_subcomodule_projector_stabilizer`, `stabilizerHopfIdeal_eq_of_isProj`) are not at the pin, and the entry itself says 1.1 is not proved, so `finiteTensorStabilizer` stays a `sorry` statement.
- Elaborated signatures: the three declarations compared with 1.1 again; no binder lost (`CharZero`, `FiniteDimensional`, the comodule instance, `hH` and `hV` all present).
- Cross-roadmap citations resolved: none new; no citation changed.
- No layer added, removed or reordered against the merge base (13 layers, none lacking, none retitled); no heading and no Lean declaration changed since `9b33c79`.
- Elaboration: one warning, `sorry` at line 82; the one-tactic probe was not repeated, since no declaration changed.
- Overlaps: the other open pull request that changes this folder merges cleanly with this one; the two ids that this pull request and others add to AlgebraicModuliForArithmeticGeometry (§7.10.3) and AutomorphicLFunctionsAndLocalFactors (§AL.3.9.7) are not cited from this folder.

Overlap check: read ShimuraCompactifications, HodgeTateAndCanonicalSubgroups, PerfectoidShimuraVarieties (main), as in the previous review; the change moves no object between roadmaps; good metrics stay with ArakelovGeometryAndAbelianHeights §§5.1a–5.1d and proportionality for one bundle with AutomorphicBundles §§5.3a–5.3b; nothing else shared.

Source independence: changed passages only; the 39 changed lines are generated status and progress text identical to `main`'s and hold no prose from a source; 0 passages compared with 0 sources; arrangement not compared, since no layer is added, removed or reordered.

Research link: 5.3a–5.3b are Mumford's extension (1977) of Hirzebruch's proportionality theorem to non-compact arithmetic quotients, on the canonical extensions of Milne (1990, V Theorem 6.1); they give Chern numbers and volumes of Shimura varieties and Mumford's dimension asymptotics for cusp forms. Rests on README §§5.3a–5.3b and the two texts read.

## Not verifiable

- The fifteen sampled targets (0.6, 1.3, 1.5, 3.7, 4.2, 5.3b, 5.6, 6.2, 6.4, 11.1, 11.13, 11.18, 11.22, 12.2, 12.16): untouched since `9b33c79` and not read again at their source locators in an incremental re-review.
- The linked Tau Ceti declarations of the new progress entry: they are later than the pin, so they were not opened; the entry is generated text of `main`, not of this pull request.

## Source issues

- none

## For the human reviewers

- none
