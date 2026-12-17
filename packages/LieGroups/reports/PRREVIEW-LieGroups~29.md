# Review of LieGroups (pull request #6810 at d1860fd)
Folder: `TauCetiRoadmap/RepresentationTheory/LieGroups/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 41 changed lines since `bca30b5`. The two new sections, §7.13 (the compact two-eigenvalue theorem) and §7.14 (closed subdirect products), were checked statement by statement against Freedman–Larsen–Wang's text, the cited supplier sections and the pinned Mathlib; every mathematical sentence in them is true, but changes are needed for three findings (P2): §7.13 states its classification on the Spin groups and their spin representations, which belong to a roadmap that consumes this one, and on a highest-weight classification its *Needs:* line does not cite; it plans again the finite subgroups of `SO(3)`, which SatoTateGroups §6.2 states on `main`; and four lemmas of the two sections are named only by their use in the consuming roadmap, with no statement. There are three small corrections and two format notes; one question of scope is left to the human reviewers.

## R01 (P2) — §7.13 states its classification on groups and representations that none of its cited sections provides

The conclusion of §7.13 (lines 1752–1755) reads "fundamental exterior powers of SU(l+1), spin of Spin(2l+1), standard Sp(2l), and vector/half-spin of Spin(2l)". An implementer of this section needs the compact groups `Spin(n)`, their spin and half-spin representations with highest weights, and the correspondence between irreducible representations of a simply connected compact group and dominant weights. The *Needs:* line gives §2.2, §5A.1, §6.5, §7.4, CompactGroups §§2.1–2.3 and LieHighestWeight §6.2. None of these has them: the word "Spin" occurs in this README only in the two new lines; LieHighestWeight §6.2 is the rational Weyl identity and the evaluation of a finite character on the torus, not the theorem of the highest weight or the fundamental weights; and the Spin groups and their representations are SpinRepresentations Layers 2, 4 and 5 (§5.2 identifies the spin and half-spin modules with `L(ω_l)`, `L(ω_{l−1})`), a roadmap that takes LieGroups Layers 0–5 and 9 as supplier, so it cannot be cited from here without the two roadmaps citing each other.

The smallest change is to state the conclusion as the source does in Theorem 1.5, intrinsically: the complexified Lie algebra of the derived group is simple of type `A_l`, `B_l`, `C_l` or `D_l` and `V` has highest weight `ϖ_i` (all `i` for `A_l`, `l ≥ 1`; `i = l` for `B_l`, `l ≥ 2`; `i = 1` for `C_l`, `l ≥ 3`; `i ∈ {1, l−1, l}` for `D_l`, `l ≥ 4`), in the numbering of RootSystems; and to cite on the *Needs:* line §7.11 (the compact highest-weight comparison) and the LieHighestWeight sections that own `L(λ)` and its weights (its Layer 3, with §6.2 for the torus eigenvalues). The names "exterior power", "spin", "half-spin" then stay a remark, and their identification stays with ClassicalGroups and SpinRepresentations §5.2, cited by the consuming roadmap.

## R02 (P2) — The classification of the finite subgroups of `SO(3)` that §7.13 asks for is already SatoTateGroups §6.2 on `main`

§7.13 (lines 1757–1760) says "Supply the finite closed subgroup classification of PU(2)≃SO(3) into cyclic, dihedral, tetrahedral, octahedral and icosahedral groups". SatoTateGroups §6.2 "Finite subgroups of `SO(3)` and of `SU(2)`" (line 1164 of its README on `main`) states exactly this, up to conjugacy, with `C_n`, `D_n`, `A_4`, `S_4`, `A_5`, by the orbit count of poles (which gives the rotation orders and axes), and needs only Mathlib; McKaySkewGroup Layer 0 owns the binary lifts. Two roadmaps would own one theorem. The two-eigenvalue theorem does not use it (the section itself says a finite image is outside the theorem). Remove the sentence from §7.13 and its last sentence about the "small-dimensional infinite-image supplier", and let the section that uses the classification (TopologicalQuantumComputationAndBraidUniversality §1.1, in this pull request) cite SatoTateGroups §6.2; SatoTateGroups takes LieGroups Layers 0 and 2, so the citation belongs in the consumer and not here.

## R03 (P2) — Four lemmas of §§7.13–7.14 have no statement: they are named by their use in another roadmap

§7.13 (lines 1755–1757): "For dimensions 5 and 8 supply the explicit candidate and eigenvalue-multiplicity exclusions used by the fifth-root Jones representations". §7.14 (lines 1776–1777): "Build the finite-product and finite-index connected-closure lemmas used for determinant-normalized instruction sets". Neither "fifth-root Jones representations" nor "determinant-normalized instruction sets" is defined in this README, and the roadmap that uses them is not on `main`, so a reader of LieGroups cannot tell what is to be proved, with which hypotheses.

The statements that the classification and Goursat's lemma give, each of which I checked, would do:

- Dimension 5: the only pairs of the classification are `(A₄, ϖ₁)` and `(A₄, ϖ₄)` (`C(l+1, i) = 5` forces `l = 4`, `i ∈ {1, 4}`; `2^l`, `2l` and `2^{l−1}` are never 5).
- Dimension 8: the pairs are `(A₇, ϖ₁)`, `(A₇, ϖ₇)`, `(B₃, ϖ₃)`, `(C₄, ϖ₁)` and `(D₄, ϖ₁)`, `(D₄, ϖ₃)`, `(D₄, ϖ₄)`; in the last five the weights are stable under negation, so a two-eigenvalue element has eigenvalues `a`, `a⁻¹` with multiplicities `(4, 4)`; an element with multiplicities `(3, 5)` therefore forces type `A₇`.
- Finite products: a closed subgroup of `G₁ × ⋯ × G_k`, with each `G_i` connected, compact, with simple Lie algebra, the Lie algebras pairwise non-isomorphic, and every projection onto, is the whole product.
- Finite index: if `Γ ≤ H` has finite index in a subgroup `H` of a compact Lie group, the closure of `Γ` has finite index in the closure of `H`, hence contains its identity component.

## C01 — "FLW's Theorem 1.1" cites a work the README does not list

The abbreviation FLW (line 1755) is not introduced in this README and its References have no entry for it, so the one locator of §7.13 leads nowhere. The text meant is M. Freedman, M. Larsen, Z. Wang, *The two-eigenvalue problem and density of Jones representation of braid groups*, arXiv math/0103200 (v1). In that version Theorem 1.1 is the classification, Theorem 1.4 the simplicity of the derived group and `G = G⁰Z(G)`, Lemma 1.2 the cyclic-block eigenvalue lemma, Lemma 1.3 the stable-torus reduction and Theorem 1.5 the simply connected case; adding the entry and these numbers at the claims they support would make the section checkable. (The statement of §7.13 agrees with them, including the hypothesis that `G/Z(G)` has positive dimension.)

## C02 — The first sentence of §7.14 is Mathlib's `Subgroup.goursat_surjective` with a topology added

At the pin, `Subgroup.goursat_surjective` (`Mathlib/GroupTheory/Goursat.lean`) gives, for a subgroup of `G × H` with both projections onto, the normal subgroups `Subgroup.goursatFst`, `Subgroup.goursatSnd` and the isomorphism of quotients whose graph is the image. The *Needs:* line says only "Mathlib Subgroup, QuotientGroup". Naming the declaration, and saying that what §7.14 adds is that the two kernels are closed and the isomorphism a homeomorphism when `K` is closed and the groups are compact Hausdorff, would stop an implementer from building the algebraic lemma again.

## C03 — The lists of the README do not record the two new sections

The supplier contracts list CompactGroups §§0.1, 0.2, 1.2, 5.2, 6.2 and E.1–E.4 and LieHighestWeight §7.1 only, while §7.13 now uses CompactGroups §§2.1–2.3 and LieHighestWeight §6.2 (and, after R01, more); the Dependencies paragraph of Layer 7 and the Downstream consumers paragraph do not mention them or the roadmap that uses §§7.13–7.14. A sentence in each would keep the lists true.

## N01 — The two sections stand after Layer 7's closing Examples and Dependencies

§§7.13 and 7.14 follow the layer's `### Dependencies`, so the layer's closing subsections now sit in its middle. They would read better directly after §7.12's Checks.

