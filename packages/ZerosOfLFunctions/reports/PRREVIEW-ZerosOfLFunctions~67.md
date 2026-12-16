# Review of ZerosOfLFunctions (pull request #6696 at 3ec8b4d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 542 changed lines since `2eed295`. Needs changes, for one finding: the five added sections (8.4a, 8.5a, 8.6a, 8.7a, 9.5) restate objects that RiemannHypothesisStatementsAndConsequences on `main` owns, and this part leaves that roadmap unchanged, so merging it alone gives each object two owners. The formulas and Checks of the sections themselves recompute, and there are four small corrections (one in untouched text) and one format note, none blocking. Left for a human: the wording of 8.4a, 8.5a and 8.6a against Ihara–Murty–Shimura, Ihara, Titchmarsh and Ingham, none of which could be read.

## R01 (P2) — The five new sections restate objects that RiemannHypothesisStatementsAndConsequences on `main` owns, and this part does not move that ownership

The description says this part can merge before the rest of #3027. If it does, `main` has two owners for Selberg's formula, the dictionary independence, the Riesz explicit formula with the Euler–Kronecker constant, Ingham's prime counts, and the forms of GRH for a primitive Dirichlet character. Two proposed declarations would also share one name (*NumberField.eulerKroneckerConstant*, *PrimitiveRayClassCharacter.of_comp_dictionary_eq*). Meanwhile a consumer on `main`, GeneralizedRiemannHypothesisFromWindowBounds (`### From RiemannHypothesisStatementsAndConsequences`, line 2516), takes both from the other owner.

The evidence is in `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/RiemannHypothesisStatementsAndConsequences/README.md` on `main`. Its scope paragraph (line 1493) claims each object, and its sections state them:

- §8.4b (line 330) is Selberg's formula for `ζ_K` and every primitive Hecke L-function. §8.4a here is its case `K = ℚ`, with the same route and the same three Checks.
- §8.8 (line 386) has the same statement and proposed name as §8.7a.
- §8.4a (b) (lines 209–263) defines `EK(K)` under the name §8.6a proposes and proves the explicit formula for the Riesz remainder at every `y ≥ 1`. The step display in §8.6a's route is that formula, and §8.6a's headline is it minus its value at `1`, divided by `y − 1`.
- §9.9 (i) (line 1169) gives the prime counts under a zero-free half-plane for every `K`, read at `ℚ` through `Chebyshev.psi` and `Li`. §8.5a here is its case `K = ℚ`.
- §§9.3–9.4 (lines 589, 715, 735) give the strip, half-plane and completed-record forms for a primitive Dirichlet character. These are §9.5's (ii), (iii) and (i).

AnalyticNumberTheoryPartI §1.6a, added by this same pull request, also states the half-plane form for every Dirichlet character, which is 9.5's (ii) ⇔ (iii). Of the open heads, only #3027 turns the RHSC sections into citations of these ones (its RHSC §8.8 cites ZerosOfLFunctions §8.7a). The open revision #6707 keeps §§8.4b, 8.8 and 9.9 as RHSC's own.

ZerosOfLFunctions cannot cite RHSC instead, because RHSC consumes ZerosOfLFunctions and that would make a cycle. The move therefore has to land in one merge. There are two ways to do that:

- carry into this part the revision of RHSC from #3027, which makes RHSC §§8.4a (b), 8.4b, 8.8, 9.3–9.4 and 9.9 (i) readings of ZerosOfLFunctions §§8.6a, 8.4a, 8.7a, 9.5 and 8.5a, keeping their ids and statements; or
- keep these five sections for the part that revises the family.

Either way, the description should say which. Between §9.5 and AnalyticNumberTheoryPartI §1.6a, the earlier roadmap, ZerosOfLFunctions, would be the owner, and the review of that folder covers the other side.

## C01 — §8.6a proposes the Euler–Kronecker constant as a new name, but the pinned Tau Ceti already declares it, with its limit form and the trivial-character formula

§8.6a (line 2300) writes *NumberField.eulerKroneckerConstant* in italics, as a proposed name, and defines it. A reader or implementer will take it as work still to do.

