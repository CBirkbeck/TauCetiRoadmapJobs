# Review of KatoEulerSystems (pull request #5337 at 7c3a59e)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 142 lines changed since `7659f44`. The six small corrections of the previous review are repaired, and its one finding is repaired in the Summary, 4.4, 5.1, 7.1, 7.2, 7.3, the main theorem of 7.9 and `Suggested.lean`, but not in two results of 7.9: the corollary for modular abelian varieties and parts (1)–(2) of the Tamagawa bound still assert the CM case with no hypothesis, and for the second no roadmap proves it. That is the one finding. There are three small corrections and two format notes, none blocking; one licence question and one question of scope are left for a human.

## R01 (P2) — Two results of 7.9 still assert the CM case without the hypotheses that their proofs use

An implementer who takes modularAbelianVariety_selmer_finite or katoTamagawaBound as stated must prove them for CM forms, and the roadmap gives no way to: both are deduced from blochKatoSelmer_finite, which at this head holds for CM forms only under "the degree-two vanishing of §4.4 and the elliptic-unit bound and comparison used in §7.2" (lines 2820–2822).

The corollary (lines 2880–2892) is stated for every A isogenous to a product of the `A_f`, CM constituents included, with no assumption; the theorem after it then speaks of "the corollary's CM inputs" (line 2979), which the corollary never states, and only the elliptic remark at line 2910 mentions them. katoTamagawaBound (lines 3001–3003) is stated for "`(f,λ)` admissible", which includes every CM form by the definition of admissibility, and parts (1) and (2) are "proved with blochKatoSelmer_finite (Kato 14.13)". Kato's 14.13 (p. 242, Kato2004 lines 4850–4853) proves 14.5(1)–(2) from Theorem 12.5(3) and defers its CM case to §15. ModularIwasawaMainConjecturesPartII §8.7a, which discharges the CM inputs, lists Theorem 14.2, Corollary 14.3, Theorem 14.4 and Theorem 17.4; it does not mention 14.5, so parts (1)–(2) for a CM form are proved nowhere.

The smallest change: add to the statement of the corollary "for each CM constituent assume the CM inputs of blochKatoSelmer_finite", and to katoTamagawaBound "for CM forms assume the same inputs in (1) and (2)" (part (3) excludes CM through its image condition). If the unconditional CM case of 14.5(1)–(2) is wanted, add it to the list of ModularIwasawaMainConjecturesPartII §8.7a, which this pull request already edits.

## C01 — The scope paragraph no longer says who owns the surjectivity theorem over number fields

