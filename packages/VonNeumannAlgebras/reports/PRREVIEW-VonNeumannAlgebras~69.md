# Review of VonNeumannAlgebras (pull request #6704 at e6904e6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `2eed295`. The folder is identical to the one the previous review read, so the same passages were checked again at this head: the new item V9.IntegrableDiscreteSeries (statement and route recomputed on the circle, on S₃, on the trivial group and on the holomorphic discrete series of SL₂(ℝ)), the widened Layer 9 sentence on Schur orthogonality, the BanachAlgebras citations, and the Layer 9 entry of the `Suggested.lean` docstring against the pinned Tau Ceti. There are no findings. The verdict is accepted, with four small corrections and one format note, none blocking; all five are carried from the previous review, whose text this head does not change. The humans have one thing to decide: the two printed sources of the change (Barnes 1980; Goodman–de la Harpe–Jones §3.3) have no legal copy, so they were not compared with the text.

## C01 — The new item assumes one nonzero square-integrable coefficient, but the pinned formal-degree theorem assumes a vector all of whose coefficients are square integrable, and nothing states that the two agree

Someone implementing V9.IntegrableDiscreteSeries would write its hypothesis as stated ("π … with a nonzero square-integrable matrix coefficient", line 2553) and then take `d_π` from `ContRepresentation.IsTopologicallyIrreducible.exists_hasFormalDegree` (`TauCeti/RepresentationTheory/Continuous/Unitary/SquareIntegrable.lean`). That theorem's hypothesis `hsq` asks for one nonzero vector `w₀` with `∫ |⟪π(g)v, w₀⟫|² dμ < ∞` for **every** `v`; the companion `squareIntegrableVectors_eq_top` in the same file also starts from such a vector, not from a single coefficient. The item's hypothesis does not give this directly, and Layer 9's sentence at line 2517 ("square-integrable irreducible unitary representations") does not define the term.

For unimodular G the two readings agree, so no stated result changes. Fix the second vector η of the given coefficient. The map `ξ ↦ ⟪η, π(·)ξ⟫`, defined on the vectors where this coefficient is in `L²`, is a closed operator with dense, π-invariant domain; it intertwines π with right translation, which is unitary because G is unimodular; its modulus commutes with π, so by irreducibility it is a scalar and the domain is the whole space. That argument is stated neither in Layer 9 nor in the item.

The smallest repair is to choose one reading: either state the hypothesis in the form the pinned theorem uses ("some unit vector `w₀` has `⟪w₀, π(·)ξ⟫ ∈ L²(G)` for every ξ"), or add to Layer 9's sentence that for unimodular G one nonzero square-integrable coefficient makes every coefficient square integrable, and cite that in the item's *Needs:* line.

## C02 — The changed text plans, as work still to do, two results the pinned Tau Ceti already proves at the stated generality

Line 2518 now says that G "need not be second-countable" in the sentence on coefficient maps, Schur orthogonality, formal degree and the isometric normalized coefficient map. The only source for that sentence is Goodman–de la Harpe–Jones §3.3, which could not be read. The pinned library proves the sentence at exactly that generality:
- `ContRepresentation.IsTopologicallyIrreducible.exists_hasFormalDegree` assumes a strongly continuous irreducible unitary representation and a left- and inversion-invariant measure that is positive on open sets, with no countability hypothesis;
- `ContRepresentation.formalDegree` is in `…/Unitary/FormalDegree.lean`;
- `ContRepresentation.HasFormalDegree.matrixCoeffLp`, `ContRepresentation.HasFormalDegree.normalizedMatrixCoeffLp` (an isometry `V →ₗᵢ Lp 𝕜 2 μ`) and `ContRepresentation.HasFormalDegree.integral_conj_inner_mul_inner` are in `…/Unitary/Schur/Orthogonality.lean`.

The `Suggested.lean` docstring names two of these declarations; the README names none of them. Likewise, the route asks to "prove `ρ(f*)=ρ(f)*` from the definition of the integrated operator" (line 2566), which is `ContRepresentation.adjoint_integratedOperatorL1` (`TauCeti/RepresentationTheory/Continuous/Integrated/Basic.lean`), proved there for a unitary representation of a group written additively.

