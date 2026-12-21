# Review of AnnularKhovanovHomology (pull request #3778 at 4b76fd5)

**Verdict:** accepted

**Summary.** Accepted: both previous remarks are repaired, and the changed passages introduce no new mathematical or dependency defect. There are no findings, small corrections or format notes. The previous observations about preprint sources and the rational-descent argument remain for human reviewers.

## Previous findings

- The previous report had no blocking findings.
- C01 — repaired: §5.7, lines 1057–1058, now says the proofs use coefficients through the existence of web isomorphisms; it no longer claims explicit maps or absence of scalar inversions.
- N01 — repaired: §2.2, lines 371–372, names `TauCeti.isPushout_fundamentalGroupoidOn` for gluing the cylinder ends; its pinned signature permits the disconnected intersection needed here.

## Verified sound

| Statement | Instances tried | Claimed values | Computed values | Result / change |
|---|---|---|---|---|
| §2.2: van Kampen input for the closure complement | Identity braids, `m = 0, 1, 2`; two arcs covering the base circle | `π₁ = F_m ⋊_id ℤ`; kernel `F_m`, quotient `ℤ` | Groups `ℤ`, `ℤ²`, `F₂ × ℤ`; kernels `1`, `ℤ`, `F₂`; intersection has two components, met by two basepoints | Consistent; added supplier applies |
| §5.7: existence of rational isomorphisms suffices | `X = Y = ℚ²`, `f = diag(2,3)`; control `diag(0,3)` | Both composition maps on `M₂(ℚ)` are surjective precisely when `f` is invertible | Determinants `36,36`; inverse `diag(1/2,1/3)`; control determinants `0,0`. Values persist over every characteristic-zero field | Consistent; no claim that inverses avoid scalar division |
| §5.7: additive cancellation, QRS (3.6) | `W = S = ℚ`; differential `d = (1/2,0): ℚ² → ℚ` | Equivalent to `W` in degree zero: `H⁰ = ℚ`, `H¹ = 0` | `h=(2,0)ᵀ`, `i=(0,3)ᵀ`, `p=(0,1/3)`: `dh=pi=1`, `hd+ip=I₂`; kernel rank `1`, cokernel rank `0` | Consistent with the revised coefficient argument |

The rows of the untouched statements stand as in the previous review, of `ee40d5b`.

- Source locators: two sources reopened for the changed §5.7 passage, also in the seeded sample: Queffelec–Rose, Proposition 5.1, Lemma 5.2 and (5.4)–(5.7), printed pp. 19–22; Queffelec–Rose–Sartori, Theorem 3.2 and (3.6)–(3.8), printed pp. 10–12. They use web isomorphisms and additive cancellation as stated; other sampled passages are unchanged.
- Pinned library: `TauCeti/AlgebraicTopology/FundamentalGroupoid/Pushout.lean`, lines 301–302 and 413–428, supplies `isPushout_fundamentalGroupoidOn`, with an interior cover and basepoints meeting every path component of both sets and their intersection.
- Supplier passages: Foams §§2.10 and 4.1 supply finite-dimensional degree-zero morphism spaces and scalar change for the rational-descent argument; GeometricTopology §4.2.8, Artin.G and Artin.F, supplies the marked cylinder complement and Artin action. The correction changes neither contract.
- Section-check evidence: all 14 reported references resolve to 13 distinct sections on main: TwoKacMoodyAlgebras §§0.7, 5.1, 5.2, 6.1; EquivariantGlNLinkHomology §§2.2, 2.3, 3.1, 3.2; KnottedSurfaceMovies §§2.3, 3.1, 3.2, 4.2, 4.5. Their passages were opened, not just their headings.
- Dependency-check output: `depcheck: 59 roadmaps, 212 edges, 0 problem(s)`. No UPWARD or CYCLE line. The automatic checks report no other failure, including the targeted build.
- Elaboration: `Suggested.lean` elaborates with only the two expected `sorry` warnings, at lines 60 and 78. Its four declarations and elaborated signatures are unchanged; no Lean statement was touched.
- Pull-request text: the title, summary block and description agree with the head's coefficients, suppliers, headline scope and Lean declarations. Neither repair changes what they describe. No file changed outside the folder; the folder adds a new roadmap, and `core = true` agrees with topology.

Overlap check: read the scopes of GlNLinkHomologyFunctoriality, OddKhovanovHomology, EquivariantGlNLinkHomology, KnottedSurfaceMovies and KhovanovHomology, and the relevant Foams, TwoKacMoodyAlgebras and GeometricTopology passages. Owners remain: Foams—foam morphisms and scalar change; TwoKacMoodyAlgebras—traces and foamation; EquivariantGlNLinkHomology—colored complexes; GlNLinkHomologyFunctoriality—functoriality; KnottedSurfaceMovies—surface diagrams and movies; KhovanovHomology—ordinary theory; OddKhovanovHomology—odd/unified theory; GeometricTopology—Artin action; AnnularKhovanovHomology—annular evaluation. The diff adds no construction or competing ownership.

Source independence: changed passages only; one revised mathematical passage compared with two sources, and the new supplier annotation with its pinned declaration; no copied expression or reused source material found. Largest locator share remains Queffelec–Rose, as in the previous review. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: Layers 3–5 state the annular theories of Asaeda–Przytycki–Sikora (2004), Roberts (2013), Grigsby–Licata–Wehrli (2018), Queffelec–Rose (2018), Auroux–Grigsby–Wehrli (2015) and the derived traces of Gorsky–Hogancamp–Wedrich (2022); Layer 7 is Rozansky (2010 preprint) and Willis (2021). Rests on the README's references and the sources read.

Scope: mainstream mathematics — low-dimensional topology; headlines in Asaeda–Przytycki–Sikora, Algebr. Geom. Topol. 4 (2004); Roberts, Geom. Topol. 17 (2013); Grigsby–Licata–Wehrli, Compos. Math. 154 (2018); Auroux–Grigsby–Wehrli, Trans. AMS 367 (2015), verified from arXiv journal references; Queffelec–Rose, Willis as the README gives. No cited author is the pull request's.

## Not verifiable

- Section prerequisites must resolve to existing sections and contain no dependency cycles so the work can be scheduled; the script verifying these requirements is unavailable in this checkout, so its supplied results were assessed against the cited roadmaps on main.
- The earlier limitations concerning Morton's unavailable source and the publication venues not independently verified in that review remain unchanged; neither repair adds a source or changes a venue claim.

Automatic checks set aside as false positives: the section check reports 14 unresolved references to TwoKacMoodyAlgebras, EquivariantGlNLinkHomology and KnottedSurfaceMovies because those roadmaps are absent from this branch; all three are on main, and all 13 distinct cited section ids exist there and carry the cited material.

## Source issues

- none

## For the human reviewers

- Two sources carry no journal reference in the README: Queffelec–Rose–Sartori (arXiv:1802.04131), on which §§5.7–5.8 rest for the route through current algebras, and Rozansky (arXiv:1011.1958), the source of §§7.1 and 7.3.
- The descent from `ℂ` to `ℚ` in §5.7 is the roadmap's own short argument (linear algebra over an infinite field), not a statement of either cited paper; it supports a result those papers state over `ℂ`, and adds no target.
