# Review of ClassFieldTheory (pull request #7026 at 5b7969e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `4bedce6`, together with the pull request's title and description. The change repairs the one small correction of the previous review: §7.2 now says that `TauCeti.hilbertSymbolHom d` takes, after `d`, a proof that the norm group has index dividing two, and names the declarations that supply it; each was opened at the pin and the square case was elaborated. The title and description agree with this head. Accepted with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- The previous report had no finding (R). Its small correction C01 — repaired: "after `d` it takes a proof that this group has index dividing two: the index is `1` when `d` is a square (…), and `2` otherwise, by … for `K` nonarchimedean and by the first item below for `ℂ/ℝ`", with both lemmas in the *Needs* line and the supplier table.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §7.2 (changed): `hilbertSymbolHom d` takes a proof of index dividing two; index `1` for a square `d` | `d = 1` over `ℚ₃`, `ℝ`, `ℂ` | `x² − y²` represents every unit when 2 is invertible, subgroup `⊤`, index `1`; lemma needs `[Invertible 2]` only, so covers `ℝ`, `ℂ` | true; term elaborates with `index_top` | none |
| §7.2 (changed): index `2` for a nonsquare `d`, `K` nonarchimedean | `ℚ₃`, `d = −1`; `ℚ₂`, `d = −1`; `ℚ₃`, `d = 3` | `(−1,3)₃ = −1`, units all norms: index 2; `(−1,−1)₂ = −1`, `(−1,2)₂ = 1`: index 2; `(3,−1)₃ = −1`: index 2 | true; lemma hypotheses: nonarchimedean local, `2 ≠ 0`, `¬IsSquare d`, matching "`char K ≠ 2`" | none |
| §7.2 (changed): index `2` for nonsquare `d` over `ℝ` "by the first item" | `K = ℝ`, `d = −1`; `K = ℂ` | `x² + y²` takes the positive reals: index 2, as the first item says of `ℂ/ℝ`; over `ℂ` every `d` is a square, index 1 | true | none |
| §7.2: kernel of `hilbertSymbolHom d` is the norms from `K[X]/(X² − d)` | `ℚ₃`, `d = −1` | kernel `{a : v₃(a) even}` = `N(ℚ₃(i)ˣ)`; `ker_hilbertSymbolHom` takes the same index proof | agrees with `η` | none |

The rows of the previous review for untouched statements stand as in the previous review, of `4bedce6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.2 (remark, untouched) | FunctionFieldArithmetic §4.11 | yes, at this head | yes: the quadratic character of a function field, product of the §7.2 local characters | a consumer; the changed sentences cite no roadmap |

- Library declarations opened at the pin: `hilbertSymbolHom`, `ker_hilbertSymbolHom`, `quadraticNormSubgroup_eq_top_of_isSquare` (`TauCeti/NumberTheory/HilbertSymbol/NormSubgroup.lean`); `quadraticNormSubgroup_index_eq_two_of_not_isSquare` (`TauCeti/NumberTheory/LocalField/QuadraticForm/Bimultiplicativity.lean`). All four are in the namespace `TauCeti`, as the README writes them.
- Lean probe at the pins: `#check` of the three lemmas gives the types the README describes; `hilbertSymbolHom d` with the index proof from the square lemma and `Subgroup.index_top` elaborates.
- Source locators: the diff adds none and changes none; the seeded sample does not fall in the changed lines.
- Elaboration: `lake env lean` of `Suggested.lean` gives 10 `sorry` warnings and nothing else; the file is unchanged since `4bedce6`.
- Dependency check output: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every automatic check passed on this head.
- Record: 15 layers at the merge base and at the head; no heading, item or Lean declaration removed. No file outside the pull request's own folders is changed.
- The pull request's text against this head: the table row for ClassFieldTheory, the paragraph on the three corrected lines of §7.2 (the sentence, the *Needs* line, the row under "From Tau Ceti") and the stated conflict with the other open pull request that changes this README all agree with the diff against `main` (41 lines, no heading or declaration removed).

Overlap check: read LocalGaloisGroups, FilteredLocalGaloisGroups, GlobalNumberFields, LocalFieldsRamification, FunctionFieldArithmetic; nothing shared. The change adds no object; the Hilbert-symbol character and its index lemmas are Tau Ceti's and are cited, not restated.

Source independence: changed passages only; 1 passage compared with 1 source (milne-cft, III Theorem 4.4 and Remark 4.5), none shared; largest share milne-cft, 28 of 71 named source mentions; arrangement not compared, no layer being added, removed or reordered.

Research link: the roadmap states local and global class field theory as in Artin–Tate (2009), Serre (1979) and Milne's notes; the §11.3 character is the one AnalyticNumberTheoryPartI §2.7 uses for `ζ_E = ζ_F · L(s, η)`. Rests on the README's summary, References and §11.3.

Scope: mainstream mathematics — class field theory, stated in Artin–Tate, *Class Field Theory* (AMS Chelsea, 2009), Neukirch, *Algebraic Number Theory* (Springer, 1999) and Serre, *Local Fields* (Springer, 1979); venues from standard bibliographic data, texts not opened. No source author matches the pull request's author; the change adds no target.

## Not verifiable

- Artin–Tate, Neukirch, Serre's *Local Fields* and Neukirch–Schmidt–Wingberg are settled as waived or uncertified and were not opened; the changed passages cite none of them.

## Source issues

- none

## For the human reviewers

- none
