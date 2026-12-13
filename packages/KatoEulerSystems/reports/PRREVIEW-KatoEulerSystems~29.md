# Review of KatoEulerSystems (pull request #5337 at d04e01d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 134 lines changed since `7c3a59e`. The one finding of the previous review is repaired: the corollary for modular abelian varieties and parts (1)–(2) of the Tamagawa bound in 7.9 now carry the CM inputs, and ModularIwasawaMainConjecturesPartII §8.7a now supplies the CM case of Theorem 14.5(1)–(2); its three small corrections and two format notes are repaired as well. The new passage of 4.1, that Kato's (12.8.2) fails at a place where Momose's algebra is a division algebra, with the level-243 form at `p = 3` as witness, checks against Kato, Guitart, Brown–Ghate and the LMFDB page. No finding; two small corrections and one format note, none blocking. Two questions carried from the previous review and one new fact are left for a human.

## C01 — The inverse Brauer class is in the proof of Brown–Ghate's Theorem 3.1.1, not in the two theorems cited

A reader who opens "Brown–Ghate, Theorems 2.5.1 and 3.1.1" (the level-243 Check of 4.1, line 1498, and the reference entry, lines 3569–3572) for "The Momose algebra is in the inverse Brauer class" finds 2.5.1 (X is central simple over the fixed field with 2-torsion class, p. 1651) and 3.1.1 (the shape of X at the real places, p. 1653); neither statement mentions a commutant. The sentence used is inside the proof of 3.1.1: the centralizer Z of X in the endomorphisms of the Betti realization has dimension four and the class of X is the inverse of that of Z (BrownGhate2003 lines 1153–1159). That proof is written for every weight `k ≥ 2`, so it covers the weight-two form. Citing "Theorem 2.5.1 and the proof of Theorem 3.1.1, p. 1653" would send the reader to the right lines.

## C02 — The Check that `d − 1` is invertible in a quaternion division algebra, which 4.1 has on `main`, is replaced by the level-243 example

The README on `main` has in 4.1 the Check "In a quaternion division algebra, `d − 1` is invertible for every `d ≠ 1`, so the fixed space of every nonidentity element is zero"; this head puts the level-243 Check in its place (lines 1493–1504). The fact itself stays in the section (the paragraph at lines 1422–1424 and the target ker_sub_one_eq_bot_of_division), and the new Check uses it, so nothing is lost mathematically; the general Check could stand beside the example in one line, so that the section keeps every Check it has on `main`.

## N01 — One ModularCurves citation keeps the former id

The supplier contracts cite "relative effective Cartier divisors (§0A)" (line 3301) beside §§2.1, 2.4, 2.5 and 5.2, which this head rewrote from 2A, 2D, 2E and 5B. ModularCurves resolves 0A through its table of former ids to §0.1; writing §0.1 would match the others.

## Previous findings

