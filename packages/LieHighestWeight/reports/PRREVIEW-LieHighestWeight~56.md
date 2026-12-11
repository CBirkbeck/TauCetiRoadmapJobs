# Review of LieHighestWeight (pull request #5317 at 41262a7)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 17 lines of §9.4 changed since `56ea216`, and of the pull request's title and description against this head. Both small corrections of the previous review are repaired correctly: the highest-weight item now holds over any field of characteristic zero with a splitting Cartan subalgebra of `[L,L]`, which is exactly the generality of the pinned declarations it names, and the orbit item says that its `χ_λ` is §7.1's `χ_(λ−ρ)`. The title and description agree with the head. Accepted; one small correction (two library names in §3 that the pin does not have) and two format notes carried over, none blocking. Nothing is left for a human to decide.

## C01 — Two instance names in Layer 3 are not declarations of the pinned Tau Ceti, so a reader who searches for them finds nothing

In the paragraph on module-finiteness over central scalars (lines 442–444), "`Subalgebra.centralSubalgebraAlgebra` with `Subalgebra.isScalarTower_centralSubalgebraAlgebra` (`TauCeti/Algebra/Subalgebra/Center.lean`) supply the algebra and scalar-tower structure of a subalgebra of the center". Neither name occurs in the pinned Tau Ceti or Mathlib. The file named declares `Subalgebra.centerAlgebra` (the whole centre acting by inclusion) with `Subalgebra.centerAlgebraIsCentral`, and its module docstring says that a subalgebra of the centre gets its structure from that instance through Mathlib's `Subalgebra.toAlgebra`. This text is not part of the pull request's change and touches no stated result.

The sentence would be right as: `Subalgebra.centerAlgebra` (same file), with Mathlib's `Subalgebra.toAlgebra` and its scalar-tower instances, supplies the algebra and scalar-tower structure of a subalgebra of the centre.

## N01 — §9.4 still gives no source locator; the README's own Etingof, *Representations of Lie Groups*, Theorem 14.1 (pp. 70–71) with Remark 14.2 (p. 71), already cited in §§7.1 and 9.2, could stand at the two claims.

## N02 — The Tau Ceti declarations of §9.4's *Needs:* line still do not appear under `### From Tau Ceti` in the supplier contracts, where Layer 9's other native inputs are listed.

## Previous findings

The previous review, of `56ea216`, left no finding (no R01); its other remarks are accounted for here.

