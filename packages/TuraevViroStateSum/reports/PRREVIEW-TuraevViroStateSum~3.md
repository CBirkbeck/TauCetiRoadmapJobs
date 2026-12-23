# Review of TuraevViroStateSum (pull request #6681 at dcfc60e)

**Verdict:** needs changes

**Summary.** Needs changes: one finding. The four findings and four small corrections of the previous review are all repaired at this head. What remains is one clause in §0.2: the Matveev–Piergallini target is worded for the underlying special polyhedra, and in that form it yields only a homeomorphism of M that may reverse orientation, which is not enough for the skeleton-independence that §1.2 draws from it. There are two small corrections and three format notes, none blocking, and one fact for the human reviewers (two imported theorems could not be read).

## R01 (P2) — The special-skeleton connectivity targets of §0.2 do not say that the moves end at the second skeleton inside M, and without that they do not give the independence of the skeleton that §1.2 needs.

Every invariance statement from §1.2 on rests on this target, so an implementer has to know exactly what to prove. In §0.2 (lines 123–127) it reads: special skeletons of the same connected closed 3-manifold, with equal numbers of complementary balls and at least two vertices each, "are connected by the 2↔3 moves on their underlying special polyhedra". Read for the polyhedra, this says that the moves carry P to some P′ ⊂ M with P′ homeomorphic to Q. A homeomorphism P′ → Q extends over M, but the extension need not be isotopic to the identity and need not preserve orientation, and the state sum is natural only under orientation-preserving homeomorphisms of pairs.

Instance: M = S³, P any special skeleton, r a reflection, Q = r(P). The polyhedra are homeomorphic, so the target holds with no move at all, and gives `TV_C(S³;Q) = TV_C(−S³;P)`, which by §1.2's own reversal formula is `TV_(Cᵒᵖ)(S³;P)`. The equality `TV_C(S³;P) = TV_C(S³;Q)`, which the descent to `TV_C(M)` needs, is not obtained. The same holds on every manifold with an orientation-reversing homeomorphism. Under the other reading (the moves are performed in M and the last skeleton is ambient isotopic to Q) the route closes, so the two readings differ in what follows from them. The source's proof of its Lemma 7.1 has the same step (see Source issues); I could not read Matveev's book to see which form his theorem and its proof give.

The smallest change: add to the closed target that the moves are performed in M and end at a skeleton carried to the second one by an ambient isotopy of M (an orientation-preserving homeomorphism of M isotopic to the identity; for the state sum alone, orientation-preserving suffices), and to the two relative targets (lines 140–143 and 148–149) that this holds relative to the boundary, the collar being fixed pointwise.

## C01 — The description says the three files "are preserved on current main", and main has no such folder.

The sentence "All three original contribution files are preserved on current main" reads as if the roadmap were on main. It is not: this pull request adds the folder (README.md, Suggested.lean, metadata.toml). If the sentence means that the branch contains current main, it would read "The branch is up to date with main; the pull request adds the three files of the folder".

## C02 — The Scope paragraph says ReshetikhinTuraevSurgeryInvariants "supplies" a theory, and the description lists that roadmap as a supplier that must merge first, although nothing here uses it.

In "Scope and ownership" (line 425): "ReshetikhinTuraevSurgeryInvariants supplies a separate ribbon-category surgery theory with a different normalization". No `*Needs:*` line and no supplier contract cites that roadmap, and it does not cite this one; the paragraph is a boundary, not a dependency. The description's dependency block nevertheless names it under "suppliers still open; they merge first", which would hold this roadmap behind one it takes nothing from. Writing "The ribbon-category surgery theory, with its different normalization, belongs to ReshetikhinTuraevSurgeryInvariants and is not used here" says the same without the supplier's verb; the block then needs regenerating.

## N01 — Three `*Needs:*` lines write "DifferentialGeometry Layer 2, §5.1".

In §§0.2, 1.1 and 2.1 the section sign after the comma carries no roadmap name. It resolves to DifferentialGeometry today; the unambiguous form is "DifferentialGeometry Layer 2 and DifferentialGeometry §5.1".

## N02 — The `*Needs:*` line of §2.3 omits §1.2.