## N02 — The new sections are not in the README's style

Elsewhere in this README mathematics is in code spans (`G`, `Z(G)`, `SU(5) × SU(8)`), statements say "Prove that …" with hypotheses, and negative instances are Checks. In §§7.13–7.14 the symbols are bare, and the controls (the diagonal in `G × G`, a positive-dimensional centre over a finite quotient) stand in the running text; they would serve as **Checks**, for instance the binary icosahedral group times the scalar circle in `U(2)`, where `G` has positive dimension, `G/Z(G) ≅ A₅` is finite and the derived group of `G⁰` is trivial. The *Needs:* line of §7.13 would also list §5.1 (the universal cover) and §§6.1, 6.3 (maximal tori and their conjugates), which its route uses.

## Previous findings

The previous review of this folder read another pull request (at `3c6d6ec`) and raised no finding and no small correction. Its two format notes concern §§5.6, 6.10 and the Dependencies paragraphs of Layers 5 and 6, text this change neither touches nor affects.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §7.13 hypotheses and reduction (irreducible on `G₁`, derived group simple, `G = G⁰Z(G)`) | flw-two-eigenvalue lines 147, 203; `G = U(2)`, `g = diag(a, b)`; `G = N(T) ⊂ SU(2)` | Source: same hypotheses. `U(2)`: `G₁ = SU(2)`, `ϖ₁`. `N(T)`: classes in `T` do not generate; `wT` has eigenvalues `±i`, ratio −1 | holds |
| §7.13 list of pairs | low ranks: `Sp(2)`, `Sp(4)`, `Spin(3)`, `Spin(4)`, `Spin(6)`; non-members `(B_l, ϖ₁)`, `G₂` 7-dim | `Sp(2) = SU(2)`, `Sp(4) = Spin(5)`, `Spin(6) = SU(4)`; `Spin(4)` not simple. Weights `±e_i, 0` force ratio −1 | holds; rank bounds only remove repeats |
| §7.13 "positive dimension of `G` is not sufficient" | `G = 2I · U(1) ⊂ U(2)`, `g` of eigenvalues `z e^{±2πi/5}` | `dim G = 1`, `G/Z(G) ≅ A₅`, derived group of `G⁰` trivial, `V` (dimension 2) not irreducible on it | holds |
| §7.13 dimensions 5 and 8 (R03) | `C(l+1, i)`, `2^l`, `2l`, `2^{l−1}` equal to 5 or 8 | 5: `(A₄, ϖ₁/ϖ₄)` only. 8: `A₇`, `B₃`, `C₄`, `D₄`; the self-dual ones give multiplicities `(4, 4)` | statement missing; values supplied in R03 |
| §7.13 finite subgroups of `SO(3)` (R02) | SatoTateGroups §6.2 on `main` | `C_n`, `D_n`, `A_4`, `S_4`, `A_5` up to conjugacy, *Needs:* Mathlib | true; duplicate |
| §7.14 Goursat with topology | `K` closed in compact Hausdorff `G₁ × G₂`; `Subgroup.goursat_surjective` at the pin | `N₁ = {g : (g, 1) ∈ K}` closed; continuous bijection of compact Hausdorff quotients is a homeomorphism | holds |
| §7.14 full product | `SU(5) × SU(8)`; `SU(2) × SO(3)`; `U(1) × U(1)`; `G × G` | `dim PSU(5) = 24 ≠ 63 = dim PSU(8)`, so `N_i = G_i`; graph of `SU(2) → SO(3)` and the diagonals are proper | holds, both readings of "simple adjoint quotients" |
| §7.14 finite-index and finite-product lemmas (R03) | `Γ ≤ H` of finite index; `k` factors | closure of `H` is finitely many cosets of the closure of `Γ`, which is open; ideals of a product are sub-products | statement missing; true as supplied in R03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.13 | CompactGroups §§2.1–2.3 | yes (lines 210, 223, 241 of its README) | yes: invariant complements, complete reducibility, Schur's lemma, as the isotypic and tensor-factor steps need | not in the supplier contracts (C03) |
| §7.13 | LieHighestWeight §6.2 | yes (line 908 of its README) | partly: the torus evaluation of a finite character with weight multiplicities; not the highest-weight classification, the fundamental weights or the Spin modules | R01 |

