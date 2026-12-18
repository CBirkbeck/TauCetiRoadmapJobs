# Review of EquivariantGlNLinkHomology (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `992c940`. The change moves this roadmap's citations of the diagram carriers, the local planar calculus, the planar move relation, the move dictionary and the affine chart from KhovanovHomology to the new LinkDiagrams roadmap. I checked every moved id against the LinkDiagrams and KhovanovHomology READMEs at this head and against the merge-base text: each new id holds the same statement as the old one, and KhovanovHomology §§3.6 and 4.6 are unchanged. Accepted with one small correction: §3.2 and Conventions 7 take the generic presentations of smooth links from KhovanovHomology §4.6, but they now belong to LinkDiagrams §2.6, which this roadmap does not cite. There are no format notes, and nothing is left for a human to decide.

## C01 — The generic presentations of smooth links, and the move words that compare two of them, are now LinkDiagrams §2.6's, which §3.2 and Conventions 7 do not cite

§3.2 (line 462) defines the colored complex of a smooth colored link and of a knot in `S³` "through the generic presentations of KhovanovHomology §4.6", with comparison equivalences between choices. Its *Needs:* line (line 465) lists KhovanovHomology §4.6 and LinkDiagrams §§1.9, 2.9, 3.3. An implementer looking for the theorem that two generic presentations of isotopic labelled links are related by a supported move word will not find it in the cited sections. At this head that theorem is LinkDiagrams §2.6, which "Construct[s] generic representatives and chosen comparison isotopies for arbitrary finite labelled smooth links" and proves the relative labelled Reidemeister theorem. KhovanovHomology §4.6 cites LinkDiagrams §§2.6 and 2.9 itself and only applies them to Khovanov's complex. Nothing becomes false, because the dependency is still reached through KhovanovHomology §4.6.

You could cite LinkDiagrams §2.6 for the generic presentations in the sentence of §3.2 and in Conventions 7 (line 114), and add it to the *Needs:* line of §3.2, the Layer 3 Dependencies (line 562), `### From LinkDiagrams` (line 1083) and LinkDiagrams' entry for this roadmap under its downstream consumers. KhovanovHomology §4.6 could then stay as the pattern of the smooth-link argument, or be dropped.

## Verified sound

