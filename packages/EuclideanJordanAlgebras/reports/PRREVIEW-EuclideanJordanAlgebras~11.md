# Review of EuclideanJordanAlgebras (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Incremental re-review of 49 changed lines since `5ec944d`: accepted, no finding. The 49 lines are the generated `STATUS.md` and `PROGRESS.md` that a merge of `main` brought in; `README.md`, `Suggested.lean` and `metadata.toml` are byte-identical to the head the previous review accepted. The merge moved the Tau Ceti pin, and every pinned declaration the README names still exists there; the file elaborates. The previous small correction on the description is repaired. Four format notes are carried over, none blocking. For the human reviewers: Faraut–Korányi remains unread, and the ownership note on the compact Albert algebra stands.

## N01 — In §6.4 (lines 660 and 668), "that layer" and "Layer 8" still follow "LieHighestWeight §8.5"

"that section" would fit the antecedent, and line 668 and the heading "From LieHighestWeight Layer 8" of the supplier contracts (line 871) could name §8.5 too. Under that heading the Jordan identity is, correctly, a Tau Ceti instance; it would sit as well under "From Tau Ceti".

## N02 — Untouched text (README, Scope and ownership, line 806): the roadmap it delimits itself against is not named

"the roadmap on the mathematical foundations of quantum systems (its §1.6, §1.8, §2.1 and §2.3)" is QuantumFoundations, which has those four sections at this head; naming it lets a reader find it.

## N03 — In §1.1 (line 145), the Faraut–Korányi citation is by chapter only

§1.1 cites "Chapter II" with no result number.

## N04 — Untouched text (`Suggested.lean`, docstring of `spectralTrace`, line 123): "`0` when there is none" reads as "no primitive idempotent"

"and `0` when no such functional exists" would say what the definition does.

## Previous findings

- none: the previous report (of `5ec944d`) had no finding (no R01).
- Its C01 — repaired: the description's entry now reads "§1.1 names the four declarations of the pinned Tau Ceti on powers and their span on an *In Tau Ceti:* line, and the contract for `TauCeti.Algebra.Jordan.Peirce` names the decomposition `isInternal_peirceSpaces`".
- Its N01–N04 — not repaired: `README.md` and `Suggested.lean` are unchanged; written again under the same numbers.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 (text and *Needs:*) | LieHighestWeight §8.5 | yes, at this head ("8.5 The formally real Albert supplier") | yes: carrier, coordinate product, `IsCommJordan`, power associativity, trace and determinant cubic, as in the previous review | its README changed by 4 lines since `5ec944d`, none in Layer 8 |
| §6.4 (*Needs:*) | CompactQuantumMetricSpaces §0.2 | yes ("0.2 Positive maps and states") | yes, as in the previous review | only its generated status files changed |

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.1 *In Tau Ceti:* line at the new pin (`npowRec_add`, `commute_mulLeft_npowRec`): `x^(m+n) = x^m ∘ x^n`, no 2-torsion | `Herm_2(ℝ)`, `x = diag(1,2)`, `m = 1`, `n = 2`; `ℝ`, `x = 2` | `x³ = diag(1,8)`; `x ∘ x² = diag(1,2)·diag(1,4) = diag(1,8)`. `ℝ`: `8 = 2·4`. Pin: `npowRec (m + n) x = npowRec m x * npowRec n x` under `IsSMulRegular J 2` | holds; declarations present at the new pin with these statements | none |
| Peirce contract at the new pin (`isInternal_peirceSpaces`): the three Peirce spaces of an idempotent form an internal direct sum | `Herm_2(ℝ)`, `c = E₁₁`; `c = 0` | `J_1 = ℝE₁₁`, `J_½ = ℝ(E₁₂+E₂₁)`, `J_0 = ℝE₂₂`: `1+1+1 = 3 = dim`. `c = 0`: `J_0 = J`, others `0` | holds; `peirceLinearEquiv` still absent at the pin, as the contract says | none |
| Description: "2422 editorial and 48 strengthened", "91 READMEs and 15 `Suggested.lean` files" | the record file and the diff against `main` | record: 48 section entries, all strengthened; 85 roadmap entries, all editorial, section counts summing to 2422; `2422 + 48 = 2470`. Diff: 91 `README.md`, 15 `Suggested.lean`, plus the record | counts agree | none |
| Description: §6.3 "(**strengthened**)" and `simple_rank_one` without simplicity | record entry `EuclideanJordanAlgebras.6.3`; the Lean binders; `ℝ`, `ℝ²` | record: kind strengthened. Lean: hypothesis `hr : rank J = 1` only. `ℝ`: rank 1, identity map. `ℝ²`: rank 2, excluded | description agrees with the head | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `5ec944d`.

