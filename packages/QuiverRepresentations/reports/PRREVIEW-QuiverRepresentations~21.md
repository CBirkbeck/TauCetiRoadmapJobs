# Review of QuiverRepresentations (pull request #8817 at c036069)
Folder: `TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `174e751`. The change is a supplier addition: one new section, §0.2 on the completed path algebra k⟨⟨Q⟩⟩, one sentence in the downstream consumers and one entry in the references; it is accepted. The definition, the 𝔪-adic statements, the argument that a homomorphism fixing the vertex idempotents maps 𝔪 into 𝔪′, and the three Checks were recomputed on one loop, two loops, A₂ and the empty quiver and are true; the five Derksen–Weyman–Zelevinsky locators were read at their places, the four Tau Ceti carriers were opened and elaborated at the pin, and both added list lines are true. There are three small corrections and two format notes, none blocking; one correction and one note concern untouched text. Nothing is left for a human to decide.

## C01 — Most of "complete separated topological k-algebra" is already Mathlib's product topology on power series; the part left to prove is its agreement with the 𝔪-adic topology

The sentence "Prove that k⟨⟨Q⟩⟩ is a complete separated topological k-algebra" (§0.2, line 139) reads as if the topology were to be built from nothing, so an implementer may rebuild what the library has. At the pin, `TauCeti.gradedCompletion (TauCeti.PathAlgebra.grade k Q)` is a subalgebra of `PowerSeries (pathAlgebra k Q)`. With kQ discrete, the scoped instances of `PowerSeries.WithPiTopology` (`Mathlib/RingTheory/PowerSeries/PiTopology.lean`) make the ambient ring a complete Hausdorff topological ring: `T2Space`, `IsTopologicalRing` and `CompleteSpace` all synthesise for `[Field k] [Quiver Q] [Finite Q]` against the pins. Each condition "the d-th coefficient lies in the degree-d piece" is closed, so k⟨⟨Q⟩⟩ is a closed subring, and the sets where the first n coefficients vanish, which are the 𝔪ⁿ, are a basis at 0 of its subspace topology. That Mathlib file says the comparison with the adic topology is not proved there, so the comparison is the content. The target would be exact as, for example: "With kQ discrete, k⟨⟨Q⟩⟩ is closed in `PowerSeries (pathAlgebra k Q)` under Mathlib's `PowerSeries.WithPiTopology`; prove that the subspace topology is the 𝔪-adic one."

## C02 — The Summary's guide still says Layers 0 to 2 only record what Tau Ceti already has, while §0.2 asks for new proofs in Layer 0

The guide to the layers (lines 48–49) says "Layers 0 to 2 record the path algebras, representations and Krull–Schmidt decompositions that Tau Ceti already has." Since this change Layer 0 also asks for the 𝔪-adic theory of §0.2: completeness and density, 𝔪ⁿ ∩ kQ = `TauCeti.pathSpan k Q n`, 𝔪ⁿ as the n-th power of 𝔪, and the homomorphism facts. None of these is at the pin, where the results on `TauCeti.gradedCompletion` are membership, injectivity of `TauCeti.toGradedCompletion` and its range, so the opening tells a reader that Layer 0 is finished when it is not. One clause repairs it, for example: "…that Tau Ceti already has; Layer 0 also builds the 𝔪-adic theory of the completed path algebra on Tau Ceti's graded completion."

## C03 — Untouched text: the supplier contract "From Tau Ceti" (README line 908) names a declaration the pinned library does not have

`TauCeti.isSemiperfectRing_of_finiteDimensional` occurs nowhere in the pinned Mathlib or Tau Ceti. The declaration that makes every finite-dimensional algebra semiperfect is `TauCeti.IsSemiperfectRing.of_finite` (`TauCeti/RingTheory/Jacobson/Semiperfect.lean`: a ring finite over an Artinian ring is semiperfect). The pull request did not write this line; a separate pull request would replace the name.

## N01 — Two of the README's own lists do not name what §0.2 uses

The references and the downstream consumers now have their lines for §0.2. `### From Tau Ceti` (from line 856) and the Layer 0 Dependencies (line 171, "path-algebra, basis, generators and finite-path results") still do not name `TauCeti.gradedCompletion` and `TauCeti.toGradedCompletion` (`RingTheory/GradedAlgebra/Completion.lean`), `TauCeti.PathAlgebra.grade` (`RepresentationTheory/Quiver/PathAlgebra/Grading.lean`) or `TauCeti.pathSpan` (`RepresentationTheory/Quiver/Radical.lean`), which only the `*Needs:*` line of §0.2 gives. Each list could take one line.

