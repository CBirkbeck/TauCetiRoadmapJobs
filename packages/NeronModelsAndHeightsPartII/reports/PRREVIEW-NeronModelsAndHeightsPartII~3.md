# Review of NeronModelsAndHeightsPartII (pull request #9835 at 0cb9f20)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings, small corrections or format notes remain for this folder. The revised description repairs the three earlier wording corrections and matches the unchanged roadmap and its supplier additions. The supplier-number collision remains deferred as D01; attribution of adapted definitions remains for human review.

## Deferred findings

- D01 — stands

## Previous findings

The previous review had no R findings.

- C01 — repaired: the `roadmap-summary` block now says the two parts supply Néron-model, local-factor and height statements for the conditional BSD input, matching README lines 6–9.
- C02 — repaired: the block now names HeightsRationalPointsAndObstructions §5.13b “via Lang–Néron” and distinguishes the formal library's descent route, as README §3.4 does.
- C03 — repaired: the description supplies its four promised items, with the corresponding section numbers for Frobenius polynomials, local factors, heights and regulators, and proper-model heights.
- C04 — not repaired: deferred (D01).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Description's Frobenius claim; README §§1.1, 1.6 | Gₘ/𝔽₅, extensions of degrees 1 and 2; P=X−1/5 | Root products: 4/5, 24/25. Normalized counts: 4/5, 24/25. Root bound: 1/25≤1/5; arithmetic candidate: 25>1/5. | Equal; inverse convention distinguished | none |

The untouched statements' adversarial rows stand as in the previous review of `ec8eeec`.

- Change: 0 folder lines, 0 declarations and 0 source locators changed; the triple-dot diff outside the six authorized folders and fingerprint record is empty; `core = true` remains present.
- Description: title, summary block, prose, six supplier additions and the 39-entry editorial record checked against the head; C01–C03 repaired, no new correction. OAI26lib, FrobeniusPolynomials/Spec.lean, `Result` and `Available`, reopened for the Frobenius claim.
- Supplier compatibility: HeightsRationalPointsAndObstructions §5.13b still uses §1.10; its widened §1.20 retains the finite-constant normalization used here. The six A4.15 citations and eight lines citing SchemeAndStackFoundations §3.9 match the description's inventory.
- Automatic checks: the supplied targeted build passed; the full gate rerun passed every check, including dependency, section and supplier-gap checks; none set aside.
- Elaboration: direct `lake env lean` on Suggested.lean succeeded, with exactly six `sorry` warnings and no other warnings or errors; no Lean statement changed.
- Filed text: 0 changed sections compared; departures: none. The five-section comparison with board issue 45399 at `ec8eeec` stands; the description preserves its stated end goal.

Dependency-check output: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`.

Section-check output: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Open suppliers resolved to #8589 at b7db0ce, #9810 at f7d698f, #9780 at 5ba7b08, #8864 at f01f9a3 and #8015 at a9f7fc6.

Overlap check: the ownership audit at `ec8eeec` stands. Read FunctionFieldLeadingTermsPartII (#9869) and FunctionFieldLeadingTermsPartIV (#9893): they consume these heights and local factors and own the later arithmetic package and BSD comparison. No competing owner or dropped cited id is reported; #9780 remains explicitly named before this PR. The two supplier-id collisions remain D01.

Source independence: changed passages only; one revised Frobenius-summary passage compared with one source, OAI26lib's `Result`/`Available`, with no copied exposition. No roadmap passage, source locator or layer arrangement changed. The prior arrangement comparison stands: OAI26lib held 17 of 25 citation groups, with no one-to-one source-chapter plan.

Research link: These are the local-factor, volume and regulator terms of function-field BSD in OpenAI (2026), §1.2 and Lemmas 13.7 and 13.12. Finite generation uses Lang–Néron, Conrad (2006), Theorem 7.1/Corollary 7.2; normalization uses Remark 9.9/Theorem 9.10. This connection is explicit in the README and those texts.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the unrefereed OpenAI development and its BSD inputs. The field is arithmetic geometry; the lowest rung uses native schemes, line bundles and Tate modules. EGA IV₄ (IHÉS 32, 1967) and Conrad (Enseign. Math. 52, 2006) supply published background. No cited author matches CBirkbeck.

## Not verifiable

- The external OAI26lib development was not rebuilt; the previous review's proof-audit limitation remains.

## Source issues

- none

## For the human reviewers

- Assess attribution for Suggested.lean's IsHeight and IsRegulator, adapted from OAI26lib's FunctionFieldBSD/Heights/NeronTateHeight.lean and Reg.lean at 25d68c0. The [OpenAI repository](https://github.com/openai/math) identifies its licence as Apache-2.0; the native-carrier adaptation is visible at lines 227 and 266.
