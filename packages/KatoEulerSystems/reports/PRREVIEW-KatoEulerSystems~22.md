# Review of KatoEulerSystems (pull request #5337 at 7659f44)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 565 changed lines since `45dc7df`. I read every passage the change adds or alters (0.0, 2.3, 3.1, Layer 3a, 4.2b, 4.4, 4.4a, 7.2, 7.3a and the redirected pointers) against Kato's text and against each supplier section cited, and checked the three findings of the previous review: the supplier loop and the circular needs of the former 4.0 are repaired, the CM finding only in part. One finding blocks: the complex-multiplication case of 4.4, 4.4a and 7.2 is now an assumption that only a consumer of this roadmap discharges, while 7.1, 7.9, the Summary and both theorems of `Suggested.lean` still assert that case without it. There are six small corrections and no format note; one licence question is left for a human.

## R01 (P2) — The CM case of the finiteness theorems rests on hypotheses that this roadmap no longer proves and no supplier provides

An implementer who builds this roadmap on its suppliers cannot prove 7.9, or either theorem of `Suggested.lean`, for a curve such as `y² = x³ − x`: the inputs are assumed in Layer 4 and silently dropped by Layer 7.

On `main` the CM clauses came from a supplier section. At this head 4.4 reads "For the CM branch, assume generic vanishing of `H²(T)[1/p]` on every cyclotomic character component" (lines 1624–1625; for the clause "`H²(V)` is `Λ_ℚ`-torsion" the assumption is the conclusion), 4.4a assumes "the cyclotomic elliptic-unit bound" and "the comparison of the elliptic-unit span with the zeta span" (lines 1669–1672), the opening of Layer 5 takes the CM module structure "with its degree-two hypothesis", and 7.2 transfers the CM bound "under the hypotheses of §4.4a". Downstream consumers (lines 3088–3090) names ModularIwasawaMainConjecturesPartII §§7.8–7.9 and 8.4–8.6 as what "supplies the CM instances"; that roadmap is a consumer, later in the merge order, and its §8.4 uses §§5.1 and 5.3 here. Yet 7.1 is stated "for admissible `(f,λ)` and every p", 7.9 proves blochKatoSelmer_finite for every pair admissible over K (which includes every CM form by definition) through 5.1 and 7.2, concludes "for every p, including CM curves and `p = 2`" (line 2903), 7.3 calls the CM case of finite generation "the case `m = p`" of 7.9, the Summary states the zeta morphism and the finiteness theorems for all admissible pairs and every elliptic curve, and the docstring of `ellipticCyclotomicFiniteGeneration` says "including CM curves". Kato's own proof confirms the dependence: 14.13 (p. 242) uses Theorem 12.5(3) and defers its CM case to §15, where 15.15–15.17 (p. 265) rest on Rubin's Theorem 15.2 and (15.12.2).

Two repairs are possible, and the choice is the author's. Either carry the assumptions: state in 5.1, 7.1, 7.2, 7.9 and the Summary that for CM forms the results hold under the degree-two vanishing of 4.4 and the two assumptions of 4.4a, say that the unconditional CM case is the theorem of ModularIwasawaMainConjecturesPartII, and say in the module docstring of `Suggested.lean` that the two theorems are proved here for curves without CM and completed for CM curves there. Or own the inputs: state Rubin's bound for the elliptic-unit system, the descent of Kato 15.13–15.14 and the comparison (15.12.2) as targets of this roadmap, so that the CM case is proved before Layer 5. In either case write the CM assumption of 4.4 as a hypothesis of the statement, not inside its proof route.

## C01 — The route of 4.2b omits the nonvanishing of a period, which Kato's proof takes from Ash–Stevens

The reciprocity law of 3a.4 and the values of 4.2 give `L`-value times `δ(f,j,ξ)^±`, which is nonzero on the component of sign ± only if some admitted pair `(j,ξ)` has `δ(f,j,ξ)^± ≠ 0`; a fixed slot and label of 2.1 can have a zero part. Kato's proof of Proposition 13.7 (p. 227, Kato2004 lines 4279–4293) chooses `(j,a)` by Theorem 13.6. Add that step and its provider (the spanning statement 5.1 already quotes, with ModularSymbolsPadicLFunctions §0.2) to the route and the *Needs:* line of 4.2b.

