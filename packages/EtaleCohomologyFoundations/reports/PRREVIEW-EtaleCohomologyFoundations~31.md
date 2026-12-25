# Review of EtaleCohomologyFoundations (pull request #8113 at a6d41fb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `e30fd47`. The only change to this folder is the supplier addition §F.2.8 (proper excision); I recomputed its statement, its stalkwise route and its three Checks, read its Stacks locators, resolved its needs, checked its placement and its use by TwistedBundlesAndHermitianPencilsPartIII, and read the pull request's text against the head. Accepted with no findings. There are three small corrections, none blocking (a loose paraphrase of the Stacks hypothesis in §F.2.8, description sentences about AdicEtaleGeometry that the head contradicts, and an ownership point in untouched text of another roadmap) and two format notes. One fact is left for the human reviewers.

## C01 — §F.2.8 describes its Stacks case as a blow-up "along a closed subscheme of finite type", but the Stacks lemmas require the centre to be cut out by a quasi-coherent ideal of finite type

Every closed immersion is of finite type, so read literally the sentence says the two lemmas cover every blow-up; a reader who follows the locator finds a narrower hypothesis. Lemmas 59.105.1 (tag 0EW5) and 59.105.2 (tag 0EW3) of the Étale Cohomology chapter both take `Z ⊂ X` cut out by a quasi-coherent ideal of finite type, with its blow-up square (stacks-0F1P lines 10951–10952 and 10988–10990). The statement of §F.2.8 is unaffected: it is more general, and its route does not use the lemmas. The last sentence of the route (lines 943–944) would be right as: "The case of a blow-up along a closed subscheme cut out by a quasi-coherent ideal of finite type is Stacks, Étale Cohomology, Lemmas 0EW5 and 0EW3."

## C02 — The description says the pull request changes AdicEtaleGeometry's `Suggested.lean`, but at this head it changes only that folder's README

A reader of the description expects a rewritten Lean file in a supplier's folder and finds none, and cannot tell from the text which folders change beyond an added section. The Validation paragraph says the files changed outside the roadmap's folder are "only AdicEtaleGeometry's README and `Suggested.lean`, whose change goes beyond a supplier addition", and an earlier paragraph describes new imports and restated declarations in that file. Against the merge base the pull request changes six files: the three files of TwistedBundlesAndHermitianPencilsPartIII, and the READMEs of AdicEtaleGeometry (41 added lines, the section A1.17), EtaleCohomologyFoundations (34 added lines, §F.2.8) and SchemeAndStackFoundations (77 added lines). AdicEtaleGeometry's `Suggested.lean` is the same at the head as at the merge base, where it already imports only Mathlib and Tau Ceti modules. The Validation sentence would read: "outside the roadmap's folder the pull request changes only the READMEs of AdicEtaleGeometry, EtaleCohomologyFoundations and SchemeAndStackFoundations, each by sections added at the end of a layer", and the paragraph on AdicEtaleGeometry's Lean file would go. What the description says of this folder ("Nothing else changes in EtaleCohomologyFoundations") is true.

## C03 — Untouched text: FiniteReductiveGroups §3.2 (c)–(d) restates results that §§F.2.5a and F.10.4a of this roadmap state

This is in `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups/README.md`, §3.2. Two roadmaps then own the same two results: the compact-support cohomology of a quotient by a finite group, and the perfectness of `RΓ_c(X, Λ)` over `Λ[Γ]` for a free action. This README's Downstream consumers says §§F.2.5a and F.10.4a supply them "to FiniteReductiveGroups 3.2", but that section states and proves (c) and (d) by routes of its own, and its *Needs:* line ("… F.2.5, F.2.7, F.3, F.4.5, F.10.4 …") cites neither section. A separate pull request would have (c) and (d) cite EtaleCohomologyFoundations §§F.2.5a and F.10.4a and keep the Lefschetz-number consequences, which are FiniteReductiveGroups' own. This pull request is not asked to change it.

## N01 — §F.2.8 calls `Rg_* Ri′_* i′^* g^*K = Ri_* Rg_E* g_E^* i^*K` (line 931) a base-change identification

The identification is the composition law for `g ∘ i′ = i ∘ g_E`; proper base change enters only the proof that the square is cartesian. "The identification given by `g ∘ i′ = i ∘ g_E`" would say so.

## N02 — Downstream consumers names no consumer of §F.2.8

