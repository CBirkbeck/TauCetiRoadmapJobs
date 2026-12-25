# Review of QuiverRepresentations (pull request #8817 at 0202fd5)
Folder: `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `174e751`. The change adds one supplier section, §0.2 on the completed path algebra k⟨⟨Q⟩⟩, and it is accepted. Its definition, its 𝔪-adic statements, its own proof that a homomorphism fixing the vertex idempotents maps 𝔪 into 𝔪′, and its three Checks were computed on one and two loops, A₂ and the empty quiver, and all are true. Its four Tau Ceti carriers exist at the pin, and its five Derksen–Weyman–Zelevinsky locators were read at their places. There are three small corrections and two format notes, none blocking. One of the corrections and one of the notes are about untouched text. Nothing is left for a human to decide.

## C01 — Most of "complete separated topological k-algebra" is already Mathlib's product topology on power series; what remains to prove is that it agrees with the 𝔪-adic topology

The sentence "Prove that k⟨⟨Q⟩⟩ is a complete separated topological k-algebra" (§0.2, line 139) reads as though the topology has to be built from scratch. At the pin, the carrier `TauCeti.gradedCompletion (TauCeti.PathAlgebra.grade k Q)` is a subalgebra of `PowerSeries (pathAlgebra k Q)`. Give kQ the discrete uniformity and open `PowerSeries.WithPiTopology`. The scoped instances `PowerSeries.WithPiTopology.instT2Space`, `instCompleteSpace` and `instIsTopologicalRing` (`Mathlib/RingTheory/PowerSeries/PiTopology.lean`) then make the ambient ring a complete Hausdorff topological ring; all three synthesise against the pins with `[Field k] [Quiver Q] [Finite Q]`. Every coefficient condition `coeff d f ∈ grade k Q d` is closed, so k⟨⟨Q⟩⟩ is a closed subring. Its subspace topology has as basic neighbourhoods of 0 exactly the sets where finitely many leading coefficients vanish, which are the 𝔪ⁿ. The Mathlib file says that it does not prove the comparison with the adic topology, so that comparison is the real content left. The target would be exact if it said so, for example: "With kQ discrete, k⟨⟨Q⟩⟩ is closed in `PowerSeries (pathAlgebra k Q)` with Mathlib's `PowerSeries.WithPiTopology`; prove that this subspace topology is the 𝔪-adic one."

## C02 — The Summary's guide still says Layers 0 to 2 only record what Tau Ceti already has, while §0.2 now asks for new proofs in Layer 0

The guide to the layers (line 48) says "Layers 0 to 2 record the path algebras, representations and Krull–Schmidt decompositions that Tau Ceti already has." Since this change, Layer 0 also asks for the 𝔪-adic theory of §0.2: completeness and density, 𝔪ⁿ ∩ kQ = `TauCeti.pathSpan k Q n`, 𝔪ⁿ as the n-th power of 𝔪, and the homomorphism facts. None of these is at the pin (the only results on `TauCeti.gradedCompletion` there are membership, injectivity of `TauCeti.toGradedCompletion` and its range), so a reader of the opening would wrongly take Layer 0 to be complete. One clause would fix it, for example: "…that Tau Ceti already has; Layer 0 also builds the 𝔪-adic theory of the completed path algebra on Tau Ceti's graded completion."

## C03 — Untouched text: the supplier contract "From Tau Ceti" (README line 906) names a declaration the pinned library does not have

`TauCeti.isSemiperfectRing_of_finiteDimensional` occurs nowhere in the pinned Mathlib or Tau Ceti. The declaration that makes every finite-dimensional algebra semiperfect is `TauCeti.IsSemiperfectRing.of_finite` (`TauCeti/RingTheory/Jacobson/Semiperfect.lean`: a ring finite over an Artinian ring is semiperfect). This pull request did not write the line, so a separate pull request would replace the name.

## N01 — The README's own lists do not record what §0.2 uses or who uses it

The References have no entry for Derksen–Weyman–Zelevinsky, although §0.2 does cite the work in full inline. `### From Tau Ceti` (line 854) and the Layer 0 Dependencies (line 171, "path-algebra, basis, generators and finite-path results") do not name `TauCeti.gradedCompletion` and `TauCeti.toGradedCompletion` (`RingTheory/GradedAlgebra/Completion.lean`), `TauCeti.PathAlgebra.grade` (`RepresentationTheory/Quiver/PathAlgebra/Grading.lean`) or `TauCeti.pathSpan` (`RepresentationTheory/Quiver/Radical.lean`). `## Downstream consumers` does not mention that RepresentationTheoryOfGroupsAndAlgebrasDictionary §§5.1, 5.3 and 5.4 use §0.2. Each list could take one line.

