# Review of AnticyclotomicLocalUnits (pull request #5277 at 3c1951c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 47 lines changed since `a7e3662`: they are the generated `STATUS.md` and `PROGRESS.md` that the merge of `main` brought in, and `README.md` and `Suggested.lean` are unchanged. Accepted with no finding. There are two small corrections (the one statement of `Suggested.lean` is proved by the pinned Tau Ceti and should be named rather than restated; the description counts eight changed Lean files where the head has seven) and two format notes carried over, none blocking. Nothing is left for a human to decide.

## C01 — The one statement of `Suggested.lean` is a theorem of the pinned Tau Ceti

`exists_auxiliaryQuadraticField` (line 62) asks an implementer for nothing: the pinned Tau Ceti proves it as `TauCeti.NumberField.exists_auxiliaryQuadraticField`, in `TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.lean`, with the same binders and the same conclusion. On a copy of the file that imports that module, replacing `sorry` by `exact TauCeti.NumberField.exists_auxiliaryQuadraticField p hp hp2` elaborates with no error and no warning. The roadmap's own generated status page, updated by this merge, lists the library theorem under its named results.

The item is the roadmap's own and stays in the README. The smallest repair is the one this pull request already makes in three other roadmaps: drop the restatement from `Suggested.lean` (its module docstring then says the file states no headline and why), and in §4.1 (README line 534) replace “The headline `exists_auxiliaryQuadraticField` states this …” by the statement followed by a line `` *In Tau Ceti:* `TauCeti.NumberField.exists_auxiliaryQuadraticField`. `` The assembly with the CM character, period and auxiliary prime remains a target of §4.1.

## C02 — The description counts eight changed Lean files; the head changes seven

The description says “README files (24) and eight Lean files” and “In `NoncommutativeAndEquivariantIwasawa/Suggested.lean` and `ModpRepresentationsOfGL2OverLocalFields/Suggested.lean` the deprecated `continuous_subtype_val` becomes `continuous_subtypeVal`”. Against the merge base `72435ad` the head changes 24 READMEs and seven `Suggested.lean` files; `ModpRepresentationsOfGL2OverLocalFields/Suggested.lean` is not among them, because `main` already reads `continuous_subtypeVal` there (line 239) and the merge made the two identical. The text would be right as “README files (24) and seven Lean files”, with ModpRepresentationsOfGL2OverLocalFields dropped from that sentence and “The seven files build”.

## N01 — README, throughout: locators into a text extraction

Forty-nine lines carry a locator of the form “BKO21 line 249” beside the theorem and printed-page locators (for example under §0.1); a reader holding the published article cannot resolve them. Untouched text; §4.6 has none.

## N02 — The id SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request and #4856 each add a section under that id to the same supplier: the second to merge renumbers its addition and its citations. This folder cites neither.

## Previous findings

The previous review, of `a7e3662`, had no finding (R); its other remarks are accounted for here.

- C01 (title's 47 against the description's 45) — repaired: the title now reads “Close 45 declared supplier gaps, …”, agreeing with the description.
- N01 (extraction-line locators) — not repaired, untouched text; kept as N01.
- N02 (two adders of §SR.5.4) — still so at this head; kept as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.1 conductor exponent (cited by the changed status text) | χ=1; exact order p; exact order p² | c=0, even, Ξ⁺; first level 1, c=2, Ξ⁺; first level 2, c=3, Ξ⁻; wrong variant c=r gives 1, 2: parities flipped | agrees with the route's c=r+1 and with the library's “first level is r” | none |
| §4.1 / `exists_auxiliaryQuadraticField` | p=3 with D=−7; p=2 | −7≡1 mod 8 so 2 splits; (−7/3)=(2/3)=−1 inert; h=1, 3∤1. p=2: split and inert incompatible, so p≠2 needed | true; closed by one `exact` with the pinned library theorem | C01 |

No statement of the README or of `Suggested.lean` changed; the rows of the previous reports for untouched statements stand as in the previous review, of `a7e3662`.

