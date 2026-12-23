# Review of EtaleCohomologyFoundations (pull request #8113 at a6d41fb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `e30fd47`. The only change to this folder is a supplier addition, §F.2.8 (proper excision). I checked its statement, route, three Checks, Stacks locators, needs and placement, how TwistedBundlesAndHermitianPencilsPartIII uses it in 17.4 and 18.2, and the pull request's text. Accepted with no findings. There are three small corrections, none blocking: the Stacks hypothesis is paraphrased loosely in §F.2.8, a validation sentence in the description is wrong, and the ownership point about FiniteReductiveGroups deferred from an earlier review, which sits in untouched text. There are also two format notes. One fact is left for the human reviewers.

## C01 — §F.2.8 describes its Stacks case as a blow-up "along a closed subscheme of finite type", but Stacks requires the centre to be cut out by a quasi-coherent ideal of finite type

Every closed immersion is of finite type, so taken literally the sentence says the Stacks lemmas cover every blow-up. A reader who follows the locator finds a narrower hypothesis. Lemma 59.105.1 (tag 0EW5) and Lemma 59.105.2 (tag 0EW3) of the Étale Cohomology chapter both take `Z ⊂ X` "cut out by a quasi-coherent ideal of finite type" and its blow-up (stacks-0F1P lines 10951–10952 and 10988–10990). The section's own statement is unaffected: it is more general, and its route does not use those lemmas. The last sentence of the route (lines 943–944) would be right as: "The case of a blow-up along a closed subscheme cut out by a quasi-coherent ideal of finite type is Stacks, Étale Cohomology, Lemmas 0EW5 and 0EW3."

## C02 — The description says the diff outside the roadmap's folder has no path, but the pull request changes three supplier folders, this one among them

A pull request may change nothing outside its roadmap's folder except supplier additions, which are reviewed as part of the work, so a reader needs to know exactly which other folders it touches. The Validation paragraph ends by saying that the diff outside the roadmap's folder holds no file at all. Two paragraphs earlier, the description names `TauCetiRoadmap/AdicEtaleGeometry`, `TauCetiRoadmap/EtaleCohomologyFoundations` and `TauCetiRoadmap/SchemeAndStackFoundations` as supplier additions. Against `main`, the pull request changes the README of each of the three. A reader can't tell which of the two sentences to trust. Would read: "the diff outside the roadmap's folder is the three supplier additions named above, and nothing else."

## C03 — Untouched text: FiniteReductiveGroups §3.2 (c)–(d) restates results that §§F.2.5a and F.10.4a of this roadmap state

This is in `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups/README.md`, §3.2. As a result, two roadmaps own the same two results: the isomorphism `Hⁱ_c(X/Γ) ≅ Hⁱ_c(X)^Γ`, and the perfectness of `RΓ_c(X, Λ)` over `Λ[Γ]` for a free action. This README's Downstream consumers says §§F.2.5a and F.10.4a supply them "to FiniteReductiveGroups 3.2". That section, however, states and proves (c) and (d) with routes of its own, and its *Needs:* line ("… F.2.5, F.2.7, F.3, F.4.5, F.10.4 …") cites neither section. A separate pull request would have (c) and (d) cite EtaleCohomologyFoundations §§F.2.5a and F.10.4a, and keep the Lefschetz-number consequences, which are FiniteReductiveGroups' own. This pull request is not asked to change it.

## N01 — §F.2.8 calls the identification `Rg_* Ri′_* i′^* g^*K = Ri_* Rg_E* g_E^* i^*K` (line 931) a base-change identification

The identification comes from `g ∘ i′ = i ∘ g_E`: direct and inverse images compose. No base-change theorem enters the construction of the square, only the proof that it is cartesian. "The identification given by `g ∘ i′ = i ∘ g_E`" would stop a reader looking for proper base change at that point.

## N02 — Downstream consumers names no consumer of §F.2.8

One line there would let a reader of this roadmap find where the section is used, for example "Section F.2.8 supplies proper excision to TwistedBundlesAndHermitianPencilsPartIII 17.4 and 18.2."

## Previous findings

