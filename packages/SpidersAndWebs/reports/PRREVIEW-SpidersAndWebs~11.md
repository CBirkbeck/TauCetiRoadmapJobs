# Review of SpidersAndWebs (pull request #6755 at a62a099)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder is unchanged since `815df09` (0 changed lines; the commit in between touches only the pull request's other roadmap), so the one finding of the previous review stands as it was. Section 0.5 still states again, in vocabulary the roadmap does not define, the base change that 0.3 already proves, and a basis lemma that is two Mathlib lemmas composed; the mathematics of 7.4 remains sound. There are one small correction and two format notes, none blocking, and one fact for the human reviewers (the source of 7.4 is an unpublished preprint).

## R01 (P2) — Section 0.5 states a second time what 0.3 and Mathlib already state

An implementer meets two targets for one isomorphism and cannot tell whether they are the same object. The first paragraph of 0.5 (line 254) asks for "the natural R-linear isomorphism R⊗_A H_A ≅ H_R" of "an A-linear planar graph presentation", by right exactness of the tensor product. The **Base change** bullet of 0.3 (line 208) already proves this for `Pres_R(Σ, ρ)`: the induced functor identifies each hom module of `Pres_R'(Σ, ρ)` with the extension of scalars of that of `Pres_R(Σ, ρ)`, "both are cokernels of the same presentation; extension of scalars is right exact". The words 0.5 uses for its object ("planar graph presentation", "graph generators", "boundary type", "free graph module", "diagram contexts", `H_A`) are defined nowhere in the roadmap, so the text does not say that its presentation is the `Pres_A(Σ, ρ)` of 0.3.

The "reusable basis lemma" of the second paragraph (line 263) is in the pinned Mathlib. For `A → K` injective and `φ : H →ₗ[A] M` with `φ ∘ d` linearly independent over `K`, the term `LinearIndependent.of_comp φ (hli.restrict_scalars _)` elaborates at the pin (run again at this head; the side goal is closed from the injectivity of `algebraMap A K`); `Module.Basis.mk` gives the basis from independence and spanning, and `Module.Basis.baseChange` the `R`-basis of `R ⊗_A H` (`Mathlib/LinearAlgebra/LinearIndependent/Defs.lean`, `Mathlib/LinearAlgebra/LinearIndependent/Basic.lean`, `Mathlib/LinearAlgebra/Basis/Basic.lean`, `Mathlib/LinearAlgebra/TensorProduct/Basis.lean`). The *Needs* line names only "Basis and linear independence".

The smallest repair keeps the id 0.5 and its title and states only what is new, on the roadmap's own carrier: for a signature `(Σ, ρ)` over `A`, a family of morphisms of a hom module of `Pres_A(Σ, ρ)` that spans it and whose image under an `A`-linear functor to a `K`-linear category is `K`-linearly independent (`A → K` injective, `K` a field) is an `A`-basis, and its image is an `R`-basis of the corresponding hom module of `Pres_R(Σ, ρ)` for every `A`-algebra `R`. Cite "§0.3 (Base change)" for the isomorphism and the four Mathlib declarations above for the linear algebra. If the compatibility of the 0.3 identification with composition, tensor product and duals is meant as an addition to 0.3, say so in one sentence in terms of `Pres`. The Check (`A = ℤ[x]`, `H = A·f ⊕ A/(x)·g`) is correct and can stay.

## C01 — Section 7.4 uses terms the roadmap does not define

A reader cannot match the statement to the carriers of Layers 0 and 7. "Box space" (lines 929–930, 957) is Snyder–Spencer's `n`-box space `Hom(X^⊗n, 𝟙)`; the rest of this README says "hom spaces". "Boundary flags", "cherries", "relative-boundary graph classes" and "bending" are likewise not defined here. One clause each would do: the box space is `Hom(X^⊗n, 𝟙)` in the presentation of §0.3 on one self-dual object of sign `1`; a cherry is a trivalent vertex with two boundary legs; bending is the rotation of §0.3. The same sentence can say that `G₂(R, x)` is a `Pres_R(Σ, ρ)` of §0.3.

## N01 — The reference to Snyder–Spencer can be more exact

"§3" (lines 916, 966, 1270) holds the two statements used: the presentation is Definition 3.1 and the basis statement Proposition 3.2 (finite freeness is Corollary 3.3). Naming them would let a reader find them at once.

## N02 — The two new sections write mathematics outside code spans

Sections 0.5 and 7.4 write formulas as running text (`R⊗_A H_A ≅ H_R`, `x⁵+x⁴−5x³−4x²+6x+3`, `A={0,3}|{1,2}`), where the rest of the README puts them in code spans, and the source line of 7.4 is a separate `Source:` paragraph where the neighbouring sections give locators in parentheses at the claim.

## Previous findings

