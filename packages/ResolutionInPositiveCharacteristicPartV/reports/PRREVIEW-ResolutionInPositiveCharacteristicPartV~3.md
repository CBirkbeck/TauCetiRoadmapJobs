# Review of ResolutionInPositiveCharacteristicPartV (pull request #7897 at 7146d9a)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 14 lines changed since `4c4c733`; both small corrections of the previous review are repaired (the gloss of the T2 status, and the title now written beside every citation of SchemeAndStackFoundations §4.26), and the repairs introduce nothing false. The title and description agree with this head. Two format notes remain, neither blocking. One question is left for a human: attribution for Lean declarations that follow the Apache-2.0 source closely; a second bullet reports a dependency line that names the wrong pull request.

## N01 — The Needs lines of 6.2 and 7.3 cite a whole layer for one section

Line 1056 cites "LocalUniformization Layer 2 (its section on …)" and line 1168 cites that and "SchemeAndStackFoundations Layer 4 (its section on …)", while the Dependencies paragraphs (lines 1094 and 1215) cite LocalUniformization §2.6 and SchemeAndStackFoundations §4.26. Once those sections are on main the Needs lines could cite them the same way. Unchanged since the previous review.

## N02 — Two docstring lines of `Suggested.lean` exceed 100 columns

Line 251 (123 columns, in the docstring of `exists_dominating_valuation`) and line 274 (103 columns, in the docstring of `cartierCoeff`).

## Previous findings

- C01 — repaired: the Statuses bullet (line 55) now reads "*T2* means the statement is exact and its route is an outline; the OAI26lib files the section cites prove it (for 3.2 and 3.3, in the form with Γ fixed)".
- C02 — repaired: lines 48, 1179, 1215 and 1276 and both docstrings now give "*ideal sheaves monomial along a strict normal crossings support*" beside §4.26; lines 42 and 1235 already named the section in words.
- N01 — not repaired: lines 1056 and 1168 still cite "LocalUniformization Layer 2" and "SchemeAndStackFoundations Layer 4"; written again above.
- N02 — not repaired: the two long lines are now lines 251 and 274; written again above.

## Verified sound

| statement | instances tried | values computed (this side / other side) | result | change |
|---|---|---|---|---|
| `IsMonomialIdeal` (docstring changed; cited by 7.3 step 5) | n = 0; (t²) in k[t]_(t); (0) and 𝔪 in k[x,y]_(x,y) | empty product 1, ideal R; x = t, e = 2 fits; (0) excluded, product of nonzero elements in a domain; 𝔪 needs 2 generators | agrees with SchemeAndStackFoundations §4.26 at the open head that adds it: same clauses, n = 0 gives R | none |
| Statuses bullet, T2 gloss | the seven T2 status lines (1.4(a)–(c), 2.4, 3.1, 3.2, 3.3, 4.4, 4.5) | 3.2 and 3.3 say "T2, for the form with Γ fixed" (lines 503, 530); 2.4, 3.1, 3.3, 4.4, 4.5 say "The route here completes it"; 1.4 and 3.2 make no such claim | gloss matches every status line and the previous review's reading of the cited files | none |
| title beside §4.26 | SchemeAndStackFoundations on main and at four open heads | main ends at §4.25; the head adding ResolutionInPositiveCharacteristic: §4.26 "Ideal sheaves monomial along a strict normal crossings support"; three other heads: other titles | title quoted is that head's | none |
| DerivedDeRhamCohomology §0.27(c), sentence added to its route | k perfect ⊆ κ, a ∈ k | a = (a^(1/p))^p, so d(a) = 0 over 𝔽_p: Ω_(κ/k) = Ω_(κ/𝔽_p), and a p-basis gives a basis of either | true | none |