- R01 — repaired: the corollary reads "If there is a prime p at which every constituent is admissible over K at all places above p and the CM inputs hold"; katoTamagawaBound: "For a CM form, parts (1) and (2) assume the degree-two vanishing of §4.4 …".
- C01 — repaired: the scope adds "AdelicImagesAndModularCurves §4.3 gives the surjectivity theorem over an arbitrary number field", and says the case over ℚ follows in §4.7.
- C02 — repaired: the module docstring reads "Section 4.7 uses NoncommutativeAndEquivariantIwasawa §4.0 for openness … It deduces surjectivity over ℚ at all but finitely many primes from §4.1 and the Weil pairing."
- C03 — repaired: the description says §4.7 deduces the statement from §4.1 and the Weil pairing, "removing its dependency on AdelicImagesAndModularCurves".
- N01 — repaired: integralImage_almostAll is in plain type in 4.7.
- N02 — repaired: 4.2b reads "choose a pair of a moment and a label allowed in §2.1 whose Betti period is nonzero".

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 4.1, division-algebra paragraph | `d = 1`, `d ≠ 1` in a division algebra acting on a 2-dimensional space | `d = 1`: fixed space 2; `d ≠ 1`: `d − 1` a unit, fixed space 0; never 1 | holds |
| 4.1, "(12.8.2) is false at such a place" | open `U ⊂ SL₂(ℤ_p)` in the cyclotomic image | `U ∩ ρ(H)` has finite index in U, contains `[[1,x],[0,1]]`, `x ≠ 0`: fixed space 1; in `B_(λ₀)^×` only 0 or 2 | contradiction; claim holds |
| 4.1, level-243 Check: the algebra | `(−3,6)` over ℚ (Guitart's class) | Hilbert symbols: at 3 `(−1)·(−1/3)·(2/3) = −1`; at 2 exponent `0+0+1`, `−1`; at ∞ `+1` (6 > 0): discriminant 6 | division at 3 |
| 4.1, level-243 Check: the form | LMFDB page 243.2.a.d; Guitart §4 | weight 2, trivial character, field `ℚ(√6)`, inner twist by the character of modulus 3; Guitart: QM, ramified at 2 and 3, endomorphisms over `ℚ(√−3)` | agrees |
| 4.1, level-243 Check: 13.4(v) fails | `G_(ℚ(μ_(3^∞)))`, `H = G_(ℚ(√−3))` | `ℚ(√−3) = ℚ(μ₃) ⊂ ℚ(μ_(3^∞))`, so the image lies in `B₃^×`; fixed dimensions `{0,2}`; Kato 13.4(v) asks for 1 | fails, as stated |
| 4.1, Γ trivial | `F⁰ = F` | B of dimension 4 over F inside `M₂(F)`, dimension 4: `B = M₂(F)` | split; admissible at every λ |
| 4.1, four bullets on Kato §§13.8–13.14 | each against Kato's text | 13.8: (12.8.2), 13.4(1), 13.7; 13.9: rank one gives independence; 13.13: 12.5(3) from 13.4(2); 13.14: 13.4(3); 14.13, 17.13, Lemma 18.7 use 12.5(3) | each supported |
| 7.9, corollary 14.3 | CM constituent; no admissible p | statement now assumes the CM inputs and an admissible p; almost all p admissible, so `A(K)^(χ)` finite needs one such p | hypothesis carried |
| 7.9, katoTamagawaBound (1)–(2) | CM form, `r ≠ k/2` | CM inputs assumed; §8.7a: "to obtain Theorem 14.5(1)–(2) in the CM case, with its stated L-value hypotheses" | hypothesis carried and supplied |
| 4.7 and scope, surjectivity over ℚ | `k = 2`, `F⁰ = ℚ` | clause (2) of 4.1: `{x ∈ GL₂(ℤ_p) : det x ∈ ℤ_p^×} = GL₂(ℤ_p)`; number-field case named as AdelicImagesAndModularCurves §4.3 | holds |
| `ellipticCyclotomicFiniteGeneration`, `ellipticCharacterPoints_finite` (module docstring changed) | elaborated types | types identical to those of the previous head; `m = 1` gives ℚ and Mordell–Weil | unchanged |

The rows of the previous review for untouched statements stand as in that review, of `7c3a59e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ModularCurves §§2.1, 5.2 | yes, main | yes | §2.1 multiplication maps and their degree; §5.2 full ordered bases; formerly 2A, 5B |
| 0.1 | ModularCurvesPartII §§3.14, 8.1–8.5 | yes, main | by heading and subject | unchanged |
| 0.2 | ModularCurves §5.2 | yes, main | yes | as for 0.1 |
| 0.2 | ModularCurvesPartII §§5.12, 5.15 | yes, main | by heading and subject | unchanged |
| 4.1 | AutomorphicGaloisRepresentations §§1.5–1.6, 4.8, 7.5 | yes, main | by heading and subject | needs line unchanged; the new paragraphs use no further supplier |
| 4.1 | ModularForms Layer 9 | yes, main | by heading and subject | unchanged |
| 4.2b | ModularSymbolsPadicLFunctions §0.2 | yes, main | yes | wording change only |
| 4.7 | ModularCurves §2.5 | yes, main | yes | Cartier–Nishi duality and the Weil pairing; formerly 2E |
| 4.7 | NoncommutativeAndEquivariantIwasawa §4.0 | yes, main | yes | openness, as before |
| 4.7 | EllipticCurves Layers 4 and 6; EllipticCurveModularity R29.4–R29.6 | yes, main | by heading and subject | unchanged |
| 7.9 | ModularIwasawaMainConjecturesPartII §8.7a | yes, this pull request | yes | now states the CM case of 14.2, 14.3, 14.4, 17.4 and 14.5(1)–(2); a remark, not on the needs line |
| 7.9 | SelmerIwasawaCohomology §§2.12a, 2.19–2.20, 4.9, 4.26; AutomorphicGaloisRepresentations §6.1; ModularCurvesPartII §16.2; EllipticCurveModularity R29.4–R29.6; HeightsRationalPointsAndObstructions §1.7; ModularForms Layers 7 and 9 | yes, main | by heading and subject | unchanged |
| Scope and ownership | AdelicImagesAndModularCurves §4.3 | yes, main | yes | "Surjectivity for almost all ℓ"; named as the owner of the number-field case, not used |
| Exact supplier contracts | ModularCurves §§0A, 2.1, 2.4, 2.5, 5.2 | yes, main | yes | 0A through the table of former ids (N01) |

- Source locators checked against the text: Kato2004 (12.8.2) p. 223 (line 4138), Theorem 13.4 (4231–4256), 13.8 (4297–4355), 13.9 (4356–4385), 13.12 (4443), 13.13 (4517–4552), 13.14 (4553–4558), 14.13 (4850–4853), 17.13 (6301–6349), Lemma 18.7 (6427–6437), Theorem 12.4 (4046–4051), Corollary 14.3 p. 235 (4609), Theorem 14.5 p. 236 (4638); BrownGhate2003 Theorems 2.5.1 (1077) and 3.1.1 with its proof (1149–1161); Guitart §4 in arXiv:0905.4348v2 (first Example); the LMFDB page of 243.2.a.d.
- Seeded sample: 7.9 falls in changed text and was checked; the other targets are untouched.
- Record: no layer or section removed or renumbered since `7c3a59e`; one Check of 4.1 on `main` replaced by an instance (C02); the sentence on CompletedCohomologyAndLocalGlobalCompatibility removed from the Downstream consumers is not on `main`, and that roadmap does not consume this one.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`. No file outside the pull request's nine roadmap folders changes against `main`.
- Elaboration of `Suggested.lean`: only `declaration uses sorry`, at lines 52 and 77. The diff changes the module docstring only, so the signatures and the one-tactic probe stand as before.
- Pull request text: read against this head; the level-243 example, the CM hypotheses of the corollary and of Theorem 14.5(1)–(2), the dropped dependency on AdelicImagesAndModularCurves and the overlapping pull requests are stated; nothing to correct.
- Overlap check: read ModularIwasawaMainConjecturesPartII, ModularIwasawaMainConjectures, PadicFamilies, BeilinsonFlach, AdelicImagesAndModularCurves; the CM case of Theorem 14.5(1)–(2): owner ModularIwasawaMainConjecturesPartII §8.7a; surjectivity for almost all ℓ over a number field: owner AdelicImagesAndModularCurves §4.3, the case over ℚ here an instance of 4.1; nothing else shared by the change. The pull requests #3027 and #5277 conflict with this one in this README and are named in the description with the order of reconciliation.

Source independence: 7 passages compared with 3 sources (changed passages only: the four bullets of 4.1 against Kato 13.8, 13.9, 13.13–13.14; the level-243 Check against Guitart §4 and the proof of Brown–Ghate 3.1.1; the corollary of 7.9 against Kato 14.3), none shared; largest share Kato2004, about 140 of the README's source locators; no layer added, removed or reordered, so the contents were not compared again. Kato 1999 could not be read.

Research link: Layer 3a is Kato's explicit reciprocity law (Kato 2004, Theorems 9.5–9.7), deduced from his generalized law (Kato 1999, Theorem 4.3.1); it feeds the zeta morphism and bounds of Kato 2004 §§12–17, Nakamura (2023) and Burungale–Tian (2025). Rests on the README and Kato2004 §§9–17.

## Not verifiable

- Guitart, Acta Arith. 153 (2012), the printed page 11 of the level-243 example: read in arXiv:0905.4348v2, where it is the first Example of §4 on p. 12; the journal pagination was not opened.
- Kato 1999, Theorem 4.3.1 and §4.2.6 (cited in 3a.1 and the References, untouched by this change): no open copy.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the pull request's own eight other roadmap folders; they are this pull request's and each has its own review.

## Source issues

- **Error** in Kato2004 at Remark 12.8, (12.8.2), p. 223: the source says that for a non-CM form the image of the cyclotomic Galois group contains an open subgroup of `SL₂(ℤ_p)` at every place λ; it should be restricted to λ above places where Momose's quaternion algebra splits (it fails for 243.2.a.d at 3); affects the proof.

## For the human reviewers

- **Licence.** `TauCetiRoadmap/KatoEulerSystems/README.md`, References, and `TauCetiRoadmap/LocalExplicitReciprocity/README.md`, References: Kato 1999 is cited by "the paginated manuscript of the article"; I found no open copy and could not tell which copy the locators were read from.
- **Scope.** `TauCetiRoadmap/KatoEulerSystems/Suggested.lean`, lines 18–19 and 49–50: both theorems include CM curves, whose proof is completed in ModularIwasawaMainConjecturesPartII §8.7a, a consumer of this roadmap; the acceptance test is then not met by this roadmap alone.
- **Scope.** `TauCetiRoadmap/KatoEulerSystems/README.md`, 4.1, lines 1424–1425 and 1493–1504: the README states that a published assertion, Kato (12.8.2), is false, with 243.2.a.d at `p = 3` as witness; I know of no published correction and searched for none.