§2.3 proves that the scalar of a closed bordism agrees with "§1.2's TV_C(M)" and lists §§2.1–2.2 only. §1.2 is reached through §2.1, so no order changes; listing it makes the line complete.

## N03 — The README names none of the eight declarations of `Suggested.lean`.

A sentence in §2.2 saying that the linear algebra of a family of maps with the composition law (image, idempotence, the comparison of images and its coherence) is recorded there as a sanity check would let a reader match the two files.

## Questions for the author

- §0.2, lines 134–146, describes Turaev–Viro's collar 2-skeletons, their simple graphs with vertexless circle components and Theorem 6.4.B. I could not read that article (the publisher's page is closed to me), so these sentences are unchecked: are the page numbers 877 and 886–887 those printed in Topology 31?

## Earlier findings

| earlier remark | passage at this head | state |
|---|---|---|
| R01 Matveev–Piergallini and its relative form unowned | §0.2 lines 123–153 state both as targets with locators; References list Matveev and Turaev–Viro 1992 | repaired (the wording of the target is R01 above) |
| R02 boundary regions not oriented compatibly | "a unique adjacent closed disk region D_a, with D_a∩∂M=a and orientation compatible with a … d_v is not a loop and d_v∩∂M={v}" (lines 97–100); Conventions lines 46–48 | repaired |
| R03 no supplier for orientations | Conventions lines 41–45; AlgebraicTopology §6.3 and DifferentialGeometry Layer 2, §5.1 on the `*Needs:*` lines of §§0.2, 1.1, 2.1; a contract paragraph; link-sphere target lines 160–166 | repaired |
| R04 `imageEquiv` with body `sorry` | real body from `imageMap` in both directions; the file has no `sorry` | repaired |
| C01 padding, non-statable headlines unnamed | each docstring says "Linear-algebra sanity check"; the module docstring names the headlines and missing carriers | repaired |
| C02 field against ring | Conventions lines 26–31 | repaired |
| C03 §2.1 cites smooth gluing only | lines 304–307 and the `*Needs:*` line add GeometricTopology §§1.6, 11.2–11.3 | repaired |
| C04 "reversed monoidal category" | "reverse arrows, retain the tensor product and unit" (lines 259–262) | repaired |
| N01, N02 | namespace `TauCetiRoadmap.TuraevViroStateSum`; Summary states the headline results | repaired |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 cyclic sets, signs, pairing | source §§2.2–2.3, 3.1 | order from opposite orientation, + for incoming, dual = reversed order and signs: agree with source | true | none |
| §0.1 loop Check | one-vertex circle coloured i | functional on `Hom(𝟙,i*⊗i)`; value on coevaluation `ev∘coev = d_i` | true | none |
| §0.2 closed and relative skeletons | source §6.2, §8.1 (i)–(iv) | all four conditions present, including compatible disk orientation and non-loop d_v | true | none |
| §0.2 primary moves | source §7.1 T1–T4 | distinct endpoints; `D∩P⁽¹⁾={x}`; bubble ball meets P in D₋; vertex on bubble circle | true | none |
| §0.2 Matveev–Piergallini target | S³, P and mirror r(P) | abstract form: zero moves, gives `TV_C(S³;rP)=TV_(Cᵒᵖ)(S³;P)` only; ambient form gives equality | insufficient as worded | R01 |
| §0.2 MP family | source §7.4 | MP moves are 2↔3 and the bubble variant T₄″; README says so | true | none |
| §1.1 formula | edge-free sphere in S³; Vec over ℤ/2, char ≠ 2 | b=2, χ=2: `D⁻²Σd_i² = D⁻¹`; ℤ/2: 2/4 = 1/2; per-vertex normalisation gives `Σd_i² = D` | true | none |
| §1.1 Barrett–Westbury comparison | their §3 p.9, §5 p.19 | `H(a,b,c)=Hom(b,a⊗c)`; ± functionals by `tr_L`; `K⁻ᵛ∏dim`; dual skeleton: balls = vertices, disks = edges | locators hold | none |
| §1.2 phantom edge | region colour i | unequal colours 0; equal: factor `d_i⁻¹`, Σχ rises by 1: `d_i·d_i⁻¹ = 1` | true | none |
| §1.2 bubble | colours i; k, l | `Σ d_k d_l N = d_i D`; χ(r) drops 1, one more ball: `D⁻¹ d_i⁻¹ d_i D = 1` | true | none |
| §1.2 S³, S¹×S², Vec_k | source §6.3 skeletons | `D⁻¹`; 2 balls, annulus χ=0: `D⁻²·D² = 1`; Vec: all factors 1 | true | none |
| §1.2 reversal | source §4.3, remark after Theorem 5.1 | arrows reversed, tensor kept, ev ↔ coev: as source | true | none |
| §2.1 map and normalisation | one-loop sphere cylinder | c(P)=4; factor `D²/d_j`, inverse pairing `d_j⁻¹a_j⊗a_j`: `D²/d_j² · d_i d_j/D⁴ · d_i d_j D = d_i²/D` | matches source §9.3, §9.5 | none |
| §2.1 gluing | source Lemma 9.2 | sum over colourings of a skeleton of the middle surface | true | none |
| §2.2 projector law | source (14); Vec over ℤ/2 | `p(G₀,G₂)=p(G₁,G₂)∘p(G₀,G₁)`; ℤ/2 sphere: 2×2 matrix of 1/2, idempotent, rank 1, trace 1 | true | none |
| §2.3 sphere blocks | `p_i^j(a_i)` | `d_i² D⁻¹ a_j`; fixes `Σa_j`; trace `Σd_i²/D = 1` | true | none |
| §2.3 connected sum, trace | S³#S³; (S¹×S²)#S³; Σ=S² | `D·D⁻¹·D⁻¹ = D⁻¹`; `D·1·D⁻¹ = 1`; `TV(S²×S¹) = 1 = dim V(S²)` | consistent | none |
| `CylinderSystem` and the seven declarations on it | zero family; empty index | all proved from `comp`; zero family gives zero state spaces; marked as sanity checks | no `sorry` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | DiagrammaticCoherence §4.1 | yes | yes | rigid planar diagrams, duals and mates |
| 0.1 | DiagrammaticCoherence §5.1 | yes | yes | pivotal reduction, rotation of coupons |
| 0.1 | PivotalSpherical §2.1 | yes | yes | scalar traces over a commutative ring |
| 0.1 | PivotalSpherical §§3.1–3.4 | yes | yes | pairing, dual bases, split simple families; §3.4 is the algebraically closed case, not needed for split C |
| 0.2, 1.1, 2.1 | AlgebraicTopology §6.3 | yes | yes | homological orientation, tangent comparison, boundary comparison with the outward-first orientation |
| 0.2, 1.1, 2.1 | DifferentialGeometry Layer 2 | yes | yes | chart-sign orientations |
| 0.2, 1.1, 2.1 | DifferentialGeometry §5.1 | yes | yes | outward-first boundary orientation |
| 0.2, 2.1 | GeometricTopology §§1.1, 1.3 | yes | yes | smooth collars and gluing, used after transport |
| 0.2, 2.1 | GeometricTopology §1.6 | yes | yes | PL manifolds, gluing along a PL homeomorphism with PL collars |
| 0.2 | GeometricTopology §1.7 | yes | yes | compact surfaces, Euler characteristic |
| 0.2, 2.1 | GeometricTopology §§11.1–11.3 | yes | yes | realization, Moise, PL smoothing in dimension three, Cairns–Whitehead |
| 1.2 | PivotalSpherical Layer 3 | yes | yes | completeness relation of §3.3 |
| 2.3 | GeometricTopology §1.4 | yes | yes | connected sum |