## C02 — Section 7.3a does not say that the pair is admissible

It opens "Let `f` be a newform … with stable lattice `T` as in §4.4" (line 2614) and rests on 7.2, which holds for admissible pairs only; Kato's Theorem 17.4 (p. 273) has no such condition because it relies on his 12.8.2, which 4.1 shows is not available at every λ. Write "let `(f,λ)` be admissible" in the statement.

## C03 — A Check of 4.4 points to a case the change removed from the section

The third Check (lines 1652–1653) says a form with CM by `ℚ(√−2)` at `p = 2` "falls under the contained case 15.14". The sentence of 4.4 that introduced that case went with the CM clause. Either say in the Check that 15.14 is the form the CM assumption takes when the CM field lies in `ℚ(ζ_(p^∞))`, or move the Check to where the CM inputs are stated.

## C04 — The second description of the moment map in 2.3 cites a supplier section that states the descent without Borel–Moore supports

2.3 says "apply the degree-one edge map from completed Borel–Moore homology with the diagonal coefficient action" and cites CompletedCohomologyPartII §§3.3, 6.3. Its §6.3 states the hyper-Tor descent for the chain model `𝒫(O)` and `H̃_j(O)`; the relative model `𝒫^BM` is defined in its §4.2 and §6.3 does not mention it. Since the trace construction is the definition and this is the comparison, it is enough to add §4.2 to the citation and say that the descent is applied to the relative model.

## C05 — Section 4.4a compares with "the canonical span", which is defined later and is not among its needs

Lines 1672–1674 ask to compare the span of a smoothed class "with the canonical span … and include the resulting index in the bound". The canonical span is `Z(f)` of 5.1, and 5.1 is not on the *Needs:* line of 4.4a (it is 7.2 that makes this comparison, through 5.2). For forms without CM the inequality for `Z_geom` follows from 4.3, 4.2a and 4.4 with no index: on a height-one localization `H¹` is free of rank one, so `length(Λ_𝔭/J_𝔭) = length(H¹_𝔭/Z_𝔭)`. Drop the sentence from 4.4a or mark it as the step 7.2 takes.

## C06 — The description's list of overlapping pull requests leaves one out