Adversarial table. The diff changes no statement, only the supplier ids under statements 2.1 and 3.2 and Conventions 7. The rows below cover the statements whose citations the change moved, and the sampled targets read in cached sources.

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Conventions 7 / LinkDiagrams §3.3 affine chart | `y = (1,0,0)`; south pole; `p = (0,0,0,1)` | inverse gives `((1,0,0), 0)`, norm 1; `φ` returns `(1,0,0)`; south pole ↦ 0; at `p`, `1 − w = 0` excluded | holds; text matches former KhovanovHomology §7.3 apart from ids |
| §2.1 open models / disc/band model (LinkDiagrams §1.6) | standard trefoil code | `V = 3`, `E = 6`, `F = 5`, `χ = 2`: planar; spanning tree 2 edges, 4 bands, 5 boundary cycles | holds; LinkDiagrams §1.6 matches former KhovanovHomology §1.6 |
| §2.1 crossing sign vs DiagrammaticCoherence §1.4 | fixed crossing `v_over = (π,1,0)`, `v_under = (−π,1,0)` | `det = π·1 − 1·(−π) = 2π > 0`, writhe `+1` = `crossingSign 1` of Conventions 6 | consistent |
| §3.2 via LinkDiagrams §1.9 (planar moves) | first move on an arc; clasp across two faces of one component | R1: `ΔV = 1`, `ΔE = 2`, `ΔF = 1`, `Δχ = 0`; clasp: `Δχ = −2`, not planar, so not a planar generator | planar relation = `ReidemeisterEquiv` on planar codes, as cited |
| §3.2 colored invariance, `1`-labelled kink (3.1 Check) | positive kink vs strand, general `N` | `q^(N−1)[N] − q^N[N−1] = 1` both sides; printed `q^(1−N)`, `q^(2−N)` give `q^(2−2N)` | holds with the `+x` normalization |
| §1.1 `specialization`, `circlePolynomial` | `N = 2`, `P = x² − hx − t`; `N = 0` | `e₁ ↦ (−1)·(−h) = h`, `e₂ ↦ (+1)·(−t) = −t`; `circlePolynomial 2 = X² − e₁X + e₂`; `N = 0`: both sides `1` | Lean = README §1.1 |
| §1.2 change of variable | `N = 2` | `P₂(x + a)`: `e₁' = e₁ − 2a`, `e₂' = e₂ − ae₁ + a²`; binomial formula gives same; `h' = h − 2a`, `t' = t + ha − a²` | holds |
| §1.3 `IsSplitSeparable`, `circleAlgebraEval_bijective` | `x³ − x` over `ℤ[1/2]` and over `ℤ`; `N = 0` | idempotents `1 − x²`, `(x² ± x)/2`, sum 1; over `ℤ` gap 2 is not a unit, only 4 idempotents vs 8 in `ℤ³`; `N = 0`: zero ring ↦ singleton, bijective | hypotheses needed and sufficient |
| §2.4 Euler characteristic Check | positive Hopf link, `N = 2` | `q⁻²P = q²(q² + 2 + q⁻²) + (q⁻² − q²)`; `P = 1 + q² + q⁴ + q⁶` | holds |
| §5.2 Check | `1`-labelled positive crossing | equal colors: `min(1,1) − 1 = 0`; distinct: `1 − 0 = 1` | matches ETW17 Lemma 3.13 degrees |
| §7.1 Check | unknot | quantum degrees of `A_(1,N){−(N−1)}`: `N − 1, …, 1 − N`; `j_r = 2r − N − 1`, symmetric | mirror formula holds |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | LinkDiagrams §1.6 | yes, disc/band models of planar codes | yes: open models and the disc/band model | identical to former KhovanovHomology §1.6 |
| 2.1 | LinkDiagrams §1.8 | yes, the local planar calculus | yes: gluing of open models, exterior closure | identical apart from layer pointers |
| 2.1 | Foams §7.2 | yes, planar operations and disk categories | yes: operations, substitution, planar equivalence | this PR changes only its supplier sentence |
| 2.1 | DiagrammaticCoherence §1.4 | yes, typed local move templates | yes: fixes the positive crossing, writhe `+1` | this PR changes only its supplier pointers |
| 3.2 | KhovanovHomology §4.6 | yes, invariance for smooth links | yes: chosen generic representative of each smooth link | its diagram-level content is LinkDiagrams §2.6 (C01) |
| 3.2 | LinkDiagrams §1.9 | yes, the planar move relation | yes: agrees with `ReidemeisterEquiv` on planar codes | former KhovanovHomology §4.2, first paragraph |
| 3.2 | LinkDiagrams §2.9 | yes, the dictionary of moves | yes: native, geometric and GeometricTopology moves compared | former KhovanovHomology §4.3 |
| 3.2, Conventions 7 | LinkDiagrams §3.3 | yes, the affine chart | yes: `S³` chart at `(0,0,0,1)`, orientation transport | former KhovanovHomology §7.3 |
| Contracts | KhovanovHomology §3.6 | yes, formal complexes with boundary | yes: totalized insertion with Koszul sign | unchanged at head |

