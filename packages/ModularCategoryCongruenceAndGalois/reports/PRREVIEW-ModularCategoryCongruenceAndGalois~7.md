# Review of ModularCategoryCongruenceAndGalois (pull request #5627 at 33d2707)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is byte-identical to the head the previous review accepted (`994b589`); this round read the pull request's title and description against the head, and re-read BraidedFusionAndModularData §3.3, which this roadmap cites and which changed since. The small correction of the previous review is repaired. There are two small corrections, both to the description (a target of BraidedFusionAndModularData §3.2 is replaced, not preserved; the validation paragraph names an earlier head), and no format note; a licence question and one untested source remain for a human.

## C01 — "It preserves all original sections and mathematical targets" is not true of BraidedFusionAndModularData §3.2

On main, §3.2 of BraidedFusionAndModularData says "prove here the presentation `SL₂(ℤ)=⟨s,t | (st)³=s², s⁴=1⟩` … This is a definite target, not a conditional library assumption", and its scope section says "Section 3.2 here constructs the `SL₂(ℤ)` presentation and its central-extension comparison". At this head §3.2 says "Consume the existing presentation" and names `TauCeti.ModularGroup.slPresentation` and `TauCeti.ModularGroup.slLift` (both exist at the pin, in `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`). So one original target is no longer a target of that roadmap; the description's sentence "The supplier citations use the existing … modular-group presentation declarations" hints at this but the sentence quoted in the title above denies it.

A sentence that would be right: "It keeps every original section; in §3.2 the proof of the `SL₂(ℤ)` presentation is no longer a target, since the pinned Tau Ceti has it (`TauCeti.ModularGroup.slPresentation`), and §3.2 now consumes it." Nothing in ModularCategoryCongruenceAndGalois depends on the wording.

## C02 — The validation paragraph describes an earlier head and does not say which README it means

"Fresh-head hosted CI is pending for `25678e3bb3ed37a31ff0add2f7a879ed655cbaee`" names the commit before the head; the head is `33d2707`, as the description's last paragraph says. In the same paragraph, "The README now explicitly covers the pre-modular fusion-character identity and the general-field transparency criterion" is about `TauCetiRoadmap/BraidedFusionAndModularData/README.md` (§3.3); the README of ModularCategoryCongruenceAndGalois did not change in that commit or since. Naming the roadmap in that sentence and dropping the superseded CI sentence would make the paragraph describe the head.

## Previous findings

The previous review had no finding (R); its one small correction is accounted for here.

- C01 — repaired: "The cumulative PR adds the new ModularCategoryCongruenceAndGalois roadmap and revises the existing BraidedFusionAndModularData roadmap: it adds §3.3 to BraidedFusionAndModularData and its general-field Suggested block".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.1 adapter `S_D = C S`, `Θ = T⁻¹`, `(S_D Θ)³ = p+ S_D²`, against the supplier's `(S T)³ = τ- S²` (§3.3, re-ordered since `994b589`) | semion: `d = (1,1)`, `θ₁ = i`, `S = [[1,1],[1,−1]]`, `C = I` | `(SΘ)² = [[1+i,1+i],[1−i,i−1]]`, `(SΘ)³ = (2+2i)I = p+·S²` with `p+ = 1+i`; supplier side `(ST)³ = (2−2i)I = τ-·S²`, `τ- = 1−i`; `p+p- = 2 = dim` | both hold; `β_D = β_B∘ι` consistent (`ι(t) = t⁻¹ ↦ [T⁻¹] = [Θ]`) | none |
| §3.3 pre-modular identity `Σ_b N_ij^b S_ba = S_ia S_ja / d_a` (now stated before invertibility), used by Layer 4 through §0.1 | symmetric `Rep(C₂)` (`S` all ones, singular); semion `i=j=a=1` | `Rep(C₂)`: left `1`, right `1·1/1 = 1`. Semion: left `N₁₁⁰ S₀₁ = 1`, right `(−1)(−1)/1 = 1` | holds without invertible `S`, as §3.3 now says | none |
| §3.3 transparency criterion (`S` invertible iff unit is the only transparent simple class) | `Rep(C₂)` symmetric; semion | `Rep(C₂)`: `det S = 0`, sign class transparent. Semion: `det S = −2`, `S₁₁ = −1 ≠ d₁²` so class 1 not transparent | both directions agree | none |

