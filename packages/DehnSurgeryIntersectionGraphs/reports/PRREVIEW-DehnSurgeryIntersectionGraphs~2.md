# Review of DehnSurgeryIntersectionGraphs (pull request #7224 at 63d81b7)
**Verdict:** needs changes

**Summary.** The five findings of the previous review are all repaired at this head. Two new findings remain, both P2 and both in §3.4: Gordon's Theorems 5.1, 5.6 and 6.3 are restated without the hypothesis that neither graph has a trivial loop, and fail on an explicit graph pair with `p = q = 2`; and a web, as defined, may be the empty subgraph, which makes the two theorems vacuous and the Scharlemann-cycle statement false. There are two small corrections and no format notes. One point is left for the human reviewers: the Culler–Gordon–Luecke–Shalen paper could not be read.

## R01 (P2) — §3.4 restates Gordon's Theorems 5.1, 5.6 and 6.3 without the hypothesis that neither graph has a trivial loop, and they fail without it

An implementer who states §3.4 for the graph pairs of §1.3 states something false. §§3.2 and 3.3 open with "without trivial loops"; §3.4 has no such sentence, and a graph pair of §1.3 may have trivial loops (§1.3: "(A3) holds exactly when neither graph has a trivial loop"). Gordon states Theorem 5.1 for "graphs as in Section 2", which satisfy (A3) (Gordon97 lines 174–175 and 506), and his remark on the coherence condition uses the absence of trivial loops (lines 358–360).

Take `p = q = 2`, `Δ = 1`, both surfaces spheres. Let `G_P` have a loop at each of its two vertices, each loop joining the labels `1` and `2`. By the edge correspondence of §1.3, `G_Q` is two vertices joined by two edges, one with label `1` at both ends and one with label `2` at both ends; give the vertices of `G_Q` opposite signs and those of `G_P` the same sign. Every edge then joins darts of opposite character, so this is a graph pair. Here `Δ = 1 > 1 − χ(P̂)/p = 0`. The disc faces of `G_P` are the two trivial loops, with `[D] = ±e_λ` and `Σ|aᵢ| = 1`, and the third face is an annulus: `G_P` represents no type. In `G_Q` the two vertices are antiparallel, so there is no `x`-cycle, hence no Scharlemann cycle, and a web with one vertex leaves `2 > p − 2 = 0` dart ends unused. Both alternatives of Theorem 5.1, of Theorem 5.6 and of the sentence quoted from Theorem 6.3 fail.

The smallest repair is the opening sentence that §§3.2 and 3.3 have: let `(G_P, G_Q)` be a graph pair without trivial loops. The example would serve as a negative-control Check. §§6.2–6.4 apply §3.4 only to pairs with (A3), so nothing downstream changes.

## R02 (P2) — A `k`-web as defined in §3.4 may be the empty subgraph, so Theorems 5.1 and 5.6 hold vacuously and "a great `(p − 2)`-web contains a Scharlemann cycle" is false

The definition (lines 472–474) asks that all vertices of `Λ` have one sign and that at most `k` dart ends at vertices of `Λ` are unused. The subgraph with no vertices satisfies both for every `k`, and it lies in a disc of `Q̂` that contains no vertex of `G_Q`, so it is great. Then "either `G_P` represents all types or `G_Q` contains a `(p − χ(P̂))`-web" holds for every graph pair and proves nothing, and the third item (lines 488–492) asserts a Scharlemann cycle inside an empty graph. Gordon's proof of Theorem 5.1 produces a nonempty `Λ` (Gordon97 lines 637–638), and his proof of Theorem 6.2 picks a vertex of it.

The repair is one word: a web has at least one vertex. With `k = p − 2 < Δp` such a web then has an edge at each of its vertices, which is what the third item uses. (`x`-webs in §3.5 already have the vertex `y₀`.)

## C01 — §1.3 defines finite combinatorial maps without mentioning Tau Ceti's `TauCeti.BipartiteRibbonGraph`, and the module docstring says the pins have no such carrier