- Record check: merge-base README against head layer by layer: 7 layers and every section id kept with its subject; one heading added (`### From LinkDiagrams`); `Suggested.lean` unchanged.
- Repointed ids resolved: 9 citations (LinkDiagrams §§1.6, 1.8, 1.9, 2.9, 3.3; KhovanovHomology §§3.6, 4.6; Foams §7.2; DiagrammaticCoherence §1.4), each compared with the merge-base KhovanovHomology text it replaces.
- Source locators: 25 located in the cached texts of ETW17, RW15, RoW17 and QR14 for sampled targets 1.3, 2.2, 2.4, 3.1, 5.1 and 5.2. Statements read against the README: ETW17 Theorem 3.5, Remarks 3.6 and 3.8, Definition 3.3 (display (3-2)), Lemma 3.13; RW15 Theorem 13, Proposition 20. The sampled target 3.2 that the change touches carries no source locator.
- Library declarations opened at the pin: `TauCeti.OrientedPDCode.ReidemeisterEquiv` (KnotTheory/PDCode/Oriented/Reidemeister/Equivalence.lean), `TauCeti.PDCode.IsPlanar` (KnotTheory/PDCode/Planar.lean), `TauCeti.OrientedPDCode` and `TauCeti.OrientedPDCode.crossingSign` (KnotTheory/PDCode/Basic.lean), `TauCeti.OrientedPDCode.Component` (KnotTheory/PDCode/Oriented/Component.lean), `TauCeti.SmoothCircleEmbedding` (KnotTheory/SmoothCircle.lean).
- Elaboration of `Suggested.lean`: only the two `sorry` warnings (lines 48, 80); the `#check @name` file of all 8 declarations matches README §§1.1 and 1.3, with no dropped binder.
- Dependency check: `depcheck: 45 roadmaps, 157 edges, 0 problem(s)`. LinkDiagrams, the new supplier, is this pull request's own folder and arrives on main with it. The other automatic checks passed.
- Other open pull requests changing this roadmap: one on CombinatorialHeegaardFloer and the Milnor conjecture changes the opening paragraph of Layer 7, and one adding SoergelBimodules changes the triply graded homology bullet of the scope. Both are disjoint from this change and merge cleanly with it.
- Downstream use (the statement the change touches): colored invariance of §3.2, 6 clauses: colored PD-codes → §2.1 with LinkDiagrams §1.6 and Tau Ceti `TauCeti.PDCode.IsPlanar`, `TauCeti.OrientedPDCode.Component`; equivalence → `TauCeti.OrientedPDCode.ReidemeisterEquiv`; planar moves → LinkDiagrams §1.9; dictionary → LinkDiagrams §2.9; local equivalences → §3.1; smooth links and `S³` → KhovanovHomology §4.6 (LinkDiagrams §2.6, C01) and LinkDiagrams §3.3.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology, AnnularKhovanovHomology (open), Foams, KnottedSurfaceMovies and TwoKacMoodyAlgebras (main). None owns the diagram carriers, planar move relation, move dictionary or affine chart that the change hands to LinkDiagrams. The three open roadmaps cite them at their former KhovanovHomology ids, which is a matter for the KhovanovHomology folder.

Source independence: 9 changed passages compared (changed passages only) with 4 sources; none paraphrases a source, since all repoint roadmap citations. Largest share ETW17, about 23 of about 95 source mentions. The diff adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layers 5–7 state Rose–Wedrich's split deformation theorem (2016), the generalized Lee theorem of Gornik (2004), Lobb (2009) and Wu (2011), and the filtration degrees of Lewark–Lobb (2016). Lobb's slice-genus bound (2009) and the Lewark–Lobb sl(N) concordance invariants (2016, 2019) rest on these. This rests on the README's summary and references.

Scope: mainstream mathematics — Rose–Wedrich, Geom. Topol. 20 (2016); Ehrig–Tubbenhauer–Wedrich, Proc. LMS 117 (2018); Lobb, Adv. Math. 222 (2009); Lewark–Lobb, Proc. LMS 112 (2016). Venues verified from arXiv journal references with DOIs. The change adds no section, target or source.

## Not verifiable

- Sampled targets 1.1 (Krasner Theorem 2), 1.2 and 4.1 (Wu, *Generic deformations*, Proposition 1.4, Corollary 1.5), 6.1 (Wu, *On the quantum filtration*, Theorem 1.1), 6.3 and 7.1 (Lewark–Lobb, Theorems 1.1, 1.2, 2.4, 3.7, 3.10, Proposition 2.13): these sources are not in the roadmap's source cache and are untouched by the change, so they were not fetched for this review.

## Source issues

- **Misprint** in ETW17 at Definition 3.3, display (3-2) (arXiv v2): the source puts term `k` of the positive `(a, b)` crossing complex at `q^(k − x)`, `x = b(N − b)`; it should be `q^(k + x)`: for `a = b = 1` the printed offset makes a positive curl `q^(2−2N)` times the strand, and `+x` gives the strand; affects a stated result (Remark 3.8, first-move invariance).

## For the human reviewers

- none
