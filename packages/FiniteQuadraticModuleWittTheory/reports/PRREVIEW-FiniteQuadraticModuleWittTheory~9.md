# Review of FiniteQuadraticModuleWittTheory (pull request #6418 at c6b93de)

**Verdict:** accepted

**Summary.** Accepted: the one line changed since the previous review adds `core = true` to the roadmap's `metadata.toml`, which repairs the previous small correction, and no finding is carried or new. One small correction (the supplier contracts name a Tau Ceti commit that is no longer the pinned one, though every declaration listed is still there) and no format note; one point is left for the human reviewers.

## C01 — The supplier contracts name a Tau Ceti commit that is no longer the pin

A reader who checks the contract list against the commit the README names is checking another commit than the one the roadmap is built against. In "From the Tau Ceti finite quadratic-module library" (README lines 210–211) the text reads "At the existing Tau Ceti dependency pin `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, use:". Since the merge of main at this head, `lake-manifest.json` pins Tau Ceti at `9843f4fa61c9aac863f258e8f4542716b8e7bc39`. Nothing listed is lost: the thirteen names of the list (`TauCeti.FiniteQuadraticModule`, `Isometry`, `IsNondegenerate`, `IsIsotropic`, `IsLagrangian`, `prod`, `neg`, `shrink`, `shrinkIsometry`, `orthogonalQuotient`, `IsMetabolic`, `gaussSum`, `gaussSign`) are declared under `TauCeti/LinearAlgebra/FiniteBilinearModule/` at `9843f4f`, in the files the list gives, and `Suggested.lean` elaborates against it. Writing "At the pinned Tau Ceti, use:" without a hash would stay true across later merges; replacing the hash by `9843f4f…` would also do.

## Previous findings

- C01 — repaired: `TauCetiRoadmap/FiniteQuadraticModuleWittTheory/metadata.toml` now reads `topic = "math.CT"` then `core = true`. The previous report had no finding (R).

## Verified sound

The diff changes no statement; the row is for a statement the roadmap's opening and §1.1 rest on.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `maximal_isotropic_quotients_isometric` (§0.1) | A = (ℤ/2)², q(x,y) = xy/2; H = ⟨(1,0)⟩, K = ⟨(0,1)⟩; control H = 0, K = ⟨(1,0)⟩ | q(1,0) = q(0,1) = 0, q(1,1) = 1/2; H^⊥ = H, K^⊥ = K, both maximal, both quotients trivial: isometric. Control: quotients of order 4 and 1 | true with maximality; the control shows the maximality hypotheses are needed | none |

The rows for the untouched statements stand as in the previous review, of `158e1d9`.

No section changed, so no changed section cites another roadmap and the citation table has no row. The two cross-roadmap citations were resolved again at this head: ConcreteFusionCategories §2.1 ("Abelian cocycles and quadratic forms", on main) and BraidedFusionWittAndCores §3.2 ("Pointed Witt classes and Ising examples", in this pull request).

- The changed line: `core = true` after the topic; the roadmap builds the Witt group of finite quadratic modules (algebra and number theory), a core area, like its supplier IntegralLattices on main (`topic = "math.NT"`, `core = true`). No `core = false` anywhere.
- Pull request text against the head, the statements about this roadmap: the six `metadata.toml` files the pull request adds all have `core = true`, as the description says, and they are all it adds; the merge base with main is `6fe03b7`; the fingerprint record classifies 45 transitions, none in this folder; the roadmap is added, not revised (305 lines, 14 headings, 4 declarations). No sentence about this roadmap is contradicted by the head.
- Source locators checked against the text: none new (no passage of the README or the Lean file changed); those of the earlier reviews stand.
- Library declarations opened at the pin (Tau Ceti `9843f4f`): the 13 names of the supplier list, found in `Quadratic/Basic.lean`, `Quadratic/Quotient.lean`, `Metabolic.lean` and `GaussSum.lean` under `TauCeti/LinearAlgebra/FiniteBilinearModule/`.
- Cross-roadmap citations resolved: 2 (above); IntegralLattices, on main, is cited for milestones 1G–1H.
- Elaboration of `Suggested.lean`: three `sorry` warnings (lines 34, 43, 53), nothing else. Automatic checks: all passed.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No change outside the pull request's own roadmap folders and its fingerprint record.
- Filed text: none found.

Overlap check: read IntegralLattices, BraidedFusionAndModularData, FusionExtensionsAndBrauerPicard, ConcreteFusionCategories, BraidedFusionWittAndCores; the arithmetic Witt group is owned here, pre-metric groups and pointed braided categories by ConcreteFusionCategories §2.1, the categorical map by BraidedFusionWittAndCores §3.2; nothing shared.

Source independence: changed passages only: the one changed line is a metadata key, so no passage was compared; largest share DGNO, as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The Witt group of metric groups of Drinfeld–Gelaki–Nikshych–Ostrik (2010, Appendix A.7), which Davydov–Müger–Nikshych–Ostrik (2013, Proposition 5.17) embed in the Witt group of nondegenerate braided fusion categories; on the lattice side, Nikulin's discriminant forms via IntegralLattices. Rests on the README's sources, both read.

Scope: mainstream mathematics — headline targets are in Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Mathematica 16 (2010), and Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 677 (2013); both venues verified from the DOI registry records. No cited author matches the pull request's author. The lowest rung is the library's finite quadratic modules.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Licence.** The README's last line (line 245) gives a contributor's personal email address and credits two AI tools; whether an email address belongs in a published roadmap is yours to decide.
