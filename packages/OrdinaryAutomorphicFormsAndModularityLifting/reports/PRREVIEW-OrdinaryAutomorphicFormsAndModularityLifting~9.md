# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #4867 at 0274a6a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 26 changed lines since `a0d9a08`. Checked: the new §6.15 (the Galois representation of a Hilbert Hida eigenfamily) with its three Checks and its normalizations, the three bookkeeping lines added elsewhere in the README, the supplier and consumer sections it cites, and the pull request's text. The folder is identical to the head the previous review read, and that review left no finding. §6.15 agrees with Dasgupta–Kakde–Ventullo's Theorem 4.1 (read in the arXiv version), and its arithmetic normalization is right: their `rec` is the inverse of Tau Ceti's `artinMap`, that is `geometricArtinMap`. There is no finding. Two small corrections and two format notes of the previous review stand, none blocking, with one question on generality and one licence fact for the human reviewers.

## C01 — Three lists that enumerate the roadmap's sections do not mention §6.15

A reader who looks up what Layer 6 owns, or where ClassFieldTheory is used, does not find the new section. The ownership paragraph (line 806) gives Layer 6 as "the EPW new quotient of Hida's ordinary Hecke algebra, the Hida-family membership of exported ordinary newforms and the Skinner–Wiles level-lowering base change". The ClassFieldTheory contract (line 830) says Layers 7 and 11–13 are "used in §§3.38, 4.6a, 5.1a and 5.9". The overview's layer guide (line 17) describes the sixth layer only over `ℚ`. Three small edits would fix this:

- add "and the Galois representation of a Hilbert Hida eigenfamily (§6.15)" to the Layer 6 list;
- make the ClassFieldTheory line read "§§3.38, 4.6a, 5.1a, 5.9 and 6.15";
- end the layer guide's sentence with "and states the Galois representation of a Hilbert Hida eigenfamily for odd p".

## C02 — Untouched text: the Downstream consumers paragraph (line 798) omits §5.9 from what GL2ModularityLifting takes

The paragraph lists §§5.3, 5.1a, 5.8, 5.10 and 4.6a. GL2ModularityLifting on `main` (its README, line 2323) cites "§§5.1a and 5.9". Adding "Washington's distinct-prime class-group bound of §5.9" to the list would fix it. This is for a separate pull request.

## N01 — `geometricArtinMap` in §6.15 (line 774) appears without its namespace

The pinned declaration is `TauCeti.ClassFieldTheory.geometricArtinMap` (TauCeti/NumberTheory/ClassFieldTheory/Local/GeometricArtinMap.lean), and the Tau Ceti paragraph of the supplier contracts does not list it.

## N02 — The Checks of §6.15 cannot tell `η_𝔮` from `η_𝔮⁻¹`

The local Check (line 782) works modulo `𝔪_H`, where `c(𝔮, H) ≡ 1`, so `η_𝔮` and `η_𝔮⁻¹` pass alike. A Check through `ν_k` at an ordinary classical point would separate them: the arithmetic Frobenius acts on the unramified quotient by the unit `U_𝔮`-eigenvalue `α`, a geometric reading gives `α⁻¹`, and these differ unless `α² = 1` (for example `α ≡ 21 mod 25` gives `α⁻¹ ≡ 6`).

## Questions for the author

- Would you state §6.15 for every cuspidal eigenfamily, that is for every minimal prime of the cuspidal Hecke algebra `T` of PadicFamilies §5.10, with the eigenfamilies `H_i` of §5.13 as the case IntegralIwasawaTheoryPartII uses? Dasgupta–Kakde–Ventullo credit the theorem to Wiles (Invent. Math. 94, 1988, Theorems 2 and 4), which appears to cover any ordinary eigenfamily. What stopped me: that paper is behind a paywall, so its hypotheses could not be checked.

## Verified sound

