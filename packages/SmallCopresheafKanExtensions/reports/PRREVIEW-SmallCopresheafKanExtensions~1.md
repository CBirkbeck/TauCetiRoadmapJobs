# Review of SmallCopresheafKanExtensions (pull request #4989 at 15aa773)
**Verdict:** needs changes

**Summary.** Two findings concern missing generality: small copresheaves admit left Kan extensions without an ambient extension functor on all copresheaves, and the adjunction with restriction extends to every admissible functor between large bases. The conditional results stated here passed the mathematical checks, and the unchanged Lean module elaborates without warnings. There are four small corrections and three format notes. Mac Lane's text remains unavailable for source verification; that limitation is recorded for human reviewers.

## R01 (P2) — The ambient existence hypothesis excludes cases where the small-copresheaf Kan functor exists

The construction in §1.2 cannot serve general large bases: it requires extensions of copresheaves that are not small. In `TauCetiRoadmap/SmallCopresheafKanExtensions/README.md`, lines 15–21 assume “the ambient left Kan extension functor along L exists”; `Suggested.lean`, lines 100–117, requires `∀ F : C ⥤ Type w, Functor.HasLeftKanExtension L F`. Take C discrete on a type X that is not w-small and L : C → 1. An extension of the constant singleton copresheaf would give a w-small S and a unit X → S through which every function X → 2 factors. These functions separate points, so that unit is injective, contradicting the size of X. Nevertheless, a small copresheaf with presentation indexed by J extends to the small colimit of the target corepresentables indexed by that same J. In the discrete example its extension is the small disjoint union of its values.

Day–Lack, *Limits of small functors*, §2, pp. 3–4, and the paragraph preceding Proposition 3.3, p. 5 of arXiv:math/0610439v1, supply this unrestricted functoriality. Apply their presheaf formulation to Lᵒᵖ. State existence and smallness of Lan_L F for every small F and every L between the stated locally small bases, and construct P(C) → P(D) from these individual extensions. Keep the existing ambient lift as its comparison with `Functor.lan` when that functor exists. This removes a restriction on the central construction without changing the presentation theory supplied by SmallPresheaves.

## R02 (P2) — The adjunction with admissible restriction is missing for large sources

The supplier's restriction functor has no corresponding adjunction in the generality it supports. Section 2.1, `TauCetiRoadmap/SmallCopresheafKanExtensions/README.md`, line 29, and `smallDomainLanAdjunction`, `Suggested.lean`, lines 164–172, require C small. But SmallPresheaves §§3.1–3.2 (`TauCetiRoadmap/SmallPresheaves/README.md`, lines 49–55, same pull request) define admissibility and restriction for arbitrary locally small bases. For example, the identity on a large discrete C is admissible and induces the identity adjunction on P(C), yet §2.1 does not apply.

Day–Lack Proposition 3.3, p. 5, states that P(L) has a right adjoint exactly when the restrictions of target representables are small; that right adjoint is restriction. Applied to Lᵒᵖ, this is precisely the supplier's admissibility condition. State this general adjunction and criterion using the construction repaired in R01 and SmallPresheaves §§3.1–3.2. Retain the small-source statement as its corollary through SmallPresheaves §2.2. The supplier continues to own admissibility and restriction; this roadmap owns their adjunction with Kan extension.

## C01 — The references do not identify which passages support the four targets

None of §§1.1–2.2 attaches a locator to its claim. Di Liberti §2.2, the only section-level reference in `TauCetiRoadmap/SmallCopresheafKanExtensions/README.md`, line 55, defines small copresheaves and discusses completeness and admissible restriction; it does not state these Kan-extension results. Its Definition 2.2.4 and Propositions 2.2.10 and 2.2.14 are on pp. 7–8 of arXiv:2009.14145v3. Add Day–Lack §2 and Proposition 3.3 at the smallness and adjunction claims, explaining the opposite-category translation. Give a precise locator for the pointwise/filtered-colimit argument in §2.2, or explicitly identify its derivation from the named pinned declarations. Mac Lane Chapter X was not readable, so no assertion is made about a particular theorem in it.

## C02 — The small-source existence assumptions are redundant

Section 2.1 already proves existence from smallness, whereas §2.2, line 35, and `Suggested.lean`, lines 134, 185 and 230, ask for existence again. Under `C : Type w`, `[SmallCategory C]` and `[Category.{w} D]`, both `HasLeftKanExtension L F` and `HasPointwiseLeftKanExtension L F` are synthesized by `inferInstance` at the pin. The objects of the comma category are `Σ c, (L c ⟶ d)`, a w-small type. Present the small-source result without these extra conditions in the summary and §2.2; the Lean signatures can likewise use the inferred instances.

## C03 — Three compatibility statements are sanity checks rather than implementation targets