`TauCeti/Combinatorics/RibbonGraph/Basic.lean` at the pin has `TauCeti.BipartiteRibbonGraph` (two rotations on a finite edge set, each a single cycle on every incidence fibre), with `facePerm`, `eulerChar`, `genus` and `IsConnected.two_sub_two_mul_genus`. A connected fat-vertex graph of §1.3 with no isolated vertex is one of these: darts as its edges, `σ` as the black rotation, `ι` as the white rotation with every white vertex of degree two. So the sentence of the `Suggested.lean` docstring (lines 31–33), "combinatorial maps that are not declarations of the pinned libraries", is not accurate, and the Euler-characteristic bookkeeping of §1.3 overlaps what the pin proves.

The dichotomies are still not statable with a few simple definitions: the pinned carrier excludes isolated vertices (§3.4 needs them), carries no placement of components in faces, no labels, signs or edge correspondence, and no cycles bounding disc faces. The repair is a sentence in §1.3 and an entry under *From Tau Ceti* saying which part is the pinned carrier and what §1.3 adds, and a docstring that names what is missing (labelled graph pairs, disconnected planar maps with isolated vertices) instead of combinatorial maps.

## C02 — The Waldhausen statement of §4.3 needs spheres and discs excluded, and its closed-torus case is GeometricTopology §8.1's product theorem

§4.3 (lines 640–644) asks to prove, for `F` a torus, that "a connected incompressible surface in `F × I` disjoint from `F × {1}` is a boundary-parallel annulus or parallel to `F × {0}`". With incompressibility as the Conventions use it (a planar surface may be an incompressible disc) and as `TauCeti.IsIncompressible` defines it (an embedding injective on `π₁`), a sphere bounding a ball and a boundary-parallel disc are incompressible and are neither. Add "other than a sphere or a disc", as Waldhausen's convention does.

The only case §6.1 uses is a closed incompressible torus in `T² × I`, and that is the product theorem this pull request adds to GeometricTopology §8.1 ("a closed incompressible torus in the interior of `T² × [0, 1]` cobounds with `T² × {0}` a region homeomorphic to `T² × [0, 1]`"). As the text stands, both roadmaps prove it. §6.1 and §4.3 could cite GeometricTopology §8.1 for the closed case and keep here only the case with boundary that Lemma 2.5.3 needs.

## Questions for the author

