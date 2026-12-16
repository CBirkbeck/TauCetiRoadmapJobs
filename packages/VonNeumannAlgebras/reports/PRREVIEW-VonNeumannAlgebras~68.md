# Review of VonNeumannAlgebras (pull request #6704 at 8118a5d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `2eed295`. The review covered the new item V9.IntegrableDiscreteSeries (statement and route recomputed on the circle, on S₃, on the trivial group and on the weights of the holomorphic discrete series of SL₂(ℝ)), the widened Layer 9 sentence on Schur orthogonality, the two BanachAlgebras citations, and the new Layer 9 entry of the `Suggested.lean` docstring, which this time matches the pinned Tau Ceti and so repairs the previous review's correction. There are no findings. The verdict is accepted, with four small corrections and one format note, none blocking. The main correction is that the hypothesis of the new item does not say which form of square integrability it means, and the pinned formal-degree theorem needs the stronger form. The humans have one thing to decide: the two printed sources of the change (Barnes 1980; Goodman–de la Harpe–Jones §3.3) have no legal copy, so they were not compared with the text.

## C01 — The new item assumes one nonzero square-integrable coefficient, but the pinned formal-degree theorem assumes a vector all of whose coefficients are square integrable, and nothing states that the two agree

Someone implementing V9.IntegrableDiscreteSeries would write its hypothesis as stated ("π … with a nonzero square-integrable matrix coefficient", line 2553) and then take `d_π` from `ContRepresentation.IsTopologicallyIrreducible.exists_hasFormalDegree` (`TauCeti/RepresentationTheory/Continuous/Unitary/SquareIntegrable.lean`). That theorem's hypothesis `hsq` asks for one nonzero vector `w₀` with `∫ |⟪π(g)v, w₀⟫|² dμ < ∞` for **every** `v`. The item's hypothesis does not give this directly, and Layer 9's sentence at line 2517 ("square-integrable irreducible unitary representations") does not define the term.

For unimodular G the two readings agree, so no stated result changes. Fix the second vector η of the given coefficient. The map `ξ ↦ ⟪η, π(·)ξ⟫`, defined on the vectors where this coefficient is in `L²`, is a closed operator. Its domain is dense, because it is invariant under π and contains a nonzero vector. The operator intertwines π with right translation, which is unitary because G is unimodular. Its modulus therefore commutes with π, so by irreducibility it is a scalar, and the domain is the whole space. That argument (Godement's, with Schur's lemma for an unbounded intertwiner) is stated neither in Layer 9 nor in the item.

The smallest repair is to choose one reading. Either state the hypothesis in the form the pinned theorem uses ("some unit vector `w₀` has `⟪w₀, π(·)ξ⟫ ∈ L²(G)` for every ξ"), or add to Layer 9's sentence that for unimodular G one nonzero square-integrable coefficient makes every coefficient square integrable, and cite that in the item's *Needs:* line.

## C02 — The changed text plans, as work still to do, two results the pinned Tau Ceti already proves at the stated generality

Line 2518 now says that G "need not be second-countable" in the sentence on coefficient maps, Schur orthogonality, formal degree and the isometric normalized coefficient map. The only source for that sentence is Goodman–de la Harpe–Jones §3.3, which could not be read. The pinned library proves the sentence at exactly that generality:
- `ContRepresentation.IsTopologicallyIrreducible.exists_hasFormalDegree` assumes a strongly continuous irreducible unitary representation and a left- and inversion-invariant measure that is positive on open sets. It has no countability hypothesis, and not even local compactness.
- `ContRepresentation.formalDegree` is in `…/Unitary/FormalDegree.lean`.
- `ContRepresentation.HasFormalDegree.matrixCoeffLp`, `ContRepresentation.HasFormalDegree.normalizedMatrixCoeffLp` and `ContRepresentation.HasFormalDegree.integral_conj_inner_mul_inner` are in `…/Unitary/Schur/Orthogonality.lean`.

The `Suggested.lean` docstring now names two of these declarations; the README names none of them.

Likewise, the route asks to "prove `ρ(f*)=ρ(f)*` from the definition of the integrated operator" (line 2566). `ContRepresentation.adjoint_integratedOperatorL1` (`TauCeti/RepresentationTheory/Continuous/Integrated/Basic.lean`) proves this for a unitary representation of a possibly noncommutative group, written additively, with a measure that is invariant under inversion and inner regular on sets of finite measure.

Would you add a line `*In Tau Ceti:*` naming the first four declarations after the sentence that ends at line 2521? It records that item, and it also gives evidence for the new clause that a reader can check. The route and the item's *Needs:* line could then cite `ContRepresentation.adjoint_integratedOperatorL1` for the adjoint law.