| Statement | Instance | Computed on each side | Result |
|---|---|---|---|
| §6.15 Frobenius polynomial at weight `k` (Check 1) | `F = ℚ`, `p = 5`, `u = 6`, `k = 2`, `ℓ = 2` | `ν_2(ε(Frob_2)) = 6^{log⟨2⟩/log 6} = ⟨2⟩ = 2ω(2)⁻¹`; `χ(2)⟨2⟩ = (χω⁻¹)(2)·2 = ψ(2)·2^{k−1}` | ✓ |
| same, parity of `ψ` | odd `p`, `ψ = χω^{1−k}` | `ψ(−1) = (−1)(−1)^{1−k} = (−1)^k`, as weight `k` requires | ✓ |
| same, wrong variant | `ε⁻¹` for `ε` | `ν_k(ε⁻¹(Frob_𝔩)) = ⟨N𝔩⟩^{1−k}`: exponent `1 − k`, as the Check says | ✓ |
| definition of `ε` | `k = 1`; `p` odd | `ν_1(T) = 0` gives `ν_1(ε) = 1`; `⟨x⟩ ∈ 1 + pℤ_p = u^{ℤ_p}`, so the exponent lies in `ℤ_p`; agrees with DKV16 line 460 | ✓ |
| local normalization against the source | DKV16 lines 203–206; pinned `geometricArtinMap_apply` | DKV: `ε_cyc(rec u) = N u`, `rec(ϖ⁻¹)` Frobenius. Pin: `geometricArtinMap x = (artinMap x)⁻¹`, `artinMap ϖ` arithmetic. So `rec(ϖ⁻¹) = artinMap(ϖ)`, arithmetic | ✓ |
| same, against the mathematics | ordinary elliptic curve, `a_p` a unit | arithmetic Frobenius acts on the étale quotient of `V_pE` by the unit root `α`, the `U_p`-eigenvalue; README: `η_𝔮(Frob_𝔮) = c(𝔮, H)` | ✓ |
| residual polynomial (Check 2) | `χ(𝔩) = −1`; general | `X² − 0·X − 1 = (X − 1)(X + 1)`; `X² − (1 + χ)X + χ = (X − 1)(X − χ)`; `ε ≡ 1 mod T`; DKV16 line 865 | ✓ |
| local residual shape (Check 3) | `𝔮 \| p` | `c − 1 ∈ 𝔪_H ⊂` maximal ideal of the local ring `Λ_H`, so `c ∈ Λ_Hˣ`; sub `≡ χ`, quotient `≡ 1`; `det = χεη⁻¹·η = χε` | ✓ |
| same, geometric reading | `η(Frob⁻¹) = c⁻¹` | `c⁻¹ ≡ 1 mod 𝔪_H`: the residual test passes either way (N02) | note |
| hypotheses against Theorem 4.1 | DKV16 lines 840–860 | DKV: cuspidal `H` satisfying the congruences, `L_H = Frac(Λ_H)`, three clauses. README: `H_i` of PadicFamilies §5.13, same three clauses | ✓ |
| scope sentence | `p = 2`; `χ` ramified above `p` | PadicFamilies §5.10 has `p` odd and conductor prime to `p`; DKV allow `p = 2` (`u = 5`, line 444); exclusion stated; consumer keeps its gap | ✓ |
| `χ` as a Galois character | ClassFieldTheory Layers 7, 11, 12 on `main`; pinned `globalArtinMap_isArithFrobAt` | layers exist with those subjects; global Artin map takes arithmetic Frobenius, so `χ(Frob_𝔩) = χ(𝔩)` | ✓ |
| Downstream consumers sentence (line 800) | IntegralIwasawaTheoryPartII §4.1 and contract at this head | consumer asks all `p` and `χ`; its contract says §6.15 covers odd `p`, conductor prime to `p`, and asks the rest | ✓ |
| PadicFamilies contract sentence (line 883) | PadicFamilies §§5.10–5.13 on `main` | §5.10 families; §5.12 `T_(𝔪)` reduced; §5.13 `L_{H_i}`, `Λ_{H_i}`, `𝔪_{H_i}`, congruences | ✓ |
| C01 | lines 17, 806, 830 | all three lists omit §6.15 | correction |
| C02 | GL2ModularityLifting line 2323 against line 798 here | cites §§5.1a and 5.9; the list here has no 5.9 | correction |

