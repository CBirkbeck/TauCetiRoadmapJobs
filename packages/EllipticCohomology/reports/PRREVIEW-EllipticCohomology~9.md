# Review of EllipticCohomology (pull request #5314 at a493cbc)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `963e02f`, whose review accepted it with no finding, so this round read the pull request's title and description against the head. The sentences about EllipticCohomology agree with the folder and with the consumers that cite it, except for one attribution; a second sentence, about what changes in the suppliers, leaves out the edit to existing text of CharacteristicClasses C2.1. Accepted, with two small corrections to the description, no format note, and nothing left for a human to decide.

## C01 — The description says E2 item 6 cites Goerss Theorem 3.6 for the automorphism action; the item deduces the action from Lurie's functor

Under "Statements that are targets resting on a cited source", the description reads: "EllipticCohomology E2 item 6 cites Goerss Theorem 3.6 for the existence of the realizations, the contractible space of marked realizations and the automorphism action". A reader checking the item's sources would look for the action under Goerss's theorem and not find it cited there.

In `TauCetiRoadmap/EllipticCohomology/README.md`, E2 item 6 cites Goerss Theorem 3.6 for existence (lines 721–722) and Theorem 3.6(1) for the contractible space of marked equivalences (line 735), and nothing else of Goerss; the action is obtained by "Restricting the functor to the object (k,Γ₀)" (line 738), the functor being the one cited to Lurie's Theorem 5.0.2 and Remarks 5.0.6–5.0.7. The sentence would be right as: "… cites Goerss Theorem 3.6 for the existence of the realizations and the contractible space of marked realizations, and Lurie, *Elliptic Cohomology II*, Theorem 5.0.2 and Remarks 5.0.6–5.0.7 for the functor on formal-group pairs, from which it deduces the automorphism action, and for the classification of E∞ maps …".

## C02 — The description's account of what changes in existing supplier text leaves out CharacteristicClasses C2.1

The first bullet of "What this does" says that two existing sentences of suppliers and four existing passages of AlgebraicTopology are changed, and that "the other changes to suppliers are entries added to their own lists". At this head the pull request also rewrites existing lines of CharacteristicClasses C2.1: six lines of the README on `main` are replaced, so that the item names `TauCeti.exists_isThomClass_of_two_eq_zero` (mod 2 existence over an arbitrary base, file `MayerVietoris/DirectedUnion.lean`) where `main` names `TauCeti.exists_isThomClass_of_compactSpace` (compact base, `MayerVietoris/Basic.lean`), and its Check says "pinned mod2 existence" for "pinned compact-base existence". This concerns another folder of the pull request, but the sentence is about all five suppliers, EllipticCohomology among them. The repair is one more note under "Notes for review", in the manner of the AlgebraicTopology one: which declaration C2.1 named on `main`, which it names now, and that the item's statement is otherwise unchanged; and "four existing passages of AlgebraicTopology" in the first bullet extended to name the C2.1 passage.

## Previous findings