- Source locators checked against the text: the seven sampled sections against Turaev–Virelizier arXiv:1006.3501v5 (§§2.1–2.4, 3.1–3.3, 4.1–4.3, 5.2, 6.1–6.3, 7.1–7.5, 8.1–8.3, 9.1–9.5) and Barrett–Westbury arXiv:hep-th/9311155v3 (§3 pp. 9–10, §5 p. 19): 16 locators, all hold.
- Library declarations opened at the pin: Mathlib `LinearMap.IsProj` (LinearAlgebra/Projection.lean); Tau Ceti `IsSplitSimpleFamily` (CategoryTheory/Linear/SplitSimpleFamily.lean); no skeleton, cyclic multiplicity space or 3-bordism category in either library, so the module docstring's list of non-statable headlines is right.
- Cross-roadmap citations resolved: 13 rows above, all on main.
- Dependency check: `depcheck: 97 roadmaps, 410 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with no error and no warning; the eight elaborated types keep their instance binders (the three flagged as dropped are false leads). No `set_option`, no `sorry`. No change outside the folder; `metadata.toml` has `math.GT` and `core = true`.
- Downstream use: invariance of `TV_C(M)`, 7 clauses: field → Mathlib; split spherical fusion C, `D_C ≠ 0` → Tau Ceti spherical structures, PivotalSpherical §3.3; closed PL 3-manifold → GeometricTopology §§1.6, 11.2; orientation → AlgebraicTopology §6.3; skeletons and moves → §0.2; connectivity → §0.2 targets (R01); state sum and move identities → §§1.1–1.2.
- Downstream use: the symmetric monoidal functor with `V_C(S²) ≅ k`, 5 clauses: bordism category → §2.1 with GeometricTopology §1.6; relative skeletons → §0.2; relative tensor and gluing → §2.1; `V_C(Σ)` → §2.2; functor laws and sphere → §2.3. Not statable at the pins (no carrier for skeletons or bordisms), as the module docstring says.
- Filed text: none found.

Overlap check: read CrossedModuleHomotopyStateSums, TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, GradedCentresAndHQFTComparison, ModularFunctorsAndAnomalyReconstruction (open) and DiagrammaticCoherence, TangentialBordism, BraidedFusionAndModularData (main); nothing shared: the open ones cite this roadmap's §§0.1–2.3 as their supplier, TangentialBordism owns bordism groups and not this category, BraidedFusionAndModularData disclaims Turaev–Viro theory.

Source independence: 9 passages compared with 2 sources, none shared (longest common run 5 words, in a definition); largest share Turaev–Virelizier, 7 of 11 source citations; contents compared with Turaev–Virelizier §§2–9: independent (the geometry of its §§6–8 is gathered in §0.2 ahead of the state sums of §§5–6; the order inside Layer 2 is forced by the `*Needs:*` lines of §§2.2 and 2.3).

Research link: The state sum of Turaev–Viro (1992) and Barrett–Westbury (1996) in the skeleton form of Turaev–Virelizier (2010), whose Theorems 11.1–11.2 compare it with Reshetikhin–Turaev theory of the Drinfeld centre; rests on the README's sources and on the two texts read.

Scope: mainstream mathematics — Turaev–Viro, Topology 31 (1992) 865–902 (bibliography of the preprint read; publisher page not readable); Barrett–Westbury, Trans. Amer. Math. Soc. 348 (1996) 3997–4022 (journal reference on its arXiv record); Turaev–Virelizier arXiv:1006.3501 is a preprint restating these. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Matveev, Theorem 1.2.5: the book was not readable; known here only through its use in Turaev–Virelizier §7.4.
- Turaev–Viro 1992, §4.1, Theorem 6.4.B and Corollary 6.4.C with their pages: the article resolves only to a closed publisher page.
- Etingof–Gelaki–Nikshych–Ostrik §8.27.9: not opened in this round.
- Ownership against open pull requests was checked for the five closest ones only.

## Source issues

- **Gap** in Turaev–Virelizier arXiv:1006.3501v5 at §7.4 (proof of Lemma 7.1), p. 20: the source says the polyhedra underlying two special skeletons of M are related by moves, and concludes that the skeletons are; it should say that the moves in M end at a skeleton ambient isotopic to the second, since a homeomorphism of polyhedra may extend to an orientation-reversing map of M; affects the proof.

## For the human reviewers

- Not tested: two imported theorems the move-completeness targets rest on (Matveev, Theorem 1.2.5; Turaev–Viro 1992, Corollary 6.4.C) could not be read by this review, and the description says the author has not read the first.
