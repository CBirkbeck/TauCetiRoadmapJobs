# Review of ModularityAndLanglandsExtensions (pull request #7284 at 3d146e2)
**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `b41d2ab`. The proof route of §3.4 now derives even rank and `ω_π=1` for symplectic type from Belt's Theorems 6.2 and 5.2 together with `ω_π²=1`, and the argument is correct as written; the `*Needs:*` line of §3.8 now names SmoothRepresentationsOfLocalGroups §SR.5.2 in full. The two small corrections and the format note of the previous review are all repaired. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report had no finding (R); its three other remarks are accounted for here.

- C01 — repaired: the route of §3.4 now reads "Belt, Theorem 6.2, as cited in §3.3, gives holomorphy … in odd rank. In even rank, Belt, Theorem 5.2, … Thus an exterior-square pole at 1 forces even rank and `ω_π = 1`."
- C02 — repaired: LevelOneAutomorphicFormsForClassicalGroups §1.8 now reads "ModularityAndLanglandsExtensions §§3.4, 3.17a and 3.33 for the two premised assertions".
- N01 — repaired: the `*Needs:*` line of §3.8 ends "SmoothRepresentationsOfLocalGroups §SR.5.2."

## Verified sound

Scope: mainstream mathematics — the one added section, §3.17a, restates content moved out of §3.4: Arthur, Theorem 1.5.3 (AMS Colloquium Publications 61, 2013; venue as the README's reference gives it, not re-verified). No other target or source is added; the remaining headlines are those on `main`.

Source independence: changed passages only — 2 passages (the five added sentences of the route of §3.4, the `*Needs:*` line of §3.8) compared with 1 source, Belt (Theorems 5.2 and 6.2), none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap states Langlands functoriality and potential automorphy results (Kim 2003; Kim–Shahidi 2002; Barnet-Lamb–Gee–Geraghty–Taylor 2014; Boxer–Calegari–Gee–Newton–Thorne) and the Sato–Tate theorem for non-CM elliptic curves over ℚ; this rests on the README's summary and reference list, as in the previous review.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII (scope sections, as in the previous reviews, not reopened); nothing shared: the change adds no object, only a proof route and a spelled-out citation.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.4 route: odd rank gives no exterior-square pole | N=1; N=3 | N=1: `∧²χ=0`, factor 1, entire. N=3: Belt 6.2 with `χ=1`: `L^S(s,π,∧²)` entire | no pole, so symplectic type needs N even | none |
| §3.4 route: even rank, `ω_π` nontrivial on norm-one ideles | N=2, `ω_π=η` quadratic; N=2, `ω_π=1` | `η`: `L^S(s,η)` entire, Belt 5.2 with `χ=1` agrees. `ω_π=1`: `ζ_F^S`, simple pole at 1 | pole only if `ω_π` trivial on norm-one ideles | none |
| §3.4 route: a character trivial on norm-one ideles with `ω²=1` is trivial | `ω=∣·∣^{s}`, `s∈ℂ`, on `𝔸_F^×/𝔸_F^1≅ℝ_{>0}` (F a number field, as §3.3 fixes) | `x^{2s}=1` for all `x>0` gives `s=0`; a function field would allow `s=πi/log q`, excluded by §3.3 | true | none |
| §3.4 symplectic type gives N even and `ω_π=1` | N=2 dihedral `AI(θ)`, `θ∣=η`; `θ∣=1` | `ω=η·η=1`: `∧²=1`, pole, symplectic. `θ∣=1`: `ω=η≠1`, no pole, orthogonal | agrees with the route and the Checks | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `b41d2ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.1 | yes | yes | unchanged line; finite-place pair factors |
| 3.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | unchanged line; simple pole at 1 of the self pair |
| 3.4 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes | yes | unchanged line; unramified factors of `∧²`, `Sym²` |
| 3.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | strong multiplicity one for isobaric sums |
| 3.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | nonvanishing on `Re s≥1` |
| 3.8 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes | heading "SR.5.2 Integral blocks, Whittaker projectives and families"; now written with the roadmap's full name |

- Source locators checked against the text: 2 (Belt, arXiv:1108.2200v7, Theorem 5.2, p. 41, `Bel11 line 2393`: entire when `χⁿω_π` is nontrivial on ideles of absolute value one, else at most simple poles at 0 and 1; Theorem 6.2, p. 45, `Bel11 line 2633`: entire in odd rank). No sampled target lies in the changed passages.
- Supplier sections resolved at this head: 6 (table above); the consumer citation LevelOneAutomorphicFormsForClassicalGroups §1.8 → §3.17a resolves to the heading "3.17a Generic transfer and the analytic type".
- Library declarations opened: none; `Suggested.lean` is unchanged since `b41d2ab` (3 declarations, elaborated types as before).
- Dependency check: `depcheck: 86 roadmaps, 384 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean`: one `sorry` warning (line 65), nothing else.
- Pull request text: its sentence on §§3.4 and 3.17a matches this head; record at the merge base: 6 layers, none removed or retitled.
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record file were not checked.
- Arthur, §1.5, Theorem 1.5.3, cited by §§3.4 and 3.17a: no legal copy found in the previous review; the passages citing it are untouched here.
- The locators of the sampled targets were not reopened: all lie in text this change does not touch.

## Source issues

- none

## For the human reviewers

- none
