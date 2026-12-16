# Review of EllipticCurveModularityTotallyReal (pull request #4629 at 77fcae4)

**Verdict:** accepted

**Summary.** An incremental re-review of 6 changed lines since `ff785d3`, with the title and description read against this head. The three changed citations (the Conventions entry **Modular** to §AG2.0.8, and §1.4's statement and *Needs:* line to §AG2.P.4 of AutomorphicGaloisRepresentationsPartII) resolve to sections that define what is used, and they repair the previous review's point about the description's retargeting rule. Accepted with no finding; two small corrections (the gaps inherited from main; the description has no entry for this folder) and one format note, none blocking. Two questions on scope and licence are left to the human reviewers.

## C01 — Untouched text: three supplier gaps inherited from main remain in §§2.2, 2.4 and 4.3 and in the supplier contracts

The totally real weight-two lifting theorem, the solvable residual lift in cohomological weight and the field of definition of CM endomorphisms are still owned by no roadmap, so §§2.2, 2.4 and 4.3 rest on statements that nothing states. The tokens `gap:totally-real-weight-two-lifting`, `gap:totally-real-solvable-residual-cohomological-weight` and `gap:cm-elliptic-endomorphism-field` stand at lines 613, 627, 738, 789–790, 1010, 1045 and 1131, and the "What <Supplier> must provide" contracts at lines 1380, 1468 and 1507. This pull request did not write them.

The repair is to state each in its supplier (GL2ModularityLifting, GL2AutomorphicRepresentationsAndTransfer, ComplexMultiplicationAndExplicitReciprocity) as a new section at the end of the layer whose subject it is, and to cite that section; or to leave them to the open pull request that closes the declared supplier gaps (#5277), as the previous review noted.

## C02 — The description has no entry for this roadmap, and its general rule does not describe what this head does to it

The description's entries run from EllipticCurveModularity to EllipticCurves with none for EllipticCurveModularityTotallyReal, so a reader learns of this folder's change only from the general sentence "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise". The head retargets five citations of AutomorphicGaloisRepresentationsPartII (to §AG2.0.8 at lines 86 and 921, to §AG2.P.4 at lines 348, 368 and 563) but keeps layer citations that name one section's object: "the Hilbert-member identification of AG2.P" in the Conventions (line 87) and "the AG2.P member identification" in §4.1 (lines 913 and 922), the object of §AG2.P.5. Those citations resolve, so nothing in the README is false.

An entry such as this would be right: "EllipticCurveModularityTotallyReal: no layer is divided. Five citations of AutomorphicGaloisRepresentationsPartII name §AG2.0.8 (`IsAttached`) and §AG2.P.4 (the weak predicate on the shared carrier) in place of the layers AG2.0 and AG2.P; its other citations of those layers stay layer citations, among them the Hilbert-member identification of §AG2.P.5 in the Conventions and §4.1." Alternatively, cite §AG2.P.5 at lines 87, 913 and 922.

## N01 — Untouched text: 42 locators in the README point into the project's line-numbered extractions

Locators such as "LeHung26 lines 270–271" (§4.1) and "OpenAI26 line 480" (§1.4) occur throughout, and the References add (line 1533) that "line references use the line-numbered extractions of those versions". A reader holding the published or arXiv text cannot resolve them. Each stands beside the source's own section, theorem or printed page, so dropping the `<id> line(s) N` parentheticals and that sentence loses nothing.

## Previous findings

The previous report (of `ff785d3`) had no finding (no R-numbered remark); its three non-blocking remarks stand as follows.

- C01 (previous) — not repaired: the three `gap:` tokens and the three "must provide" contracts stand at the same lines; untouched text inherited from main. Written again as C01.
- C02 (previous) — repaired: line 86 reads "predicate `IsAttached` of AutomorphicGaloisRepresentationsPartII §AG2.0.8" and line 348 "of AutomorphicGaloisRepresentationsPartII §AG2.P.4"; §1.4's *Needs:* (line 368) now agrees with its layer's Dependencies. What remains of the description is C02.
- N01 (previous) — not repaired: 42 line-number locators and the sentence at line 1533 remain. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions **Modular**, citing §AG2.0.8 `IsAttached` | 11a1 over ℚ at v = 2, 3; type (2,0), n = 2 | v=3: `H¹` geometric Frobenius `X² + X + 3` (`a₃ = −1`); `X² − t_vX + q_vs_v`, t = −1, q = 3, s = 1: same. v=2: `X² + 2X + 2` both sides | §AG2.0.8 is a good-place geometric-Frobenius condition with uniqueness for semisimple r, as the entry uses it | none |
| §1.4 descended system, citing §AG2.P.4 `Weak` | clause by clause; rank 2, L a number field; Tate line | carrier of §5.0d, any number field, `n ≥ 1`: 2 ≥ 1; nonzero constant term: `q_v ≠ 0`; labels `{0,1}`; `det = ε⁻¹`: label 1 = 0+1; crystalline off S above ℓ: good reduction | every clause of Weak has a supplier in §1.4; Strict is not claimed | none |
| §1.4 oddness | k totally real, complex conjugation c | `ε_ℓ(c) = −1` so `ε_ℓ⁻¹(c) = −1`; `det W_θ(c) = −1` | consistent with the determinant `ε_ℓ⁻¹` | none |

The rows for the untouched statements (the two headline theorems of `Suggested.lean`, §§4.1 and 4.4) stand as in the previous review, of `ff785d3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, **Modular** | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes (that README is main's at this head) | yes: `IsAttached` at good places, geometric Frobenius, `IsAttached.unique` for semisimple r | changed citation |
| Conventions, **Modular** | AutomorphicGaloisRepresentationsPartII AG2.P | yes, as a layer | yes: §AG2.P.5, the Hilbert member | unchanged; see C02 |
| §1.4 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: `Weak` (unramified with common polynomials off S, de Rham with labelled multisets, crystalline off S above ℓ) on the §5.0d carrier, any number field, rank `n ≥ 1` | changed citation (statement and *Needs:*) |
| §1.4 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: the raw carrier §AG2.P.4 itself takes from it | unchanged |
| §1.4 | EtaleCohomologyFoundations §0.11 | yes | yes: trace and curve duality (the cup product) | unchanged |
| §1.4 | EllipticCurveModularityImaginaryQuadratic §4.1 | yes; this pull request changes three other lines of that README | yes: the character systems and `character_system_properties` | unchanged |
| §1.4 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes, as a layer | yes: semisimplicity | unchanged |
| §1.4 | AbelianSchemesAndArithmeticModuli A4.1, A6.11 | yes | yes: Tate module; its characteristic polynomial | unchanged |
| §1.4 | NeronModelsAndSemistableAbelianVarieties §§5.1, 5.3 | yes | yes: Néron–Ogg–Shafarevich; the p-adic comparison at the residue prime | unchanged |
| §1.4 | ArithmeticGaloisRepresentations §4.1 | yes | yes: complex conjugation and oddness | unchanged |

- Source locators checked against the text: none new; no changed passage carries a locator, and the sampled targets lie in untouched text the previous review read.
- Library declarations opened: none; no changed passage names one. `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved at this head: the 10 rows above.
- Record against main: 4 layers, none removed, retitled or added; no heading and no Lean declaration changed; the folder differs from main in five citation lines. Every file the pull request changes lies in a roadmap folder it owns.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `declaration uses sorry` warnings (lines 58 and 80), nothing else.
- Pull request text: the title describes the pull request as a whole (no layer of this folder is divided); the AutomorphicGaloisRepresentationsPartII bullet (main's ids are cited) agrees with this head; the missing entry is C02. The description as quoted is cut after the entry for RelativeFarguesFontainePartII; what follows was not read.

Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. The change adds no object. Of the open pull requests changing this folder, #5277 conflicts with this one in another folder only and #5417 merges cleanly.

Source independence: changed passages only; 3 passages (the Conventions entry **Modular**, §1.4's assembly sentence, §1.4's *Needs:* line) compared with 2 sources (OpenAI26 Proposition 5.1, LeHung26 §3.4), none shared: the change replaces citation ids only; largest share LeHung26, as in the previous review; contents not compared, no layer added, removed or reordered.

Research link: The endpoint (§4.4) extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to every totally real field by Le Hung's 2026 prime switch, on the geometric inputs of OpenAI 2026 and the lifting theorems of Breuil–Diamond 2014, Kisin 2009 and Barnet-Lamb–Gee–Geraghty 2012–13; rests on the README and LeHung26 as read.

## Not verifiable

- None in the changed passages.
- The part of the description after the cut of the quoted text.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26, is an unrefereed 2026 draft; its §5.1 states its Theorem 1.1 conditionally on the geometric inputs of OpenAI26, also an unrefereed 2026 preprint.
- Licence: OpenAI26 is read from a file in a public code repository (README References); no licence was found stated for the copy read.
