# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #5162 at 5556c3e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 122 changed lines since `d53a00b`. Checked the new §§2.13–2.15 (cusps and normalised constant terms at `Γ₁(𝔫)`-level, two-character Eisenstein series with their constant terms at every cusp, and the ordinary cuspidality criterion) against Dasgupta–Kakde (arXiv:2010.00650v1 and 2010.00657v3) and Silliman (arXiv:2009.14353v2), against the supplier sections they cite, and against the 52 Tau Ceti and Mathlib declarations they name at the pin. The mathematics holds: every Check recomputes, the proof of §2.15 is sound without the semisimplicity its source assumes, and §2.14(d) rightly departs from Dasgupta–Kakde's Theorem 4.7, whose weight-≥2 formula drops a depletion factor (a source error, listed below). There is no finding; five small corrections (one in untouched text) and two format notes, none blocking, and nothing for a human to decide.

## C01 — The pin stated at the head of the supplier contracts predates most of the declarations the new paragraphs name

A reader who looks up the new names at the stated commits will not find them. Line 927 reads "Mathlib is pinned at `1b1ccf4` and Tau Ceti at `2fd255d`". At Tau Ceti `2fd255d` the files holding `TauCeti.HilbertModular.cuspIdeal`, the weight-one Eisenstein constant terms, `Module.End.IsLocallyFinite.ordinaryProjection` and `TauCeti.CuspForm.diamondIntegral` do not exist. The repository's manifest pins Tau Ceti `f98bd9c` and Mathlib `9a422c5`, and all 52 names of §§2.13–2.15 resolve there. Updating the two hashes in that sentence would fix it.

## C02 — Both guides to the layers still describe Layer 2 without §§2.13–2.15

The guide in the overview (line 17) ends the second layer with "supplies three Eisenstein inputs". How to read the build (line 21) ends it with "the Chai and Wiles Eisenstein inputs and the duality inputs". Neither mentions the cusps and normalised constant terms, the Eisenstein series of every weight with their constants at every cusp, or the ordinary cuspidality criterion, all of which the Scope paragraph now lists. One clause in each would bring them up to date, for example "and states the cusps and normalised constant terms at `Γ₁(𝔫)`-level, the two-character Eisenstein series of every weight with their constant terms at every cusp, and the ordinary cuspidality criterion".

## C03 — The identification of `correctedE2 q` in §2.14 (line 373) needs `q` prime and `φ₂` trivial of modulus `(q)`, and states neither

Earlier in that paragraph `φ₂ = φ` is primitive modulo `v`. With a nontrivial primitive `φ₂` the two forms have different nebentypus. With `φ₂` trivial and `q` squarefree but composite the identity also fails. At `q = 6` the coefficient of `e^{2πi·6z}` is `−144` in `E₂(z) − 6E₂(6z)`, which is `correctedE2 6` at the pin, but `−24` in `−24E_2(1, 1_{(6)})`. For prime `q` the identity holds: `−24E_2(1, 1_{(q)}) = E₂(z) − qE₂(qz)`, with the constant `1 − gcd(γ, q)²/q` that `constantTermAt_correctedE2` gives. Writing "for a prime `q`, with `φ₂` the trivial character of modulus `(q)`" fixes the sentence. The two Checks after "Raised level over `ℚ`" inherit `q` from that Check's "a prime `q`", and would be safer with "a prime `q`" repeated.

## C04 — The description says HilbertModularForms "states nothing about Γ₁-level cusps", but it does, in this pull request and on `main`

The sentence under *Division of labour* reads "HilbertModularForms keeps its own range (weight one excluded, as its scope says) and states nothing about Γ₁-level cusps". HilbertModularForms §6.7, added by this pull request, states the following at every compact open level `U`, `K₁(𝔫)` included: the cusp set, its finiteness, the law of constant terms under `B⁺(F)`, and cuspidality as the kernel of the constant terms. On `main`, its §§2.5–2.6 state constant terms at every cusp for every congruence subgroup, which includes the `Γ₁(𝔫)_𝔟` of its §1.2. A correct sentence would read: "HilbertModularForms §§2.5–2.6 and §6.7 state cusps and unnormalised constant terms for every congruence subgroup and compact open level, `Γ₁` included, for `F ≠ ℚ` and weight other than one; §2.13 adds `F = ℚ` and weight one, the enumeration and admissibility of the `Γ₁(𝔫)` cusps, the normalised constant terms and the action of the diamond, Hecke and level-raising operators on them."

