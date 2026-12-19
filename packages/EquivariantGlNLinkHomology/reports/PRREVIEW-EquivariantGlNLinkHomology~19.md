# Review of EquivariantGlNLinkHomology (pull request #7229 at 16a3d48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `992c940`. The change repoints this roadmap's citations of the diagram carriers, the local planar calculus, the planar move relation, the move dictionary and the affine chart from KhovanovHomology to the new LinkDiagrams roadmap; I read each new id in LinkDiagrams at this head beside the merge-base KhovanovHomology section it replaces, and KhovanovHomology §§3.6 and 4.6 at this head, and each states what this roadmap uses. Accepted with one small correction, the same as in the previous review of this head and not yet repaired: the generic presentations of smooth links that §3.2 and Conventions 7 take from KhovanovHomology §4.6 are now LinkDiagrams §2.6's. No format notes; nothing is left for a human to decide.

## C01 — The generic presentations of smooth links, and the move words comparing two of them, are LinkDiagrams §2.6's, which §3.2 and Conventions 7 do not cite

§3.2 (line 462) defines the colored complex of a smooth colored link and of a knot in `S³` "through the generic presentations of KhovanovHomology §4.6", with comparison equivalences between choices, and its *Needs:* line (line 465) lists KhovanovHomology §4.6 and LinkDiagrams §§1.9, 2.9, 3.3. An implementer who needs the theorem that two generic presentations of isotopic labelled links differ by a supported move word finds it in none of the LinkDiagrams sections cited: at this head it is LinkDiagrams §2.6, which constructs "generic representatives and chosen comparison isotopies for arbitrary finite labelled smooth links" and proves the relative labelled Reidemeister theorem. KhovanovHomology §4.6 itself now cites LinkDiagrams §§2.6, 2.8–2.9 and applies them to Khovanov's complex only. Nothing is false: KhovanovHomology §4.6 does choose a generic realized diagram for each smooth link, so the dependency is still reached through it.

You could cite LinkDiagrams §2.6 for the generic presentations in the sentence of §3.2 and in Conventions 7 (line 113), and add it to the *Needs:* line of §3.2, the Layer 3 Dependencies (line 562), `### From LinkDiagrams` (line 1081) and this roadmap's entry among LinkDiagrams' downstream consumers. KhovanovHomology §4.6 could then stay as the pattern of the smooth-link argument, or go.

## Verified sound

Previous review (same head): no findings; its C01 is not repaired (the head has not moved) and stands above.

Adversarial table. The diff changes no statement, only the supplier ids under Conventions 7 and statements 2.1 and 3.2; the rows cover those and the sampled targets read in the cached sources.

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions 7 via LinkDiagrams §3.3 (affine chart) | `y = (1,0,0)`; south pole; `p = (0,0,0,1)` | inverse: `(2y/2, 0/2) = ((1,0,0), 0)`, norm 1; `φ = v/(1−0) = y`; south pole ↦ `0`; at `p` denominator `1 − w = 0`, excluded | holds; text equals merge-base KhovanovHomology §7.3 up to ids | none |
| §2.1 disc/band model (LinkDiagrams §1.6) | standard trefoil code | `V − E + F = 3 − 6 + 5 = 2`; tree 2 edges, 4 bands, 5 boundary cycles | holds; equals merge-base KhovanovHomology §1.6 | none |
| §2.1 crossing sign vs DiagrammaticCoherence §1.4 | `v_over = (π,1,0)`, `v_under = (−π,1,0)` | `det = π·1 − 1·(−π) = 2π > 0`; writhe `+1` as in Conventions 6 | consistent | none |
| §3.2 via LinkDiagrams §1.9 | first move on an arc; clasp across two faces | R1: `ΔV, ΔE, ΔF = 1, 2, 1`, `Δχ = 0`; clasp: `Δχ = −2`, not planar | planar relation = `ReidemeisterEquiv` on planar codes; equals first paragraph of merge-base KhovanovHomology §4.2 | none |
| §3.2 / §3.1 first-move Check | positive `1`-labelled kink, general `N` | `q^(N−1)[N] − q^N[N−1] = (q − q⁻¹)/(q − q⁻¹) = 1` | holds | none |
| §3.3 conversion exponent | `a = b = 1` | `(k − 1) − (k + (N − 1)) = −N = −1·(N − 1 + 1)` | holds | none |
| §5.3 generalized Lee theorem Check | positive Hopf link, `N = 3`; `N = 2` | `3² = 9` colorings, 3 constant in degree 0, 6 in degree `2·lk = 2`; `N = 2`: `2 + 2` | holds; RW15 Theorem 1 read (sum over `b_{i,j}`, `0 ≤ b_{i,j} ≤ N_j`, over `ℂ`, homological grading preserved) | none |
| §5.3 Check, knot colored 2, `N = 4` | — | `binom(4,2) = 6` | holds | none |

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | LinkDiagrams §1.6 | yes | yes: open models, disc/band model | former KhovanovHomology §1.6 |
| 2.1 | LinkDiagrams §1.8 | yes | yes: gluing of open models, exterior closure | former KhovanovHomology §1.8 |
| 2.1 | Foams §7.2 | yes | yes: planar operations and substitution | citation unchanged |
| 2.1 | DiagrammaticCoherence §1.4 | yes | yes: the positive crossing | citation unchanged |
| 3.2 | KhovanovHomology §4.6 | yes | yes: a chosen generic representative of each smooth link, with comparison equivalences | the diagram-level theorem is LinkDiagrams §2.6 (C01) |
| 3.2 | LinkDiagrams §1.9 | yes | yes: planar relation agrees with `TauCeti.OrientedPDCode.ReidemeisterEquiv` on planar codes | former KhovanovHomology §4.2, first paragraph |
| 3.2 | LinkDiagrams §2.9 | yes | yes: dictionary of the three move relations | former KhovanovHomology §4.3 |
| 3.2, Conventions 7 | LinkDiagrams §3.3 | yes | yes: chart of `S³` at `(0,0,0,1)`, orientation transport | former KhovanovHomology §7.3 |
| Contracts, 1.5 | KhovanovHomology §3.6 | yes | yes: totalized insertion with its sign | unchanged apart from its own LinkDiagrams pointer |

