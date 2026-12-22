# Review of ZerosOfLFunctions (pull request #7831 at 29d17d8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `3f88161`. I checked the rewritten `*Needs:*` line of §8.7, the target (4b) of §6.4 that it now cites, its supplier citations, the fingerprint record and the description. Accepted, with no findings. The line drops the id `6.4b`, which no heading carries and which the section check on `main` reports as unresolved, and cites §6.4 together with its target on imprimitive characters, which states exactly the zero location and the `log 𝔑𝔪` bound that §8.7 uses. There is one small correction and two format notes, two of the three in untouched text, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `## Exact supplier contracts`, `### From Tau Ceti` (line 2810), names `TauCeti.Contour.analyticAt_logDeriv_of_analyticAt` (`LogDerivFTC.lean`), which is not in the pinned Tau Ceti

A reader who looks for this declaration finds nothing. The file `TauCeti/Analysis/Contour/LogDerivFTC.lean` exists at the pin (f98bd9c3), but it declares only the `integral_deriv_div_eq_log_sub_log` family and `integral_index_eq_log_sub_log`. No declaration of this name exists in the pinned Tau Ceti or Mathlib. The line is the same on `main`, and no changed section cites it. The previous review of this folder raised it too. A separate pull request could remove it or name the declaration that was meant.

## N01 — The `*Needs:*` line of §8.7 still omits 8.3, although the width argument quotes "the truncation error … of 8.3 and 8.6"

No scheduling edge is lost, because both 8.5 and 8.6 list 8.3. The description says the line now states what the section's own text uses, and adding `8.3` would make that literally true.

## N02 — Untouched text: the targets of §6.4 are cited as `6.4b`, `6.4d` and `6.4e` (lines 542, 1270, 1295, 1312, 1486, 1541, 2236, 2238, 2572, 3071, and the heading of 6.4a at 1484), and no heading carries these labels

They sit beside a real heading, `### 6.4a`, so a reader may look for a `### 6.4b`. The §8.7 prose two paragraphs above the repaired line still says `6.4b` twice. Writing "(4b) of 6.4" would match the wording the new `*Needs:*` line uses.

## Verified sound

| Statement | Instances tried | Values computed (README / mine) | Result |
| --- | --- | --- | --- |
| 6.4 (4b): zeros of `eulerCorrection` lie on `Re s = 0` | factor `1 − w 𝔑𝔭^{−s}`, `‖w‖ = 1`; character mod 6 from mod 3, factor `1 + 2^{−s}` | README: zeros `iπ(2k+1)/log 2`, least height `4.532`. Mine: `π/log 2 = 4.53236` | agrees |
| 6.4 (4b): `‖logDeriv eulerCorrection‖ ≤ log 𝔑𝔫` on `Re s > 1` | trivial character over `ℚ` at `(2)`, `s = 2` and `σ → 1⁺` | README `log 2/3 ≈ 0.2310`, tends to `log 2`. Mine `0.231049`; `σ = 1.01`: `0.68364 < 0.69315` | agrees, strict for `σ > 1` |
| (4b) at a composite presentation modulus | trivial over `ℚ` at `(6)`, `s = 2` and `s → 1⁺` | bound `log 6 = 1.79176`; mine `0.23105 + 0.13733 = 0.36838`; limit `log 2 + log 3/2 = 1.24245` | within bound |
| (4b), no bound in the source conductor | trivial at `(2)`, source conductor `1` | such a bound gives `0`; mine `0.2310 > 0` | README's negative control holds |
| 8.7's use of (4b) | presentation at `𝔪` | 8.7: zeros agree on `Re s > 0`, shift at most `log 𝔑𝔪`. Pin: `heckeLFunctionC_eq_primitive` multiplies by `eulerCorrection 𝔪` | the cited target states what is used |
| 8.7 Needs line, as parsed | repo parser (`gen_umbrella`), head and `main` | `main`: `§6.4b` unresolved. Head: §§8.5, 8.6, 6.3, 6.4, 4.5 all resolve; 6.4 already cited | no edge added or lost |
| 8.7 fingerprint `editorial` | `main` against head | only the `*Needs:*` line changes; displayed statement, Checks and Lean statement are byte-identical | editorial is right |
| 8.7 Check, uniform width | `q = 1, 3, 10⁶`; threshold `T ≥ (q + √(q² + 12q))/2` | README `0.696, 2.496, 190.868`. Mine `0.69575, 2.49584, 190.86841` | agrees |
| 8.7 Check, `(4)∞`, `x = 9` | classes of 3 and 1 | README `log 21 ≈ 3.0445`, `log 63 ≈ 4.1431`, `log 15 ≈ 2.7081`, `log 12 ≈ 2.4849`. Mine `3.04452, 4.14313, 2.70805, 2.48491` | agrees |
| 8.7 Check, `q = 4`, `a = 3`, `x = 20` | primes `3, 7, 11, 19` | README count `4`, `Li 20/2 ≈ 4.4301`. Mine: 4; Simpson `∫₂²⁰ dt/log t / 2 = 4.43007` | agrees |
| `rayClassPrimeCount_effective` (8.7 headline) | `K = ℚ`, `𝔪 = 1`; `n` fixed, `c` before `K` | `#Cl = 1`: `π(x) − Li x = O(x e^{−c√log x})`, de la Vallée Poussin. Exceptional `O(x^β)`, `β < 1`, absorbed | sound, unchanged |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.7 | LFunctions Layer 2 | yes, on main (Layer 2 "partial zeta functions", §2.1) | yes | the partial zeta of a ray class |
| 8.7 | LFunctions Layer 5 `partialZeta_eq_sum_heckeLFunctionC`, `PrimitiveRayClassCharacter.of` | yes: §5.2 target; `of` at pin (`Hecke/Primitive/Basic.lean`) | yes | orthogonality over `Cl_𝔪`, ideals prime to `𝔪` on both sides |
| 8.7 | GlobalNumberFields Layers 2, 3E, 9 (`RayClassGroup`, `idealClass`, `integralIdealsPrimeTo`, `rayClassIdealMainTerm_eq`, `RayClassCharacter`) | yes, Completed on main; all at pin | yes | `RayClassCharacter 𝔪 := RayClassGroup 𝔪 →* ℂˣ` |
| 8.7 | ArithmeticDirichletSeries §§2.3, 4.2–4.3, 5.2, 6.1–6.2, 10.2 | yes, Completed on main (bold units) | yes | the eleven named declarations are all at the pin |

