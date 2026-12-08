# Review of ExplicitNumberFields (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `7d85c93`. The change replaces the declared gap for the norm functoriality of the Artin map under a change of base field with a citation of ClassFieldTheory §11.2, in the `*Needs:*` line of 0.4, the Dependencies of Layer 0 and the ClassFieldTheory supplier contract. I opened §11.2 at this head, compared its statement with the contract, recomputed its two Checks, and tested the divisibility route of 0.4 that uses it on ℚ(√−5) and on ℚ(i, √10). The pinned Tau Ceti does not already have the statement, and no other roadmap owns it. There is no finding. Two small corrections do not block: the description does not mention that the open revision #3027 rewrites the same Layer 0 Dependencies line, and the untouched README cites sources by extraction line numbers in 63 places. Nothing is left for a human to decide beyond the final approval.

## C01 — The description does not say that this change and #3027 conflict in this README, or which is rebased

The description says that "the additions sit at the ends of layers, away from existing text". For ExplicitNumberFields that is not the case. The change rewrites the Dependencies paragraph of Layer 0 (line 740 at the merge base). The open revision #3027 rewrites the same line to add Completed/NumberFieldArithmetic §§4.2 and 6.4 for its new 0.7. That head also keeps `gap:artin-norm-compatibility` in 0.4 and in the Layer 0 Dependencies, together with the paragraph "What ClassFieldTheory must provide (gap:artin-norm-compatibility)" in the supplier contracts. This change replaces all three. So the two heads conflict here, and if the second merge is resolved carelessly, either the 0.7 citation is lost or the gap comes back.

Suggested sentence for the description: "ExplicitNumberFields: #3027 also edits the Dependencies paragraph of Layer 0. Whichever merges second is rebased on the other, keeping Completed/NumberFieldArithmetic §§4.2 and 6.4 (0.7) and ClassFieldTheory §11.2, and dropping `gap:artin-norm-compatibility` with its contract."

## C02 — Untouched text: 63 source locators in `TauCetiRoadmap/ExplicitNumberFields/README.md` are line numbers of a text extraction

A reader with the published or arXiv paper cannot follow a locator such as "`kerrmcgowntrudgian2020` lines 41–43" (the *PaszkiewiczTable* hypothesis, line 229) or "the polynomial of `lee2021zerofree` lines 110–135" (line 176). These numbers are positions in a private extraction of the text. Many of the 63 also give the theorem or lemma number (for example Lemma 3 at the opening of Layer 7), and that number is enough. Those that give only lines need the theorem, equation, section or printed page instead. This lies outside the change and belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract "§11.2" against ClassFieldTheory §11.2 at this head | hypotheses: `H/F` finite abelian, `K/F` finite, `𝔞` prime to the ramified primes | contract: "prime to the conductor"; §11.2: `idealsAway S_K`, `S` ⊇ ramified primes; finite primes dividing `f(H/F)` = ramified primes | same statement | none |
| §11.2 on `F = ℚ`, `H = ℚ(i)`, `K = ℚ(√−5)`, `HK` = Hilbert class field of `K` | `𝔭₃`, `𝔭₇`, `𝔭₂₉ = (3+2√−5)` | Artin symbol on `ℚ(i)` of the norms 3, 7, 29: nontrivial, nontrivial, trivial; `x²+5y² = 3, 7` unsolvable, `29 = 3² + 5·2²` | non-principal ⇔ nontrivial, as `h_K = 2` requires | none |
| §11.2 Check 1: `H = ℚ(ζ₅)`, `K = ℚ(√5)`, `𝔓 = 2𝓞_K` | `f = 2`, `N𝔓 = (4)`; wrong variant `𝔓 ∩ ℤ = (2)` | `σ₄: ζ ↦ ζ⁴` is complex conjugation and lies in `Gal(H/K) = {1, σ₄}`; `σ₂ ∉ Gal(H/K)` (2 is not a square mod 5) | true; tells norm from contraction | none |
| §11.2 Check 2: `H = ℚ(i)`, `K = ℚ(∛2)`, `3𝓞_K = 𝔓³` | `(x+1)³ ≡ x³ − 2 mod 3`; `N𝔓 = (3)` | `3 ≡ 3 mod 4` gives conjugation; `x²+1` irreducible over `𝔽₃`, so `𝔓` is inert in `K(i)` | true; `K/F` non-Galois and ramified | none |
| §11.2, degenerate case `K = F` | `HK = H`, `S_K = S` | norm = identity; both sides `artinHomAway S (H/F) 𝔞` | trivially true | none |
| 0.4 `classNumber_maximalRealSubfield_dvd` through §11.2: `K = ℚ(i, √10)`, `K⁺ = ℚ(√10)` | `h(K⁺) = 2`, `H = ℚ(√2, √5)`, `d_H = 1600 = 40²` (unramified, totally real) | `K ∩ H = K⁺`, so `Gal(HK/K) ≅ Gal(H/K⁺)` of order 2; 0.4's formula: `h⁻ = Q·4·√160·(π/4)(0.9934)/(2π)² = Q·1.000`, `h_K = 2Q` | `2 ∣ h_K`, consistent | none |
| 0.4 route, `K = ℚ(√−5)`, `K⁺ = ℚ` | `h(ℚ) = 1` | restriction onto the trivial group; `relativeClassNumber = 2/1 = 2` | true | none |
| Description: the gaps that stay declared (`gap:explicit-mertens-second`, `gap:bach-grh-smoothed-sum`) | ExplicitPrimeCounting §4.10, §6.8 at this head against the README's contracts and 6.4's route | §4.10 adds `ButheVerified`, `Schoenfeld1976Range`, *SchoenfeldMertensRange*; §6.8's principal clause adds *EulerGammaEnclosure*; 6.4 uses both clauses | description accurate | none |
| §4.10's constant, as cited by the stated gap | `∫ₓ^∞ t^{−3/2} log t dt` | `= (2 log x + 4)/√x`; plus `log x` from the first term gives `3 log x + 4` | agrees with the gap's bound | none |