- Source locators checked against the text: 1 cited (Theorem 1.1) and 4 uncited that the section restates (Lemmas 1.2, 1.3, Theorems 1.4, 1.5), all in flw-two-eigenvalue (arXiv math/0103200v1, lines 147–297).
- Library declarations opened: `Subgroup.goursat_surjective`, `Subgroup.goursat` (`Mathlib/GroupTheory/Goursat.lean`); Tau Ceti `GroupTheory/NormalSubgroup/SimpleQuotient.lean` (the simple-quotient case for abstract groups, not the compact one).
- Cross-roadmap citations resolved: 2 (table above); owners read for R01 and R02: SpinRepresentations Layers 2–5, SatoTateGroups §6.2, McKaySkewGroup Layer 0, all identical on `main` and at this head.
- Record: 11 layers at the merge base, none removed or retitled; 2 headings added, no line removed, no Lean declaration changed.
- Description against the head: its one sentence on this folder ("receives 7.13 … and 7.14 …") holds; nothing changes outside the pull request's own three folders.
- Automatic checks: all passed. Dependency check: `depcheck: 41 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, 26 warnings, each `declaration uses sorry`; no `set_option`.
- Seeded sample: none of its fifteen targets lies in or is cited by the changed text.

Overlap check: read LieGroupsPartII, RealSemisimpleLieGroups and CompactGroupsPartII (main); nothing shared with them. By object: finite subgroups of `SO(3)` are SatoTateGroups §6.2's (R02); the Spin groups and spin modules are SpinRepresentations' (R01); the two-eigenvalue theorem and the compact subdirect-product theorem are stated nowhere else on `main` or at an open head.

Source independence: changed passages only: 2 passages compared with 1 source (flw-two-eigenvalue), none shared; the list of four families is in the README's own words. No layer added, removed or reordered, so contents not compared.

Research link: §7.13 is the two-eigenvalue theorem of Freedman–Larsen–Wang (2001, arXiv math/0103200), which they use, with Goursat's lemma (§7.14), to prove density of the Jones representations and universality of the `SU(2)` level-3 modular functor. Rests on the source read and on the description of this pull request.

## Not verifiable

- The published version of the Freedman–Larsen–Wang paper was not read; the numbers above are those of arXiv v1.
- The other two folders of the pull request and the description's sentences about them were not checked; each has its own review.

## Source issues

- none

## For the human reviewers

- Scope: §7.13 is the main theorem of one article (Freedman–Larsen–Wang, arXiv math/0103200, Theorem 1.1) and is used by one roadmap, added in the same pull request; whether it belongs in LieGroups Layer 7 or in that roadmap is yours to decide.