In `TauCetiRoadmap/SmallCopresheafKanExtensions/Suggested.lean`, lines 45–48, 120–123 and 142–143, `corepresentableHom_unit` is one application of `Functor.descOfIsLeftKanExtension_fac`, and both inclusion identities are `rfl`. Mark them as sanity checks, or keep their mathematical content as README Checks. Their present proofs already establish them; they do not need to become additional admitted targets.

## C04 — The core classification is missing

`TauCetiRoadmap/SmallCopresheafKanExtensions/metadata.toml`, line 1, contains only `topic = "math.CT"`. This roadmap develops category theory, so add `core = true` to make it available to workers selecting core mathematics.

## N01 — Use the project's mathematical typography

The README uses dollar delimiters and TeX commands throughout, including lines 3, 9 and 35. Render the same mathematics in Unicode or code spans.

## N02 — The Lean file is a shared implementation prototype rather than the prescribed acceptance test

`Suggested.lean`, line 3, imports another roadmap's module; lines 9–15 describe a prototype, and the declarations use `TauCetiRoadmap.SmallPresheaves`. Use the prescribed namespace `TauCetiRoadmap.SmallCopresheafKanExtensions` and a module docstring identifying the headline targets. The acceptance test should use pinned Mathlib/Tau Ceti imports and only the simple definitions its headline signatures need; identify any unavailable supplier carrier in that docstring instead of depending on another roadmap's module.

## N03 — A nontrivial Check would distinguish the comma convention and the filteredness hypothesis

For L : 1 → {0,1} selecting 0 in the discrete two-object category, Lan sends S to (S, ∅). Thus the image of the terminal object is (1, ∅), not (1,1), and `(L ↓ 1)` is empty. This would be a useful Check after §2.2; it agrees with Day–Lack Example 6.1, p. 10.

## Verified sound

The README's headline results are the corepresentable comparison (§1.1), preservation of smallness and the lift (§1.2), the small-source adjunction (§2.1), and filtered-comma left exactness (§2.2). All four have corresponding declarations. There are no admitted declarations to subject to the one-tactic probe; C03 records the three existing one-step proofs. Printing `#check @name` for all 19 declarations revealed no lost hypothesis needed by their bodies or conclusions. In particular the raw unit and restriction correctly discard the unused ambient-existence hypothesis, while the Kan constructions retain it.

In the table, BG is the one-object category of a group G, and h_c is C(c,−). S and T denote sets of sizes 2 and 3 where indicated. Comparisons involving a chosen Kan extension are understood through its canonical isomorphism.

