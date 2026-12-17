# Review of SpidersAndWebs (pull request #6755 at 815df09)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 89 changed lines since `7971f07`. The two added sections (0.5 and 7.4) and the added reference line were read against Snyder–Spencer, Sikora–Westbury and Kuperberg at their locators, and every coefficient of 7.4 was recomputed; the mathematics of 7.4 is sound. Changes are needed for one finding: 0.5 states again, in vocabulary the roadmap does not define, the base change that 0.3 already proves, and a basis lemma that is two Mathlib lemmas composed. There are one small correction and two format notes, none blocking, and one fact for the human reviewers.

## R01 (P2) — Section 0.5 states a second time what 0.3 and Mathlib already state

An implementer meets two targets for one isomorphism and cannot tell whether they are meant to be the same object. The first paragraph of 0.5 asks for "the natural R-linear isomorphism R⊗_A H_A ≅ H_R" for "an A-linear planar graph presentation", by right exactness of the tensor product. The **Base change** bullet of 0.3 (line 208) already proves exactly this for `Pres_R(Σ, ρ)`: the induced functor identifies each hom module of `Pres_R'(Σ, ρ)` with the extension of scalars of that of `Pres_R(Σ, ρ)`, "both are cokernels of the same presentation; extension of scalars is right exact". The words 0.5 uses for its object ("planar graph presentation", "graph generators", "boundary type", "free graph module", "diagram contexts", `H_A`) are defined nowhere in the roadmap, so the text does not even say that its presentation is the `Pres_A(Σ, ρ)` of 0.3.

The second paragraph's "reusable basis lemma" is in the pinned Mathlib. For `A → K` injective and `φ : H →ₗ[A] M` with `φ ∘ d` linearly independent over `K`, the term `LinearIndependent.of_comp φ (hli.restrict_scalars _)` elaborates at the pin (the side goal is the injectivity of `A → K`); `Module.Basis.mk` then gives the basis from independence and spanning, and `Module.Basis.baseChange` the `R`-basis of `R ⊗_A H` (`Mathlib/LinearAlgebra/LinearIndependent/Defs.lean`, `…/LinearIndependent/Basic.lean`, `Mathlib/LinearAlgebra/Basis/Basic.lean`, `Mathlib/LinearAlgebra/TensorProduct/Basis.lean`). The *Needs* line names only "Basis and linear independence".

The smallest repair keeps the id 0.5 and its title and states only what is new, on the roadmap's own carrier: for a signature `(Σ, ρ)` over `A`, a family of morphisms of a hom module of `Pres_A(Σ, ρ)` that spans it and whose image under an `A`-linear functor to a `K`-linear category is `K`-linearly independent (`A → K` injective, `K` a field) is an `A`-basis, and its image is an `R`-basis of the corresponding hom module of `Pres_R(Σ, ρ)` for every `A`-algebra `R`. Cite "§0.3 (Base change)" for the isomorphism and the four Mathlib declarations above for the linear algebra. If the compatibility of the 0.3 identification with composition, tensor product and duals is meant as an addition to 0.3, say so in one sentence in terms of `Pres`. The Check (`A = ℤ[x]`, `H = A·f ⊕ A/(x)·g`: rank 1 over the fraction field, rank 2 at `x = 0`; `f` alone is independent and does not span) is correct and can stay.

## C01 — Section 7.4 uses terms the roadmap does not define

A reader cannot match the statement to the carriers of Layers 0 and 7. "Box space" (lines 929–930, 957) is Snyder–Spencer's `n`-box space `Hom(X^⊗n, 𝟙)` (their §2.1); the rest of this README says "hom spaces". "Boundary flags", "cherries", "relative-boundary graph classes" and "bending" are likewise not defined here. One clause each would do: the box space is `Hom(X^⊗n, 𝟙)` in the presentation of §0.3 on one self-dual object of sign `1`; a cherry is a trivalent vertex with two boundary legs; bending is the rotation of §0.3. The same sentence can say that `G₂(R, x)` is a `Pres_R(Σ, ρ)` of §0.3.

## N01 — The reference to Snyder–Spencer can be more exact

