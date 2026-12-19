# Review of PolynomialGaloisGroupsPartIII (pull request #7045 at 378f8e0)
**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `ce4dbea`: accepted, with no findings. The change is the line `core = true` in `metadata.toml`, which came with the merge of main and is the same as main's; the README and `Suggested.lean` are byte for byte those of the previous head, the pins are unchanged, and the file elaborates as before. One small correction (the description still calls the pull request stacked on the constructibility pull request, which has merged) and two format notes carried from the previous report, none blocking. The questions left to the human reviewers are unchanged.

## C01 — The description still says the pull request is stacked on #7032, which merged on 2026-12-18

A reader of the description is told to wait for another pull request before this one: "the constructibility block should be a roadmap of its own (that is #7032, on which this one is stacked)", then "**Merge order.** #7032 → this PR", and later "On the stacked branch". At this head main is merged in, RulerAndCompassConstructions is on main (`TauCetiRoadmap/RulerAndCompassConstructions/`), and the diff against main is this pull request's own change alone: the two roadmap folders and the removal of `TauCetiRoadmap/SolvingPolynomialEquationsByRadicals/`. The closing sentence "Opened as a draft; it is marked ready when its AI review accepts the head" is of the same kind: the pull request is no longer a draft.

The text that would be right: "(that is #7032, now merged)"; drop the line "**Merge order.** #7032 → this PR"; "On this branch" for "On the stacked branch"; drop or update the sentence about the draft. Everything else in the description was read against the head again and holds (the counts 863, 833, 6 + 16 + 8, 23 sections and 13 warnings; the README of the folder on main did not change with the merge).

## N01 — Besides its targets, the added part of `Suggested.lean` has seventeen proved API statements

As in the previous two reports (for example `lagrangeResolvent_apply`, which unfolds the definition). They are true and came over unchanged with the carried sections; the README describes them as API.

## N02 — Some locators name lines of a text extraction or of a library file, which a reader cannot resolve

As in the previous report: the Tau Ceti contract gives "`Primitive.lean`, line 114", "`Solvable.lean`, line 142" and "`Parity.lean`, line 37", and the count of 1.4 cites "`conway-hulpke-mckay` lines 282–285" beside Table 2, p. 7. The declaration's name and file, and the table and printed page, suffice.

## Previous findings

- none: the previous report (of `ce4dbea`) raised no finding and no small correction.
- N01, N02 of that report — not repaired; written again above under the same numbers.

## Verified sound

| Statement | Instances | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 7.2 `tendsto_card_primes_factorDegrees` (cited by PolynomialsOverFiniteFields, Scope) | `X³ − 2` (`S₃`); `X⁴ − 10X² + 1` (`V₄`, regular); `f = 1`; `N < 2` | `S₃`: 1, 3, 2 elements of types `(1,1,1)`, `(1,2)`, `(3)`: `1/6, 1/2, 1/3`, sum 1, as the Check. `V₄`: `1/4`, `3/4`. `f = 1`: both sides 1 at `λ = 0`, 0 otherwise. `N < 2`: `0/0 = 0`, limit unaffected | holds; README and Lean agree (monic, separable over `ℚ`, any multiset) | none |
| `metadata.toml`: `core = true` | topic and what the roadmap builds | `math.NT`; Galois groups of polynomials, Kummer theory, Frobenius densities: algebra and number theory, core areas; the line equals main's | right | none |

The rows of the previous review, of `ce4dbea`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | NumberFieldArithmetic §3.10 | yes (`Completed/NumberFieldArithmetic/README.md`, "3.10 The polynomial-side corollary, for arbitrary monic `f`") | yes; the Tau Ceti form `TauCeti.NumberField.fullCycleType_galActionHom_restrict_eq_factorDegrees` is in `TauCeti/NumberTheory/NumberField/Frobenius/CycleType.lean` at the pin | untouched section; no section changed |