## N02 — Untouched text: two passages keep the older form "Layers 1.5–2"

The scope paragraph (line 797) and `### From TauCetiRoadmap.SemisimpleAlgebras` (line 1091) write "Layers 1.5–2", where §3.1 writes "SemisimpleAlgebras §1.3 and Layer 2". Both forms resolve; a separate pull request could make them uniform.

## Previous findings

- The previous review of this folder (at `0202fd5`) had no finding. Of its remarks: C01 ("Prove that k⟨⟨Q⟩⟩ is a complete separated topological k-algebra") and C02 ("Layers 0 to 2 record … that Tau Ceti already has") are not repaired and stand as C01 and C02; N01 is partly repaired (the consumer sentence at lines 750–751 and the reference entry at lines 1117–1120 are there; the two lists of N01 above are not); C03 and N02 are about untouched text and stand.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.2 definition: k⟨⟨Q⟩⟩ = `gradedCompletion (grade k Q)`, Cauchy product, later-factor-first | one loop; A₂; empty quiver | loop: Σcₙxⁿ with product Σcᵢdⱼ = k[[x]]; A₂: f₀∈⟨e₁,e₂⟩, f₁∈ka, f_d=0 for d≥2; empty: zero ring | sound; carrier elaborates with `[Field k] [Quiver Q] [Finite Q]` | none |
| 𝔪 = {f₀=0}; 𝔪ⁿ = {f_d=0, d<n} equals the n-th ideal power | loop n=3; two loops n=2; n=0 | loop: (x³) = series of order ≥3; two loops: g with g₀=g₁=0 is Σ over the 4 length-2 paths p of p·g_p, a finite sum in 𝔪·𝔪; n=0: whole ring | sound; uses finitely many arrows (Conventions) | none |
| Closure of U is ∩(U+𝔪ⁿ); kQ dense; separated | U=k[x]; U={0} | ∩(k[x]+(xⁿ)) = k[[x]]; ∩𝔪ⁿ = 0 | sound | C01 |
| 𝔪ⁿ ∩ kQ = `pathSpan k Q n` | A₂ n=1,2; loop n=2 | A₂: ka and 0 on both sides; loop: x²k[x] both sides; pinned body: span of basis paths with n ≤ length | sound | none |
| A homomorphism fixing each eᵢ maps 𝔪 into 𝔪′ | eᵢfeⱼ, i≠j; diagonal f; loop x↦0; x↦1+x | off-diagonal: degree-0 part of eᵢR eⱼ is 0; diagonal: f−λeᵢ has inverse −λ⁻¹Σ(f/λ)ⁿ in the corner, image has constant term 0, non-unit, so λ=0; x↦0: 0⊆𝔪′ | sound | none |
| Continuous; determined by arrows; isomorphism iff linear part is | x↦x+x²; x↦x²; A₂ a↦λa | φ(𝔪ⁿ)⊆𝔪′ⁿ by the ideal-power statement; x+x²: inverse x−x²+2x³−…; x²: linear part 0, image k[[x²]]≠k[[x]]; λa: iso iff λ≠0 | sound; converse uses φ⁻¹ fixing eᵢ | none |
| Check: x↦1+x is an endomorphism of k[x], none of k[[x]] | 1−x | (1−x)Σxⁿ = 1; image 1−(1+x) = −x, constant term 0, not a unit | true; separates kQ from its completion | none |
| Check: acyclic gives k⟨⟨Q⟩⟩ = kQ | A₂; chain of 4 | A₂: 3 paths, longest length 1, both sides dimension 3; chain: 10 paths, longest length 3 | true | none |
| Check: two loops, Σ(xy)^d ∉ kQ; xy≠yx | supports | xy and yx are distinct basis paths; f_{2d}=(xy)^d ≠ 0 for all d, infinite support; pinned range of `toGradedCompletion` = finite support | true | none |
| DWZ locators: Def. 2.2; (2.2); (2.3); §2; Prop. 2.4 | DWZ08 lines 285–342 | Def. 2.2 = ∏A^d (line 285); (2.2) 𝔪 and powers (301–309); (2.3) closure (313), density (317); homomorphisms into 𝔪′ (333–338); Prop. 2.4 (339–342) | each supports the sentence citing it; finite quiver, field | none |
| Convention of §0.1 against DWZ | DWZ08 line 277–278; §0.1 Check e₂a=a | DWZ: a₁⋯a_d starts at t(a_d), ends at h(a₁); README: p·q traverses q first | agree | none |
| List line 750–751 (consumer sentence) | consumer `*Needs:*` lines | §5.1, §5.3, §5.4, §5.6, §5.7 each cite §0.2 on their `*Needs:*` line; §§5.2, 5.5, 5.8–5.12 do not | true; names a user only | none |
| List line 1117–1120 (reference) | §0.2 citations | Definition 2.2, (2.2), (2.3), §2, Proposition 2.4: exactly the five locators §0.2 cites; arXiv:0704.0649 is the text read | true; no statement or instruction in it | none |
| Headline `exists_admissible_presentation` (unchanged) | dual numbers | one loop, I=(X²): loop count 1 = dim Ext¹(k,k) = 1 | unchanged; elaborates | none |
| Headline `pathAlgebra_higher_ext_vanish` (unchanged) | one loop | k[X] a PID: Ext² = 0 | unchanged; elaborates | none |
| Headline `nonempty_homDifferential_coker_linearEquiv_ext` (unchanged) | A₂, M=S₁, N=S₂ | cokernel dimension 1 = dim Ext¹(S₁,S₂) | unchanged; elaborates | none |
| Headline `exists_rootPairing_titsForm` (unchanged) | A₂ | q(1,1)=1+1−1=1; 6 vectors with q=1; Cartan off-diagonal −1 | unchanged; elaborates | none |

