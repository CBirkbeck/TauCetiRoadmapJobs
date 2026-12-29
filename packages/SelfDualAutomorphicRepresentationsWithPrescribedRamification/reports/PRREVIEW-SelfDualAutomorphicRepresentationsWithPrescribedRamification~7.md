# Review of SelfDualAutomorphicRepresentationsWithPrescribedRamification (pull request #10194 at f2bc3f3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 43 changed lines since `c610872`. Accepted: the three changed passages (the `*Needs:*` line of §2.1, the choice of the auxiliary prime and fields in §6.3, the proof sentence and citation of §7.2(iii)), the two contract entries and the trimmed reference list were each checked against the suppliers on main, the pinned Mathlib and the two sources at their locators, and the new arithmetic of §6.3 was recomputed; nothing in them is false or unsupplied. The previous review's two small corrections and its format note are repaired. There is no finding, no small correction and no format note, and nothing is left for a human beyond the final approval.

## Previous findings

The previous review (of pull request #9839 at `89ebcd2`) had no finding. Its three non-blocking remarks, at this head:

- C01 (§7.2 cited `CharacterTheory Layer 1` for joint faithfulness of the irreducible representations; the ArithmeticLocallySymmetricSpaces contract described §ALS.F.6 as `(𝔤, K)`-cohomology): repaired. §7.2 now reads "CharacterTheory §2.1; Mathlib `IsGalois`, …", the proof sentence derives the fact from "the Wedderburn isomorphism `ℂ[G] ≃ ∏ᵢ Matₙᵢ(ℂ)`", and the contracts read "CharacterTheory §2.1: the Wedderburn decomposition of `ℂ[G]`" and "§ALS.F.5: relative Lie algebra cohomology `H^*(𝔤, K; W)`", "§ALS.F.7: the algebraic representations `V_λ` and cohomological representations at infinity". §2.1's `*Needs:*` line follows ("§§ALS.F.5, ALS.F.7").
- C02 (§6.3 obtained the prime "by Chebotarev", unsupplied): repaired. The sentence is replaced by an argument written out in the section ("`g` has a root modulo infinitely many primes: …", then Dedekind–Kummer), and the `*Needs:*` line names the two Mathlib declarations that give residue degree and ramification index one.
- N01 (locators in the References that the text never uses): repaired. [BLS] Prop. 8.4, [A2] p. 508, [La1] §2.7, §3.8, Lemma 3.1.4, [Clo1] Thm. 1 and [K1] §2 are gone from the References; none of them occurs in the text, and every locator the text does use ([La1, Lemma 3.1.1], [La1, Cor. 3.1.5], [La1, App. A], [La1, §A.1], [La1, Thm. A.1.1], [BLS, Prop. 8.2(2)], [K1, Thm. 2.2], [K1, p. 636], [Clo1, Prop. 6]) is still covered.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ArithmeticLocallySymmetricSpaces §ALS.F.5 | yes | yes | relative complex `C^q(𝔤, K; W) = Hom_K(∧^q(𝔤/𝔨), W)` and `H^q(𝔤, K; W)`; on main |
| 2.1 | ArithmeticLocallySymmetricSpaces §ALS.F.7 | yes | yes | algebraic weights `V_λ`, cohomological `(𝔤, K_∞)`-modules, Wigner's lemma; its own needs are ALS.F.5 and ALS.F.6 |
| 2.1 | AutomorphicLFunctionsAndLocalFactors §§AL.R.1–AL.R.2 | yes | yes | unchanged citation; headings "Archimedean Whittaker comparisons", "Archimedean `GLₙ` parameters" on main |
| 2.1 | AutomorphicSpectralTheory §§0.48–0.49 | yes | yes | unchanged citation; "Real reductive representation foundations", "Smooth Fréchet globalizations" on main |
| 7.2 | CharacterTheory §2.1 | yes | yes | `k[G] ≃ₐ[k] ∏ᵢ Matₙᵢ(k)` for `k` algebraically closed with `|G|` invertible; covers `k = ℂ`; the roadmap is nested under RepresentationTheory on main |
| 7.2 | ClassFieldTheory §9.1 | yes | yes | unchanged citation; the local Weil group interface, on main |
| 6.3 | (no other roadmap; Mathlib only) | — | — | `NumberField.Ideal.inertiaDeg_span_sub_intCast` and `NumberField.Ideal.ramificationIdx_primesOverSpanEquivMonicFactorsMod_symm_apply`, both in `Mathlib/NumberTheory/NumberField/Ideal/KummerDedekind.lean` at the pin, hypothesis `¬ p ∣ exponent θ` |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 6.3, a monic irreducible `g` has a root modulo infinitely many primes (the `g(aPt) = a·h(t)` argument) | `g = x³ − 3x − 1`, `a = −1`, list `{17, 19}`, `P = 323`, `t = 1, 2`; empty list | `h(1) = 33697299 ≡ 1`, `h(2) = 269584199 ≡ 1` mod `323`; `h` has degree 3, leading coefficient `a²P³ ≠ 0`; empty list: `P = 1`, any prime factor of `h(t)` serves | true; `a ≠ 0` since `g` is irreducible of degree 3 | none |
| 6.3, `ℓ ∤ disc(g)` with a root gives a place with `e = f = 1` | `g = x³ − 3x − 1` (disc `81`), `ℓ = 17, 19, 5` | roots mod 17: `3, 4, 10`; mod 19: `10, 12, 16`; mod 5: none; `disc(g) = [𝒪 : ℤ[α]]²·d_{F′}` so `ℓ ∤` index, hence `ℓ ∤ exponent`, Mathlib's hypothesis | true; simple root ⇒ multiplicity 1, linear factor ⇒ degree 1 | none |
| 6.3, `ℚ(√(1 + 4ℓm))` is real quadratic and `ℓ` splits | `ℓ = 2` (`m = 2`), `3, 5, 7, 11, 13, 101` | `17, 13, 21, 29, 45, 53, 405`: none a square, each `≡ 1` mod `ℓ`; `1 + 4ℓ = k²` forces `ℓ = j(j+1)`, even, so only `ℓ = 2` (`9`), which `m = 2` avoids; `ℓ = 11`: `ℚ(√5)`, `4² ≡ 5` | true | none |
| 6.3, `ε(μ) = 1` [CC09, Prop. 4.8(ii), §4.17] (sampled) | quadratic field: `ε_0² = c`; cubic: `ε_0³ = c` | `c = 1` from the first, `ε_0 = 1` from the second; source: Prop. 4.8 at CC09 line 1915, §4.17 at lines 2156–2187 (quadratic then cubic field) | statement and locator agree with the source; statement unchanged by the diff | none |
| 7.2(iii) proof sentence: irreducible representations of a finite group are jointly faithful | `S₃`; `ℤ/2 × ℤ/2`; trivial group | `ℂ[S₃] ≃ ℂ × ℂ × Mat₂(ℂ)`, `g ↦ (1, sgn g, ρ(g))` injective; Klein group: four characters, kernels meet in `1`, none faithful (the Check); trivial: `ℂ` | true; a surjection `ℂ[G] → Matₙ(ℂ)` makes `ℂⁿ` simple | none |
| 7.2 [Chenevier 2007, Lemma 4] (sampled) | (i)–(iii) against the source | Chenevier2007 line 261–265: same three parts, same hypotheses (`M/ℚ_p` finite, `L/M` Galois in (i), injective irreducible representation in (iii)) | agree | none |
| 2.1 `*Needs:*` (ALS.F.5, ALS.F.7 for `(𝔤, K)`-cohomology with algebraic coefficients) | `n = 1`, `p_1 = ½` | ALS.F.5 Check: `(𝔰𝔩_2(ℝ), SO(2))`, `W = ℂ` has `H⁰ = H² = ℂ`; §2.1 Check: `δ(½)` cohomological for the trivial representation, `m(π) = (0, 0)` | consistent; §2.1 uses no automorphic or cusp form (ALS.F.6) | none |

- Source locators checked against the text: 2 ([CC09, Prop. 4.8(ii), §4.17]; [Chenevier 2007, Lemma 4]); the other sampled sections lie in untouched text the change does not affect.
- Library declarations opened at the pin: 2, both in `Mathlib/NumberTheory/NumberField/Ideal/KummerDedekind.lean`.
- Cross-roadmap citations resolved on main: 6 (table above); the README at this head still names no roadmap that is not on main.
- Record: no heading, layer, item or Lean declaration is removed or retitled; the 8 layers of the README at the merge base are all present under their ids.
- Fingerprints: 3 units change (2.1, 6.3, 7.2), all recorded `editorial` and read so by the check. Read at the base and at the head: in each the statement, its hypotheses and its conclusion are word for word the same; 2.1 exchanges ALS.F.6 for ALS.F.5 (ALS.F.7 needs both), 6.3 replaces an unsupplied theorem by a written argument and two Mathlib lemmas, 7.2 re-points one citation to the section that proves the fact. `editorial` is right for all three.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c61087218fd3 (CYCLE, UNRESOLVED and HELD block)`. No new supplier gap. Elaboration of `Suggested.lean`: `sorry` the only warning (lines 66, 73, 91, 103); the file is unchanged.
- Pull request text against the head: title and each paragraph (C01, C02, N01, the fingerprint record, "Only … README.md changes") agree with the diff; `metadata.toml` has `topic = "math.NT"`, `core = true`; nothing changes outside the folder but the pull request's own fingerprint record.
- Filed text: none found.

Overlap check: read EndoscopicTransferAndUnitaryTraceComparison, AutomorphicSpectralTheory, BaseChangeAndGaloisRepresentationsForUnitaryGroups; nothing shared (the change adds no object; the lists are those of the previous review).

Source independence: changed passages only: 2 passages compared with 2 sources (§6.3 with CC09 §4.17, §7.2(iii) with the proof of Chenevier2007 Lemma 4), none shared, the new arguments being absent from both sources; largest share CC09 (unchanged); no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline targets are Theorems 3.2, 3.3/4.3 and 5.1 of Chenevier–Clozel (2009), read in the arXiv version; Theorem 5.1 over `ℚ` is the fullness input of Shimizu (2022) on the Neukirch–Uchida theorem with restricted ramification, as the README says.

Scope: mainstream mathematics — number theory; headline targets are in Chenevier–Clozel, J. Amer. Math. Soc. 22 (2009), 467–519, and rest on Chenevier, Compos. Math. 143 (2007), 1359–1373; both venues verified in the Crossref records; no cited author matches the pull request's author; the lowest rung cites roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- The sources other than [CC09] and [Chenevier 2007] were not read; no changed passage cites one, and the locators removed from the References were checked only for not being used in the text.

## Source issues

- none

## For the human reviewers

- none