Section 4.7 now obtains surjectivity for almost all p over ℚ from §4.1, and the scope reads "the surjectivity of that image for all but finitely many p follows in §4.7 from §4.1 and the Weil pairing" (lines 3156–3157). AdelicImagesAndModularCurves §4.3 on `main` states the theorem for every number field (by Serre's route) and its Downstream consumers still say "KatoEulerSystems uses 4.3", which this head makes untrue. The derivation here is sound (at `k = 2`, `F⁰ = ℚ`, clause (2) of ribetMomoseOpenImage gives determinants in `ℤ_p^×`, and a subgroup containing `SL₂(ℤ_p)` with surjective determinant is `GL₂(ℤ_p)`), and it is an instance of this roadmap's own 4.1, so it is no second plan. One clause in the scope would place it: the statement over an arbitrary number field is AdelicImagesAndModularCurves §4.3 and is not used here.

## C02 — The module docstring of `Suggested.lean` calls both image theorems imported, and one is now derived

Lines 10–13 read "The image theorems of §4.7 are imported, not stated: … its surjectivity for all but finitely many primes follows in §4.7 from §4.1 and the Weil pairing". Write that the openness is imported and the surjectivity is deduced in §4.7, neither being stated in the file.

## C03 — The description does not say that a supplier is dropped

It says that §4.7 "deduces the almost-all-primes elliptic image statement from the modular image theorem in §4.1 and the Weil pairing", but not that AdelicImagesAndModularCurves is thereby no longer a supplier of this roadmap and that the subsection of the supplier contracts named after it is removed. Add that sentence under "Supplier order".

## N01 — One proposed name is in code font in 4.7

`integralImage_almostAll` (line 1771) is in backticks there and in plain type everywhere else; `Suggested.lean` does not declare it. Plain type would match.

## N02 — "an admissible pair of a moment and a label" in 4.2b reuses the roadmap's defined word

"Admissible" is defined in the Summary and 4.1 for `(f,λ)`; in line 1562 it means a pair `(j,ξ)` in the range of 2.1. "A pair of a moment and a label allowed in §2.1" would avoid the clash.

## Previous findings

- R01 — partly repaired: 4.4 "In the CM case assume `H²(T)[1/p]` vanishes at the generic point"; 7.2 "assume in the CM case …"; 7.9 main theorem carries the inputs; the corollary and katoTamagawaBound do not (R01 above).
- C01 — repaired: 4.2b "choose an admissible pair of a moment and a label whose Betti period is nonzero, using the Ash–Stevens spanning theorem (Kato Theorem 13.6)", with ModularSymbolsPadicLFunctions §0.2 on its needs line.
- C02 — repaired: 7.3a "Let `(f,λ)` be admissible, with `f` of weight `k ≥ 2` and level `N`".
- C03 — repaired: the Check of 4.4 now says "uses the contained-field form of the CM input (Kato 15.14)".
- C04 — repaired: 2.3 "completed Borel–Moore homology on the relative chain model", citing CompletedCohomologyPartII §§3.3, 4.2, 6.3.
- C05 — repaired: 4.4a "assume the comparison of the elliptic-unit span with the zeta span at the prime in question, including the index from any auxiliary factors".
- C06 — repaired: the description's list of overlapping pull requests now begins with #3027.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 2.3, second description | supplier text | CompletedCohomologyPartII §4.2 defines `𝒫_•(L)` "and its relative counterpart `𝒫^{BM}`"; §6.3 the descent | citation now covers the use |
| 4.2b | sign ±, component with `δ^± = 0` for one `(j,ξ)` | Kato 13.7 proof: by 13.6 some `(α,j)` has `δ(f,j,α)^± ≠ 0`; README now chooses such a pair | route complete |
| 4.4 | CM form; zero module | hypothesis: `H²(T)[1/p]` zero at generic points; conclusion `H²(V)` torsion is that hypothesis; rank one then from Euler characteristic | conditional statement, consistent |
| 4.4a | non-CM, DVR `Λ_𝔭` | `length(Λ_𝔭/J_𝔭) = length(H¹_𝔭/Z_𝔭)` for free rank one `H¹_𝔭`; no reference to `Z(f)` remains | consistent with its needs |
| 4.7, almost all p | `k = 2`, `F⁰ = ℚ`, Γ trivial | clause (2) of 4.1: `{x ∈ GL₂(ℤ_p) : det x ∈ ℤ_p^(×1)} = GL₂(ℤ_p)`; via SL₂: `g = (g h⁻¹) h`, `det h = det g` | full image; holds |
| 4.7, Check 3 | `1 + 5M₂(ℤ_5)` | open, trivial reduction; `#GL₂(𝔽_5) = 24·20 = 480` | true |
| 4.7 needs | 4.1 needs | 4.1 rests on AutomorphicGaloisRepresentations and ModularForms only; 4.7 not among them | acyclic |
| 5.1, 7.1 | CM form | 5.1 "with its degree-two hypothesis for CM forms"; 7.1 the same; non-torsion then from 5.3 and 4.2 | hypothesis carried |
| 7.2 | CM form, 𝔭 ∌ p | assumes degree-two vanishing and the elliptic-unit inequality with span identified with `Z(f)` at 𝔭; integral clause needs `SL₂(ℤ_p)`, excluding CM | hypothesis carried |
| 7.3 remark | CM curve, `m = p` | cites §7.9 with ModularIwasawaMainConjecturesPartII §8.7a; §8.7a states "the CM case of finite generation over every fixed cyclotomic tower" | supported there |
| 7.3a | Kato 17.4 | admissible `(f,λ)`; CM case takes the bound of §7.2; §8.7a second paragraph supplies it | consistent |
| 7.9, blochKatoSelmer_finite | CM form, `K = ℚ` | CM inputs assumed "for each CM twist in the reduction to ℚ"; §8.7a applies "the same inputs to the finite-order twists" | hypothesis carried |
| 7.9, corollary 14.3 | CM `A_f` | statement: no assumption; proof: part (2) of the conditional theorem | R01 |
| 7.9, katoTamagawaBound (1)–(2) | CM form, `r ≠ k/2` | statement: admissible only; Kato 14.13 uses 12.5(3), CM in §15; §8.7a omits 14.5 | R01 |
| 7.9, theorem 14.4 | CM A, `m = 1` | "assuming the corollary's CM inputs"; `m = 1` gives `A(ℚ)`, Mordell–Weil | conditional; wording depends on R01 |
| `ellipticCyclotomicFiniteGeneration` (docstring changed) | `m = 1`; CM curve | adjoined set `{1}`, field ℚ, Mordell–Weil; CM instance: docstring names §8.7a | elaborates; statement unchanged |
| section loop Kato ↔ ModularIwasawaMainConjecturesPartII | needs lines | its §7.8 needs here 4.2, 4.4; §8.4 needs 5.1, 5.3; §8.7a needs 7.2, 7.3a, 7.9; here only remarks cite §8.7a | no section cycle |

The rows of the previous review for untouched statements stand as in that review, of `7659f44`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | CompletedCohomologyPartII §§3.3, 4.2, 6.3 | yes, main | yes | §4.2 the relative chain model, §6.3 the hyper-Tor descent, §3.3 completed homology |
| 2.3 | ModularCurvesPartII §§9.1–9.2, 14.1, 14.4–14.4a, 14.11 | yes, main | yes | unchanged; read in the previous review |
| 2.3 | SelmerIwasawaCohomology §§3.1, 3.5 | yes, main | by heading and subject | unchanged |
| 4.2b | ModularSymbolsPadicLFunctions §0.2 | yes, main | yes | Manin's presentation and the generators of the modular symbols, as 5.1 uses it |
| 4.4 | SelmerIwasawaCohomology §§3.0–3.1, 3.13 | yes, main | yes | §3.1 Iwasawa cohomology, §3.13 ranks |
| 4.4 | ArithmeticGaloisDuality §§R02.4.3–R02.4.4 | yes, main | by heading and subject | Poitou–Tate; Euler characteristic |
| 4.4 | PadicMeasuresIwasawaAlgebras §§4.2–4.3 | yes, main | by heading and subject | structure of Λ-modules |
| 5.1 | ModularSymbolsPadicLFunctions §§0.2, 0.7 | yes, main | yes | §0.2 the presentation by Farey generators that determines a symbol; §0.7 period symbols and the Eichler–Shimura isomorphism |
| 5.1 | SelmerIwasawaCohomology §3.1 | yes, main | yes | Iwasawa cohomology as the corestriction limit for a finite-type module; 5.1 tensors it with E |
| 5.1 | PadicMeasuresIwasawaAlgebras §4.6 | yes, main | yes | the characteristic ideal of a finite torsion module over a noetherian normal UFD |
| 4.7 | NoncommutativeAndEquivariantIwasawa §4.0 | yes, main | yes | "Local elliptic image theorems"; openness, as before |
| 4.7 | ModularCurves §2E | yes, main (its table of former ids: Layer 2.5) | yes | Cartier–Nishi duality and the Weil pairing |
| 4.7 | EllipticCurves Layers 4 and 6 | yes, main | by heading and subject | unchanged |
| 4.7 | EllipticCurveModularity R29.4–R29.6 | yes, main | yes | attached newform and comparison of local factors |
| 7.1 | ModularSymbolsPadicLFunctions §0.2 | yes, main | yes | as for 4.2b |
| 7.2 | EulerSystemsAndKolyvaginSystems §§8.37–8.38 | yes, main | by heading and subject | Rubin's divisibilities |
| 7.2 | PadicMeasuresIwasawaAlgebras §4.6 | yes, main | by heading and subject | characteristic ideals |
| 7.3 | EulerSystemsAndKolyvaginSystems §§2.5, 4.17 | yes, main | yes | §2.5 twists by finite-order characters; §4.17(b) finiteness under Hyp(K, V) with a non-torsion base class |
| 7.3 | SelmerIwasawaCohomology §2.12 | yes, main | yes | the p^∞ Selmer group and its exact sequence with E(F) ⊗ ℚ_p/ℤ_p and Ш[p^∞], over any number field |
| 7.3 | EllipticCurves Layer 6 | yes, main | yes | Mordell–Weil: E(K) finitely generated for a number field K |
| 7.3 | EllipticCurveModularity R29.6 | yes, main | by heading and subject | modularity of E over ℚ and analytic continuation of its L-function; unchanged |
| 7.3 | ModularIwasawaMainConjecturesPartII §8.7a | yes, this pull request | yes | CM case of Theorem 14.4; a remark, not on the needs line |
| 7.3a | SelmerIwasawaCohomology §2.8 | yes, main | yes | Greenberg's local condition |
| 7.3a | ModularSymbolsPadicLFunctions §§1.1, 2.5 | yes, main | yes | period lines; small-slope p-adic L-function |
| 7.9 | ModularIwasawaMainConjecturesPartII §8.7a | yes, this pull request | partly | states 14.2, 14.3, 14.4 for CM; not 14.5(1)–(2): R01 |
| 7.9 | SelmerIwasawaCohomology §§2.12a, 2.19–2.20, 4.9, 4.26; AutomorphicGaloisRepresentations §6.1; ModularCurvesPartII §16.2; EllipticCurveModularity R29.4–R29.6; HeightsRationalPointsAndObstructions §1.7; ModularForms Layers 7 and 9 | yes, main | by heading and subject | unchanged from the merge base |

- Source locators checked against the text: Kato2004 Theorem 13.6 (line 4274), Proposition 13.7 and proof (4277–4296), Theorem 14.5 (4638–4649), 14.13 (4850–4853): 4 places.
- Seeded sample: 4.4, 5.1, 7.2 and 7.9 fall in changed text and were checked; 4.2 and 4.3 are cited by changed text and unchanged; the remaining targets are untouched.
- Roadmap sections opened: CompletedCohomologyPartII §4.2; ModularSymbolsPadicLFunctions §0.2; AdelicImagesAndModularCurves §4.3 and Downstream consumers; ModularIwasawaMainConjecturesPartII §§7.8–7.9, 8.4, 8.6–8.7a and Dependencies; ModularCurves table of former ids. 30 citations of the changed sections resolved.
- Record: the change removes no layer or section; the supplier subsection named after AdelicImagesAndModularCurves is removed with the citation.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`. No file outside the pull request's eight roadmap folders changes.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77. The diff changes docstrings only, so the signatures and the one-tactic probe stand as before.
- Overlap check: read ModularIwasawaMainConjecturesPartII, ModularIwasawaMainConjectures, PadicFamilies, BeilinsonFlach, AdelicImagesAndModularCurves; CM degree-two vanishing, elliptic-unit bound and comparison, and the unconditional CM applications: owner ModularIwasawaMainConjecturesPartII §§7.8–7.9, 8.4, 8.7a; surjectivity for almost all ℓ over a number field: owner AdelicImagesAndModularCurves §4.3, with the case over ℚ here an instance of 4.1 (C01); nothing else shared by the change.

Source independence: 5 passages compared with 1 source (changed passages only: 4.2b against Kato 13.6–13.7; 4.4 and 4.4a against 12.4–12.5 and 15.14–15.17; 7.2 against 12.5; 7.9 against 14.2–14.5; 4.7 has no source passage), none shared; largest share Kato2004, about 130 of the README's source locators; no layer added, removed or reordered, so the contents were not compared again. Kato 1999 could not be read.

Research link: Layer 3a is Kato's explicit reciprocity law (Kato 2004, Theorems 9.5–9.7), deduced from his generalized law (Kato 1999, Theorem 4.3.1); it feeds the zeta morphism and bounds of Kato 2004 §§12–17, Nakamura (2023) and Burungale–Tian (2025). Rests on the README and Kato2004 §§9–17.

## Not verifiable

- Kato 1999, Theorem 4.3.1 and §4.2.6 (cited in 3a.1 and the References, untouched by this change): no open copy.

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/KatoEulerSystems/README.md`, References, and `TauCetiRoadmap/LocalExplicitReciprocity/README.md`, References: Kato 1999 is cited by "the paginated manuscript of the article"; I found no open copy and could not tell which copy the locators were read from.
- **Scope.** `TauCetiRoadmap/KatoEulerSystems/Suggested.lean`, lines 18–19 and 49–50: both theorems include CM curves, whose proof is completed in ModularIwasawaMainConjecturesPartII §8.7a, a consumer of this roadmap; the acceptance test is then not met by this roadmap alone.