- C01 (two meanings of `χ_λ`) — repaired: "In this section `χ_λ` thus carries the `ρ`-translated label: for semisimple `L` it is the character that §7.1 writes `χ_(λ−ρ)`".
- C02 (algebraic closure on the highest-weight item) — repaired: "Let `K` be a field of characteristic zero … assumed only to be splitting"; the orbit item opens "Let `K` be algebraically closed."
- N01 (no source locator in §9.4) — not repaired: written again as N01.
- N02 (§9.4's declarations absent from `### From Tau Ceti`) — not repaired: written again as N02.

## Verified sound

### Adversarial table

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §9.4 set-up, now over any characteristic-zero `K` with splitting `H_s` | header of the pinned `CentralCharacter/Reductive/Basic.lean` | `[Field K] [CharZero K]`, `[IsTriangularizable K H (derivedSeries K L 1)]`; `reductiveCentralCharacter` and its `_symm_tmul` precede the `[IsAlgClosed K]` line | README hypotheses equal the library's | none |
| highest-weight item without algebraic closure | pinned inputs of its route | `IsAlgClosed` occurs 0 times in `Verma/Reductive.lean` and `Reductive/Enveloping/Center.lean`; the highest-weight-vector lemma's file avoids it by construction | item holds at stated generality | none |
| same, over `K = ℚ` | `gl₂(ℚ)` on `ℚ²`, `v = e₁`, diagonal Cartan (split) | `C e₁ = (1 + 2 + 0) e₁ = 3 e₁`; `χ_(1,1)(C) = 1² + 2·1 = 3`; `I`: 1 = 1 | holds | none |
| "triangularizable … automatic for `K` algebraically closed" | non-split Cartan `so₂(ℝ) ⊂ sl₂(ℝ)` | `ad` of the generator has eigenvalues `0, ±2i ∉ ℝ`: not triangularizable; over ℂ every finite-dimensional module of a nilpotent algebra is | hypothesis non-vacuous, claim true | none |
| orbit item needs algebraic closure | pinned declarations it names | `reductiveHarishChandraLinearIso`, `reductiveCentralCharacter_eq_iff`, `exists_eq_reductiveCentralCharacter` all after `variable [IsAlgClosed K]` | hypothesis placed where used | none |
| label clause: §9.4 `χ_λ` = §7.1 `χ_(λ−ρ)` | `sl₂`, `λ = 1`; then `λ = 0`, `μ = −2` | §9.4 `χ_1`: highest weight 0, `C = 0`; §7.1 `χ_0`: `C = 0`. §9.4 `χ_0`, `χ_(−2)`: `C = −1`, `3`; §7.1 `χ_0`, `χ_(−2)`: `0`, `0` | clause true; the two readings are now told apart | none |
| label clause: pair-indexed `χ_(λ_z, λ_s)` labelled by the highest weight | `gl₂`, `(c, 1)` | `χ_(c,1)(C) = 1 + 2 = 3`; `χ_λ` for `λ = (c,1)` is `χ_(c,0)`, `C = 0` | true | none |
| orbit theorem with the clause | `gl₂`: `(c,1)`, `(c,−1)`, `(c′,1)` | `C`: `0 = 0`; `I`: `c = c`, `c ≠ c′` | holds as in the previous review | none |
| Layer 3 instance names, lines 442–443 | search of the pinned Tau Ceti and Mathlib | 0 occurrences; `Center.lean` has `Subalgebra.centerAlgebra` and cites Mathlib's `Subalgebra.toAlgebra` | names absent | C01 |

The rows of the previous review for untouched statements stand as in that review, of `56ea216`.

### Supplier citations of the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.4 | LieHighestWeight §7.1 | yes | yes: `χ_λ` labelled by the highest weight, dot action | own section |
| §9.4 | LieHighestWeight §9.2 | yes | yes: Cartan `H_s` with base over a characteristic-zero field, centre equivalence, `HC_lin` under algebraic closure | own section |

### Counts

- Source locators: none in the changed passages; the seeded sample's §9.4 target carries no locator (N01), and its other targets lie in untouched text.
- Library declarations opened at the pin: the 13 of the *Needs:* line, in `CentralCharacter/Reductive/Basic.lean`, `CentralCharacter/Reductive/Points.lean`, `CentralCharacter/Basic.lean`, `HighestWeight/Verma/Reductive.lean`, `Reductive/Enveloping/Center.lean` under `TauCeti/Algebra/Lie/`, each checked for where `IsAlgClosed` enters; and `TauCeti/Algebra/Subalgebra/Center.lean`.
- Record: against the merge base the folder has 73 insertions and 0 deletions, 0 headings removed, 1 added (§9.4); no layer removed, retitled or added.
- Cross-roadmap citations: the changed lines cite none; the consumer sentence on AutomorphicFormsOnReductiveGroups §2.2 is unchanged.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged): 15 `sorry` warnings, nothing else.
- Outside the folder: only the six other folders the pull request owns change; nothing else.
- Title and description against this head: 7 new units in 5 suppliers (§§7.10, 7.11, 5.5, 6.10, 9.4, 4.10, 0.4) and 7 README files agree with the diff; for this folder, "§9.4 … AutomorphicFormsOnReductiveGroups (token kept)" agrees with that roadmap on main, which still declares the request, and the shared-folder order is stated. No sentence is contradicted and no change to this folder is left unstated.

Overlap check: read LieHighestWeightPartII, AdoIwasawa, ClassicalGroups; nothing shared. The LieGroups §5.5 that several open pull requests also add is another folder's and is stated in the description.

Source independence: changed passages only; 2 passages compared (the set-up sentence and the label clause) with 1 source (EtingofRepresentationsLieGroups Theorem 14.1, Remark 14.2), none shared; largest share EtingofRepresentationsLieGroups, about 13 of about 45 locators by a pattern count; contents not compared, since no layer is added, removed or reordered.

Research link: §9.4 is Harish-Chandra's parametrization of the characters of `Z(U(𝔤))` for reductive `𝔤` (Etingof 2024, Theorem 14.1 and Remark 14.2), which AutomorphicFormsOnReductiveGroups §2.2 uses for infinitesimal characters of Harish-Chandra modules of real reductive groups; this rests on the README's consumer sentence, that roadmap's §2.2 and the Etingof text.

## Not verifiable

- Nothing in the changed passages. HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry are cited only in untouched text and are settled as uncertified.

Automatic checks set aside as false positives: the report of elaborated signatures says that two declarations look to have lost a section binder (`invariantForm_isSymm_iff_tits_sign`, `serreLift_injective_of_base`); as the previous review found, both elaborated types contain the hypothesis, written `LieModule.IsTriangularizable K ↥H L`, and the file is unchanged since.

## Source issues

- none

## For the human reviewers

- none