- The change: `git diff ce4dbea 378f8e0` on the folder is one inserted line of `metadata.toml`; `README.md` and `Suggested.lean` are unchanged; `lake-manifest.json` and `lean-toolchain` are unchanged, so every library name checked before is at the same pin.
- Elaboration of `TauCetiRoadmap/PolynomialGaloisGroupsPartIII/Suggested.lean`: exit 0, 13 `declaration uses sorry` warnings, no error and no other warning; no `set_option`.
- Dependency check: `depcheck: 46 roadmaps, 152 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The text scanners report nothing for the folder (no process words, pull-request numbers, machine paths, sorry'd data, undeclared backticked names, gaps); the one note is the bare `import Mathlib`, which is form.
- Cross-roadmap citations: the resolver finds none missing at main and the open heads; the twelve Lean names it could not place are this roadmap's own declarations (`IsSplittingField.*`, `MvPolynomial.*`) and names of the Mathlib Archive and of a cited outside library, as in earlier rounds.
- Outside the folder, against main: the PolynomialsOverFiniteFields folder (the pull request's own, reviewed apart) and the three deleted files of SolvingPolynomialEquationsByRadicals, as the human reviewers decided. Main's copy of that roadmap has, after the constructibility layer left it, exactly the sections 1.1–1.2, 2.1–2.2, 3.1–3.3, 4.1–4.2, 5.1–5.4, 7.1–7.2 that the decision maps; no roadmap file at this head names it.
- The record: the folder's README on main did not change with the merge; against the merge base the head keeps all four layers and adds three, as before.
- Overlaps: one other open pull request changes this folder (a pin bump); it merges cleanly with this head and the description gives the order. The pull request that marked the core roadmaps has merged and is in this head.

Overlap check: read PolynomialGaloisGroups, RulerAndCompassConstructions and SolvingPolynomialEquationsByRadicals (on main; removed at this head by decision); the change adds no object; shared objects and owners as in the previous reviews (the general resolvent, ClassicalArithmeticCompletion 7.71; the level-one group `S_d`, ArithmeticDynamics 5.59; multiquadratic fields, Multiquadratic), each cited here.

Source independence: changed passages only; the change is one line of metadata and no prose, so no passage was compared and no source is involved; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 7 is Frobenius' density theorem, the polynomial form of Chebotarev's theorem (Stevenhagen–Lenstra 1996, as the README's References give it); Layer 5's Kummer correspondence is the field-theoretic form of the cohomological Kummer theory of the Local Galois groups roadmap (README Scope). Rests on the README.

Scope: mainstream mathematics — the headline targets are in Lang, *Algebra*, GTM 211, Springer 2002; Escofier, *Galois Theory*, GTM 204, Springer 2001; Stewart, *Galois Theory*, CRC 2015; and Stevenhagen–Lenstra, Math. Intelligencer 18(2) (1996). The venues of Lang, Escofier and Stevenhagen–Lenstra were verified through Crossref; Stewart's is as the README gives it.

## Not verifiable

- The items of the earlier reports stand (Escofier's exercise and page ranges; Stewart, Theorem 18.16; Stevenhagen–Lenstra §3; Lang; Pohst–Zassenhaus p. 130 and Prasolov p. 218): paywalled or not readable from a legal place. This change cites no source.

Automatic checks set aside as false positives: the check that nothing outside the roadmap folder changes flagged the three deleted files of SolvingPolynomialEquationsByRadicals (its README, `Suggested.lean` and `metadata.toml`), whose removal the human reviewers decided, and, when run by hand, the two files of PolynomialsOverFiniteFields, which is a folder of this pull request with a review of its own.

## Source issues

- none

## For the human reviewers

- **Decision.** The dissolution of SolvingPolynomialEquationsByRadicals was applied as decided: its sections are carried with only ids and citations changed (this change touches none of them), its 5.1 is cited in 6.4, its 5.4 is dropped, and the folder is removed.
- **Licence.** lean-POLY (github.com/bjbraams/lean-POLY, commit `ee86ee8`, README *Prior formalization*) is called Apache-2.0 there; its licence file was not read. `Suggested.lean` shares declaration names with it, for example `cardano`, `ferrari_prod`, `kummerField_le_kummerField_iff`, `genericPolynomial`.
- **Scope.** The description asks whether 3.4 (Cardano, Ferrari) should stay. The Mathlib Archive has `Theorems100.cubic_eq_zero_iff` and `quartic_eq_zero_iff` under invertibility of 2 and 3; 3.4 states factorizations instead.
- **Not tested.** Escofier could not be read, neither its text nor its contents page: the locators for Exercise 7.3(2), pp. 114, 116–117, and "over `ℚ`" for §12.5.4 rest on the author's reading.