- R01, deferred as D01: not repaired. It lies outside this change, in FiniteReductiveGroups §3.2, whose *Needs:* line still reads "EtaleCohomologyFoundations §§0.8, F.0.2 (finite étale torsors), F.2.5, F.2.7, F.3, F.4.5, F.10.4". It is raised as C03, an untouched-text remark.
- C01 and C02 of the previous review: both concerned the description of the pull request that added §§F.2.5a and F.10.4a. That pull request has merged (both sections are on `main` at the merge base), so neither applies to this pull request's text.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §F.2.8, square cartesian and long exact sequence | normalisation `ℙ¹ → Y` of a nodal cubic, `Z` the node, `ℤ/n`, `k = k̄`, every `n` including `p ∣ n` | `H⁰`: `ℤ/n → (ℤ/n)² → (ℤ/n)²`, image the diagonal; `H¹(ℙ¹, ℤ/n) = 0` (Artin–Schreier when `n = p`); `H¹(Y) = ℤ/n` | holds; Check 1 true | none |
| §F.2.8, `Z = X` | any proper `g` | `E = X′`, `i = id`; edges `K → K` and `Rg_*g^*K → Rg_*g^*K` are identities; `H^q(X) → H^q(X) ⊕ H^q(X′) → H^q(X′)` exact | holds | none |
| §F.2.8, `X′ = ∅` | hypothesis forces `|Z| = |X|` | `i` a nil-immersion; `K → i_*i^*K` an isomorphism by §F.0.4; square `K, 0, i_*i^*K, 0` cartesian | holds | none |
| §F.2.8, universal homeomorphism off `Z` that is not an isomorphism | `x ↦ x^p` on `𝔸¹_k`, characteristic `p`, `Z = {0}`, `E = Spec k[x]/(x^p)`, `ℤ/n` | `H⁰`: kernel of `(a, b) ↦ a − b` is the diagonal `= H⁰(𝔸¹)`; `H¹`: `g^*` bijective, `H¹(E) = 0` | exact | none |
| §F.2.8 route, stalk at `x̄ ∉ Z` | `Spec k(t^{1/p}) → Spec k(t)`, finite, `Z = ∅` | geometric fibre universally homeomorphic to `x̄`, `RΓ = K_x̄`; the two absolute Galois groups agree | holds | none |
| §F.2.8 route, stalk at `x̄ ∈ Z` | `X′_x̄ = E ×_Z x̄` | both stalks are `RΓ(E_x̄, g^*K)` by §F.2.1's geometric-stalk form; `(i_*i^*K)_x̄ = K_x̄` | holds | none |
| §F.2.8, Check 2 (`Z = ∅`) | normalisation of a cuspidal cubic, proper universal homeomorphism | `E = ∅`, `Z`-corners `0`; `K ≅ Rg_*g^*K` since exact `g_*` inverts `g^*` (§F.0.4) | true | none |
| §F.2.8, Check 3 | `X = 𝔸¹`, `X′ = Z = {0}`, `ℤ/n`; also `n = 1` | opposite edge is the identity of `i_*ℤ/n`; stalks at `1` are `ℤ/n` and `0`; at `n = 1` both `0`, hence `n > 1` | true | none |
| §F.2.8, Stacks locator | Lemmas 59.105.1 (0EW5), 59.105.2 (0EW3) | Stacks: centre cut out by a finite-type quasi-coherent ideal, its blow-up, triangle and sequence; README: "closed subscheme of finite type" | locator right, hypothesis paraphrased loosely | C01 |
| §F.2.8, name of the identification | `g ∘ i′ = i ∘ g_E` | `Rg_*Ri′_* = R(gi′)_* = R(ig_E)_* = Ri_*Rg_E*`; `i′^*g^* = g_E^*i^*`; no base-change map | formula correct | N01 |
| §F.2.1, as §F.2.8 uses it | `x̄ → X`, `K′ = g^*K` torsion in `D⁺`; `f = id` of `Spec Ω` | `(Rg_*K′)_x̄ = RΓ(X′_x̄, K′)`; `RΓ(Spec Ω, L) = L_x̄ = L` | covers both uses | none |
| Description, Validation: no file changed outside the roadmap's folder | the pull request's diff against `main` | three READMEs outside the PartIII folder change: AdicEtaleGeometry, EtaleCohomologyFoundations, SchemeAndStackFoundations | contradicted | C02 |
| FiniteReductiveGroups §3.2 (c)–(d) against §§F.2.5a, F.10.4a | statements side by side | same quotient isomorphism and free-action perfectness; *Needs:* cites §F.10.4, not §§F.2.5a, F.10.4a | two owners | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.2.8 | EtaleCohomologyFoundations §0.7 (this roadmap) | yes | yes | pseudofunctor `f^* ⊣ Rf_*` with units and mates; closed-immersion `i_*` and supports |
| §F.2.8 | EtaleCohomologyFoundations §F.0.4 (this roadmap) | yes | yes | every universal homeomorphism, no Noetherian hypothesis; sheaf, cohomology and derived transport |
| §F.2.8 | EtaleCohomologyFoundations §F.2.1 (this roadmap) | yes | yes | every proper morphism, `D⁺` torsion, geometric-stalk form, no Noetherian or invertibility hypothesis |