| Statement | Instances tried | Left-side value | Right-side value | Result / change |
| --- | --- | --- | --- | --- |
| §1.1 corepresentable universal property | C = 1; L selects d₀ | Nat(D(d₀,−), G) = G(d₀) | Nat(1, G∘L) = G(d₀) | Agrees |
| `corepresentableUnit` | BG → 1, G = S₃ | Each of 6 arrows maps to ∗ | Unique arrow of 1 | Agrees; constant empty functor cannot receive this unit |
| `corepresentableHom` | BS₃ → 1 | Orbit [g] maps to ∗ | Singleton | Agrees |
| `corepresentableHom_unit` | BS₃ → 1 | g ↦ [g] ↦ ∗ | g ↦ ∗ | Agrees; C03 |
| `corepresentableInv` | BS₃ → 1 | ∗ ↦ [e] | Unique regular-action orbit | Agrees |
| `corepresentableInv_hom_id` | BS₃ → 1 | ∗ ↦ [e] ↦ ∗ | ∗ ↦ ∗ | Agrees |
| `corepresentableHom_inv_id` | BS₃ → 1 | [g] ↦ ∗ ↦ [e] = [g] | [g] ↦ [g] | Agrees |
| `corepresentableIso` | C = 1, D = discrete {0,1}, L selects 0 | Lan(1) = (1,∅) | D(0,−) = (1,∅) | Agrees; reversed Hom gives wrong values on non-discrete arrows |
| §1.1 variance | D = {0 → 1}, L selects 0 | Lan(1)(1) has 1 element | D(0,1) has 1; D(1,0) has 0 | Covariant convention fixed |
| `isSmallCopresheaf_lan` / §1.2 | Discrete 2 → 1; F = (S,T) | Lan F has 5 elements | Presentation has 2 + 3 generators | Small on both sides |
| `smallCopresheafLan` | Same example; component collapse S,T → 1 | Tagged union of size 5 maps to tagged union of size 2 | Ambient Lan acts by the same two tagged collapses | Objects and maps agree |
| `smallCopresheafLan_inclusion` | Same example | Underlying set has 5 elements; same tagged map | Ambient set has 5 elements; same tagged map | Definitional; C03 |
| §1.2 ambient-existence restriction | X large discrete → 1 | Lan(constant 1) would represent maps X → T by a small set | A small-support F has small sum Σₓ F(x) | Ambient hypothesis fails; R01 |
| `smallDomainLan` | Empty C → 1 | Unique source diagram maps to ∅ | Empty presentation gives ∅ | Agrees |
| `smallDomainLan_inclusion` | Empty C → 1 | Underlying set ∅ | Ambient Lan ∅ | Definitional; C03 |
| `smallDomainRestriction` | 1 → discrete {0,1}, selects 0 | Restriction of (S,T) is S, size 2 | Precomposition evaluates at 0, size 2 | Agrees |
| `smallDomainLanHomEquiv` | Same L; F has 2 elements, G=(3,4) | Hom((2,0),(3,4)) has 3²·4⁰ = 9 elements | Hom(2,3) has 9 elements | Agrees |
| `smallDomainLanAdjunction` / §2.1 | C empty; then C=D=1 | Hom(∅,G)=1; identity-unit component on 2 is id₂ | Hom(empty diagram,restriction)=1; identity-counit component is id₂ | Both triangles are identities |
| `smallDomainLanFullyFaithful` | L = id₁; F=G=2 | Lifted hom set has 4 elements | Ambient hom set has 4 elements | Agrees |
| §2.1 general admissible adjunction | L=id on large discrete X; F=G=2 supported at x | Hom(P(L)F,G) has 4 elements | Hom(F,L*G) has 4 elements | Admissible but excluded; R02 |
| §2.1 existence instances | Small C, hom universe w | Comma objects lie in `Type w` | Both Kan-existence instance goals close | Agrees; C02 |
| `evaluationIso` / §2.2 pointwise formula | 1 → discrete {0,1}, selects 0 | Evaluations of Lan S: S and ∅ | Colimits over singleton and empty comma categories: S and ∅ | Agrees, naturally in S |
| `lan_preservesFiniteLimits` / §2.2 | L=id₁; product 2×3; equalizer of id₂ and swap | Lan(product) has 6; Lan(equalizer) has 0 | Product of images has 6; equalizer has 0 | Agrees |
| `smallDomainLan_preservesFiniteLimits` | Same two finite limits | Lifted limiting vertices have 6 and 0 elements | Ambient limiting vertices have 6 and 0 elements | Full inclusion reflects these limits |
| §2.2 filteredness negative controls | BS₃ → 1 and BC₂ → 1; regular actions | Orbits of diagonal G×G have 6 and 2 elements | Product of orbit sets has 1 element | Comma categories not filtered; hypothesis excludes both |
| §2.2 terminal negative control | Empty C → 1 | Lan sends the source terminal diagram to ∅ | Target terminal object has 1 element | Empty comma not filtered; N03 |

All cross-roadmap prerequisites in changed sections resolve at this pull request's head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | SmallPresheaves §1.1 | Yes, README line 19 | Yes | Presentations, corepresentables, full subcategory |
| 1.2 | SmallPresheaves §2.1 | Yes, README line 33 | Yes | Small-colimit closure and inclusion |
| 2.1 | SmallPresheaves §1.1 | Yes, README line 19 | Yes | Full inclusion |
| 2.1 | SmallPresheaves §2.2 | Yes, README line 39 | Yes | Every copresheaf on a small base is small |

Source sample: all four requested sections were compared with Di Liberti §2.2, pp. 6–8. It supplies the central notion, not their Kan-extension statements. Day–Lack §2, pp. 3–4, and Proposition 3.3, p. 5, support the first three through opposites and the displayed proof route. The §2.2 filtered-comma statement was checked against pinned Mathlib and the computations above; Mac Lane Chapter X remains uncertified.

- Libraries: 13 principal declarations opened, including `Functor.lan`/`lanUnit`/`lanAdjunction`/`leftKanExtensionObjIsoColimit` (`Mathlib/CategoryTheory/Functor/KanExtension/Adjunction.lean`, lines 43, 50, 140, 74), `descOfIsLeftKanExtension_fac` (`Basic.lean`, line 193), full-subcategory inclusion/lift (`ObjectProperty/FullSubcategory.lean`, lines 61, 161), filtered-colimit finite exactness (`Limits/FilteredColimitCommutesFiniteLimit.lean`, line 334), and evaluation/reflection (`Limits/Preserves/FunctorCategory.lean`, line 223; `Limits/Preserves/Finite.lean`, line 234).
- Near-matches: Mathlib owns the presheaf Yoneda comparison (`Functor/KanExtension/Yoneda.lean`, lines 60–104 and 138–143); §1.1 uses native covariant functors and specifies its unit. `lanEvaluationIsoColim` and `lan_preservesFiniteLimits_of_flat` (`Functor/Flat.lean`, lines 293, 321) assume both bases small; §2.2 permits a large target. No pinned small-copresheaf lift was located.
- Elaboration: unchanged `Suggested.lean` exits 0 without warnings; all 19 elaborated signatures compared; two small-source existence probes close by `inferInstance`; no sorry, sorry'd data, or option override in this file.
- Automatic checks: three real form failures, addressed by N01–N02; no reported targeted-build, dependency or supplier-gap failure. Fresh dependency output: `depcheck: 152 roadmaps, 788 edges, 0 problem(s)`. No UPWARD or CYCLE. Section check unavailable.
- Scope/change checks: new folder, no removed record; exactly the three declared roadmap folders change; no conflicting revision, dropped supplier id or second copy reported. Title and description accurately describe this head's conditional prototypes.
- Filed text: none found.

