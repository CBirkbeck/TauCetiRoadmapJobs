# Review of FunctionFieldLeadingTerms (pull request #9842 at 8ed44a0)
**Verdict:** accepted

**Summary.** Possibly out of scope: the unchanged headline 5.24 has no refereed source and is outside the OpenAI development covered by decision 1. The ownership finding is repaired: §1.27 imports families and generic duality from CrystalsAndSyntomicWindowsPartVII §1.10, preserving the hypotheses and the interface used downstream. Accepted with one small correction, no findings and no format notes. The earlier scope and licence questions remain for human reviewers; the maintainer's instruction permits this review to proceed.

## C01 — The citations of EtaleCohomologyFoundations §F.9 still depend on resolving two additions with that id.

The four references in `TauCetiRoadmap/FunctionFieldLeadingTerms/README.md`, lines 636, 773, 1711 and 1863, mean compact support through henselian local fields. That is §F.9 of `TauCetiRoadmap/EtaleCohomologyFoundations/README.md`, line 1356, in pull request #9832; pull request #8224 uses §F.9 for gerbes neutralised along a closed subscheme (the same file, line 856). The second to merge renumbers its addition and its citations. These four references must follow the compact-support section's resulting id; their descriptive titles currently disambiguate them.

## Previous findings

- R01 — repaired: §1.27(a) takes the family from CrystalsAndSyntomicWindowsPartVII §1.10; §1.27(b) cites its generic-arrow and duality theorem. The Needs line, Layer 1 Dependencies, ownership paragraph and supplier contract all name that owner.
- C01 — not repaired: the four §F.9 references remain, with their descriptive titles; carried above as a small correction.

## Verified sound

Incremental re-review of 107 changed lines since 2bc5d87. No mathematical target, source or layer was added; the change repairs ownership.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.27(a), imported family and window | Zero family; constant elliptic family over the torus window of ℙ¹ over 𝔽₂ | Zero: dimensions `(0,0)` on both sides; elliptic: `(1,1)` on both sides. Ten source fields match the supplier. | Same object and hypotheses | R01 repaired |
| 1.27(a)–(b), `A_f` and projectivity | Zero family; `E: y²+xy=x³+x²+1` over 𝔽₂ | `A_f=U`, fibre order `1`; `A_f=E×𝕋₂`, fibre order `2=1+1` including infinity. Relative dimensions `0`, `1`. | Both projective abelian schemes; torus specialization agrees | none |
| 1.27(b), unique generic arrows | Zero family; constant elliptic family; replace its Cartesian `a_U` by zero | Zero: `j∘η_w=η`. Elliptic: `id∘id=id`, one compatible factor; zero replacement gives `0≠id`, no factor. | Cartesian hypothesis excludes the wrong model | Imported theorem preserved |
| 1.27(b), generic duality | Constant principally polarized elliptic family; replace its pairing by zero | On geometric 3-torsion, principal pairing gives an isomorphism: kernel order `1`; zero pairing: kernel order `9`, excluded by duality. | Pullback keeps the given dual pair | Imported theorem preserved |

Rows for untouched statements stand as in the previous review of 2bc5d87.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.27 | CrystalsAndSyntomicWindowsPartVII §1.10 | #9849, README lines 392–440 | yes | Projective dual pair, marked Néron models, Cartesian arrows, uniqueness and generic duality |
| 1.27 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | #8864, README lines 115–142 | yes | Clause (c): open immersion and factorization of the generic point |
| 1.27 | AbelianDualityAndLifting §1.1 | #9810, README lines 135–188 | yes | Clauses (a3), (b): projective abelian schemes and fibrewise dual pairs; Cartesian arrows in Conventions |
| 1.27 | NeronModelsAndHeights §1.1 | #9780, README lines 180–196 | yes | Clause (b): window of the line is the torus inclusion |
| 1.27 | NeronModelsAndHeights §2.2 | #9780, README lines 358–376 | yes | Clause (a): Néron models with marked generic Cartesian arrows |