- Changed text: three passages (0.4 `*Needs:*`, line 484; Layer 0 Dependencies, line 740; the ClassFieldTheory contract, lines 3301–3304). None cites a source locator. No other passage mentions the gap.
- Record: the README at the merge base against this head: 79 headings and numbered items on each side, none removed or renamed, no section tag touched. `Suggested.lean` is unchanged.
- Seeded sample: none of the fifteen targets lies in changed or affected text (0.4's statement is unchanged; only its supplier citation changed), so none was re-read.
- Library declarations opened at the pin: `TauCeti.NumberFieldArithmetic.artinHomAway`, `artinHomAway_apply_prime` and `artinHomAway_restrict` (`TauCeti/NumberTheory/NumberField/Ideal/ArtinMap.lean`); `idealsAway` (`TauCeti/RingTheory/DedekindDomain/Ideal/Away.lean`); Mathlib `Ideal.relNorm` (`Mathlib/RingTheory/Ideal/Norm/RelNorm.lean`). `artinHomAway_restrict` is functoriality in the top field over a fixed base. Neither library has the change of base field with the norm.
- Cross-roadmap citations resolved: ClassFieldTheory §11.2 (heading at line 1451 of this head; it names ExplicitNumberFields as a consumer); ExplicitPrimeCounting §4.10 and §6.8 at this head. ClassFieldTheory is on `main` and consumes nothing from ExplicitNumberFields.
- Dependency check: `depcheck: 48 roadmaps, 184 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ExplicitNumberFields/Suggested.lean` with `lake env lean`: 16 `sorry` warnings and nothing else. The automatic checks all passed. The file is unchanged, so no one-tactic probe or `#check` comparison was repeated. The headline theorems are unchanged by the diff.
- Leads set aside: `Complex.hasSum_digamma_of_re_pos` and `Complex.digamma_eq_tsum` (README lines 789, 3583) are declarations of the cited PrimeNumberTheoremAnd file, and the README labels them as such. They are not claims about the pins.

Overlap check: read ConsequencesOfTheRiemannHypothesisForDirichletLFunctions and AnalyticNumberTheoryPartI (#3027), GeneralizedRiemannHypothesisFromWindowBounds (this head and #4770), ExplicitZetaBounds and ExplicitMultiplicativeFunctions (main). None states the change of base field for the Artin map; its owner is ClassFieldTheory §11.2. A search of every roadmap on `main` found the phrase "norm functoriality" only in ModpRepresentationsOfGL2OverLocalFields, where it refers to local Artin maps, a different object.

Source independence: changed passages only: 3 passages compared, with no source, since none of them cites one. The contract paragraph keeps the merge base's own wording of the former gap contract. No layer was added, removed or reordered, so the arrangement was not compared. The largest share of locators in the whole README is `dglsw2025` (18 mentions by key).

Research link: The roadmap makes explicit the analytic theory of number fields: ideal counts (Debaene 2019, Gun–Ramaré–Sivaraman 2023), zero-free regions (Kadiri 2012, Das–Gaba–Lee–Savalia–Wong 2025), class-number and residue bounds (Louboutin 2000–2017, Garcia–Lee 2022) and least prime ideals in Chebotarev (Kadiri–Ng–Wong 2019). This line rests on the README's summary and references.

## Not verifiable

- ClassFieldTheory §11.2 cites no source. Its route was checked by the computation above, not against a text.
- `washington1997` Theorem 4.10, the locator of 0.4's divisibility: the manifest settles it as uncertified, and it was not re-read. 0.4's statement is unchanged.

## Source issues

- none

## For the human reviewers

- none
