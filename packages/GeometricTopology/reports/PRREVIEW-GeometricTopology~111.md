# Review of GeometricTopology (pull request #6794 at 4c201a8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 151 changed lines since `bca30b5`. The three added sections (1.7.3, 1.7.4, 9.3.1), their Checks, their sources and every supplier citation were checked; the formulas of 1.7.4 and the Checks agree with the sources and with my own computations. Two findings block: the new sections make AlgebraicTopology and CotangentLagrangian suppliers of this roadmap although both consume it (AlgebraicTopology §§6.3–6.4 rest on Layer 1, where 1.7.3–1.7.4 now cite them), and the list of 2-cells of 9.3.1, called complete, omits the symmetry relation of the F-move, so the complex it describes is not the one the source proves simply connected. Four small corrections and one format note follow; nothing is left for a human to decide.

## R01 (P2) — The new sections cite AlgebraicTopology and CotangentLagrangian as suppliers, and both of those roadmaps consume this one

An implementer of Layer 1 is now sent to AlgebraicTopology Layer 6, whose own sections send them back to Layer 1; and the README contradicts itself about who supplies whom. The *Needs:* lines of 1.7.3 (line 985) and 1.7.4 (lines 1032–1033) cite "TauCetiRoadmap.AlgebraicTopology §§3.4, 6.3–6.4" and "TauCetiRoadmap.SymplecticGeometry.CotangentLagrangian §2.5"; that of 9.3.1 (line 9541) cites AlgebraicTopology §§1.3, 4.3, 4.5. But:

- AlgebraicTopology's supplier contracts (its `### From TauCetiRoadmap.GeometricTopology`) say that this roadmap's "Layer 1's boundary, collar and two-sided tube conventions" are "consumed by 6.3–6.4", and its §6.4 builds the exterior collar "from GeometricTopology Layer 1". So Layer 1 here needs AlgebraicTopology Layer 6, which needs Layer 1 here: a cycle between the two layers.
- This README's own Downstream consumers still says "Nothing of AlgebraicTopology is consumed here" (line 10446) and lists CotangentLagrangian among the roadmaps that "consume Layer 1's tubular neighbourhoods" (lines 10459–10461); CotangentLagrangian's Layer 4 indeed needs GeometricTopology §1.5 (its supplier contracts). Each pair of roadmaps now cites the other.

The automatic check of the direction of supply (every supplier earlier in the merge order than its consumer, and no two roadmaps citing each other) reports 40 roadmaps, 157 edges and no problem, so it does not see these edges; they are in the text all the same. Poincaré–Lefschetz duality is not in the pinned Tau Ceti, so the citation of AlgebraicTopology §6.4 in 1.7.4 cannot simply be replaced by a library name.

The smallest repair moves ownership rather than adding edges. Sections 1.7.4 (which needs duality and the Maslov signature) and whatever of 1.7.3 needs duality belong after both AlgebraicTopology and CotangentLagrangian: state them in ModularFunctorsAndAnomalyReconstruction, in sections of their own, with a sentence saying that they are geometric topology. What remains here can rest on this roadmap and the pins alone: 1.7.3's intersection form is that of §1.7, its exact sequences are the pinned Mayer–Vietoris sequence the supplier contracts already name, and 9.3.1's van Kampen presentation is Tau Ceti's (AlgebraicTopology §1.3 itself only consumes it). If instead the three sections stay as they are, the sentences at lines 10446 and 10459–10461 are false and the supplier contracts lack both roadmaps; but that leaves the cycle.

## R02 (P2) — The 2-cells of 9.3.1 are called "the complete source relations", but the list omits the symmetry relation of the F-move

9.3.1 (lines 9520–9524) builds "the 2-complex whose cells are the complete source relations: rotation, commuting disjoint moves, cut associativity, cylinder, the two triangle/braid relations and the Dehn-twist relation", and then asks for a proof that this complex is simply connected. Bakalov–Kirillov's genus-zero relations (their §4.7) are seven: the Rotation axiom, Commutativity of disjoint union, Symmetry of the F-move (`Z^{n₁−1} F_c = F_c (Z⁻¹ ⊔ Z)`, with `n₁` the number of holes of the first component), Associativity of cuts, the Cylinder axiom, the Braiding axiom (two relations, (4.4) and (4.5)) and the Dehn twist axiom (`bk` lines 480–556). Their Main Theorems 4.9 and 4.24 are about the complex with all of them. The list here has six; an implementer who attaches the listed cells builds a complex for which the cited theorems prove nothing, and the loop of the missing relation has no cell to contract it.

