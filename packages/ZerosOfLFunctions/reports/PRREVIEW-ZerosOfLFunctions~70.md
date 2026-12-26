# Review of ZerosOfLFunctions (pull request #7831 at cf6e843)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 9 changed lines since `3f88161`. I checked the rewritten `*Needs:*` line of §8.7 and the two sentences of its prose that now cite "(4b) of 6.4", against §§6.4, 8.3, 8.5 and 8.6, the supplier citations of that line, the fingerprint record and the description. Accepted, with no findings: the line cites only headings that exist, the target (4b) of §6.4 states the zero location and the `log 𝔑𝔪` bound that §8.7 uses, and the new item 8.3 is the truncation error the width argument quotes. There is one small correction and one format note, both in untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `## Exact supplier contracts`, `### From Tau Ceti` (line 2810), names `TauCeti.Contour.analyticAt_logDeriv_of_analyticAt` (`LogDerivFTC.lean`), which is not in the pinned Tau Ceti

A reader who looks for this declaration finds nothing: the name occurs nowhere in the pinned Tau Ceti or Mathlib. The line is the same on `main`, and no changed passage cites it. A separate pull request could remove the name or give the declaration that was meant.

## N01 — Untouched text: the targets of §6.4 are still cited as `6.4b`, `6.4d` and `6.4e` in §§6.2–6.4a and the tables (lines 542, 1270, 1295, 1312, 1486, 1541, 2572, 3071, and the heading of 6.4a at 1484), and no heading carries these labels

§8.7 now writes "(4b) of 6.4"; the same wording in those places would keep a reader from looking for a `### 6.4b` beside the real `### 6.4a`.

## Verified sound

| Statement | Instances tried | Values computed (README / mine) | Result |
| --- | --- | --- | --- |
| 8.7 width argument: truncation error of 8.3 at `T = exp(√log x)` | 8.3's error `x log x log(xT)/T`; `x = 10⁶, 10¹², 10³⁰` | README `O(x log² x exp(−√log x))`. Mine: `5.89e6 ≤ 9.28e6`, `4.74e12 ≤ 7.96e12`, `1.31e30 ≤ 2.35e30` (factor 2, as `log(xT) ≤ 2 log x`) | agrees; 8.3 is used |
| 8.3's range `2 ≤ T ≤ x` at that height | `T = exp(√log x)` | `T ≤ x` iff `log x ≥ 1`; `T ≥ 2` iff `log x ≥ (log 2)² = 0.480`; true at all three `x` | hypotheses of 8.3 met for large `x` |
| 6.4 (4b): zeros of `eulerCorrection` on `Re s = 0` | factor `1 + 2^{−s}` (character mod 6 from mod 3) | zeros `iπ(2k+1)/log 2`; least height `π/log 2 = 4.5324`, real part `0` | agrees with 8.7 "zeros agree on `Re s > 0`" |
| 6.4 (4b): `‖logDeriv eulerCorrection‖ ≤ log 𝔑𝔫` on `Re s > 1` | trivial character over `ℚ` at `(2)`, `s = 2`; at `(6)`, `s → 1⁺` | README `(log 2)/3 ≈ 0.2310`; mine `0.23105 < 0.69315`; at `(6)`: limit `log 2 + (log 3)/2 = 1.2425 < log 6 = 1.7918` | within bound; 8.7's `log 𝔑𝔪` is this bound at `𝔫 = 𝔪` |
| 8.7 `c₀ = min(c_n/(2n), 1)/2` | zeros term `exp(−(c_n/2n)√log x)·log² T`, truncation `log² x · exp(−√log x)` | `log² T = log x` and `log² x` are both `exp(o(√log x))`, so half the smaller exponent absorbs them | the width stands with 4.5, 8.3, 8.6 as cited |
| 8.7 Needs line, own sections | 8.3, 8.5, 8.6, 6.3, 6.4, 4.5 against headings | all six are headings; 8.3 needs 8.1, 8.2 only; 8.5 and 8.6 do not need 8.7 | no cycle, nothing unresolved |
| 8.7 fingerprint `editorial` | `main` against head | displayed estimates, Checks and Lean statement unchanged; the prose edits rename a citation, the Needs line adds 8.3 (already reached through 8.5) and drops the label `6.4b` | editorial is right |
| `rayClassPrimeCount_effective` (8.7 headline) | `K = ℚ`, `𝔪 = 1` | `#Cl = 1`: `π(x) − Li x = O(x e^{−c√log x})`, de la Vallée Poussin; exceptional sets empty | sound, unchanged |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.7 | L-functions Layer 2 | yes, on main ("partial zeta functions") | yes | the partial zeta of a ray class |
| 8.7 | L-functions Layer 5 `partialZeta_eq_sum_heckeLFunctionC`, `PrimitiveRayClassCharacter.of` | yes: target of Layer 5 on main; `of` at the pin (`Hecke/Primitive/Basic.lean`) | yes | orthogonality over `Cl_𝔪` |
| 8.7 | Global Number Fields Layers 2, 3E, 9 (`RayClassGroup`, `idealClass`, `integralIdealsPrimeTo`, `rayClassIdealMainTerm_eq`, `RayClassCharacter`) | yes, completed on main; names at the pin | yes | `rayClassIdealMainTerm_eq` in `Global/RayClass/MainTerm.lean` |
| 8.7 | Arithmetic Dirichlet Series §§2.3, 4.2–4.3, 5.2, 6.1–6.2, 10.2 | yes, completed on main | yes | the named declarations are at the pin (`Prime/Psi.lean`, `HigherPrimePowers.lean`, `AbelSummation.lean`, `LogIntegral/Basic.lean`) |