The rows for untouched statements stand as in the previous review, of `994b589`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, Layer 4 | BraidedFusionAndModularData §3.3 | yes (this pull request, at this head) | yes: `S`, symmetry, `d_j ≠ 0`, unital characters and exhaustive comparison, Verlinde, `S² = D E`, `τ+τ- = D ≠ 0`, `(ST)³ = τ- S²`, projective action `s ↦ [S]`, `t ↦ [T]` | the pre-modular facts moved before the invertibility assumption; every statement used is still there |
| 0.3 | BraidedFusionAndModularData §§0.2, 1.2 | yes (unchanged from main) | yes | — |

- Source locators checked against the text: none new; the folder did not change. The seeded sample (0.1, 0.2, 0.3) lies in untouched text and stands as in the previous review.
- Library declarations opened at the pin: `TauCeti.ModularGroup.slPresentation` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`), `CongruenceSubgroup.Gamma_le_of_normal_of_T_pow_mem` (`TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Wohlfahrt.lean`); both exist.
- Cross-roadmap citations resolved: 2 rows above.
- Dependency check: `depcheck: 33 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with four `sorry` warnings and nothing else.
- Description checked sentence by sentence against the head: the list of general-field interfaces matches the eight theorems of the supplier's `GeneralField` block; the complex declarations are retained; the Lean changes since `994b589` are inside docstrings only; the last commit changes only the supplier's README (7 lines). Two sentences are corrected in C01 and C02.
- Changes outside the folder: only BraidedFusionAndModularData, which is the pull request's own and has its own review.

Overlap check: read BraidedFusionAndModularData (main and this head), QuantumGroupModularData and ConcreteFusionCategories scope as in the previous review; the change adds no object. General-field modular identities, pre-modular characters and the transparency criterion: BraidedFusionAndModularData §3.3. Congruence and Galois theorem and the convention adapter: this roadmap.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share DLN, about 25 of 54 locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: The headline is Theorem II of Dong–Lin–Ng (2015), built on Ng–Schauenburg (2007, 2010) and Sommerhäuser–Zhu (2008); on main, QuantumGroupModularData and QuasiHopfAlgebrasAndTwists apply it and ModularDataClassificationCertificates §2.1 assumes its conclusions for low-rank classification. Rests on the README and those roadmaps.

## Not verifiable

- The printed pages 160–161 of [Müger] Theorem 1.2: only the arXiv version (v1) was read.
- The printed pages and hyphenated equation numbers of [DLN]: arXiv v7 was read; the publisher's copy is on a host that could not be classified.
- [Beyl] Theorem 3.9, Corollary 3.10 and Lemma 1.13: paywalled; known only through [DLN]'s citations, as the README says.
- The description's statements about hosted CI and about the sections another open pull request will add after this one: not checked.

## Source issues

- **Misprint** in NS10 at Lemma 6.6 (arXiv v3; printed page not read): the source says the representation `ρ_A^(λ,ζ)` acts on the Grothendieck algebra of `Z(C)`, with no `C` declared; it should be the Grothendieck algebra `K_k(A)` of `A` itself, as its proof and Theorem 6.8 use; affects nothing.

## For the human reviewers

- **Licence.** The README links the publisher's copy of [DLN] on msp.org (`TauCetiRoadmap/ModularCategoryCongruenceAndGalois/README.md`, References); that host could not be classified, so locators were checked against arXiv:1201.6644v7.
- **Not tested.** The published version of [DLN], the source with about 25 of 54 locators: wording and contents were compared with the arXiv version only. [Beyl], the source of the multiplier computation Layer 2 owns, was not read by the author or by this review.