- §4.1, two Scharlemann cycles: for adjacent label pairs `{i, i + 1}` and `{i + 1, i + 2}` the discs `E` of the two cycles both contain the vertex `i + 1`, so the two neighbourhoods `N(E, D)` as §4.1 builds them meet. Does the source treat that case by another argument than "the two punctured lens spaces they give are disjoint"? Gordon–Luecke, *Reducible manifolds*, Theorem 2.4 could not be read.
- §5.4, condition (iv) of a Cerf family: at a birth–death point with normal form `x³ − λx + c(λ)` the graphic's cusp has slope `c′(0)`, so it is horizontal unless `c′(0) ≠ 0`. Does the generic approximation of CerfTheory §2.5 give that, or is a further perturbation part of what §5.4 proves? I did not find the condition in CerfTheory §§2.4–2.5.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 distance, Checks | (1,0),(0,1); (2,1),(1,1); (1,2),(5,2); 1/n vs 0 and ∞ | dets 1, 1, −8 → 8; 1·1 − n·0 = 1; abs(n) | holds | none |
| 1.1 homology of fillings | unknot, longitude λ₀ + μ, value 0 | class μ + λ₀, preferred value 1, filling `S³`, `H₁ = 0`; text now reads the preferred framing | holds | none (earlier R01 repaired) |
| 1.3 graph pairs | p = q = 1; 2 isolated vertices; loop at one vertex | equal characters; 2 − 0 + 1 = 3 = 1 + c; σ∘ι = id, 2 cycles, 1 − 1 + 2 = 2 | holds | C01 (pinned carrier) |
| 1.3 parity rule, two forms | characters ε_Q(x)ε_P(i) vs ε_Q(x′)ε_P(i′) | opposite ⇔ (ε_P equal ⇔ ε_Q differ) | equivalent | none |
| 1.4 Glass | directed n-cycle; one loop; corner count | I(v) = 0, I(f) = 1 twice, total 2; both-in corner is a face switch | holds (Gordon97 lines 582–592) | none |
| 2.1 Parry, orthant form | n = 0; n = 1, A = {1}; A = {2} | no type represented; A′ empty, orthants missed; ±2 meets both | equivalence holds | none (earlier R04 repaired) |
| 2.1 Checks | Gordon's 3 vectors; minimal 4-set | det = −3; span contains (0,0,3), (0,0,−4), hence e₃, e₂, e₁, quotient 0 | holds (Gordon97 lines 226–247) | none |
| 2.1 basis lemma | {(2,0)}; {(1,1),(1,−1)}; n = 0 | second coordinate vanishes; independent; hypothesis false | holds | none |
| 3.1 parallel family | k edges, labels x + i and y − i; n even and odd | y − x ≢ 2i (i < k) forces y − x ≡ 2i + 1 with i ≤ k − 2 when k > n/2 | holds with "joining parallel vertices" | none (earlier R05 repaired) |
| 3.1 Check, p = q = 2 | bigon pair | G_P edges (1@1–2@2), (2@1–1@2); G_Q bigon is a 1-cycle bounding a face | holds | none |
| 3.4 Theorems 5.1, 5.6, 6.3 | two trivial loops in G_P, p = q = 2, Δ = 1 | G_P: faces with Σ = 1 and an annulus; G_Q: antiparallel vertices, 2 unused dart ends > 0 | false without (A3) | R01 |
| 3.4 web definition | empty subgraph | 0 unused dart ends ≤ k; disc with no vertex | vacuous; third item false | R02 |
| 3.4 third item | (p − 2)-web, p labels | at most p − 2 unused ends, so ≥ 2 labels full | holds for nonempty webs | R02 |
| 3.5 x-webs | Δ = 2; Δ = 1 | E ≥ (V − 1)Δ + 1: 2V − 1; V | holds | none |
| 4.1 (Sa)–(Sd) | Gordon97 lines 313–341 | punctured lens space, π₁ = ℤ/k; q − 2 points after surgery | holds | none |
| 4.1 disc exchange | circle of int D ∩ Q̂, Q̂ a sphere | edges join vertices i, i + 1, so both lie on one side | holds | none |
| 4.2 Lemma 4.2, Theorem 4.3, (Ta)–(Td) | Gordon97 lines 369–475 | partition B, W, BW, WB; basis ⇒ H₁ finite, ∂N′ sphere; Mayer–Vietoris | holds | none |
| 4.3 Checks | cable space; solid torus | infinitely many slopes meet the cable curve once; dim H₁ = 1 | holds | none |
| 4.3 Waldhausen sentence | sphere in a ball; boundary-parallel disc | π₁ trivial, injective; neither an annulus nor parallel to F × {0} | needs exclusion | C02 |
| 5.1 complexity, middle slab | round unknot; 2-bridge | 2; 2 + 4 + 2 = 8; first minimum–maximum adjacent pair | holds (GL89 lines 130–139, 193–196) | none |
| 5.2 high and low | GL89 lines 140–163 | disc above F is high and makes F low; same ends ⇒ unknot | holds | none |
| 5.3 | slab ends; two boundary components | low disc near the minimum, high near the maximum; 2 strands ⇒ 2 critical points | holds (GL89 lines 102–107) | none |
| 5.4 Cerf family, Proposition 1 | GL89 lines 61–68, 164–219 | (i)–(iv) and Lemma 1.2 (1)–(6) as restated | holds | question |
| 6.1 taming lemma | sphere; separating torus in T² × (0, 1) | two-sided; bicollar × smooth surface; identity X′ → X isotopic to a diffeomorphism | supported by GeometricTopology §§2.1, 11.2, 11.2.1 | none (earlier R03 repaired) |
| 6.1 comparison | ∂N in Φ_r((D² ∖ 0) × S¹) | meridian ↦ (1, 0), longitude ↦ (∗, 1): π₁ isomorphism; both meridians span the kernel to H₁ of the solid torus | holds | C02 |
| 6.3 route | Δ ≥ 2; Δ = 1; slope 0 | cycle in G_P gives a summand of `S³`: excluded; cycle in G_Q gives the summand | matches GL89 lines 1385–1392 | none |
| 6.4 annulus lemma | compressing side of a torus in `S³`; three cases | side cut along the disc is a ball; slope mn; ℤ/w₁ * ℤ/Δ nonabelian; amalgam forces π₁(X₂) ≅ ℤ | holds | none |
| Lean 6.2, 6.5 | s = meridian; unknot | excluded by hs; excluded by hK | hold | none |
| Lean 6.3 | s = meridian; N = `S³` | Y ≅ `S³`, hypothesis false; L # `S³` impossible for reducible Y, statement still true | holds | none |
| Lean 6.4 | s = meridian; value p/q | vacuous; abs(q) = 1 ⇔ integer value, in any framing with that meridian | holds | none |
| Lean Parry, basis lemma | n = 0; A = {(2)}; A = {(1)} | sum 0 < 2; ℤ/2; represents nothing | hold | none |

