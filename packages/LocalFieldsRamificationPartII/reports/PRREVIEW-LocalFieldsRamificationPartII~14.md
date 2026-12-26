# Review of LocalFieldsRamificationPartII (pull request #8690 at 83bf1ce)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `15e52f0`. The change is a supplier addition, §5.7 at the end of Layer 5 (overrings of a valuation ring and convex subgroups of its value group) with its signature in `Suggested.lean`; the folder's text is the one the previous review read, and I checked again its statement, route, bullets and Checks by computation, its three locators in Aschenbrenner–van den Dries–van der Hoeven (arXiv v7), the library declarations it names, the elaboration and one-tactic probes of its declaration, and that no library or other roadmap states it. Accepted with no finding; four small corrections, none blocking (the roadmap's References and Downstream consumers lists not extended, a chain bullet that restates the library, two other open pull requests that add a §5.7 of their own, and the inherited supplier gaps in untouched text), and no format note. Nothing is left for the human reviewers.

## C01 — The roadmap's own lists do not record the addition: References has no entry for the source §5.7 cites, and Downstream consumers does not name the roadmap that uses it

§5.7 (line 1396) cites Aschenbrenner, van den Dries and van der Hoeven, *Asymptotic Differential Algebra and Model Theory of Transseries* (2017), and that is the work's only occurrence in the README: the References list (line 1949 on) has no entry for it, so a reader of the bibliography cannot find what the section rests on. ValuationsOfOrderedFields uses §5.7 in its 2.2, with §5.1, but the Downstream consumers list (line 1564) does not name it. The same pull request does add both entries to QuadraticFormInvariantsPartII for its §6.6. An entry in each list's own form would fix this: in References, `**ADH**: M. Aschenbrenner, L. van den Dries, J. van der Hoeven, *Asymptotic Differential Algebra and Model Theory of Transseries*, Annals of Mathematics Studies 195, Princeton University Press (2017), page numbers of arXiv:1509.02588v7: Lemmas 3.1.4–3.1.5, p. 98; §3.4, p. 134`; in Downstream consumers, one bullet saying that ValuationsOfOrderedFields consumes §§5.1 and 5.7. The description's sentence "Nothing else changes in `LocalFieldsRamificationPartII`" would then name the two entries, as it does for the other supplier.

## C02 — The last bullet of §5.7 restates two library facts without naming them

The bullet at line 1409 says that the valuation subrings containing `V` form a chain, as the convex subgroups of `Γ_V` do. The first half is Mathlib's `ValuationSubring.linearOrderOverring`; the second is Tau Ceti's `TauCeti.ConvexSubgroup.le_total`. Naming them in the bullet would make it a pointer to the library and not something left for an implementer.

## C03 — Two other open pull requests add a different section under the id §5.7 to this roadmap

The pull requests that add ResolutionInPositiveCharacteristicPartIII and ResolutionInPositiveCharacteristicPartII each append a unit **5.7** of their own to Layer 5 of this README ("The graded ring of a valuation and Gauss valuations" and "Graded rings of valuations"), with a declaration appended to `Suggested.lean`, and their heads conflict with this one in both files. The second to merge renumbers its addition and its citations. This pull request's description already fixes the order in this folder (this one first), so §5.7 and the citations of it in ValuationsOfOrderedFields need no change here.

## C04 — Untouched text: `README.md`, §2.1, §3.5, the Layer 3 Dependencies and the supplier contracts still carry three supplier gaps

This pull request did not write them, and a repair of this review leaves them alone. The README writes `gap:source-side-fpqc-descent` and `gap:source-side-etale-descent` (EGA IV 17.7.5(iv) and 17.7.7; line 593 and the contracts at lines 1874 and 1878) and `gap:char-p-galois-h2-vanishing` (`H²(G_F, ℤ/p) = 0` in characteristic `p`; lines 1035, 1039, 1067 and the contract at line 1943). In a separate pull request, each would become a new section at the end of the layer whose subject it is (SchemeAndStackFoundations Layer 1 for the two descent statements; ProfiniteCohomology Layer 9 for the vanishing), cited by its id; a statement special to this roadmap would be stated here.

<details><summary>What was checked</summary>

