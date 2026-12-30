# Review of SpecialFunctionsEiLiErfIncompleteGamma (pull request #10478 at 5c4a6ce)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `91099eb`. Accepted: the rewritten explanation in 7.5 of why 8.19.25 needs `Re b > 0`, and the rewritten negative control, were recomputed and are true, and they no longer use a value of `E_p` at `0` that the roadmap's definition does not have. There are two small corrections and one format note, none blocking: the DLMF added `Re b > 0` to 8.19.25 in its version 1.2.9, so the sentences saying it omits the hypothesis are out of date. Nothing is left for a human to decide.

## C01 — The DLMF no longer omits `Re b > 0` in 8.19.25, so two sentences of 7.5 misdescribe the source

A reader who opens DLMF 8.19.25 beside 7.5 finds the hypothesis the README says is missing, and finds that the negative control does not satisfy the DLMF's hypotheses. In 7.5 (line 759) the changed text reads "DLMF omits `Re b > 0`", and the negative control (lines 769–770) reads "although DLMF's hypotheses hold and its right side is finite". At the DLMF's version 1.2.9 (release date 2026-12-15) equation 8.19.25 carries `ℜa > −1, ℜb > 0, ℜ(p + b) > 1` (DLMF-8.19 line 1198), and its annotation records that the original constraints were expanded to include `ℜb > 0`, effective with 1.2.9 (DLMF-8.19 lines 1223–1226). The mathematics of both sentences stands; only the attribution is dated.

The smallest change: "DLMF before version 1.2.9 omits `Re b > 0`" at line 759, and "although the hypotheses of DLMF before version 1.2.9 hold" in the Check.

## C02 — Untouched text: the docstring of `integral_exp_mul_rpow_mul_expIntegralE` in `Suggested.lean` (line 405) says the same

The docstring reads "with the hypothesis `Re b > 0` that DLMF omits". It is out of date for the reason of C01. The pull request did not write it; it is a remark for a separate pull request, or for this one if the author prefers to change the three places together: "that DLMF before version 1.2.9 omits".

## N01 — Untouched text: `README.md` 10.3 (line 1055), the justification names only the `Si` half

"by 8.21.8 the difference is `−si(a, x)`" follows a sentence about both 8.21.12 and 8.21.13; for `Ci` the difference is `−ci(a, x)`, by 8.21.9. Would read completely as "by 8.21.8–8.21.9 the differences are `−si(a, x)` and `−ci(a, x)`". Raised by the previous review; for a separate pull request.

## Previous findings

- The previous review had no finding and no small correction. Its format note N01, on "by 8.21.8 the difference is `−si(a, x)`" in 10.3, is not repaired; it lies in text this change does not touch or affect, and is N01 above.

## Filed text

Filed text: none found.

## Verified sound

Values were computed in double precision with my own composite Gauss–Legendre quadrature (40 nodes, dyadic panels), `E_p(t)` from the integral 8.19.3, the Gauss series summed directly, and a Lanczos Gamma.

| Statement | Instances | Values (left; right) | Result | Change |
|---|---|---|---|---|
| 7.5, 8.19.25 with `Re a > −½`, `Re b > 0`, `Re(p+b) > 1` (statement the changed text explains; unchanged) | `(p,b,a) = (2,1,½)`; `(3,½,0)`; `(1.2+0.5i, 0.3−i, −0.4+0.3i)` | 0.37813956756734; 0.37813956756734. 0.70898153; 0.70898154. −0.21702+0.55452i; −0.21700+0.55450i (integral cut at `1e−16`) | true | — |
| 7.5, "If `Re b ≤ 0` and `Re(p+b) > 1`, then `Re p > 1`" | algebra: `Re p > 1 − Re b ≥ 1`; `p = 2.5+i`, `b = −0.3+0.7i` | `Re(p+b) = 2.2 > 1`, `Re p = 2.5 > 1` | true | — |
| 7.5, "`E_p(t) → 1/(p − 1)` as `t → 0+`, by dominated convergence" | `p = 2.5+i`, `t = 1e−2, 1e−4, 1e−6`; dominator `s^{−Re p}`, integrable on `[1, ∞)` for `Re p > 1` | `\|E_p(t)\|` = 0.546971, 0.554622, 0.554699; `\|1/(p−1)\|` = 0.554700; differences 9.0e−3, 9.0e−5, 8.9e−7 | true | — |
| 7.5, "modulus of the integrand is asymptotic to `\|1/(p−1)\| t^(Re b − 1)` and is not integrable at `0`" | modulus is `e^{−t Re a} t^{Re b−1} \|E_p(t)\|`; `Re b − 1 ≤ −1` | ratio to `\|1/(p−1)\| t^{Re b−1}` at `a = 0`: 0.9861, 0.99986, 0.999999 | true | — |
| 7.5 Check, `E₃(t) ≥ (3/8) e^{−2t}` | `∫₁² s⁻³ ds = ½(1 − ¼) = 3/8`; `t = 0.1, 1e−3, 1e−6` | `E₃(t)` = 0.416291, 0.499004, 0.499999; bound 0.307024, 0.374251, 0.374999 | true | — |
| 7.5 Check, `∫ t^(−3/2) E₃(t) dt` diverges at `0`; right side finite | `∫_ε^∞`, `ε = 1e−2, 1e−4, 1e−6, 1e−8`; right side at `p=3, b=−½, a=0` | integral 7.83, 97.66, 997.64, 9997.64 (≈ `ε^{−½}`); lower bound 5.77, 73.1, 748.1, 7498.1; right side `Γ(−½)/1.5 = −2.3632718` | true | — |
| 7.5 Check, "`E₃(t) → 1/2`" and "`expIntegralE 3 0 = 0`" | limit above; definition `z^(p−1) Γ(1−p, z)` at `p = 3`, `z = 0` | limit 0.499999 → `1/(3−1)`; `0^2 · Γ(−2, 0) = 0` since `0 ^ 2 = 0` for the complex power | true; agrees with the Conventions and the Check of 7.1 | — |
| 7.5 Check, 8.19.24 as `a → 0` (unchanged, same section) | `n = 1, 2, 3` | `∫₀^∞ E_n` = 1.0000000, 0.5000000, 0.3333333; `1/n` | true | — |
| 7.5, "DLMF omits `Re b > 0`" | DLMF 8.19.25 at version 1.2.9 | source: `ℜa > −1, ℜb > 0, ℜ(p+b) > 1`, added effective 1.2.9 | out of date | C01 |