No table of supplier citations: the changed section cites no other roadmap (its `*Needs:*` line names §0.1 and four Tau Ceti declarations).

- Source locators checked against the text: 5 of 5 in the changed passages, in arXiv:0704.0649v4; the consumer's README gives the same five. Of the seeded sample only §0.2 lies in changed or affected text.
- Library declarations opened at the pin: `TauCeti.gradedCompletion`, `TauCeti.toGradedCompletion`, `TauCeti.toGradedCompletion_injective`, `TauCeti.mem_range_toGradedCompletion_iff` (`TauCeti/RingTheory/GradedAlgebra/Completion.lean`); `TauCeti.PathAlgebra.grade` with its `GradedAlgebra` instance (`…/Quiver/PathAlgebra/Grading.lean`); `TauCeti.pathSpan` (`…/Quiver/Radical.lean`); `PowerSeries.WithPiTopology` (`Mathlib/RingTheory/PowerSeries/PiTopology.lean`); `TauCeti.IsSemiperfectRing.of_finite`.
- Probes elaborated against the pins: the carrier and the embedding of §0.2; `T2Space`, `IsTopologicalRing`, `CompleteSpace` on `PowerSeries (pathAlgebra k Q)` for discrete kQ. No error.
- Record against the merge base: 0 lines removed, 0 headings or layers removed or retitled, 0 Lean declarations changed. §0.2 stands after §0.1, the last unit of Layer 0, before `### Examples`; no earlier text mentions an id 0.2; it carries no record line and no gap.
- Cross-roadmap citations resolved: 1 (the consumer sentence, against the five `*Needs:*` lines of RepresentationTheoryOfGroupsAndAlgebrasDictionary Layer 5 at this head).
- Automatic checks: all passed. Dependency check: `depcheck: 158 roadmaps, 823 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 174e751e4418 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean` (unchanged by the pull request): four `sorry` warnings (lines 54, 73, 83, 96), nothing else; no `set_option`, no sorry'd data. §0.2 is a supplier definition, not a headline, and needs no declaration.
- Pull request text against this head: the description's sentence on §0.2 and its paragraph on supplier additions (one section, a consumer sentence, a reference entry, nothing else in the folder) agree with the diff; outside the pull request's two folders nothing changes.
- Filed text: none found.

