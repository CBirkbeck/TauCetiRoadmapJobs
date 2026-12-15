# Review of ModularCategoryCongruenceAndGalois (pull request #5627 at 994b589)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 8 lines changed since `e083367`, which are two docstrings of `Suggested.lean`; both small corrections of the previous review are repaired and the repairs introduce nothing new. There is one small correction (the description does not say that this folder is a new roadmap) and no format note; a licence question and one untested source remain for a human.

## C01 — The description does not say that ModularCategoryCongruenceAndGalois is a new roadmap

The description says "The cumulative PR changes both roadmaps: it adds §3.3 to BraidedFusionAndModularData …" and "It preserves all original sections and mathematical targets". Only BraidedFusionAndModularData is on main; `TauCetiRoadmap/ModularCategoryCongruenceAndGalois/` does not exist there and the pull request adds it whole (README, `Suggested.lean`, `metadata.toml`). A reader of "changes both roadmaps" takes both for revisions. A sentence such as "The pull request adds the new roadmap ModularCategoryCongruenceAndGalois and revises BraidedFusionAndModularData (new §3.3; §3.2 now consumes the pinned `SL₂(ℤ)` presentation)" would state it.

## Previous findings

The previous review had no finding (R); its two small corrections are accounted for here.

- C01 — repaired: "The cumulative PR changes both roadmaps: it adds §3.3 to BraidedFusionAndModularData and its general-field Suggested block, which ModularCategoryCongruenceAndGalois §0.1 and Layer 4 consume."
- C02 — repaired: both docstrings now say "N and hN are retained for uniformity with the exact-level interface"; the binders stay, as the second option offered.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `categorical_lift_cyclotomic_entries` (docstring changed: "the conclusion uses the lift's own translation order") | semion, `p⁺ = 1+i`, lifts `ζ⁶ = i`: `ζ = e^(2πi/24)` and `ζ = e^(2πi·9/24)` | `N = 4`. First lift: `t = diag(ζ⁻¹, iζ⁻¹)`, `n = 24`. Second: `n = 8`. Both: `ζ³/p⁺ = 1/√2 ∈ ℚ(ζ₈) ⊆ ℚ(ζₙ)`; `4 ∣ 8 ∣ 48`, `4 ∣ 24 ∣ 48` | holds; field depends on `n`, not `N`, as the docstring says | none |
| `categorical_lift_galois` (docstring changed: no `N`-dependent clause) | the conclusion read at this head | `π`, `ε`, `G`, `R`, `σ` only; `N` occurs in `hN` alone; statement text identical to `e083367` | docstring true | none |

The rows for untouched statements stand as in the previous review, of `e083367`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, Layer 4 | BraidedFusionAndModularData §3.3 | yes (this pull request; statement unchanged since `e083367`, only its needs line) | yes: general-`k` `S`, characters, Verlinde, Gauss sums | — |

- Source locators checked against the text: none new; the diff adds no locator. The seeded sample (0.1, 0.2, 0.3) falls in untouched text and stands as in the previous review.
- Library declarations opened at the pin (named by the supplier's changed needs lines): `TauCeti.leftDim_ne_zero_of_surjective` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Nondegenerate.lean`), `TauCeti.globalDim_ne_zero` (`.../Pivotal/Character.lean`), `TauCeti.ModularGroup.slPresentation`, `slLift` (`TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`), Mathlib `card_algHom_le_finrank`; all exist.
- Cross-roadmap citations resolved: 1 row above.
- Dependency check: `depcheck: 31 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with four `sorry` warnings and nothing else.
- Changes outside the folder: only BraidedFusionAndModularData, which is the pull request's own and has its own review.

Overlap check: read BraidedFusionAndModularData (main and this head), QuantumGroupModularData and QuasiHopfAlgebrasAndTwists as in the previous review; the change adds no object. General-field modular identities: BraidedFusionAndModularData §3.3. Congruence and Galois theorem: this roadmap.

Source independence: changed passages only; 2 docstring passages compared with 1 source (DLN, statement of Theorem II), none shared; largest share DLN, about 25 of 54 locators; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: The headline is Theorem II of Dong–Lin–Ng (2015), built on Ng–Schauenburg (2007, 2010) and Sommerhäuser–Zhu (2008); on main, QuantumGroupModularData and QuasiHopfAlgebrasAndTwists apply it and ModularDataClassificationCertificates §2.1 assumes its conclusions for low-rank classification. Rests on the README and those roadmaps.

## Not verifiable

- The printed pages 160–161 of [Müger] Theorem 1.2: only the arXiv version (v1) was read.
- The printed pages and hyphenated equation numbers of [DLN]: arXiv v7 was read; the publisher's copy is on a host that could not be classified.
- [Beyl] Theorem 3.9, Corollary 3.10 and Lemma 1.13: paywalled; known only through [DLN]'s citations, as the README says.

## Source issues

- **Misprint** in NS10 at Lemma 6.6 (arXiv v3; printed page not read): the source says the representation `ρ_A^(λ,ζ)` acts on the Grothendieck algebra of `Z(C)`, with no `C` declared; it should be the Grothendieck algebra `K_k(A)` of `A` itself, as its proof and Theorem 6.8 use; affects nothing.

## For the human reviewers

- **Licence.** The README links the publisher's copy of [DLN] on msp.org (`TauCetiRoadmap/ModularCategoryCongruenceAndGalois/README.md`, References); that host could not be classified, so locators were checked against arXiv:1201.6644v7.
- **Not tested.** The published version of [DLN], the source with about 25 of 54 locators: wording and contents were compared with the arXiv version only. [Beyl], the source of the multiplier computation Layer 2 owns, was not read by the author or by this review.
