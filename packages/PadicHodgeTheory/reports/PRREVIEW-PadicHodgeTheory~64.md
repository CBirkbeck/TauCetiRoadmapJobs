# Review of PadicHodgeTheory (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** An incremental re-review of the change since `37ab830`. The pull request's own change to this folder since then is one repair: Sen's theorem on the Lie algebra of the inertia image moves from §4.7 to §4.4, where the zero-Sen criterion uses it, §4.4 gains a *Needs:* line, and §4.7, the Layer 4 Dependencies and one supplier contract follow. The statement, its new two-term example, the criterion's route and every citation of the new *Needs:* line were checked against Fontaine 2004 and the cited supplier sections; nothing is false and no finding remains. Accepted, with one small correction and one format note, neither blocking; nothing is left for a human to decide.

## C01 — Sen's theorem in §4.4 cites "Ohkubo, Theorem 3.1", and the References have no entry for Ohkubo

A reader who wants the second source for the statement (line 842) cannot tell which paper is meant: the name occurs once in the README, in that parenthesis, and neither the abbreviation list nor the reference list names a work by Ohkubo. The citation stood in the zero-Sen paragraph before; it now supports a stated target. Add the entry (authors, title, venue, the theorem number) to the References, or drop the clause: Fontaine's remark after Lemme 4.4 already carries the statement.

## N01 — The equality Lie(DH) = [Lie H, Lie H] is a statement about algebraic groups that only §4.7 of this roadmap states

Unchanged from the previous review (second paragraph of §4.7, line 937): true and sourced, but a later roadmap that needs it will look in ReductiveGroups, beside the pinned inclusion. A clause saying that it belongs with ReductiveGroups' derived subgroup would help. An offer, not a request.

## Previous findings

- The previous review, of `37ab830`, accepted the folder with no finding (no R-numbered remark); its one format note, N01, is an offer and is written again above.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §4.4 Sen's theorem (moved from §4.7) | V = 0; V unramified with Frobenius 1+p; V = ℚ_p(1); logχ self-extension | Θ = 0 and 𝔰 = 0, inertia image trivial (twice); Θ = 1, 𝔰 = ℚ_p, image ℤ_p^×; Θ = [[0,1],[0,0]], 𝔰 = ℚ_p·Θ, image ≅ ℤ_p | true; Fontaine04 lines 3126–3131 (remark after Lemme 4.4, printed p. 78): inertia image, smallest ℚ_p-subspace, any p-adic V | C01 |
| §4.4 new example V = ℚ_p ⊕ ℚ_p(1) | inertia image and operator | image {diag(1, χ(g))}, logarithms span ℚ_p·diag(0,1); Θ = diag(0,1); smallest subspace with Θ in its C-span is that line, dimension 1 < 2 | true; excludes the wrong model "smallest subalgebra containing the semisimple part's torus" | none |
| §4.4 zero-Sen criterion, reworded route | Θ = 0; Θ ≠ 0 nilpotent | smallest subspace S with Θ ∈ C⊗S is 0 iff Θ = 0; L(G) = span of log(G ∩ (1+p^k M_n)) is 0 iff that intersection is trivial iff G finite | true; statement unchanged, route now cites the stated theorem | none |
| §4.7 route, "Sen's theorem (§4.4)" | residue field algebraically closed | G_K = I_K, so §4.4's theorem (perfect residue field) applies with the same Θ and the same subspace | hypotheses of §4.4 cover the use | none |
| §4.7 "Prove also a result the route uses" | count of results stated after the sentence | one: Lie(DH) = [Lie H, Lie H] (Milne LAG II 3.35) | wording agrees with the text | N01 |