- none: the review of `963e02f` had no finding, small correction or format note. The points it recorded as repaired stand unchanged, since the folder has no changed line: E5 item 3 over "an ∞-operad with one colour", with no mention of StableHomotopyKTheory in the README; E2 item 6's mapping spaces cited to Lurie Theorem 5.0.2(ii).

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Relation c₄³−c₆²=1728Δ (`ker_aeval_c₄_c₆_Δ`, cited by the description's unchanged-Lean claim) | y²+y=x³ over ℤ | b₂=b₄=b₈=0, b₆=1; c₄=0, c₆=−216, Δ=−27; 0−46656 = 1728·(−27) = −46656 | holds | none |
| E2 item 6, mapping spaces "of the same height" (description, Notes for review) | heights 1 vs 2; (𝔽_p, Ĝ_m) | isomorphisms preserve height: Hom in FG_p empty across heights; Aut(𝔽_p,Ĝ_m)=ℤ_p^×, the Adams operations on p-complete K-theory | README and description agree | none |
| E5 item 3 over a one-colour ∞-operad (description) | O=E₁, X a discrete nonabelian group, trivial map | Thom object R[X], associative, gh≠hg: no commutative structure claimed | README and description agree | none |

The rows for all other statements stand as in the previous review, of `963e02f`.

No section of the folder changed, so no `*Needs:*` citation is re-tabled; the 14 citation rows of the review of `963e02f` stand.

- Pull request text, sentences about this folder checked against the head: six new units (E2 item 6, E3 item 1, E5 items 1–3, E6 item 1) present; 314 insertions, 0 deletions, one heading added (`### From TauCetiRoadmap.EnhancedDerivedSheaves`); Lurie added to References; no occurrence of StableHomotopyKTheory in the README; EnhancedDerivedSheaves does not name EllipticCohomology (0 occurrences); StableHomotopyKTheory §7.31 needs EllipticCohomology E4.A (its README, lines 2705 and 2781).
- Consumers checked against the head: GeneralAlgebraicKTheoryPartII cites E2 item 6 (§§6.1a, 6.3, 8.5, Dependencies of Layers 4, 6, 8), E3 item 1 and E6 item 1 (§8.6), E5 items 1–3 (§§4.31, 4.32, Layer 4 Dependencies); §4.31 has one merged E5 entry and cites StableHomotopyKTheory Layers 3–7; `gap:elliptic-level-three-galois` is still declared there. ChromaticHomotopyTheory §4.2 cites E2.6 and its Scope cites GeneralAlgebraicKTheoryPartII §8.6; its `gap:all-height-morava-realization` is gone.
- Counts in the description: 7+2+6+2+2=19 new units in 5 suppliers; 14+9+10=33 requests; 10 README files changed. All agree with the diff against `main`.
- Changes outside the folder since `963e02f`: AlgebraicTopology, CharacteristicClasses, GeneralAlgebraicKTheoryPartII, GeneralizedCohomology and InverseGaloisAndArithmeticFundamentalGroupsPartII, all folders of this pull request with reviews of their own; no file outside the pull request's ten folders changes.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`.
- Automatic checks: all passed at this head. Elaboration of `TauCetiRoadmap/EllipticCohomology/Suggested.lean`: two `sorry` warnings (lines 52, 63) and nothing else; the file is unchanged, so the one-tactic probe was not rerun.
- Sample E4.U: it lies in no changed passage; the check of the review of `963e02f` (Carrick–Davies–van Nigtevecht Propositions 5.4, 5.9, Lemma 5.7, Notation 5.10, Corollary 5.11) stands.
- Overlap check: read BordismFormalGroups, StringOrientation, GeneralAlgebraicKTheoryPartII; as in the review of `963e02f`, Lubin–Tate deformations belong to BordismFormalGroups F5.5 (cited), R-lines and Thom R-modules to this roadmap, the faithful Galois extension TMF[1/N]→TMF(N) to ChromaticHomotopyTheory §5.1. No other open pull request conflicts in this folder; the description's shared-folder order covers those that change it.

Source independence: 0 passages compared (changed passages only: the folder has none); largest share Carrick–Davies–van Nigtevecht, about 27 of about 115 source mentions, as in the review of `963e02f`; contents not compared (no layer added, removed or reordered).

Research link: E2.6 is the Goerss–Hopkins–Miller theorem (Goerss 2009, Theorem 3.6; Lurie 2018, Elliptic Cohomology II, Theorem 5.0.2); E3.1 and E6.1 are the K(2)-local descriptions of TMF at 3 and 2; the roadmap's goals are the Carrick–Davies–van Nigtevecht Gap Theorem (2024) and the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

## Not verifiable

- Ando–Blumberg–Gepner–Hopkins–Rezk was not opened: the E5 items cite no source and nothing in them changed.

## Source issues

- none

## For the human reviewers

- none
