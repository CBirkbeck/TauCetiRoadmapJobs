# Review of GL2ModularityLifting (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `6dc83a9`, in which the pull request's title and description were read against this head. The folder is unchanged, and every sentence of the title and description that bears on it agrees with the head. There are no findings and no small corrections; one format note is carried, not blocking. Nothing is left for a human to decide beyond the two deferred findings already on record.

## N01 — In the needs lines of §§7.1 and 7.2 the quoted title belongs to a section, not to the layer cited

Carried from the previous reviews; the lines are unchanged (lines 1743 and 1765). They read "AlgebraicModularFormsAndSerreWeights Layer 7, “S-type and modularity predicates”". Layer 7 of that roadmap is titled "Residual modularity and the classical target"; "S-type and modularity predicates" is its §7.5, which is what the two propositions use. "AlgebraicModularFormsAndSerreWeights §7.5, “S-type and modularity predicates”" would match the heading.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- N01 — not repaired: lines 1743 and 1765 still read "Layer 7, “S-type and modularity predicates”"; written again above as a format note.

The previous report raised no finding (R-numbered) and no small correction. The folder did not change, so no repair could introduce a problem.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.19 at `p=5`, as the description puts it: hypothesis "narrower than Breuil–Diamond's" | `ρ̄(G_F)=GL₂(𝔽₅)`; projective image `P=PGL₂(𝔽₅)≅S₅` with `√5∈F`; `P=PSL₂(𝔽₅)≅A₅` | `GL₂(𝔽₅)`: `[F(ζ₅):F]=4`, image of `G_{F(ζ₅)}` is `SL₂(𝔽₅)`, projective order 60: both fail. `S₅`, `[F(ζ₅):F]≤2`, sign character ≠ that of `F(ζ₅)`: image over `F(ζ₅)` is `S₅`, order 120≠60: theirs holds, README's fails. Normaliser of `PSL₂(𝔽₅)` is `PGL₂(𝔽₅)`, so theirs failing forces `P∈{A₅,S₅}` | README's hypothesis implies theirs and is strictly narrower; description, §5.19 and its second Check agree | none |
| §0.1 against the two declarations the description names | names and namespaces at the pin | both in `TauCeti/RepresentationTheory/Character/OddInvolution.lean`: `TauCeti.exists_continuous_isSemisimpleRepresentation_character_eq_of_odd_involution`, `Representation.nonempty_equiv_of_character_eq_of_odd_involution`; `Suggested.lean` declares 0 theorems | description's sentence holds | none |

The diff changes no statement; the rows for the other statements stand as in the previous review, of `6dc83a9`.

No section changed, so no citation table is owed; the citations the description's sentences rely on were resolved at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.19 | SerreWeightAndLevelOptimisation §6.9 | yes: "6.9 Quaternionic level raising" | yes | unchanged |
| §5.19, §5.21 | LocalGaloisDeformationRings §§3.4, 3.9, 8.8 | yes: fixed-type potentially semistable rings; dimension and generic regularity; rings away from `p` | yes | unchanged |
| §5.22 | LocalGaloisDeformationRings §§5.6, 8.1, 8.13 | yes: §5.6 and §8.13 semistable weight-two lifts/rings at `p`; §8.1 smooth resolutions | yes; §5.22 says they cover unramified K only, as the description does | unchanged |
| §5.20 | GlobalGaloisDeformations §§5.1–5.2, 5.6 (and §5.7 by contrast) | yes | yes | unchanged |

- Changed passages: none in the folder (0 insertions, 0 deletions since `6dc83a9`). Against the merge base: 4 headings added (§§5.19–5.22), none removed, no layer removed or retitled, 1 Lean declaration removed (`odd_involution_descent`, proved at the pin and named in §0.1).
- Pull request text, read against this head. Title: "45" = 25 + 2 + 1 + 17 of the second bullet. "35 new units in 16 supplier roadmaps": the table has 16 rows summing to 35 (1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1). "README files (24) and eight Lean files": the diff against main has 32 files, 24 READMEs and 8 Lean files, all in the 24 folders the pull request names. For this folder: the table row "§§5.19–5.22" matches the four added headings; EllipticCurveModularityTotallyReal has no gap token left, cites §5.19 at its §2.2 (lines 621, 684) and §5.3 at its §2.4 (lines 802, 845), with §2.2's alternative (b) citing §§5.1, 5.3, 5.6, 5.7, 5.20, 5.22; the sentence on `Suggested.lean` holds (no declaration, the docstring names the two theorems). The description's later bullet on §§5.19–5.22 (after the cut of the quoted copy, read from the pull request) agrees with §§5.19–5.22 as they stand, including the two-adder note for SmoothRepresentationsOfLocalGroups §SR.5.4.
- Library declarations opened at the pin: 4 (the two of §0.1 above; `TauCeti.ClassFieldTheory.eulerCharacteristic_mixed` in `TauCeti/NumberTheory/ClassFieldTheory/Local/EulerCharacteristic/Theorem.lean`, `tateDualityPairing_perfect_mixed` in `.../Local/Duality/Perfect.lean`, named by §5.22).
- Cross-roadmap citations resolved: 4 rows above, 11 section headings opened; the citation search over main and the open heads lists none as missing. Three names it could not find in the libraries (`HeckeGaloisDatum.classifying_unique`, `.classifying_surjective`, `.mem_of_points`) are names of GlobalGaloisDeformations §§6.7–6.8, attributed to it in the text and present in its README.
- Seeded sample: none of the fifteen targets falls in a changed passage (there is none); no source locator was read again.
- Dependency check: `depcheck: 27 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The pull request changes nothing outside the 24 folders it names as its own (the files that differ from `6dc83a9` outside them come from merging main).
- The automatic checks all pass on this head. `lake env lean` on `Suggested.lean`: exit 0, no error, no warning (no declaration, so no `sorry`, no signature to compare and nothing for the one-tactic probe).

Headline theorems: unchanged from the previous review; the one headline statable at the pins (§0.1) is proved at the pin and not restated, and the docstring names the others and the carriers they lack.

Overlap check: read ClassicalSerreModularity, SerreModularityByCompatibleSystems, CompletedCohomologyAndLocalGlobalCompatibility, PotentialModularityAndCompatibleSystems and PotentialAutomorphyInfrastructurePartII as in the previous reviews; nothing shared, the folder being unchanged. The one other open pull request that changes this folder merges cleanly; no cited id is dropped by an open pull request and this one drops none. The id SmoothRepresentationsOfLocalGroups §SR.5.4, which this pull request and another open one both add, is stated in the description with "the second to merge renumbers its addition and its citations".

Source independence: changed passages only: 0 passages (the folder did not change), so none compared; no layer is added, removed or reordered, so the contents were not compared; the largest share of the locators is kw2, as in the earlier reviews.

Research link: Layers 1–6 are the lifting theorems of Khare–Wintenberger (2009) and Kisin (2009) behind Serre's conjecture. §§5.19–5.22 are Breuil–Diamond's (2014) weight-two theorem with Gee–Kisin's (2014) prescribed-component lifts, which Freitas–Le Hung–Siksek (2015) use for elliptic curves over real quadratic fields. Rests on the README and on the texts read.

## Not verifiable

- Kisin's *Moduli of finite flat group schemes, and modularity* ((3.1.1)–(3.4.11), cited by §5.20) is an author DVI file that the sources service cannot read; nothing read this round rests on it.

## Source issues

- none

## For the human reviewers

- none
