# Review of LocalFieldsRamificationPartII (pull request #8690 at fc2506a)
**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `83bf1ce`: the chain bullet of §5.7 now names the two library facts it rests on, the Downstream consumers list names ValuationsOfOrderedFields, and References has an entry for Aschenbrenner, van den Dries and van der Hoeven. Each of the three is correct against the pinned libraries, the consumer's §2.2 and the source, and the pull request's description agrees with this head. Accepted with no finding; one small correction, not blocking and in text this pull request did not write (the supplier gaps inherited from `main`), and no format note. Nothing is left for the human reviewers.

## C01 — Untouched text: `README.md`, §2.1, §3.5, the Layer 3 Dependencies and the supplier contracts still carry three supplier gaps

This pull request did not write them, and a repair of this review leaves them alone. The README writes `gap:source-side-fpqc-descent` and `gap:source-side-etale-descent` (EGA IV 17.7.5(iv) and 17.7.7; line 593 and the contracts at lines 1879 and 1883) and `gap:char-p-galois-h2-vanishing` (`H²(G_F, ℤ/p) = 0` in characteristic `p`; lines 1035, 1039, 1067 and the contract at line 1948). In a separate pull request, each would become a new section at the end of the layer whose subject it is (SchemeAndStackFoundations Layer 1 for the two descent statements; ProfiniteCohomology Layer 9 for the vanishing), cited by its id; a statement special to this roadmap would be stated here.

## Deferred findings

- D01 — stands

## Previous findings

The previous report, of `83bf1ce`, had no finding (no R01); its four small corrections are accounted for here.

- C01 (lists not extended) — repaired: References has "**adh**: M. Aschenbrenner, L. van den Dries, J. van der Hoeven, … Lemmas 3.1.4 and 3.1.5, p. 98; §3.4, p. 134"; Downstream consumers has "ValuationsOfOrderedFields consumes … (§5.1), and … (§5.7)".
- C02 (chain bullet) — repaired: "form a chain under inclusion (Mathlib `ValuationSubring.linearOrderOverring`), as the convex subgroups of `Γ_V` do (Tau Ceti `TauCeti.ConvexSubgroup.le_total`)".
- C03 (two other pull requests add a §5.7) — not repaired: deferred (D01).
- C04 (inherited supplier gaps) — not repaired: untouched text, written again as C01 of this report.

<details><summary>What was checked</summary>

The worker's automatic checks all passed at this head. I ran the dependency check again: it read 155 roadmaps and 802 edges and reported 0 problems, so no supplier is later in the merge order and there is no cycle. I ran the section check again: `sections: 0 finding(s) against 15e52f010100`. `Suggested.lean`, which did not change since `83bf1ce`, elaborates with `sorry` warnings only (10), exit 0. The title and the description were read against this head: the description's account of this folder (§5.7 with its Lean statement and import, the References entry, the Downstream consumers entry, nothing else) is what the change against the base shows, the order against the two other pull requests that add a §5.7 is stated, and outside the three roadmap folders the pull request changes nothing. Not verifiable: the Princeton edition of the cited book was not opened; the README cites the page numbers of arXiv:1509.02588v7 and says so.