Earlier findings at this head:

| earlier finding | passage at this head | state |
|---|---|---|
| R01 preferred framing | Conventions, "Surgery coefficients, the statements that read homology off the value of a slope … take values in the preferred framing"; §1.1 "in the preferred framing" and its fourth Check | repaired |
| R02 lens-space summand in Lean | `exists_isConnectedSumOf_lensSpace_of_not_isSphereBoundsBall`, elaborates | repaired |
| R03 tameness input | §6.1 "Prove the **taming lemma** …" with route through GeometricTopology §§2.1, 11.2, 11.2.1; §11.2 states the relative form | repaired |
| R04 orthant form | §2.1 "discards from `A` the vectors with `Σ |aᵢ| ≤ 1`" | repaired |
| R05 parallel family | §3.1 "more than `n/2` edges joining parallel vertices" and the third Check | repaired |
| C01–C05 | slope-distance block gone; docstring names Layers 4 and 5; GraphManifolds §§1.4, 3.2 cited; annulus lemma "proved here"; middle slab p. 375 | repaired |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GraphManifolds §1.4 | yes | yes | M(s), well defined, agrees with `TauCeti.DehnFilling` |
| 1.1 | GeometricTopology §5.2 | yes | yes | uniqueness for every gluing, smooth structure, `H₁ ≅ ℤ/p` |
| 1.1, 4.3 | GeometricTopology §1.7.2 | yes | partly | torus homeomorphisms and twists; the intersection count is §1.1's own target |
| 1.2, 5.4 | GeometricTopology §3.3 | yes | yes | isotopy extension |
| 1.2, 4.1, 4.2, 4.3, 5.2, 6.2, 6.4 | GeometricTopology §8.1 | yes | yes | Alexander, Dehn's lemma, loop theorem, knot group ℤ |
| 1.2, 4.1, 4.2, 6.3, 6.4 | GeometricTopology §8.2 | yes | yes | prime decomposition |
| 1.2, 4.3 | GeometricTopology §8.3 | yes | yes | incompressible surfaces, Haken |
| 4.3 | GraphManifolds §3.2 | yes | yes | `C(p, q)`, `q ≥ 2` |
| 5.1, 6.1 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods |
| 5.1, 6.2 | GeometricTopology §5.1 | yes | yes | exteriors |
| 5.1 | MorseTheory §§1.1–1.3 | yes | yes | persistence of nondegenerate critical points (§1.3) |
| 5.1 | CerfTheory §1.2 | yes | yes | bump perturbations separating critical values |
| 5.4 | CerfTheory §§2.1, 2.3, 2.4 | yes | yes | local models, strata, graphic |
| 5.4 | CerfTheory §2.5 | yes | yes, adapted | stated with boundary = V₀ ∪ V₁; §5.4 proves the collar form |
| 6.1 | GeometricTopology §2.1 | yes | yes | two-sided locally flat closed hypersurface is bicollared |
| 6.1 | GeometricTopology §11.2 | yes | yes | unique smooth structure, relative version, homeomorphism isotopic to a diffeomorphism |
| 6.1 | GeometricTopology §11.2.1 | yes | yes | every surface has a smooth structure |
| 6.1, 6.5 | GeometricTopology §5.2 | yes | yes | uniqueness of fillings; closed smooth 3-manifold |
| 6.4 | GeometricTopology §4.11 | yes | yes | torus knots |
| 6.4 | GeometricTopology §5.4 | yes | yes | Seifert fibred knot exterior is a torus-knot exterior |
| 6.4 | GeometricTopology §8.4 | yes | yes | uniqueness of Seifert fibrations |
| 6.5 | Poincare3D §15.1 | yes | yes | `nonempty_homeomorph_sphere_three` |

