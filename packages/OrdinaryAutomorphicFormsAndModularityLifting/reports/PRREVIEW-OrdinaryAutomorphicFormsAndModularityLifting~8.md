# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #4867 at ad68709)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `a0d9a08`. Checked: the new §6.15 (the Galois representation of a Hilbert Hida eigenfamily), its three Checks, its normalizations, and its supplier and consumer interfaces; the three bookkeeping lines added elsewhere in the README; and the pull request's text. §6.15 matches Dasgupta–Kakde–Ventullo's Theorem 4.1 (read in the arXiv version), and its rewriting in the arithmetic normalization is correct: DKV fix the local reciprocity map so that the inverse of a uniformizer maps to the arithmetic Frobenius, which is Tau Ceti's `geometricArtinMap`. There is no finding. There are two small corrections: summary lists that do not yet mention §6.15, and an untouched consumer list that omits §5.9. There are also two format notes and one question about generality. One licence fact is left for the human reviewers.

## C01 — Three lists that enumerate the roadmap's sections do not mention §6.15

A reader who looks up what Layer 6 owns, or where ClassFieldTheory is used, does not find the new section. The ownership paragraph (line 806) gives Layer 6 as "the EPW new quotient of Hida's ordinary Hecke algebra, the Hida-family membership of exported ordinary newforms and the Skinner–Wiles level-lowering base change". The ClassFieldTheory contract (line 830) says Layers 7 and 11–13 are "used in §§3.38, 4.6a, 5.1a and 5.9". The overview's layer guide (line 17) describes the sixth layer only over `ℚ`. Three small edits would fix this:

- add "and the Galois representation of a Hilbert Hida eigenfamily (§6.15)" to the Layer 6 list;
- make the ClassFieldTheory line read "§§3.38, 4.6a, 5.1a, 5.9 and 6.15";
- end the layer guide's sentence with "and states the Galois representation of a Hilbert Hida eigenfamily for odd p".

## C02 — Untouched text: the Downstream consumers paragraph (line 798) omits §5.9 from what GL2ModularityLifting takes

The paragraph lists §§5.3, 5.1a, 5.8, 5.10 and 4.6a. GL2ModularityLifting on `main` (its README, line 2323) cites "§§5.1a and 5.9", using Washington's distinct-prime bound in place of Hypothesis `H` over abelian fields. Adding "Washington's distinct-prime class-group bound of §5.9" to that list would fix it. This is a separate pull request's business; the previous review raised the same point.

## N01 — `geometricArtinMap` in §6.15 (line 774) appears without its namespace

The pinned declaration is `TauCeti.ClassFieldTheory.geometricArtinMap` (TauCeti/NumberTheory/ClassFieldTheory/Local/GeometricArtinMap.lean). The Tau Ceti paragraph of the supplier contracts does not list it.

## N02 — The Checks of §6.15 cannot tell `η_𝔮` from `η_𝔮⁻¹`

The local Checks (line 782) work modulo `𝔪_H`, where `c(𝔮, H) ≡ 1`, so `η_𝔮` and `η_𝔮⁻¹` pass them alike. A Check through `ν_k` at an ordinary classical point would tell them apart: there the arithmetic Frobenius acts on the unramified quotient by the unit `U_𝔮`-eigenvalue `α`, and a geometric reading gives `α⁻¹`. These differ unless `α² = 1`; for example `α ≡ 21 mod 25` gives `α⁻¹ ≡ 6`.

## Questions for the author

- Would you state §6.15 for every cuspidal eigenfamily, that is for every minimal prime of the cuspidal Hecke algebra `T` of PadicFamilies §5.10? The eigenfamilies `H_i` of §5.13 would then be the case IntegralIwasawaTheoryPartII uses. DKV credit the theorem to Wiles (Invent. Math. 94, 1988, Theorems 2 and 4), which appears to cover any ordinary eigenfamily. What stopped me: that paper is behind a paywall, so I could not check its hypotheses (on `p`, on the degree of `F`, and on ordinarity at every `𝔮 | p`).

## Verified sound