Add "symmetry of the F-move" to the list (and, since the maximal complex of the next paragraph inherits it, nothing more is needed there: its relations are named only by example).

## C01 — The source locators of the three sections are labels of the TeX files, which a reader of the papers cannot find

"AxiomsMF", "weightunion, comp and 4intrep", "dexsurf, dmark, subg0mv, subg0rel, subghimv, subghirel, tmtg0, tmtghi and smmaxsi", and "subg0rel", "g1n1r1, g1n1r2 and g1n2 in subghirel" inside the statement of 9.3.1, appear nowhere in the arXiv PDFs. The same labels stand in the four new entries of References. In the versions cited, what the sections use is at:

- Andersen–Ueno (math/0611087v1), §2: Definitions 2.1–2.4 (pointed and marked surfaces and their morphisms; Remark 2.1 for the first-jet/ray distinction), the gluing construction before Remark 2.3 with `L_c = q_*⁻¹(n_*(L))`, Remark 2.3 (independence of the gluing map), Definition 2.8, Remark 2.4 (factoring along a curve whose class lies in `L`).
- Andersen–Petersen (1602.04907v2): Proposition 5.1.1 (the functor `G`, blowing up the distinguished points).
- Gilmer–Masbaum (0912.4706v3): §2, equation (1) (weight of a gluing), Lemma 2.1, Lemma 2.2 (`w((S³)_L) = σ(L)`); §3, equation (2) (mapping cylinders); §8, equation (15) (the signature of the associated 4-manifold).
- Bakalov–Kirillov (math/9809057v1): Definitions 2.1, 2.5, 3.3 and Proposition 3.4; §4.1 (Z, F, B moves), §4.7 (genus-zero relations), Main Theorem 4.9; §4.19 (S-move), §4.22 with (4.14)–(4.16), Example 4.23, Main Theorem 4.24; Theorem 5.1 and Lemma 5.2 (the lemma left to the reader).

## C02 — "Prove the Wall nonadditivity formula" in 1.7.4 names a theorem without stating it or giving a locator

Lines 1023–1026 ask for "an actual associated 4-manifold with this signature" and "the Wall nonadditivity formula with the same boundary-intersection orientation", and the Source line says the theorem "is a proof target here". Neither the 4-manifolds, nor the three Lagrangians, nor the sign are given, and Wall's paper is not in References. The instance the section needs is Gilmer–Masbaum's equation (15): for handlebodies `H₁, H₂, H₃` with boundary `Σ` and kernels `λ₁, λ₂, λ₃`, the 4-manifold obtained from `D² × Σ` by attaching the three `I × H_i` in cyclic order has signature `μ_Σ(λ₁, λ₂, λ₃)`, with no minus sign. State that (or the general form, for a 4-manifold cut along a 3-manifold with boundary, with its hypotheses) and add Wall's paper with its locator.

## C03 — The description does not say that this roadmap gains two suppliers

The description lists the three new sections of this folder accurately, but leaves out that they make AlgebraicTopology (§§1.3, 3.4, 4.3, 4.5, 6.3–6.4) and SymplecticGeometry/CotangentLagrangian (§2.5) suppliers of GeometricTopology, which until now consumed neither; its "no cycle among those new targets" is true of the targets only (R01). A sentence naming the two new suppliers, or their removal with R01, would make it right.

## C04 — Untouched text: README, Scope and ownership, the contract `gap:tangent-microbundle-stable-classifier`

The README on `main` already names FourManifolds' contract for the stable tangent microbundle of a topological manifold and its classifying map as met by nobody. The change does not affect it. In a separate pull request: state it here as a new section at the end of Layer 11, for FourManifolds to cite, or have FourManifolds state it itself.

## N01 — The lists at the end of the README do not know the new sections

Downstream consumers has no line for ModularFunctorsAndAnomalyReconstruction (which cites §§1.7.3–1.7.4 and 9.3.1), and Layer 1's and Layer 9's Dependencies do not mention the three sections. One line each would do, once R01 has settled where the sections live.

## Questions for the author