## C05 — Untouched text: README, Downstream consumers (line 907) omits §5.9 from what GL2ModularityLifting takes

The paragraph lists §§5.3, 5.1a, 5.8, 5.10 and 4.6a. GL2ModularityLifting on `main` cites "OrdinaryAutomorphicFormsAndModularityLifting §§5.1a and 5.9". Adding "Washington's distinct-prime class-group bound of §5.9" to the list would fix it, in a separate pull request.

## N01 — The Downstream consumers section could say that §§2.13–2.14 meet IntegralIwasawaTheoryPartII's declared weight-one gap

IntegralIwasawaTheoryPartII asks this roadmap for `E_1(1, η)` with the coefficients and standard constants that §2.14(a) states, in the weight-one spaces that §2.13 states. The Downstream consumers section names only §6.15 for that roadmap.

## N02 — Untouched text: README, §6.15 (line 883) writes `geometricArtinMap` without its namespace

The pinned declaration is `TauCeti.ClassFieldTheory.geometricArtinMap`.

## Verified sound

| Statement | Instance | Computed on each side | Result |
|---|---|---|---|
| §2.13 normalised constant, scaling | `F = ℚ`, `A ↦ 2A`, `A ↦ −A` | `f∣2A = f∣A`; `N(𝔦)^{−k}` gains `2^{−k}`, `N(det)^{k/2}` gains `2^k`; `−A` gives `(−1)^k` | ✓ |
| §2.13 sign law under `B⁺` | `B = (u v; 0 w)`, `uw ≫ 0` | ratio `N(u)^k|N(u)|^{−k} = sgn N(u)^k = sgn N(w)^k`; DK-CT (15), p. 8 | ✓ |
| §2.13 cusp invariants | `Γ_{1,λ}(𝔫)` on the left, `B⁺` on the right | `𝔦′ ⊆ 𝔦` entrywise, equality by symmetry; `𝔪′ = 𝔪`; `B⁺` scales `𝔦` by `u`, fixes `𝔠` | ✓ |
| §2.13 count `#Q = #𝒬` | `ℚ`, `N = 4`; `N = p ≥ 5`; `ℚ(√3)`, level one | `1+1+1 = 3` cusps; `(p−1)/2` twice; `(ℤ/2)²/⟨(1,1)⟩` has 2; DK-CT Definition 3.11 | ✓ |
| §2.13 `#C_∞(𝔫) = h⁺h_𝔫` | general; `ℚ(√10)` level one | diagonal subgroup has order `h⁺_𝔫/h_𝔫`; `ℚ(√10)`: `2·2 = 4 = #(Cl⁺ × Cl⁺)` | ✓ |
| §2.13 admissibility | `ℚ`, `N = 4`, cusp `1/2`; `N = 3` | `A(−T)A⁻¹ = (1 −1; 4 −3) ∈ Γ₁(4)`; `ε₁ = ε₂ = −1`; at 3, `−1 ≢ 1`, admissible | ✓ |
| §2.13 diamond on constants | normalisations | `N(t_λ)^{−k/2}N(t_μ)^{k/2}N𝔯^{−k}N(x)^{k/2} = 1`; over `ℚ`, `α_μ = rγ′`, so `S((r)) = ⟨r⟩` | ✓ |
| §2.13 Hecke constants, parity | `E_k(φ₁, φ₂)`, `𝔞 = 1`; `ℚ` | `c_{λ[𝔮]^{∓1}} = φ₁(𝔮)^{±1}c_λ` gives `φ₁(𝔮)+φ₂(𝔮)N𝔮^{k−1}`; `α = 1−N` forces `ψ(−1) = (−1)^k` | ✓ |
| §2.13 `U_𝔮` standard constant | normalisation | `N𝔮^{(k−2)/2}·N𝔮·N(x)^{−k/2}N(t_μ)^{−k/2} = N(t_λ)^{−k/2}`; over `ℚ`, `U_q f = q⁻¹Σ_β f((z+β)/q)` | ✓ |
| §2.13 level raising at cusps | `𝔮𝔪 ∣ 𝔠_𝒜` | `𝔦′ = a_μ𝔦`, `𝔠′ = 𝔠𝔮⁻¹`; constant ratio `N𝔮^{−k/2}N(t_λ)^{−k/2}N(t_μ)^{k/2}N(a_μ)^{k/2} = 1` | ✓ |
| §2.13 Tau Ceti slash | `slashFactor`, parallel `k` | pin: `∏σ_w(det)^{k−1}j^{−k}`; README factor `N(det)^{1−k/2}`, equal to 1 on `Γ_{1,λ}(𝔫)` | ✓ |
| §2.14(a) weight one | `ℚ`, `E_1(1, χ₄)` | `Θ²/4`: coefficients `Σ_{t∣m}χ₄(t)`; constant `1/4 = 2⁻¹L(0, χ₄)`, `L(0, χ₄) = 1/2` | ✓ |
| §2.14(c), `k = 1`, cusp 0 | `χ₄`, `A = (0 −1; 1 0)` | `P = 2⁻¹·2i·4⁻¹·(−1)·1·2⁻¹ = −i/8`; directly `(Θ²/4)∣₁A = −(i/8)Θ²(z/4)` | ✓ |
| §2.14(c) at a non-admissible cusp | `Γ₁(4)`, cusp `1/2` | `4 ∤ 2` and `(4)+(2) ≠ ℤ`: both terms vanish, as odd weight requires | ✓ |
| §2.14(c), `k = 1`, level one | `ℚ(√3)`, `φ₂` of order 2 | sign `(1,1)` from `(√3)`, `(−√3)`; terms `2⁻²L(0,φ₂)`, `2⁻²φ₂(t_λ)⁻¹L(0,φ₂)`; sum 0 on the nontrivial class | ✓ |
| §2.14(c), `k ≥ 2`, standard cusp | `𝔞 = 𝒪_F` | `τ(φ₁φ₂⁻¹) = φ₁(𝔟𝔡)τ(φ₂⁻¹)`; reading `φ₁(t𝔡𝔟)⁻¹` gives `2^{−d}φ₁(t_λ)⁻¹L(1−k, φ₁⁻¹φ₂)` = (a) | ✓ |
| §2.14(c) against the `ℚ` declarations | `ψ = 1`, `φ = χ` mod `p`, cusp 0 | pin constant `ψ(−c/v)φ⁻¹(a)·2L(k,·)` over the scalar gives `χ(−1)τ(χ)p^{−k}L(1−k,χ̄)/2 = P_𝒜` | ✓ |
| §2.14 functional equation | `ϑ = 1`, `k = 2`; general | `(2πi)²ζ(−1)/2 = π²/6`; equals `(−1)^kτ(ϑ)(2πi)^kf^{−k}L(1−k,ϑ̄)/(2(k−1)!)` | ✓ |
| §2.14(d), common prime (Check) | quadratic `χ` mod 3, `k = 2`, level 9, cusp `1/3` | twist of level one: `(1−9)(−1/24)/(i√3) = −i√3/9`; (d) with `T′ = {3}`: `−i√3/9`; DK-CT (45): `−i√3/8` | ✓; source error |
| §2.14(d), raised level (Check) | `E_k(1,1)∣(q)`, `q` prime | `q ∣ γ`: `2⁻¹ζ(1−k)`; `q ∤ γ`: `q^{−k}2⁻¹ζ(1−k)`; the `J^c_𝔰`, `J_𝔰` factors | ✓ |
| §2.14(d), imprimitive (Check) | `φ₂ = 1_{(q)}`, `q` prime | constants `(1−q^{k−1})` and `(1−q⁻¹)` times `2⁻¹ζ(1−k)`; `P` with `S = J^c_{𝔟₁}` | ✓ |
| §2.14, excluded case | `ℚ`, `k = 2`, `𝔞 = 1`, `𝔟 = (q)` | `G − qG(qz)`: `(q−1)/24` at `q ∣ γ`, `−(1−q⁻¹)/24` else; `(8πy)⁻¹` terms cancel by `Σμ(t) = 0` | ✓ |
| §2.14, `correctedE2 q` | `q = 6`; `q = 5`, `φ₂` primitive | coefficient at 6: `−144` against `−24`; nebentypus trivial against `φ₂` | C03 |
| §2.14, identities (47), (49) | coefficients | Möbius expansion of `φ₁^𝔱` and `φ₂ = φ₂⁰·[prime to 𝔟₁]` reproduce both sides | ✓ |
| §2.15 constants under `U_𝔮` | normalisation, `𝔮 ∣ 𝔠` or not | weights `N𝔮⁻¹(N𝔦_β/N𝔦)^k ∈ {N𝔮⁻¹, N𝔮^{k−1}}`; `𝔠_β = 𝔮𝔠𝔦𝔦_β⁻¹`; one `β` keeps `𝔠` when `𝔮 ∤ 𝔠` | ✓ |
| §2.15 representatives | `D_λ = diag(x_λ, 1)` | `D⁻¹ΓD` has `β/x ∈ (t′𝔡)⁻¹`, `γx ∈ t′𝔡𝔫`; `𝔦′ = x⁻¹𝔦`, `𝔠′ = 𝔠`; constant unchanged | ✓ |
| §2.15 criterion fails without ordinarity (Check) | `ℚ`, level `p`, `g = E_k − E_k(pz)` | `g∣U_p = p^{k−1}g`; constant 0 at `p ∣ γ`, `(1−p^{−k})2⁻¹ζ(1−k)` at 0; companion has eigenvalue 1 | ✓ |
| §2.15 `C_∞(P_J, 𝔫)`, not `C_∞(𝔫)` (Check) | `ℚ`, level `ℓ ≠ p` | `P = ℤ`, `e_∅ = 1`; `E_k − E_k(ℓz)` vanishes on `C_∞((ℓ))` and is not cuspidal | ✓ |
| §2.15 proof, chain step | `𝔮 ∤ 𝔠_𝒜` | `σ(a)c_𝒜 = N𝔮^{k−1}c_{𝒜′}`; a cycle forces `σ(a)^{2r} = N𝔮^{2(k−1)r}`, impossible as `ι(a)` is a unit, `k ≥ 2` | ✓ |
| §2.15 `K_Z ⊗ ℂ` by conjugates | descent | span of `(τ(w_i))_τ` is `Aut(ℂ)`-stable, hence rational; `ℚ`-independence of `w_i` forces all of `ℂⁿ` | ✓ |
| §2.15 lattice `M_k(𝔫, ℤ)` | Silliman Prop. 4.21(1), §6.2 | his expansion is the normalised one times `|N𝔡|^{−k/2}`; rescaling keeps spanning; DK-BS §7.2.8 definition | ✓ |
| §§2.13–2.15, degree one | declarations at the pin | `constantTermAt` is coefficient 0 at `γ`; `heckeUNat := heckeTNat p`; `ordinaryProjection` is the adic limit of `T^{m!}` | ✓ |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.13 | NoncommutativeAndEquivariantIwasawa §F.5 | yes, on `main` | yes: parallel `k ≥ 2` spaces, cusp forms, descent `q`-expansion principle, Hecke and level-dividing operators, DDP §2.1 coefficients | weight one is not there; §2.13 states it |
| §2.14 | LFunctions §5.1 | yes | yes: `heckeLFunctionC` continued to the plane | |
| §2.14 | LFunctions §5.3 | yes | yes: `gaussSum K 𝔪₀ ρ y` (Neukirch VII (6.3)) | |
| §2.14 | LFunctions Layer 5 (in the text) | yes | yes: finite-order Hecke L-functions | |
| §2.15 | NoncommutativeAndEquivariantIwasawa §F.5 | yes | yes, `F = ℚ` included; `U_𝔮` for every `𝔮 ∣ 𝔫p` | `M_k = M_k(ℚ) ⊗ ℂ` is §2.13's last bullet |
| §2.15 | IntegralIwasawaTheory §9.3 (`hilbertCuspGeometry`) | yes | yes, as a name: p-unramified cusps over the unramified cusps at `P` | identification only; Silliman Def. 4.15 defines them |