| Statement | Instance | Computed on each side | Result |
|---|---|---|---|
| §6.15 Frobenius polynomial at weight `k` (Check 1) | `F = ℚ`, `p = 5`, `u = 6`, `k = 2`, `ℓ = 2` | `ν_2(ε(Frob_2)) = 6^{log⟨2⟩/log 6} = ⟨2⟩ = 2ω(2)⁻¹`; so `χ(2)⟨2⟩ = (χω⁻¹)(2)·2 = ψ(2)·2^{k−1}` | ✓ |
| same, parity | any odd `p`, `ψ = χω^{1−k}` | `ψ(−1) = (−1)·(−1)^{1−k} = (−1)^k`, the sign weight `k` requires | ✓ |
| same, wrong variant | `ε⁻¹` in place of `ε` | `ν_k(ε⁻¹(Frob_𝔩)) = ⟨N𝔩⟩^{1−k}`: exponent `1 − k`, as the Check says | ✓ |
| definition of `ε` | `k = 1`; product `στ` | `ν_1(T) = 0`, so `ν_1(ε) = 1`; exponent additive in `log⟨ε_cyc⟩`; `log⟨x⟩/log u ∈ ℤ_p` since `⟨x⟩ ∈ u^{ℤ_p}` for odd `p` | ✓ |
| local normalization against DKV | DKV16 lines 203–206 (footnote 3); pinned `geometricArtinMap = (artinMap K)⁻¹` | DKV: `rec(ϖ⁻¹)` arithmetic, `ε_cyc(rec u) = N u`. Tau Ceti: `artinMap ϖ` arithmetic, `χ_cyc(artinMap u) = N u⁻¹`. Both tests give `rec = geometricArtinMap` | ✓ |
| same, against the mathematics | ordinary elliptic curve, `a_p` a unit | arithmetic Frobenius acts on the étale quotient of `V_pE` by the unit root `α`, the `U_p`-eigenvalue; README: `η_𝔮(Frob_𝔮) = c(𝔮, H)` | ✓ |
| residual polynomial (Check 2) | `χ(𝔩) = −1`; general `χ(𝔩)` | `X² − 0·X − 1 = (X − 1)(X + 1)`; `X² − (1 + χ)X + χ = (X − 1)(X − χ)`; `ε ≡ 1 mod T` | ✓ |
| local residual shape (Check 3) | `𝔮 \| p` | `c − 1 ∈ 𝔪_H ⊂` maximal ideal of local `Λ_H`, so `c ∈ Λ_Hˣ`; sub-character `≡ χ`, quotient `≡ 1`; `det = χεη⁻¹·η = χε` | ✓ |
| same, geometric reading | `η(Frob⁻¹) = c⁻¹` | `c⁻¹ ≡ 1 mod 𝔪_H`: the residual test passes either way (N02) | note |
| hypotheses against DKV Theorem 4.1 | DKV16 lines 839–860 | DKV: cuspidal `H` specializing to `E₁(1, χ_S)`, `L_H = Frac(Λ_H)`. README: `H_i` of §5.13, with `L_{H_i}` generated by coefficients, so `= Frac(Λ_{H_i})` | ✓ |
| scope sentence | `p = 2`; `χ` ramified at some `𝔮 \| p` | PadicFamilies §5.10 needs odd `p` and conductor prime to `p`; DKV §3.1 allows `p = 2` (`u = 5`); the exclusion is stated, and the consumer's gap stays declared | ✓ |
| `χ` as a Galois character | ClassFieldTheory Layers 11–12 on `main` | global Artin map normalized by arithmetic Frobenius (`globalArtinMap_isArithFrobAt`), with ray-class factorization at admissible moduli, so `χ(Frob_𝔩) = χ(𝔩)` | ✓ |
| Downstream consumers sentence (line 800) | IntegralIwasawaTheoryPartII §4.1 and its contract, this head | §4.1 needs `ρ_H` for every `p` and `χ` (gap `hida-family-representations-all-degrees`); its new sentence says §6.15 covers odd `p` with `χ` of conductor prime to `p` | ✓ |
| PadicFamilies contract sentence (line 883) | PadicFamilies §§5.10–5.13 on `main` | §5.10: families for odd `p` and tame `χ`; §5.12: `T_(𝔪)` reduced; §5.13: `L_{H_i}`, `Λ_{H_i}`, `𝔪_{H_i}` and the congruences | ✓ |
| headline theorems (unchanged) | `lake env lean`; `#check @name` | four `sorry` warnings (lines 39, 50, 75, 105), no error; elaborated types as in the previous review, no binder lost | ✓ |
| C01 | lines 806, 830, 17 | Layer 6 ownership list, ClassFieldTheory uses and layer guide all omit §6.15 | correction |
| C02 | GL2ModularityLifting line 2323 against this README's line 798 | cites §§5.1a and 5.9; the list here has §§5.3, 5.1a, 5.8, 5.10, 4.6a and no 5.9 | correction |