The worker's automatic checks all passed at this head. I ran the dependency check again: it read 154 roadmaps and 796 supplier edges and reported no problem, so no supplier is later in the merge order and there is no cycle. I ran the section check again: `sections: 0 finding(s) against 15e52f010100`. `Suggested.lean` elaborates with `sorry` warnings only (10), exit 0. The previous review (at `9d03372`, the same text of this folder) had no finding. Of its four small corrections: the one on the description (it did not say that `Suggested.lean` changes) is repaired, the description now reading "each with its Lean statement in that roadmap's `Suggested.lean` and, in the first, the Tau Ceti import it needs"; the two on the lists and on the chain bullet are not repaired and stand as C01 and C02; the inherited gaps, in untouched text, stand as C04. Not verifiable: the Princeton edition of the cited book was not opened; §5.7 cites the page numbers of arXiv:1509.02588v7 and says so.

</details>

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.7 main: `S ↦ Δ_S` order iso onto convex subgroups, inverse `Δ ↦ S_Δ` | `V = K`; `ℤ_(p) ⊆ ℚ`; composite on `ℚ_p((t))` | trivial: 1 ↔ 1; `ℤ_(p)`: `{1, Γ} ↔ {ℤ_(p), ℚ}`; composite: `1 ⊂ {(0,k)} ⊂ ℤ²` ↔ `V ⊂ ℚ_p[[t]] ⊂ ℚ_p((t))` | true, order kept both ways | none |
| maximal ideal of `S_Δ` is `{|x| < δ ∀ δ ∈ Δ}`, inside `V`, equal to `V.idealOfLE S_Δ` | `ℤ_(p)` with `Δ = 1, Γ`; composite with `Δ = {(0,k)}` | `pℤ_(p)`; `{0}`; `tℚ_p[[t]]`, constant term 0 ∈ `ℤ_p` so inside `V`; a nonunit with `δ′⁻¹ ≤ |x|` would have `|x| ∈ Δ` | true | none |
| prime-ideal bijection through `primeSpectrumOrderEquiv`, inclusion-reversing | `ℤ_(p)`; ADH Lemma 3.1.5 (additive `vx > Δ`) | `1 ↦ (p)`, `Γ ↦ 0`; `1 ⊂ Γ` gives `(p) ⊃ 0`; Mathlib's equivalence is from the order dual of the spectrum | true, agrees with ADH | none |
| bullet: `S_1 = V`, `S_Γ = K` | `Δ = 1`: `|x| ≤ 1`; `Δ = Γ`: `|x| ≤ |x|` for `x ≠ 0`, `0 ≤ 1` | `V`; `K` | true | none |
| bullet: units of `S_Δ` are `x ≠ 0` with `|x| ∈ Δ` | composite, `Δ = {(0,k)}` | `δ′⁻¹ ≤ |x| ≤ δ` gives `|x| ∈ Δ`; units of `ℚ_p[[t]]` have value `(0, v_p(a₀))`, each `k` from `p^k` | true | none |
| bullet: `S_Δ` is the ring of `coarsenByUnits Δ` | `|x| ≤ δ` some `δ` ⇔ `|x| ≤ 1` or `|x| ∈ Δ` | ⇐: `δ = 1` or `δ = |x|`; ⇒: `1 < |x| ≤ δ` gives `|x| ∈ Δ` by convexity; `x = 0` both sides true | true | none |
| bullet: overrings form a chain | Mathlib `linearOrderOverring`; Tau Ceti `ConvexSubgroup.le_total` | both present at the pins | true; library restated | C02 |
| Check: convexity needed | `ℤ_(p)`, `Δ = |p|^{2ℤ}` | `|p|^n ≤ |p|^{2k}` once `2k ≤ n`, so `S_Δ = ℚ = S_Γ`; `|p|² < |p| < 1` with `|p| ∉ Δ` | true negative control | none |
| Check: trivial `V = K` | `Γ = 1` | one convex subgroup, `Set.Ici ⊤ = {⊤}` | true | none |
| Check: composite on `ℚ_p((t))` | `v(t) = (1,0)`, `v(p) = (0,1)`, lexicographic, as §5.1 fixes them | 3 convex subgroups, 3 overrings, units of `ℚ_p[[t]]` ↦ `(0,k)` | true | none |
| route: `S = S_(Δ_S)` and `Δ_(S_Δ) = Δ` | `x ∈ m_S ⊆ m_V` gives `|x| < 1`; `|x| ≤ |u|` gives `x/u ∈ V`; `|x+y| ≤ max(δ, δ′)`, `|xy| ≤ δδ′` | each step closes; `S_Δ ⊇ V` is a valuation subring | true | none |
| Lean `exists_orderIso_convexSubgroup_overring` | elaborated; `simp`, `infer_instance` probes; `Δ = ⊥` | `simp` made no progress, `infer_instance` fails; `Δ = ⊥` gives `v x ≤ 1`, i.e. `V`; any field and `V`, as the README; the membership clause fixes `e` | true, not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | (no other roadmap) | — | — | cites only §5.1 of this roadmap, Mathlib and Tau Ceti; no supplier edge |

