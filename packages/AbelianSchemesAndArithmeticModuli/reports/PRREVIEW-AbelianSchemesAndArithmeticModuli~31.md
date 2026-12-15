# Review of AbelianSchemesAndArithmeticModuli (pull request #6292 at a7e15cf)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `17bb72a`, so this round read the pull request's title and description against this head. They are accurate for this roadmap: the counts in the title (57 sections, seventeen roadmaps) match the table, and the one sentence the previous review found wrong, on FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44, is now true because that section was changed to take `ω_G` from A4.CR.7.2. Accepted with no finding; one small correction and three format notes, all on untouched text and carried from the previous report, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: A4.CR.7.2 twice gives Illusie's paper a title it does not have (lines 2085 and 2133)

Carried from the previous report (its C02); the text is unchanged. The link at line 2085 and the locator at line 2133 call the paper "Grothendieck and the theory of crystals", while the References entry and the sentence at line 2110 of the same section call it "Grothendieck at Pisa: crystals and Barsotti–Tate groups", so one paper is cited under two titles. Using the References' title in both places would fix it.

## N01 — The locator for `ω_G` in A4.CR.7.2 covers local freeness and the dual, not "the same for every `n ≥ N`" (line 2108)

Carried from the previous report. Illusie §4.2, pp. 14–15, gives local freeness and the dual for a `BT_n` with `n ≥ N`; the identification across levels is not stated there in those words. A clause would close it: `G[p^n] ⊆ G[p^{n+1}]` induces a surjection `ω_{G[p^{n+1}]} → ω_{G[p^n]}` of locally free modules of the same rank, hence an isomorphism. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44 now consumes this independence of the level, so the clause would serve it too.

## N02 — Untouched text: A6.40's needs line (line 3932) omits what its route and second Check use

Carried. The route uses A1.8 for the spreading step and the second Check forms a quotient by A3.3; adding "A1.8, A3.3 (Check only)" to "A3.2, A3.4, A6.25" would fix it.

## N03 — Untouched text: in A6.40, "it is integral" (line 3925) can be read as referring to the cokernel

Carried. Writing "`S` is integral" would fix it.

## Previous findings

- The previous report (of `17bb72a`) had no finding (no R-numbered remark); its verdict was accepted.
- Its C01 (description on §R07.1.44) — repaired, in the other folder: §R07.1.44 now reads "let `ω_G` be its module of invariant differentials of AbelianSchemesAndArithmeticModuli §A4.CR.7.2 … The **Lie module** is its dual", and needs §A4.CR.7.2.
- Its C02, N01, N02, N03 — not repaired (the folder is unchanged); written again above as C01, N01, N02, N03.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A4.CR.7.2 `ω_G` "the same for every `n ≥ N`, locally free" (cited by the description and now by FiniteFlat §R07.1.44) | `μ_{p^∞}`, `ℚ_p/ℤ_p` over a base with `p^N = 0`; a level `n < N` | `ω_{μ_{p^n}} = O/p^n O`: equals `O`, rank 1, for `n ≥ N`; for `n < N` it is `O/p^n`, not locally free; étale: `ω = 0`; ranks 1 and 0 match dimension | holds; `n ≥ N` is needed and stated | N01 |
| Description: "A4.5 is widened … to a locally constant height, with a Check of unbounded height" | `Eⁿ` on component `n` of `⨿ Spec k` | rank `A[p^r] = p^{2nr}`, height `2n`, unbounded; the Check is at lines 1893–1896 | description true | none |
| Description: A4.12 "`λ_n^∨ = −λ_n` as at level one … through the pairings of A3.5, which it now needs" | `λ^∨κ = −λ` restricted to `H[p^n]`; `n = 1` | level `λ_n` satisfies `λ_n^∨ = −λ_n`; `n = 1` is the stated `λ₁^∨ = −λ₁`; needs line "A3.5, A4.5, A4.5a, A4.CR.7.2, A4.8, A4.9" | description true | none |
| Title: "57 sections in seventeen roadmaps"; "38 … in twelve", "19, in seven" | the table's rows | 5+1+5+6+2+1+4+5+5+3+3+3+6+3+3+1+1 = 57 in 17 rows; route sections 1+2+3+6+3+3+1 = 19 in 7; 57−19 = 38 in 12 | title and counts true | none |

