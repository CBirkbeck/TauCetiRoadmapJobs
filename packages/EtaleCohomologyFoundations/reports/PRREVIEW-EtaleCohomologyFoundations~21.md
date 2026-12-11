# Review of EtaleCohomologyFoundations (pull request #5333 at da33f30)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 106 changed lines since `3b3edc3`. Accepted. The change inserts eight layer headings (`Layer EC.1` to `Layer EC.8`) and lowers the 45 section headings by one level; every section keeps its id, its title, its place in the order and its text, no statement, `*Needs:*` line or Lean declaration changes, and no `*Needs:*` line cites a section of a later layer. No finding; one small correction (the description does not say which of this pull request and #3027 is rebased on the other) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The description gives the resolution of the conflict with #3027 but not the order of the two merges

A trial merge of this head with the head of #3027 (`aba254c`) conflicts in `TauCetiRoadmap/EtaleCohomologyFoundations/README.md` in exactly two hunks: at the heading of §F.4.6, where #3027 inserts `## F.2.5a` before it, and at the heading of §F.10.5, where it inserts `## F.10.4a`. The description states this and how to resolve it ("Keep both sections and give them the same heading depth as their neighbours"), and its placement of the two sections (F.2.5a in EC.6 between F.4.5 and F.4.6, F.10.4a in EC.8 between F.10.4 and F.10.5) agrees with where #3027 has them. It does not say who does it. One clause would settle it, for example: "whichever of the two merges second is rebased on the other and applies this resolution, with `### F.2.5a` and `### F.10.4a`".

## N01 — The guide to the build does not name the new layers

"How to read the build" (README line 17) and the last paragraph of the overview still speak only of sections ("The sections occur in prerequisite order and keep their labels"). Both remain true, and the groups they describe are the eight layers in the same order; a reader would find the layers sooner if the guide named `EC.1`–`EC.8` beside the ranges of sections it already lists. Offered, not required.

## Previous findings