- Downstream use: Gordon–Luecke filling theorem (6.2, `isEmpty_homeomorph_sphere_of_dehnFilling`), 6 clauses: knot → `TauCeti.SmoothCircleEmbedding`; nontrivial → `TauCeti.SmoothEmbedding.SmoothAmbientIsotopic`, `TauCeti.unknot`; neighbourhood → `TauCeti.IsSolidTorusNeighborhood`; slope ≠ meridian → `TauCeti.Slope`, `framedBoundaryTorus.meridian`; filling → `TauCeti.DehnFilling`; not `S³` → Mathlib `Homeomorph`. Route: 6.1 (taming lemma, now stated) → 5.4 → 3.2, 3.3 → 4.1, 4.2, 2.1 → GeometricTopology §8.1.
- Downstream use: Property P (6.5, pinned `TauCeti.KronheimerMrowkaPropertyPTheorem`), 3 clauses beyond 6.2: simply connected → Mathlib `SimplyConnectedSpace`; closed smooth manifold → 6.1 with GeometricTopology §5.2; Poincaré → Poincare3D §15.1. The derived proof in `Suggested.lean` elaborates.
- Downstream use: reducible fillings (6.3, 6.4), 4 clauses: reducible → `TauCeti.IsSphereBoundsBall`; lens summand → `TauCeti.IsConnectedSumOf`, `TauCeti.LensSpace` (stated); integral → `slopeEquiv` value in ℤ; smooth essential sphere → 6.1. Route of 6.4 passes through 3.4, whose statements need R01 and R02.
- Source locators checked against the text: Gordon97 §§2–6 (about 30 locators, lines 59–892); GL89 pp. 371–375, 385–388, 404–405, 408, 411–412 (about 20 locators); Kronheimer–Mrowka p. 296 (line 57).
- Library declarations opened at the pin: `TauCeti.IsConnectedSumOf` (`TauCeti/Geometry/Manifold/ConnectedSum/Prime.lean`), `TauCeti.IsSphereBoundsBall` (`TauCeti/Geometry/Manifold/Irreducible.lean`), `TauCeti.HasPropertyP` and `TauCeti.KronheimerMrowkaPropertyPTheorem` (`TauCeti/LowDimTopology/DehnSurgery/NontrivialKnot.lean`), `TauCeti.IsIncompressible`, `TauCeti.BipartiteRibbonGraph`, `TauCeti.LensSpace.instChartedSpace`; all Tau Ceti and Mathlib files of the supplier contracts are present.
- Cross-roadmap citations resolved: 22 rows above; GeometricTopologyPartII's head cites §§4.3, 6.2 and 6.5 of this roadmap consistently.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the two folders of the pull request.
- Elaboration of `Suggested.lean`: 6 `sorry` warnings, no errors. One tactic (`rfl`, `simp`, unfolding `simp`, `decide`, `omega`, `infer_instance`, `trivial`, `aesop`, `exact?`) closes none of the six. The file has no section variables; the elaborated types were compared with the README statements and agree.
- Overlap check: read GeometricTopologyPartII (open), GeometricTopology (main, this head, and the open revisions listed for it), GraphManifolds and SurfacesInFourManifolds. The proofs of the Gordon–Luecke filling theorem and of Property P are owned here; cable spaces and fillings of a general `M` by GraphManifolds §§3.2 and 1.4; the product theorem for tori in `T² × I` by GeometricTopology §8.1, which §4.3 also proves (C02).

