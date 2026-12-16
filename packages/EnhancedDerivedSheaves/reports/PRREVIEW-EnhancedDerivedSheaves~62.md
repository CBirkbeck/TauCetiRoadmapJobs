# Review of EnhancedDerivedSheaves (pull request #6552 at 9f432d3)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 6 lines changed since `45a2268`, and of the pull request's title and description. The new contractibility argument in the proof route of §E2.10 is correct and uses only §E0.4's definition, and the three list entries that record §E2.10 are true; the description states the change to this folder as the head has it. There is no finding. Two small corrections and one format note remain, all in text this change does not touch and carried from the previous review; none blocks, and nothing is left for a human to decide.

## C01 — Untouched text: README, Layer E5:spectra-comparison, *Needs:* of the concrete-towers comparison (line 1971) places *completeSheaf* under E4.2, but it is a target of E4.1

A reader who looks in §E4.2 for *completeSheaf* does not find it: it is stated inside §E4.1, and §E4.2 opens later. "E4.1 (*completeSheaf*); E4.2 (*regularIdeal_quotients*)" would be right. The line is the same on `main`; it is for a separate pull request.

## C02 — Untouched text: the module docstring of `Suggested.lean` (lines 53 and 74–77) names the stability predicate and limits and colimits inside a quasicategory as missing carriers, and the pinned Tau Ceti has them

At the pin there are `SSet.IsStable` (`TauCeti/AlgebraicTopology/Quasicategory/Stable.lean`), `SSet.slice.IsLimit` and `SSet.coslice.IsColimit` (`TauCeti/AlgebraicTopology/Quasicategory/Limit/Basic.lean`), and `SSet.HasLimitsOfSize` and `SSet.HasColimitsOfSize` (`TauCeti/AlgebraicTopology/Quasicategory/HasLimits.lean`). The bar and cobar statements may still not be statable, but then for another carrier; naming the carrier that is really missing would make the sentence true. The docstring is the same on `main`; it is for a separate pull request.

## N01 — §E2.10 could name Tau Ceti's `SSet.catInfty` as its carrier

The consumer's §10.1 writes its presheaf as valued in Tau Ceti's `SSet.catInfty`, and §E3.5 of this README names it too, while §E2.10 (line 2643) reaches `Cat∞` only through §E0.5; naming the declaration in the section's first sentence would let a reader match the two.

## Previous findings

The previous report had no finding (no R01); its small corrections and its format note are accounted for here.

