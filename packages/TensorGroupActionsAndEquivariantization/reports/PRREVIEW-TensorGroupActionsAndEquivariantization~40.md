# Review of TensorGroupActionsAndEquivariantization (pull request #7931 at 5f35275)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged from the preceding accepted review, and the title and description accurately describe the revision. The description now names the added TannakianCategories supplier, repairing the previous small correction; no findings, small corrections or format notes remain. The previously reported overlap with another open roadmap remains for human review.

## Previous findings

- No R findings were outstanding in the previous report.
- C01 — repaired: the description now explicitly names TannakianCategories §§4.1 and 4.3, the scalar-extension comparison, the Tannakian restriction of effective descent, and the new supplier contract.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.3, descent in every characteristic, cited in the description | L=𝔽₄=𝔽₂[a]/(a²+a+1), Γ=C₂ | Frobenius fixes {0,1}; Tr(a)=a+a²=1; the counit-section composite is 1, although 2=0. | trace-one argument survives | none |
| §5.6, the description's category over ℚ(ζ₅) without a form over ℚ(√5) | units 1,2,3,4 modulo 5 | Squares: 1,4,4,1. Lifts of 4 require b=2 or 3; both have b²=4≠1, contradicting an order-two section. | stated obstruction holds | none |

The rows for untouched statements stand as in the previous review of `5f35275`.

- Change: 0 lines since the previous review; against the merge base, 307 insertions and 2 deletions, adding Layer 5 and its supplier contract; no removed headings or Lean declarations.
- PR text: all prose checked against README §§5.1–5.6 and the module docstring; no omitted removal, renumbering or supplier change. No outside-folder changes apart from the PR's own fingerprint record.
- Sources: 4 locators reopened in EGa arXiv v2—Examples 3.3, 3.4, 3.6 and Proposition 3.5, printed pp. 6–8; the unchanged seeded sample remains covered by the preceding review.
- Suppliers: TannakianCategories §§4.1 and 4.3 reopened on main; both supply what the revised description attributes to them. No changed section introduces a supplier citation.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; no failure was set aside. Dependency rerun: `depcheck: 155 roadmaps, 804 edges, 0 problem(s)`.
- Section rerun: `sections: 0 finding(s) against 19322f3f9c5b (CYCLE, UNRESOLVED and HELD block)`.
- Lean: `lake env lean` on `TauCetiRoadmap/TensorGroupActionsAndEquivariantization/Suggested.lean` exited 0, with three `sorry` warnings only; no signatures changed. The 18 editorial fingerprint classifications remain unchanged; `core = true` is present.
- Filed text: none found.

Overlap check: unchanged from the previous review, which read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, BraidedFusionAndModularData, BraidedFusionWittAndCores, FiniteTypeAVOARealization, TannakianCategories and FusionCategoriesOverArbitraryFields. Tannakian scalar extension and descent belong to TannakianCategories §§4.1 and 4.3; the open FusionCategoriesOverArbitraryFields overlap remains below. No new ownership is asserted by this update.

Source independence: changed passages only; 0 roadmap passages changed. The description's forms/descent paragraph was compared with EGa §3, with no borrowed expression found. The previous largest-share count (EGa, 5 of 5 locator lines in the PR's added text) and independent-arrangement assessment stand; no layer changed since that review.

Research link: Layer 5 is the descent and forms theory of Etingof–Gelaki (IMRN 2012) §3, Propositions 3.5 and 3.8, whose Examples 3.6–3.13 and §4 use it to classify forms and minimal fields of definition of fusion categories; its Tannakian case is the descent of Deligne–Milne 3.13 as TannakianCategories §4.3 states it. Rests on the README's locator lines and the EGa text read.

Scope: mainstream mathematics — the new layer states the Galois descent and forms theory of Etingof–Gelaki, IMRN 2012 no. 13, 3040–3063 (Crossref-verified, DOI 10.1093/imrn/rnr119), with abelian-category descent as in Sosna, Appl. Categ. Structures 22 (2014) (Crossref-verified); no notion is the author's own.

## Not verifiable

- Carried limitation: EGa's published IMRN text was not read; the locators use the expressly named arXiv v2.
- Carried limitation: Karpilovsky's treatment of the nonsplit crossed product was not read; the preceding review checked §5.5(a) against the pinned crossed-system API. No corresponding passage changed.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- FusionCategoriesOverArbitraryFields (open pull request #7101), §§2.1–2.3, also constructs the scalar extension of linear tensor categories and the Galois-orbit decomposition of an extended simple; §§5.1 and 5.5(c) here do the same. Neither pull request cites the other.
