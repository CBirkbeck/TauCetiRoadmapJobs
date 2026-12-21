# Review of CharacteristicSubmanifoldsOfThreeManifolds (pull request #7202 at dc50597)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 41 lines changed since `8e5296a` finds both findings of the previous review repaired, and the repairs introduce no new problem. "Homotopically atoroidal" is now defined through torus components of `∂M`, so the implication to atoroidality holds, and the compression statement of §1.1 now lists discs and spheres bounding no ball among its outcomes. There are no small corrections and no format notes; the one deferred point (`core = true` in `metadata.toml`) stands, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: Conventions: "every subgroup of `π₁(M)` isomorphic to `ℤ²` is conjugate into `π₁` of a torus component of `∂M`"; §1.3 gains the Check "Torus components only", which computes the instance of that finding.
- R02 — repaired: §1.1: "leaves a possibly empty surface each of whose components is incompressible, a disc or a sphere bounding no ball, so only incompressible components for a closed surface in an irreducible `M`".
- C01 — repaired: §2.2 adds "for a pair of pants `B`, which has no essential curve, through the vertical annulus over a boundary-parallel curve: it is incompressible, and its boundary circles lie in different components of `∂ₕN`".
- N01 — repaired: the section comment reads "Layer 8: excellent `1`-manifolds", and no line of `Suggested.lean` exceeds 100 characters.

## Verified sound

| statement | instances tried | values computed (README side / other side) | result | change |
|---|---|---|---|---|
| Conventions, homotopically atoroidal ⇒ atoroidal; §2.3 deduction | `T² × [−1,1]` with a 1-handle on each end; solid torus; closed `M` | no torus component, `ℤ²` exists ⇒ not homotopically atoroidal / not atoroidal: consistent; solid torus: `π₁ = ℤ`, vacuous; closed: no `ℤ²` | holds | none |
| §1.3 Check "Torus components only" | the same `M` | `π₁ = ℤ∗ℤ²∗ℤ`; boundary images `ℤ²∗ℤ` each contain the factor; Kurosh: every `ℤ²` conjugate into the factor; `T²×{0}` `π₁`-injective, no torus boundary | holds | none |
| §1.3 Check `Σ(2,3,7)` against the new definition | `Σ(2,3,7)` | closed, so no torus component; `π₁ ⊇ ℤ²` ⇒ not homotopically atoroidal; atoroidal as before | holds | none |
| §5.1, essential torus map ⇔ not homotopically atoroidal (cites the changed definition) | `∂M` incompressible; `ℤ²` of finite index in `π₁(T₀)`; `ℤ²` in a genus `≥ 2` boundary group | covering of `T₀`, homotopic into `∂M` / conjugate into a torus component; a surface group of genus `≥ 2` has no `ℤ²`, so both sides agree | holds | none |
| §1.1 compression | tubed meridian discs in `S¹×D²`; tubed sphere in `S¹×S² # T³`; closed surface in irreducible `M` | two discs: allowed outcome; sphere bounding no ball: allowed outcome; closed irreducible: spheres bound balls and are discarded, rest incompressible | holds | none |
| §2.2 non-acylindricity relative to `∂ₕN` | `P × [0,1]`, `P` a pair of pants; twisted bundle over closed nonorientable `B` | `∂ₕN = P×{0} ⊔ P×{1}`; annulus over a peripheral curve has one boundary circle in each, so not parallel into `∂ₕN` / essential two-sided curve exists | holds | none |

The rows for the statements this change does not touch stand as in the previous review, of `8e5296a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GeometricTopology §§8.1, 8.2, 8.3 | yes (main) | yes | loop theorem; §8.2 has Kneser's finiteness for surfaces; incompressible surfaces |
| 1.3 | GeometricTopology §§7.3, 8.3.1, 8.4, 8.5.1 | yes (main) | yes | §8.5.1: interior atoroidality against boundary parallelism in the compact core |
| 2.2 | GeometricTopology §1.7 | yes (main) | yes | compact surfaces and their curves |

- Source locators checked this round: none fall in the changed passages (the changed sentences cite no source; the Kurosh subgroup theorem is used by name in a Check). The seeded sample outside the changed passages stands as in the previous review.
- Library declarations: none touched by the change; the Lean diff is a rewrapped docstring paragraph and a section comment.
- Cross-roadmap citations resolved: 3 rows above, all on main; the cited headings were opened and the statements used reread.
- Dependency check: `depcheck: 57 roadmaps, 196 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (11 theorems); no statement changed, so the elaborated types stand as compared in the previous review.
- The worker's automatic checks all passed at this head.
- The pull request's title and description were read against this head: no sentence is contradicted by the change, which alters no heading, declaration, supplier or headline.

Overlap check: read GeometrizationAndItsConsequences, SeifertFiberedSpaces, HyperbolizationOfHakenManifolds, PositivityOfUniversalPairings, ScalarCurvatureAndHyperbolicVolume (open), GraphManifolds, DehnSurgeryIntersectionGraphs, GeometricTopology (main), as in the previous review; the change adds no object. Pared manifolds, the `I`-bundle theorem and characteristic submanifolds: this roadmap. The JSJ theorem: GeometricTopology §§8.5, 8.5.1. Nothing else shared.

Source independence: changed passages only; 4 passages compared (Conventions, §1.1, the new Check of §1.3, §2.2), none of which restates a source; nothing shared. No layer added, removed or reordered, so the arrangement was not compared again (previous result: largest share CFW10, contents independent).

Research link: Layer 6 and §§3.1–3.2 are the topological inputs of Calegari–Freedman–Walker (2010) on positivity of the universal pairing; Layers 5–7 are the Jaco–Shalen–Johannson theorems that Aschenbrenner–Friedl–Wilton (2015) use for centralizers; §3.3 serves Agol (2013), Corollary 9.4. Rests on the README and on CFW10, AFW15, Agol13.

Scope: mainstream mathematics — Jaco–Shalen, Mem. Amer. Math. Soc. 21 (1979); Johannson, Lecture Notes in Math. 761, Springer (1979); Scott, Amer. J. Math. 102 (1980); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Myers, Topology Appl. 49 (1993); Bonahon, Topology 22 (1983). Venues read in AFW15's bibliography and Myers99's references; no cited work is the pull request author's.

## Not verifiable

- Nothing in the changed passages. The texts the previous review could not read (Hempel; Jaco–Shalen; Johannson; Scott; Waldhausen 1968; Feustel; Bonahon; Morgan; Myers 1993 in its own numbering) remain unread; no changed sentence rests on them.

## Source issues

- none

## For the human reviewers

- none
