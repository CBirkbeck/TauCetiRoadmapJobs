# Review of NeukirchUchida (pull request #6839 at 98ec52a)
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of 7 changed lines, all in the module docstring of `Suggested.lean`: the sentence about a future import is gone, which repairs the one format note of the previous review. The supplier DecompositionGroupsOfNumberFields is now on main with the sections this roadmap cites, and the description matches the head. The questions left for a human are unchanged.

## Previous findings

The previous report had no finding; its one remark is accounted for here.

- N01 — repaired: the module docstring now reads "restated below with the body of DecompositionGroupsOfNumberFields §0.1 so that this file imports no other roadmap's module." and stops there; nothing describes a later edit.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsSolvablyClosed F` (Lean, restated; the changed docstring cites it) | `F = ℚ`, `X² − 2`; `F = ℝ`, `X² + 1`; `F = ℂ`; variant without `Separable` on separably closed imperfect `F`, `X^p − t` | `ℚ`, `ℝ`: group `C₂` solvable, no splitting, false. `ℂ`: true. Variant: group trivial, no splitting, so it would reject a separably closed field; the stated body accepts it | body identical to the supplier's §0.1 declaration on main (same two lines) | none |
| Arithmetic equivalence as `NumberField.dedekindZeta F = NumberField.dedekindZeta F'` (docstring, reflowed) | `F = F'`; `F = ℚ`, `F' = ℚ(i)` | equal fields: functions equal. `ℚ` against `ℚ(i)`: `ζ_{ℚ(i)} = ζ·L(χ₄)`, and `L(χ₄, 2) ≈ 0.916 ≠ 1`, so the functions differ | the equation is of functions `ℂ → ℂ`, as `NumberField.dedekindZeta` is declared at the pin; it separates the two fields | none |

Statements the change does not touch stand as in the previous review, of `c176823`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| module docstring of `Suggested.lean` | DecompositionGroupsOfNumberFields §0.1 | yes, on main | yes | §0.1 defines `IsSolvablyClosed` with the body restated here |

- Source locators checked against the text: 0; the diff changes no locator and no sentence resting on a source.
- Library declarations opened: `NumberField.dedekindZeta` in `Mathlib/NumberTheory/NumberField/DedekindZeta.lean`; no declaration named `IsSolvablyClosed` in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: DecompositionGroupsOfNumberFields §§0.1, 0.6, 1.3, 4.1, 4.3 (its folder on main equals the one at this head), FiniteGroupInvariants §7.4 (its README changed since `c176823` only in §5.1 and its supplier list), InverseGaloisAndArithmeticFundamentalGroups §IG.4.3.
- Dependency check: `depcheck: 134 roadmaps, 644 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Every automatic check passed at this head.
- Elaboration of `TauCetiRoadmap/NeukirchUchida/Suggested.lean`: succeeded, `sorry` the only warning (9 theorems). The diff touches no declaration; the elaborated types are as in the previous review, including `twistedAugmentation`, whose type does not need `[Fintype H]`.
- Files outside the folder: none against the base; main is merged into the branch and the pull request now adds only this folder. `metadata.toml` has `math.NT` and `core = true`.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read DecompositionGroupsOfNumberFields, LocalAnabelianGeometry, StableSetsOfPrimes; `IsSolvablyClosed` is owned by DecompositionGroupsOfNumberFields §0.1 and restated here under this roadmap's own namespace with a citation of the owner; StableSetsOfPrimes names the Neukirch–Uchida theorem only in two references; nothing else shared.

Source independence: changed passages only: 1 passage compared (the docstring sentence, which rests on no source), none shared; largest share NSW, 11 of about 46 locators; NSW's text and contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976, 1979). Layer 2 is the step that Saïdi–Tamagawa 2022 and Corato–Saïdi 2023 use for the m-step solvable forms; rests on the README and on the texts read.

Scope: mainstream mathematics — Uchida, Tôhoku Math. J. 31 (1979) and J. Math. Soc. Japan 28 (1976), Neukirch, Astérisque 41–42 (1977) and Invent. Math. 6 (1969), read on the papers; Saïdi–Tamagawa, J. reine angew. Math. 789 (2022), by Crossref; NSW (Springer) not read; the diff adds repairs and sources, no target.

## Filed text

Filed text: none found.

## Not verifiable

- Hoshi–Nishio 2022, Lemma 2.4, p. 8, that it covers every quadratic `k/ℚ_p`, and that `α` is defined on the generators of NSW (7.5.14): no legal copy was read (unchanged by this diff).
- NSW (7.5.14), (7.5.15), VII §5 pp. 422–423 and XII §2: no legal copy was read (unchanged by this diff).
- The description's statement that the author of `adamtopaz/NeukirchUchida` agreed to its use: not something a review can check.

## Source issues

- none

## For the human reviewers

- Provenance (README, last section before References): it says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) agreed to its use and that no code is taken; the absolute form in `Suggested.lean` is said to be the lean-eval statement `neukirch_uchida`. Neither repository was read.
- Corato–Saïdi, which carries Layer 2's relative form, is arXiv:2307.07834v1; Crossref lists no journal version. Uchida 1979 and Saïdi–Tamagawa 2022 (both refereed) use the same step.
- Not tested: NSW has the largest share of the locators (11 of about 46) and could not be read, so wording and arrangement were not compared with it.
- The Check of §3.3 says a construction in NSW VII §5 "contains a mistake". The errata kept by A. Schmidt say so at pp. 422–423, and Ishii's note (author's web page, not refereed) shows it. The sentence carries no target.