The rows of the previous review, of `17bb72a`, stand for every statement of the folder: none changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section of this folder changed) FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44, as the description describes it | AbelianSchemesAndArithmeticModuli §A4.CR.7.2 | yes (this head) | yes: `ω_G` on the levels, the same for `n ≥ N`, locally free; `Lie(G^∨)` its dual | consumer of this roadmap; no need in the other direction (A4.12 and A4.CR.7.2 only point to §R07.1.43) |

- Description sentences on this roadmap checked against the head: 12 (five new headings A0.4, A1.6a, A6.41, A6.42, A6.43 present; A3.9's pointer; A4.5's needs A0.4 and A1.1; A6.25's needs A1.6a, A1.9, A6.20, SchemeAndStackFoundations §0.9; A6.37 needs A6.42 with the build guide's exception; A4.12; A4.CR.7.2's `ω_G` and evaluation on `(U, T)`; §R07.1.44 and §R07.2.30 of the consumer). None contradicted. GrossZagierAndArithmeticHeightsPartII §10.1's needs "§§A1.8, A4.7, A6.14 and A6.43" also agree with the description's "A1.8, A6.14 and A6.43" as additions.
- Change against the base: 0 headings removed, 5 added; 7 layers kept with their titles; 0 Lean declarations added, removed or restated; the description says the roadmap is revised and what is added, and no section is removed or renumbered.
- Changes outside the folders the pull request owns: none.
- Source locators and library declarations: none opened this round (no changed passage); those of the previous review stand.
- Cross-roadmap citations resolved: 2 (FiniteFlat §R07.1.44 and its supplier-contract line on §A4.CR.7.2); the citation resolver reports no cross-roadmap citation found nowhere.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form. Dependency check output: `depcheck: 30 roadmaps, 124 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 21 warnings, all `declaration uses sorry`.
- The seeded sample falls wholly in unchanged text and was not re-read; the downstream-use check belongs to a full review.

Overlap check: read JacobianChallengePartII, NeronModelsAndSemistableAbelianVarieties, PELModuli; nothing shared, as in the previous review (the formal abelian quotient NeronModels consumes through A4.8 is owned here). `ω_G` of a Barsotti–Tate group now has one owner, A4.CR.7.2, which FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.44 cites. The two other open pull requests changing this folder (the pin bump and the core-roadmaps marking) merge cleanly with this one.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder has no changed passage; the comparison of the previous review (3 passages with 2 sources, none shared; largest share in the changed hunks Illusie, 3 of 6 locators) stands; no layer added, removed or reordered, so the arrangement was not compared.

Research link: A1.6a with A6.25 gives the isotriviality used by ShimuraCompactifications §7.33 and ArakelovGeometryAndAbelianHeights §5.0b (after Faltings–Chai, Chapter V); A6.42 supplies the CM property behind A6.37, which cites Tsimerman's André–Oort proof (2018, §2.2); A4.CR.7.2 is Messing's 1972 deformation theorem as used by de Jong 1995. Rests on the README and those sections.

## Not verifiable

- The fifteen seeded-sample targets lie in text unchanged since the previous review; an incremental re-review of no changed line does not re-read them.
- The description is quoted up to a cut (inside its list "Citations in other roadmaps"); what follows the cut was not read.
- Messing, Lecture Notes in Math. 264, Chapter V, Theorem 1.6, and Berthelot–Breen–Messing, Lecture Notes in Math. 930, 3.3.6 and 3.3.10: paywalled volumes, as in the previous review.

## Source issues

- none

## For the human reviewers

- none