- Source locators checked against the text: 2, Stacks Étale Cohomology Lemmas 59.105.1 (0EW5) and 59.105.2 (0EW3), with the section's introduction 0EW4 and both proofs (stacks-0F1P lines 10947–11001). The consumer's README gives the same two locators.
- Library: no proper-excision or abstract-blow-up statement in the pinned Mathlib or Tau Ceti (searched by object). `Suggested.lean` is unchanged, and §F.2.8 needs a derived direct image that the pins lack, so no declaration is owed.
- Cross-roadmap citations resolved: all 14 lines on which TwistedBundlesAndHermitianPencilsPartIII cites §F.2.8 match the section as written. They are in Conventions (iv), 17.4, 18.1, 18.2, Layer 1's Dependencies, Downstream consumers, Scope and ownership, and the supplier contracts. ArcTopologyAndDescent §§1.3–1.4 and PrismaticCohomology §2.0 on `main` state the h-criterion and arc-descent, not étale proper excision. No other open pull request adds an §F.2.8 here.
- Record and placement: against the merge base, 0 layers or items are removed or retitled, 1 section is added and no old line changes. §F.2.8 ends Layer EC.4 after §F.2.3, in its form (a `###` heading with a bold label). Its number is the next free F.2 id after §F.2.7. It has a *Needs:* line and no record line, and adds no list line.
- Automatic checks: all passed. Dependency check: `depcheck: 90 roadmaps, 368 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e30fd475c4c3 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean` (unchanged): six `declaration uses sorry` warnings and nothing else; the eight signatures show no lost binder.
- Seeded sample (§§0.5–0.11): none of it falls in changed or affected text. I read §0.7 only for what §F.2.8 takes from it.
- Overlaps: #3027 also changes this README. A test merge shows its head conflicts with `main` itself in §§F.2.5a and F.10.4a and in the consumer list, not in §F.2.8's lines, so this file needs no order between the two pull requests.
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencilsPartIII 17.4 (a)–(c) and 18.2 (the excision square), 5 clauses: `g` proper → §F.2.8 hypothesis (17.4's `g`, 18.2's `f`); `Z` closed → §F.2.8 (17.4: `Y ∖ U` reduced; 18.2: `∂Q ∪ (Q ∖ V)`); universal homeomorphism off `Z` → §F.2.8 (17.4: over `U`; 18.2: an isomorphism over `Q ∖ Z`); `K = ℤ/n` in `D⁺`, torsion → §F.2.8; the long exact sequence with `E = Z ×_Y X` → §F.2.8.

Overlap check: read ArcTopologyAndDescent and PrismaticCohomology (on `main`, found by object), EtaleDualityAndPerverseSheaves, ClassicalAdicEtaleCohomology, LefschetzPencilsAndVanishingCycles and InverseGaloisAndArithmeticFundamentalGroups (on `main`), and AdicCoefficientsAndComparisons (open). None states proper excision for étale cohomology, so its owner is this roadmap, which is earlier than all of them. The quotient and free-action results are shared with FiniteReductiveGroups §3.2, and their owner should be this roadmap (C03).

Source independence: changed passages only. 5 passages (§F.2.8's statement, route and three Checks) were compared with 1 source (Stacks, Étale Cohomology §59.105, Lemmas 0EW5 and 0EW3 and their proofs). Nothing is shared beyond the forced phrase "on stalks at a geometric point" (7 words). The largest share of locators is the Stacks Project's, about 100 of about 250 source mentions. Contents were not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds the étale foundations of SGA 4 (Artin–Grothendieck–Verdier, 1972–73), SGA 4½ (Deligne, 1977) and Bhatt–Scholze (2015) on which Deligne's Weil I (1974) and Weil II (1980) rest. §F.2.8 is the proper excision of the Stacks Project, Étale Cohomology §59.105, whose second proof derives it from ph-descent. This rests on the README's references and the Stacks text I read.

Scope: mainstream mathematics — §F.2.8 is proper excision for torsion étale cohomology, stated for blow-up squares in the Stacks Project (not refereed; Lemmas 0EW5, 0EW3, read); the headline targets rest on SGA 1 (Springer LNM 224, 1971, verified in its edition's front matter) and SGA 4 (Springer LNM 269, 270, 305; not opened).

## Filed text

Filed text: none found.

## Not verifiable

- SGA 4: no text is held (its citation is settled as uncertified). §F.2.8 cites no SGA locator; I used SGA 4 only for the venue in the Scope line, which I did not open.
- Bhatt–Scholze's venue (Astérisque 369, 2015) is taken from the README's references; the author's PDF I hold does not print it.

## Source issues

- none

## For the human reviewers

- §F.2.8 is stated for every proper `g` that is a universal homeomorphism off `Z`, with no finite-type condition on the ideal of `Z`. Its one locator, Stacks Lemmas 0EW5 and 0EW3, covers blow-ups along finite-type ideals; the rest is the section's own stalkwise route.
