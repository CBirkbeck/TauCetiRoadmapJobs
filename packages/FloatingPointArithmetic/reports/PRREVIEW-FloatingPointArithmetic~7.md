# Review of FloatingPointArithmetic (pull request #10416 at 35c40b0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `1ea7162`, all in 6.3 of the README. Accepted: both small corrections of the previous review are repaired, and the new family of instances recomputes in exact arithmetic: for every `p` from 5 to 40 the six terms give the error `45` under a consistent choice of ties, with `∑ |xᵢ| = 16 · 2^p - 13`, so the ratio to `u ∑ |xᵢ|` tends to `45/16` at fixed `n = 6` and no constant `C` saves the bound with `2u`. There are no findings and one small correction, not blocking; the humans are asked to note that the constant `3` rests on no refereed source.

## C01 — The family gives the error `45` only from `p = 5` on

In the second Check of 6.3 (README lines 508–510), "for `p` bits the terms … again give the error `45`" has no lower bound on `p`. The last term `2 ^ (p - 1) - 16` is negative for `p ≤ 4`, and there the largest reachable error over all tie choices is `19` (`p = 3, 4`) or `3` (`p = 2`); from `p = 5` to `p = 40` it is `45` each time. The conclusion (the limit `45/16` as `p` grows) is unaffected. Writing "for `p ≥ 5` bits" makes the sentence true as it stands.

## Previous findings

- C01 — repaired: "No `C` repairs this: for `p` bits the terms `2 ^ (p - 1) + 1`, … `2 ^ (p - 1) - 16` again give the error `45` … and `45 / (u ∑ |xᵢ|)` tends to `45/16 > 2` while `n = 6` is fixed." The range of `p` is this report's C01.
- C02 — repaired: the sentence on exact subtractions is gone; the target now reads "The sources state this with `2u` […], which fails for some tie rules (see the Checks)", and the negative control ends "The rounding of `s - t` carries the extra `u`."

The previous review had no finding.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 6.3 Check, family: sum of the terms | `p = 2 … 40` | `∑ xᵢ = 16 · 2^p - 13` each time; `u ∑ \|xᵢ\| = 16 - 13 · 2^(-p)` for `p ≥ 5` | as stated |
| 6.3 Check, family: Kahan's recursion as `kahanSum` in `Suggested.lean`, all tie choices, one value per tied argument | `p = 5 … 40` | reachable errors `3`, `13`, `45`; ratio `45 / (u ∑\|xᵢ\|)`: `2.8858` (`p = 5`), `2.81306` (12), `2.8125022` (20), `2.8125000000021` (40) | true; limit `45/16 = 2.8125` |
| same, small `p` | `p = 2, 3, 4` | largest errors `3`, `19`, `19`; last term negative | C01 |
| "No `C` repairs this" against `exists_kahanSum_eq_sum_mul` with `2` | family, `n = 6`, `n u ≤ 1/2` for `p ≥ 4` | `45 ≤ (2u + 6Cu²)(16 · 2^p - 13)` forces `C ≥ (13/96) 2^p` roughly, unbounded in `p` | true |
| 6.3 Check, twelve-bit instance (unchanged, the family's member at `p = 12`) | `2049, 4098, 8192, 16384, 32768, 2032` | sum `65523`, error `45`, `2u∑ = 31.99`, `3u∑ = 47.99` | agrees with the family |
| Kahan target after the removal of the sentence on exact subtractions | read against the Checks and the Lean statement | target, Summary and Lean statement all carry `3`; no remaining text refers to the removed sentence | consistent |

The rows for the untouched statements stand as in the previous review, of `1ea7162`.

- Source locators checked against the text: 0; the changed passages cite [H, (4.8), (4.9)] and [M, (5.14)] only (see Not verifiable). The seeded sample does not fall in the changed lines except 6.3, whose changed part carries no new locator.
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged since `1ea7162`.
- Cross-roadmap citations: the changed passages cite no other roadmap, so no table of supplier citations is due.
- Record: no heading, layer, item or Lean declaration added, removed or renamed since `1ea7162` or since the merge base; nothing changed outside the folder but the pull request's own fingerprint record.
- Fingerprints: 6.3 `strengthened` (the conclusion changed from `2` to `3`), 22 units `editorial` (only the Summary's constant changed); both right, 0 unclassified.
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`. Elaboration: 36 `sorry` warnings, no error, no `set_option`.
- Pull request text: title and description agree with this head (`65523`, `65568`, `45`, `< 32`, the constant `3u`, README and `Suggested.lean` corrected); the added family is a Check and needs no mention.
- Filed text: none found.

Overlap check: read BackwardErrorAnalysisOfMatrixAlgorithms, IntervalArithmeticAndVerifiedEnclosures; nothing shared (both cite this roadmap as owner; the other open pull request that touches this folder merges cleanly with this one).

Source independence: changed passages only; 2 changed passages read (the target's sentence on the sources, the extended Check), none comparable with a readable text (their locators go to H and M, not read; their content is computed values); largest share M; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 4 and 6 state the error-free transformations and summation bounds of Ogita, Rump and Oishi (2005) and Rump (2010, §§2–3), and Kahan's and Priest's compensated summation after Knuth and Higham (1996), the basis of verified numerical computation; rests on the README's references and on R.

Scope: mainstream mathematics — the change adds no target and corrects one; the roadmap's statements are those of Rump, Acta Numerica 19 (2010), pp. 287–449 (venue read on its first page), Higham (SIAM, 1996) and Muller et al. (Birkhäuser, 2018), the last two as the README gives them, not opened.

## Filed text

Filed text: none found.

## Not verifiable

- [H, (4.8), p. 93, and (4.9), p. 94] and [M, (5.14), p. 180], and the sentence that both state the bound with `2u`: neither text could be read (M is paywalled and cited by locator only; no legal copy of H was at hand).
- The description's sentence that Tau Ceti proves the bound with `3u` and that no constant below `3` works: the pull request it links is not in the pinned Tau Ceti, which has no module on Kahan's summation.
- That `3u + C n u²` holds for every format and every list: checked to first order and on random instances in the previous review, not proved here.

## Source issues

- none

## For the human reviewers

- **Scope.** The constant `3` of 6.3 and the counterexamples to `2` come from no refereed source: the README says its sources state `2u`. They are supported by the computations of the reviews and by a Tau Ceti pull request not yet at the pin.
- **Not tested.** [H] and [M] carry the locators of the changed passage and most locators of the README; neither could be read, so the sentence "The sources state this with `2u`" and whether [H] or [M] restrict the tie rule there were not checked.
- **Licence.** The README's section on other formalizations says the Lean statements share their model with the repository lean-NASC; not opened, and untouched by this change.