- Source locators: the changed seeded item 1.27 checked against OAI26lib, `DualAbelianFamily.lean`, `Family`, `aη`, `dη`, `Pη`, `isDual` (commit 25d68c0); all five locators support the retained data and comparison.
- Signatures: all six declarations independently elaborated with `#check @`; no binder lost, and neither theorem changed. The previous one-tactic checks stand.
- Library declarations opened at the pin: `TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`, line 72), and `NeronModel.restrict` with `restrict_genericι_comp_fst` (`TauCeti/AlgebraicGeometry/Neron/BaseChange.lean`, lines 158 and 171); these provide constituent objects, not the family with duality.
- Suppliers and consumers: five citations of 1.27 resolved at their open heads; 1.5 and FunctionFieldLeadingTermsPartII's Conventions and supplier contract still consume exactly the same family and generic triple.
- Automatic checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks. Independent dependency output: `depcheck: 166 roadmaps, 1132 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against ece7efb6978e` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED block). Independent `lake env lean` on `Suggested.lean`: success, only two `sorry` warnings.
- Filed text: one paragraph compared, “Owned elsewhere” of board issue 45410; departures: none. Families remain imported vocabulary, now cited to the earlier owner named in the repair of R01; the substantive statement of filed §5 is unchanged.
- Pull request prose and `roadmap-summary`: both describe the new supplier and the retained specialization correctly. No files changed outside the folder; `core = true`; no fingerprint transition requires classification.

Overlap check: read CrystalsAndSyntomicWindowsPartVII, FunctionFieldLeadingTermsPartII, AbelianDualityOnTori, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnToriPartII, NeronModelsAndHeightsPartII and EtaleCohomologyFoundations. Families and generic duality belong to CrystalsAndSyntomicWindowsPartVII §1.10; 1.27 imports them, and Part II consumes them. The other shared objects retain their owners: frames and pockets in Part VI, lisse/tame coefficients in AbelianDualityOnTori, characteristic-p duality in its Part II, Frobenius polynomials in NeronModelsAndHeightsPartII, compact supports in EtaleCohomologyFoundations. Bounds and bridge classes remain here. No new ownership conflict.

Source independence: changed passages only — seven passages compared with one source, OAI26lib's `DualAbelianFamily.lean`; no copied expression found. Largest share remains OAI26lib, 25 of 28 locator groups as counted previously. No layer was added, removed or reordered; the previous comparison of arrangement stands.

Research link: the headline targets are steps of the route from finiteness of one primary part of Ш to the Birch–Swinnerton-Dyer formula over global function fields, which OAI26TCD §1.2 (p. 2) attributes to Kato and Trihan and states as its Theorem 1.2; 4.23 is Grothendieck's cohomological L-function formula, Deligne 1974, (1.14.3). Rests on both texts, read at those locators.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails for the headline 5.24, the étale twisted length test on every smooth affine curve over a finite field: no refereed source states it, and the OpenAI development, which decision 1 covers, carries the test only for Selmer frames over 𝕋_p. Decision 1 meets the tests for the other headlines and central notions (OAI26lib, read at commit 25d68c0); 4.23 rests on Deligne, Publ. Math. IHÉS 43 (1974), read on Numdam. Field: arithmetic geometry. No source author matches the pull request's.

## Not verifiable

- No new unverifiable locator in the changed passages. Untouched source checks and their limitations stand as in the previous review.

## Source issues

- none

## For the human reviewers

- **Scope.** Headline 5.24 (README lines 26–30, section 5.24) is the roadmap's own étale form of the library's `TwistTheory` class, derived from 4.23 (Deligne 1974) and 3.22. No refereed source and no OpenAI file states it. This review was run in full on a maintainer's decision that the pull request is in scope.
- **Licence.** `Fraction.eval` and `Fraction.IsLead` (`Suggested.lean` lines 72–80) agree in name, binders and body with `PolyFrac.eval` and `PolyFrac.IsLead` of github.com/openai/math (`LFunctions/Defs.lean`). `valuation_eval_probe` has the statement and binders of `IsLead.padic` (`LFunctions/Padic.lean`). The manifest records Apache-2.0.