Downstream use: RepresentationTheoryOfGroupsAndAlgebrasDictionary §5.4 (right-equivalence is well posed), 6 clauses: carrier → `TauCeti.gradedCompletion` of `TauCeti.PathAlgebra.grade` (pin); vertex idempotents in the completion → `TauCeti.toGradedCompletion` (pin); 𝔪 into 𝔪′ → §0.2; continuity → §0.2 (𝔪ⁿ as ideal power); determined by the arrows → §0.2 (density, separatedness); isomorphism iff linear part → §0.2.

Overlap check: read ArtinAlgebras, BiserialAlgebras, SpeciesAndHereditaryArtinianRings, ZigzagPreprojective (main), StabilityScatteringDiagrams and DonaldsonThomasTheoryDictionary (open); nothing shared: none states a completed path algebra. AnabelianGeometryAndNonabelianChabauty (main) has a heading of that name for the completed enveloping algebra of a unipotent fundamental group, another object. The pinned Tau Ceti has the carrier and no 𝔪-adic statement about it. The other open pull requests that change this roadmap merge cleanly with this head in this folder.

Source independence: changed passages only; 6 passages compared with 1 source (DWZ08: the definition, 𝔪 and its powers, the topology and closure, the homomorphism paragraph, Proposition 2.4, the acyclic and one-loop examples); at most four consecutive words shared ("the closure of a subset"), forced by the mathematics; the corner-unit argument is the README's own. Arrangement not compared: the diff adds, removes or reorders no layer.

Research link: §0.2 is the complete path algebra of Derksen, Weyman and Zelevinsky (2008), §2, on which quivers with potential, Jacobian algebras and their mutations are built; the consumer's Layer 5 states those. The roadmap's own headlines are Gabriel's presentation, heredity of path algebras and the root-system bridge after Bernstein–Gelfand–Ponomarev (1973). Rests on the README and on DWZ08 as read.

Scope: mainstream mathematics — the change adds one section stated in Derksen–Weyman–Zelevinsky, Selecta Math. 14(1) (2008), 59–119 (venue from Crossref, DOI 10.1007/s00029-008-0057-9; arXiv v4 says "final version to appear in Selecta Math."); no author matches the pull request's; the roadmap on main rests on Cambridge monographs (2006, 1995) and Russian Math. Surveys 28 (1973).

## Filed text

Filed text: none found.

## Not verifiable

- The printed Selecta text is behind a paywall: the locators were checked in arXiv v4 (dated 21 April 2008), and the numbering of the printed version was not compared.
- The sampled targets other than 0.2 lie in untouched text the change does not affect and were not rechecked; the ASS locators of §0.1, which §0.2 cites for its convention, are settled as uncertified and no text was read.

## Source issues

- **Gap** in DWZ08 at §2, the paragraph before Proposition 2.4 (DWZ08 lines 333–335): the source says the argument for automorphisms also gives that every homomorphism fixing R sends 𝔪(A) into 𝔪(A′); it should add a step, since maximality only gives φ⁻¹(𝔪(A′)) ⊆ 𝔪(A): both are complements of R, hence equal; affects nothing.

## For the human reviewers

- none