</details>

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.7 bullet: overrings of `V` form a chain (Mathlib `ValuationSubring.linearOrderOverring`) | declaration opened; `ℤ_(p) ⊆ ℚ`; composite on `ℚ_p((t))` | `LinearOrder {S // A ≤ S}`, in namespace `ValuationSubring`; chains `ℤ_(p) ⊂ ℚ`; `V ⊂ ℚ_p[[t]] ⊂ ℚ_p((t))` | true, name and namespace right | none |
| §5.7 bullet: convex subgroups of `Γ_V` form a chain (Tau Ceti `TauCeti.ConvexSubgroup.le_total`) | declaration opened; `Γ = ℤ²` lexicographic; non-convex `2ℤ ⊆ ℤ` | `H₁ ≤ H₂ ∨ H₂ ≤ H₁` for a linearly ordered group, which `Γ_V` is; `1 ⊂ {(0,k)} ⊂ ℤ²`; `2ℤ`, `3ℤ` incomparable but not convex | true, name right | none |
| Downstream consumers: ValuationsOfOrderedFields uses §5.1 and §5.7 for `O_fin` in its 2.2 | consumer's 2.2 and its supplier contract read | 2.2(c), (d) cite §5.1 (composite, exact sequence with convex kernel, both stated in §5.1); route of 2.2(a), (b) cites §5.7 with `V = O_fin`; Needs: `§§5.1 and 5.7` | true | none |
| References entry **adh**: Lemmas 3.1.4, 3.1.5, p. 98; §3.4, p. 134 | arXiv v7 text at both places | 3.1.4 (ADH line 5296) and 3.1.5 (line 5301) under running head "98"; coarsening by `Δ` (line 7425) under running head "134"; same locators as §5.7 | true | none |

The rows for the untouched statements stand as in the previous review, of `83bf1ce`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | (no other roadmap) | — | — | its `*Needs:*` line, unchanged, cites §5.1 of this roadmap, Mathlib and Tau Ceti only; no supplier edge |

- Source locators checked against the text: 3 (ADH Lemmas 3.1.4 and 3.1.5, printed p. 98; §3.4, printed p. 134). None of the seeded sample (§§0.3, 1.2, 1.4, 1.5, 2.2, 2.9, 2.10, 3.1, 3.2, 4.1, 4.4, 5.1, 5.4, 6.1, 6.5) lies in the changed passages; §5.1 was read where the new consumer entry describes it. The README flags no locator as unverified.
- Library declarations opened at the pins: Mathlib `ValuationSubring.linearOrderOverring` (`Mathlib/RingTheory/Valuation/ValuationSubring.lean`); Tau Ceti `TauCeti.ConvexSubgroup.le_total` (`TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`).
- Cross-roadmap citations resolved: 1 consumer entry (ValuationsOfOrderedFields 2.2 and its `From TauCetiRoadmap.LocalFieldsRamificationPartII` contract, at this head); it is a consumer and no supplier edge.
- Change against the base: 63 insertions, 0 deletions in this folder; no heading removed, no layer removed or retitled; one Lean declaration added; no unit changes fingerprint.
- Automatic checks: all passed; dependency check `0 problem(s)`; section check `0 finding(s)`; elaboration `sorry` warnings only (10), exit 0.
- Pull request text: title and description read against this head; no sentence contradicted, no change of this folder unstated.
- Filed text: none found.

Overlap check: read DefectOfValuedFields, RamificationOfCompleteDiscretelyValuedFields, AdicCoefficientsAndComparisonsPartII; nothing shared. Of the five other open pull requests that change this roadmap, three merge cleanly with this head and two conflict with it (D01), the order being stated in the description.

Source independence: changed passages only; 3 passages compared with 1 source (the chain bullet, the consumer entry and the References entry against ADH Lemmas 3.1.4–3.1.5 and §3.4), none shared; largest share of the change's locators ADH, 3 of 3; contents not compared (no layer added, removed or reordered).

Research link: §5.7 is the classical correspondence between the overrings of a valuation ring, the convex subgroups of its value group and its prime ideals (Aschenbrenner, van den Dries and van der Hoeven 2017, Lemmas 3.1.4–3.1.5, read), which ValuationsOfOrderedFields 2.2 builds on; the roadmap develops the ramification theory of Temkin (2017) and Kuhlmann–Pank–Roquette (1986), per the README.

Scope: mainstream mathematics — §5.7 is Krull's overring–convex-subgroup correspondence, stated in Aschenbrenner–van den Dries–van der Hoeven, Annals of Mathematics Studies 195, Princeton University Press, 2017 (arXiv v7 read; its preface thanks its Princeton editor); needed by Layer 5's coarsening chains and the consumer; no cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The Princeton edition of ADH (2017) was not opened; the README cites the page numbers of arXiv:1509.02588v7 and names that version.

## Source issues

- none

## For the human reviewers

- none
