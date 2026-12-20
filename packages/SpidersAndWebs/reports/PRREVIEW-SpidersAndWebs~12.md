# Review of SpidersAndWebs (pull request #6755 at d9acaeb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 116 changed lines since `7971f07`. The two added sections, 0.5 and 7.4, and the added reference entry were read in full against the rest of the README, the pinned Mathlib and Snyder–Spencer, Sikora–Westbury and Kuperberg; the finding of the previous review is repaired (0.5 now states only the descent criterion on `Pres`, cites the Base change bullet of 0.3 for the isomorphism and names the four Mathlib declarations), and no finding remains. There are one small correction and two format notes, none blocking, and one fact for the human reviewers (the source of 7.4 is an unpublished preprint).

## C01 — The descent criterion of 0.5 asks for a pivotal functor where any linear map on the one hom module suffices

A consumer whose comparison is not pivotal (an upward presentation of 0.3, or a functor that is only monoidal) would read the criterion as not applying. In the second paragraph of 0.5 (line 261) the hypothesis is "an `A`-linear pivotal functor into a `K`-linear pivotal category", but the argument given in the next paragraph uses only the `A`-linear map `H → Hom_D(F X, F Y)` on the one hom module: `Σ aᵢ dᵢ = 0` gives `Σ aᵢ F dᵢ = 0`, so every `aᵢ` vanishes in `K` and hence in `A`. Neither functoriality nor the pivotal structure enters. The statement would be at its natural generality as "an `A`-linear functor into a `K`-linear category" (7.4's functor is one), with the pivotal structure reserved for the compatibility paragraph that follows.

## N01 — The two file names for the independence lemmas are in the opposite order to the declarations

In the third paragraph of 0.5 (lines 267–269) `LinearIndependent.restrict_scalars` is listed first and `Mathlib/LinearAlgebra/LinearIndependent/Defs.lean` first; at the pin `restrict_scalars` is in `LinearIndependent/Basic.lean` and `LinearIndependent.of_comp` in `LinearIndependent/Defs.lean`. Swapping either pair makes them correspond.

## N02 — Two remnants of form in 7.4 and its reference entry

The source line of 7.4 (line 987) is a separate `Source:` paragraph where the neighbouring sections give locators in parentheses at the claim, and the reference entry (line 1296) says "v1 is what was read", which narrates the writing; "cited from v1; no journal version" says the same timelessly.

## Previous findings

- R01 (0.5 states again what 0.3 and Mathlib state) — repaired: 0.5 opens "The base-change isomorphism itself is §0.3 (**Base change**) … this section adds only the descent criterion", states the criterion for "a hom module `H` of `Pres_A(Σ, ρ)`", names `LinearIndependent.restrict_scalars`, `LinearIndependent.of_comp`, `Module.Basis.mk`, `Module.Basis.baseChange` with their files, and marks the compatibilities "As an addition to §0.3".
- C01 (undefined terms in 7.4) — repaired: "box space", "boundary flag", "cherry", "relative-boundary graph class" and "bending" are each defined in the first paragraph of 7.4, and `G₂(R, x)` is said to be "a `Pres_R(Σ, ρ)` of §0.3".
- N01 (Snyder–Spencer locator) — repaired: Definition 3.1, Proposition 3.2, Corollary 3.3 and §2.1 are named in 7.4 and in the references.
- N02 (mathematics outside code spans) — partly repaired: the relations are a code block and the formulas are in code spans; the separate `Source:` paragraph remains (N02 above).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.5 descent criterion | `A=ℤ, K=ℚ, H=ℤ⊕ℤ/2`; `A=ℤ → 𝔽₂` (not injective), `H=ℤ/2` | `ℤ⊕ℤ/2`: `Σaᵢdᵢ=(0,1)` gives `ΣaᵢF dᵢ=0` with some `aᵢ≠0`, so no spanning family has independent image. `ℤ→𝔽₂`: image `≠0`, yet `2·1=0` | true as stated; functoriality unused | C01 |
| 0.5 transport to `R` | `R = 𝔽₂` over `ℤ[x]`, not flat | `R ⊗ H` has basis by `Module.Basis.baseChange` (no flatness in its signature); 0.3 bullet identifies it with the hom of `Pres_R` | true | none |
| 0.5 compatibilities | base change functor of 0.1/0.3 | it is the functor induced by the universal property, pivotal, so commutes with `≫`, `⊗`, bending | true | none |
| 0.5 Check | `A=ℤ[x]`, `H=A·f ⊕ A/(x)·g` | `H⊗Frac A` rank 1; `H/xH = ℤf ⊕ ℤg` rank 2; `f` independent, `g ∉ A·f` | true, tests spanning | none |
| 7.4 circle, bigon, triangle | `x = q+q⁻¹` in 7.3's Check; `x=2` | `q⁵+q⁻⁵ = x⁵−5x³+5x`, `q⁴+q⁻⁴ = x⁴−4x²+2`: circle `x⁵+x⁴−5x³−4x²+6x+3` (=7 at 2); bigon `−(x³+x²−2x−2)`; triangle `x²−1` | agree with Snyder–Spencer Definition 3.1 and 7.3 | none |
| 7.4 square | cap flags 0,1 | left `b² = x⁶+2x⁵−3x⁴−8x³+8x+4`; right `−x·b + (x+1)(d+1)` = the same polynomial | consistent | none |
| 7.4 pentagon signs | cap flags 0,1 | left `b·t = −(x⁵+x⁴−3x³−3x²+2x+2)`; right `(2b+t) − (d+2)` = the same | `ΣTᵢ − ΣFᵢ` is the consistent sign | none |
| 7.4 basis sizes | `n = 0..5` | `1,0,1,1,4,10` = dimensions of `G₂`-invariants of `V₇^⊗n`; 5 trees + 5 forests at `n=5` | agree with Snyder–Spencer Theorem 1 | none |
| 7.4 injectivity of `ℤ[x] → ℚ(Q)` | degree `d` polynomial | top Laurent coefficient of `p(Q+Q⁻¹)` is the leading coefficient at `Q^d` | injective | none |

- Source locators checked against the text, 6: Snyder–Spencer §2.1 (`n`-box space, SnyderSpencer line 106; symmetric self-duality line 101; trivalent category, Definition 2.3 line 109), Definition 3.1 (line 191), Proposition 3.2 (line 223, stated after "Using confluence [SW07]", no proof), Corollary 3.3 (line 225); Sikora–Westbury Theorem 7.2 (arXiv:math/0609832v1 extraction line 992, invertibility of `q²−1+q⁻²` and `q+1+q⁻¹`).
- Library declarations opened at the pin, 4: `LinearIndependent.restrict_scalars` (`Mathlib/LinearAlgebra/LinearIndependent/Basic.lean`), `LinearIndependent.of_comp` (`Mathlib/LinearAlgebra/LinearIndependent/Defs.lean`), `Module.Basis.mk` (`Mathlib/LinearAlgebra/Basis/Basic.lean`), `Module.Basis.baseChange` (`Mathlib/LinearAlgebra/TensorProduct/Basis.lean`).
- Cross-roadmap citations in the changed sections: none (0.5 and 7.4 cite only §§0.1–0.3, 0.5, 7.1–7.3 of this roadmap and Mathlib), so there is no supplier-citation table. The consumer of the same pull request cites `SpidersAndWebs §7.4` and §0.5; both exist and state what is cited.
- Supplier addition: 0.5 ends Layer 0 and 7.4 ends Layer 7, each before the layer's Dependencies; no old line changed (116 insertions, 0 deletions); no record line, no gap wording. The one added list entry (references, lines 1293–1297) is true and names only the source 7.4 cites.
- Record: no layer or item of the README at the merge base is removed, renumbered or retitled.
- Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates at the pins with `sorry` the only warning (four theorems); no `set_option`.
- Dependency check: `depcheck: 53 roadmaps, 182 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7971f07ffd51 (CYCLE, UNRESOLVED and HELD block)`. Outside the pull request's two roadmap folders nothing changes.
- Pull request text: its sentences about this folder (0.5 as a descent criterion on `Pres` with the compatibilities of the 0.3 base change; 7.4 the polynomial one-colour basis; two roadmaps touched) agree with the head.

Downstream use: the one-colour basis theorem of 7.4 (the statement G2PolynomialRecognitionAndDeformations adopts), 5 clauses: presentation `G₂(R, x)` → §0.3 `Pres_R`; relations → 7.4, Snyder–Spencer Definition 3.1; spanning over `ℤ[x]` → 7.4 reductions; independence → §§7.1–7.3 and 0.5; transport to every `R` → §0.3 Base change and 0.5.

Overlap check: read QuantumTypeAWebs, TemperleyLieb, QuantumGroupsAtRootsOfUnity (main), and the open DeligneSkeinRecognitionAndDeformations and G2TensorCategoryReconstruction, which also cite Snyder–Spencer; nothing shared: none states the one-colour `G₂` presentation or the descent criterion, and no other open pull request changes this roadmap.

Source independence: changed passages only; 6 passages compared with 2 sources (Snyder–Spencer, Sikora–Westbury), none shared beyond the formulas of Definition 3.1 and standard names; largest share of the README's locators Elias, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 7.4 is the ring-level form of Kuperberg's `G₂` spider (1996) used by Snyder–Spencer (2026 preprint) for their recognition theorem and classification of pivotal deformations of quantum `G₂`, with Sikora–Westbury's confluence (2007) for the basis. Rests on the README's sources and the texts read.

Scope: mainstream mathematics — the additions (0.5, 7.4) are the one-colour `G₂` spider and its web basis: Kuperberg, Comm. Math. Phys. 180 (1996) and Internat. J. Math. 5 (1994); Sikora–Westbury, Algebr. Geom. Topol. 7 (2007). The arbitrary-ring form is Snyder–Spencer, arXiv:2609.19329v1, an unpublished preprint counted with these; venues read in its bibliography. Authors do not match the pull request's author.

## Not verifiable

- The diagrams of Snyder–Spencer Definition 3.1 are not in the text extraction: the coefficients were read there, and the assignment of trees and forests in the pentagon was settled by the capping computation in the table.
- Numbering in a published version of Snyder–Spencer: none exists; arXiv v1 was read.

## Source issues

- **Error** in Kuperberg, *Spiders for rank 2 Lie algebras* at §4, the `G₂` relations before equation (4), printed p. 14: the source gives the pentagon as minus one sum of five webs plus the other; it should be plus the five trees minus the five forests, as capping two adjacent legs shows; affects a stated result; corrected in print at Sikora–Westbury, Definition 7.1 (rule `S₇`).

## For the human reviewers

- Licence (unpublished source): 7.4's presentation and basis statement are cited to Snyder–Spencer, arXiv:2609.19329v1 (no journal reference); its Proposition 3.2 is stated there without proof, by appeal to Sikora–Westbury. The README supplies its own route (README line 987).
