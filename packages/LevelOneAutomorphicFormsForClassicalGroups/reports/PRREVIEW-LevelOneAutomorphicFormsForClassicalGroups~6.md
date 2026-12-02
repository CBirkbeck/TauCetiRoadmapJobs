# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #2285 at ed0a93c)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one changed passage, the locator in §1.3, now points to the sections of CT20 that contain the two integral forms, the discrete-series restriction and the definition of a regular form, and the description's second paragraph now gives the mass ranges and the hypothesis `H₁₆` as the head has them; the title and the rest of the description agree with the head. One format note is carried from the previous review, not blocking. The questions left to the human reviewers are unchanged.

## N01 — Two headings name masses their sections do not determine

"4.13 Mass tables through SO₁₇ and Sp₁₆" and "4.17 The masses of Sp₁₆" (lines 1477, 1556) stand over text that determines the masses only through `SO₁₃` and `Sp₁₂` and proves a recovery statement for every permitted group. The numbers are cited elsewhere and should stay; the words after them could read "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known".

## Previous findings

The previous review (at `bbf27d2`) had no finding; its two small corrections and its format note:

- C01 — repaired: the description now reads "exact recovery for `SO_d` (`d ≤ 13`) and `Sp_{2n}` (`n ≤ 6`)" and "under the rank-16 hypothesis `H₁₆`, of the regular self-dual ones in weight 24", as §4.13 and §5.10(b) state.
- C02 — repaired: §1.3, lines 219–220, reads "(CT20 §1.1 for the forms, §1.4 for the groups with discrete series, §3.2 for regular forms)"; each of the three is at its section (CT20 lines 164–180, 328–331, 1169–1174).
- N01 — not repaired: the headings of §4.13 and §4.17 are as before; written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.3 integral models and their locator | `x₁x₃ + x₂²`; `x₁x₂`; the three cited sections | polar Gram determinants `−2` (half-discriminant a unit) and `−1`; forms at CT20 lines 164–180 (§1.1 runs 84–184); discrete series at 329–331 (§1.4); "regular" at 1172 (§3.2 begins 1147) | holds; locator exact | none |
| Pull-request description, paragraph 2 | against §4.13 and §5.10 | description: `d ≤ 13`, `n ≤ 6`, weight 24 under `H₁₆`; head: `Sp₂, …, Sp₁₂`, permitted `SO_d` with `d ≤ 13` (line 1480), `H₁₆` at §5.10(b) | agrees | none |
| Description, gaps paragraph | the `gap:` contracts of the README | description names nine with seven suppliers; README has nine slugs (lines 3044, 3051, 3103, 3114, 3124, 3145, 3170, 3220, 3231), same suppliers | agrees | none |
| Description, `Suggested.lean` paragraph | the file's theorems and their sections | four theorems (lines 92, 135, 148, 160), §4.7, §8.5 twice, §8.6; eight declarations with the four definitions | agrees | none |
| Description, "Large computations" | §4.13 Checks, §7.3, §7.8 | fifteen groups: six symplectic `n ≤ 6`, nine orthogonal `d ∈ {3,4,5,7,8,9,11,12,13}`; `6 + 9 = 15`; two genus-8 weights under `H₁₆` | agrees | none |

The rows for the statements the change does not touch stand as in the previous review, of `bbf27d2`.

- Source locators checked against the cached text: CT20 3 (lines 164–180, 328–331, 1147–1174), with its table of contents (lines 54–80) for the section boundaries.
- Library declarations opened at the pin: none this round; the change touches no Lean statement and no library citation.
- Cross-roadmap citations: the changed passage has none; the tool's resolution of the README's citations at this head lists none unresolved.
- Automatic checks at this head: all passed, the targeted build included. Dependency check: `depcheck: 34 roadmaps, 260 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder; since `bbf27d2` only `README.md` changed (3 insertions, 2 deletions).
- Elaboration of `Suggested.lean`: `sorry` the only warning (lines 92, 135, 148, 160). The file is unchanged since `bbf27d2`, so the one-tactic probe and the signature comparison of the previous review stand.
- Seeded sample: no sampled target falls in the changed passage. Declared gaps: unchanged, nine in the README; the acceptance is conditional on them.
- Pull request's text: the title, the summary block and every paragraph of the description read against the head (classification counts 11, 13, 3; genera 8, 12, 16, 24; layers 6–8; the Mathlib and Tau Ceti inputs named); no sentence contradicted, no removal or supplier change left unstated (the pull request adds the folder).
- Overlap check: read SiegelModularForms, Rank24LatticeConstructions, OrthogonalTamagawaAndLatticeMass on main (no open roadmap changes this folder or drops an id it cites); shared as before: the level-one Siegel operator, the genus-`g` and harmonic theta maps and the singular-range statements (owner this roadmap, SiegelModularForms cites them); the Leech lattice (owner Rank24LatticeConstructions, cited); the regular packet character (owner ModularityAndLanglandsExtensions §3.21, cited).
- Source independence: changed passages only: 1 passage compared with 1 source (CT20), none shared; largest share CT20, 122 of 182 source citations; contents compared with CT20 in the previous review: independent, and the change adds, removes or reorders no layer.
- Research link: The targets are the classification theorems of Chenevier–Lannes (2014, Théorème F) and Chenevier–Taïbi (2020, Theorems 1–5 and Corollary 1), built on Arthur's endoscopic classification and Taïbi (2017); Chenevier–Taïbi (2019) realizes the weight-13 forms on the Leech lattice. Rests on the README's sources.

## Not verifiable

- That `H₁₆` follows from the published masses of `SO₁₆`: CT20 Theorems 5 and 6 assert it and refer to data on the authors' web page, which is not a text I could check.
- KT87 (uncertified) for §4.10, and Böcherer 1989, Theorem 5, for §6.12: cited by locator only.
- The description as quoted may be cut after its generated blocks; what follows a cut was not read.

## Source issues

- none

## For the human reviewers

- **Scope.** CT20 Theorem 5 and Theorem 1 in genus 7–8 are unconditional in the source (Theorems 6–7, masses on the authors' web page). The README states §5.10(b) and two vanishings of §7.8 under `H₁₆` (§5.9), and §7.3(b)–(c) in undetermined masses; no roadmap owns them.
- **Declared gaps.** `gap:scalar-lowest-weight-packet-character` (README line 3124) has no entry in the `gaps` list of `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json`, which has eight slugs.
- **Scope.** The remaining headline theorems are computer-assisted in the source: about 12,000 interval-arithmetic exclusions and rank computations on matrices with up to 598 columns (CT20 §§3.3, 4.1), with data on the authors' web page.
- **Licence.** BoechererNote is an unpublished note on an author's page and the only source of §8.7's orders.
- **Licence.** The tables of §§6.9, 7.8 and 7.9 state the content of CL14 Table C.5 and CT20 Tables 5–6 in the README's own columns; an earlier review re-derived the 223 candidates behind them by enumeration.
- **Source deviation.** §6.11 uses the rational `ℓ = 7/5` where CL14 (proof of IX Proposition 3.38) uses `ℓ = log 4`; the ten negativity checks are therefore not the source's.