## N02 — Untouched text: two passages keep the old form "Layers 1.5–2"

The scope paragraph (line 795) and `### From TauCetiRoadmap.SemisimpleAlgebras` (line 1089) write "Layers 1.5–2", whereas §3.1 writes "SemisimpleAlgebras §1.3 and Layer 2". Both forms resolve, and a separate pull request could make them uniform.

## Previous findings

- The previous review of this folder read a different pull request (the A₂ pointwise tensor unit in §1.1), whose text is not on this branch. It had no finding. Its C01, C02 and N01 concern that pull request's text, which is absent here, so they do not apply. Its C03 (`TauCeti.isSemiperfectRing_of_finiteDimensional`) and N02 ("Layers 1.5–2") are about untouched text and are not repaired at this head. They stand as C03 and N02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.2 definition: k⟨⟨Q⟩⟩ = `gradedCompletion (grade k Q)`, Cauchy product, later-factor-first | one loop; A₂; empty quiver; vertices without arrows | loop: coefficients cₙxⁿ, product Σcᵢdⱼxⁿ = k[[x]]; A₂: f₀∈⟨e₁,e₂⟩, f₁∈ka, f₂=0; empty: zero ring; no arrows: kⁿ | sound; elaborates with `[Finite Q]` | none |
| 𝔪 = {f₀=0}; 𝔪ⁿ = {f_d=0, d<n} is the n-th power of 𝔪 | one loop n=3; two loops n=2; n=0 | loop: (x³) = order ≥3 both ways; two loops: g with g₀=g₁=0 equals x·gₓ+y·g_y ∈ 𝔪²; n=0: whole ring both sides | sound (needs finitely many arrows: Conventions) | none |
| Closure of U is ∩(U+𝔪ⁿ); kQ dense; separated | U=k[x] in k[[x]]; U={0} | ∩(k[x]+(xⁿ)) = k[[x]]; ∩𝔪ⁿ = 0 | sound | C01 (Mathlib route) |
| 𝔪ⁿ ∩ kQ = `pathSpan k Q n` (paths of length ≥ n) | A₂ n=1,2; one loop n=2 | A₂: ka = pathSpan 1, 0 = pathSpan 2; loop: x²k[x] both sides; `pathSpan` docstring "length at least n" | sound | none |
| A homomorphism fixing each eᵢ maps 𝔪 into 𝔪′ (corner–unit proof) | eᵢfeⱼ, i≠j; diagonal f with φ(f) = λeᵢ+…; loop x↦0 | off-diagonal: constant term in eᵢReⱼ = 0; diagonal: f−λeᵢ a unit, image in 𝔪′ is a non-unit, so λ=0; x↦0 gives 0 ⊆ 𝔪′ | sound | none |
| Continuous, determined by the arrows; an isomorphism iff its linear part is (DWZ Prop. 2.4) | x↦x+x²; x↦x²; A₂ a↦λa | x+x²: linear part 1, inverse x−x²+2x³−…; x²: linear part 0, image k[[x²]] ≠ k[[x]]; λa: iso iff λ≠0 | sound | none |
| Check: x↦1+x is an endomorphism of k[x], not of k[[x]] | 1−x | (1−x)·Σxⁿ = 1; image 1−(1+x) = −x, constant term 0, not a unit | true, and tells the two apart | none |
| Check: acyclic gives k⟨⟨Q⟩⟩ = kQ | A₂ | paths e₁, e₂, a, longest length 1; f_d = 0 for d ≥ 2; both have dimension 3 | true | none |
| Check: two loops, Σ(xy)^d ∉ kQ | support | f_{2d} = (xy)^d ≠ 0 for every d: infinite support; `mem_range_toGradedCompletion_iff` needs finite support | true | none |
| DWZ locators: Def. 2.2; (2.2); (2.3); §2 and Prop. 2.4 | dwz08 lines 285–355 | p.7: complete path algebra ∏A^d, 𝔪 and 𝔪ⁿ, 𝔪-adic topology, closure formula, density; pp.7–8: homomorphisms fixing R send 𝔪 to 𝔪′; Prop. 2.4 iso criterion | support §0.2 as written; finite quiver and field match | none |
| §0.1 (cited by §0.2): later-factor-first convention | DWZ p.6 path a₁⋯a_d; §0.1 Check e₂a = a | DWZ: a₁⋯a_d runs from t(a_d) to h(a₁), so the later factor is traversed first; §0.1: p·q traverses q first | conventions agree | none |
| Headline `exists_admissible_presentation` (unchanged) | dual numbers | one loop, I=(X²); loop count 1 = dim Ext¹(k,k) | unchanged; elaborates | none |
| Headline `pathAlgebra_higher_ext_vanish` (unchanged) | one loop | k[X] is a PID; Ext² = 0 for all modules | unchanged; elaborates | none |
| Headline `nonempty_homDifferential_coker_linearEquiv_ext` (unchanged) | A₂, M=S₁, N=S₂ | Hom-differential cokernel has dimension 1; dim Ext¹(S₁,S₂) = 1 | unchanged; elaborates | none |
| Headline `exists_rootPairing_titsForm` (unchanged) | A₂ | q(1,1) = 1+1−1 = 1; roots ±(1,0), ±(0,1), ±(1,1); Cartan off-diagonal −1 | unchanged; elaborates | none |

