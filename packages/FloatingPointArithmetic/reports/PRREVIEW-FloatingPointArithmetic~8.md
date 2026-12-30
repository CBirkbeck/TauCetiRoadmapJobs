# Review of FloatingPointArithmetic (pull request #10416 at 91715c4)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `35c40b0`: the one sentence of the second Check of 6.3 that the previous review's small correction asked about. Accepted: the family of instances is now stated "for `p ≥ 5` bits", and it recomputes in exact arithmetic for every `p` from 5 to 40 (error `45`, `∑ |xᵢ| = 16 · 2^p - 13`, ratio to `u ∑ |xᵢ|` tending to `45/16`). There are no findings, no small corrections and no format notes; the humans are asked to note, as before, that the constant `3` rests on no refereed source.

## Previous findings

- C01 — repaired: "No `C` repairs this: for `p ≥ 5` bits the terms `2 ^ (p - 1) + 1`, `2 ^ p + 2`, `2 ^ (p + 1)`, `2 ^ (p + 2)`, `2 ^ (p + 3)`, `2 ^ (p - 1) - 16` again give the error `45`".

The previous review had no finding.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 6.3 Check, family "for `p ≥ 5` bits": Kahan's recursion as `kahanSum` of `Suggested.lean`, every tie choice, one value per tied argument | `p = 5 … 40` | all six terms are `p`-bit numbers; sum `16 · 2^p - 13`; reachable errors `3`, `13`, `45`; ratio `45/(u∑\|xᵢ\|)`: `2.8858` (5), `2.84866` (6), `2.81306` (12), `2.8125000000021` (40) | true; limit `45/16 = 2.8125 > 2` |
| the bound `p ≥ 5` is the right one | `p = 2, 3, 4` | largest errors `3`, `19`, `19`; last term `-15`, `-12`, `-8`; `2 ^ (p-1) + 1` is no 2-bit number at `p = 2` | excluded correctly; `p = 5` is the first with `45` |
| "No `C` repairs this" against `exists_kahanSum_eq_sum_mul` with `2` in place of `3` | family, `n = 6`; `n u ≤ 1/2` holds for `p ≥ 4` | `45 ≤ (2u + 6Cu²)(16 · 2^p - 13)` needs `C` of order `(13/96) 2^p`, unbounded in `p` | true |
| the twelve-bit instance of the same Check (unchanged; the family's member at `p = 12`) | `2049, 4098, 8192, 16384, 32768, 2032` | sum `65523`; reachable results `65520`, `65536`, `65568`; error `45`; `2u∑ = 31.994`, `3u∑ = 47.990` | agrees with the family and with the stated `3` |

The rows for the untouched statements stand as in the previous review, of `35c40b0`.

- Source locators checked against the text: 0; the changed sentence carries no locator, and the seeded sample meets the change only in 6.3, in a Check of computed values.
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged since `35c40b0`.
- Cross-roadmap citations: the changed passage cites no other roadmap, so no table of supplier citations is due.
- Record: no heading, layer, item or Lean declaration added, removed or renamed since `35c40b0` or since the merge base; nothing changed outside the folder but the pull request's own fingerprint record, whose entry for 6.3 follows the new text.
- Fingerprints: 6.3 `strengthened` (the conclusion changed from `2` to `3`), 22 units `editorial` (only the constant in the Summary changed); both right, 0 unclassified, no problem with the record file.
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`. Elaboration: 36 `sorry` warnings, no error, no `set_option`; the remaining output is the file's `#check` pins of library declarations.
- Pull request text: title and description agree with this head (`65523`, `65568`, `45`, `< 32`, the constant `3u`, README and `Suggested.lean` corrected); the bound on `p` in a Check needs no mention.
- Filed text: none found.

Overlap check: read BackwardErrorAnalysisOfMatrixAlgorithms, IntervalArithmeticAndVerifiedEnclosures; nothing shared (both cite this roadmap as owner; the other open pull request that touches this folder merges cleanly with this one).

Source independence: changed passages only; 1 changed passage read (the family sentence of the second Check of 6.3), not comparable with any source text: it carries no locator and its content is computed values; largest share M; the arrangement was not compared (no layer added, removed or reordered).

Research link: Layers 4 and 6 state the error-free transformations and summation bounds of Ogita, Rump and Oishi (2005) and Rump (2010, §§2–3), and Kahan's and Priest's compensated summation after Knuth and Higham (1996), the basis of verified numerical computation; rests on the README's references and on R.

Scope: mainstream mathematics — the change adds no target and corrects one; the roadmap's statements are those of Rump, Acta Numerica 19 (2010), pp. 287–449 (venue read on its first page), Higham (SIAM, 1996) and Muller et al. (Birkhäuser, 2018), the last two as the README gives them, not opened.

## Filed text

Filed text: none found.

## Not verifiable

- [H, (4.8), p. 93, and (4.9), p. 94] and [M, (5.14), p. 180], and the sentence that both state the bound with `2u`: neither text could be read (M is paywalled and cited by locator only; no legal copy of H was at hand). Untouched by this change.
- The description's sentence that Tau Ceti proves the bound with `3u` and that no constant below `3` works: the pull request it links is not in the pinned Tau Ceti, which has no module on Kahan's summation.
- That the family gives the error `45` for every `p ≥ 5`: computed for `p = 5 … 40`, where the pattern is the same at each `p`; not proved for all `p`.
- That `3u + C n u²` holds for every format and every list: checked to first order and on random instances in an earlier review, not proved here.

## Source issues

- none

## For the human reviewers

- **Scope.** The constant `3` of 6.3 and the counterexamples to `2` come from no refereed source: the README says its sources state `2u`. They are supported by the computations of the reviews and by a Tau Ceti pull request not yet at the pin.
- **Not tested.** [H] and [M] carry the locators of 6.3 and most locators of the README; neither could be read, so the sentence "The sources state this with `2u`" and whether [H] or [M] restrict the tie rule there were not checked.
- **Licence.** The README's section on other formalizations says the Lean statements share their model with the repository lean-NASC; not opened, and untouched by this change.