It names nine open pull requests whose citations are to be reconciled on the branch that lands second, but not "RiemannHypothesisForDirichletLFunctions: published theory to the general roadmaps" (#3027), which also conflicts with this head in this README. Add it to that list.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 0.0, uniqueness of the theta unit | c = 5 | Kato 1.3(1): divisor `c²(0) − E[c]` and `N_a` for a prime to c determine it; degree 25 − 25 = 0 | as stated; clause 0.1 uses now exists |
| 0.0, ranges | M = 1 | symbol for M, N ≥ 2 (Layer 1: no unit at (0,0)); class for M, N ≥ 1, M + N ≥ 5 via `Y(Mpⁿ,Npⁿ)`, n ≥ 1; Kato (8.1.1) same | consistent |
| 0.0, conductor factor | k = 2, r = 1 | `ℓ^(−r) = ℓ⁻¹`, `ℓ^(k−1−2r) = ℓ⁻¹`: `1 − A/ℓ + B/ℓ`; bad prime `1 − A/ℓ` | Check 4 true |
| 2.3, moment map | W trivial (k = 2), s = 1 | section v mod p is constant; trace of the class from any level is the class at `Y(N)`: independent of level | consistent |
| 2.3, second description | supplier text | CompletedCohomologyPartII §6.3: `𝒫(O)`, `H̃_j(O)` only; BM model in §4.2 | C04 |
| 3a.1, formula | h = 2, s = (k−j−1, j−1); k = 2, j = 1 | LER.2.2: `p^(−m(h+r))/r!` with r = k−2 gives `p^(−mk)/(k−2)!`, orders k−j and j; weight two `p^(−2m)·D·D` | equal; sign ε left open in both |
| 3a.1, Check 2 | constant unit | `dθ/(θω) = 0`, product 0 | true |
| 3a.3, Check 2 | k = 2, r = 1 | `p^(−r) = p⁻¹`, `p^(k−1−2r) = p⁻¹` | true |
| 4.2b | fixed (j, ξ) with `δ^+ = 0` | value on + component is `L·δ^+ = 0` for every χ; Kato 13.7 picks (j,a) by 13.6 | route incomplete: C01 |
| 4.3 → 4.4 → 4.4a order | needs lines | 4.2b: 0.0, 2.0–2.1, 3.3, 3a.4, 4.2; 4.3: 4.2b; 4.4: 4.3; 4.4a: 4.2a–4.4; 5.1: 4.4, 4.2b; 7.3a: 7.2 | acyclic |
| 4.4, non-CM torsion of `H²` | local term | `H²_Iw(ℚ_p,T)` dual to invariants of `T^∨(1)`, cofinitely generated over O: Λ-torsion; `H²(T)₀` bounded by `Λ/J`, `J ≠ 0` by 4.2b | holds |
| 4.4, CM clause | `H²` torsion | hypothesis "generic vanishing of `H²(T)[1/p]`" equals the conclusion "`H²(V)` torsion" | R01 |
| 4.4a, non-CM inequality | DVR `Λ_𝔭`, `H¹_𝔭` free rank one | `length(Λ_𝔭/J_𝔭) = length(H¹_𝔭/Z_𝔭)`; `0 → H²₀ → H² → H²_loc` gives the sum | holds, no extra index: C05 |
| 7.2, CM sentence | proof inputs | Kato 15.16–15.17: Rubin 15.2, (15.13.1)–(15.13.2), (15.16.1) | assumed, not proved here: R01 |
| 7.3a | Kato 17.4 | good ordinary; (1) torsion; (2) primes not containing p; (3) p ≠ 2, (12.5.2), good ω and γ, all height-one primes | same clauses; admissibility unstated: C02 |
| 7.9, CM case | `y² = x³ − x`, K = ℚ | proof uses 5.1 and 7.2; for CM these rest on the assumptions of 4.4, 4.4a; Kato 14.13 defers CM to §15 | unsupported as stated: R01 |
| `ellipticCyclotomicFiniteGeneration`, `ellipticCharacterPoints_finite` (unchanged) | m = 1; CM curve | m = 1: adjoined set {1}, Mordell–Weil; CM curve: instance of 7.9's CM case | elaborates; CM instances fall under R01 |

Earlier findings (previous review, at `1f9774c`):

| earlier remark | this head | status |
|---|---|---|
| R01 supplier loop through CompletedCohomologyAndLocalGlobalCompatibility and the EllipticCurveModularityPartII contract | 2.3: "*Needs:* … `CompletedCohomologyPartII` §§3.3, 6.3"; the two supplier subsections are gone, both roadmaps listed under Downstream consumers | repaired |
| R02 section 4.0 needed by what it uses | split into 4.2b, 4.4a, 7.3a with their own needs lines (order in the table above) | repaired |
| R03 CM clause rests on a consumer | "For the CM branch, assume generic vanishing …"; later sections still unconditional | partly: R01 |
| C01 two "there" | "conductor presentation of `EulerSystemsAndKolyvaginSystems` §2.4(a)"; "compatibility of the integral moment map with traces" | repaired |
| C02 uniqueness clause | "The divisor and invariance under every multiplication norm prime to `c` uniquely determine the unit" | repaired |
| C03 5.6 cites the labelled law | "pathClassCoefficient); §3a.3" | repaired |
| C04 symbol at M = 1 | "For `M,N ≥ 2`, `M + N ≥ 5`" for the symbol, "`M,N ≥ 1`" for the class | repaired |
| C05, C06 description | suppliers, retitled sections and the order against the overlapping pull requests are now stated; one pull request missing (C06 above) | repaired but for that line |
| N01, N02 | indices in the README's own form; the 1999 reference after the 2004 entry with its locators | repaired |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.0 | ModularCurvesPartII §§3.1–3.5, 5.17, 14.1–14.4a | yes, main | by heading and subject | new section; the cited heading has the subject used |
| 0.0 | AlgebraicModularFormsAndSerreWeights §6.2 | yes, main | by heading and subject | new section; the cited heading has the subject used |
| 0.0 | SelmerIwasawaCohomology §3.15 | yes, main | by heading and subject | new section; the cited heading has the subject used |
| 0.0 | SchemeKTheoryOperations §§2.2–2.4, 3.6 | yes, main | by heading and subject | new section; the cited heading has the subject used |
| 0.0 | K2SymbolsBrauer §§6.4, 6.7–6.9 | yes, main | by heading and subject | new section; the cited heading has the subject used |
| 0.1 | ModularCurves §§2A, 5B | yes, main (its table of former layer ids: 2.1, 5.2) | by heading and subject | citation unchanged from the merge base |
| 0.1 | ModularCurvesPartII §§3.14, 8.1–8.5 | yes, main | by heading and subject | citation unchanged from the merge base |
| 0.2 | ModularCurves §5B | yes, main (its table of former layer ids: 2.1, 5.2) | by heading and subject | citation unchanged from the merge base |
| 0.2 | ModularCurvesPartII §§5.12, 5.15 | yes, main | by heading and subject | citation unchanged from the merge base |
| 0.3 | ModularCurvesPartII §§3.14, 4.8, 5.8 | yes, main | by heading and subject | citation unchanged from the merge base |
| 0.4 | ModularCurvesPartII §§3.15, 4.5, 9.1 | yes, main | by heading and subject | citation unchanged from the merge base |
| 1.1 | EtaleCohomologyFoundations §0.8 | yes, main | by heading and subject | citation unchanged from the merge base |
| 1.1 | SchemeKTheoryOperations §§2.2–2.4 | yes, main | by heading and subject | citation unchanged from the merge base |
| 1.1 | K2SymbolsBrauer §6.9 | yes, main | by heading and subject | citation unchanged from the merge base |
| 1.1 | ModularCurvesPartII §§3.15, 5.15–5.16, 9.12 | yes, main | by heading and subject | citation unchanged from the merge base |
| 1.1 | Polylogarithms §5.13 | yes, main | by heading and subject | citation unchanged from the merge base |
| 1.2 | ModularCurvesPartII §§9.1–9.2, 9.12 | yes, main | by heading and subject | citation unchanged from the merge base |
| 1.2 | EtaleCohomologyFoundations §0.8 | yes, main | by heading and subject | citation unchanged from the merge base |
| 1.2 | Polylogarithms §5.13 | yes, main | by heading and subject | citation unchanged from the merge base |
| 2.0 | ModularCurvesPartII §§3.15, 5.12, 5.15–5.16, 8.1–8.5, 9.12, 14.1 | yes, main | by heading and subject | citation unchanged from the merge base |
| 2.0 | EtaleCohomologyFoundations §0.8 | yes, main | by heading and subject | citation unchanged from the merge base |
| 2.0 | ArithmeticGaloisDuality §D7.3 | yes, main | by heading and subject | citation unchanged from the merge base |
| 2.0 | AutomorphicGaloisRepresentations §§1.5–1.6 | yes, main | by heading and subject | citation unchanged from the merge base |
| 2.1 | EulerSystemsAndKolyvaginSystems §§2.1–2.2, 2.4 | yes, main | by heading and subject | citation unchanged from the merge base |
| 2.1 | AutomorphicGaloisRepresentations §§1.5–1.6 | yes, main | by heading and subject | citation unchanged from the merge base |
| 2.1 | SelmerIwasawaCohomology §3.5 | yes, main | by heading and subject | citation unchanged from the merge base |
| 2.2 | ModularCurvesPartII §§9.1–9.2, 14.1, 14.8 | yes, main | by heading and subject | citation unchanged from the merge base |
| 2.2 | AutomorphicGaloisRepresentations §§1.2, 1.5 | yes, main | by heading and subject | citation unchanged from the merge base |
| 2.3 | CompletedCohomologyPartII §§3.3, 6.3 | yes, main | partly | §6.3 states the descent for `H̃_j(O)`; the Borel–Moore model is its §4.2: C04 |
| 2.3 | ModularCurvesPartII §§9.1–9.2, 14.1, 14.4–14.4a, 14.11 | yes, main | yes | integral comparison §14.4, finite pair §14.4a, pairing §14.11 read |
| 2.3 | SelmerIwasawaCohomology §§3.1, 3.5 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.1 | ModularCurvesPartII §§6.1, 14.1–14.4 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.1 | AutomorphicGaloisRepresentations §§1.5, 4.5 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.1 | PadicHodgeRegulators §1.4 | yes, main | yes | §1.4 Kato's dual exponential |
| 3.2 | ModularCurvesPartII §§3.14, 6.1 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.2 | ModularForms Layer 0 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.3 | ModularForms §§8.0, 10D | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.3 | ModularCurvesPartII §9.2 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.3 | ModularCurves §5.1a | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.3 | ModularForms Layers 7 and 9 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.3 | ModularSymbolsPadicLFunctions §§0.7, 1.1 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.3 | AutomorphicGaloisRepresentations §§1.2, 1.5 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.4 | ModularCurvesPartII §§6.1, 9.1–9.2, 14.1, 14.12 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.4 | ModularForms Layer 7 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3.4 | Polylogarithms §5.13 | yes, main | by heading and subject | citation unchanged from the merge base |
| 3a.1 | LocalExplicitReciprocity §§LER.1.1–LER.1.2, LER.2.1–LER.2.2 | yes, this pull request | yes | at h = 2: `p^(−mk)/(k−2)!`, sign left as ε on both sides |
| 3a.1 | AlgebraicModularFormsAndSerreWeights §§1.6–1.7 | yes, main | by heading and subject | new section; the cited heading has the subject used |
| 3a.1 | PadicHodgeRegulators §1.4 | yes, main | by heading and subject | new section; the cited heading has the subject used |
| 3a.2 | AlgebraicModularFormsAndSerreWeights §6.1 | yes, main | by heading and subject | new section; the cited heading has the subject used |
| 3a.2 | ModularCurvesPartII §§6.1, 14.1–14.4 | yes, main | by heading and subject | new section; the cited heading has the subject used |
| 3a.3 | ModularCurvesPartII §§6.1–6.2, 9.1–9.2 | yes, main | by heading and subject | new section; the cited heading has the subject used |
| 4.1 | AutomorphicGaloisRepresentations §§1.5–1.6, 4.8, 7.5 | yes, main | yes | §1.5 rank-two newform realisation, §1.6 integral structures, §4.8 characteristic-zero irreducibility, §7.5 Ribet–Momose large image |
| 4.1 | ModularForms Layer 9 | yes, main | yes | Layer 9 newform invariants and twists; §9.2 character twists and inner twists, with the conjugate newform |
| 4.2 | ModularForms Layers 7 and 9 | yes, main | by heading and subject | citation unchanged from the merge base |
| 4.2 | AutomorphicGaloisRepresentations §7.2 | yes, main | by heading and subject | citation unchanged from the merge base |
| 4.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3, “Rankin–Selberg nonvanishing on the boundary” | yes, main | by heading and subject | citation unchanged from the merge base |
| 4.2 | GL2AutomorphicRepresentationsAndTransfer §R16.5.3 | yes, main | by heading and subject | citation unchanged from the merge base |
| 4.2a | ArithmeticGaloisDuality §§R02.1.2, R02.4.2–R02.4.3 | yes, main | yes | §R02.1.2 continuous cochains into inverse limits, §R02.4.2 local terms, §R02.4.3 Poitou–Tate nine-term sequence |
| 4.2a | EulerSystemsAndKolyvaginSystems §§8.3, 8.16 | yes, main | yes | §8.3 the module `X∞` of restricted Selmer groups, §8.16 Iwasawa Poitou–Tate sequence |
| 4.2a | SelmerIwasawaCohomology §§3.1, 3.5, 3.15 | yes, main | yes | §3.1 Iwasawa cohomology, §3.5 universal norms unramified away from p, §3.15 étale cohomology of `Spec 𝒪_{F,S}` and `j_*` |
| 4.3 | EulerSystemsAndKolyvaginSystems §§2.5, 8.2, 8.6, 8.7, 8.37–8.38 | yes, main | yes | hypotheses §§8.2, 8.6; index §8.7; divisibilities §§8.37–8.38 |
| 4.3 | SelmerIwasawaCohomology §3.2 | yes, main | by heading and subject | citation unchanged from the merge base |
| 4.4 | SelmerIwasawaCohomology §§3.0–3.1, 3.13 | yes, main | yes | §3.1 Iwasawa cohomology, §3.13 ranks |
| 4.4 | ArithmeticGaloisDuality §§R02.4.3–R02.4.4 | yes, main | by heading and subject | citation unchanged from the merge base |
| 4.4 | PadicMeasuresIwasawaAlgebras §§4.2–4.3 | yes, main | by heading and subject | citation unchanged from the merge base |
| 5.1 | ModularSymbolsPadicLFunctions §§0.2, 0.7 | yes, main | by heading and subject | citation unchanged from the merge base |
| 5.1 | SelmerIwasawaCohomology §3.1 | yes, main | by heading and subject | citation unchanged from the merge base |
| 5.1 | PadicMeasuresIwasawaAlgebras §4.6 | yes, main | by heading and subject | citation unchanged from the merge base |
| 5.2 | PadicMeasuresIwasawaAlgebras §4.6 | yes, main | by heading and subject | citation unchanged from the merge base |
| 5.3 | ModularSymbolsPadicLFunctions §1.1 | yes, main | by heading and subject | citation unchanged from the merge base |
| 5.3 | SelmerIwasawaCohomology §3.7 | yes, main | by heading and subject | citation unchanged from the merge base |
| 5.6 | ModularSymbolsPadicLFunctions §0.8 | yes, main | by heading and subject | citation unchanged from the merge base |
| 5.6 | SelmerIwasawaCohomology §3.7 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.1 | ModularSymbolsPadicLFunctions §0.2 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.2 | EulerSystemsAndKolyvaginSystems §§8.37–8.38 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.2 | PadicMeasuresIwasawaAlgebras §4.6 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.3a | SelmerIwasawaCohomology §2.8 | yes, main | yes | §2.8 Greenberg local condition |
| 7.3a | ModularSymbolsPadicLFunctions §§1.1, 2.5 | yes, main | yes | period lines §1.1, small-slope p-adic L-function §2.5 |
| 7.4 | EllipticCurveModularity R29 .6 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.4 | PadicHodgeRegulators §§8.22, 9.36 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.4 | EllipticCurves Layers 4.5b and 7 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.4 | ModularSymbolsPadicLFunctions §2.5 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.4 | EulerSystemsAndKolyvaginSystems §§8.16, 8.39 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.4 | SelmerIwasawaCohomology §4.26 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.4 | PadicMeasuresIwasawaAlgebras §4.6 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.9 | SelmerIwasawaCohomology §§2.12a, 2.19–2.20, 4.9, 4.26 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.9 | AutomorphicGaloisRepresentations §6.1 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.9 | ModularCurvesPartII §16.2 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.9 | EllipticCurveModularity R29.4–R29.6 for the elliptic specializations | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.9 | HeightsRationalPointsAndObstructions §1.7 | yes, main | by heading and subject | citation unchanged from the merge base |
| 7.9 | ModularForms Layers 7 and 9 | yes, main | by heading and subject | citation unchanged from the merge base |

"By heading and subject" means the cited id was found as a heading of that roadmap on `main` and its title is the subject the item names, without a fresh reading of its hypotheses; "yes" rows were read. Sections 4.2b and 4.4a cite no other roadmap.

- Source locators checked against the text: Kato2004 1.3(1) (line 214), (8.1.1)–(8.1.2) (lines 2474–2479), Proposition 13.7 and its proof (4277–4296), 13.8 (4297–4299), 14.13 (4850–4853), §15 opening and 15.14–15.17 (5161–5164, 5731–5772), Theorem 17.4 and 17.5 (6071–6102): 9 places.
- Seeded sample: 0.2, 0.3, 0.4, 1.1, 2.2 (pointer to §0.0 only, resolves), 2.3, 4.2b, 4.3, 4.4a, 7.2 and 7.9 fall in changed or affected text and were checked; 4.5, 5.5, 6.4 and 7.5 are untouched and unaffected.
- Roadmap sections opened and read: CompletedCohomologyPartII §§3.3, 6.1–6.3; ModularCurvesPartII §§14.4, 14.11; LocalExplicitReciprocity §§LER.2.1–LER.2.2 and References; ModularIwasawaMainConjecturesPartII §§7.8–7.9, 8.4, 8.6 (changed lines); CompletedCohomologyAndLocalGlobalCompatibility §2.6 (new paragraph); PadicFamilies §§4.0.1–4.0.3. 86 citations of the changed sections resolved by heading on `main` (LocalExplicitReciprocity in this pull request).
- Record: every layer and section id of the merge-base README is kept with its subject; Layer 0 and 3.1 are retitled and widened; added 0.0, Layer 3a, 4.2b, 4.4a, 7.3a; the three removed headings are supplier subsections. No file outside the pull request's eight roadmap folders changes.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 142 edges, 0 problem(s)`. The merge order still lists PadicFamilies and CompletedCohomologyAndLocalGlobalCompatibility before this roadmap although at this head they consume it; that is for their own reviews and the order's maintainer.
- Elaboration of `Suggested.lean` (unchanged by the diff): only `declaration uses sorry`, at lines 50 and 75. The one-tactic probe was not rerun, the file being unchanged since the head the previous review probed.
- Overlap check: read ModularIwasawaMainConjecturesPartII, ModularIwasawaMainConjectures, PadicFamilies, BeilinsonFlach; finite-level classes, reciprocity and geometric bounds: owner KatoEulerSystems (PadicFamilies §§4.0.1–4.0.3 point here); CM degree-two vanishing, elliptic-unit bound and comparison (Kato 15.13–15.17): owner ModularIwasawaMainConjecturesPartII §§7.8–7.9, 8.4, assumed here (R01); integral moment map: defined here in 2.3, compared in CompletedCohomologyAndLocalGlobalCompatibility §2.6.

Downstream use: PadicFamilies §§4.0.1–4.0.3, 4 clauses: units, symbols, Chern moments and norm relations → 0.0; two-index and labelled reciprocity → 3a.3, 3a.4; non-torsion and geometric cohomological bound → 4.2b, 4.4, 4.4a (CM clauses assumed: R01); ordinary Selmer bound → 7.3a (admissibility unstated: C02).

Source independence: 6 passages compared with 1 source (changed passages only: 0.0 against Kato 1.3; 4.2b against 13.7; 4.4 against 13.8; 4.4a against 12.5 and 15.17; 7.3a against 17.4–17.5; 7.2's CM sentence against 15.16), none shared beyond formulas and standard terms; largest share Kato2004, about 130 of the README's source locators; contents compared for the added Layer 3a: its order (local computation, comparison of dual exponentials, two-index law, labelled law) is the order of proof, where Kato states 9.5–9.7 before proving them in §§10–11: independent. Kato 1999 could not be read.

Research link: Layer 3a is Kato's explicit reciprocity law (Kato 2004, Theorems 9.5–9.7), deduced from his generalized law (Kato 1999, Theorem 4.3.1); it feeds the zeta morphism and bounds of Kato 2004 §§12–17, Nakamura (2023) and Burungale–Tian (2025). Rests on the README and Kato2004 §§9–17.

## Not verifiable

- Kato 1999, Theorem 4.3.1 and §4.2.6 (cited in 3a.1 and the References): no open copy; the formula was compared only with LocalExplicitReciprocity §LER.2.2 and Kato 2004, Proposition 10.12.

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/KatoEulerSystems/README.md`, References, and `TauCetiRoadmap/LocalExplicitReciprocity/README.md`, References: Kato 1999 is cited by "the paginated manuscript of the article"; I found no open copy and could not tell which copy the locators were read from.