## C03 — Untouched text: README Layer 9, the holomorphic-discrete-series paragraph (line 2530), does not name the pinned declarations that realise it

The paragraph plans unitarity, irreducibility, square integrability and the formal degree of the holomorphic discrete series. The pinned Tau Ceti has all four for SL(2, ℝ) and integer weight n ≥ 2:
- `TauCeti.isUnitary_holomorphicDiscreteSeriesContRepresentation`;
- `TauCeti.isTopologicallyIrreducible_holomorphicDiscreteSeriesContRepresentation`;
- `TauCeti.hasFormalDegree_holomorphicDiscreteSeriesContRepresentation`;
- `TauCeti.formalDegree_holomorphicDiscreteSeriesContRepresentation`, which gives the value `(n − 1)/(4π)` for the Haar measure of `Matrix.SpecialLinearGroup.instMeasureSpaceSL2R`.

This is the normalization of the Layer 9 Check. The changed docstring now cites the last declaration, but the README does not. A line `*In Tau Ceti:*` naming these declarations would complete the record; even weights factor through PSL₂(ℝ). This is for a separate pull request.

## C04 — The description's account of this folder leaves out three changes a reader needs to know

The VonNeumannAlgebras bullet names only the new item, and "It also updates one `Suggested.lean` docstring" does not say which docstring. Three things are left out:
1. The existing Layer 9 sentence on Schur orthogonality and formal degree is widened to groups that are not second-countable.
2. The docstring changed is VonNeumannAlgebras', in its Layer 9 entry, which now names the formal-degree declarations of the pinned Tau Ceti.
3. RowTowerAndRallisIdentities §5.2a on `main` states the second-countable case of V9.IntegrableDiscreteSeries without citing it. #3027 makes it a corollary of the new item, so until #3027 merges both roadmaps state it. The description reports the parallel case of PadicFamilies §1.7a.

Text that would be right, appended to that bullet: "Layer 9's sentence on coefficient maps, Schur orthogonality and formal degree now allows groups that are not second-countable, and the Layer 9 entry of its `Suggested.lean` docstring now names the formal-degree declarations of the pinned Tau Ceti. RowTowerAndRallisIdentities §5.2a states on `main` the case of a second-countable group; #3027 makes it a corollary of V9.IntegrableDiscreteSeries."

## N01 — In the route of V9.IntegrableDiscreteSeries, `*` stands for both convolution and the involution

In `e_π*=e_π` (line 2565), `ρ(f*)=ρ(f)*` (line 2566) and `e_π*f**f*e_π` (line 2569), the symbol `*` stands for both convolution and the involution. A superscript for the involution (`e_π^* = e_π`, `e_π * f^* * f * e_π`) would remove the ambiguity. This note is carried over from the previous reviews.

## Questions for the author

- Does Barnes state the range of `ρ(e_π)` for an arbitrary strongly continuous unitary representation, and for every unimodular locally compact group, at Lemma 1, p. 233, with Proposition 1 on pp. 230–231, as the locator says? No legal copy could be read: the only copy found is the publisher's landing page. (Carried.)
- Does Goodman–de la Harpe–Jones §3.3 state Schur orthogonality and the formal degree without second countability, as the sentence at line 2518 now does under that locator? The statement is true at that generality (C02), but the book could not be read.

## Previous review

