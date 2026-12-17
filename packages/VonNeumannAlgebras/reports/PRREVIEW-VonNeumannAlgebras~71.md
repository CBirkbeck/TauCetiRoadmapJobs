# Review of VonNeumannAlgebras (pull request #6704 at 3d2c188)

**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines of `TauCetiRoadmap/VonNeumannAlgebras/README.md` changed since `e6904e6`, and of the pull request's title and description against this head. The change repairs three of the previous review's four small corrections: the hypothesis of V9.IntegrableDiscreteSeries is now the one the pinned formal-degree theorem uses, Layer 9 and the item name the Tau Ceti declarations that realise them, and the description now reports this folder's changes. Each name and each hypothesis was checked at the pin. There are no findings. One small correction and one format note are carried, both about text this change does not touch, neither blocking. The humans still have to decide about the two printed sources that could not be read.

## C01 — Untouched text: the holomorphic-discrete-series paragraph of Layer 9 (line 2534) does not name the pinned declarations that realise it

The paragraph plans unitarity, irreducibility, square integrability and the formal degree of the holomorphic discrete series. The pinned Tau Ceti has all four for SL(2, ℝ) and integer weight n ≥ 2: `TauCeti.isUnitary_holomorphicDiscreteSeriesContRepresentation`, `TauCeti.isTopologicallyIrreducible_holomorphicDiscreteSeriesContRepresentation`, `TauCeti.hasFormalDegree_holomorphicDiscreteSeriesContRepresentation` and `TauCeti.formalDegree_holomorphicDiscreteSeriesContRepresentation`. The `Suggested.lean` docstring cites the last; the README cites none, although the sentence before it now carries such a line. A line `*In Tau Ceti:*` naming them would complete the record; it can go in a separate pull request.

## N01 — In the route of V9.IntegrableDiscreteSeries, `*` stands for both convolution and the involution

In `e_π*=e_π` (line 2570), `ρ(f*)=ρ(f)*` (lines 2571 and 2588) and `e_π*f**f*e_π` (line 2575) the one symbol has two meanings. A superscript for the involution (`e_π^* = e_π`, `e_π * f^* * f * e_π`) would remove the ambiguity.

## Questions for the author

- Does Barnes state the range of `ρ(e_π)` for an arbitrary strongly continuous unitary representation, and for every unimodular locally compact group, at Lemma 1, p. 233, with Proposition 1 on pp. 230–231, as the locator says? No legal copy could be read.
- Does Goodman–de la Harpe–Jones §3.3 state Schur orthogonality and the formal degree without second countability? The sentence is true at that generality (the pinned theorem has no countability hypothesis), but the book could not be read.

## Previous findings

The previous review (of `e6904e6`) had no findings; its small corrections and format note are accounted for here.

- C01 — repaired: line 2557 now reads "a nonzero vector `w₀` such that `g↦⟪w₀,π(g)ξ⟫` is in `L²(G)` for every vector ξ", the hypothesis `hsq` of `ContRepresentation.IsTopologicallyIrreducible.exists_hasFormalDegree` (the two moduli agree, `|⟪w₀,π(g)ξ⟫|=|⟪π(g)ξ,w₀⟫|`).
- C02 — repaired: lines 2522–2525 carry `*In Tau Ceti:*` with five declarations; the route (line 2572), the *Needs:* line (line 2588) and the Tau Ceti contract (line 5366) cite `ContRepresentation.adjoint_integratedOperatorL1`.
- C03 — not repaired (untouched text, offered for a separate pull request): the paragraph at line 2534 still names no declaration. Carried as C01.
- C04 — repaired: the description's bullet now states the widened Layer 9 sentence, the docstring entry and RowTowerAndRallisIdentities §5.2a, and its closing paragraph states how this folder differs from #3027.
- N01 — not repaired: `e_π*f**f*e_π` stands at line 2575. Carried as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| V9 hypothesis: `w₀≠0`, `⟪w₀,π(·)ξ⟫∈L²` for all ξ | S¹, π=zⁿ; ℝ, a character; S₃ 2-dim, counting measure | S¹: `∫|ξ|²=|ξ|²<∞`, `d=1`; ℝ: `∫|ξ|²=∞` unless ξ=0, no `w₀`, vacuous; S₃: finite sums, `d=2/6=1/3` | holds; equals pinned `hsq` | none |
| V9: `e_π*e_π=e_π` with pinned normalisation `∫|⟪π(g)v,w⟫|²=‖v‖²‖w‖²/d` | unit w, general π; S₃ | `(e*e)(1)=∫|e|²=d²·(1/d)=d=e(1)`; S₃: `1/3=1/3` | holds | none |
| Route: `ρ(f*)=ρ(f)*` via `adjoint_integratedOperatorL1` | ℤ/2 written additively; S₃ counting measure; ax+b group | ℤ/2: `(f(0)I+f(1)U)*=conj f(0)I+conj f(1)U=ρ(f*)`; S₃: `Σconj f(g)ρ(g⁻¹)=Σconj f(g⁻¹)ρ(g)`; ax+b: modular factor appears, hypothesis fails | holds for inversion-invariant μ, as the contract says | none |
| Pinned adjoint law, statement | opened at the pin | `[AddGroup G]`, `π` on `Multiplicative G`, `[μ.IsNegInvariant]`, weight `star (f∘neg)`; no commutativity | agrees with "written additively", "inversion-invariant" | none |
| `*In Tau Ceti:*` line of Layer 9 | five names at the pin | `exists_hasFormalDegree` (no countability hypothesis), `formalDegree`, `matrixCoeffLp : V →ₗ Lp 2`, `normalizedMatrixCoeffLp : V →ₗᵢ Lp 2`, `integral_conj_inner_mul_inner` | all exist; isometry is the stated one | none |

