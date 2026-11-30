# Review of CompositeThetaLiftsAndShortForms (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `9e43b4f`, and a check of the pull request's title and description against this head. Accepted, with no findings and no small corrections. The change rewrites the last clause of one bullet under *Not owned here* so that it describes the *Needs:* line of 3.5 as it is; the new clause is true of that line and of the supplier section it names. Nothing in the title or the description is contradicted by this head. Two format notes are carried from the previous review; neither blocks. The scope and licence questions about the formal proof the family follows remain for the human reviewers.

## N01 — The *Origin:* line of 6.1 uses none of the five forms the family index prescribes.

"this roadmap's own formulation:", which OneSidedPrimeSumBoundsAndAdmissibleData §7.3 uses for a section of the same kind, would fit line 1556.

## N02 — In the *Needs:* line of 6.1 and in the contract from OneSidedPrimeSumBoundsAndAdmissibleData, `N` names a submodule.

Lines 1608–1609 and 1671. Elsewhere in this README `N` is the level prime; `M′`, as in the statement of 6.1, would avoid the clash.

## Previous findings

- The review of `9e43b4f` had no finding (no R01): it accepted with one small correction and two format notes.
- Its C01 (the bullet on ThetaLiftsForDefiniteUnitaryGroups §2.2 misdescribed the *Needs:* line of 3.5) — repaired: "its *Needs:* line takes that case from WeilRepresentationsOnBanachSpacesOfData §9.3 and does not cite §2.2" (lines 1656–1657). The repair introduced no new problem.
- Its N01 and N02 — not repaired; carried under the same numbers.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| *Not owned here*, bullet on ThetaLiftsForDefiniteUnitaryGroups §2.2 (changed lines 1656–1657) | the *Needs:* line of 3.5 (lines 1030–1039); every mention of that roadmap in the README | *Needs:* cites WeilRepresentations §9.3, no background entry; §2.2 named only at lines 1027 and 1653, neither a *Needs:* line | new clause true |
| 3.5 *Needs:* entry against WeilRepresentationsOnBanachSpacesOfData §9.3 (b) (cited by the changed clause) | supplier at this head, lines 2562–2585 | here `Π_{l<k}(1 − q^l αX)·B(f, P^π(q^k αβ⁻¹X)v)`; supplier `(αX; q)_k·B(f, P^π_w(q^kαβ⁻¹X)v)` with `(X; q)_k = Π_{l<k}(1 − q^lX)` | same identity |
| the same, the constants | `α`, `β`, the twisted characters | here `α = χ_a(ϖ_w)q^{n/2}`, `χ_a(x) = a(x/x̄)υ(x)^{−n}`; supplier `α = a_n(ϖ_w)q^{n/2}`, `a_k(x) = a(x/x̄)υ(x)^{−k}` (its line 1323); `β` likewise with `m = n + k` | agree |
| the same, degenerate case | `k = 0` | empty product `1`; both sides `P^ρ(X)B(f, v) = B(f, P^π(αβ⁻¹X)v)`, with `αβ⁻¹ = a(ϖ/ϖ̄)/b(ϖ/ϖ̄)` as `n = m` | consistent |
| "the case of the vacuum datum with unramified characters" (same bullet) | hypotheses of the supplier's §9.3 | supplier: `x ↦ a(x/x̄)`, `x ↦ b(x/x̄)` unramified at `w`, `P^{w}f = f`; the *Needs:* line: `a`, `b` unramified, `f` fixed by the vacuum projection at `w` | same case |
| Description: the sentence on this roadmap | merge-base README against head | base: 0 mentions of AdelicUnitaryGroupsAndAlgebraicModularForms, §2.10, §7.3; head: §6.6 only in 6.1 and its contract; §7.3 in Summary, Conventions, 4.9, Layer 6; §9.3 with §10.7 (b) in 3.5 | description correct |
| Title: "in 22 roadmaps" | folders changed against `main` | 22 folders under `TauCetiRoadmap/ShortGRH/`, this one among them; nothing changed outside them | title correct |

The rows of the previous review for untouched statements stand as in the previous review, of `9e43b4f`.

- Source locators checked against the text: none new; the changed clause carries no source locator.
- Cross-roadmap citations resolved at this head (7): WeilRepresentationsOnBanachSpacesOfData §9.3 (statement and paragraph *In standard terms* read) and §10.7; ThetaLiftsForDefiniteUnitaryGroups §2.2 (on `main`, heading "Split places: Satake parameters and Hecke equivariance"); OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3; AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (at this head and on `main`); ThetaLiftChainsAndTheSeesawIdentity §2.8, §2.10, §2.12.
- The record: unchanged by these 4 lines; against the merge base the head keeps Layers 1–5 and adds Layer 6 with 6.1 (0 headings removed, 2 added).
- The title and description: "no Lean declaration is added, removed or restated" holds for this folder (`Suggested.lean` unchanged against `main`); four `Suggested.lean` files of the family change, the four the description names; no *Needs:* line outside Layer 6 names 6.1.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and no output; the file has the single line `import Mathlib` and declares nothing, so there were no signatures to compare and no one-tactic probe to run.
- Outside the folder since `9e43b4f`: one README of the family, that of CrystallineRepresentationsAndKisinModules, which this README does not cite; it has a review of its own.
- Overlap check: read OneSidedPrimeSumBoundsAndAdmissibleData, ThetaLiftChainsAndTheSeesawIdentity, DeterminantsOfThetaLiftChains (on `main`) and LocalGainOfThetaChains (open); the Hecke-polynomial identity at a split place is owned by WeilRepresentationsOnBanachSpacesOfData §9.3 and its Satake form by ThetaLiftsForDefiniteUnitaryGroups §2.2, both cited here; nothing else is shared with the change.

Source independence: changed passages only; 1 passage compared with 0 sources (the changed clause describes a *Needs:* line of this README and cites no source); largest share [ShortProof], 47 of the 51 pointer lines; no layer was added, removed or reordered by this change, so the arrangement was not compared again.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData, part of the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions; inputs adapt Stepanov's method (Bombieri 1973), Borel 1963, Green 1980 and Benson–Doty 2009. Rests on the README and its References.

## Not verifiable

- The seeded targets (1.3, 1.6, 2.3, 2.4, 2.6–2.9, 3.3, 3.4, 4.2, 4.3, 4.7, 4.8, 5.7) lie in text this change does not touch or affect; under the rules of an incremental re-review they were not re-checked.
- The description is quoted cut off inside its closing list of roadmaps; what follows the cut was not read. Its statement about the counts of the generated umbrella was not recomputed: it concerns no file of this folder.

## Source issues

- none

## For the human reviewers

- Scope: 47 of the README's 51 source pointers go to [ShortProof], an unpublished formal Lean proof in a GitHub repository (`lsernau/grh-lean`, commit `72fead1`), the route this family follows; the four published works are cited for adapted lemmas only.
- Licence: files of that repository were read, in earlier rounds, through the sources service as its owner's page, the class the family's other manifests record; the repository's licence was not checked.