The pinned Tau Ceti already declares `NumberField.eulerKroneckerConstant` in `NumberTheory/LFunctions/DedekindZeta/EulerKronecker.lean`. That file also has `NumberField.tendsto_logDeriv_dedekindZetaC_add_inv`, the limit of `logDeriv ζ_K s + 1/(s − 1)` at `1`, and `NumberField.eulerKroneckerConstant_rat`, `EK(ℚ) = γ`. The pin also proves the residue form at the trivial character for `y ≥ 1`, which is the step display of the route: `TauCeti.LFunctions.PrimitiveRayClassCharacter.rieszRemainder_one_eq_dedekindZetaRieszZeroSide` (`DedekindZeta/Riesz/ExplicitFormula.lean`). Elaborated against the pins, `NumberField.tendsto_logDeriv_dedekindZetaC_add_inv K` proves the `Tendsto` clause of `dedekindZeta_rieszMeanExplicitFormula` with `EK = NumberField.eulerKroneckerConstant K`.

The fix is to name these declarations in 8.6a and in the Tau Ceti contract. Optionally, the Lean statement could use `(NumberField.eulerKroneckerConstant K : ℂ)` in place of `∃ EK`, so that it asks only for the formula.

## C02 — The first Check of §9.5 shows that the equivalence fails for the principal character modulo 2 only if RH holds

For this character, (i) fails unconditionally, because of the zeros `2πik/log 2` on `Re s = 0`, while (ii) and (iii) are each equivalent to `RiemannHypothesis`. So (i) ⇔ (ii) holds for it exactly when RH is false. The closing sentence, "The equivalence needs primitivity" (line 2898), is therefore established only under RH. Suggested wording: "so for this character the equivalence holds exactly when the Riemann hypothesis fails."

## C03 — The title and description describe an earlier head, without QuasiRiemannHypothesis §5.4a

The title says "15 published theorems in six roadmaps" and the description says "The text of all 12 files", with a paragraph explaining that QuasiRiemannHypothesis §5.4a "is not in this part". Head `3ec8b4d` changes 13 files in seven roadmap folders. One of them is `TauCetiRoadmap/QuasiRiemannHypothesis/README.md`, which adds "5.4a The characters of abelian extensions of `ℚ` as norm-composed characters", and the head's commit message says "16 published theorems in seven roadmaps".

The paragraph on ZerosOfLFunctions is accurate: five sections, two `Suggested.lean` statements, §8.8 now citing §8.7a, and both files byte-identical to their version in #3027.

Text that would be right: "16 published theorems in seven roadmaps", "all 13 files", and a sentence saying that §5.4a is in this part. Whether it may be, given GeneralizedRiemannHypothesisFromWindowBounds §5.6 on `main`, is for the review of that folder. The sentence "Every citation in the part is to main or to the part itself, so it can merge before the rest" would also need to say that the family on `main` still states the five ZerosOfLFunctions sections until it is revised (R01).

## C04 — Untouched text: `## Exact supplier contracts`, `### From Tau Ceti`, line 3204, names `TauCeti.Contour.analyticAt_logDeriv_of_analyticAt` (`LogDerivFTC.lean`), which is not in the pinned Tau Ceti

The file `Analysis/Contour/LogDerivFTC.lean` exists, but no declaration of that name is in it, or anywhere in the pinned Tau Ceti or Mathlib. The line is the same on `main`, and no changed section cites it. A separate pull request could drop it or name the intended declaration.

## N01 — §9.5 refers to "*GRH* above" and "the `ζ` bridge above", which have a number: §9.3 (lines 2856, 2864, 2871, 2885). This is carried from the previous review and not yet repaired.

## Questions for the author

- §8.5a and the References cite Ingham by chapter only. Is the statement Theorem 30 of Chapter IV, and on which page? I found no legal copy.
- §8.4a cites Titchmarsh, Theorem 14.20, while RiemannHypothesisStatementsAndConsequences cites only Chapter XIV for the same formula. Is 14.20 the theorem's number in the second edition? I found no legal copy.

## Verified sound

