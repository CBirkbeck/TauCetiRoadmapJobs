# Review of GeometricTopology (pull request #6794 at 108139c)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has 0 changed lines since `4c201a8`, so both findings of the previous review stand unrepaired and block. The new sections 1.7.3, 1.7.4 and 9.3.1 still make AlgebraicTopology and CotangentLagrangian suppliers of a roadmap they both consume (AlgebraicTopology §6.4 rests on Layer 1, where 1.7.3–1.7.4 cite it), and the list of 2-cells of 9.3.1, called complete, still omits the symmetry relation of the F-move. Four small corrections and one format note are carried over, none blocking; nothing is left for a human to decide.

## R01 (P2) — The new sections cite AlgebraicTopology and CotangentLagrangian as suppliers, and both of those roadmaps consume this one

An implementer of Layer 1 is sent to AlgebraicTopology Layer 6, whose own sections send them back to Layer 1, and the README contradicts itself about who supplies whom. The *Needs:* lines of 1.7.3 (line 985) and 1.7.4 (lines 1032–1033) cite "TauCetiRoadmap.AlgebraicTopology §§3.4, 6.3–6.4" and "TauCetiRoadmap.SymplecticGeometry.CotangentLagrangian §2.5"; that of 9.3.1 (line 9541) cites AlgebraicTopology §§1.3, 4.3, 4.5. Read again at this head and on `main`:

- AlgebraicTopology's supplier contracts (`### From TauCetiRoadmap.GeometricTopology`) say that this roadmap's "Layer 1's boundary, collar and two-sided tube conventions" are "consumed by 6.3–6.4", and its §6.4 (Poincaré–Lefschetz duality) builds the exterior collar from "GeometricTopology Layer 1". So Layer 1 here needs AlgebraicTopology Layer 6, which needs Layer 1 here: a cycle between the two layers.
- This README's Downstream consumers still says "Nothing of AlgebraicTopology is consumed here" (line 10446) and lists CotangentLagrangian among the roadmaps that "consume Layer 1's tubular neighbourhoods" (lines 10459–10461); CotangentLagrangian's Layers 4 and 5 indeed need GeometricTopology §1.5, and it has a `### From TauCetiRoadmap.GeometricTopology` of its own. Each pair of roadmaps cites the other.

The automatic check of the direction of supply reports 40 roadmaps, 141 edges and no problem, so it does not see these edges; they are in the text all the same.

The smallest repair moves ownership rather than adding edges. Section 1.7.4 (which needs duality and the Maslov signature) and whatever of 1.7.3 needs duality belong after both AlgebraicTopology and CotangentLagrangian: state them in ModularFunctorsAndAnomalyReconstruction, in sections of their own, with a sentence saying that they are geometric topology. What remains here can rest on this roadmap and the pins alone: 1.7.3's intersection form is that of §1.7, its exact sequences are the pinned Mayer–Vietoris sequence the supplier contracts already name, and 9.3.1's van Kampen presentation is Tau Ceti's (AlgebraicTopology §1.3 itself only consumes it). If instead the three sections stay as they are, the sentences at lines 10446 and 10459–10461 are false and the supplier contracts lack both roadmaps; and that leaves the cycle.

## R02 (P2) — The 2-cells of 9.3.1 are called "the complete source relations", but the list omits the symmetry relation of the F-move

9.3.1 (lines 9520–9524) builds "the 2-complex whose cells are the complete source relations: rotation, commuting disjoint moves, cut associativity, cylinder, the two triangle/braid relations and the Dehn-twist relation", and then asks for a proof that this complex is simply connected. Bakalov–Kirillov's genus-zero relations (their §4.7) are seven: the Rotation axiom, Commutativity of disjoint union, Symmetry of the F-move, Associativity of cuts, the Cylinder axiom, the Braiding axiom (two relations) and the Dehn twist axiom (`bk` lines 481–551, read again for this review). Their Main Theorems 4.9 and 4.24 are about the complex with all of them; the maximal-marking version of their §5 lists "Symmetry of F" again among its relations (`bk` line 841). The list here has six: an implementer who attaches the listed cells builds a complex for which the cited theorems prove nothing, and the loop of the missing relation has no cell to contract it.

Add "symmetry of the F-move" to the list; nothing more is needed in the next paragraph, whose relations are named only by example.

## C01 — The source locators of the three sections are labels of the TeX files, which a reader of the papers cannot find

"AxiomsMF", "weightunion, comp and 4intrep", "dexsurf, dmark, subg0mv, …, tmtg0, tmtghi and smmaxsi", and "subg0rel", "g1n1r1, g1n1r2 and g1n2 in subghirel" inside the statement of 9.3.1, appear nowhere in the arXiv PDFs; the same labels stand in the four entries of References (lines 11612–11615). In the versions cited, what the sections use is at:

- Andersen–Ueno (math/0611087v1), §2: Definitions 2.1–2.4, the gluing construction before Remark 2.3 with `L_c = q_*⁻¹(n_*(L))`, Remark 2.3, Definition 2.8, Remark 2.4.
- Andersen–Petersen (1602.04907v2): Proposition 5.1.1.
- Gilmer–Masbaum (0912.4706v3): §2, equation (1), Lemmas 2.1 and 2.2; §3, equation (2); §8, equation (15).
- Bakalov–Kirillov (math/9809057v1): Definitions 2.1, 2.5, 3.3 and Proposition 3.4; §4.1, §4.7, Main Theorem 4.9; §4.19, §4.22 with (4.14)–(4.16), Example 4.23, Main Theorem 4.24; Theorem 5.1 and Lemma 5.2.

## C02 — "Prove the Wall nonadditivity formula" in 1.7.4 names a theorem without stating it or giving a locator

Lines 1023–1026 ask for "an actual associated 4-manifold with this signature" and "the Wall nonadditivity formula with the same boundary-intersection orientation", and the Source line says the theorem "is a proof target here". Neither the 4-manifolds, nor the three Lagrangians, nor the sign are given, and Wall's paper is not in References. The instance the section needs is Gilmer–Masbaum's equation (15): for handlebodies `H₁, H₂, H₃` with boundary `Σ` and kernels `λ₁, λ₂, λ₃`, the 4-manifold obtained from `D² × Σ` by attaching the three `I × H_i` in cyclic order has signature `μ_Σ(λ₁, λ₂, λ₃)`, with no minus sign. State that (or the general form with its hypotheses) and add Wall's paper with its locator.

## C03 — The description does not say that this roadmap gains two suppliers

The description lists the three new sections of this folder accurately, but leaves out that they make AlgebraicTopology (§§1.3, 3.4, 4.3, 4.5, 6.3–6.4) and SymplecticGeometry/CotangentLagrangian (§2.5) suppliers of GeometricTopology, which until now consumed neither; its "no cycle among those new targets" is true of the targets only (R01). A sentence naming the two new suppliers, or their removal with R01, would make it right. The commit since the previous review changes only ModularFunctorsAndAnomalyReconstruction's Lean file and nothing the description says of this folder.

## C04 — Untouched text: Scope and ownership names the contract `gap:tangent-microbundle-stable-classifier` as met by nobody

The README on `main` already names FourManifolds' contract for the stable tangent microbundle of a topological manifold and its classifying map (line 10829). The change does not affect it. In a separate pull request: state it here as a new section at the end of Layer 11, for FourManifolds to cite, or have FourManifolds state it itself.

## N01 — The lists at the end of the README do not know the new sections

Downstream consumers has no line for ModularFunctorsAndAnomalyReconstruction (which cites §§1.7.3–1.7.4 and 9.3.1), and Layer 1's and Layer 9's Dependencies do not mention the three sections. One line each would do, once R01 has settled where the sections live.

## Questions for the author

- 9.3.1 cites AlgebraicTopology §4.3 (the cellular comparison of homology, at chain level and with local coefficients). The section states no homological claim: which step uses it? I could not find one, and could not tell whether a different section was meant.
- The arXiv paper math/0611087 cited for 1.7.3 carries no journal reference on its arXiv page; if a published version is meant, its numbering may differ from v1, which is the one read.

## Previous findings

- R01 — not repaired: lines 985, 1032–1033 and 9541 still cite AlgebraicTopology §§3.4, 6.3–6.4, 1.3, 4.3, 4.5 and CotangentLagrangian §2.5; line 10446 still says "Nothing of AlgebraicTopology is consumed here". Raised again as R01.
- R02 — not repaired: lines 9520–9524 still list six relations as "the complete source relations", without the symmetry of the F-move. Raised again as R02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 9.3.1, list of genus-zero 2-cells (R02) | BK §4.7 against README lines 9520–9524 | source: 7 named relations (Rotation, Commutativity, Symmetry of F, Associativity, Cylinder, Braiding, Dehn twist); README: 6, Symmetry of F absent | incomplete | R02 |
| 9.3.1, symmetry of F as a loop needing a cell | sphere with one cut, components with `n₁` and `n₂` holes | `Z^{n₁−1} F_c` and `F_c (Z⁻¹ ⊔ Z)` are two paths between the same markings; no listed cell fills the loop | cell missing | R02 |
| 1.7.4, Lagrangian kernel via AlgebraicTopology §6.4 (R01) | solid torus; `Σ × I` | `ker(H₁(T²;ℚ) → H₁(S¹×D²;ℚ)) = ⟨m⟩`, rank 1 of 2; `Σ × I`: antidiagonal, rank `2g` of `4g` | true; needs duality, which needs Layer 1 | R01 |
| 1.7.4, weight formula with CotangentLagrangian §2.5 (R01) | `λ_M = ⟨ℓ⟩`, `λ = ⟨m⟩`, `λ_N = ⟨m+ℓ⟩` | `μ_Σ = −1`, `w = 0 + 0 − (−1) = +1 = σ((+1))` | true; supplier consumes §1.5 here | R01 |
| 1.7.4, Wall formula (C02) | Gilmer–Masbaum (15) | signature `= μ_Σ(λ₁, λ₂, λ₃)`, no minus sign; README gives no statement | unstated | C02 |