- Change since `5ec944d`: in the folder, `STATUS.md` and `PROGRESS.md` only (generated files that `main` has, brought in by the merge); `README.md`, `Suggested.lean`, `metadata.toml` identical. The merge moved the Tau Ceti pin (`f98bd9c` to `9843f4f`).
- Library declarations opened at the new pin: 16 named in the README (the four of `TauCeti/Algebra/Jordan/PowerAssoc.lean`; `peirceSpace`, `peirceOne`, `peirceHalf`, `peirceZero`, `isInternal_peirceSpaces` in `Peirce.lean`; `mulTrace`, `traceForm`, `traceForm_comm`, `traceForm_assoc`, `traceForm_derivation` in `TraceForm.lean`; `jordanInnerDerivation`; the `IsCommJordan (CompactAlbertAlgebra R)` instance in `TauCeti/Algebra/AlbertAlgebra/Compact/Jordan.lean`): all present.
- Source locators checked: 0 new; no passage of the README changed, so the seeded sample falls in no changed text.
- Cross-roadmap citations resolved: LieHighestWeight §8.5, CompactQuantumMetricSpaces §0.2, QuantumFoundations §§1.6, 1.8, 2.1, 2.3 (all present at this head).
- Dependency check: `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all pass at this head (one note on the bare `import Mathlib`, not a remark). Elaboration: 30 warnings, all `declaration uses sorry`; no error.
- Pull request text: the title describes the pull request as a whole; the entry for this roadmap now names every change the folder has against `main` (§6.3, the Albert Jordan identity, "Koecher's theorem", the *In Tau Ceti:* line of §1.1, the Peirce contract). One other open pull request changes this folder and merges cleanly; this pull request drops no id of this roadmap. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read RieszDistributionsAndFractionalIntegralsOnMatrixCones and ZonalPolynomialsOfMatrixArgument (open), GammaBetaAndLaplaceIntegralsOnMatrixCones and QuantumFoundations (`main`), as in the previous review; the third list is empty; nothing newly shared. The matrix-cone roadmaps take the Jordan structure theory from this roadmap, its owner; QuantumFoundations owns the JB-algebra forms, this roadmap the forms without a norm.

Source independence: changed passages only; no passage of the README or the Lean file changed since `5ec944d`, so 0 passages compared. Largest share: Faraut–Korányi, 25 of 32 locators, not read. Contents not compared again: no layer added, removed or reordered.

Research link: The README's sources tie the roadmap to research. The sequential-product layer is van de Wetering (2020), Proposition 3.9 and Theorem 4.2, in finite dimension. Koecher's theorem of §4.3 is Westerbaan–Westerbaan–van de Wetering (2019), Proposition 36 (read). The faces of §3.5 are those Lourenço (2021) uses for error bounds on symmetric cones.

Scope: mainstream mathematics — Faraut–Korányi, Oxford University Press 1994 (publisher's page) carries the structure theory, symmetric cones, Koecher–Vinberg and classification; Westerbaan–Westerbaan–van de Wetering, EPTCS 287 (2019), read from the paper; van de Wetering, J. Pure Appl. Algebra 224 (2020), venue as the README gives it. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report could be made for this head. The kinds the pull request's record under `goals/fingerprint-changes/` gives for this roadmap's units were not checked.
- Faraut–Korányi, *Analysis on Symmetric Cones*: not read; no legal copy is on record. Its 25 locators lie in text unchanged since `5ec944d`.
- Foulis–Bennett and Gudder–Greechie (§7.1): paywalled; untouched text.
- The journal venue of van de Wetering (2020) was not confirmed on the publisher's page; the arXiv version is the one cited by number.
- The generated `STATUS.md` and `PROGRESS.md` are `main`'s files; their prose was not reviewed.
- The description is long; its sentences about other roadmap folders were not checked here beyond the counts in the table.

## Source issues

- none

## For the human reviewers

- **Not tested.** Faraut–Korányi carries 25 of the 32 locators, and no legal copy was found. This review compared no passage against it; the README did not change since the last review.
- **Ownership.** LieHighestWeight §8.5 plans the Albert-specific spectral decomposition, trace-one primitives and three-element frames. §6.4 here (lines 666–670) derives them as instances of Layers 1–2 and leaves those targets to LieHighestWeight.