| Statement | Instances tried | Values computed (README / mine) | Result |
| --- | --- | --- | --- |
| 8.4a, sign and size of terms | `ζ`, `s = 2`, `x = 2` | README zero terms `−0.01466`. Mine: `0.2239497 + 0.3606740 − 0.5699610 = 0.0146627`; 1069 zeros `−0.008610`, trivial `−0.006004`, total `−0.014614` | agrees within truncation |
| 8.4a, kernel at `w = 0` | Laurent expansion | README `1/w + (3/2) log x`; mine `(x^{2w} − x^w)/(w² L) = 1/w + 3L/2 + O(w)` | agrees |
| 8.4a, hypotheses | `s = −2`; `s = 0` | `s = −2`: `ζ = 0`, excluded; `2q + s = 0` at `q = 1`. `s = 0`: `ζ(0) = −1/2`, denominators nonzero | as stated |
| 8.4a, opposite pole sign | same instance | README gap `0.707`; mine `0.56996 + 0.13672 = 0.70668` | agrees |
| 8.5a, Checks at `x = 10⁶` | sieve to `10⁶` | README `−413.40`, `−128.50`, `1102.42`, `190868.3`, `13815.5`; mine `−413.4025`, `−128.5040`, `1102.4225`, `190868.33`, `13815.51` | agrees |
| 8.5a, `Li` identity | pinned `logIntegral_eq_div_log_sub_add` | README `x/log x + ∫ = Li x + 2/log 2`; pin `Li x = x/log x − 2/log 2 + ∫ (log t)^(−2)` | agrees |
| 8.6a, `χ = 1`, `K = ℚ`, `x = 2` | zero sum | README `−0.070703`; formula `γ + 1 − log 2 − F₁(2)/2 = −0.0707028`; 1069 zeros `−0.07054` (tail about `2e−4`) | agrees |
| 8.6a, archimedean sums | `x = 2` | even `0.2616244` vs `(x−1)F₁/2 − log x = 0.2616243`; all `log 2`; odd `0.4315228 = F₃(2)/2` | agrees |
| 8.6a, `F₂ = (F₁ + F₃)/2` | symbolic | `F₁ + F₃ = 2 log(x/(x−1)) + 2 log x/(x−1)` | agrees |
| 8.6a, `c_K` and supplementary sum | `K = ℚ` from the functional equation | `c_K = EK + log|d| − n(γ + log 2π)`, giving `−log 2π`; `∑ 1/(ρ(1−ρ)) = 2 + γ − log 4π = 0.0461914` | agrees |
| 8.6a, orders and gamma terms | `ℚ(√5)`, `ℚ(i)`, `χ₋₄` | `n₀ = 1, 0, 0`; `L(0, χ₋₄) = 1/2`; `F₂(2) = 1.386294 = 0.954771 + 0.431523` | agrees |
| `heckeLFunction_rieszMeanExplicitFormula`, `ℕ` subtraction | `nrRealPlaces − #infinitePart` | `infinitePart : Finset {w // w.IsReal}`, so its size is at most `nrRealPlaces`, no truncation | sound |
| `heckeLFunction_rieszMeanExplicitFormula`, `χ(𝔞)` | ideal not prime to `𝔣` | `toMultiplicativeIdealWeight_apply_of_not_isPrimeTo` gives `0`, as the docstring says | sound |
| `dedekindZeta_rieszMeanExplicitFormula`, `Tendsto` clause | elaborated | closed by `NumberField.tendsto_logDeriv_dedekindZetaC_add_inv K` at `EK = eulerKroneckerConstant K` | C01 |
| 8.7a, Checks | `ℚ(i)`, `Φ′` at `(8)∞`, kernel `{1, 5}`; bad kernel `{1, 3}` | `1, −1, 1, −1` is `χ₋₄` mod 8; bad map gives `1, 1, −1, −1` = `(−2/·)`, `χ(7) = −1`, conductor `(8)∞` | agrees |
| 8.7a, splitting law needed | surjection with kernel `{1, 3}` | sends 3 to 1, while Frobenius of the inert 3 is conjugation | hypothesis needed, as stated |
| 9.5, (i) ⇔ (ii) ⇔ (iii) | `q = 1`; `χ₋₄`; principal character mod 2 | `q = 1`: all three equal RH. `χ₋₄`: `Λ(0) = Γℝ(1)·1/2 = 1/2`. Mod 2: zero of `Λ` at `2πi/log 2`, real part `0` | holds; Check overreaches (C02) |
| 9.5, Mathlib value `ζ(1)` | `riemannZeta_one` | `(γ − log 4π)/2 ≈ −0.977`; the statement reads orders, not this value | as stated |
| 8.8, new citation of 8.7a | independence of the exceptional term | depends only on `of (ψ ∘ Φ)`, which 8.7a makes dictionary-free | sound |
| R01, RHSC §8.4b vs 8.4a | RHSC at `K = ℚ` | the same display, route and `s = 2, x = 2` Check | duplicate |
| R01, RHSC §8.4a (b) vs 8.6a | `ℚ`, `y = 1` | RHSC remainder at 1: `1 + γ`; 8.6a at `x = 1`: `0.0461914 + log 2π − 1 + log 2 = 1.5772157` | duplicate |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.5a | Arithmetic Dirichlet Series §6.2, `TauCeti.Real.logIntegral_eq_div_log_sub_add` | yes, on main (Completed) and at the pin | yes | first integration by parts of `Li` |
| 8.6a | Arithmetic Dirichlet Series §2.3 | yes | yes | coefficients of `−logDeriv` of an Euler product with zero-free local factors |
| 8.6a | L-functions Layer 3 (`dedekindZetaC`, simple pole at 1) | yes | yes | `meromorphicOrderAt_dedekindZetaC_one` |
| 8.6a | L-functions Layer 5 (`heckeLFunctionC`, `heckeData`) | yes | yes | presented series and its continuation |
| 8.6a | L-functions Layer 8 (`TauCeti.hasSum_idealTerm_vonMangoldt`) | yes | yes | `−ζ_K′/ζ_K` on `Re s > 1` |
| 8.7a | Number Field Arithmetic §2.3 (`NumberField.artinSymbol`) | yes | yes | needs `IsGalois` and unramified primes, as stated |
| 8.7a | Global Number Fields Layer 2 (`RayClassGroup`, `idealClass`, `idealClass_mul`, `idealClass_surjective`) | yes | yes | all four at the pin |
| 8.7a | Global Number Fields Layer 9 (`RayClassCharacter.induced`) | yes | yes | `𝔪 ∣ 𝔫 → RayClassCharacter 𝔪 →* RayClassCharacter 𝔫` |
| 8.7a | L-functions Layer 5 (`PrimitiveRayClassCharacter.of`) with `of_induced` | yes | yes | `of (χ.induced h) = of χ` |
| 8.8 | Chebotarev Layers 11, 13–14 (`NumberField.Chebotarev.frobeniusPsi`, `frobeniusPrimeCount`, `tendsto_frobeniusPrimeCount`, `hasNaturalDensity_frobeniusPrimeSet`) | yes, on main (Completed) and at the pin | yes | all four under `[IsGalois K L]`, `K L : Type*`; `ψ_C` is Layer 11, `π_C` Layer 13, density Layer 14 |

