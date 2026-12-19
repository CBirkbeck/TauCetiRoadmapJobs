# Review of TopologicalQuantumFieldTheories (pull request #7151 at e93596c)
**Verdict:** accepted

**Summary.** Accepted: this head repairs all six small corrections of the previous review (the collar and gluing declarations of the pinned Tau Ceti are now named, §2.2 cites the dualizable-module theorems, the three locators are right, the three unused hypotheses are gone, and the knot exterior in a manifold with boundary is justified), and the repairs introduce no new problem. The title and description agree with this head. Two format notes are carried over, neither blocking; nothing is left for a human to decide.

## N01 — No declaration of `Suggested.lean` is named in the README

Carried over unchanged: none of the 26 names (for example the finite-dimensionality statement of §2.2 or the separation statement of §11.1) occurs in the README, so a reader cannot tell which sections have a formal counterpart or in which generality. A line per stated section naming its declaration would do.

## N02 — §5.1 and the Mathlib contract still describe a design "proposed for Mathlib"

Carried over unchanged: "Follow the shape of the `FrobeniusAlgebra R A` design proposed for Mathlib … so that adopting it is a deletion plus an import" (§5.1, line 572, and the Mathlib contract, line 1401) dates the text and names a structure that is at no pin. Stating the shape wanted (a structure with a field `dual`) without the reference to a proposal would be timeless.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: the docstring now says "Tau Ceti has smooth collars (`TauCeti.nonempty_smoothCollar`) and the gluing of two manifolds along their whole boundaries … neither library has gluing along a union of boundary components, its independence of the collars or its associativity"; §1.3 and the contract name the declarations.
- C02 — repaired: the description says "the pinned libraries glue two manifolds only along their whole boundaries (`TauCeti.BoundaryPushout`) and have neither gluing along a union of boundary components nor its independence of the collars and associativity".
- C03 — repaired: §2.2 keeps as its target "that a monoidal functor carries exact pairings to exact pairings" and cites `ModuleCat.finite_projective_of_hasRightDual`, `…_of_hasLeftDual`, `ModuleCat.exactPairingDual` and Mathlib `CategoryTheory.rightDualIso`.
- C04 — repaired: §8.1 cites "Freed–Quinn, (2.11) with the measure (2.1)", §9.1 "(1.2) and (2.9)", §11.2 "proof of Corollary B.3"; the reference list carries the new numbers.
- C05 — repaired: `exists_relPartition_ne` has no injectivity hypotheses ("the maps `i`, `j` need not be injective") and `dwForm_self_pos` no `[Finite G]`; injectivity stays in `relPartition_eq_of_iso`, where it is needed.
- C06 — repaired: "a closed tubular neighbourhood of `J` taken in the boundaryless manifold `int N` … The exterior is a compact manifold with boundary `∂N ⊔ ∂N(J)`, since it is closed in `N` and `∂N(J)` is a closed two-sided hypersurface of `int N`".
- N01 — not repaired: see N01 above.
- N02 — not repaired: see N02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Lean `dwForm_self_pos` without `[Finite G]` | `hY` alone; infinite `Aut` | `hY` gives finitely many classes and `Nat.card (Aut α.out) > 0`, so the sum is finite with a term `f(α)²/|Aut| > 0`; infinite `Aut` (weight `0`) excluded by `hY` | true without `[Finite G]` | none |
| Lean `exists_relPartition_ne` without `hi`, `hj` | `θ` finite quotient detecting `j_*γ`; `a = β∘j` | over `A`: `a(γ) = θ(j_*γ) ≠ 1` but an extension gives `1`, fibre empty, mass `0`; over `B`: fibre nonempty, classes indexed inside `Aut a` (finite), automorphisms inside `Aut β`, mass `> 0` | true for arbitrary `i`, `j` | none |
| §2.2 route, as changed | pin | `finite_projective_of_hasRightDual : Module.Finite ∧ Module.Projective` over a commutative ring; `exactPairingDual : ExactPairing M (of R (Module.Dual R M))`; `rightDualIso p₁ p₂ : Y₁ ≅ Y₂` | route's three inputs exist and compose | none |
| §1.3 *Needs*, as changed | `M = P = ∅` | `∂W = N = ∂W'`, so whole boundaries are glued; `BoundaryPushout.isManifold` gives a boundaryless manifold, as `W ∪_N W'` then is | the stated special case is right | none |
| §8.1, §9.1 / Freed–Quinn | text | (2.1) mass `1/#Aut`; (2.9) closed path integral; (2.11) inner product; (2.12) path integral with boundary; (1.2) action | locators match | none |
| §11.4 exterior of `J ⊂ int N` | `N` a solid torus, `J` its core | exterior `T² × [0,1]`, boundary `∂N ⊔ ∂N(J)` = two tori, compact | matches the added sentence | none |