A line such as "Section F.2.8 supplies proper excision to TwistedBundlesAndHermitianPencilsPartIII 17.4 and 18.2" would let a reader of this roadmap find where the section is used.

## Previous findings

- The previous review, of this same head, had no finding. Its C01, C02 (in the wording the description has now), C03, N01 and N02 are raised again above; the text they concern is as it was.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §F.2.8, square cartesian and long exact sequence | normalisation `ℙ¹ → Y` of a nodal cubic, `Z` the node, `ℤ/n`, `k = k̄`, also `p ∣ n` | `H⁰`: `ℤ/n → (ℤ/n)² → (ℤ/n)²`, image the diagonal, cokernel `ℤ/n`; `H¹(ℙ¹, ℤ/p) = 0` since `H¹(𝒪) = 0`; `H¹(Y) = ℤ/n` | holds; Check 1 true | none |
| §F.2.8, `Z = X` | any proper `g` | `E = X′`, `i = id`; two parallel edges are identities; `H^q(X) → H^q(X) ⊕ H^q(X′) → H^q(X′)` exact | holds | none |
| §F.2.8, `X′ = ∅` | hypothesis forces `Z` and `X` to have the same points | `K → i_*i^*K` an isomorphism by §F.0.4; square `K, 0, i_*i^*K, 0` cartesian | holds | none |
| §F.2.8, universal homeomorphism off `Z`, not an isomorphism | `x ↦ x^p` on `𝔸¹_k`, characteristic `p`, `Z = {0}`, `E = Spec k[x]/(x^p)`, `ℤ/n` | `H⁰`: kernel of `(a, b) ↦ a − b` is the diagonal; `g^*` bijective on `H¹`, `H¹(E) = 0` | exact | none |
| §F.2.8 route, stalk at `x̄ ∈ Z` | `X′_x̄ = E ×_Z x̄` | `(i_*i^*K)_x̄ = K_x̄`; both right-hand stalks are `RΓ(E_x̄, g^*K)` by §F.2.1 for `g` and `g_E`; two parallel isomorphisms | cartesian | none |
| §F.2.8 route, stalk at `x̄ ∉ Z` | fibre of `Spec k(t^(1/p)) → Spec k(t)`; general fibre | `Z`-corners have stalk `0` (`Z` closed); fibre universally homeomorphic to `Spec Ω`, so `RΓ = K_x̄` by §F.0.4 | cartesian | none |
| §F.2.8, Check 2 (`Z = ∅`) | normalisation of a cuspidal cubic | `E = ∅`, lower corners `0`; cartesian iff `K ≅ Rg_*g^*K`, which is §F.0.4 | true | none |
| §F.2.8, Check 3 | `X = 𝔸¹`, `X′ = Z = {0}`, `ℤ/n`; also `n = 1` | edge `Rg_*g^*K → Ri_*Rg_E*…` is the identity of `i_*ℤ/n`, so cartesian iff `K ≅ i_*i^*K`; stalks at `1` are `ℤ/n` and `0`; equal when `n = 1` | true, `n > 1` needed | none |
| §F.2.8, Stacks locator | Lemmas 59.105.1 (0EW5), 59.105.2 (0EW3) | Stacks: centre cut out by a finite-type quasi-coherent ideal, triangle and sequence for `D⁺` torsion; README: "closed subscheme of finite type" | locator right, hypothesis loose | C01 |
| §F.2.8, name of the identification | `g ∘ i′ = i ∘ g_E` | `Rg_*Ri′_* = Ri_*Rg_E*` and `i′^*g^* = g_E^*i^*` by composition; no exchange map | formula correct | N01 |
| §F.2.1 as §F.2.8 uses it | proper `g`, `g_E`; `K` torsion in `D⁺`; geometric point `x̄` | §F.2.1: every proper morphism, geometric-stalk form, no Noetherian or invertibility hypothesis | covers the use | none |
| Description, files changed outside the roadmap's folder | the pull request's diff against the merge base | six files; AdicEtaleGeometry: README only, 41 lines; its `Suggested.lean` unchanged | contradicted | C02 |
| FiniteReductiveGroups §3.2 (c)–(d) against §§F.2.5a, F.10.4a | statements side by side | same quotient and free-action results; *Needs:* cites §F.10.4, not §§F.2.5a, F.10.4a | two owners | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.2.8 | EtaleCohomologyFoundations §0.7 (this roadmap) | yes | yes | closed-immersion `i_*`, supports and the triangles, any ring, no Noetherian hypothesis |
| §F.2.8 | EtaleCohomologyFoundations §F.0.4 (this roadmap) | yes | yes | every universal homeomorphism; sheaves, stalks, cohomology and derived transport |
| §F.2.8 | EtaleCohomologyFoundations §F.2.1 (this roadmap) | yes | yes | every proper morphism, `D⁺` torsion, geometric-stalk form |