- Previous review (at `29d17d8`, accepted): its N01 (8.3 missing from the `*Needs:*` line of 8.7) is repaired: the line opens "8.3, 8.5, 8.6". Its N02 is repaired in §8.7 ("after (4b) of 6.4 replaces it", "the bound of (4b) of 6.4") and stands elsewhere as N01 here. Its C01, in untouched text, is not repaired and stands as C01.
- Record: the head keeps all 10 layers and every heading of the README at `3f88161`; `Suggested.lean` is unchanged; no file outside the pull request's own folders and its fingerprint record changes.
- Library declarations opened at the pins: `heckeLFunctionC_eq_primitive`, `eulerCorrection`, `rayClassIdealMainTerm_eq`, `integralIdealsPrimeTo`, `higherPrimePowerTheta_le`, `primePowerSummatory_isBigO_of_le_higherPrimePowerWeight`, `primeCount_eq_primeTheta_div_log_add_integral`, `logIntegral_eq_div_log_sub_add`, `primePowerWeight_eq_vonMangoldt_re`, `primePowerSummatory_indicator_sub_primeTheta`, `idealSummatory_eq_primePowerSummatory`, `absNorm_asIdeal` (12).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 152 roadmaps, 784 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3f881611a266`.
- Elaboration: `lake env lean` of `Suggested.lean` gives 23 `sorry` warnings and nothing else.
- Fingerprints: one unit of this folder, `ZerosOfLFunctions.8.7`, recorded and read as `editorial`, which is right. The description's "thirteen editorial, one strengthened" matches the 14 transitions of the record.
- The pull request's text: the bullet for this folder ("§8.7 cites 8.3 for the truncation error, 6.4 for the width and the imprimitive characters, and 4.5") agrees with the head. `metadata.toml` has `topic = "math.NT"`, `core = true`.
- Filed text: none found.

Overlap check: read RiemannHypothesisStatementsAndConsequences, LFunctions, ExplicitZetaBounds and AnalyticNumberTheoryPartI as listed against the changed passages; nothing shared. The changed text adds no object; the other open revision of this roadmap leaves the changed lines as on `main` and its conflicts with this pull request lie in other folders.

Source independence: changed passages only; 3 passages compared (the `*Needs:*` line and the two reworded sentences of §8.7), which cite no source and paraphrase none; largest share of the README's locators Davenport, 18 of about 78 source mentions; no layer added, removed or reordered, so contents not compared.

Research link: Layers 6–8 are the zero-free region of Lagarias–Montgomery–Odlyzko (1979, Lemma 2.3) and the effective prime ideal and ray-class counts on which effective Chebotarev rests. Layers 4 and 7 connect to the explicit zero counts of Trudgian (2015), Bennett–Martin–O'Bryant–Rechnitzer (2021) and Hasanalizade–Shen–Wong (2022). This rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. The roadmap's headlines are carried by Lagarias–Montgomery–Odlyzko, Invent. Math. 54 (1979); Kadiri, Int. J. Number Theory 8 (2012); Hasanalizade–Shen–Wong, Math. Comp. 91 (2022) (all three venues checked through Crossref); and Davenport, GTM 74, Springer. No cited author or owner matches the pull request's author.

## Not verifiable

- The seeded sample (1.1, 1.4a, 3.5, 5.1, 5.3, 6.2, 6.3, 6.4, 6.4a, 7.3, 7.5, 8.2, 8.5, 8.7, 9.1): only 8.7 and the target (4b) of 6.4 lie in the changed or affected text. The changed passages cite no source locator; (4b) is derived in the text and was recomputed above; §8.7's Davenport §20 is settled as uncertified. The rest was not checked against sources in this review of the change.

## Source issues

- none

## For the human reviewers

- none
