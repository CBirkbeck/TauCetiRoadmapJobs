# Review of SchemeAndStackFoundationsPartII (pull request #2272 at af0e805)

**Verdict:** accepted

**Summary.** Accepted: no finding. The roadmap folder is unchanged since the previous review; this head only merges main, which brings the library pins the two supplier tables describe, so the previous small correction is repaired. The title and the description were read sentence by sentence against this head and none is contradicted. Two format notes are carried from the previous review, neither blocking; the items left to the humans who approve are listed at the end.

## N01 — Three locators name the wrong kind of item or one page too many

"CS24 §4.1.2, p.36" (Conventions, line 35) is Example 4.1.2; "§§4.1.5–4.1.6" in the References (line 511) is §4.1.5 and Lemma 4.1.6; BC22 Proposition 2.1.4 with its proof is on p.7 alone, not pp.7–8 (line 428; the same range on line 430 is right for Theorem 2.1.6).

## N02 — Four rows of the Tau Ceti supplier table are consumed by no *Needs:* line

`TauCeti.AffineGroupSchemeCat.algebraPointsFunctorIsoCoordinatePointsFunctor`, `TauCeti.smoothAffineGroupSchemeProperty_inverseImage`, `TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.cartierDual` and `…cartierDualBaseChangeNatIso` (lines 403, 404, 407, 408) appear only in the table. Naming them in the *Needs:* line of the contract that speaks of "the pinned point comparison" and the "native Cartier dual" (line 438) would say where the rows are used.

## Previous findings

The previous report (of `d3f806f`) had no finding; its small correction and two format notes are accounted for here.

- C01 — repaired: the head's `lake-manifest.json` is now main's (Mathlib `9a422c5`, Tau Ceti `f98bd9c`), the pins at which all 33 table rows were verified; `Suggested.lean` elaborates at them.
- N01 — not repaired: lines 35, 511 and 428 are unchanged; written again as N01.
- N02 — not repaired: the four table rows are unchanged; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Description: henselian invariance "surjective from degree one, bijective from degree two, for arbitrary non-Noetherian pairs" against §2.2 and `flatCohomology_henselian_invariance` | (ℤ_p,(p)), μ_p, p odd; n=0; R=0 | n=1: ℤ_p^×/(ℤ_p^×)^p=ℤ/p→0, onto, not injective; n=2: 0→0; n=0: μ_p(ℤ_p)=1, both hypotheses false, no claim; R=0: 0→0 | description, README and Lean agree | none |
| Description: continuity formula RΓ(A,G)≃Rlim RΓ(A/ᴸ(a₁ⁿ,…,a_rⁿ),G) "over derived complete animated rings" against §1.5 | empty tuple; A=ℤ/p², a=p | empty tuple: constant tower, limit RΓ(A,G); ℤ/p²/ᴸp has π₀=π₁=𝔽_p, ordinary quotient π₁=0, so derived quotients are needed as the description says | agrees | none |
| Description: algebraization "of Hⁱ, i≥2, over topological rings with an open henselian nonunital subring" against §2.3 | B=𝔽_p{t}, B′=t𝔽_p{t}; indiscrete ℚ | H²(μ_p)=0 on both sides; H¹ countable versus uncountable, so i≥2 needed; indiscrete ℚ: −1 has no quasi-inverse, hypothesis fails, Br(ℚ)[2]≠0=H²(0) | agrees | none |
| Description: "Every roadmap the README cites is on main … §2.9a … included" | the ten cited roadmaps looked up on main | all ten READMEs on main; SchemeAndStackFoundations §2.9a is a heading there; PrismaticCohomologyPartIII §6.0 states `pContinuity`, `excision`, `perfectDieudonneComparison`; PurityForFlatCohomology §§3.2–3.6 and DerivedModuleAlgebra §§1.1–1.9 are headings | true at this head | none |
| Description: "two headline theorems statable at the pins … `Ext` out of the free sheaf on a representable"; "outside-folder diff has 0 path(s)" | `Suggested.lean` read; diff against the merge base | 2 theorems, 4 definitions with real bodies, `flatCohomology` = `extFunctor n` from the sheafified free sheaf on `yoneda`; 0 paths changed outside the folder | true | none |
| Supplier-table rows at the head's pins (C01) | `HenselianRing`, `CategoryTheory.Sheaf.cohomologyPresheafObjIsoOverH` reopened | lines 80 and 243 as the tables say; the latter takes only `HasSheafify` and `HasExt` on site and slice, as line 418 says | true at this head's pins | none |

The rows for untouched statements stand as in the previous review, of `d3f806f`.

- Source locators checked against the text this round: 0 new; the folder's diff is empty, so the seeded sample falls in no changed passage. The three of N01 stand as read before.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): 2 reopened; the head's pins are now the ones at which the previous review verified all 33 rows and 5 inline names.
- Cross-roadmap citations resolved for the description: 10 roadmaps on main, with SchemeAndStackFoundations §2.9a, PrismaticCohomologyPartIII §6.0, PurityForFlatCohomology Layer 3 and DerivedModuleAlgebra §§1.1–1.9.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 33 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against the merge base.
- Elaboration: `Suggested.lean` elaborates at the head's pins with `sorry` on the two theorems (lines 102 and 130) as the only warnings.
- Pull request text: the title, the summary block and every sentence of the prose read against this head; none contradicted, and the change (a new roadmap folder of three files, 6 Lean declarations, suppliers named) is stated.
- Overlap check: read PurityForFlatCohomology, ArcTopologyAndDescent, PerfectoidQuotientsPartII; nothing shared (supports on schemes are owned by SchemeAndStackFoundations §2.9a, supports on animated algebras by PurityForFlatCohomology §3.2, ind-fppf maps by PerfectoidQuotientsPartII Layer Q7; this roadmap cites each).

Source independence: changed passages only; 0 passages compared, the folder being unchanged since `d3f806f`; largest share CS24, as in the previous review; contents not compared again, no layer being added, removed or reordered.

Research link: Layers 1–3 state the continuity formula, henselian invariance and adic descent of Česnavičius–Scholze (2023), §§5.6–5.7, with the algebraization criterion of Bouthier–Česnavičius (2022), §2.1, used for torsors over complete and henselian rings and for flat cohomology of perfectoid rings; rests on the README's Summary and on CS24 lines 2954–3260.

## Not verifiable

- The published numbering of Y18 (2.8, 4.3, 6.9), which the README gives beside the preprint numbering: only the preprint was read.
- The description's sentence that four review rounds and two red-team rounds preceded the port: not a matter of the folder.

## Source issues

- none

## For the human reviewers

- Title: the README is titled "flat cohomology of henselian and complete rings" and does not say "part II"; the folder is `SchemeAndStackFoundationsPartII`, and the Scope section (line 357) says where SchemeAndStackFoundations stops.
- Arrangement: the README's sections correspond in order to CS24 5.6.2–5.6.13 and 5.7.1–5.7.2; the order is forced by the *Needs:* lines, and line 3 does not say the roadmap follows that article.
- Conditional acceptance: twenty declared contracts ask SchemeAndStackFoundations, PrismaticCohomologyPartIII and DerivedModuleAlgebra, all on main, for statements they do not yet make. SchemeAndStackFoundations §2.9a is now on main.
- Description: its generated merge-order block still places the SchemeAndStackFoundations pull request before this one, while the prose says no open pull request has to merge first; every cited roadmap, §2.9a included, is on main.
- Wording: a 17-word run is shared with BC22 Lemma 2.1.3 (README line 215, BC22 line 258).
- Licence: DJ is an undated author note read from the author's page; it is cited once, for a convention (line 33).
