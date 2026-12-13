# Review of AlgebraicModuliForArithmeticGeometry (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** An incremental re-review of the 95 lines changed since `1e7b061`. All of them come from the merge of `main`: 21 lines of the README cite ModularCurves by its section numbers in place of its former letter labels, and the generated status and progress files are `main`'s. Every renumbered citation resolves to the section the old label named, the folder still differs from `main` only by §7.10.3, and the title and description agree with this head. The folder is accepted, with no small correction and one format note carried from the previous review, which does not block; nothing is left for a human to decide.

## N01 — Untouched text: in the *Needs:* line of §7.6a (README.md line 9333), Mathlib `AlgebraicGeometry.Scheme.Pullback` is a namespace (`Mathlib/AlgebraicGeometry/PullbackCarrier.lean`), not a declaration; "Mathlib's fibre products of schemes" would say what is used.

## Previous findings

The previous report (of `1e7b061`) had no finding R01, R02, … and no small correction; its format note is accounted for here.

- N01 there (untouched text, a namespace cited as a declaration) — not repaired: carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| *Needs:* of §§1.1, 1.3, 1.7 and Layer 1 Dependencies: ModularCurves §0.7 (was §0G) | ModularCurves former-label table and heading at this head | table: Layer 0G → 0.7; §0.7 "Parameter spaces for subgroup schemes" owns the Grassmannian of a finite locally free module, rank-N quotients | Same section as before; none |
| *Needs:* of §3.5 and Layer 3 Dependencies: ModularCurves §§0.3, 0.5, 0.6 (were 0C, 0E, 0F) | table rows and headings | 0C → 0.3 "Finite quotients and torsors"; 0E → 0.5 "Effective descent and spreading out"; 0F → 0.6 "Hom-schemes and closed loci" (finite locally free Weil restriction) | Same sections; none |
| *Needs:* of §5.2: ModularCurves §§3.5, 0.5, 0.3 (were 4C, 0E, 0C) | table rows and headings | 4C → 3.5 "Rigidifiers and KM 4.7.0"; others as above | Same sections; none |
| *Needs:* of §8.3: ModularCurves §§8.2, 7.4 (were 7B, 7D) | table rows and headings | 7B → 8.2 "Local algebra and local schemes"; 7D → 7.4 "Universal deformations of elliptic curves" | Same sections; none |
| Citations of ModularCurves left with letter labels in prose (§0C, §0E, §0F, §0G, §4C, §9D) | former-label table of ModularCurves | each label has a row; the table says old labels resolve through it | Valid; none |
| Folder against `main` | diff of the folder with `main` as merged and with the merge base | README only, 18 insertions, 3 deletions (§7.10.3 and its three list lines), as at `1e7b061`; PROGRESS.md and STATUS.md identical to `main` | No new change of the pull request's own; none |
| Title: 54 declarations closed | sum of the description's bullets | 35 + 2 + 4 + 6 + 4 + 1 + 2 = 54 | Agrees; none |
| Description: 35 new units in 12 suppliers; files changed | table rows; diff against the merge base | 11+6+3+3+2+1+2+1+1+3+1+1 = 35 over 12 rows; 29 files: 24 README, 5 `Suggested.lean` | Agrees; none |
| Description: other adders of §7.10.3 | heads of #4856 and #3027 | #4856: §7.10.3 "Smooth charts through rational points", §7.10.4; #3027: §7.10.3 "Relative representability of Picard sheaves…" | Agrees; none |

