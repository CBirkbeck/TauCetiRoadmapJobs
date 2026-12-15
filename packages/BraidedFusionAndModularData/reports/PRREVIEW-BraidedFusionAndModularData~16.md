# Review of BraidedFusionAndModularData (pull request #5627 at 33d2707)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `33d2707`, which this time reads the pull request's title and description against the head: accepted. Every sentence of the description that concerns this folder agrees with the head (§3.3 and its general-field Lean block added, the complex declarations kept, no section removed, the `SL₂(ℤ)` presentation of §3.2 now consumed from the pinned Tau Ceti, the order against the other open revision of this README stated). No finding, no small correction, no format note; the two facts for a human are unchanged.

## Previous findings

- none: the previous report, of the same head `33d2707`, had no finding, no small correction and no format note (its predecessor's N01 was recorded there as repaired).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3 `(S T)³ = τ- S²` (the description's "inverse-twist ST relation") | semion, `S=[[1,1],[1,−1]]`, `T=diag(1,−i)` | `(ST)³ = (2−2i)·I`; `τ- = 1−i`, `S² = 2I`, product `(2−2i)·I` | equal; with forward twists `τ+ = 1+i` gives `(2+2i)I ≠ (ST)³`, so the convention is pinned | none |
| §3.3 fusion-character identity (description's "fusion-character … statements"; `GeneralField.verlinde_diagonalization`) | semion `i=j=a=1`; `Rep(C₂)` `i=j=a=s` | semion: left `N_11^0 S_01 = 1`, right `S_11²/d_1 = 1`; `Rep(C₂)`: left `S_0s = 1`, right `1·1/1 = 1`, `det S = 0` | holds without invertibility, as the description's "pre-modular" says | none |
| §3.3 `S⁴ = D² I` (description's "S fourth power") | semion; pointed `C₃` | semion: `S² = 2I`, `S⁴ = 4I = D²I`; `C₃`: `S² = 3E`, `E² = I`, `S⁴ = 9I` | equal | none |
| §3.2 as described: presentation consumed, not proved | pinned `TauCeti.ModularGroup.slPresentation`, `slLift` | `slPresentation : PresentedGroup slRelators ≃* SL(2, ℤ)`; `slLift a b (a⁴=1) (a²=b³)`, with `slLift_S`, `slLift_R` (`R = S T`) | the item stays in §3.2 and names the declarations; the README's "second presented generator `r=st`" matches | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `33d2707`; the folder is byte-identical to the one it read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3 | this roadmap §0.1 | yes | yes | unchanged since the previous review |
| §3.3 | PivotalSpherical §§2.1, 6.9, 10.1 | yes, on main | yes | unchanged since the previous review |

- The description against the head, sentence by sentence for this folder: "adds §3.3 … and its general-field Suggested block" (1 heading added, 15 declarations added under `GeneralField`, 8 of them sorried theorems); "original complex declarations are retained" (0 declarations removed or restated); "keeps every original section" (0 headings removed, the 4 layers of the merge base kept); §3.2 presentation (table above); "ModularCategoryCongruenceAndGalois §0.1 and Layer 4 consume" §3.3 (its README cites §3.3 in §0.1 and in Layer 4's text and *Needs:* line); "Only the README changes" in the last commit (the Lean file is unchanged between `25678e3` and `33d2707`); pins "TauCeti f98bd9c, Mathlib 9a422c5 and Lean 4.37.0-rc1" (the manifest and toolchain of the head say the same).
- Library declarations opened at the pin, 5: `TauCeti.ModularGroup.slPresentation`, `TauCeti.ModularGroup.slLift` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`), `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`), `TauCeti.globalDim_ne_zero` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`), Mathlib `card_algHom_le_finrank` (`Mathlib/LinearAlgebra/FreeModule/Finite/Matrix.lean`): the description's "existing nonzero-dimension, finite-algebra character bound and modular-group presentation declarations" all exist.
- Source locators: none newly checked; no passage changed, and the seeded sample stands as verified in the earlier reviews of the same text.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings, 0 errors, no other message; no `set_option`.
- Dependency check: `depcheck: 34 roadmaps, 128 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head (one note on the bare `import Mathlib`, not raised). Outside this folder the pull request changes only its own second roadmap, ModularCategoryCongruenceAndGalois.
- The other open revision of this README (BraidedFusionWittAndCores' pull request) conflicts with this head in both files; the description states the order (this one first, the other rebased after), which is what the overlap rule asks for.
- No layer added, removed or reordered since the previous review.

Overlap check: read QuantumGroupModularData, PivotalSpherical, ConcreteFusionCategories, TensorGroupActionsAndEquivariantization (main) as in the previous review and ModularCategoryCongruenceAndGalois (this pull request); the general-field identities and characters of §3.3 are owned here only; nothing shared. BraidedFusionWittAndCores (open) was not read: its head is not among the checkouts given; the description states the order of the two pull requests.

Source independence: changed passages only: 0 passages changed, so none compared; largest share EGNO, all but one of the citing passages (the other is DGNO); contents not compared (no layer added, removed or reordered).

Research link: §3.3 states the modular-category identities of Etingof–Gelaki–Nikshych–Ostrik 2015, §§8.13–8.16, at their own generality; the pull request's second roadmap uses them for the congruence and Galois theorems of Dong–Lin–Ng (its [DLN]). Rests on the README and on EGNO as read.

## Not verifiable

- The description's statements about the hosted build and validation runs, the "consumer receipt" of candidate hashes, and the tools used concern services outside the repository and were not checked.
- The description's sentence that the other open revision adds "§§0.3 and 4.1–4.3" was not checked: that head is not among the checkouts given.
- The description's sentences about ModularCategoryCongruenceAndGalois (level, rationality, signed permutations, uniform-exponent binders, sources read) belong to that folder's own review and were not checked here beyond its citations of §3.3.
- Ownership against open pull requests other than those named in the overlap line was not checked.

## Source issues

- none

## For the human reviewers

- **Scope / sources.** All but one of the README's source locators are to one textbook (EGNO 2015), read from an author's copy; the other is DGNO, arXiv:0906.0620, Proposition 3.7.
- **Authorship.** The README (lines 22–25) states that drafting was AI-assisted; the description names further tools.