The rows of the previous review for the statements the diff does not touch stand as in that review, of `4c4c733`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3 | SchemeAndStackFoundations Layer 4 (§4.26) | open revision (the pull request adding ResolutionInPositiveCharacteristic) | yes | parameters and monomial ideals; the title now written beside the number is that section's |
| 7.3 | DerivedDeRhamCohomology §0.27 | this pull request | yes | (a), (b), (c) as used in steps 3 and 5 |
| 7.3 | LocalUniformization Layer 2 (§2.6) | open revision | yes | clause (d); untouched |
| 7.3 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | resolves; untouched |

- Changed passages: all 14 changed lines of the folder read (Conventions lines 48 and 55, 7.3 step 5, the Dependencies of Layer 7, two docstrings); no statement, hypothesis or signature changed.
- Changes outside the folder since `4c4c733`: one sentence and two declaration names in DerivedDeRhamCohomology §0.27 (`TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, both found in the pinned Tau Ceti, RingTheory/Kaehler/PBasis.lean), and one downstream-consumer entry in PurityForFlatCohomology naming §5.11(c) as used in §3.2 here, which 3.2's Needs line confirms. Nothing changes outside the three folders.
- Automatic checks: every check passed. Dependency check: `depcheck: 130 roadmaps, 622 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, citations of ResolutionInPositiveCharacteristic read at its open head.
- Elaboration: `Suggested.lean` gives 8 `sorry` warnings and nothing else.
- Pull request text: title and description read against the head. The supplier-addition counts hold (four definitions and three theorems appended for §0.27, two theorems for §5.11, one consumer entry); the summary block's statements are those of 7.3 and 7.4 (its omission of "K essentially of finite type" is covered by the API line of 7.4); the end goals are the README Summary's. No sentence contradicts the head.
- Fingerprints: the roadmap is new, no unit of the folder changes fingerprint.
- Filed text: one paragraph compared (the status preamble of board issue 40705, against the reworded Statuses bullet); departures: none. The statuses themselves are unchanged.

Overlap check: read ResolutionInPositiveCharacteristic, LocalUniformization (main and its open revision), MetricUltraproductsOfNormedRings, NormalizedLinksAndModelFunctions; shared: spans, localisations, "smooth off" and resolving (owner ResolutionInPositiveCharacteristic §§3.1–3.3, cited, restated in Lean only), blow-up points (owner LocalUniformization §2.6), monomial ideals (owner SchemeAndStackFoundations §4.26); nothing shared with the other two.

Source independence: changed passages only: 2 passages compared with 1 source (the Statuses bullet against OAI26lib's status wording as the previous review read it, and the docstring of `IsMonomialIdeal`); none shared; largest share OAI26lib, 29 of 29 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 7.4 is the resolving-centre step of the graded affine resolution of OAI26lib (G/AffineResolution.lean, read), which the README's Summary places behind the Tate-divisor and function-field Tate–Shafarevich statements of DivisorClassesOnSurfacesOverFiniteFields. Rests on the README and the source read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests: openai/math, lean/OAI at commit 25d68c0, read at the repository, carries every headline and notion, 7.4 as the composite in AffineResolution.lean. Field: algebraic geometry. No cited author is the pull request's author. Lowest rung: Mathlib valuations and Tau Ceti p-bases.

## Not verifiable

- OAI26lib was read as text; nothing in it was built, so "the cited files prove it" in the Statuses bullet rests on the previous review's finding of no `sorry` and no axiom in the files read.

## Source issues

- none

## For the human reviewers

- Licence: several `Suggested.lean` declarations follow OAI26lib's Lean closely: `HasResolvingCenter` (same name and body), the fields of `MarkedAlgebra` and `Presentation` (`base`, `mark`, `image_base`, `image_mark`), the constructors of `TropicalBound`. openai/math is Apache-2.0; whether attribution is needed is yours.
- The description's generated `depends-on` block lists #7915 for SchemeAndStackFoundations; that head's §4.26 is "The embedding of a blow-up by generators of its centre", not the section cited. Four open heads take §4.26; only #7690's is the supplier.