- Source locators checked against the text: 3 (DLMF 8.19.3 at DLMF-8.19 lines 187–192, `|ph z| < π/2`; 8.19.6 at lines 481–485, `ℜp > 1`; 8.19.25 at lines 1194–1198 with its annotation at 1223–1228). No target of the seeded sample falls in the changed or affected passages.
- The changed passage uses 8.19.3 (7.1) and the limit 8.19.6 (7.2); the `*Needs:*` line of 7.5 lists 7.1–7.2. It cites no other roadmap, so no table of supplier citations is owed.
- Library declarations: the change names none; `expIntegralE` in `Suggested.lean` has the body the README's Conventions give, and `integral_exp_mul_rpow_mul_expIntegralE` carries `−½ < a.re`, `0 < b.re`, `1 < (p + b).re`, as 7.5 states.
- Merge base against head: 15 layers, none removed, retitled or added; no heading and no Lean declaration changes; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 91099eb0c3bf (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 69 `declaration uses sorry` warnings, the output of its `#check` lines, no error. Nothing changes outside the folder except the pull request's own fingerprint record.
- Fingerprint: one unit, 7.5, recorded `strengthened` and read so. The statements to prove are those of the merge base; the Check now asserts the bound `E₃(t) ≥ (3/8)e^(−2t)` and the two values at `0`, which the earlier text did not, so the kind is not a pure rewording and is left as recorded. `STATUS.md` has 7.5 open, so no completion is affected either way.
- Pull request text against the head: the title and the three paragraphs describe the change to 7.5, the record's kind and that no Lean file changes; the head contradicts none. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read SpecialFunctionsConfluent, SpecialFunctionsParabolicCylinder, SpecialFunctionsBessel, SpecialFunctionsHypergeometric, SpecialFunctionsCoulomb; nothing shared by the change: `E_p` and 8.19.25 are stated only here (SpecialFunctionsConfluent names `E_p` as this roadmap's). One other open pull request changes this roadmap; the two heads merge cleanly.

Source independence: changed passages only; 3 passages compared with 1 source (the explanation of 7.5 and its negative control against DLMF §8.19(x) and §8.19(i)–(ii); the pull request's lower bound and dominated-convergence argument are not in the source), none shared beyond the forced formulas; largest share DLMF, as the previous review counted (about 443 of 569 locators); the diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: the README places the roadmap in the classical theory of the incomplete Gamma function and its relatives as in Olver, Temme, Paris–Kaminski and the NIST DLMF (Chapters 6–8); its functions are consumed by the Bessel, confluent and parabolic cylinder roadmaps. Rests on the README.

Scope: mainstream mathematics — the change adds no section, target or source. The headline targets are stated in the NIST Digital Library of Mathematical Functions, Chapters 6–8 (NIST, version 1.2.9, 2026, read at its own pages); the books' publishers are as the README lists them and were not re-verified.

## Not verifiable

- The seeded sample of fifteen targets: none falls in the changed or affected passages, and none was read in this review of the change.
- The DLMF's text of 8.19.25 before version 1.2.9: known here only through the annotation of the current page.

## Source issues

- **Gap** in DLMF-8.19 at 8.19.25 (§8.19(x), online, versions before 1.2.9): the source says the integral formula holds for `ℜa > −1` and `ℜ(p + b) > 1`; it should also require `ℜb > 0`; affects a stated result; corrected in print at the annotation of 8.19.25, effective with version 1.2.9 (2026-12-15).

## For the human reviewers

- none