- R01 — not repaired: 0.5 at this head is word for word as before: "construct the natural R-linear isomorphism R⊗_A H_A ≅ H_R" and "Prove the reusable basis lemma"; raised again as R01.
- C01 — not repaired: 7.4 still says "box space", "boundary flags", "cherries", "bending" without defining them; written again as C01.
- N01 — not repaired: the locator is still "Snyder–Spencer §3"; written again as N01.
- N02 — not repaired: formulas of 0.5 and 7.4 still stand outside code spans; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.5 basis lemma (R01) | `A=ℤ, K=ℚ, H=ℤ⊕ℤ/2`; `A=ℤ, K=𝔽₂, H=ℤ/2` (non-injective) | `d=(1,0)`: image independent, does not span. `d` spanning forces `φ(0,1)=0`: hypothesis fails. `ℤ→𝔽₂`: `φ(1)≠0` yet `2·1=0` | true as stated; injectivity and spanning both needed; Mathlib probe elaborates | R01 |
| 0.5 base change (R01) | `ℤ → 𝔽₂`, not flat | cokernel of the same presentation on both sides; identical to the Base change bullet of 0.3 | true; duplicate of 0.3 | R01 |
| 7.4 relations (C01) | `x = 2` (`q = 1`) | circle `32+16−40−16+12+3 = 7`; bigon `−(3)(2) = −6`, Sikora–Westbury `−(p₃+p₂+p₁) = −6`; triangle `3 = p₂+1` | agree with Snyder–Spencer Definition 3.1 and the Check of 7.3 | none |
| 7.4 basis statement (C01) | Snyder–Spencer Proposition 3.2, `R` arbitrary | source: non-elliptic diagrams (no internal face of five or fewer sides) are an `R`-basis of each `n`-box space; README the same | supported | none |

The rows for the untouched statements stand as in the previous review, of `815df09`.

- Change since `815df09`: none in this folder; `git diff 815df09 a62a099` touches only `TauCetiRoadmap/G2PolynomialRecognitionAndDeformations/README.md` (one paragraph and two reference lines), which cites this roadmap's §§0.1–0.3, 0.5, 7.1–7.4 as before and does not restate them.
- Source locators checked against the text, 4: Snyder–Spencer Definition 3.1, Proposition 3.2, Corollary 3.3 (SnyderSpencer lines 191–225); Sikora–Westbury Theorem 7.2 (SikoraWestbury line 992).
- Library declarations opened at the pin, 2 by elaboration: `LinearIndependent.of_comp`, `LinearIndependent.restrict_scalars` (a probe `example` of the independence half of 0.5 elaborates with no message).
- Cross-roadmap citations in changed sections: none (no section changed), so there is no supplier-citation table.
- Record: no layer or item of the README at the merge base is removed or renumbered; 89 insertions, 0 deletions against the base.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` the only warning (four theorems); no `set_option`; the pull request adds no declaration.
- Dependency check: `depcheck: 39 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. Outside the two roadmap folders of the pull request nothing changes.
- Pull request text: its sentences about this folder (0.5 and 7.4 added; spanning over `ℤ[x]`, independence through an injective map to a generic spider, base change without flatness) agree with the head.

Overlap check: read QuantumTypeAWebs, TemperleyLieb, QuantumGroupsAtRootsOfUnity, TwoKacMoodyAlgebras, and DeligneSkeinRecognitionAndDeformations (same author, open); nothing shared, as in the previous review; no other open pull request changes this roadmap.

Source independence: changed passages only; none changed since `815df09`, so the previous comparison stands (8 passages compared with 3 sources, Snyder–Spencer, Sikora–Westbury, Kuperberg, none shared beyond formulas and a statement of a dozen words); largest share of the README's locators Elias, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 7.4 is the ring-level form of Kuperberg's `G₂` spider (1996) used by Snyder–Spencer (2026 preprint) for their recognition theorem and classification of pivotal deformations of quantum `G₂`, with Sikora–Westbury's confluence (2007) for the basis. Rests on the README's sources and the texts read.

Scope: mainstream mathematics — the additions (0.5, 7.4) are the one-colour `G₂` spider and its web basis: Kuperberg, Comm. Math. Phys. 180 (1996) and Internat. J. Math. 5 (1994); Sikora–Westbury, Algebr. Geom. Topol. 7 (2007). The arbitrary-ring form is Snyder–Spencer, arXiv:2609.19329v1, an unpublished preprint counted with these; venues read in its bibliography. Authors do not match the pull request's author.

## Not verifiable

- The diagrams of Snyder–Spencer Definition 3.1 and of Sikora–Westbury's rules are not in the text extractions: the pentagon's sign was settled in the previous review by a capping computation, not by reading the pictures.
- Numbering in a published version of Snyder–Spencer: none exists; arXiv v1 was read.

## Source issues

- **Error** in Kuperberg, *Spiders for rank 2 Lie algebras* at §4, the `G₂` relations before equation (4), printed p. 14: the source gives the pentagon as minus one sum of five webs plus the other; it should be plus the five trees minus the five forests, as capping two adjacent legs shows; affects a stated result; corrected in print at Sikora–Westbury, Definition 7.1 (rule `S₇`).

## For the human reviewers

- Licence (unpublished source): 7.4's presentation and basis statement are cited to Snyder–Spencer, arXiv:2609.19329v1 (no journal reference); its Proposition 3.2 is stated there without proof, by appeal to Sikora–Westbury. The README supplies its own route (README line 1270).