- The previous review (of #3027) had no findings.
- Its C01, that the `Suggested.lean` docstring said the pins had "no square-integrable representation or formal degree", is **repaired**. Lines 58–64 now read "Its formal degree `d_π` is the pinned Tau Ceti's `ContRepresentation.formalDegree`. Tau Ceti proves that a square-integrable irreducible unitary representation of a unimodular group has one …". Each name and claim there was checked at the pin.
- Its N01 (the two uses of `*`) is **not repaired** and is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| V9.IntegrableDiscreteSeries, sign of `e_π=d_π·conj⟪w,π(g)w⟫` | G=S¹, normalized Haar, π=zⁿ, ρ=zᵐ | `e_π=z⁻ⁿ`; `ρ(e_π)=∫z^(m−n)=δ_(mn)`; without conj: `δ_(m,−n)` | holds | none |
| V9: `e_π*e_π=e_π`, `e_π(g⁻¹)=conj e_π(g)` | S₃, counting measure, 2-dim standard π | `d_π=2/6=1/3`; `(e*e)(1)=Σ|e|²=d²·d⁻¹=1/3=e(1)`; `e(g⁻¹)=d⟪w,π(g)w⟫=conj e(g)` | holds | none |
| V9: range of `ρ(e_π)` has dimension the multiplicity | S₃, ρ = regular rep on ℓ²(S₃) | `tr ρ(e)=6·e(1)=2` = multiplicity 2; normalized Haar: `d=2`, `tr=(1/6)·6·2=2` | holds, Haar-scale free | none |
| V9: trivial group | G={1}, Haar mass m, π trivial | `d=1/m`, `e=1/m`, `ρ(e)=m·(1/m)I=I` = projection onto `{Tw}=H` | holds | none |
| V9 route: `e*f*e=⟪w,π(f)w⟫e` | S¹; general via `φ_(a,b)*F=φ_(π(F)*a,b)` | S¹: `e*f=π(f)e`, `π(f)=∫f zⁿ`; general: `φ_(Pπ(f)*w,w)=⟪w,π(f)w⟫e` | holds | none |
| V9 route: `‖ρ(f)x‖²=‖π(f)w‖²‖x‖²` | S¹, ρ=zⁿ⊕zᵐ (m≠n), x=(1,0) | left `|∫f zⁿ|²`; right `|∫f zⁿ|²·1` | holds | none |
| V9 remark: weight-2 discrete series of SL₂(ℝ) | `|coeff|=(cosh t)^(−n)`, Haar ∝ `sinh 2t dt` | n=2: L¹ `∫2tanh t=∞`, L² `∫2tanh t sech²t=1`; n=3: `2∫sinh t/cosh²t=2` | holds | none |
| V9 vacuous and zero cases | G=ℝ; ρ=0 | `|e^(iξx)|²=1∉L¹(ℝ)`: no π, nothing claimed; ρ=0: `ρ(e)=0`, `Hom=0` | holds | none |
| Line 2518: no second countability | G=(S¹)^I, I uncountable, χ a character | `∫|χ|²=1`, `d_χ=1`; pinned theorem has no countability hypothesis | holds | C02 |
| C01: the two readings of "square integrable" | S¹; ℝ | S¹: one coefficient `|zⁿ|²` integrates to 1, and all do; ℝ: none under either reading; agree for unimodular G | provably agree | C01 |
| Docstring, Layer 9 entry | Tau Ceti value vs README Check | `d_n=(n−1)/(4π)`: n=2 gives `1/(4π)` in both; Haar ×2 gives `1/(8π)` (`HasFormalDegree.smul_measure`) | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.2 | yes, on `main`, "7.2 Convolution and approximate identities" | yes: `L¹(G,μ)`, convolution `∫f(y)h(y⁻¹x)dμ(y)`, isometric involution with modular factor (1 when unimodular); no second countability | unchanged on `main` since the merge base |
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.3 A7.IntegratedRepresentations | yes, on `main`, "7.3 Integrated representations" | yes: integrated operator of a uniformly bounded strongly continuous representation, multiplicativity, reverse construction, "intertwiner compatibility" | `ρ(f*)=ρ(f)*` for general ρ is in Tau Ceti (C02), not in §7.3 |
| Layer 9 Dependencies | BanachAlgebras §§7.2–7.3 | yes | yes | as above |

Downstream use: V9.IntegrableDiscreteSeries, 7 clauses:
- unimodular group with Haar measure → Mathlib `IsHaarMeasure` with `IsInvInvariant`;
- irreducible unitary π → Tau Ceti `ContRepresentation.IsTopologicallyIrreducible`, `ContRepresentation.IsUnitary`;
- `d_π` → `ContRepresentation.formalDegree` (hypothesis form: C01);
- convolution and involution on `L¹` → BanachAlgebras §7.2;
- `ρ(f)` → Tau Ceti `ContRepresentation.integratedOperatorL1`, BanachAlgebras §7.3;
- `ρ(f*)=ρ(f)*` → `ContRepresentation.adjoint_integratedOperatorL1`;
- the orthogonal projection → Mathlib `Submodule.starProjection`.

- **The change:** 55 lines. The README has 44 insertions and 1 deletion: the BanachAlgebras supplier sentence is extended, not altered. The `Suggested.lean` docstring has 7 insertions and 3 deletions. No heading, labelled item, layer or Lean declaration is removed, added or retitled; there are 14 layers at the merge base and at the head. `main` has not changed this folder, BanachAlgebras or RowTowerAndRallisIdentities since the merge base. The folder is identical to its copy at #3027's head.
- **Library declarations opened at the pin:**
  - `exists_hasFormalDegree` and `squareIntegrableVectors_eq_top` (`…/Unitary/SquareIntegrable.lean`);
  - `HasFormalDegree`, `formalDegree` and `HasFormalDegree.smul_measure` (`…/Unitary/FormalDegree.lean`);
  - the coefficient-map and orthogonality declarations of `…/Unitary/Schur/Orthogonality.lean`;
  - `formalDegree_holomorphicDiscreteSeriesContRepresentation` and `hasFormalDegree_holomorphicDiscreteSeriesContRepresentation` (`…/DiscreteSeries/FormalDegree.lean`), with the irreducibility and unitarity theorems;
  - `integratedOperatorL1`, `integratedOperatorL1_convolution` and `adjoint_integratedOperatorL1` (`…/Integrated/Basic.lean`);
  - `TauCeti.IsIdempotentKernel` and `TauCeti.rightRegularIntegral_apply_eq_zero` (related, not the item's statement);
  - Mathlib `IsHaarMeasure.isInvInvariant_of_innerRegular` (abelian only) and `Submodule.starProjection`.
- **Cross-roadmap citations resolved:** 3 (the table), on `main`; RowTowerAndRallisIdentities §5.2a read on `main` and at #3027's head, where it is a corollary of the new item.
- **Source locators checked against the text:** 0. Barnes and Goodman–de la Harpe–Jones have no legal copy. The seeded sample (1.2, 1.3, 11.2–11.11, 11.13, 11.14, 13.1) lies wholly outside the change and was not re-read. The README flags no locator as unverified.
- **Dependency check:** `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks:** all passed. The only note was the bare `import Mathlib`, which is never a finding.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` gave 33 `declaration uses sorry` warnings and nothing else. No declaration changed, so the one-tactic probe and the `#check` comparison were not repeated. The elaborated signatures show no lost section binder.
- **Changes outside the folder:** none beyond the folders the pull request declares as its own.

Overlap check: read AmenableTracesOnCStarAlgebras, CStarAlgebras and FactorRigidity (on `main`; the open revision that touches them only marks core roadmaps). None states discrete series, formal degrees or minimal idempotents; AmenableTraces only consumes BanachAlgebras' integrated λ(f). The results list was empty. Two objects are shared. The projector of an integrable discrete series is also in RowTowerAndRallisIdentities §5.2a (second-countable case); its owner is VonNeumannAlgebras, which comes earlier and is already RowTower's supplier for Layer 9, and RowTower cites it at #3027's head (C04). `L¹(G)` and its integrated representations are owned by BanachAlgebras §§7.2–7.3 and cited.

Source independence: changed passages only. There are 8 changed passages: the widened Layer 9 sentence; the statement, route, remarks and *Needs:* line of V9.IntegrableDiscreteSeries; the supplier sentence; the reference entry. Their two sources (Barnes 1980; Goodman–de la Harpe–Jones §3.3) could not be read legally, so 0 passages were compared with a source text. The item's wording follows RowTowerAndRallisIdentities §5.2a, a roadmap of this project, not a source. No layer was added, removed or reordered, so the arrangement was not compared. The largest share of the locators, as an earlier full review counted it, is anantharaman-popa, 38 of about 139.

Research link: Layer 13 states the classification of injective factors (Connes; Haagerup 1987, 2016). The added projector (Barnes 1980), built on Layer 9's formal degrees (Goodman–de la Harpe–Jones 1989), is the general theorem whose second-countable case RowTowerAndRallisIdentities §5.2a uses. Rests on the README's Summary and References and on RowTowerAndRallisIdentities §5.2a.

## Not verifiable

- Barnes 1980, Lemma 1 (p. 233) and Proposition 1 (pp. 230–231), cited in V9.IntegrableDiscreteSeries: no legal copy. The sources service found only the publisher's landing page, a host in no licence class. The statement was checked by computation only.
- Goodman–de la Harpe–Jones, §3.3, pp. 142–148: a book with no legal copy among the texts the project holds. Its hypotheses on G were not read.

## Source issues

- none

## For the human reviewers

- Not tested: Barnes 1980 (Proc. Edinburgh Math. Soc. 23, 229–238, DOI 10.1017/S0013091500003114), the only source of V9.IntegrableDiscreteSeries (README lines 2551–2562), has no legal copy. Its locators and the item's wording were not compared with it.
- Not tested: Goodman–de la Harpe–Jones §3.3 is cited at README line 2521 for the Layer 9 sentence, now widened to groups that are not second-countable, and could not be read. The pinned Tau Ceti proves the sentence at that generality (C02).