The rows for untouched statements stand as in the previous review, of `77c5e17`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | GeometricTopology §1.1 | yes | yes | smooth collars |
| §1.3 | GeometricTopology §1.3 | yes | yes | gluing along the boundary |
| §11.4 | GeometricTopology §1.5 | yes | yes, as now cited | closed tube for a compact core in a boundaryless manifold; complement only "when `M` is compact", which the text now says |
| §11.4 | GeometricTopology §§8.3, 9.2, 11.2 | yes | yes | headings read; content as in the previous review |
| §11.4 | GeometrizationAndItsConsequences §7.4 | yes, at its open head | yes | all compact 3-manifolds, Haken case separate |
| §11.4 | CharacteristicSubmanifoldsOfThreeManifolds §§3.1, 8.1, 8.2 | yes, at its open head | yes | headings read; content as in the previous review |

- Source locators checked against the text this round: 5, in one source (Freed–Quinn (1.2), (2.1), (2.9), (2.11), (2.12); `FreedQuinn` lines 173, 404, 493, 505, 512). "Proof of Corollary B.3" stands as the previous review read it.
- Library declarations opened at the pins: `TauCeti.nonempty_smoothCollar` (`TauCeti/Geometry/Manifold/Boundary/Collar/Existence.lean`), `TauCeti.BoundaryPushout` (`…/Boundary/Pushout.lean`), `TauCeti.BoundaryPushout.chartedSpace` and `.isManifold` (`…/Gluing/Boundary/Basic.lean`), `ModuleCat.finite_projective_of_hasRightDual`, `ModuleCat.finite_projective_of_hasLeftDual`, `ModuleCat.exactPairingDual` (`TauCeti/Algebra/Category/ModuleCat/FiniteProjective/Dualizable.lean`), Mathlib `CategoryTheory.rightDualIso` (`Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`), `TauCeti.groupoidMass`. All exist under the names and files the README gives.
- Cross-roadmap citations of the changed sections resolved: 10 sections in 3 roadmaps (table above).
- Dependency check: `depcheck: 49 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else.
- Pull request text: title and the three paragraphs of the description read against this head; the suppliers named (seven roadmaps, and Tau Ceti's collars, whole-boundary gluing and dualizable modules) are those of the supplier contracts; the "not statable" reason is that of the module docstring; no sentence contradicted.

Overlap check: read PositivityOfUniversalPairings, CharacteristicSubmanifoldsOfThreeManifolds and GeometricTopology as far as the changed passages bear on them; nothing shared (the change adds no object; the previous review's reading of the closest roadmaps stands).

Source independence: changed passages only — 3 passages compared with 1 source (§8.1 and §9.1 against Freed–Quinn at (2.1), (2.9), (2.11); the §11.4 paragraph has no source text), none shared beyond formulas; largest share Freed–Quinn, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 3, 8 and 11 carry the unitary Dijkgraaf–Witten machinery that Calegari, Freedman and Walker (2010) use for positivity of the 3-dimensional universal pairing and for their Theorem B.1; Layers 5–6 are the classifications of Abrams (1996) and Turaev–Turner (2006). Rests on the README and on CFW §3.2 and Appendices A–B, which I read.

Scope: mainstream mathematics — Atiyah, Publ. Math. IHÉS 68 (1988), Numdam header; Turaev–Turner, Algebr. Geom. Topol. 6 (2006), article header; Freed–Quinn, Comm. Math. Phys. 156 (1993), and Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010), by Crossref; author kim-em matches no cited author.

## Not verifiable

- Kock, *Frobenius Algebras and 2D TQFTs* (CUP 2004); Turaev, *Quantum invariants of knots and 3-manifolds*; Milnor, *Topology from the Differentiable Viewpoint*; Mednykh (1978): no open copy, as in the previous review; none is touched by this change.
- Myers (1993): settled as cited by locator alone.

## Source issues

- none

## For the human reviewers

- none
