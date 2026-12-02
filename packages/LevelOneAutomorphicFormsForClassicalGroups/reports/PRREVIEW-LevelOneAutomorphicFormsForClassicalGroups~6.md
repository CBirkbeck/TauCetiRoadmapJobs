# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #2285 at ed0a93c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The five changed lines repair the locator in §1.3, which I checked against CT20 at each of the three sections now cited, and the pull request's description now agrees with the head on which masses are determined and on where the rank-16 hypothesis `H₁₆` enters. One format note is carried over (two headings), not blocking. The questions left to the human reviewers are those of the previous review: the standing of `H₁₆` as a named hypothesis, and the ninth gap that the plan does not list.

## N01 — Two headings name masses their sections no longer determine

"4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1477) and "4.17 The masses of Sp₁₆" (line 1556) stand over text that determines the masses only through `SO₁₃` and `Sp₁₂` (line 1480). The section numbers are cited elsewhere and should stay; the wording after the number could say "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known".

## Previous findings

The previous review (at `bbf27d2`) had no finding; its two small corrections and its format note stand as follows.

- C01 — repaired: the description now reads "exact recovery for `SO_d` (`d ≤ 13`) and `Sp_{2n}` (`n ≤ 6`)" and "under the rank-16 hypothesis `H₁₆`, of the regular self-dual ones in weight 24".
- C02 — repaired: §1.3, lines 219–220, "(CT20 §1.1 for the forms, §1.4 for the groups with discrete series, §3.2 for regular forms)"; each of the three is at its locator.
- N01 — not repaired: the headings of 4.13 and 4.17 are unchanged; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.3 integral models and their locators | `x₁x₃ + x₂²`; `x₁x₂`; `SO₆`; `SO₂` | polar Gram determinant `−2`, half-discriminant `−1`, a unit: regular, degenerate at 2; determinant `−1`; `SO₆` excluded (CT20 line 331); `SO₂` outside `SO_{4n}` | holds | none |
| §1.3 locators | CT20 §1.1, §1.4, §3.2 | forms at CT20 lines 164–166, 180 (§1.1 starts line 84); discrete series at lines 328–332; "regular" defined at line 1172 (§3.2 starts line 1147) | holds | none |
| Description, paragraph 2 | against §4.13, §5.10 | description: `d ≤ 13`, `n ≤ 6`, weight 24 under `H₁₆`; README lines 1480, 1578, 1812: the same | agrees | none |
| Description, gaps | count of `gap:` contracts | description nine (2 + 1 + 2 + 1 + 1 + 1 + 1); README nine "must provide" entries, lines 3044–3231 | agrees | none |
| Description, `H₁₆` weights | `k − i` for both weights | `(13,13,13,13,12,12,9,9)` gives `12,11,10,9,7,6,2,1`; `(13,13,13,13,12,12,11,9)` gives `12,11,10,9,7,6,4,1`; README lines 147, 2301, 2387 | agrees | none |

The rows for the untouched statements stand as in the previous review, of `bbf27d2`.

- Source locators checked against the cached text: CT20 3 (lines 164–180, 328–332, 1169–1174), with the section starts at lines 84, 328, 1060, 1147.
- Library declarations opened at the pin: none this round; no Lean statement changed (the diff since `bbf27d2` is 5 lines of README.md only).
- Cross-roadmap citations: the changed passage cites none; the citation resolver lists none found nowhere for the README at this head.
- Automatic checks at this head: all passed, the targeted build included. Dependency check: `depcheck: 34 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: `sorry` the only warning (lines 92, 135, 148, 160). The file is unchanged since `bbf27d2`, so the one-tactic probe and the signature comparison of that review stand.
- Pull-request text: the title, the summary block and the six prose paragraphs were read against the head (the masses determined, the four Lean theorems and their sections 4.7, 8.5, 8.6, the nine gaps, the two genus-8 weights, the library inputs of lines 2947–3021); no sentence is contradicted and no change is left unstated (the pull request adds the roadmap; nothing is removed).
- Declared gaps: the eight slugs of the plan and the ninth of the README each name a supplier and a section and state one precise need; unchanged since `bbf27d2`. The acceptance is conditional on them.
- Overlap check: read SiegelModularForms, Rank24LatticeConstructions, OrthogonalTamagawaAndLatticeMass; shared: level-one Siegel operator, genus-`g` and harmonic theta maps, singular-range statements (owner this roadmap, SiegelModularForms cites them); the Leech lattice (owner Rank24LatticeConstructions, cited). The changed passage adds no object; no open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only: 1 passage compared with 1 source (CT20), none shared (a locator list of fourteen words); largest share CT20, 122 of 182 source citations as counted in the previous review; contents not compared again, the diff adds, removes and reorders no layer.
- Research link: The targets are the classification theorems of Chenevier–Lannes (2014, Théorème F) and Chenevier–Taïbi (2020, Theorems 1–5 and Corollary 1), built on Arthur's endoscopic classification and Taïbi (2017); Chenevier–Taïbi (2019) realizes the weight-13 forms on the Leech lattice. Rests on the README's sources.

## Not verifiable

- That `H₁₆` follows from the published masses of `SO₁₆`: CT20 Theorems 5 and 6 assert it and refer to data on the authors' web page, which is not a text I could check.
- KT87 (uncertified) for §4.10, and Böcherer 1989, Theorem 5, for §6.12: cited by locator only.
- The seeded sample was not reopened: none of its fifteen targets falls in the changed passage (§1.3), and the previous review's checks of them stand.

## Source issues

- none

## For the human reviewers

- **Scope.** CT20 Theorem 5 and Theorem 1 in genus 7–8 are unconditional in the source (Theorems 6–7, masses on the authors' web page). The README states §5.10(b) and two vanishings of §7.8 under `H₁₆` (§5.9), and §7.3(b)–(c) in undetermined masses; no roadmap owns them.
- **Declared gaps.** `gap:scalar-lowest-weight-packet-character` (README line 3124) has no entry in the `gaps` list of `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json`, which has eight slugs.
- **Scope.** The remaining headline theorems are computer-assisted in the source: about 12,000 interval-arithmetic exclusions and rank computations on matrices with up to 598 columns (CT20 §§3.3, 4.1), with data on the authors' web page.
- **Licence.** BoechererNote is an unpublished note on an author's page and the only source of §8.7's orders.
- **Licence.** The tables of §§6.9, 7.8 and 7.9 state the content of CL14 Table C.5 and CT20 Tables 5–6 in the README's own columns; the previous review re-derived the 223 candidates behind them by enumeration.
- **Source deviation.** §6.11 uses the rational `ℓ = 7/5` where CL14 (proof of IX Proposition 3.38) uses `ℓ = log 4`; the ten negativity checks are therefore not the source's.