- Previous review (it read another pull request's head): it had no finding. Its C01 is repaired on `main`: line 17 now ends with the Galois representation of a Hilbert Hida eigenfamily, the Scope list names §6.15, and the ClassFieldTheory line lists 6.15. Its C02 and N01 stand in untouched text, as C05 and N02 above. Its N02 is partly repaired: the third Check of §6.15 now names the geometric reading, but still works modulo `𝔪_H`.
- The record: six layers at the merge base and at the head, none removed or retitled. The new ids 2.13–2.15 sit at the end of Layer 2; the merge-base README does not use them and no roadmap cites them. `Suggested.lean` is unchanged.
- Source locators checked against the text: 44 in the changed passages (DK-CT 35, DK-BS 4, Silliman 5). All are at the stated theorem, equation and printed page, which equal the PDF pages of the arXiv versions the References name.
- Library declarations: all 52 names of §§2.13–2.15 elaborated with `#check` against the pinned Tau Ceti `f98bd9c` and Mathlib `9a422c5`, and all resolve. Statements opened include `slashFactor`, `cuspIdeal`, `cuspLevelIdeal`, the `constantTermAt` lemmas, `exists_constantTermAt_levelRaise`, `card_cuspOrbit_Gamma1`, the normalised and constant-term Eisenstein declarations, `correctedE2`, `heckeUNat`, `ordinaryProjection` and `exists_qExpansion_slash_eq_map`.
- Cross-roadmap citations resolved: 6, all on `main`. The dependency check reports `depcheck: 34 roadmaps, 173 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. None of the cited suppliers cites this roadmap.
- Automatic checks: all passed on this head. No file changes outside the pull request's three roadmap folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `declaration uses sorry` warnings (lines 39, 50, 75, 105) and no error. The file is byte-identical to `main`'s, so its signatures were not re-derived.
- Overlap check: read ClassicalSerreModularity, GL2ModularityLifting, IntegralIwasawaTheoryPartII, PadicFamilies, and for the objects HilbertModularForms, NoncommutativeAndEquivariantIwasawa and IntegralIwasawaTheory. Owners:
  - parallel-weight `k ≥ 2` Hilbert spaces, cusp constants and Hecke operators: NoncommutativeAndEquivariantIwasawa §F.5, cited;
  - unnormalised constant terms at every cusp for `F ≠ ℚ` and weight other than one: HilbertModularForms §§2.5–2.6 and §6.7 (C04);
  - normalised constants, the `Γ₁` enumeration and admissibility, weight one and `ℚ`, the two-character Eisenstein constants at every cusp: here. HilbertModularForms excludes characters, and §6.1 0(c) of NoncommutativeAndEquivariantIwasawa gives one-character constants at idele cusps only;
  - the cuspidality criterion: here. IntegralIwasawaTheory §9.3 uses it inside `hilbertConstantTerm_surjective` without stating it;
  - PadicFamilies, ClassicalSerreModularity and GL2ModularityLifting share nothing with the change.

Source independence: changed passages only; 15 passages compared with 3 sources: DK-CT (4), Def. 3.1, (15), §3.5, Def. 4.1, Def. 4.2 with its readings, Thm. 4.5, Thm. 4.7 with (47) and (49), Thm. 5.1 and its second proof, (51); DK-BS §7.2.6, (97), §7.3; Silliman Prop. 4.21. Shared wording is only what the mathematics forces (the list of conditions in the admissibility definition, "the set of primes dividing … but not"). §2.15's proof is organised differently from both of DK-CT's. Largest share: DK-CT, 35 of 44 locators in the changed text. Arrangement not compared: the diff adds sections, not layers.

Research link: Layers 4–5 are the commutative-algebra and conditional lifting theorems of Skinner–Wiles (Publ. IHES 1999; Duke 2001). The new §§2.13–2.15 are Dasgupta–Kakde's constant terms of Hilbert Eisenstein series at all cusps and their ordinary cuspidality criterion (arXiv:2010.00650, 2020), inputs to their proof of the Brumer–Stark conjecture (arXiv:2010.00657). This rests on the README and DK-CT's abstract and §5.

## Not verifiable

- Dasgupta–Darmon–Pollack §2.1, which §2.13 names as the shared coefficient normalisation: not read. DK-CT §2.3 refers its normalised coefficients to Shimura (Duke 1978).
- Shimura's theorem that `M_k(𝔫, K) = M_k(𝔫, ℚ) ⊗ K`, which DK-CT (5) cites and §2.13 asserts in weight one: not read.
- The description's numerical tests of §2.14(d) over `ℚ`: not reproduced. One case (level 9, cusp `1/3`) was recomputed by hand.

Automatic checks set aside as false positives: a rerun of the automatic checks on this head reported the changes to the AdelicAlgebraicGroups and HilbertModularForms READMEs as edits outside the roadmap folder. Both are roadmaps this pull request revises as its own.

## Source issues

- **Error** in DK-CT at Theorem 4.7, (45), p. 24: the source says the weight-`k ≥ 2` constant term is depleted only at the primes of `J_{a₁}`; it should be depleted also at primes dividing both conductors but not `cond(χψ⁻¹)`, as Theorem 4.5(1) gives (quadratic `χ = ψ` mod 3, `k = 2`, level 9, cusp `1/3`: `−i√3/9`, not `−i√3/8`); affects a stated result.

## For the human reviewers

- none
