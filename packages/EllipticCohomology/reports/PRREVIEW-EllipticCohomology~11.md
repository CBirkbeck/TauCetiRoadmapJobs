# Review of EllipticCohomology (pull request #5314 at 081d5ca)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines: the folder is as the review of `d8eca89` accepted it, and this round read the pull request's title and description against the head. Every sentence about EllipticCohomology agrees with the head (six new units, the EnhancedDerivedSheaves supplier subsection, Lurie in the References, the same-height restriction of E2 item 6, the operadic left Kan extension of E5 item 3), and the title's count of 17 closed declarations matches the tokens the head removes. Accepted, with one small correction: the description does not state the two passages the last commit added to the HermitianKTheoryOfPoincareCategories README. Nothing is left for a human to decide.

## C01 — The description does not state the two passages added to the HermitianKTheoryOfPoincareCategories README for Tau Ceti's modules with involution

A reader of the description learns that the docstring of `HermitianKTheoryOfPoincareCategories/Suggested.lean` "drops invertible coefficients with involution from the carriers they lack", and, for that roadmap's README, only of the deleted subsection *From GeometricTopology*, the Arf algebra and the pins named in "the two existing paragraphs" of *From Mathlib and Tau Ceti*. At this head the README also has, in the existing item §0.1, a new line `*In Tau Ceti:*` naming `TauCeti.ModuleWithInvolution`, `TauCeti.ModuleWithInvolution.IsInvertible`, `TauCeti.Antistructure` and their laws, and, in *From Mathlib and Tau Ceti*, a new paragraph that compares the library's carrier (in `TauCeti.Algebra.Module.Involution`, which the pin has) with §0.1's and says that the dual over `R^op`, the bidual identification and the opposite-ring transport of §0.4 remain targets. The description names every other change to existing text of that README, so this one reads as absent.

A sentence after the one on the two existing paragraphs would do, for instance: "§0.1 gains an *In Tau Ceti* line naming the library's modules with involution and the declarations for its constructions (i)–(iii) and two Checks, and *From Mathlib and Tau Ceti* gains a paragraph comparing `TauCeti.ModuleWithInvolution` and its `IsInvertible` with §0.1's definition; §0.1's statement is unchanged." This concerns the description only; nothing in the EllipticCohomology folder changes.

## Previous findings

- none to account for: the review of `d8eca89` had no finding, no small correction and no format note; the two corrections it recorded as repaired (the sources of E2 item 6 and the C2.1 sentence in the description) still read as it quotes them.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| E2 item 6, mapping spaces only for objects of the same height (description, Notes for review, "Three claims … removed") | h=2 → h′=1; h=1, k=𝔽_p | Morphisms of FG_p need an isomorphism i^*Γ₀→Γ₀′, so Hom is empty for heights 2 and 1, while a height-two theory maps to a height-one one through its K(1)-localization; at h=1: A=ℤ_p, 𝔾=ℤ_p× | the unrestricted formula would fail; the README (line 727) restricts as the description says | none |
| E4.U Check, change of κ̄_S (seeded sample; passage unchanged) | ℤ/8, generator g | 4·5g=20g=4g since 20≡4 mod 8; 4y=4g has solutions g, 3g, 5g, 7g (4 of 8) | holds (lines 1330–1334) | none |

The rows for all other statements stand as in the previous review, of `d8eca89`.

No table of supplier citations: no section of the folder changed since `d8eca89`.

- Folder since `d8eca89`: 0 changed lines; against the merge base 314 insertions, 0 deletions, one heading added (`### From TauCetiRoadmap.EnhancedDerivedSheaves`), no layer removed or retitled, no Lean declaration changed.
- Title and description against the head: 15 distinct `gap:` slugs leave the ten READMEs; with `all-height-morava-realization` declared by two consumers and `elliptic-spectral-affineness` leaving ChromaticHomotopyTheory while GeneralAlgebraicKTheoryPartII keeps it, that is 12+1+2 citations and 2 stated in ChromaticHomotopyTheory §5.0, 17 as the title says. The table's new units sum to 19 in 5 suppliers (7+2+6+2+2). The diffstat has 10 READMEs and 4 `Suggested.lean` files, each described.
- Description sentences on this folder checked at the head: E2 item 6 (lines 705–761: Goerss Theorem 3.6, Lurie Theorem 5.0.2 and Remarks 5.0.6–5.0.7, same height), E3 item 1, E5 items 1–3 (item 3: one-colour ∞-operad, operadic left Kan extension, line 1921), E6 item 1; Lurie in the References (line 2338); the README does not cite StableHomotopyKTheory, whose §7.31 needs EllipticCohomology E4.A; EnhancedDerivedSheaves does not name EllipticCohomology; ChromaticHomotopyTheory §5.0 needs E1–E3 and E4.A.
- Files changed outside the folder since `d8eca89`: the docstring of `ChromaticHomotopyTheory/Suggested.lean` (stated in the description) and the HermitianKTheoryOfPoincareCategories README (C01).
- Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed for this folder. Elaboration of `TauCetiRoadmap/EllipticCohomology/Suggested.lean`: two `sorry` warnings (lines 52, 63) and nothing else; the file is unchanged, so the one-tactic probe was not rerun.
- Library: `TauCeti/Algebra/Module/Involution.lean` exists at the pin (for C01).
- Overlap check: read BordismFormalGroups, StringOrientation, GeneralAlgebraicKTheoryPartII; as in the previous review, Lubin–Tate deformations belong to BordismFormalGroups §5.5 (cited), R-lines and Thom R-modules to this roadmap, the faithful Galois extension TMF[1/N]→TMF(N) to ChromaticHomotopyTheory §5.1. No id this README cites is dropped by an open pull request, this pull request drops none, and the description names the tree-wide pull requests that also edit this README and says that whichever merges second takes `main` in.

Source independence: 0 passages compared (changed passages only: the folder did not change); largest share Carrick–Davies–van Nigtevecht, about 27 of about 115 source mentions, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: E2.6 is the Goerss–Hopkins–Miller theorem (Goerss 2009, Theorem 3.6; Lurie 2018, Elliptic Cohomology II, Theorem 5.0.2); E3.1 and E6.1 are the K(2)-local descriptions of TMF at 3 and 2; the roadmap's goals are the Carrick–Davies–van Nigtevecht Gap Theorem (2024) and the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

## Not verifiable

- Sources were not reopened: no passage of the folder changed, and the sample E4.U lies in unchanged text whose source check (Carrick–Davies–van Nigtevecht Propositions 5.4, 5.9, Lemma 5.7, Notation 5.10, Corollary 5.11) is that of the earlier full review.
- The description's reasons for the 10 declarations it leaves open, and its notes on the other nine folders, were read only for consistency of counts and for the sentences that name EllipticCohomology; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