- 9.3.1 cites AlgebraicTopology §4.3 (the cellular comparison of homology, at chain level and with local coefficients). The section states no homological claim: which step uses it? I could not find one, and could not tell whether a different section (the fundamental group of a 2-complex from its cells) was meant.
- The published versions of the four papers (for instance Bakalov–Kirillov in Transformation Groups) may number differently from the arXiv versions cited; I read only the arXiv versions named in References.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.7.3, boundary radical of the intersection form | `Σ_{g,b}`, `b ≥ 1`; disc; annulus | `rk H₁ = 2g+b−1`, radical `b−1`, quotient `2g`; disc `0,0,0`; annulus `1,1,0` | true; Check's ranks 1, 1, 0 agree | none |
| 1.7.3, sewn Lagrangian `q_*⁻¹(n_*L)` | `S²` with two points; genus `g` non-separating; separating | pinched torus `H₁ = ℤ`, `n_*L = 0`, preimage `⟨seam⟩`, rank 1; rank `g+1`, isotropic in `seam^⊥`; seam `= 0`, `L₁ ⊕ L₂` | Lagrangian, contains seam; AU §2 same formula | none |
| 1.7.3, cut curves spanning a primitive Lagrangian | genus 1, `L = ⟨(p,q)⟩` primitive | the `(p,q)` curve; non-primitive `⟨2a⟩` has no such curve, excluded by "primitive" | true | none |
| 1.7.4, transported Lagrangian `i_*⁻¹(j_*λ(Σ′))` | `M = Σ × I`; `Σ′ = ∅` | gives `λ`; gives `ker i_*`; image of a Lagrangian under the Lagrangian relation `ker(H₁(∂M) → H₁(M))` | Lagrangian; GM `gm` lines 197–200 | none |
| 1.7.4, weight of a gluing | against GM (1); two equal Lagrangians | `w(M)+w(N)−μ_Σ(λ_M(Σ), λ(Σ), λ_N(Σ))`, same order and sign (`gm` line 212); `μ = 0` | agrees | none |
| 1.7.4, mapping cylinders | `f = g = id`; `C(id,1)` against `C(g,n)` | `μ(L,L,L) = 0`; both orders give `C(g, n+1)` since `μ(L,gL,gL) = μ(L,L,gL) = 0` | agrees with GM (2); central | none |
| 1.7.4, Check "+1-framed unknot gives +1" | `λ_M = ⟨ℓ⟩`, `λ = ⟨m⟩`, `λ_N = ⟨m+ℓ⟩` on the boundary of the exterior | `B(m+ℓ, m+ℓ) = m·ℓ = −1` there, `μ_Σ = −1`, `w = 0+0−(−1) = +1`; `σ((+1)) = 1` | true; GM Lemma 2.2 | none |
| 1.7.4, Wall formula (C02) | GM (15) | `Sign U(H₁,H₂,H₃) = μ_Σ(λ₁,λ₂,λ₃)`, no minus sign | README gives no statement | C02 |
| CotangentLagrangian §2.5 witness, as 1.7.4 uses it | `ℝ²`, `L₁ = ⟨e₁⟩`, `L₂ = ⟨e₂⟩`, `L₃ = ⟨e₁+e₂⟩` | `a₁ = e₁`, `a₂ = e₂`, `B = ω(e₂,e₁) = −1`, `μ = −1`; GM's form `a₂·b₁` (`gm` line 172) | same convention in both folders | none |
| 9.3.1, Check `(ST)³ = S²`, `S⁴ = T_∂⁻¹` | `B₃ = ⟨a,b | aba = bab⟩`, `Δ = aba`, `T = a`, `S = Δ⁻¹` | `(Δ⁻¹a)³ = Δ⁻²`; with `S = Δ`: `(Δa)³ = Δ⁴ ≠ Δ²`; `S⁴ = Δ⁻⁴ = (ab)⁻⁶`; with `S⁴ = 1` the centre `ℤ` collapses | true; BK (4.17), (4.19) | none |
| 9.3.1, list of genus-zero 2-cells (R02) | BK §4.7 | source: 7 named relations; README: 6, Symmetry of the F-move absent | incomplete | R02 |
| 9.3.1, simple connectivity | BK 4.9, 4.24, 5.1, Lemma 5.2 | statements as cited; Lemma 5.2's proof is left to the reader, and the README makes it a target | supported once R02 is repaired | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7.3 | AlgebraicTopology §3.4 | yes | yes: the Mayer–Vietoris long exact sequence (there with local coefficients) | R01 |
| 1.7.3 | AlgebraicTopology §§6.3–6.4 | yes | yes: fundamental classes and Poincaré–Lefschetz duality for compact manifolds with boundary; these sections consume this roadmap's Layer 1 | R01 |
| 1.7.4 | AlgebraicTopology §§3.4, 6.3–6.4 | yes | yes, as above (the kernel of `H₁(∂M;ℚ) → H₁(M;ℚ)` is Lagrangian by duality) | R01 |
| 1.7.4 | SymplecticGeometry.CotangentLagrangian §2.5 | yes, at this head (the pull request adds it) | yes: `μ` over ℚ and ℝ with `B(a,b) = ω(a₂,b₁)`, sign under odd permutations, the four-term identity, the cocycle | R01 |
| 9.3.1 | AlgebraicTopology §1.3 | yes | yes: the van Kampen presentation, which it takes from Tau Ceti | R01 |
| 9.3.1 | AlgebraicTopology §4.3 | yes | not evident: cellular homology comparison, and 9.3.1 makes no homological claim | question |
| 9.3.1 | AlgebraicTopology §4.5 | yes | yes: cofibrations and CW transport, for the homotopy comparison of the two complexes | R01 |

