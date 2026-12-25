# Review of LocalFieldsRamificationPartII (pull request #8690 at 9d03372)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `15e52f0`. The change is a supplier addition, §5.7 at the end of Layer 5 (overrings of a valuation ring and convex subgroups of its value group) with its signature in `Suggested.lean`; I checked its statement, route, bullets and Checks by computation, its locators in Aschenbrenner–van den Dries–van der Hoeven (arXiv v7, printed pp. 98 and 134), the elaboration and one-tactic probes of its declaration, and that neither Mathlib, Tau Ceti nor any other roadmap states it. Accepted with no finding; four small corrections, none blocking (the References and Downstream consumers lists not extended, a chain bullet that restates the library, the description's omission of the Lean change, and the inherited supplier gaps in untouched text), and no format note. Nothing is left for the human reviewers.

## C01 — The roadmap's own lists do not record the addition: the References list has no entry for the source §5.7 cites, and the Downstream consumers list does not name the roadmap that uses it

§5.7 (line 1385) cites Aschenbrenner, van den Dries and van der Hoeven, *Asymptotic Differential Algebra and Model Theory of Transseries* (2017). The References list (line 1949 on) has no entry for that work, so a reader of the bibliography cannot find what the section rests on. ValuationsOfOrderedFields uses §5.7 in its 2.2(a)–(b), and §5.1 alongside it, but the Downstream consumers list (line 1564) does not name it. Two entries in each list's own form would fix this. In References, under the key ValuationsOfOrderedFields already gives the work: `**ADH**: M. Aschenbrenner, L. van den Dries, J. van der Hoeven, *Asymptotic Differential Algebra and Model Theory of Transseries*, Annals of Mathematics Studies 195, Princeton University Press (2017), page numbers of arXiv:1509.02588v7: Lemmas 3.1.4–3.1.5, p. 98; §3.4, p. 134`. In Downstream consumers: one bullet saying that ValuationsOfOrderedFields consumes §§5.1 and 5.7.

## C02 — The last bullet of §5.7 restates two library facts without naming them

The bullet at line 1409 says that the valuation subrings containing `V` form a chain, as the convex subgroups of `Γ_V` do. The first half is Mathlib's `ValuationSubring.linearOrderOverring` (with `ValuationSubring.le_total_ideal`). The second half is Tau Ceti's `TauCeti.ConvexSubgroup.le_total`. Naming them in the bullet would make it a pointer to the library rather than something left for an implementer.

## C03 — The description says nothing else changes in the supplier folders, but `Suggested.lean` changes too

The description says "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". This folder's `Suggested.lean` also gains the theorem `exists_orderIso_convexSubgroup_overring` and the import `TauCeti.Algebra.Order.Group.ConvexSubgroup`, and QuadraticFormInvariantsPartII's `Suggested.lean` changes as well. Correct text would be: "new sections at the end of a layer, with their signatures and imports in that folder's `Suggested.lean`, cited from this roadmap; nothing else in those folders changes".

## C04 — Untouched text: `README.md`, §2.1, §3.5, the Layer 3 Dependencies and the supplier contracts still carry three supplier gaps

This pull request did not write them, and a repair of this review leaves them alone. The README writes `gap:source-side-fpqc-descent` and `gap:source-side-etale-descent` (EGA IV 17.7.5(iv) and 17.7.7; line 593 and the contracts at lines 1874 and 1878). It also writes `gap:char-p-galois-h2-vanishing` (`H²(G_F, ℤ/p) = 0` in characteristic `p`; lines 1035, 1039, 1067 and the contract at line 1943). The two descent gaps are "must provide" contracts. In a separate pull request, each would become a new section at the end of the layer whose subject it is (SchemeAndStackFoundations Layer 1 for the two descent statements; ProfiniteCohomology Layer 9 for the vanishing), cited by its id. Alternatively, a statement that is special to this roadmap would be stated here.

<details><summary>What was checked</summary>

The worker's automatic checks all passed at this head. I ran the dependency check again: across 120 roadmaps and 552 supplier edges it found no supplier later in the merge order and no cycle, so every roadmap this one cites comes before it. I ran the section check again too: against the merge base it found no cycle among the sections' needs and no citation that fails to resolve. `Suggested.lean` elaborates with `sorry` warnings only (10), no error. The previous report (of another pull request changing this roadmap, at `304a896`) had no finding. Its one small correction, the three inherited supplier gaps, lies in text this change does not touch, and is written again as C04. Not verifiable: the Princeton edition of the cited book was not opened; §5.7 cites the page numbers of arXiv:1509.02588v7 and says so.