"§3" (lines 916, 966, 1270) holds the two statements used: the presentation is Definition 3.1 and the basis statement Proposition 3.2 (finite freeness is Corollary 3.3). Naming them would let a reader find them at once.

## N02 — The two new sections write mathematics outside code spans

Sections 0.5 and 7.4 write formulas as running text (`R⊗_A H_A ≅ H_R`, `x⁵+x⁴−5x³−4x²+6x+3`, `A={0,3}|{1,2}`), where the rest of the README puts them in code spans, and the source line of 7.4 is a separate `Source:` paragraph where the neighbouring sections give locators in parentheses at the claim.

## Verified sound

Previous review: the earlier AI review of this folder read another pull request (the one that added the roadmap) and ended with no finding, small correction or format note; nothing to recheck.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 7.4 circle `x⁵+x⁴−5x³−4x²+6x+3` | `x = q+q⁻¹`, `pₙ = qⁿ+q⁻ⁿ`; `q = 1` | `p₅+p₄+p₁+1 = (x⁵−5x³+5x)+(x⁴−4x²+2)+x+1`: equal. At `x = 2`: `32+16−40−16+12+3 = 7` | agrees with Sikora–Westbury `S₁` and the Check of 7.3 | none |
| 7.4 bigon `−(x+1)(x²−2)`, triangle `x²−1` | same substitution | `−(p₃+p₂+p₁) = −(x³+x²−2x−2) = −(x+1)(x²−2)`; `p₂+1 = x²−1` | agree with `S₄`, `S₅` | none |
| 7.4 square `−x(I+H)+(x+1)(A+B)` | cap flags 0,1 | left `b²` · arc; right `−x·b + (x+1)(1+c)`; both `(x+1)(x⁵+x⁴−4x³−4x²+4x+4)` | consistent; `I` gives a lollipop (0), `H` a bigon, `A` 1, `B` the circle | none |
| 7.4 pentagon, trees minus forests | cap flags 0,1 | left `b·t = −x⁵−x⁴+3x³+3x²−2x−2`; trees give `2b+t`, forests `c+2`; `2b+t−c−2` equals the left side; the opposite sign does not | sign as in Sikora–Westbury `S₇`, not Kuperberg's | none |
| 7.4 small box sizes `1,0,1,1,4,10` | `n = 0…5` | non-elliptic one-colour webs: `∅`; none; arc; vertex; `I,H,A,B`; `5+5`. Snyder–Spencer Definition 2.3 and Theorem 5 list the same | true | none |
| 7.4 independence route | `ℤ[x] → ℚ(Q)`, `x ↦ Q+Q⁻¹`; the coefficients of `S₈` | leading Laurent coefficient of a nonzero polynomial survives: injective. `Q²−1+Q⁻²`, `Q+1+Q⁻¹` nonzero in `ℚ(Q)`. Irreducibles of `S₁–S₈` with 1-labelled boundary: no internal 2-edge, no face under six sides | route sound | none |
| 7.4 "six-sided-face condition" | Kuperberg's `G₂` angles | all angles `120°` on 1-edges: exterior `60°` each, total under `360°` iff fewer than six sides | true | none |
| 0.5 basis lemma | `A = ℤ[x]`, `H = A·f ⊕ A/(x)·g`; zero ring `R`; infinite index | `Σ aᵢdᵢ = 0` gives `Σ aᵢφ(dᵢ) = 0`, so `aᵢ ↦ 0` in `K`, `aᵢ = 0`. Example: rank 1 generically, 2 at `x = 0`. Over `R = 0` every family is a basis | true; already in Mathlib (R01) | R01 |
| 0.5 base change isomorphism | `R` not flat (`ℤ → 𝔽₂`, Check of 0.3) | cokernel of the same presentation; image of `R ⊗ (relations)` is the `R`-span of the relations | true; already 0.3 (R01) | R01 |
| 7.2 `G₂` bullet (cited by 7.4) | Sikora–Westbury Theorem 7.2 | hypotheses there: `F` orientable, `q²−1+q⁻²` and `q+1+q⁻¹` invertible; README the same | supported | none |