- Downstream use: `dedekindZeta_rieszMeanExplicitFormula` (8.6a, `χ = 1`), 7 clauses: `K` → Mathlib `NumberField`; continued `ζ_K` → `TauCeti.meromorphicContinuation 1 (dedekindZeta K)` = `TauCeti.LFunctions.dedekindZetaC K`; `m_ρ` → Mathlib `MeromorphicOn.divisor`; `EK` → Tau Ceti `NumberField.eulerKroneckerConstant` (C01); `Λ_K` → `TauCeti.IdealArithmeticFunction.vonMangoldt`; ideals of norm at most `x` → Mathlib `Ideal.absNorm`, `nonZeroDivisors`; `r₁, r₂` → Mathlib `nrRealPlaces`, `nrComplexPlaces`.
- Source locators checked against the text: 2 (Milne, *Class Field Theory* v4.03: Introduction, Theorem 0.8, pp. 8–10; Chapter V §3, p. 165, before Theorem 3.27, on cotrained and primitive characters). Both are as cited; the others are under Not verifiable.
- Library declarations opened at the pins: 32 `#check` probes of names cited by the changed text (Mathlib `Chebyshev`, Dirichlet L-functions, `riemannZeta`; Tau Ceti contour, residue, ray-class and primitive-character declarations), all present with the stated hypotheses. Also opened: `DedekindZeta/EulerKronecker.lean`, `DedekindZeta/Riesz/ExplicitFormula.lean`, `Hecke/RieszRemainder.lean`, `Hecke/Basic.lean`, `NumberField/Global/RayClass/Character/Weight/Basic.lean`.
- Cross-roadmap citations resolved: 10 (table above), all found and stating what is used. The dependency check prints `depcheck: 38 roadmaps, 144 edges, 0 problem(s)`, with no UPWARD or CYCLE line. All automatic checks passed. No file outside the pull request's folders changed.
- Elaboration of `Suggested.lean`: 25 `sorry` warnings and nothing else. Both new declarations carry every binder in their own signature, and their elaborated types match 8.6a, including `ψ ≠ 1` and the open-strip reading of `m_ρ`.
- Record: the README at `2eed295` against the head keeps all 10 layers, removes no heading and adds 5. The 24 deleted lines are rewordings whose content the head keeps. Both files are byte-identical to their version in #3027.
- Previous review (of this folder in #3027): no finding. Its format note on "above" in §9.5 is not repaired (N01), and its question on Ingham's theorem number is unanswered.
- Numerics: 1069 zeros of `ζ` up to height 1500 by the Riemann–Siegel formula, and a sieve to `10⁶`.

Overlap check: read RiemannHypothesisStatementsAndConsequences (on main, at #3027, at #6707), GeneralizedRiemannHypothesisFromWindowBounds (main), LFunctions, AnalyticNumberTheoryPartI (this head), ExplicitZetaBounds. Shared: Selberg's formula, the dictionary independence, the Riesz explicit formula with `EK`, Ingham's prime counts, and the forms of GRH for a primitive Dirichlet character, all owned on main by RiemannHypothesisStatementsAndConsequences (R01); the half-plane form also by AnalyticNumberTheoryPartI §1.6a in this pull request. ExplicitZetaBounds §6.1a, the iterated Perron identity that 8.6a derives inline, is later in the merge order and a consumer, so it is correctly not cited.

Source independence: changed passages only; 3 passages compared with 1 source (Milne, Introduction Theorem 0.8 and Chapter V §3), sharing no wording beyond single terms; largest shares of the added locators Ihara–Murty–Shimura 2009 and Ihara 2006 (5 of 20 source mentions in the added lines each), neither of which could be read, so neither was compared; no layer added, removed or reordered, so contents not compared.

Research link: 8.6a is the explicit formula of Ihara (2006) and Ihara–Murty–Shimura (2009), used for Euler–Kronecker constants and `L′/L(1, χ)`; 8.4a is Selberg's smoothed formula (Titchmarsh, Theorem 14.20), the input to bounds for `S(T)`; 8.5a is Ingham's theorem (1932). Rests on the README's references.

## Not verifiable

- Titchmarsh, Theorem 14.20 (8.4a): no legal copy (book).
- Ingham, Chapter IV (8.5a): no legal copy (book).
- Ihara–Murty–Shimura 2009, §2.2 Theorem 1 (2.2.1), p. 257, and (2.3.1) (8.6a): the DOI landing page at the publisher returned an error on two attempts.
- Ihara 2006, (1.2.1) and (1.4.1) (8.6a): resolves only to a paywalled publisher page.
- Davenport §9 (9.5): settled as uncertified, cited by locator.
- The seeded sample outside the changed and affected text (1.1, 1.4, 2.3, 2.4, 3.4, 4.1, 5.3, 5.5, 5.6, 6.2, 6.4, 8.9) is outside this review's scope and was not checked against sources. 8.8's own locator is untouched, and Lagarias–Montgomery–Odlyzko is uncertified.

## Source issues

- none

## For the human reviewers

- Not tested: the two sources with the largest share of the added locators, Ihara–Murty–Shimura 2009 (Acta Arith. 137) and Ihara 2006, could not be read, and neither could Titchmarsh or Ingham. The wording of 8.4a, 8.5a and 8.6a was not compared with its sources.