</details>

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.7 main: `S ↦ Δ_S` order iso onto convex subgroups, inverse `Δ ↦ S_Δ` | `V = K`; `ℤ_(p) ⊆ ℚ`; composite on `ℚ_p((t))` | trivial: 1 subgroup, 1 overring; `ℤ_(p)`: `{1, Γ} ↔ {ℤ_(p), ℚ}`; composite: `0 ⊂ 0×ℤ ⊂ ℤ²` ↔ `V ⊂ ℚ_p[[t]] ⊂ ℚ_p((t))` | true, order kept both ways | none |
| maximal ideal of `S_Δ` is `{|x| < δ ∀δ ∈ Δ}`, inside `V`, equal to `V.idealOfLE S_Δ` | `ℤ_(p)`, `Δ = 1, Γ`; composite, `Δ = 0×ℤ` | `pℤ_(p)` = `m_V`; `{0}`; `tℚ_p[[t]]`, residues 0 ∈ `ℤ_p` so inside `V`; nonunit `x ∈ S_Δ` with `δ′ ≤ |x| ≤ δ` would lie in `Δ` | true | none |
| prime-ideal bijection via `primeSpectrumOrderEquiv`, inclusion-reversing | `ℤ_(p)`; ADH Lemma 3.1.5 (additive `vx > Δ`) | `1 ↦ (p)`, `Γ ↦ 0`, `1 ⊂ Γ` gives `(p) ⊃ 0`; Mathlib inverse is `idealOfLE`, Spec dual-ordered | true, matches ADH | none |
| bullet: units of `S_Δ` are `x ≠ 0` with `|x| ∈ Δ` | composite, `Δ = 0×ℤ` | `δ′⁻¹ ≤ |x| ≤ δ` gives `|x| ∈ Δ`; units of `ℚ_p[[t]]` have values `(0, v_p(a₀))`, every `k` from `p^k` | true | none |
| bullet: `S_Δ` is the ring of `coarsenByUnits Δ` | scratch Lean proof against `coarsenMapOfValueGroup_le_iff` | nonzero case: `v x ≤ 1 ∨ mk0 (v x) ∈ Δ` ⇔ `∃ δ ∈ Δ, v x ≤ δ` compiles; zero case trivial | true | none |
| bullet: overrings form a chain | Mathlib `linearOrderOverring`; Tau Ceti `ConvexSubgroup.le_total` | both present at the pins | true; library restated | C02 |
| Check: convexity needed | `ℤ_(p)`, `Δ = |p|^{2ℤ}` | `|p|^n ≤ |p|^{2k}` for `k ≤ n/2`, so `S_Δ = ℚ = S_Γ`; `0 ≤ 1 ≤ 2` with `1 ∉ 2ℤ` | true negative control | none |
| Check: trivial `V = K` | `Γ = 1` | one convex subgroup (`⊥ = ⊤`), `Set.Ici ⊤ = {⊤}` | true | none |
| Check: composite on `ℚ_p((t))` | `v(t) = (1,0)`, `v(p) = (0,1)`, lex | convex subgroups 3, overrings 3, units of `ℚ_p[[t]]` ↦ `(0,k)` | true | none |
| route: `S = S_(Δ_S)` and `Δ_(S_Δ) = Δ` | `x ∈ m_S ⊆ m_V`; `x/u ∈ V`; `|x+y| ≤ max(δ, δ′)` | each step closes; `S_Δ ⊇ V` so a valuation subring | true | none |
| Lean `exists_orderIso_convexSubgroup_overring` | elaborated; `simp`, `aesop` probes | both "no progress"; any field, any `V` as in README; membership clause fixes `e` | true, not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | (no other roadmap) | — | — | cites only §5.1 of this roadmap, Mathlib and Tau Ceti; no supplier edge |