Downstream use: corepresentable comparison and lift, 5 clauses: common hom/value universe → Conventions; small presentation → SmallPresheaves §1.1; corepresentable comparison → §1.1; colimit closure → SmallPresheaves §2.1; ambient lift → §1.2. The unrestricted large-source construction is the missing clause identified in R01.

Downstream use: small-source adjunction, 5 clauses: small C → Conventions; smallness of every source functor → SmallPresheaves §2.2; lifted Lan → §§1.2, 2.1; restriction → §2.1 and Mathlib whiskering; natural hom equivalence → §2.1 and `Functor.lanAdjunction`. The supplier's general admissible restriction has no general adjunction target here (R02).

Downstream use: left exactness, 5 clauses: small C → Conventions and §2.1; pointwise comparison → §2.2; filtered comma category → Mathlib `IsFiltered` (including nonemptiness, `Filtered/Basic.lean`, lines 112–115); commuting finite limits → `filtered_colim_preservesFiniteLimits_of_types`; reflection through inclusion → SmallPresheaves §1.1 and `preservesFiniteLimits_of_reflects_of_preserves`. The scratch signatures retain the filteredness hypothesis and the common hom universe.

Overlap check: all three supplied closest-roadmap lists are empty; read SmallPresheaves and AccessibleCopresheaves at #4989, AdjointFunctorsAndLocalizations at #5464, and the scope of FiniteTensorAndExactModuleCategories and PresentationsOfMonoidalCategories on main. SmallPresheaves owns the shared presentations, full subcategory and restriction; AccessibleCopresheaves owns accessibility and limit closure; this roadmap owns the Kan lift and its adjunction. The other three concern different categorical structures. Object searches over open/main roadmaps and board packages found no second owner of this ordinary small-copresheaf Kan lift.

Source independence: 9 passages compared with 2 sources (Di Liberti and Day–Lack), including all four sampled targets and five further prose/docstring passages; no expressive copying found. The longest shared normalized run was six ordinary mathematical words. The README has two bibliographic locators, one each to Di Liberti and Mac Lane. Di Liberti's contents were compared: the roadmap does not follow its ionad/topos sections; §1.2 needs §1.1, §2.1 needs §1.2, and §2.2 needs §2.1. Mac Lane's text and contents were unavailable.

Research link: Day–Lack (2007), §§2–3 and §6, develop functorial free cocompletion and preservation of limits. Di Liberti (2022), §2.2, uses small copresheaves in generalized ionads and their connection to topoi. These links rest on the sources read; the roadmap itself names the Kan functor as its end result.

Scope: mainstream mathematics — category theory; Day–Lack, Journal of Pure and Applied Algebra 210 (2007), and Di Liberti, the same journal 226 (2022), verified from publisher records; Mac Lane, Springer, second edition (1998), verified from publisher metadata. The targets belong to free cocompletion and Kan-extension theory.

Scope evidence: the [Day–Lack publisher record](https://www.sciencedirect.com/science/article/pii/S0022404906002635) and [Di Liberti publisher record](https://www.sciencedirect.com/science/article/pii/S0022404921001791) verify the journal venues; [Mac Lane's bibliographic record](https://link.springer.com/book/10.1007/978-1-4757-4721-8) identifies the academic publisher. Di Liberti, Mac Lane, Day and Lack do not match the supplied author handle Yonoha; no personal manuscript or personal formalization is cited. The lowest rung directly uses Mathlib's Yoneda and Kan APIs, with the shared presentation carrier supplied by SmallPresheaves. Thus field, published mathematics, personal-mathematics and library-fit tests pass; no maintainers' exception is needed.

## Not verifiable

- Mac Lane, *Categories for the Working Mathematician*, Chapter X: the source service classified the DOI as paywalled; its theorem locators, wording and contents were not checked.
- The section check is unavailable in this checkout; no substitute checker was written.

## Source issues

- none

## For the human reviewers

- **Not tested.** Mac Lane Chapter X is one of the README's two equally represented references. Its text and contents were unavailable, so source wording and arrangement were checked only against the accessible articles.