- Source locators checked against the text: 14 (AU Definitions 2.1–2.4, 2.8, Remarks 2.3, 2.4 and the gluing construction; AP Proposition 5.1.1; GM (1), (2), (15), Lemmas 2.1, 2.2; BK §§4.1, 4.7, 4.22, Example 4.23, Theorems 4.9, 4.24, 5.1, Lemma 5.2). The seeded sample (4.1, 4.2, 4.2.8, 4.3, 4.3.2, 4.4.3, 4.4.7, 4.7.1, 4.10.2, 4.11, 7.3, 8.5, 9.2, 11.3, 11.4) falls in no added or affected passage.
- Library checks at the pins: no Poincaré–Lefschetz duality and no Maslov index of Lagrangians in the pinned Tau Ceti or Mathlib (searched by object); so neither new section restates a library result.
- Cross-roadmap citations resolved: 7 (table above); internal ones (§§1.1, 1.7, 1.7.2, 3.3, 5.2, 9.3, 11.2.1) all exist.
- Record: 11 layers at the merge base, none removed, retitled or added; 0 lines deleted; `Suggested.lean` unchanged, so no headline changes.
- Dependency check: it reports 40 roadmaps, 157 edges, 0 problems; no UPWARD or CYCLE line printed, although the mutual citations of R01 are in the two READMEs.
- Automatic checks: all passed; one supplier gap inherited from `main` (C04). Elaboration of `TauCetiRoadmap/GeometricTopology/Suggested.lean`: exit 0, 38 warnings, each "declaration uses `sorry`"; no `set_option`.
- Outside the folder the pull request changes only its own folders (ModularFunctorsAndAnomalyReconstruction, SymplecticGeometry/CotangentLagrangian). Of the three other open pull requests that change this roadmap, two merge cleanly with this head; the third conflicts only in another roadmap's README.
- Earlier findings: the previous review of this folder read another pull request and had no finding; nothing to recheck here.
- Downstream use (change review): 1.7.4's weight formula, 5 clauses: weighted 3-manifold → 1.7.4; chosen Lagrangian → 1.7.3; `λ_M(Σ)` → 1.7.4 with AlgebraicTopology §6.4 (R01); `μ_Σ` → CotangentLagrangian §2.5 (R01); gluing → §1.1.

Overlap check: read GeometricTopologyPartII, GraphManifolds, ComplexCurveModuli (§0.1e), TeichmullerGeometry, FourDimensionalTorusSurgery and SurfacesInFourManifolds by object (Lego–Teichmüller markings, cut systems, Maslov index, Wall non-additivity, extended surfaces and 3-manifolds): no other roadmap, on main or open, states them; GraphManifolds owns "half lives, half dies" for torus boundaries only, and 1.7.4 states the general kernel; the Maslov signature is owned by CotangentLagrangian §2.5 (R01); nothing else shared.

Source independence: changed passages only; 9 passages (the paragraphs and Checks of 1.7.3, 1.7.4 and 9.3.1) compared with 4 sources, none shared beyond formulas and standard names; largest share of the new locators Bakalov–Kirillov, 9 of 17; no layer is added, removed or reordered, so contents were not compared.

Research link: 1.7.3–1.7.4 are Walker's marked surfaces and weighted cobordisms as used by Andersen–Ueno (2006) and Gilmer–Masbaum (2009) for modular functors and the Maslov extension of mapping class groups; 9.3.1 is Bakalov–Kirillov's (1998) Lego–Teichmüller complex, the coherence input for modular functors. Rests on the sources read.

## Not verifiable

- The TeX labels the README cites: only the arXiv PDFs were read, where the labels do not appear (C01 gives the numbers).
- Walker's notes, Wall's paper and Turaev's book, on which Gilmer–Masbaum rest associativity of weighted gluing, Lemma 2.2 and equation (15): not in the README's References and not read.
- The published versions of the four papers and their numbering.

## Source issues

- none

## For the human reviewers

- none