- Source locators checked against the text, 7: Snyder–Spencer Definition 3.1, Proposition 3.2, Corollary 3.3 (SnyderSpencer lines 191–225), Definition 2.3; Sikora–Westbury Definition 7.1 and Theorem 7.2 (SikoraWestbury lines 962–995); Kuperberg §4 (elimination of internal double edges and formal angles, Kuperberg lines 636–661) and Theorem 6.10 (Kuperberg line 1117).
- Library declarations opened at the pin, 4: `LinearIndependent.of_comp` (`Mathlib/LinearAlgebra/LinearIndependent/Defs.lean`), `LinearIndependent.restrict_scalars` (`Mathlib/LinearAlgebra/LinearIndependent/Basic.lean`), `Module.Basis.mk` (`Mathlib/LinearAlgebra/Basis/Basic.lean`), `Module.Basis.baseChange` (`Mathlib/LinearAlgebra/TensorProduct/Basis.lean`); a probe `example` of the independence half of the 0.5 lemma elaborates with the first two.
- Cross-roadmap citations in the changed sections: none (both *Needs* lines cite this roadmap's §§0.1–0.3, 0.5, 7.1–7.3 and Mathlib), so there is no supplier-citation table. The consumer of the pull request, G2PolynomialRecognitionAndDeformations, cites §§0.5 and 7.4 and does not restate them.
- Record: no layer or item of the README at the merge base is removed or renumbered; 0.5 follows 0.4 and 7.4 follows 7.3, each before its layer's Dependencies; no old line changed.
- Added list line (line 1270, References): authors, title and arXiv number agree with the text read; it names only the source 7.4 cites.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` the only warning (four theorems); the change adds no declaration, and the module docstring already names the rank two spiders as not statable. No `set_option`.
- Dependency check: `depcheck: 40 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the two roadmap folders of the pull request nothing changes.
- Pull request text: its sentences about this folder (0.5 and 7.4 added; spanning over `ℤ[x]`, independence through an injective map to a generic spider, base change without flatness) agree with the head. Automatic checks: all passed.

Seeded sample: of its targets only 7.4 lies in the change; 0.3, 7.2 and 7.3 were read where 7.4 relies on them. The other targets are untouched and unaffected.

Overlap check: read QuantumTypeAWebs, TemperleyLieb, QuantumGroupsAtRootsOfUnity, TwoKacMoodyAlgebras, and DeligneSkeinRecognitionAndDeformations (same author, open); nothing shared. The last constructs scalar extension of an arbitrary linear category and nilpotent lifting (its §0.3) and says the `G₂` basis is not its input; the one-colour `G₂` basis is owned here.

Source independence: changed passages only; 8 passages compared with 3 sources (Snyder–Spencer, Sikora–Westbury, Kuperberg), none shared beyond formulas and a statement of a dozen words; largest share of the README's locators Elias, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 7.4 is the ring-level form of Kuperberg's `G₂` spider (1996) used by Snyder–Spencer (2026 preprint) for their recognition theorem and classification of pivotal deformations of quantum `G₂`, with Sikora–Westbury's confluence (2007) for the basis. Rests on the README's sources and the texts read.

## Not verifiable

- The diagrams of Snyder–Spencer Definition 3.1, Sikora–Westbury `S₆`–`S₈` and Kuperberg's relations are not in the text extractions: which bracket of the pentagon rule holds the trees was settled by the capping computation, not by reading the pictures.
- Numbering in a published version of Snyder–Spencer: none exists; arXiv v1 was read.

## Source issues

- **Error** in Kuperberg, *Spiders for rank 2 Lie algebras* at §4, the `G₂` relations before equation (4), printed p. 14: the source gives the pentagon as minus one sum of five webs plus the other; it should be plus the five trees minus the five forests, as capping two adjacent legs shows; affects a stated result; corrected in print at Sikora–Westbury, Definition 7.1 (rule `S₇`).

## For the human reviewers

- Scope: 7.4's presentation and basis statement come from Snyder–Spencer, arXiv:2609.19329v1 (September 2026, no journal reference); its Proposition 3.2 is stated there without proof, by appeal to Sikora–Westbury. The README supplies its own route (README line 1270).
