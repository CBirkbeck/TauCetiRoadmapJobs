# Review of PadicHodgeTheory (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** An incremental re-review of 20 changed lines: accepted, with no finding, no small correction and no format note. The 20 lines are not a change of this pull request: they are `main`'s text, taken in by the merge of `main` (§3.8, with its list lines, which `main` gained meanwhile); the folder's own change against `main` is the same 22 inserted and 3 extended lines as before. Both small corrections of the previous review are repaired in the description. The citation of §§8.3–8.4 that remains in ReductiveGroupsPartIII is the deferred point D01, which stands. Nothing is left for a human beyond the final approval.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: the description's list "Roadmaps cited for the first time by a supplier" now has the entry "ShimuraVarieties (PadicHodgeTheory §8.5)".
- C02 — repaired: under "Sources" the description now says "PadicHodgeTheory §8.5 cites Kisin–Madapusi Pera–Shin (1.3.3) and Scholze–Weinstein, Propositions 14.8.1 and 14.9.3; both join its references."
- The previous report raised no finding. Its open point on `TauCetiRoadmap/ReductiveGroupsPartIII/README.md` (line 1715 at this head still cites "PadicHodgeTheory §§8.3–8.4") is deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.8, one faithful test representation suffices (text of `main`, merged in) | `G = GL₂`, `r = det`, `ρ = ⟨χ_ℓ⟩^s ⊕ ⟨χ_ℓ⟩^{−s}`, `s ∈ ℤ_ℓ ∖ ℤ` | `det ∘ ρ = 1`: unramified, de Rham. `ρ` at `ℓ`: Sen weights `±s ∉ ℤ`, not Hodge–Tate | faithfulness needed; agrees with the Check | none |
| §3.8, restriction detects geometricity, not semistability | `η` quadratic character of `ℚ(i)/ℚ`, `ℓ` odd | `η(I_2) = {±1}`: `(η(σ) − 1)¹ = −2 ≠ 0`, not unipotent. `η|G_{ℚ(i)} = 1`. `Ram η = {2}` finite, unramified at `ℓ`, so de Rham | consistent with the statement and the Check | none |
| §3.8, tensor stability runs one way | `η ⊗ η` | `η² = 1`, semistable, `η` not | consistent | none |
| §3.8, `E`-linear dual and tensor at `v ∣ ℓ` | `E/ℚ_ℓ` finite | `Hom_E(V,E) → Hom_{ℚ_ℓ}(V,ℚ_ℓ)`, `f ↦ Tr ∘ f`, bijective (trace form nondegenerate, equal `ℚ_ℓ`-dimensions `[E:ℚ_ℓ]·dim_E V`); `V ⊗_E W` quotient of `V ⊗_{ℚ_ℓ} W` | true | none |
| §3.8, Milne, Corollary 4.13 and Theorem 4.14, pp. 88–89 | cached text | Cor. 4.13 (p. 88): a comodule of dimension `n` embeds in `O(G)^n`. Thm 4.14 (pp. 88–89): from a faithful `V` by tensor, sum, dual, subquotient; proof through `O(GL_n) → O(G)` and `det^{−s'}`-pieces | locator and route as the README gives them | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file identical to `3c041af`; one `sorry` warning at line 70, no error | unchanged | none |

The rows for untouched statements stand as in the previous review, of `3c041af`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.8 | ArithmeticGaloisRepresentations §1.5 | yes (line 535, "Descent from `ℚ̄_ℓ`") | yes: descent of finitely many objects and maps to a finite coefficient field | text of `main` |
| §3.8 | ArithmeticGaloisRepresentations §2.2 | yes (line 1521) | yes: `I_L = I_K` for unramified `L/K`; ramification sets with `Ram(ρ ⊗ ρ') ⊆ Ram ρ ∪ Ram ρ'`, `Ram(ρ^∨) ⊆ Ram ρ` | text of `main` |
| §3.8 | ArithmeticGaloisRepresentations §2.10 | yes (line 2304) | yes: *GaloisRep.IsSemistable*, its potential form, preservation under restriction to `G_{F'}`, the Checks cited | text of `main` |
| §3.8 | ArithmeticGaloisRepresentations §5.13a | yes (line 3810) | yes: *GaloisRep.IsGeometric*, the `G`-valued form, the Checks cited | text of `main` |
| §3.8 | ReductiveGroups Layer 1 | yes (line 1410) | yes: regular representation, comodules, faithful representations as closed immersions | text of `main` |