- Previous review: no finding was open. Its remarks C01, C02, N01 and N02 are not repaired (the folder is unchanged since that head) and are repeated above. The record: six layers at the merge base and at the head, none removed or retitled; one new id, §6.15, at the end of Layer 6; no Lean file changed.
- Source locators checked against arXiv:1605.08169v1: 4 (Theorem 4.1; §3.1, v1 (24)–(26); the paragraph before Theorem 4.1 with v1 (49)–(50); footnote 3).
- Library declarations opened at the pin: 3: `TauCeti.ClassFieldTheory.geometricArtinMap` with `geometricArtinMap_apply` (Local/GeometricArtinMap.lean), `isArithFrobeniusLift_of_mk_eq_artinMap_uniformizer` (Local/Unramified.lean), `globalArtinMap_isArithFrobAt` (Global/LocalArtin/Frobenius.lean).
- Cross-roadmap citations resolved: 8 (PadicFamilies §§5.10–5.13 and ClassFieldTheory Layers 7, 11, 12 on `main`; IntegralIwasawaTheoryPartII §4.1 at this head). Every cited roadmap is on `main`.
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 36 roadmaps, 173 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. No file changes outside the pull request's roadmap folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `declaration uses sorry` warnings (lines 39, 50, 75, 105) and no error; the file is byte-identical to `main`'s, so signatures were not re-derived.
- Seeded sample: its fifteen targets lie in untouched text the change does not affect; not read this round.
- Overlap check: read ClassicalSerreModularity, GL2ModularityLifting, PadicFamilies. PadicFamilies owns the Hilbert Hida families, the localized Hecke algebra and the eigenfamilies (§§5.10–5.13, cited by §6.15); ClassicalSerreModularity `I.1/nearly-ordinary-hecke-algebras` owns the even-degree quaternionic pseudo-representation, a different object; GL2ModularityLifting shares nothing with the change. §6.15 has no second owner.
- Downstream use: IntegralIwasawaTheoryPartII §4.1, 4 clauses: `ρ_H` with its Frobenius polynomials → §6.15 for odd `p` and tame `χ`, otherwise the consumer's declared gap; local shape with `rec` → §6.15, same normalization as the consumer's; eigenfamilies → PadicFamilies §5.13; density of Frobenius → the consumer's Chebotarev Layer 10.

Source independence: changed passages only; 5 passages compared with 1 source (DKV16, arXiv v1): the statement against Theorem 4.1 (DKV16 lines 844–860), `ε` against lines 455–460, the setup against lines 818–841, Check 2 against lines 835–836 and 865, the normalization sentence against lines 203–206; none shared beyond a forced six-word run in the statement of the characteristic polynomial. Largest share in the changed text: DKV16, 2 of 2 locators. Arrangement not compared: the diff adds a section, not a layer.

Research link: Layers 4–5 are the commutative algebra and conditional lifting theorems of Skinner–Wiles (Publ. IHES 1999; Duke 2001) for residually reducible ordinary modularity; the new §6.15 is the Hida–Wiles family representation that Dasgupta–Kakde–Ventullo (Ann. of Math. 2018) use for the Gross–Stark conjecture. Rests on the README summary and DKV16 §4.

## Not verifiable

- DKV16 published pagination (Theorem 4.1, pp. 857–858; §3.1, p. 846) and published equation numbers (25)–(27): the published file was not read; arXiv v1 was. There Theorem 4.1 keeps its number and `ν_k`, `ε_cyc`, `ε` are (24)–(26), one below the cited range, the same one-step shift as PadicFamilies' citation of (50)–(51).
- Wiles, Invent. Math. 94 (1988), Theorems 2 and 4, which the source cites for Theorem 4.1: paywalled, not read.

## Source issues

- none

## For the human reviewers

- README lines 784 and 910 link DKV16 to a PDF on the Annals of Mathematics' own host, whose licence status this review did not settle; arXiv:1605.08169v1 was read instead.
