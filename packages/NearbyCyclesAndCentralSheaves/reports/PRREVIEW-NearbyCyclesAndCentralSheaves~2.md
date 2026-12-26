# Review of NearbyCyclesAndCentralSheaves (pull request #9115 at a2a5ef8)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — published and personal mathematics: two statements in the list of headline theorems have no source that proves them. Theorem 6 (7.3, central sheaves with a character sheaf, local family) is stated unconditionally, with a proof of the roadmap's own; its only source, Fu (arXiv:2610.16445v1, 2026, unpublished), takes hyperbolic localization for twisted sheaves as Assumption 4.3.1. The non-existence theorem for G_m in 12.4 cites no source for its statement. The description says no human has checked the proofs.

Field: algebraic geometry and geometric representation theory, which is mathematics.

Headline sources, read in their arXiv copies. Over a curve: Gaitsgory, arXiv:math/9912074v4, Theorems 1 and 2 (theorems 1, 3, 4); Arkhipov–Bezrukavnikov, arXiv:math/0201073v6, Theorem 4 and Section 3 (theorems 2, 5). The journal data (Invent. Math. 144, 2001; Israel J. Math. 170, 2009) are the README's and were not checked at the publishers. Local family: ALWY, arXiv:2311.04043v5 (Theorem 4.17, Corollaries 4.19–4.22, Proposition 5.7), and AGLR, arXiv:2201.01234v2 (Propositions 6.12–6.17), both preprints as read. Theorem 6: Fu, Theorems 1.0.3–1.0.7, each under "Assumption 2.4.1 and 4.3.1"; its Section 1.5 says a proof of a version of both is expected from Gleason, Yang and Zhu. The README also marks as proved in its own text, beyond the cited sources: 1.6 (parahoric case), 11.2 (all V, all structures), 12.4.

Authors: no cited manuscript is by the pull request's author; the cited Lean repository quantum-topology has one contributor, under another login.

Line of research: central sheaves in geometric Langlands and in the Fargues–Scholze programme; GeometricSatakeAndFusionPartII and KloostermanSheavesAndBesselIsocrystals consume it.

Lowest rung: Tau Ceti has loop groups and coset presheaves; every sheaf-theoretic input exists only as roadmaps, and the folder has no `Suggested.lean`.

## For the human reviewers

- Does a roadmap belong whose headline list includes statements proved only in its own unrefereed text (7.3, unconditional where Fu assumes Assumption 4.3.1; the G_m theorem of 12.4), or must these first be cut or made conditional?