- Changed passages: the 16 inserted and 4 extended lines since `3c041af` (§3.8 with its *Needs:* line and three Checks, one sentence each in the Layer 3 Dependencies, Scope and ownership, and the contracts "From ReductiveGroups" and "From ArithmeticGaloisRepresentations"). `git diff 3c041af origin/main` on the folder gives the same lines, and `git diff origin/main HEAD` on the folder still has seven hunks, all in Layer 8, the consumer and contract lists and the references: 22 insertions, 3 extensions. No layer, id or heading of `main` removed or retitled. Nothing outside `TauCetiRoadmap/` differs from `main`.
- The pull request's text, read in full as it stands on the pull request (65,953 characters): every sentence on this folder compared with this head. "51 README files and thirteen Lean files": 51 and 13 counted. §3.8 is `main`'s and needs no mention. No sentence contradicted, no change of this folder left unstated.
- Source locators checked against the text: 1 (milne line 3961–3995, printed pp. 88–89). Wording compared: the README's route is its own (no run of shared words beyond the formulas).
- Cross-roadmap citations resolved: 5 (table above); ArithmeticGaloisRepresentations at this head is identical to `main`.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 39 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` (line 70).
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared beyond what the earlier reviews record. The semistable and geometric predicates of §3.8 are owned by ArithmeticGaloisRepresentations §§2.10 and 5.13a and cited. No cited id is dropped by an open pull request and this one drops none. #4629 and #6712 conflict with this head in this README, but each already conflicts with `main`'s README there (at the contracts and at §3.8); with `main` merged into them, this pull request's own change merges with each without conflict (three-way merge of the file, base `main`). The description lists both under "Also changed by" with its rule (the second to merge is rebased on the first).
- The live head of the pull request is two commits past `1fc8d0f`; neither touches this folder.

Source independence: changed passages only; 1 passage compared with 1 source (milne), none shared. Largest share of the README's locators BC (Brinon–Conrad), 34 of about 160, as in the previous review. Arrangement not compared: no layer is added, removed or reordered.

Research link: §8.5 is the theorem of Blasius and Wintenberger (Blasius 1994) that Kisin–Madapusi Pera–Shin (2022) use in Proposition 1.3.7 to define crystalline tensors at mod-`p` points of Hodge-type Shimura varieties, after Kisin's integral models. This rests on the README's reference and on the text read in the earlier reviews.

Scope: mainstream mathematics — p-adic Hodge theory: Fontaine, Astérisque 295 (2004) and Serre, Astérisque 65 (1979), read on Numdam's title pages; Bhatt–Morrow–Scholze, Publ. Math. IHÉS 128 (2018), as Kisin–Madapusi Pera–Shin's bibliography gives it; Scholze–Weinstein, Annals of Mathematics Studies (title page). No cited work is the pull request author's.

## Not verifiable

- Blasius, *A p-adic property of Hodge classes on abelian varieties* (1994): no legal copy found (as in the previous reviews); its statement was read only through Kisin–Madapusi Pera–Shin.
- The seeded-sample targets (0.2, 1.1, 1.2, 2.2, 3.1, 3.6, 4.1, 4.5, 4.6, 6.4, 7.2, 7.3, 8.1, 8.3, 9.3) lie in text unchanged since the reviews that accepted it; no changed passage contains them, so this round did not read their locators again.

## Source issues

- none

## For the human reviewers

- none