The rows of the previous review for untouched statements (the openness theorem, the route's other steps, the three Checks of §4.7, the headline `potentiallyMultiplicativeTwistReduction`) stand as in the previous review, of `37ab830`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.4 | PadicHodgeTheory §§0.1, 0.4, 3.3, 4.1–4.3 | yes | yes | Tate–Sen descent, crystalline periods, Hodge–Tate criterion, Robba realizations localized by ι_n; none of them needs §4.4 |
| §4.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3 | yes | yes | period functors with coefficients, labelled Sen operators, character criterion |
| §4.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.13–R07.3.17 | yes | yes | strongly divisible lattices, lattice functor, Fontaine–Laffaille lattice correspondence |
| §4.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26 | yes | yes | `wachBreuilKisinComparison`, p > 2, cyclotomic frame, d ≥ 0 |
| §4.4 | PadicLocalLanglandsForGL2Qp §0.2 | yes | yes | D_dif⁺, D_dif, connection, Sen operator, de Rham criterion, perfect residue field |
| §4.4 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a | yes | yes | Wach modules, base and coefficient change, filtered reduction D_cris(V) ≅ N(V)/πN(V) |
| §4.4 | NoncommutativeAndEquivariantIwasawa §0.13a | yes | yes | item 1: closed subgroup of GL_n(ℤ_p) compact analytic, L(G) the span of logarithms |
| §4.7 | PadicHodgeTheory §§4.4, 4.6 | yes | yes | §4.4 now states Sen's theorem; §4.6 the cocharacter |
| §4.7 | ReductiveGroups Layers 2–5 | yes | yes | at this head Layer 5 is §§5.1–5.3; the layer citation reaches §5.1 (unipotent groups) |
| §4.7 | AdelicAlgebraicGroups §4.2 | yes | yes | item "Closed subgroups of p-adic Lie groups" |
| §4.7 | NoncommutativeAndEquivariantIwasawa §0.13a, item 1 | yes | yes | as above |
| §4.7 | ReductiveGroupsPartII §RG2.0.2 | yes | yes | topological group of points, analytic charts |
| §3.8 | ArithmeticGaloisRepresentations §§1.5, 2.2, 2.10 and 5.13a | yes | yes | descent from ℚ̄_ℓ to a finite coefficient field; `I_L = I_K` for unramified `L/K` and ramification sets; *IsSemistable*, *IsPotentiallySemistable* with preservation under finite restriction; *IsGeometric*. Brought in by the merge of main, not the pull request's text |
| §3.8 | ReductiveGroups Layer 1 | yes | yes | comodules, the regular representation and faithful representations of an affine group scheme over a field |
| §8.5 | AInfCohomology §AI.5.1 | yes | yes | proper `A_inf` cohomology over `O_C`, its `A_crys` specialization and the μ-inverted étale comparison. Brought in by the merge of main |
| §8.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.19 | yes | yes | `V_p(G)` crystalline for `G` over `O_K`, perfect residue field; `B_cris`-comparison of `V_p(G)^∨` with `D(G_k)(W(k))[1/p]`, Hodge filtration preserved over `B_dR` |
| §8.5 | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes | yes | crystalline Dieudonné crystal of a Barsotti–Tate group, its evaluation on PD thickenings and comparison with first de Rham cohomology of an abelian scheme |
| §8.5 | ShimuraVarieties §§7.0i and 7.0j | yes | yes | absolute Hodge tensors with étale and de Rham components and the horizontal family form; Hodge-type tensor moduli in families |

- Source locators checked against the text: 1 (Fontaine 2004, §4.4, remark after Lemme 4.4, printed p. 78). Ohkubo was not opened (C01). The seeded sample has no target in the changed passages.
- Library declarations opened at the pin: Tau Ceti `Algebra/AlgebraicGroup/Derived/Tangent.lean`, `derivedSeries_le_lieIdeal_derivedDefiningIdeal`, present.
- Cross-roadmap citations resolved: 18 rows above; each cited roadmap is on main.
- Record: against the merge base the head removes or retitles no layer and no item; the folder's change is 38 insertions and 2 deletions in the README.
- Automatic checks: all passed. Dependency check: `depcheck: 122 roadmaps, 575 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Elaboration: `lake env lean` on `Suggested.lean` exits 0 with one `sorry` warning (line 70); the change touches no Lean file.
- Pull request text: the description's entry for this roadmap (§4.4 states Sen's theorem, strengthened; a new §4.7 with the derived-group result) agrees with the head; the fingerprint record marks §4.4 `strengthened`, as the description says; the shared-folders paragraph states an order against the other pull requests that change this README.
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared. No other roadmap states Sen's Lie-algebra theorem; changes outside the folder are the pull request's other roadmap folders and its fingerprint record only.
- Filed text: none found.

Source independence: changed passages only; 3 passages compared (Sen's theorem, its example, the reworded zero-Sen route) with 1 source (Fontaine 2004), none shared beyond a statement the mathematics forces; the README's largest share is BC (Brinon–Conrad); arrangement not compared, since the change adds, removes or reorders no layer.

Research link: §4.7 is Serre's openness theorem (Serre 1979, Théorème 1, after Sen 1973), which AdmissiblePairsAndPadicHodgeStructures §3.3 and PadicHodgeTheoryPartII §§3.2, 3.5 use for open Galois images at period points; the roadmap's headlines are the p-adic comparison theorems of Scholze 2013. Rests on the README and on Serre 1979 and Fontaine 2004.

Scope: mainstream mathematics — p-adic Hodge theory (number theory). The changed targets are Sen's theorem, in Fontaine, Astérisque 295 (2004), and Serre's openness theorem, Astérisque 65 (1979), 155–188; both venues read from the texts' own headers. No cited work is the pull request author's; the roadmap is on main.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record gives were not checked beyond reading that §4.4 is marked `strengthened`.
- Ohkubo, Theorem 3.1: the README gives no reference for it, so it was not opened; Sen's theorem was checked in Fontaine 2004.
- Sen 1973 and Sen 1980 were not opened.

## Source issues

- none

## For the human reviewers

- none