The rows for untouched statements stand as in the previous review, of `e6904e6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.2 | yes, on `main`, "7.2 Convolution and approximate identities" | yes: convolution and the isometric involution on `L¹(G)` | folder identical on `main` and at this head |
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.3 A7.IntegratedRepresentations | yes, on `main`, "7.3 Integrated representations" | yes: integrated operator, multiplicativity, intertwiner compatibility | the adjoint law is now taken from Tau Ceti |

- The change since `e6904e6`: 19 lines, README only (14 insertions, 5 deletions); no heading, item, layer or Lean declaration added, removed or retitled; `Suggested.lean` unchanged.
- Library declarations opened at the pin: 6 (`exists_hasFormalDegree` in `TauCeti/RepresentationTheory/Continuous/Unitary/SquareIntegrable.lean`; `formalDegree` in `…/Unitary/FormalDegree.lean`; `matrixCoeffLp`, `normalizedMatrixCoeffLp`, `integral_conj_inner_mul_inner` in `…/Unitary/Schur/Orthogonality.lean`; `adjoint_integratedOperatorL1` in `…/Integrated/Basic.lean`).
- Cross-roadmap citations resolved: 2 (the table), on `main`; RowTowerAndRallisIdentities §5.2a read on `main` and at #3027's head, where it is a corollary of V9.IntegrableDiscreteSeries.
- Source locators checked against the text: 0; the change adds no locator, and the seeded sample (1.3, 11.1–11.17, 13.1) lies outside the changed passages.
- Title and description read against the head: 19 sections in twelve roadmaps (5+3+2+9) and thirteen roadmaps differing from #3027 recounted; the two sentences on this folder agree with the head and with #3027's head (which still has "a nonzero square-integrable matrix coefficient"). No correction.
- Dependency check: `depcheck: 39 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the one note (bare `import Mathlib`) is never a finding. Elaboration of `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean`: 33 `declaration uses sorry` warnings and nothing else.
- Changes outside the folder: none beyond the folders the pull request declares as its own. #3027 conflicts with this head in this README; the description states that this part merges first and #3027 then takes `main`.

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras, FactorRigidity; nothing shared with the changed passages. The projector of an integrable discrete series is also in RowTowerAndRallisIdentities §5.2a (second-countable case) on `main`; owner VonNeumannAlgebras, with RowTower citing it at #3027's head, as the description says.

Source independence: changed passages only; 5 changed passages (the `*In Tau Ceti:*` line, the hypothesis clause, the route sentence, the *Needs:* clause, the contract clause) compared with 0 source texts, since they cite library declarations and their sources (Barnes 1980; Goodman–de la Harpe–Jones §3.3) could not be read legally; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 13 states the classification of injective factors (Connes; Haagerup 1987, 2016). The added projector (Barnes 1980), built on Layer 9's formal degrees (Goodman–de la Harpe–Jones 1989), is the general theorem whose second-countable case RowTowerAndRallisIdentities §5.2a uses. Rests on the README's Summary and References and on RowTowerAndRallisIdentities §5.2a.

Scope: mainstream mathematics — the pull request adds one item to a roadmap on `main`, Barnes's theorem, Proc. Edinburgh Math. Soc. 23 (1980), 229–238 (venue, volume and pages verified in the Crossref record of its DOI); operator algebras; no cited author is the pull request's author; the pinned Tau Ceti already has the formal degree it uses.

## Not verifiable

- Barnes 1980, Lemma 1 (p. 233) and Proposition 1 (pp. 230–231), cited in V9.IntegrableDiscreteSeries: no legal copy; the statement was checked by computation only.
- Goodman–de la Harpe–Jones, §3.3, pp. 142–148: no legal copy among the texts the project holds; its hypotheses on G were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Barnes 1980 (Proc. Edinburgh Math. Soc. 23, 229–238, DOI 10.1017/S0013091500003114), the only source of V9.IntegrableDiscreteSeries (README lines 2555–2567), has no legal copy; its locators and the item's wording were not compared with it.
- Not tested: Goodman–de la Harpe–Jones §3.3, cited at README line 2521 for the Layer 9 sentence widened to groups that are not second-countable, could not be read; the pinned Tau Ceti proves the sentence at that generality.