The rows for the statements of the folder stand as in the previous review, of `1e7b061`: no statement changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §§1.1, 1.3, 1.7, Layer 1 Dependencies | ModularCurves §0.7 | yes: "Parameter spaces for subgroup schemes" | yes: the relative Grassmannian of a finite locally free module and its closed loci | formerly cited as §0G |
| §3.5 (affine restriction comparison) | ModularCurves §0.6 | yes: "Hom-schemes and closed loci" | yes: Weil restriction along finite locally free `Z/S` of `X/Z` affine of finite presentation | formerly §0F |
| §3.5 (finite quotient comparison), §5.2 | ModularCurves §0.3 | yes: "Finite quotients and torsors" | yes: finite quotients, free actions, torsors | formerly §0C |
| §3.5 (polarized and finite moduli descent), §5.2 | ModularCurves §0.5 | yes: "Effective descent and spreading out" | yes: effective descent with cocycle and uniqueness | formerly §0E |
| §5.2 | ModularCurves §3.5 | yes: "Rigidifiers and KM 4.7.0" | yes: the elliptic level rigidifier | formerly §4C |
| §8.3 | ModularCurves §§8.2, 7.4 | yes: "Local algebra and local schemes", "Universal deformations of elliptic curves" | yes: completed local ring against the marked deformation ring; universal deformation | formerly §§7B, 7D |
| §1.1 (projective bundle, Segre and Veronese maps; *Needs:* unchanged) | SchemeAndStackFoundations §§0.3, 5.4 | yes: "Proj, base change and the relative Proj", "Projective bundles and Chern classes" | yes: relative Proj of a graded quasi-coherent algebra with base change; projective bundles of locally free sheaves | lines untouched by the change; resolved again |
| §1.1 | StableReduction Layer 2 | yes: "coherent curve theory, duality, and positivity", with §2.5 "Line bundles, projective morphisms and relative Proj" | yes: tensor powers of invertible sheaves, projective morphisms over a general base, relative Proj and twisting sheaves | layer-level citation; §2.5 is the unit used |
| §1.1 | AlgebraicVectorBundles L0C | yes: its label table gives L0C as Layer 3 "symmetric and exterior powers, determinant" | yes: the symmetric algebra of a quasi-coherent module | old label resolved through the supplier's table |
| §1.5 (Hilbert polynomial comparison) | GroebnerGeometry Layers 2 and 4 | yes: "semigroup presentations, normalization and degree" (§§2.6–2.7), "Rees algebras and flat initial families" (§4.9) | yes: Hilbert functions and series of semigroup algebras and of graded modules, compared with the same polynomial | layer-level citation |
| §1.5 (sheaf Euler characteristic, Castelnuovo–Mumford regularity) | JacobianChallenge Layer B | yes: "coherent cohomology over `k`", §B.1 "Coherent sheaves and cohomology" | yes: finite-dimensional coherent cohomology over a field, used for the Euler characteristic of twists | layer-level citation |
| §1.5 (Hilbert polynomials in families, uniform regularity) | JacobianChallenge Layer C | yes: "relative coherent cohomology and base change", §§C.1–C.2 | yes: coherent higher direct images under proper morphisms; flat base change, semicontinuity, cohomology and base change | layer-level citation |
| §1.5 | SchemeAndStackFoundations §§5.1–5.3, 4.12, 4.14 | yes: "Rational equivalence, Chow groups…", "Proper pushforward…", "The first Chern class", "Generic flatness, flattening…", "Hilbert and Quot schemes" | yes: degrees of zero-cycles and the first Chern class; flattening stratification; the projective Quot scheme with its universal quotient | untouched lines; resolved again |
| §1.5 | StableReduction Layer 2 | yes: §2.1 "Coherent cohomology in families" | yes: higher direct images of coherent sheaves, cohomology and base change, semicontinuity for flat coherent sheaves over locally Noetherian bases | layer-level citation |
| §3.5 (affine restriction comparison) | ReductiveGroupsPartII RG2.0a.1 | yes: "the functor and its representing algebra", with the labelled statements *weil-restriction-representing-algebra* and *weil-restriction-base-change* | yes: the representing algebra of a Weil restriction along a finite locally free extension; base change, composition and products | both labels present in RG2.0a.1 |
| §3.5 | SchemeAndStackFoundations §§1.4, 1.5, 1.6, 1.8, 1.9, 1.10, 1.11, 1.14a | yes: all eight headings present (algebraic spaces, étale equivalence relations, quotients and presentations, fibre products and étale-local properties, separation and properness, small étale site, quasi-coherent modules, Artin's bootstrap) | yes: quotient sheaves of étale equivalence relations; quasi-coherent modules on spaces; fppf descent of algebraic spaces | text gained from `main` leaves these headings unchanged |
| §3.5 (polarized descent comparison) | StableReduction Layer 2 | yes: §2.5 and §2.8 "Effective étale descent of polarized schemes" | yes: relative ampleness and projectivity local on the base; effective étale descent of polarized schemes | layer-level citation |
| §5.2 | SchemeAndStackFoundations §§1.15, 1.17, 1.18, 1.19, 1.20, 1.21, 1.23 | yes: torsors; categorical and geometric quotients; stacks in groupoids; representable morphisms and algebraic stacks; inertia and the setoid criterion; quotient stacks; moduli functors, fine and coarse moduli | yes: torsor descent, representable morphisms, the setoid criterion, quotient stacks, fine moduli spaces | untouched citations; resolved again |
| §8.3 | SchemeAndStackFoundations §§0.9, 0.21, 1.3, 1.4, 1.7, 1.8, 1.18, 1.19, 1.20, 1.21, 4.1, 4.2, 4.3, 4.4, 4.7, 4.10 | yes: all sixteen headings present at this head | yes: limit preservation, G-rings, étale atlases, points of spaces, 2-fibre products, inertia, the lifting criterion, the Artinian category, deformation functors, versality and hulls, formal spectra, Grothendieck existence | untouched citations; resolved again |
| §8.3 | `ParameterFormalExports`, Layer 5 (no other roadmap: this roadmap's own definition in §8.3 and its own Layer 5) | yes: defined in §8.3 of this README | yes: the formal exports of a represented parameter functor at a finite-type point | an internal reference, listed because it reads like a roadmap name followed by a layer |
| §7.10.3 (unchanged; resolved again) | SchemeAndStackFoundations §§1.14a, 4.1, 4.4; DeformationAndDerivedPatchingAlgebra §§1.10, 2.5, 3.3; AdicSpacesPartIII R2.1 | yes: all seven headings present at this head | yes, as in the previous review | SchemeAndStackFoundations gained text from `main`; the cited headings are unchanged |

- **Changed passages:** 21 README lines (19 *Needs:* lines and 2 Dependencies paragraphs), each changing only ModularCurves labels to section numbers; PROGRESS.md (+9) and STATUS.md are generated and equal `main`'s.
- **Seeded sample and locators:** no sampled target lies in a changed passage (the changed lines are in §§1.1, 1.3, 1.7, 3.5, 5.2, 8.3 and two Dependencies paragraphs); no source locator changed. The README flags no locator as unverified.
- **Library at the pins:** 1 declaration name opened, `AlgebraicGeometry.Scheme.Pullback`, a namespace in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean` (N01).
- **Cross-roadmap citations resolved at this head:** 7 sections of ModularCurves (its README equals `main`'s), 7 sections of the 3 suppliers of §7.10.3, and every other roadmap cited by a *Needs:* line of the units holding a changed line (§§1.1, 1.3, 1.5, 1.7, 3.5, 5.2, 8.3): 32 sections of SchemeAndStackFoundations, Layer 2 of StableReduction, Layers 2 and 4 of GroebnerGeometry, Layers B and C of JacobianChallenge, ReductiveGroupsPartII RG2.0a.1 and AlgebraicVectorBundles L0C; §7.10.3 is still cited by EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2.
- **Automatic checks and elaboration:** every automatic check of the worker passed (one note of form on `import Mathlib`). The dependency check prints `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean`, unchanged, elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.
- **Record:** against the merge base no heading is removed and one is added (§7.10.3); all 9 layers keep their ids and titles; no Lean declaration changes. Nothing outside `TauCetiRoadmap/` changes.
- **Pull request text:** title and full description read at the live body (the quoted copy is cut): the table row, the bullet "§7.10.3 against its source", the first-time-supplier bullet, the bullet on other open pull requests (which also says that `main`, with the citations rewritten by section ids, is merged in) and the counts above agree with this head. Statements about the other folders were not checked here.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero and DeformationAndDerivedPatchingAlgebra as in the previous review; nothing shared beyond what is cited (Artin's bootstrap and smooth lifting owned by SchemeAndStackFoundations §§1.14a, 4.1; the bound on the relations of a hull owned by DeformationAndDerivedPatchingAlgebra §2.5; Grassmannians of finite locally free modules, finite quotients and Weil restriction owned by ModularCurves §§0.3, 0.6, 0.7). No open pull request drops an id this roadmap cites; #4856 and #3027 each add another §7.10.3, with subjects different from this one's, and the description says that whichever merges after another renumbers its unit and its citations.

Source independence: changed passages only; the changed passages are section numbers of another roadmap and hold no prose from a source, so 0 passages compared. As in the previous review: largest share of the change's locators EHS12, 1 of 1, none shared. Arrangement not compared: no layer is added, removed or reordered.

Research link: §7.10.3 is Proposition 4.2 of Ekedahl–Hyland–Shepherd-Barron (arXiv 1210.0342, 2012), which they apply in Corollary 4.3 to families of Enriques surfaces; EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2 use it toward non-liftability of supersingular Enriques surfaces to W₂. Rests on the README and the EHS12 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
