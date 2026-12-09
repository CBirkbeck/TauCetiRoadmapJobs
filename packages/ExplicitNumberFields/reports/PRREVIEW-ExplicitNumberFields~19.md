# Review of ExplicitNumberFields (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `7d85c93`. The change replaces the declared gap for the norm functoriality of the Artin map under a change of base field by a citation of ClassFieldTheory §11.2, in the `*Needs:*` line of 0.4, the Dependencies of Layer 0 and the ClassFieldTheory supplier contract; the folder is the same as at the head the previous review read. I opened §11.2 at this head, compared its statement with the contract, recomputed its Checks, and tested the divisibility route of 0.4 that uses it on `ℚ(√−5)` and on `ℚ(i, √15)`. There is no finding. The previous review's remark on the description is repaired; one small correction about untouched text remains and does not block. Nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: 65 source locators in `TauCetiRoadmap/ExplicitNumberFields/README.md` are line numbers of a text extraction

A reader holding the published or arXiv paper cannot follow a locator such as "`kerrmcgowntrudgian2020` lines 41–43" (the *PaszkiewiczTable* hypothesis, line 229) or "the polynomial of `lee2021zerofree` lines 110–135" (lines 176 and 1686): the numbers are positions in a private extraction of the text. Many of the 65 also give the theorem or lemma number, which suffices on its own; those that give lines only need the theorem, equation, section or printed page instead. This lies outside the change and belongs in a separate pull request.

## Verified sound

Previous review's remarks at this head:

- Its C01 (the description said "the additions sit at the ends of layers, away from existing text" and named no order against #3027): repaired. That sentence is gone, and the description now says that the changes "conflict textually with several of them; whichever merges second is rebased on the other". #3027 still rewrites the Layer 0 Dependencies paragraph (adding Completed/NumberFieldArithmetic §§4.2 and 6.4 for its 0.7) and still carries `gap:artin-norm-compatibility` in three places; the stated order covers it.
- Its C02 (extraction line numbers as locators): not repaired, in untouched text the change does not affect; kept as C01 above.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract "§11.2" against ClassFieldTheory §11.2 at this head | `H/F` finite abelian, `K/F` finite, `𝔞` away from ramified primes | contract: "prime to the conductor"; §11.2: `idealsAway S_K`, `S` ⊇ primes ramified in `H`; finite primes of the conductor = ramified primes | same statement | none |
| §11.2 Check, `H = ℚ(ζ₅)`, `K = ℚ(√5)`, `𝔓 = 2𝓞_K` | 2 has order 4 mod 5, so `f = 2`, `N𝔓 = (4)`; wrong variant `𝔓 ∩ ℤ = (2)` | `Gal(H/K) = {1, 4} ⊂ (ℤ/5)ˣ`; `σ₄ = ζ ↦ ζ⁻¹` lies in it; `σ₂` does not (2 non-square mod 5) | true; separates norm from contraction | none |
| §11.2 Check, `H = ℚ(i)`, `K = ℚ(∛2)`, `3𝓞_K = 𝔓³` | `(x+1)³ = x³+3x²+3x+1 ≡ x³ − 2 mod 3`; `N𝔓 = (3)` | `3 ≡ 3 mod 4`: Artin symbol is conjugation; `x²+1` has no root in `𝔽₃` (0,1,2 ↦ 1,2,2), so `𝔓` inert in `K(i)` | true | none |
| §11.2, `K = F` | `HK = H`, `S_K = S` | norm is the identity; both sides `artinHomAway S (H/F) 𝔞` | trivially true | none |
| §11.2 route on a prime `𝔓 | 𝔭`, residue degree `f` | Frobenius of `𝔓` acts by `x ↦ x^(q^f)`; `N𝔓 = 𝔭^f` | restriction to `H`: `y ↦ y^(q^f)` = `f`-th power of Frobenius of `𝔭`; right side `Frob_𝔭^f` | agree | none |
| 0.4 `classNumber_maximalRealSubfield_dvd` through §11.2, `K = ℚ(i, √15)`, `K⁺ = ℚ(√15)` | `h(K⁺) = 2`, `H = ℚ(√3, √5)`, `d_H = 12·5·60 = 60²` (unramified over `K⁺`, totally real) | `K ∩ H = K⁺`; `h_K = Q·h(60)·h(−15)·h(−4)/2 = Q·2·2·1/2 = 2Q` | `2 ∣ h_K` | none |
| 0.4 route, `K = ℚ(√−5)`, `K⁺ = ℚ` | `h(ℚ) = 1`, `S = ∅` | restriction onto the trivial group; `relativeClassNumber = 2/1 = 2` | true | none |
| Description: gaps that stay declared in this README | gap tokens in the README at this head | `gap:bach-grh-smoothed-sum` (3 places), `gap:explicit-mertens-second` (5 places), no other token; `gap:artin-norm-compatibility` occurs nowhere in the folder | description accurate | none |

- Changed text: three passages (0.4 `*Needs:*`, line 484; Layer 0 Dependencies, line 740; the ClassFieldTheory contract, lines 3301–3304). None cites a source locator; no other passage of the README mentions the former gap.
- Record: README at the merge base against this head: 78 heading lines on each side, none removed or renamed, no section tag touched; `Suggested.lean` is identical to the merge base (0 declarations added, removed or restated).
- Seeded sample: none of the fifteen targets lies in changed or affected text (0.4's statement is unchanged; only its supplier citation changed), so none was re-read against its source.
- Library declarations opened at the pin: `artinHomAway_apply_prime`, `artinHomAway_restrict` and the other `artinHomAway` theorems of `TauCeti/NumberTheory/NumberField/Ideal/ArtinMap.lean`. `artinHomAway_restrict` is functoriality in the top field over a fixed base; no declaration named `artinHomAway_compositum_restrict` and no change of base field with the norm exists at the pin (the hits for "norm functoriality" in Tau Ceti are local and archimedean Artin maps).
- Cross-roadmap citations resolved: ClassFieldTheory §11.2 (heading at line 1451 of `TauCetiRoadmap/ClassFieldTheory/README.md` at this head, which names ExplicitNumberFields as its consumer at line 2041). ClassFieldTheory is on `main` and consumes nothing from ExplicitNumberFields.
- Dependency check: `depcheck: 48 roadmaps, 184 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ExplicitNumberFields/Suggested.lean` with `lake env lean`: 16 `sorry` warnings and nothing else. The automatic checks all passed. The file is unchanged, so the one-tactic probe and the `#check` comparison were not repeated; the headline theorems are untouched by the diff. No file outside `TauCetiRoadmap/` is changed by the pull request.
- Leads set aside: `Complex.hasSum_digamma_of_re_pos` and `Complex.digamma_eq_tsum` (README lines 789, 3583) are declarations of the cited PrimeNumberTheoremAnd file and are labelled so; they are not claims about the pins.

Overlap check: read ConsequencesOfTheRiemannHypothesisForDirichletLFunctions and AnalyticNumberTheoryPartI (#3027), GeneralizedRiemannHypothesisFromWindowBounds, ExplicitZetaBounds and ExplicitMultiplicativeFunctions (main); nothing shared: the change of base field for the ideal-theoretic Artin map is stated only by ClassFieldTheory §11.2, its owner.

Source independence: changed passages only: 3 passages compared, with no source, since none of them cites one; the contract paragraph keeps the merge base's own wording of the former gap contract. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap makes explicit the analytic theory of number fields: ideal counts (Debaene 2019; Gun–Ramaré–Sivaraman 2023), zero-free regions (Kadiri 2012; Das–Gaba–Lee–Savalia–Wong 2025), residue and class-number bounds (Louboutin 2000–2017; Garcia–Lee 2022) and least prime ideals in Chebotarev (Kadiri–Ng–Wong 2019). Rests on the README's summary and references.

## Not verifiable

- ClassFieldTheory §11.2 cites no source; its statement was checked by the computations above, not against a text.
- `washington1997` Theorem 4.10, the locator of 0.4's divisibility: settled as uncertified in the manifest and not re-read; 0.4's statement is unchanged.

## Source issues

- none

## For the human reviewers

- none
