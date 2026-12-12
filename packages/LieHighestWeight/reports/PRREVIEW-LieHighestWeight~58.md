# Review of LieHighestWeight (pull request #5317 at 685601b)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `41262a7`, and of the pull request's title and description against this head. The one small correction of the previous review is repaired correctly: the Layer 3 paragraph on central finiteness and the matching row of Scope and ownership now name `Subalgebra.centerAlgebra` with Mathlib's `Subalgebra.toAlgebra`, which are the declarations the pin has and which do give a subalgebra of the centre its algebra and scalar-tower structure. The title and description agree with the head. Accepted; two format notes carried over, none blocking. Nothing is left for a human to decide.

## N01 — §9.4 still gives no source locator; the README's own Etingof, *Representations of Lie Groups*, Theorem 14.1 (pp. 70–71) with Remark 14.2 (p. 71), already cited in §§7.1 and 9.2, could stand at the two claims.

## N02 — The Tau Ceti declarations of §9.4's *Needs:* line still do not appear under `### From Tau Ceti` in the supplier contracts, where Layer 9's other native inputs are listed.

## Previous findings

The previous review, of `41262a7`, left no finding (no R01); its other remarks are accounted for here.

- C01 (two Layer 3 instance names absent from the pin) — repaired: "`Subalgebra.centerAlgebra` (`TauCeti/Algebra/Subalgebra/Center.lean`), with Mathlib's `Subalgebra.toAlgebra` and Mathlib's scalar-tower instances for subalgebras, supplies the algebra and scalar-tower structure"; the Scope and ownership row likewise.
- N01 (no source locator in §9.4) — not repaired: written again as N01.
- N02 (§9.4's declarations absent from `### From Tau Ceti`) — not repaired: written again as N02.

## Verified sound

### Adversarial table

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 3: `Subalgebra.centerAlgebra` with `Subalgebra.toAlgebra` gives `Algebra S A` for `S ≤ center R A` | scratch elaboration, `R` commutative ring, `A` ring | `Algebra S A` found by instance search; it equals `Subalgebra.toAlgebra S` by `rfl` | names and claim correct | none |
| same paragraph: Mathlib's subalgebra instances give the scalar tower | same scratch file | `IsScalarTower R S A` found by instance search, which is the hypothesis `[IsScalarTower R S A]` of `moduleFinite_of_isIntegral_of_span_eq_top` | correct | none |
| the Remark the names serve: `U(L)` finite over a central `R` given monic relations | `L = K` abelian, `U(L) = K[t]`, `R = K[t²]` | `t` satisfies `X² − t²`, monic of degree 2 over `R`; `K[t] = R ⊕ R·t`, rank 2, finite | holds | none |
| same, degree-0 relation excluded | `R = K`, `L = K` | no monic relation of positive degree for `t` over `K`; `K[t]` is not finite over `K`; a degree-0 "relation" would be `1 = 0` | exclusion needed and stated | none |
| old names | search of pinned Tau Ceti and Mathlib | `centralSubalgebraAlgebra`: 0 occurrences; `centerAlgebra` declared in `TauCeti/Algebra/Subalgebra/Center.lean`; `Subalgebra.toAlgebra` in Mathlib `Algebra/Algebra/Subalgebra/Basic.lean` | repair names what exists | none |
| Scope and ownership row for the former `module_finite_of_central_monic_relations` | the pinned theorem's binders | `(S) [CommRing S] [SMul R S] [Algebra S A] [IsScalarTower R S A]`: `S` any central scalars, instantiated by the two named instances | row true | none |

The rows of the previous review for untouched statements stand as in that review, of `41262a7`.

### Supplier citations of the changed text

The changed lines cite no other roadmap; they name library declarations only (table above).

### Counts

- Source locators: none in the changed passages; the seeded sample's targets lie in untouched text, read by the earlier reviews.
- Library declarations opened at the pin: `Subalgebra.centerAlgebra`, `Subalgebra.centerAlgebraIsCentral` and the `CentralSubalgebra` section of `TauCeti/Algebra/Subalgebra/Center.lean`; `moduleFinite_of_isIntegral_of_span_eq_top` in `TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Finite.lean`; Mathlib `Subalgebra.toAlgebra`.
- Record: against the merge base the folder has 77 insertions and 4 deletions (the four deleted lines are the two corrected sentences), 0 headings removed, 1 added (§9.4); no layer removed, retitled or added; no Lean declaration changed.
- Cross-roadmap citations: none in the changed lines. AdoIwasawa on main (not part of this pull request) still writes the absent name `Subalgebra.centralSubalgebraAlgebra` in three places.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged): 15 `sorry` warnings, nothing else.
- Outside the folder: against the base, only the six other folders the pull request owns change.
- Title and description against this head: "Tau Ceti names corrected in two LieHighestWeight sentences" and the note that they "now name `Subalgebra.centerAlgebra` with Mathlib's `Subalgebra.toAlgebra`, and the paragraph credits the scalar tower to Mathlib's instances" agree with lines 442–444 and the Scope and ownership row; §9.4 "(token kept)" agrees with AutomorphicFormsOnReductiveGroups on main; LieGroups' new unit is §5.6 at this head as the description says; 7 README files and 11 closed declarations (6 + 5) agree with the diff. No sentence is contradicted and no change to this folder is left unstated.

Overlap check: read LieHighestWeightPartII, AdoIwasawa, ClassicalGroups; nothing shared. Seven open pull requests also change this folder; all merge cleanly with this head and the description states the order.

Source independence: changed passages only; 2 passages compared (the Layer 3 sentence and the Scope and ownership row), which carry library names and no source wording, with 0 sources, none shared; largest share EtingofRepresentationsLieGroups, about 13 of about 45 locators by a pattern count; contents not compared, since no layer is added, removed or reordered.

Research link: §9.4 is Harish-Chandra's parametrization of the characters of `Z(U(𝔤))` for reductive `𝔤` (Etingof 2024, Theorem 14.1 and Remark 14.2), which AutomorphicFormsOnReductiveGroups §2.2 uses for infinitesimal characters of Harish-Chandra modules of real reductive groups; this rests on the README's consumer sentence, that roadmap's §2.2 and the Etingof text.

## Not verifiable

- Nothing in the changed passages. HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry are cited only in untouched text and are settled as uncertified.

Automatic checks set aside as false positives: the report of elaborated signatures says that two declarations look to have lost a section binder (`invariantForm_isSymm_iff_tits_sign`, `serreLift_injective_of_base`); as the earlier reviews found, both elaborated types contain the hypothesis, written `LieModule.IsTriangularizable K ↥H L`, and the file is unchanged since.

## Source issues

- none

## For the human reviewers

- none