Would you add a line `*In Tau Ceti:*` naming the first four declarations after the sentence that ends at line 2521? It records that item and gives a reader checkable evidence for the new clause. The route and the item's *Needs:* line could then cite `ContRepresentation.adjoint_integratedOperatorL1` for the adjoint law.

## C03 — Untouched text: README Layer 9, the holomorphic-discrete-series paragraph (line 2530), does not name the pinned declarations that realise it

The paragraph plans unitarity, irreducibility, square integrability and the formal degree of the holomorphic discrete series. The pinned Tau Ceti has all four for SL(2, ℝ) and integer weight n ≥ 2: `TauCeti.isUnitary_holomorphicDiscreteSeriesContRepresentation`, `TauCeti.isTopologicallyIrreducible_holomorphicDiscreteSeriesContRepresentation`, `TauCeti.hasFormalDegree_holomorphicDiscreteSeriesContRepresentation` and `TauCeti.formalDegree_holomorphicDiscreteSeriesContRepresentation`. The changed docstring cites the last of them; the README cites none. A line `*In Tau Ceti:*` naming them would complete the record. This is for a separate pull request.

## C04 — The description's account of this folder leaves out three changes a reader needs to know

The VonNeumannAlgebras bullet names only the new item, and "It also updates two `Suggested.lean` docstrings" names only one of the two later on (DeformationAndDerivedPatchingAlgebra's). Three things are left out:
1. The existing Layer 9 sentence on Schur orthogonality and formal degree is widened to groups that are not second-countable.
2. The second docstring changed is VonNeumannAlgebras', in its Layer 9 entry, which now names the formal-degree declarations of the pinned Tau Ceti.
3. RowTowerAndRallisIdentities §5.2a on `main` states the second-countable case of V9.IntegrableDiscreteSeries without citing it. #3027 makes it a corollary of the new item, so until #3027 merges both roadmaps state it. The description reports the parallel cases for five other family roadmaps, and not this one.

Text that would be right, appended to that bullet: "Layer 9's sentence on coefficient maps, Schur orthogonality and formal degree now allows groups that are not second-countable, and the Layer 9 entry of its `Suggested.lean` docstring now names the formal-degree declarations of the pinned Tau Ceti. RowTowerAndRallisIdentities §5.2a states on `main` the case of a second-countable group; #3027 makes it a corollary of V9.IntegrableDiscreteSeries."

## N01 — In the route of V9.IntegrableDiscreteSeries, `*` stands for both convolution and the involution

In `e_π*=e_π` (line 2565), `ρ(f*)=ρ(f)*` (line 2566) and `e_π*f**f*e_π` (line 2569) the one symbol has two meanings. A superscript for the involution (`e_π^* = e_π`, `e_π * f^* * f * e_π`) would remove the ambiguity.

## Questions for the author

- Does Barnes state the range of `ρ(e_π)` for an arbitrary strongly continuous unitary representation, and for every unimodular locally compact group, at Lemma 1, p. 233, with Proposition 1 on pp. 230–231, as the locator says? No legal copy could be read: the DOI resolves only to the publisher's landing page.
- Does Goodman–de la Harpe–Jones §3.3 state Schur orthogonality and the formal degree without second countability, as the sentence at line 2518 now does under that locator? The statement is true at that generality (C02), but the book could not be read.

## Previous review

- The previous review (of this pull request at 8118a5d) had no findings. The folder has not changed since that head.
- Its C01 (two readings of square integrability): **not repaired**; line 2553 still reads "with a nonzero square-integrable matrix coefficient". Carried as C01.
- Its C02 (results the pinned Tau Ceti proves are planned without naming it): **not repaired**; line 2566 still reads "prove `ρ(f*)=ρ(f)*` from the definition of the integrated operator". Carried as C02.
- Its C03 (untouched text): carried as C03.
- Its C04 (description): **not repaired**; the bullet still reads "VonNeumannAlgebras V9.IntegrableDiscreteSeries: Barnes's projectors of integrable discrete series." and nothing more on this folder. Carried as C04.
- Its N01: **not repaired**; carried as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| V9: `π(e_π)` and sign of `e_π=d_π·conj⟪w,π(g)w⟫` | general π via Schur; G=S¹, π=zⁿ, ρ=zᵐ | `⟪u,π(e)v⟫=d·(1/d)⟪u,w⟫⟪w,v⟫`; S¹: `ρ(e)=∫z^(m−n)=δ_(mn)`, without conj `δ_(m,−n)` | holds | none |
| V9: `e_π*e_π=e_π`, `e_π(g⁻¹)=conj e_π(g)` | S₃, counting measure, 2-dim π | `d=1/3`; `(e*e)(1)=Σ|e|²=d²·d⁻¹=1/3=e(1)`; `e(g⁻¹)=d⟪w,π(g)w⟫` | holds | none |
| V9: range of `ρ(e_π)` | S₃, ρ regular on ℓ²(S₃) | `tr ρ(e)=6·e(1)=2` = multiplicity 2 = dim `{Tw}` | holds | none |
| V9: trivial group | Haar mass m, π trivial | `d=1/m`, `e=1/m`, `ρ(e)=m·(1/m)·I=I`; `{Tw}=H` | holds | none |
| V9 route: `‖ρ(f)x‖²=‖π(f)w‖²‖x‖²` | `h=f^* * f` in `e*h*e=⟪w,π(h)w⟫e`; S¹, x=(1,0) in zⁿ⊕zᵐ | `⟪w,π(f)*π(f)w⟫=‖π(f)w‖²`; S¹: both sides `|∫f zⁿ|²` | holds | N01 |
| V9 remark: weight 2 of SL₂(ℝ) | `|coeff|=(cosh t)^(−n)`, Haar ∝ `sinh 2t dt` | n=2: L¹ `∫2 tanh t=∞`; L² `∫2 sinh t/cosh³t=1`; n=3: L¹ `=2` | holds | none |
| V9 zero cases | G=ℝ; ρ=0 | `|e^(iξx)|²=1∉L¹`: no π, vacuous; ρ=0: `ρ(e)=0=Hom` | holds | none |
| Line 2518: no second countability | (S¹)^I, I uncountable, χ a character | `∫|χ|²=1`, `d_χ=1`; pinned theorem has no countability hypothesis | holds | C02 |
| C01: two readings of square integrable | S¹; ℝ | S¹: one coefficient L² and all are; ℝ: none under either; agree for unimodular G | provably agree | C01 |
| Docstring, Layer 9 entry | names at the pin | `formalDegree` FormalDegree.lean; `exists_hasFormalDegree` SquareIntegrable.lean; discrete-series theorem DiscreteSeries/FormalDegree.lean, `2 ≤ n` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.2 | yes, on `main`, "7.2 Convolution and approximate identities" | yes: complex `L¹(G,μ)`, `(f*h)(x)=∫f(y)h(y⁻¹x)dμ(y)`, isometric involution with modular factor (1 when unimodular), no second countability | folder unchanged on `main` since the merge base |
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.3 A7.IntegratedRepresentations | yes, on `main`, "7.3 Integrated representations" | yes: integrated operator of a uniformly bounded strongly continuous representation, multiplicativity for convolution, reverse construction, "inverse laws and intertwiner compatibility" | `ρ(f*)=ρ(f)*` is in Tau Ceti (C02) |
| Layer 9 Dependencies | BanachAlgebras §§7.2–7.3 | yes | yes | as above |
| supplier contracts (BanachAlgebras sentence) | BanachAlgebras A7.IntegratedRepresentations | yes | yes | as above |

Downstream use: V9.IntegrableDiscreteSeries, 7 clauses: unimodular group with Haar measure → Mathlib `IsHaarMeasure`, `IsInvInvariant`; irreducible unitary π → Tau Ceti `ContRepresentation.IsTopologicallyIrreducible`, `IsUnitary`; `d_π` → `ContRepresentation.formalDegree` (hypothesis form: C01); convolution and involution on `L¹` → BanachAlgebras §7.2; `ρ(f)` → BanachAlgebras §7.3; `ρ(f*)=ρ(f)*` → `ContRepresentation.adjoint_integratedOperatorL1`; orthogonal projection → Mathlib `Submodule.starProjection`.

- The change: 55 lines; no heading, labelled item, layer or Lean declaration removed, added or retitled; 14 layers at the merge base and at the head. The folder is identical at 8118a5d (the head last reviewed), at this head and at #3027's head; `main` has not changed this folder or BanachAlgebras since the merge base.
- Library declarations opened at the pin: 9 (`exists_hasFormalDegree`, `squareIntegrableVectors_eq_top`, `formalDegree`, `matrixCoeffLp`, `normalizedMatrixCoeffLp`, `integral_conj_inner_mul_inner`, `adjoint_integratedOperatorL1`, and the unitarity, irreducibility and formal-degree theorems of the holomorphic discrete series).
- Cross-roadmap citations resolved: 4 rows (the table), on `main`; RowTowerAndRallisIdentities §5.2a read on `main`.
- Source locators checked against the text: 0 (Barnes and Goodman–de la Harpe–Jones have no legal copy). The seeded sample (1.1, 1.3, 11.1–11.17, 13.1) lies wholly outside the change and the passages it affects; the README flags no locator as unverified.
- Dependency check: `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the only note is the bare `import Mathlib`, never a finding.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` gave 33 `declaration uses sorry` warnings and nothing else. No declaration changed (only the module docstring), so the one-tactic probe and the `#check` comparison have nothing new to test; the elaborated signatures show no lost section binder.
- Changes outside the folder: none beyond the folders the pull request declares as its own.

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras, FactorRigidity (on `main`; the open revisions of them only mark core roadmaps or change other sections); none mentions discrete series, formal degrees, square-integrable representations or minimal idempotents. Shared objects: the projector of an integrable discrete series, also in RowTowerAndRallisIdentities §5.2a (second-countable case), owner VonNeumannAlgebras, the earlier roadmap, with RowTower citing it at #3027's head (C04); `L¹(G)` and its integrated representations, owner BanachAlgebras §§7.2–7.3, cited.

Source independence: changed passages only; 8 changed passages (the widened Layer 9 sentence; the statement, route, remarks and *Needs:* line of V9.IntegrableDiscreteSeries; the supplier sentence; the Dependencies line; the reference entry), 0 compared with a source text because their two sources (Barnes 1980; Goodman–de la Harpe–Jones §3.3) could not be read legally; the item's wording is close to RowTowerAndRallisIdentities §5.2a, a roadmap of this project. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 13 states the classification of injective factors (Connes; Haagerup 1987, 2016). The added projector (Barnes 1980), built on Layer 9's formal degrees (Goodman–de la Harpe–Jones 1989), is the general theorem whose second-countable case RowTowerAndRallisIdentities §5.2a uses. Rests on the README's Summary and References and on RowTowerAndRallisIdentities §5.2a.

## Not verifiable

- Barnes 1980, Lemma 1 (p. 233) and Proposition 1 (pp. 230–231), cited in V9.IntegrableDiscreteSeries: no legal copy; the sources service reached only the publisher's landing page, a host in no licence class. The statement was checked by computation only.
- Goodman–de la Harpe–Jones, §3.3, pp. 142–148: a book with no legal copy among the texts the project holds; its hypotheses on G were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Barnes 1980 (Proc. Edinburgh Math. Soc. 23, 229–238, DOI 10.1017/S0013091500003114), the only source of V9.IntegrableDiscreteSeries (README lines 2551–2562), has no legal copy; its locators and the item's wording were not compared with it.
- Not tested: Goodman–de la Harpe–Jones §3.3, cited at README line 2521 for the Layer 9 sentence now widened to groups that are not second-countable, could not be read; the pinned Tau Ceti proves the sentence at that generality (C02).