- Source locators checked against the text: 2, Stacks Étale Cohomology Lemmas 59.105.1 (0EW5) and 59.105.2 (0EW3), with the first lemma's proof (stacks-0F1P lines 10947–11001). The consumer's README gives the same locators.
- Library: no proper-excision or abstract-blow-up statement for étale cohomology in the pinned Mathlib or Tau Ceti (searched by object). `Suggested.lean` is unchanged and owes no declaration: the statement needs derived direct images the pins lack.
- Cross-roadmap citations resolved: the 14 lines on which TwistedBundlesAndHermitianPencilsPartIII cites §F.2.8 agree with the section. §F.7 of this roadmap (the blow-up formula for a smooth centre) is a different statement. No roadmap on `main` states étale proper excision: ArcTopologyAndDescent §1.3, MotivesAndAlgebraicCycles and GeneralAlgebraicKTheoryPartII treat abstract blow-up squares for h-, cdh- and K-theoretic descent.
- Record and placement: against the merge base no layer or item is removed or retitled, one section is added, no old line changes. §F.2.8 ends Layer EC.4 after §F.2.3, in its form; its id is the next free one after §F.2.7. It has a *Needs:* line, no record line, and adds no list line.
- Automatic checks: all passed. Dependency check: `depcheck: 133 roadmaps, 636 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e30fd475c4c3 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean` (unchanged): six `declaration uses sorry` warnings and nothing else.
- Seeded sample (§§0.5–0.11): none of it lies in changed or affected text; §0.7 was read for what §F.2.8 takes from it.
- Overlaps: another open pull request of the same author also changes this README; the description's shared-folder paragraph names it, and §F.2.8's lines are not among those it changes. SchemeAndStackFoundations §5.14 is added by two open pull requests: the second to merge renumbers its addition and its citations (the description says so).
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencilsPartIII 17.4 and 18.2 (the excision sequence), 5 clauses: `g` proper → §F.2.8; `Z` closed → §F.2.8; universal homeomorphism off `Z` → §F.2.8 hypothesis; `K = ℤ/n` torsion in `D⁺` → §F.2.8; long exact sequence with `E = Z ×_X X′` → §F.2.8.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves, LefschetzPencilsAndVanishingCycles (on `main`), AdicCoefficientsAndComparisons (open), and by object ArcTopologyAndDescent, EtaleDualityAndPerverseSheavesPartII and MotivesAndAlgebraicCycles; none states proper excision for étale cohomology, whose owner is this roadmap. The quotient and free-action results are shared with FiniteReductiveGroups §3.2; their owner should be this roadmap (C03).

Source independence: changed passages only; 5 passages (§F.2.8's statement, route and three Checks) compared with 1 source (Stacks, Étale Cohomology §59.105), none shared beyond the forced phrase about stalks at a geometric point; largest share of locators the Stacks Project, about 100 of about 250; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds the étale foundations of SGA 4 (Artin–Grothendieck–Verdier, 1972–73), SGA 4½ (Deligne, 1977) and Bhatt–Scholze (2015) on which Deligne's Weil I (1974) and Weil II (1980) rest; §F.2.8 is the proper excision of the Stacks Project, Étale Cohomology §59.105. Rests on the README's references and the Stacks text read.

Scope: mainstream mathematics — §F.2.8 is proper excision for torsion étale cohomology, stated for blow-up squares in the Stacks Project (not refereed; Lemmas 0EW5, 0EW3, read); the headline targets rest on SGA 1 (Springer LNM 224, 1971, verified in its edition's front matter) and SGA 4 (Springer LNM 269, 270, 305; not opened).

## Filed text

Filed text: none found.

## Not verifiable

- SGA 4: no text is held (its citation is settled as uncertified). §F.2.8 cites no SGA locator; SGA 4 enters only the venue in the Scope line.

## Source issues

- none

## For the human reviewers

- §F.2.8 is stated for every proper `g` that is a universal homeomorphism off `Z`, with no finite-type condition on the ideal of `Z`. Its one locator, Stacks Lemmas 0EW5 and 0EW3, covers blow-ups along finite-type ideals; the rest is the section's own stalkwise route.