- Previous review: it left no finding open; its remark on §5.9 is C02. The record: the merge-base README and the head both have six layers, none removed or retitled; one new id, §6.15, added at the end of Layer 6; no Lean file changed.
- Source locators checked against arXiv:1605.08169v1: 4 (Theorem 4.1, v1 pp. 24–25; §3.1, v1 (24)–(26) for `ν_k`, `ε_cyc`, `ε`; the description of `T_(𝔪)`, `Λ_H`, `𝔪_H` before Theorem 4.1; footnote 3 on the reciprocity map).
- Library declarations opened at the pin: 3: `TauCeti.ClassFieldTheory.geometricArtinMap` (Local/GeometricArtinMap.lean), `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer` (Local/Unramified.lean), `globalArtinMap_isArithFrobAt` (Global/LocalArtin/Frobenius.lean).
- Cross-roadmap citations resolved: 8 (PadicFamilies §§5.10, 5.11, 5.12, 5.13 and ClassFieldTheory Layers 7, 11, 12 on `main`; IntegralIwasawaTheoryPartII §4.1 and its contract at this head). Every cited roadmap is on `main`.
- Gate rerun on this head: every check 0 except the one set aside below. Dependency check: `depcheck: 37 roadmaps, 187 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The diff against the base outside the pull request's 31 named folders is empty.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `declaration uses sorry` warnings and no error. `#check @name` for all six declarations prints the signatures recorded in the previous review.
- Duplication and ownership: pinned Mathlib and Tau Ceti have no Λ-adic Hilbert Hida family representation. A search of `main` and the 414 open heads finds only the consumer, IntegralIwasawaTheory §9.5 (finite weight), PadicFamilies §4.1 (over `ℚ`) and NoncommutativeAndEquivariantIwasawa §F.5 (Hecke images, no representation).
- Overlap check: read ClassicalSerreModularity, GL2ModularityLifting, PadicFamilies. PadicFamilies owns the Hilbert Hida families, their localized Hecke algebra and the eigenfamilies (§§5.10–5.13, cited by §6.15). ClassicalSerreModularity `I.1/nearly-ordinary-hecke-algebras` owns the even-degree quaternionic pseudo-representation, a different object. GL2ModularityLifting shares nothing with the change. §6.15 has no second owner.
- Downstream use: IntegralIwasawaTheoryPartII §4.1, 4 clauses. `ρ_H` with Frobenius polynomial → §6.15 for odd `p` and `χ` prime to `p`, otherwise the declared gap. Local shape with `rec = geometricArtinMap` → §6.15, and the consumer's Conventions use the same `rec`. Eigenfamilies → PadicFamilies §5.13. Chebotarev density → the consumer's own Chebotarev Layer 10.

Source independence: changed passages only; 5 passages compared with 1 source (DKV16, arXiv v1): the statement against Theorem 4.1 (DKV16 lines 844–860), `ε` against (24)–(26) (lines 439–460), the setup against §4 (lines 818–838), Check 2 against (50) and (54) (lines 835–838, 864–865), and the normalization sentence against footnote 3 (lines 203–206). The longest shared run is six words of a forced statement ("the characteristic polynomial of ρ_H(Frob_𝔩) is"). Largest share: DKV16, 2 of 2 locators in the changed text. Arrangement not compared: the diff adds a section, not a layer.

Research link: Layers 4–5 are the commutative algebra and conditional lifting theorems of Skinner–Wiles (Publ. IHES 1999; Duke 2001) for residually reducible ordinary modularity. The new §6.15 is the Hida–Wiles family representation that Dasgupta–Kakde–Ventullo (Ann. of Math. 2018) use to prove the Gross–Stark conjecture. Rests on the README summary and DKV16 §4.

## Not verifiable

- DKV16 published pagination (Theorem 4.1, pp. 857–858; §3.1, p. 846) and published equation numbers (25)–(27). The publisher's host has no licence class, so arXiv v1 was read instead. There Theorem 4.1 keeps its number (v1 pp. 24–25), and `ν_k`, `ε_cyc`, `ε` are (24)–(26), one below the cited range. PadicFamilies' citation of the published (50)–(51) for v1's (49)–(50) shows the same one-step shift.
- Wiles, Invent. Math. 94 (1988), Theorems 2 and 4, which DKV cite for Theorem 4.1: paywalled, not read.
- The fifteen seeded targets lie in untouched text that the change does not affect; they were not read again this round.

Automatic checks set aside as false positives: when rerun without the pull request's list of its own folders, the check for files changed outside the roadmap folder named the 30 READMEs of the other roadmap folders this pull request changes. With that list it passes, and the diff outside those folders is empty.

## Source issues

- none

## For the human reviewers

- README lines 784 and 910 link DKV16 to a PDF on the Annals of Mathematics' own host. The sources service does not classify that host. This review read arXiv:1605.08169v1 instead.