- Source locators checked against the text: 3 (ADH Lemma 3.1.4, p. 98, ADH line 5296; Lemma 3.1.5, p. 98, line 5301, with the kernel remark at line 5315; §3.4, p. 134, ring and maximal ideal of the coarsening, lines 7425–7437; printed page = file page − 18). Of the seeded sample (§§0.3, 0.5, 1.1, 1.5, 2.2, 2.3, 2.7, 2.9, 3.1, 3.2, 4.1, 5.3, 6.1, 6.4, 6.5) none falls in the changed or affected passages; the README flags no locator as unverified.
- Library declarations opened: Mathlib `ValuationSubring.ValueGroup`, `mapOfLE`, `idealOfLE`, `ofPrime`, `primeSpectrumEquiv`, `primeSpectrumOrderEquiv`, `le_total_ideal`, `linearOrderOverring` (`Mathlib/RingTheory/Valuation/ValuationSubring.lean`); Tau Ceti `TauCeti.ConvexSubgroup` with its `PartialOrder` and `le_total` (`TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`), `ValuationSubring.unitsMapOfLE`, `convexKerMapOfLE`, `mem_convexKerMapOfLE` (`TauCeti/RingTheory/Valuation/Composite/ValueGroup.lean`), `Valuation.coarsenByUnits`, `coarsenMapOfValueGroup_le_iff` (`TauCeti/RingTheory/Valuation/Coarsen.lean`). No order isomorphism between convex subgroups and overrings exists in either library.
- Placement: last unit of Layer 5 was the bold label **5.6**; §5.7 is a bold label with the next free id, no old line changed, no line added to the lists, no hidden text; the only other change is an import line and one declaration appended after the namespace's end in `Suggested.lean`.
- Consumer: ValuationsOfOrderedFields 2.2 and its supplier contract quote §5.7 as it stands (iso, inverse, maximal ideal); its locators (ADH Lemmas 3.1.4–3.1.5, p. 98; §3.4, p. 134) are the ones §5.7 uses.
- Automatic checks: all passed; dependency check `0 problem(s)`; section check `0 finding(s)`; elaboration `sorry` warnings only (10), exit 0; fingerprints: no unit of this folder changes.
- Downstream use: ValuationsOfOrderedFields 2.2(a)–(b) through §5.7 for `V = O_fin`, 6 clauses: `V` a valuation subring → consumer 1.1, Mathlib `ValuationSubring`; `Γ_V` → Mathlib `ValuationSubring.ValueGroup` units; overrings by inclusion → `Set.Ici V`; convex subgroups → `TauCeti.ConvexSubgroup`; formula of `S_Δ` → §5.7 Lean membership clause; units and maximal ideal → §5.7 prose; identification of `Γ_V` with the natural value group → consumer 1.1(c).
- Filed text: none found.

Overlap check: read DefectOfValuedFields, RamificationOfCompleteDiscretelyValuedFields, AdicCoefficientsAndComparisonsPartII (and AxKochenErshov §5.6, LocalUniformization Conventions, which cite this roadmap for coarsenings); the overring–convex-subgroup correspondence is stated nowhere else on main, at the open heads or in the board packages (only the consumer cites it): owned here, §5.7. The three other open pull requests changing this roadmap (higher local class field theory, the CS5 supplier change, and §4.6 on `G_K ≅ G_K̂`) add no §5.7 and merge cleanly with this head.

Source independence: changed passages only; 5 passages compared with 1 source (§5.7 statement, maximal-ideal and prime clauses, route, bullets, Lean docstring against ADH Lemmas 3.1.4–3.1.5 and §3.4), longest shared runs three words ("convex subgroups of", "prime ideals of"), forced by the statement; largest share of the change's locators ADH, 3 of 3; contents not compared (no layer added, removed or reordered).

Research link: §5.7 is Krull's correspondence between the overrings of a valuation ring, the convex subgroups of its value group and its prime ideals (Aschenbrenner, van den Dries and van der Hoeven 2017, Lemmas 3.1.4–3.1.5, read), on which ValuationsOfOrderedFields 2.2 builds; the roadmap develops Temkin's (2017) and Kuhlmann–Pank–Roquette's (1986) ramification theory, per the README.

Scope: mainstream mathematics — §5.7 is Krull's overring–convex-subgroup correspondence, stated in Aschenbrenner–van den Dries–van der Hoeven, Annals of Mathematics Studies 195, Princeton University Press, 2017 (arXiv v7 read; its preface thanks its Princeton editor); needed by Layer 5's coarsening chains and the consumer; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The Princeton edition of ADH (2017) was not opened; §5.7 cites the page numbers of arXiv:1509.02588v7 and names that version.

## Source issues

- none

## For the human reviewers

- none