- Downstream use: `rayClassPrimeCount_effective` (8.7), 9 clauses: degree `n` → Mathlib `Module.finrank`; `K` → `NumberField`; `𝔪` → `TauCeti.GlobalNumberFields.Modulus` (GNF Layer 2); class → `RayClassGroup`, `idealClass`; primes prime to `𝔪` → `integralIdealsPrimeTo`, `Ideal.IsPrime`; norm → `Ideal.absNorm`; `Li` → `TauCeti.Real.logIntegral`; `#Cl_𝔪` → `Nat.card`; width → 6.4 `heckeLFunction_zeroFreeRegion` plus (4b) for imprimitive characters.
- Record: the README at `3f88161` against the head keeps all 10 layers and every heading; the one changed paragraph is §8.7's `*Needs:*` line. `Suggested.lean` is unchanged.
- Previous review: it reviewed PR #6696 at `3ec8b4d`, whose sections of this folder (8.4a, 8.5a, 8.6a, 8.7a, 9.5) never reached main, because #6696 merged without this folder. So its R01, C01–C03 and N01 concern text that is neither on main nor in this pull request. Its C04, on untouched text, is not repaired and stands here as C01.
- Library declarations opened at the pins: `eulerCorrection`, `heckeLFunctionC_eq_primitive`, `PrimitiveRayClassCharacter.of`, `RayClassCharacter`, `rayClassIdealMainTerm_eq`, `absNorm_asIdeal`, `ZMod.isUnit_iff_coprime`, `Rat.HeightOneSpectrum.primesEquiv`, and the eleven Arithmetic Dirichlet Series names of the Needs line. The file `LogDerivFTC.lean` was also opened (C01).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 79 roadmaps, 288 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3f881611a266`. The repository's `check_sections.py` gives 0 errors at the head and 1 UNRESOLVED (`§6.4b`, line 2270) on `main`.
- Elaboration: `lake env lean` of `Suggested.lean` gives 23 `sorry` warnings and nothing else.
- Fingerprints: one unit, `ZerosOfLFunctions.8.7`, recorded and read as `editorial`, which is right.
- Other open work: #3027 also revises this roadmap but leaves §8.7's `*Needs:*` line as on `main`. Its conflicts with this pull request lie in other folders, so this folder merges in either order. `metadata.toml` has `topic = "math.NT"`, `core = true`.
- Filed text: none found.

Overlap check: read RiemannHypothesisStatementsAndConsequences (on main and at #3027), LFunctions, ExplicitZetaBounds and AnalyticNumberTheoryPartI (main; #6714 and #3027 heads), ZerosOfEllipticLFunctions (#7622), ExplicitNumberFields (#3027). Shared: none in the changed line. RHSC on main consumes §8.7 (*rayClassPsi*, effective ray-class counting) and states only a conditional quasi-RH form. AnalyticNumberTheoryPartI and LFunctions take `eulerCorrection` from LFunctions Layer 5, which is also where 6.4 (4b) consumes it. The owner of the effective ray-class count is this roadmap.

Source independence: changed passages only; 1 passage compared (the rewritten `*Needs:*` line), which cites no source and paraphrases none; largest share of the README's locators Davenport, 18 of about 78 source mentions; no layer added, removed or reordered, so contents not compared.

Research link: Layers 6–8 are the zero-free region of Lagarias–Montgomery–Odlyzko (1979, Lemma 2.3) and the effective prime ideal and ray-class counts on which effective Chebotarev rests (Lagarias–Odlyzko 1977). Layers 4 and 7 connect to the explicit zero counts of Trudgian (2015), Bennett–Martin–O'Bryant–Rechnitzer (2021) and Hasanalizade–Shen–Wong (2022). This rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. The roadmap's headlines are carried by Lagarias–Montgomery–Odlyzko, Invent. Math. 54 (1979); Kadiri, Int. J. Number Theory 8 (2012); Hasanalizade–Shen–Wong, Math. Comp. 91 (2022) (all three venues checked through Crossref); and Davenport, GTM 74, Springer. No cited author or owner matches the pull request's author.

## Not verifiable

- The seeded sample (0.1, 1.1, 1.3a, 1.4a, 3.3, 4.1, 4.4, 5.1, 7.4, 7.5, 8.1, 8.6, 9.1, 9.3, 9.4): none of it lies in the changed or affected text, so it is outside the scope of this review of the change and was not checked against sources. The changed text cites no source locator, and §8.7's own Davenport §20 is settled as uncertified.

## Source issues

- none

## For the human reviewers

- none
