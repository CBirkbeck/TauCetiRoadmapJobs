# Review of ModularCategoryCongruenceAndGalois (pull request #5627 at 33d2707)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the head the previous review accepted (the same commit, `33d2707`); this round read the pull request's title and description, as they stand now, sentence by sentence against the head, and both small corrections of the previous review (the sentence about BraidedFusionAndModularData §3.2 and the validation paragraph) are repaired. There is no small correction and no format note; a licence question and one untested source remain for a human.

## Previous findings

The previous review had no finding (R); its two small corrections, both to the description, are accounted for here.

- C01 — repaired: "It keeps every original section; in BraidedFusionAndModularData §3.2, proving the SL₂(ℤ) presentation is no longer a target because the pinned TauCeti already supplies `TauCeti.ModularGroup.slPresentation`."
- C02 — repaired: "BraidedFusionAndModularData/README.md now explicitly covers the pre-modular fusion-character identity …"; "Hosted build and validate checks both succeeded for exact head `33d2707e0edd85574d38d669f0aeb0fc57d0916e`".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Summary and Layer 2, which the description's first sentence restates: every lift has exact level `n = ord(ρ(t))` with `N ∣ n ∣ 12N` | semion: `Θ = diag(1, i)`, `N = ord(Θ) = 4`; the 12 lifts `t ↦ ζ₁₂^j · e^(−2πi/24) · diag(1, i)`, `j = 0..11` | eigenvalue exponents `(2j−1)/24`, `(2j+5)/24`: `n = 8` for `j ≡ 2 mod 3` (e.g. `j=2`: `1/8`, `3/8`), else `n = 24`; `4 ∣ 8 ∣ 48`, `4 ∣ 24 ∣ 48` | holds for all 12 lifts; `n` is not always `N` or `12N`, as the text allows | none |
| BraidedFusionAndModularData §3.3 pre-modular block, as the description's last paragraph describes it: `Σ_b N_ij^b S_ba = S_ia S_ja / d_a` before invertibility | symmetric `Rep(C₂)` (`S` all ones); semion `i=j=a=1` | `Rep(C₂)`: left `1`, right `1`. Semion: left `N₁₁⁰ S₀₁ = 1`, right `(−1)(−1)/1 = 1` | holds without invertible `S`; the invertible block opens with `D ≠ 0` and the exhaustive character comparison, as described | none |

The rows for untouched statements stand as in the previous review, of `33d2707`.

- Description checked against the head, sentence by sentence: `N ∣ n ∣ 12N`, embedded `ℚ(ζₙ)` and the signed-permutation square Galois action are the README's Summary; the eight general-field interfaces listed are the theorems of the supplier's `GeneralField` block (Gauss product, `S²`, fusion-character diagonalization, Verlinde, `(ST)³`, `S⁴`, transparency criterion, projective action); the complex declarations are retained; the pins named (Tau Ceti `f98bd9c`, Mathlib `9a422c5`, Lean 4.37.0-rc1) are the manifest's; the last commit changes only the supplier's README (7 lines); the new roadmap has 17 headings and 8 declarations (4 definitions, 4 theorems), none removed.
- The description's merge-order paragraph: the other open revision of BraidedFusionAndModularData adds §0.3 and §§4.1–4.3 and has no §3.3, as the paragraph says; the order it states (this pull request first) is consistent with that.
- Library declarations opened at the pin: none new; `TauCeti.ModularGroup.slPresentation` and `CongruenceSubgroup.Gamma_le_of_normal_of_T_pow_mem` stand as checked in the previous review at the same pin.
- Cross-roadmap citations: no section of the folder changed, so no new citation; BraidedFusionAndModularData §3.3 was re-read at this head and states what §0.1 and Layer 4 use.
- Dependency check: `depcheck: 34 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Automatic checks: all passed. `Suggested.lean` elaborates with four `sorry` warnings and nothing else.
- Changes outside the folder: only BraidedFusionAndModularData, which is the pull request's own and has its own review.
- Source locators checked against the text: none new; the seeded sample (0.1, 0.2, 0.3) lies in untouched text and stands as in the previous review.

Overlap check: read BraidedFusionAndModularData (main, this head, and its other open revision), QuantumGroupModularData and ConcreteFusionCategories scope as in the previous review; the change adds no object. General-field modular identities, pre-modular characters and the transparency criterion: BraidedFusionAndModularData §3.3. Congruence and Galois theorem and the convention adapter: this roadmap.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share DLN, about 25 of 54 locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: The headline is Theorem II of Dong–Lin–Ng (2015), built on Ng–Schauenburg (2007, 2010) and Sommerhäuser–Zhu (2008); on main, QuantumGroupModularData and QuasiHopfAlgebrasAndTwists apply it and ModularDataClassificationCertificates §2.1 assumes its conclusions for low-rank classification. Rests on the README and those roadmaps.

## Not verifiable

- The printed pages 160–161 of [Müger] Theorem 1.2: only the arXiv version (v1) was read.
- The printed pages and hyphenated equation numbers of [DLN]: arXiv v7 was read; the publisher's copy is on a host that could not be classified.
- [Beyl] Theorem 3.9, Corollary 3.10 and Lemma 1.13: paywalled; known only through [DLN]'s citations, as the README says.
- The description's statements about hosted CI, about the earlier validation run and about what the non-comment Lean bytes were at an earlier commit: not checked.

## Source issues

- **Misprint** in NS10 at Lemma 6.6 (arXiv v3; printed page not read): the source says the representation `ρ_A^(λ,ζ)` acts on the Grothendieck algebra of `Z(C)`, with no `C` declared; it should be the Grothendieck algebra `K_k(A)` of `A` itself, as its proof and Theorem 6.8 use; affects nothing.

## For the human reviewers

- **Licence.** The README links the publisher's copy of [DLN] on msp.org (`TauCetiRoadmap/ModularCategoryCongruenceAndGalois/README.md`, References); that host could not be classified, so locators were checked against arXiv:1201.6644v7.
- **Not tested.** The published version of [DLN], the source with about 25 of 54 locators: wording and contents were compared with the arXiv version only. [Beyl], the source of the multiplier computation Layer 2 owns, was not read by the author or by this review.