- Source locators checked against the text: 3 (ADH Lemma 3.1.4, ADH line 5296, and Lemma 3.1.5, line 5301, both on printed p. 98, with the kernel of `Γ_A → Γ_B` at lines 5315–5318; §3.4, printed p. 134, valuation ring and maximal ideal of the coarsening, lines 7425–7437). None of the seeded sample (§§0.3, 1.1, 1.4, 1.5, 2.2, 2.3, 2.7, 2.8, 2.10, 3.2, 3.4, 4.1, 5.3, 6.1, 6.4) lies in the changed or affected passages; the README flags no locator as unverified.
- Library declarations opened at the pins: Mathlib `ValuationSubring.ValueGroup`, `mapOfLE`, `idealOfLE`, `primeSpectrumOrderEquiv`, `linearOrderOverring` (`Mathlib/RingTheory/Valuation/ValuationSubring.lean`); Tau Ceti `TauCeti.ConvexSubgroup` (`TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`), `ValuationSubring.convexKerMapOfLE`, `mem_convexKerMapOfLE` (`TauCeti/RingTheory/Valuation/Composite/ValueGroup.lean`), `Valuation.coarsenByUnits`, `coarsenMapOfValueGroup_le_iff` (`TauCeti/RingTheory/Valuation/Coarsen.lean`). Neither library has an order isomorphism between convex subgroups and overrings.
- Placement: the last unit of Layer 5 was the bold label **5.6**; §5.7 is a bold label with the next id, no old line changed, no line added to the lists, no hidden text; `Suggested.lean` gains one import line and one declaration after the namespace's end.
- Consumer: ValuationsOfOrderedFields 2.2 and its supplier contract cite §§5.1 and 5.7 with the standard form; outside the three folders the pull request changes nothing.
- Automatic checks: all passed; dependency check `0 problem(s)`; section check `0 finding(s)`; elaboration `sorry` warnings only (10), exit 0; no unit of this folder changes fingerprint.
- Downstream use: ValuationsOfOrderedFields 2.2 through §5.7 for `V = O_fin`, 6 clauses: `V` a valuation subring → Mathlib `ValuationSubring`; `Γ_V` → units of Mathlib `ValuationSubring.ValueGroup`; overrings by inclusion → `Set.Ici V`; convex subgroups → `TauCeti.ConvexSubgroup`; formula of `S_Δ` → the membership clause of the §5.7 declaration; units and maximal ideal → §5.7 prose.
- Filed text: none found.

Overlap check: read DefectOfValuedFields, RamificationOfCompleteDiscretelyValuedFields, AdicCoefficientsAndComparisonsPartII; nothing shared. A search of the roadmaps on main and at the open heads for the overring–convex-subgroup correspondence finds it only in this §5.7 and in its consumer's citations. Of the five other open pull requests that change this roadmap, three merge cleanly with this head and two conflict with it (C03), the order being stated in the description.

Source independence: changed passages only; 5 passages compared with 1 source (the §5.7 statement, the maximal-ideal and prime-ideal clauses, the route, the bullets and the Lean docstring against ADH Lemmas 3.1.4–3.1.5 and §3.4), none shared beyond three-word runs the statement forces; largest share of the change's locators ADH, 3 of 3; contents not compared (no layer added, removed or reordered).

Research link: §5.7 is the classical correspondence between the overrings of a valuation ring, the convex subgroups of its value group and its prime ideals (Aschenbrenner, van den Dries and van der Hoeven 2017, Lemmas 3.1.4–3.1.5, read), which ValuationsOfOrderedFields 2.2 builds on; the roadmap develops the ramification theory of Temkin (2017) and Kuhlmann–Pank–Roquette (1986), per the README.

Scope: mainstream mathematics — §5.7 is Krull's overring–convex-subgroup correspondence, stated in Aschenbrenner–van den Dries–van der Hoeven, Annals of Mathematics Studies 195, Princeton University Press, 2017 (arXiv v7 read; its preface thanks its Princeton editor); needed by Layer 5's coarsening chains and the consumer; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The Princeton edition of ADH (2017) was not opened; §5.7 cites the page numbers of arXiv:1509.02588v7 and names that version.

## Source issues

- none

## For the human reviewers

- none