No section of the README changed since `a7e3662`; the citations of §4.6, the unit this pull request adds, were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | PadicHodgeRegulators §1.4 | yes (“1.4 Kato's dual exponential”) | yes: the dual exponential and its adjunction | supplier file unchanged since `a7e3662` |
| §4.6 | ClassFieldTheory Layer 7 | yes (“the absolute local Artin map, its normalizations, and conductors”) | yes: Art_Φ and its normalisation | supplier file unchanged since `a7e3662` |
| InertAnticyclotomicCMMainConjecture §2.2 (the consumer) | AnticyclotomicLocalUnits §4.6 | yes | yes, as in the previous review | consumer file unchanged since `a7e3662` |

- Folder against `a7e3662`: 47 lines, all in the generated `STATUS.md` (40) and `PROGRESS.md` (7), identical to `main`'s. Against the merge base `72435ad`: `README.md` only, 17 lines (16 added, 1 replaced), one heading added (§4.6), no layer or item removed or retitled, `Suggested.lean` untouched, no `gap:` token or “must provide” contract. The pins are unchanged since `a7e3662`.
- Pull request text against the head: title's 45 agrees with the description; “35 new units in 16 supplier roadmaps”, with this roadmap's §4.6 in the table, holds; “README files (24)” holds; “eight Lean files” does not (C02). Nothing outside the 24 named folders changes against the merge base (31 files: 24 READMEs, 7 Lean files). The quoted description is cut inside its Notes for review; what follows the cut was not read.
- Source locators checked: none new; no cited passage changed. The seeded sample falls in no changed passage.
- Library declarations opened: 1, `TauCeti.NumberField.exists_auxiliaryQuadraticField` in `TauCeti/NumberTheory/NumberField/Quadratic/AuxiliaryField.lean` at the pin, statement compared binder by binder with `Suggested.lean` line 62 and confirmed by the probe.
- Cross-roadmap citations resolved: 3 rows above.
- Dependency check, run as prescribed: `depcheck: 24 roadmaps, 112 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass (a note on the bare `import Mathlib`, not a remark). `lake env lean` on `TauCetiRoadmap/AnticyclotomicLocalUnits/Suggested.lean`: exit 0, `sorry` at line 62 the only warning. `#check`-level comparison: the one elaborated signature matches §4.1 (every odd prime, native number field, degree 2, totally complex, (2)=PQ with P≠Q prime, (p) prime, p∤h); no section binder to lose.

Overlap check: read InertAnticyclotomicCMMainConjecture, LubinTateFormalModulesAndQuasiCanonicalLifts, ModularIwasawaMainConjecturesPartII (scopes as read in the earlier reviews; the folder's README is unchanged); the Lubin–Tate dual-exponential law for local units at an inert prime is owned here and consumed by InertAnticyclotomicCMMainConjecture §2.2; the neighbouring-lattice theorem is owned by LubinTateFormalModulesAndQuasiCanonicalLifts §7.6, which leaves the Hecke and local-point recurrences to this roadmap; nothing else shared. No cited id is dropped by an open pull request; #5417, the one other open pull request that changes this folder, merges cleanly with this one.

Source independence: changed passages only; the changed passages are generated status text citing no source, so 0 passages compared with 0 sources this round; largest share BKO21; contents not compared, since no layer is added, removed or reordered.

Research link: the end theorem is Rubin's conjecture (Rubin, 1987) on the signed decomposition of anticyclotomic local units at an inert prime, proved by Burungale, Kobayashi and Ota (2021); §4.6 is Wiles's explicit reciprocity law (1978) in Kato's form (1993), which they use for their (3.6). Rests on the README's Summary and BKO21 §3.0.2.

## Not verifiable

- Kato93, Chapter II, Theorem 2.1.7: settled as uncertified; untouched by this change.
- The part of the description after the cut of the quoted text (the end of Notes for review): outside this check.

## Source issues

- none

## For the human reviewers

- none
