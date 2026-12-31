# Review of FiniteQuadraticModuleWittTheory (pull request #6418 at b49b31c)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review finds no blocking defect, and the PR title and description match this folder's addition and unchanged contents. One small correction remains from the previous review: the supplier contracts name an outdated Tau Ceti commit. There are no format notes; the previous question about publishing the contributor's email remains for human reviewers.

## C01 — The supplier contracts name a Tau Ceti commit that is not the pin

The contract directs readers to a different revision from the one used to build the roadmap. In `TauCetiRoadmap/FiniteQuadraticModuleWittTheory/README.md`, lines 210–211, it says “At the existing Tau Ceti dependency pin `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, use:”; `lake-manifest.json` pins Tau Ceti at `9843f4fa61c9aac863f258e8f4542716b8e7bc39`. Replace the introduction with “At the pinned Tau Ceti, use:”. The acceptance signatures still elaborate against that pin.

## Previous findings

- C01 — not repaired: README lines 210–211 still name `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`; the manifest still pins `9843f4fa61c9aac863f258e8f4542716b8e7bc39`. Carried above as a small correction. The previous report had no R findings.

## Verified sound

The folder has 0 changed lines since `c41f2cf`. The fresh example checks the metabolic criterion underlying the PR description's account of the arithmetic Witt group.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1, `wittEquivalent_iff_isMetabolic` | A = (ℤ/2)², q(x,y)=xy/2; B=0; H=⟨(1,0)⟩ | q-values: 0,0,0,1/2; radical={0}; H⊥=H; quotient order=1; \|H\|²=4=\|A\| | A∼0: true, both reductions trivial. A⊕(−0) metabolic: true, H quadratic Lagrangian. | none |

The rows for untouched statements stand as in the previous review, of `c41f2cf`.

- PR text: the title covers the addition; the description identifies a new roadmap and its five sections, native signatures and independent metric-group Witt construction correctly. Its claim that this folder is unchanged since `c41f2cf` matches the empty diff. No omitted change or contradictory sentence about this folder was found in the quoted portion.
- Source locators: 0 newly checked; no section, target or source changed, so the earlier sampled-locator review stands.
- Native definitions opened at Tau Ceti `9843f4f`: `IsIsotropic`, `IsLagrangian`, `IsIsotropic.isLagrangian_of_card_sq_eq` in `TauCeti/LinearAlgebra/FiniteBilinearModule/Quadratic/Basic.lean:734`, `:872`, `:909`; `IsMetabolic` and `IsMetabolic.isSquare_natCard` in `TauCeti/LinearAlgebra/FiniteBilinearModule/Metabolic.lean:29`, `:40`.
- Two categorical cross-references rechecked: ConcreteFusionCategories §2.1 states pre-metric-group classification; BraidedFusionWittAndCores §3.2 consumes this roadmap's §§1.1, 2.1–2.2. No changed section requires a supplier-citation table.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent elaboration passed with exactly three `sorry` warnings; all four supplied elaborated types retain the hypotheses in the README.
- Dependency check output: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check output: `sections: 0 finding(s) against c6754b48d910 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Outside-folder diff against the merge base, excluding the ten authorized folders and fingerprint record: empty. This folder adds 305 lines against the base; no existing unit changes fingerprint; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: the audit of IntegralLattices, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories and BraidedFusionWittAndCores stands from `c41f2cf`; no ownership change in this folder. Arithmetic Witt theory belongs here, pointed categories to ConcreteFusionCategories, and the categorical Witt embedding to BraidedFusionWittAndCores §3.2.

Source independence: changed passages only: 0 folder passages changed, so 0 new source comparisons; largest share DGNO, as recorded previously. No layer was added, removed or reordered; the earlier arrangement check stands.

Research link: The Witt group of metric groups of Drinfeld–Gelaki–Nikshych–Ostrik (2010, Appendix A.7), which Davydov–Müger–Nikshych–Ostrik (2013, Proposition 5.17) embed in the Witt group of nondegenerate braided fusion categories; on the lattice side, Nikulin's discriminant forms via IntegralLattices. Rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Mathematica 16 (2010), and Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 677 (2013); both venues verified from the DOI registry records. No cited author matches the pull request's author. The lowest rung is the library's finite quadratic modules.

## Filed text

Filed text: none found.

## Not verifiable

- The PR description beyond the supplied truncation was not reviewed.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's last line (line 245) gives a contributor's personal email address and credits two AI tools; whether an email address belongs in a published roadmap is yours to decide.