- The previous review of this folder read another pull request (#3027 at `e47c8ec`) and had no finding and no small correction. Its one format note concerned a consumer bullet for §F.2.5a that #3027 adds; this head has neither §F.2.5a nor that bullet, so the note does not apply here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| The grouping keeps the sections "in their existing prerequisite order" (description; README line 17) | sequence of the 51 `##` headings at `3b3edc3` against the head's `##`/`###` headings without the 8 layer lines; the 78 `Needs` lines | sequences identical (51 = 45 sections + 6 others); in-roadmap ids cited by a `Needs` line that lie in a later layer: 0 (7 hits are SchemeAndStackFoundations §0.9) | holds | none |
| §0.8 canonical lower shriek (EC.5) | `f` an open immersion `j`; `f` proper; `f = id`; domain against Stacks 0F7H | `C = (j, id)`: `Rf_! = j_!`; `C = (id, f)`: `Rf_! = Rf_*`; identity: `id`; 0F7H: separated finite type, target qcqs, as stated | agrees | none |
| §0.8 base change (Stacks 0F7L, 0G2A) | cartesian square with `g = id`; `f` proper | map is the identity; proper case reduces to §F.2.1 on `D⁺` torsion, in EC.4, before EC.5 | agrees | none |
| §0.9 projective bundle formula (EC.7) | rank `r = 0, 1, 2` over a separably closed point | `r=0`: empty sum, empty `ℙ(E)`, `0 = 0`; `r=1`: `ℙ(E) = X`, one summand; `r=2`: `H⁰ = Λ`, `H² = Λ(−1)`, total rank 2 | agrees with the stated `0 ≤ i < r` | none |
| Twist and shift convention used by §§0.9–0.11 | `Hⁱ(K[r]) = Hⁱ⁺ʳ(K)` on `Λ(−d)[−2d]` | `Hⁱ = Hⁱ⁻²ᵈ(Λ(−d))`, nonzero only at `i = 2d` | agrees with Conventions | none |
| §0.6 cohomology continuity (Stacks 09YQ) | `X_i = Spec k_i`, finite subextensions of `k^sep/k`, `F = ℤ/n` | `colim H¹(k_i, ℤ/n) = 0 = H¹(k^sep, ℤ/n)`: each class dies in a finite extension | agrees; qcqs and affine transitions as in the source | none |
| §0.7 weak Serre class gives a triangulated subcategory (Stacks 06UQ) | `P = 0`; `P =` all; `P =` sheaves killed by 2 | acyclic complexes; all of `D`; fails extensions (`ℤ/2` by `ℤ/2` gives `ℤ/4`), so the hypothesis is used | agrees | none |
| Headline: Nagata (EC.1, `nagataCompactification`) | `f = id`; `𝔸¹ → Spec k`; line with doubled origin | `(id, id)`; `𝔸¹ ⊂ ℙ¹`; no factorization, since open in proper over `S` is separated | separatedness needed, as stated | none |
| Headline: arithmetic exact sequence (EC.2) | `X = Spec k`; `X = Spec k'`, `k'/k` finite separable of degree 2 | `1 → 1 → Gal → Gal → 1`; `X_k̄` has 2 points, image of `π₁(X)` has index 2 | geometric connectedness needed, as stated | none |
| Headline: dimension bounds and finiteness (EC.5) | `ℙ¹`, `𝔸¹`, `𝔾_m` over separably closed `k` | `H²(ℙ¹, μ_n) = ℤ/n ≠ 0` at `q = 2 dim`; `H^q(𝔸¹) = 0` for `q > 1`; `H¹(𝔸¹, ℤ/p)` infinite in characteristic `p`; `H¹(𝔾_m, ℤ/n) = ℤ/n` | bounds sharp, invertibility needed, as stated | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| G.2 | SchemeAndStackFoundations §0.9 | yes, on main | yes: limits of schemes and Noetherian approximation | heading level changed only; text untouched |
| F.0.1 | SchemeAndStackFoundations §§1.1, 2.1, 2.9 | yes, on main | yes: `sheaf_stack` (descent of sheaves); pullback and direct images on sites; big-site sheaves | heading level changed only |
| F.0.2 | SchemeAndStackFoundations §0.9 | yes, on main | yes: `finite_presentation_limits` | heading level changed only |
| F.0.3 | SchemeAndStackFoundations §§2.9, 2.11 | yes, on main | yes: `μ_n` as `muEtale` in §2.9; Kummer sequence in §2.11 | heading level changed only |
| F.0.3 | FourierDeligneTransform (no section) | yes, on main | not a supplier citation: named as a downstream consumer | nothing is used from it |
| F.0.4 | SchemeAndStackFoundations §§0.23, 0.23a, 0.29, 2.1 | yes, on main | yes: universal homeomorphisms; étale topological invariance; `SchemeFrobenius.absoluteFrobenius`, `qPowerFrobenius`; `Sheaf.H.pullback` | heading level changed only |
| F.0.4 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes: enhanced derived sheaf categories to coherent derived functors | heading level changed only |
| F.0.A1 | AlgebraicCurves Layers 8 and 12, §§8.6, 12A, 12B, 12C | yes, on main | yes: decomposition and inertia groups (§8.6); the function field–curve dictionary (12A–12C) | heading level changed only |
| F.0.A1 | SchemeAndStackFoundations §§0.20, 0.30 | yes, on main | yes: Japanese and Nagata rings; normal schemes and ramification at a codimension-one point | heading level changed only |
| F.0.A0 | BelyiMaps §§12.5, 12.6, Layer 13 | yes, on main | yes: the geometric fundamental group of the thrice-punctured line, its comparison isomorphism, the peripheral theorem | heading level changed only |
| F.0.A0 | ProfiniteArithmetic Layer 0 | yes, on main (completed) | yes: the ring structure on the profinite integers | heading level changed only |
| F.0.A2 | SchemeAndStackFoundations §0.9 | yes, on main | yes: limits of schemes | heading level changed only |
| F.0.A2 | InverseGaloisAndArithmeticFundamentalGroups (no section) | yes, on main | not a supplier citation: named as a consumer of the sequence | nothing is used from it |
| 0.5 | SchemeAndStackFoundations §§0.9, 2.15 | yes, on main | yes: `finite_presentation_limits`, `noetherian_approximation`; `etale_cohomology_limits` | heading level changed only |
| 0.5 | PerfectoidSpaces P5.10–P5.12, P7.15 | yes, on main | yes: qcqs étale 2-colimit, finite-stage descent, étale topoi of Noetherian tilde-limits; cited as an example of the hypothesis | heading level changed only |
| 0.6 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes: enhanced categories, replacements, tensor and Hom, coherent functors | heading level changed only |
| 0.6 | SchemeAndStackFoundations §2.15 | yes, on main | yes: étale cohomology and limits | heading level changed only |
| 0.7 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes: §0.4 coherent derived functors carry the enhanced `j_!` and the base-change maps | heading level changed only |
| 0.7 | SchemeAndStackFoundations §§2.1, 2.2, 2.7 | yes, on main | yes: pullback and higher direct images; Leray; cohomology with supports | heading level changed only |
| 0.7 | ClassicalAdicEtaleCohomology (no section) | yes, on main | not a supplier citation: analytic support geometry is left to it as a consumer | nothing is used from it |
| F.1 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes: tensor, internal Hom (§0.3) and functor coherence (§0.4) | heading level changed only |
| F.1 | SchemeAndStackFoundations §§2.1, 2.2, 2.5, 2.7, 2.17 | yes, on main | yes: direct images, Leray, Godement and flasque resolutions, supports, pro-étale foundations | heading level changed only |
| F.2.1 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes: canonical transformations and pasting (§0.4) | heading level changed only |
| F.2.1 | SchemeAndStackFoundations §§2.1–2.2 | yes, on main | yes: the underlying abelian `D⁺` functors | heading level changed only |
| F.2.2 | SchemeAndStackFoundations §0.9 | yes, on main | yes: limits of schemes | heading level changed only |
| F.2.3 | SchemeAndStackFoundations (no section) | yes, on main | yes: geometric points and strict henselization are stated there (Layer 0); the citation names no section | untouched text; a section id would help |
| F.2.3 | ModularCurves Layer 4D | yes, on main: its table of former numbering sends Layer 4D to §§0.9 and 3.6 | yes: §0.9 henselisation | heading level changed only |
| 0.8 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes: §0.4 coherent derived functors receive the canonical `Rf_!` | heading level changed only |
| F.2.4 | EnhancedDerivedSheaves §0.4 | yes, on main | yes: coherent derived functors | heading level changed only |
| F.3.0 | SchemeAndStackFoundations (no section) | yes, on main | yes in substance (finite-type geometry, Layer 0); the citation names no section | untouched text |
| F.3 | SchemeAndStackFoundations §§0.9, 0.21, 2.15 | yes, on main | yes: limits; excellent rings and schemes; étale cohomology of fields and limits | heading level changed only |
| F.2.7 | EnhancedDerivedSheaves §0.3 | yes, on main | yes: tensor and internal Hom | heading level changed only |
| F.3a | ModularCurves Layer 4D | yes, on main (former numbering, now §§0.9 and 3.6) | yes: `isSepClosed_residueField_strictHenselization`, `StrictHenselization.irreducible_algebraMap` are named in §0.9 | heading level changed only |
| F.10.1 | SchemeAndStackFoundations §0.29 | yes, on main | yes: scheme Frobenius | heading level changed only |
| F.10.1 | WeilConjectures (no section) | yes, on main | not a supplier citation: named as a downstream consumer | nothing is used from it |
| F.10.2 | SchemeAndStackFoundations (`SchemeFrobenius.qPowerFrobenius`) | yes, on main, in §0.29 | yes: the `q`-power Frobenius is declared there | heading level changed only |
| F.4.1 | EnhancedDerivedSheaves §0.3 | yes, on main | yes: derived limits, with inverseLimits and derivedCompletion | heading level changed only |
| F.4.1 | DerivedModuleAlgebra §§1.1–1.5, 1.T.1 | yes, on main; §1.T.1 has no heading, and that README says its citations resolve to the Tau Ceti tower declarations | yes: derived limits of towers, derived completeness and completion | heading level changed only |
| F.4.2 | EnhancedDerivedSheaves §0.3 | yes, on main | yes: tensor, internal Hom and derived limits | heading level changed only |
| F.4.3 | SchemeAndStackFoundations §2.17 | yes, on main | yes: replete topoi, w-contractible covers, left-completeness | heading level changed only |
| F.4.3 | EnhancedDerivedSheaves §0.3 | yes, on main | yes: derived limits | heading level changed only |
| F.4.4 | EnhancedDerivedSheaves §0.3 | yes, on main | yes: tensor and derived limits | heading level changed only |
| 0.9 | SchemeAndStackFoundations §§0.3, 2.11, 5.5 | yes, on main | yes: `relativeProj`; Hilbert 90 and Kummer; `normalBundle` and deformation to the normal cone | heading level changed only |
| 0.9 | StableReduction Layer 4 | yes, on main | yes: blowups, with the Rees-algebra blow-up of an ideal | heading level changed only |
| 0.9 | LefschetzPencilsAndVanishingCycles §0.10 | yes, on main | not a supplier citation: its absolute purity is compared with, not used | later consumer, no `Needs` edge |
| 0.10 | SchemeAndStackFoundations (no section) | yes, on main | yes in substance: Kummer (§2.11) and étale coordinates (§0.8) are stated there; the citation names no section | untouched text |
| 0.10 | LefschetzPencilsAndVanishingCycles §0.10 | yes, on main | not a supplier citation: the same comparison remark as in §0.9 | no `Needs` edge |
| 0.11 | SchemeAndStackFoundations §§0.8, 2.11 | yes, on main | yes: étale coordinates; Kummer sequence | heading level changed only |
| 0.11 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes: enhanced categories and coherent functors | heading level changed only |
| F.5 | SchemeAndStackFoundations §0.21 | yes, on main | yes: excellent rings and schemes | heading level changed only |
| F.5 | EnhancedDerivedSheaves §0.3 | yes, on main | yes: tensor and internal Hom | heading level changed only |
| F.6 | SchemeAndStackFoundations §§5.1–5.5 | yes, on main | yes: Chow groups, proper pushforward, first Chern class, Chern classes, normal cones | heading level changed only |
| F.6 | GrothendieckEulerForms Layers 2, 5 | yes, on main | yes: triangulated Grothendieck groups; Euler characteristics | heading level changed only |
| F.6 | LefschetzPencilsAndVanishingCycles §0.10 | yes, on main | not a supplier citation: absolute purity is named as that roadmap's | no `Needs` edge |
| F.7 | SchemeAndStackFoundations §§0.3, 5.4 | yes, on main | yes: `relativeProj`; `projectiveBundle_dual_convention` | heading level changed only |
| F.7 | StableReduction Layer 4 | yes, on main | yes: Rees-algebra blow-ups | heading level changed only |
| F.10.3 | DerivedModuleAlgebra §§0.2, 1.E.0 | yes, on main | yes: derived tensor products; finite models, with perfectness | heading level changed only |
| F.10.3 | DGAInfinity Layer 5 | yes, on main | yes: derived modules and perfect envelopes, with the perfect and compact comparison | heading level changed only |
| F.10.3 | PadicMeasuresIwasawaAlgebras §5.1 | yes, on main | yes: `projectiveDeterminant`, determinant lines of perfect complexes | heading level changed only |
| F.10.3 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes: enhancement and tensor | heading level changed only |
| F.10.4 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes: enhancement | heading level changed only |
| F.10.5 | EnhancedDerivedSheaves §§0.1–0.4 | yes, on main | yes: enhancement | heading level changed only |

- Source locators checked against the text: 8, all in the sampled sections (Stacks 01ZM = Limits Lemma 32.10.1; 09YQ = Theorem 59.51.3; 06UQ = Derived Categories Lemma 13.17.1; 0F7H, 0F7I, 0F7L, 0G2A; 03PL), each at the stated number with the stated hypotheses (stacks-09YQ lines 1410 and 3458; stacks-06UQ line 3062; stacks-0F7H lines 1650, 1663, 1951, 2019; stacks-01ZM line 1094).
- Seeded sample (§§0.5–0.11): only their heading levels changed; the locators above were read; §§0.10–0.11 cite SGA only (below).
- Library declarations opened: 0; the change names none.
- Cross-roadmap citations resolved on main: 56 section and layer ids in 13 roadmaps (table above), each heading opened; no other roadmap on main cites this roadmap by a layer, only by `§` ids, which are unchanged.
- The record: the README at `3b3edc3` has no layer as the progress tools read it; the head removes none, renames none and adds eight. No section tag exists in the file.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: six `declaration uses 'sorry'` warnings and nothing else; the file is unchanged.
- The pull request's text against the head: 45 sections, eight layers, the table of layer titles, "IDs, titles, heading anchors and mathematical text are preserved" and the placement of #3027's two sections all agree with the head; nothing outside the folder changes.
- Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves, LefschetzPencilsAndVanishingCycles; nothing shared (the change moves no ownership). #3027 conflicts (C01); the seven other open pull requests listed against this roadmap merge cleanly with this head.

Source independence: changed passages only; 8 passages (the eight layer titles) compared with 2 sources (the chapter lists of the Stacks project and of SGA 4), none shared; largest share Stacks, about 99 of some 200 locators; contents compared with the Stacks project: independent (EC.1 ↔ ch. 38, EC.2 ↔ chs. 58–59, EC.3–EC.4 ↔ ch. 59, EC.5 ↔ chs. 59 and 63, EC.6 ↔ ch. 61, EC.7 ↔ ch. 63 and SGA 4½, EC.8 ↔ ch. 64: neither one to one nor in the source's order).

Research link: the roadmap builds the étale foundations (SGA 4; SGA 4½; Bhatt–Scholze 2015) on which Deligne's Weil I and II and Beilinson–Bernstein–Deligne's perverse sheaves rest; its consumers WeilConjectures and FourierDeligneTransform use them. This rests on the README's overview and references.

## Not verifiable

- SGA 4, SGA 4½ and SGA 5 locators of §§0.9–0.11 (Exposé XVIII, [Cycle]): settled as uncertified, no text held; untouched by this change.
- The description's sentence that the umbrella reader gives identical results for 5,790 references, and that the area and topic checks pass: not rerun here; what was checked instead is that every heading keeps its text and order.

## Source issues

- none

## For the human reviewers

- none