The rows for the untouched statements stand as in the previous review, of `4c201a8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7.3 | AlgebraicTopology §3.4 | yes (Local Mayer–Vietoris) | yes | R01 |
| 1.7.3 | AlgebraicTopology §§6.3–6.4 | yes | yes: fundamental classes and Poincaré–Lefschetz duality; both consume this roadmap's Layer 1 | R01 |
| 1.7.4 | AlgebraicTopology §§3.4, 6.3–6.4 | yes | yes, as above | R01 |
| 1.7.4 | SymplecticGeometry.CotangentLagrangian §2.5 | yes, at this head (the pull request adds it) | yes: the Maslov form and signature of three Lagrangians over ℚ and ℝ | R01 |
| 9.3.1 | AlgebraicTopology §1.3 | yes (Based presentations) | yes | R01 |
| 9.3.1 | AlgebraicTopology §4.3 | yes | not evident: 9.3.1 makes no homological claim | question |
| 9.3.1 | AlgebraicTopology §4.5 | yes (Cofibrations and CW transport) | yes | R01 |

- Changed lines in the folder since `4c201a8`: 0; so no changed passage, statement, source or section, and the seeded sample falls in no changed passage.
- Source locators checked against the text this round: 2 (Bakalov–Kirillov §4.7, all seven relations, and the relation list of its §5); the 14 of the previous review stand.
- Cross-roadmap citations resolved again: 7 (table above), on `main` for AlgebraicTopology and at this head for CotangentLagrangian.
- Record: 11 layers at the merge base, none removed, retitled or added; 0 lines deleted; `Suggested.lean` unchanged against `main`.
- Dependency check: "depcheck: 40 roadmaps, 141 edges, 0 problem(s)"; no UPWARD or CYCLE line, although the mutual citations of R01 are in the READMEs.
- Automatic checks: all passed; one supplier gap inherited from `main` (C04). Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: exit 0, 38 warnings, each "declaration uses `sorry`"; no `set_option`.
- Outside the folder the pull request changes only its own folders (ModularFunctorsAndAnomalyReconstruction, SymplecticGeometry/CotangentLagrangian); since `4c201a8` only the former's `Suggested.lean`. Of the two other open pull requests that change this roadmap, one merges cleanly and one conflicts only in another roadmap's README.

Overlap check: read GeometricTopologyPartII, GraphManifolds, TeichmullerGeometry, SurfacesInFourManifolds and FourDimensionalTorusSurgery, as in the previous review (nothing in them changed what it found); the Maslov signature is owned by CotangentLagrangian §2.5 (R01); nothing else shared.

Source independence: changed passages only; none changed since `4c201a8`, so 0 new passages compared; the previous comparison (9 passages with 4 sources, none shared; largest share of the new locators Bakalov–Kirillov, 9 of 17) stands; no layer is added, removed or reordered, so contents were not compared.

Research link: 1.7.3–1.7.4 are Walker's marked surfaces and weighted cobordisms as used by Andersen–Ueno (2006) and Gilmer–Masbaum (2009) for modular functors and the Maslov extension of mapping class groups; 9.3.1 is Bakalov–Kirillov's (1998) Lego–Teichmüller complex, the coherence input for modular functors. Rests on the sources read.

Scope: mainstream mathematics — the added sections state Bakalov–Kirillov, Transformation Groups 5 (2000) 207–244, and Gilmer–Masbaum, Forum Math. 25 (2013) 1067–1106 (venues read from Crossref and the arXiv journal reference); Andersen–Ueno's marked surfaces are in their J. Knot Theory Ramifications 16 (2007) article; no cited author is the pull request's author.

## Not verifiable

- The TeX labels the README cites: only the arXiv PDFs were read, where the labels do not appear (C01 gives the numbers).
- Walker's notes, Wall's paper and Turaev's book, on which Gilmer–Masbaum rest associativity of weighted gluing, Lemma 2.2 and equation (15): not in the README's References and not read.
- The published venue of Andersen–Ueno math/0611087 and of Andersen–Petersen 1602.04907: their arXiv pages show no journal reference. That the 2007 article of Andersen–Ueno contains the definitions of 1.7.3 was not read from its text (paywalled); only its title and venue were confirmed.

## Source issues

- none

## For the human reviewers

- none