- Record check: merge-base README against head: 7 layers and every section id kept with its subject; one heading added (`### From LinkDiagrams`); `Suggested.lean` unchanged.
- Cross-roadmap citations resolved at this head: 9 (table above), 5 of them compared with the merge-base KhovanovHomology text they replace; LinkDiagrams' downstream-consumer entry for this roadmap names exactly §§1.6, 1.8, 1.9, 2.9, 3.3.
- Source locators read this round: RW15 Theorem 1 and Theorem 2 (RW15 lines 69–80, 137–139), QR14 Theorem 4.8 (QR14 line 4016), ETW17 Remark 3.8 (ETW17 line 1115); the sections the change touches (2.1, 3.2) carry no source locator.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 48, 80), nothing else. The file is unchanged since the merge base, so the padding probe was not repeated.
- Dependency check: `depcheck: 52 roadmaps, 185 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 992c940595bd`. The worker's other automatic checks passed.
- Pull request text: the sentence that the citations of the moved units are repointed in EquivariantGlNLinkHomology matches the diff; KhovanovHomology's consumers name this roadmap for §§3.6 and 4.6, as the head's contracts do.
- Another open pull request (the SoergelBimodules roadmap) changes this folder; the two merge cleanly.
- Downstream use (the statement the change touches): colored invariance of §3.2, 6 clauses: colored PD-codes → §2.1 with LinkDiagrams §1.6; equivalence → `TauCeti.OrientedPDCode.ReidemeisterEquiv`; planar moves → LinkDiagrams §1.9; dictionary → LinkDiagrams §2.9; local equivalences → §3.1; smooth links and `S³` → KhovanovHomology §4.6 (LinkDiagrams §2.6, C01) and LinkDiagrams §3.3.

Overlap check: read GlNLinkHomologyFunctoriality, EquivariantKhovanovHomology, AnnularKhovanovHomology (open), Foams, KnottedSurfaceMovies, TwoKacMoodyAlgebras (main); nothing shared: the objects the change repoints have the single owner LinkDiagrams, and this roadmap owns none of them.

Source independence: 9 changed passages compared (changed passages only) with 4 sources, none shared: every changed passage is a roadmap citation. Largest share ETW17, about 23 of about 95 locators. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5–7 state Rose–Wedrich's split deformation theorem (2016), the generalized Lee theorem of Gornik (2004), Lobb (2009) and Wu, and the filtration invariants of Lewark–Lobb (2016), which Lobb's slice-genus bound and the sl(N) concordance invariants rest on; from the README's summary and references.

Scope: mainstream mathematics — Rose–Wedrich, Geom. Topol. 20 (2016); Ehrig–Tubbenhauer–Wedrich, Proc. LMS 117 (2018); Lobb, Adv. Math. 222 (2009); Lewark–Lobb, Proc. LMS 112 (2016). Venues verified from arXiv journal references with DOIs. The change adds no section, target or source.

## Not verifiable

- Sampled targets 1.1, 1.2, 4.1, 4.2, 6.2 and 7.1 where they rest on Krasner, Wu, Gornik, Lobb and Lewark–Lobb: these texts are not among the roadmap's cached sources, and the passages are untouched by the change, so they were not read.

## Source issues

- **Misprint** in ETW17 at Definition 3.3, display (3-2) (arXiv v2): the source puts term `k` of the positive `(a, b)` crossing complex at `q^(k − x)`, `x = b(N − b)`; it should be `q^(k + x)`, since for `a = b = 1` the printed offset makes a positive curl `q^(2−2N)` times the strand; affects a stated result.

## For the human reviewers

- none