- C01 (poset contractibility cited to §E0.4) — repaired: "Fix W₀ in P: the inequalities `V ∩ W₀ ≤ V` and `V ∩ W₀ ≤ W₀` are natural in V … restriction to W₀ is a homotopy inverse of the constant maps `Z → Fun(K, Z)`, which is §E0.4's definition."
- C02 (the roadmap's lists do not record §E2.10) — repaired: "Section E2.10 also uses `GeneralizedCohomology` G2.11 (the marked categorical model and pointwise Kan extensions)"; a Downstream consumers line for `WrappedFukayaCategoriesDictionary` (§§10.1, 10.3); a supplier-table row for G2.11 with user E2.10.
- C03 (*completeSheaf* placed under E4.2) — not repaired: "E4.2 (*regularIdeal_quotients*, *completeSheaf*)". Untouched text; C01 above.
- C04 (docstring names carriers the pin has) — not repaired: "lack colimits and limits inside a quasicategory … and the stability predicate". Untouched text; C02 above.
- N01 (`SSet.catInfty` not named in §E2.10) — not repaired: "The ∞-category `Cat∞` (§E0.5) is presentable in the sense of §E0.8". N01 above.

## Verified sound

| Statement | Instances tried | Values computed (README side / independent side) | Result |
| --- | --- | --- | --- |
| Skyscraper is a sheaf at x ∈ U (route of §E2.10, line 2647): nerve of `Pᵒᵖ` weakly contractible | P = opens of S containing x, S a covering sieve of U | P nonempty (S covers U ∋ x), closed under ∩ (sieves are downward closed) / limit of the constant diagram D over `Pᵒᵖ` has `Map(T, lim) = Fun(K, Map(T, D))`, a Kan-complex test as §E0.4 asks | holds |
| The two homotopies | m(V) = V ∩ W₀ on P and on `Pᵒᵖ` | `m ≤ id` and `m ≤ const W₀`, both natural: zigzag id ← m → const on P, reversed on `Pᵒᵖ` / each gives `K × Δ[1] → K` | holds |
| Homotopy inverse | Z Kan, ev = restriction to W₀ | `ev ∘ const = id_Z` exactly; `const_{W₀}^* = const ∘ ev`; `id^* ~ m^* ~ const_{W₀}^*` in the Kan complex `Fun(Fun(K,Z), Fun(K,Z))`, one homotopy reversed / matches `SSet.IsWeaklyContractible` | holds |
| Hypotheses are needed (negative controls) | P = two incomparable points; P = ∅; Z = two points | `Fun(K, Z) = Z × Z`: 4 components against 2 / `Fun(∅, Z) = Δ[0]` against Z = ∅, no inverse | closure under ∩ and nonemptiness both used, both hold for P |
| No least element needed | P = neighbourhoods of 0 in ℝ inside a sieve | no minimum, so no single contraction to a point / the two-step zigzag through W₀ still applies | holds; the case the old citation missed |
| Layer E2 Dependencies, added sentence (line 2666) | *Needs:* of §E2.10 | names G2.11 / *Needs:* line 2649 cites GeneralizedCohomology §G2.11; left Kan extension from G2.11, right from §E3.1 | true |
| Downstream consumers, added line (line 3074) | consumer §§10.1, 10.3 at this head | §10.1 sheafifies `μsh^pre` with E2.10 and lists it in *Needs:* / §10.3 takes the stalk `(μsh_L)_p` | true |
| Supplier table, added row (line 3234) | G2.11 on main | marked models, `Cat∞`, derived Kan extensions of model diagrams under "2.11 Enriched, quasicategorical and monoidal foundations (G2.11)" / folder unchanged by this pull request | true |

Rows for the untouched statements stand as in the previous review, of `45a2268`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §E2.10 (proof route, Layer E2 Dependencies, supplier table) | GeneralizedCohomology §G2.11 | yes, on main; that folder is unchanged by this pull request | yes: the marked categorical model with its comparison with `Cat∞`, and Kan extensions of model diagrams | already a supplier of this roadmap (E5:presentability.5) |

- The change since `45a2268`: 4 insertions and 2 deletions in the README, all inside the proof route of §E2.10, the Layer E2 Dependencies (a sentence at their end), Downstream consumers (one line) and the supplier table (one row). No statement, Check, heading, layer or Lean declaration changes; no old line changes except by the sentence appended to the Dependencies.
- Source locators: none added or changed; the seeded sample (§§0.1–0.4) lies outside the changed passages.
- Library declarations opened at the pin: `SSet.IsWeaklyContractible` and `SSet.IsWeaklyContractible.of_homotopy` (`TauCeti/AlgebraicTopology/SimplicialSet/WeaklyContractible.lean`): the class asks for a homotopy inverse of `constMaps K Z` for every Kan complex Z, which is what the new argument produces.
- Cross-roadmap citations resolved: GeneralizedCohomology §G2.11 on main; WrappedFukayaCategoriesDictionary §§10.1 and 10.3 at this head.
- Automatic checks: the worker's all passed. Dependency check: `depcheck: 1 roadmaps, 1 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else; the file is unchanged since `45a2268`.
- Pull request text: the title names the roadmap the pull request adds. The description says that it adds that roadmap, that it makes supplier additions to DGAInfinity and to this folder, and for this folder names the new section E2.10, the sentence in the Layer E2 Dependencies, the consumer line and the supplier-table row, "nothing else in those folders changes": the diff against `main` (20 insertions, 1 deletion, one heading added, no Lean declaration changed) shows exactly these. Outside the three roadmap folders the diff is empty, as it says.
- Overlaps: as in the previous review; no id dropped, no other pull request or board package adds an E2.10; of the open pull requests that change this roadmap only the E1.6 revision conflicts, and it does not touch Layer E2's end.

Overlap check: read QuasicoherentSheavesOnPrestacks, PresentableNCategories (open), DerivedModuleAlgebra, AnalyticStacks, SolidAnalyticRings (main), as the previous review did; the change adds no object; nothing shared.

Source independence: changed passages only: 1 passage (the contractibility argument) compared with 1 source (HTT §4.1.1, which §E0.4 cites for the definition); none shared, the argument is the roadmap's own. No locator added; contents not compared, since no layer is added, removed or reordered.

Research link: Layer E2 is the repleteness and hypercover-descent theory of Bhatt–Scholze (2013), and §E2.10 supplies the `Cat∞`-valued sheafification with which the consuming roadmap defines the Kashiwara–Schapira stack after Nadler–Shende. Rests on the README (its BS-proet locators) and on the consumer's README (its NS20 §6 citation).

## Not verifiable

- none

Automatic checks set aside as false positives: run again for this folder, the check for changes outside the folder counts the three files of WrappedFukayaCategoriesDictionary, which is the roadmap this pull request adds and so its own folder, not a change outside it.

## Source issues

- **Misprint** in HTT at Proposition 5.5.3.6, printed p. 467: the source puts the article "an" before "presentable ∞-category"; it should be "a presentable ∞-category"; affects nothing.

## For the human reviewers

- none