No citation table: the changed section cites no other roadmap (its `*Needs:*` line names §0.1 and four Tau Ceti declarations).

- Source locators checked against the text: 5 of 5 in the changed passage (DWZ Definition 2.2, (2.2), (2.3), the paragraph of §2 on homomorphisms, Proposition 2.4), in arXiv:0704.0649v4, the "final version to appear in Selecta Math." per its abstract page. The consumer's README gives the same five locators.
- Library declarations opened at the pin: `TauCeti.gradedCompletion`, `TauCeti.toGradedCompletion`, `TauCeti.toGradedCompletion_injective`, `TauCeti.mem_range_toGradedCompletion_iff` (`TauCeti/RingTheory/GradedAlgebra/Completion.lean`); `TauCeti.PathAlgebra.grade` (`…/Quiver/PathAlgebra/Grading.lean`); `TauCeti.pathSpan` (`…/Quiver/Radical.lean`); `PowerSeries.WithPiTopology` instances (`Mathlib/RingTheory/PowerSeries/PiTopology.lean`); `TauCeti.IsSemiperfectRing.of_finite`.
- Probe against the pins: the carrier of §0.2 elaborates with `[Field k] [Quiver Q] [Finite Q]`, and `T2Space`, `CompleteSpace` and `IsTopologicalRing` synthesise on `PowerSeries (pathAlgebra k Q)` for discrete kQ. Without `[Finite Q]` the path algebra has no `Semiring` instance, and §0.2's "finite quiver" covers that.
- Record against the merge base: 0 headings, 0 layers, 0 Lean declarations removed or changed. Placement: §0.2 follows §0.1, the last unit of Layer 0, and stands before `### Examples`. No old line changed, and no earlier text mentions an id 0.2.
- Pull request text against this head: the description's sentence on §0.2 and its "Supplier additions" paragraph agree with the diff. The live title and head equal those reviewed, and there is no change outside the pull request's two folders.
- Automatic checks: all passed. Dependency check: `depcheck: 127 roadmaps, 592 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 174e751e4418 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): succeeds with 4 `sorry` warnings (lines 54, 73, 83, 96) and nothing else; no `set_option`, no sorry'd data. §0.2 is a supplier definition, not a headline, and needs no declaration.
- Downstream use: RepresentationTheoryOfGroupsAndAlgebrasDictionary §5.4 (right-equivalence is well posed), 6 clauses: carrier → `TauCeti.gradedCompletion` of `TauCeti.PathAlgebra.grade` (pin); vertex idempotents in the completion → `TauCeti.PathAlgebra.vertexIdempotent`, `TauCeti.toGradedCompletion` (pin); 𝔪 into 𝔪′ → §0.2; continuity → §0.2 (𝔪ⁿ as the n-th power); determined by the arrows → §0.2 (density); iso iff linear part → §0.2 (DWZ Prop. 2.4).

Overlap check: read ArtinAlgebras, BiserialAlgebras, SpeciesAndHereditaryArtinianRings (main); GrothendieckEulerForms, ZigzagPreprojective, McKaySkewGroup, TiltingTheory, Modality (open); and DonaldsonThomasTheoryDictionary (open, which uses quivers with potential). None owns the completed path algebra of a quiver; DonaldsonThomasTheoryDictionary uses only the uncompleted Jacobi algebra. AnabelianGeometryAndNonabelianChabauty on main has a heading "Completed path algebra", but it is the completed enveloping algebra of a unipotent fundamental group, a different object. §0.2 has a single owner, this roadmap. The other open pull requests that change this roadmap (on reference links; on the A₂ unit) do not conflict with this head in this folder.

Source independence: changed passages only; 6 passages compared with 1 source (DWZ: the definition, 𝔪 and 𝔪ⁿ, the topology and closure, the homomorphism paragraph, Proposition 2.4, the acyclic and loop examples). At most four consecutive words are shared ("the closure of a subset"), as the mathematics forces. The homomorphism argument is the README's own, a unit argument in corners, where the source argues through the largest ideal meeting R in zero. Arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: §0.2 is the complete path algebra of Derksen, Weyman and Zelevinsky (2008), §2, on which quivers with potential, Jacobian algebras and mutation are built. The consumer's Layer 5 uses it for those, after Casals–Gao's Lagrangian fillings. The base roadmap's headlines are Gabriel's presentation, heredity and the root-system bridge of Bernstein–Gelfand–Ponomarev (1973). This rests on the README and on DWZ as read.

Scope: mainstream mathematics — the change adds one section stated in Derksen–Weyman–Zelevinsky, Selecta Math. 14(1) (2008), 59–119 (venue from Crossref, DOI 10.1007/s00029-008-0057-9; arXiv v4 says "final version to appear in Selecta Math."); no author matches the pull request's; the roadmap on main rests on Cambridge monographs (2006, 1995) and Russian Math. Surveys 28 (1973).

## Filed text

Filed text: none found.

## Not verifiable

- The published Selecta text is paywalled. The locators were checked in arXiv v4, the revision its abstract page calls the final one, and the numbering of the printed version was not compared.
- The sampled targets other than 0.2 lie in untouched text that this change does not affect, so they were not rechecked. The ASS locators of §0.1 (II.1.2–1.4, II.1.8), the section §0.2 cites, are settled as uncertified, and no legal text was read.

## Source issues

- **Gap** in dwz08 at §2, printed p. 8 (paragraph before Proposition 2.4): the source says that the argument for automorphisms (𝔪 is the largest ideal meeting R in zero) also gives φ(𝔪(A)) ⊆ 𝔪(A′) for every homomorphism fixing R; it should say that this characterisation only gives φ⁻¹(𝔪(A′)) ⊆ 𝔪(A), and that the inclusion needs a unit argument in a corner eᵢ(−)eᵢ; affects nothing.

## For the human reviewers

- none
