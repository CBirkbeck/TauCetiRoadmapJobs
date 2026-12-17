# Review of LieHighestWeight (pull request #5317 at 3c6d6ec)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `685601b`, and of the pull request's title and description against this head. The one changed sentence, in Layer 3, now cites the commutative weight-Rees families as "GroebnerGeometry Layer 4" instead of "GroebnerGeometry G4"; it arrived by the merge of main, is identical to main's text, and resolves: GroebnerGeometry's Layer 4 is the layer on Rees algebras of weight filtrations and that roadmap maps its former label G4 to Layer 4. The previous review left no finding and none arises. Accepted; two format notes carried over, none blocking. Nothing is left for a human to decide.

## N01 — §9.4 still gives no source locator; the README's own Etingof, *Representations of Lie Groups*, Theorem 14.1 (pp. 70–71) with Remark 14.2 (p. 71), already cited in §§7.1 and 9.2, could stand at the two claims.

## N02 — The Tau Ceti declarations of §9.4's *Needs:* line still do not appear under `### From Tau Ceti` in the supplier contracts, where Layer 9's other native inputs are listed.

## Previous findings

The previous review, of `685601b`, left no finding (no R01); its other remarks are accounted for here.

- N01 (no source locator in §9.4) — not repaired: §9.4 is unchanged and names no source; written again as N01.
- N02 (§9.4's declarations absent from `### From Tau Ceti`) — not repaired: that subsection names neither `TauCeti.reductiveCentralCharacter` nor `TauCeti.ReductiveVermaModule`; written again as N02.

## Verified sound

### Adversarial table

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 3, line 584: the noncommutative Rees carrier of `U(L)` is distinct from the commutative weight-Rees families of GroebnerGeometry Layer 4 | `L` with `[x,y]=y`; GroebnerGeometry §4.1's `weightReesFamily w A` | Rees algebra of the PBW filtration: `j(x)j(y) − j(y)j(x) = ħ j(y) ≠ 0`, noncommutative. `weightReesFamily w A` is a subalgebra of `k[t][x]`: commutator 0 | distinct, as stated | none |
| same sentence, abelian `L = K` | `U(L) = K[t]`, Rees algebra `K[ħ][ħt]` | commutative here, but built from the degree filtration of an enveloping algebra, not from a weight on a polynomial subalgebra with chosen `w`; carriers still differ in type | sentence claims distinct carriers, not non-isomorphism: holds | none |
| the citation "GroebnerGeometry Layer 4" | GroebnerGeometry on main and in this branch | heading `## Layer 4: Rees algebras and flat initial families`, §4.1 "Weight filtrations and their Rees algebras"; table row `G4 → Layer 4` in its Scope and ownership | resolves, same subject as the former label | none |

The rows of the previous review for untouched statements stand as in that review, of `685601b`.

### Supplier citations of the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 (Rees zero-fibre bracket, line 584) | GroebnerGeometry Layer 4 | yes, on main: `## Layer 4: Rees algebras and flat initial families` | yes: §§4.1, 4.5 define `weightReesFamily`, a commutative family over `k[t]` | a contrast, not a supplier: nothing is consumed; GroebnerGeometry is not part of this pull request |

### Counts

- Source locators: none in the changed passage; the seeded sample's targets lie in untouched text, read by the earlier reviews.
- Library declarations opened at the pin: none needed; the changed line names no library declaration.
- Cross-roadmap citations resolved: 1 (GroebnerGeometry Layer 4, its heading, §4.1 and its former-label table).
- Record: against the merge base `54914d7` the folder has 77 insertions and 4 deletions, 0 headings removed, 1 added (§9.4); no layer removed, retitled or added; no Lean declaration changed. The changed line is not in the pull request's diff against main: main has the same sentence.
- Dependency check: `depcheck: 39 roadmaps, 136 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged): 15 `sorry` warnings, nothing else.
- Outside the folder: against the base, only the six other folders the pull request owns change (11 files in all, 7 of them README files, as the description says).
- Title and description against this head: the sentences on LieHighestWeight (§9.4, token kept; the two Layer 3 and Scope sentences naming `Subalgebra.centerAlgebra` with `Subalgebra.toAlgebra`) agree with the head; the changed line is main's, so the description has nothing to add. Its shared-folder paragraph names the pin-bump pull request for this folder, "in no fixed order", with the second to merge rebased.

Overlap check: read LieHighestWeightPartII, SpinRepresentations, ClassicalGroups; nothing shared. The open pin-bump pull request now conflicts with this head in this folder's README; the description states the order rule (whichever merges second is rebased onto the first).

Source independence: changed passages only; 1 passage compared (the Layer 3 sentence), which names a roadmap layer and carries no source wording, with 0 sources, none shared; largest share EtingofRepresentationsLieGroups, about 13 of about 45 locators by a pattern count; contents not compared, since no layer is added, removed or reordered.

Research link: §9.4 is Harish-Chandra's parametrization of the characters of `Z(U(𝔤))` for reductive `𝔤` (Etingof 2024, Theorem 14.1 and Remark 14.2), which AutomorphicFormsOnReductiveGroups §2.2 uses for infinitesimal characters of Harish-Chandra modules of real reductive groups; this rests on the README's consumer sentence, that roadmap's §2.2 and the Etingof text.

## Not verifiable

- Nothing in the changed passage. HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry are cited only in untouched text and are settled as uncertified.

Automatic checks set aside as false positives: the report of elaborated signatures says that two declarations look to have lost a section binder (`invariantForm_isSymm_iff_tits_sign`, `serreLift_injective_of_base`); as the earlier reviews found, both elaborated types contain the hypothesis, written `LieModule.IsTriangularizable K ↥H L`, and the file is unchanged since.

## Source issues

- none

## For the human reviewers

- none