Source independence: 11 passages compared with 3 sources (Gordon97, GL89, KM04), none shared beyond forced definitions (longest shared run 9 words, a hypothesis of §5.2). Largest share: Gordon97, about 35 of about 95 source citations; Culler–Gordon–Luecke–Shalen has 20 and could not be read. Contents compared with Gordon97: independent (Layer 3 precedes Layer 4, the reverse of Gordon §§4–5; Layer 5 has no counterpart).

Research link: Layers 3–6 carry out the intersection-graph method of Culler–Gordon–Luecke–Shalen (1987) and Gordon–Luecke (1987, 1989, 1996), which proves the knot complement theorem; Kronheimer–Mrowka (2004, p. 296) record that Property P follows from it with the Poincaré conjecture. Rests on the README's summary, Gordon97 §6 and KM04 p. 296.

Scope: mainstream mathematics — Gordon–Luecke, J. Amer. Math. Soc. 2 (1989) and Kronheimer–Mrowka, Geom. Topol. 8 (2004), venues read from the papers' headers; Culler–Gordon–Luecke–Shalen (Ann. of Math. 125, 1987), Gordon–Luecke (Math. Proc. Cambridge 102, 1987) and Parry (Proc. AMS 110, 1990) through Gordon's bibliography. No source is by the pull request's author.

## Not verifiable

- Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987): only on JSTOR. The locators of 1.3, 3.1, 3.2 and 4.3 are unverified, except Proposition 2.5.6 and Lemma 2.6.2 as Gordon–Luecke 1989 (pp. 373, 388, 411) and Gordon §6 cite them.
- Gordon–Luecke, Math. Proc. Cambridge 102 (1987): behind the publisher's paywall. Theorem 1 and Lemmas 2.1, 2.2 (3.2, 4.1, 5.3, 6.4) are unverified.
- Gordon–Luecke, Topology 35 (1996): paywalled publisher. The locators of 1.2, 3.1, 3.5 and 4.1 are unverified; Lemma 4.4 and Theorems 2.3, 2.4 are corroborated by Gordon §§3 and 6.
- Parry, Proc. AMS 110 (1990): the publisher's host refused access. The statement is corroborated by Gordon Theorem 3.1 and the note on p. 408 of Gordon–Luecke 1989.
- Gabai, J. Differential Geom. 26 (1987), §4(A): the journal's page offered no file.
- Glass (1973), Waldhausen (1968), Gordon–Luecke, Comm. Anal. Geom. (1995), Farb–Margalit: not fetched (paywalled publishers).

## Source issues

- **Misprint** in Gordon97 at §4, item (Sa), printed p. 8: the source spells "that" as "tht"; it should be "that"; affects nothing.
- **Misprint** in Gordon97 at §5, before the count of switches at a fat vertex, printed p. 15: the source writes "non-trival"; it should be "non-trivial"; affects nothing.
- **Gap** in Gordon97 at §5, definition of a `k`-web, printed p. 12: the source does not require a web to have a vertex, while Theorems 5.1 and 6.2 use a nonempty one; it should say that a web is nonempty; affects a stated result.

## For the human reviewers

- Not tested: Culler–Gordon–Luecke–Shalen (Ann. of Math. 1987) carries 20 of about 95 source citations, the second largest share. No legal copy was found, so neither the wording nor the arrangement of §§3.1, 3.2 and 4.3 was compared with it.
