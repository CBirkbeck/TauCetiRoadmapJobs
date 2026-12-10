# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #5162 at e0866ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 122 changed lines since `d53a00b`. Checked the new §§2.13–2.15 (cusps and normalised constant terms at `Γ₁(𝔫)`-level, the two-character Eisenstein series with their constant terms at every cusp, the ordinary cuspidality criterion) against the arXiv texts of Dasgupta–Kakde and Silliman at their locators, against the supplier sections they cite on `main`, and against the Tau Ceti and Mathlib declarations they name at the pin; the folder's text is the one the previous review read, and only HilbertModularForms and the description have changed since. The mathematics holds: the Checks recompute, the proof of §2.15 is sound for every set `J` without the semisimplicity its source uses, and §2.14(d) rightly departs from its source's Theorem 4.7 (a source error, listed below). There is no finding; four small corrections (one in untouched text) and three format notes, none blocking, and nothing for a human to decide.

## C01 — The pin stated at the head of the supplier contracts predates the declarations the new paragraphs name

A reader who looks up the new names at the stated commits finds nothing. The sentence at line 927 reads "Mathlib is pinned at `1b1ccf4` and Tau Ceti at `2fd255d`", and the two paragraphs this change adds below it name declarations in files that Tau Ceti `2fd255d` does not have: `NumberTheory/HilbertModular/CuspIdeal.lean`, `LinearAlgebra/End/LocallyFiniteOrdinaryProjection.lean`, `NumberTheory/ModularForms/EisensteinSeries/WeightOne/ConstantTerm.lean` and `NumberTheory/ModularForms/Integral/Diamond.lean` are all absent at that commit. The repository's manifest pins Tau Ceti `f98bd9c` and Mathlib `9a422c5`, where every name of §§2.13–2.15 resolves. Updating the two hashes in that sentence fixes it.

## C02 — Both guides to the layers describe Layer 2 without §§2.13–2.15

The overview's guide (line 17) ends the second layer with "supplies three Eisenstein inputs", and How to read the build (line 21) with "the Chai and Wiles Eisenstein inputs and the duality inputs". Neither mentions what the Scope paragraph now lists for §§2.13–2.15. One clause in each would do, for example "and states the cusps and normalised constant terms at `Γ₁(𝔫)`-level, the two-character Eisenstein series of every weight with their constant terms at every cusp, and the ordinary cuspidality criterion".

## C03 — The identification of `correctedE2 q` in §2.14 (line 373) leaves `q` and `φ₂` unspecified, and holds only for `q` prime and `φ₂` trivial of modulus `(q)`

The sentence "`correctedE2 q` … is `−24E_2(1, φ₂)` for `𝔞 = (1)` and `𝔟 = (q)`" stands in a paragraph where `φ₂ = φ` is primitive modulo `v`, and before the Checks that introduce "a prime `q`". At the pin `correctedE2 t` is `E₂(z) − tE₂(tz)` for every `t`. For prime `q` and `φ₂ = 1_{(q)}` the identity holds: both sides are `(1 − q) − 24Σ_m(σ(m) − qσ(m/q))e^{2πimz}`. For `q = 6` it fails: the coefficient of `e^{2πi·6z}` is `−24(σ(6) − 6) = −144` on the left and `−24·Σ_{r | 6, (r,6)=1} r = −24` on the right. With a nontrivial primitive `φ₂` the nebentypus differs. Writing "for a prime `q`, with `φ₂` the trivial character of modulus `(q)`" settles it; the Check on the excluded case uses the same `q` and would be safer with "a prime `q`" repeated.

## C04 — Untouched text: README, Downstream consumers (line 907) omits §5.9 from what GL2ModularityLifting takes

The paragraph lists §§5.3, 5.1a, 5.8, 5.10 and 4.6a; GL2ModularityLifting on `main` cites "OrdinaryAutomorphicFormsAndModularityLifting §§5.1a and 5.9". Adding Washington's distinct-prime class-group bound of §5.9 to the list would fix it, in a separate pull request.

## N01 — Downstream consumers could name the new consumer of §2.13

HilbertModularForms §6.7, at this head, takes the enumeration, count, admissibility and normalised constants of the `Γ₁(𝔫)` cusps from §2.13 and lists the section under its supplier contracts; the Downstream consumers section here does not mention it. IntegralIwasawaTheoryPartII's weight-one series `E_1(1, χ_S)` with its standard constants is likewise what §2.14(a) now states.

## N02 — The Lean file's module docstring could name §2.15

It lists the Hilbert Eisenstein series of Layer 2 among the objects absent from the pins, which covers §2.14; the cuspidality criterion of §2.15 needs the form spaces `M_k(𝔫, E)`, also absent (the pin has the Hilbert domain, slash, holomorphy and cusp ideals, and no space of forms). One clause would say so.

## N03 — Untouched text: README, §6.15 (line 883) writes `geometricArtinMap` without its namespace

The pinned declaration is in the namespace `TauCeti.ClassFieldTheory`.

## Verified sound

| Statement | Instance | Computed on each side | Result |
|---|---|---|---|
| §2.13 count `#Q = #𝒬` | `ℚ`, `N = 4`; `N = p ≥ 5` | `(ℤ/4)^×/⟨±1⟩` trivial: `1+1+1 = 3`; `(ℤ/p)^×/±1`: `(p−1)/2` twice, total `p − 1` | ✓ |
| §2.13 `#C_∞(𝔫) = h⁺h_𝔫` | general; `ℚ(√10)` level one | diagonal subgroup injects in `G⁺_𝔫` with order `h⁺_𝔫/h_𝔫`; `N(3+√10) = −1`, `2·2 = 4` | ✓ |
| §2.13 admissibility | `ℚ` level 4; `ℚ(√2)`, `ℚ(√3)` level one | `(2),(4)`: `ε₁ = ε₂ = −1` works; `(1),(4)`: `−1 ≢ 1 mod 4`; `N(1+√2) = −1`; `N(2+√3) = 1` | ✓ |
| §2.13 nebentypus parity | scalar `α ≡ 1 mod 𝔫` | `g∣_k(α·1) = N(α²)^{k/2}∏α_j^{−k}g = sgn(N α)^k g` | ✓ |
| §2.13 Hecke constants | `E_k(φ₁, φ₂)`, `𝔞 = 𝒪_F` | `c_{λ[𝔮]⁻¹} = φ₁(𝔮)c_λ`, `c_{λ[𝔮]} = φ₁(𝔮)⁻¹c_λ`; sum `(φ₁(𝔮)+φ₂(𝔮)N𝔮^{k−1})c_λ` | ✓ |
| §2.13 slash against the pin | `slashFactor`, parallel `k` | pin: `∏σ_w(det)^{k_w+m_w−1}j^{−k_w}`; README's `N(det)^{k/2}`; ratio `N(det)^{1−k/2}`, 1 on `Γ_{1,λ}(𝔫)` | ✓ |
| §2.14 Gauss sum against LFunctions §5.3 | `x = ay` | `sgn(ay)^rθ(ay𝔣𝔡) = ρ_θ(a)·sgn(y)^rθ(y𝔣𝔡)`; `𝔣 = 𝒪_F`: both sides `θ(𝔡)` | ✓ |
| §2.14(a),(c) weight one | `E_1(1, χ₄) = Θ²/4`, cusp 0 | `L(0, χ₄) = 1/2`; `τ(χ₄) = 2i`; `P = 2⁻¹·2i·4⁻¹·(−1)·2⁻¹ = −i/8`; directly `−(i/8)Θ²(z/4)` | ✓ |
| §2.14(c) at `1/2`, level 4 | `χ₄` | `4 ∤ 2` and `(4)+(2) ≠ ℤ`: both terms 0, as odd weight at a non-admissible cusp requires | ✓ |
| §2.14(c) against the pin | `constantTermAt_charEisensteinSeriesMF` | pin: `[v∣c]ψ(−c/v)φ⁻¹(a)Σ_nψφ⁻¹(n)n^{−k}`; README quotes the same | ✓ |
| §2.14(d), common prime (Check) | `χ` quadratic mod 3, `k = 2`, cusp `1/3` | twist: `χ(−1)(p^k−1)ζ(1−k)/(2τ(χ⁻¹)) = −i√3/9`; (d) with `T′ = {3}`: same; source (45): `−i√3/8` | ✓; source error |
| §2.14(d) `T′` against (c) | `𝔰 = 𝒪_F`, `φ₂` primitive | primes of `T_{𝔫,𝔣}` where `P ≠ 0`: `J_{𝔞₁}` and `{𝔮 ∣ 𝔞₀+𝔟₀, 𝔮 ∤ 𝔣}`; equals `T′` | ✓ |
| §2.14(d) raised level (Check) | `E_k(qz)`, `q` prime | `q ∣ γ`: `c₀`; `q ∤ γ`: `q^{−k/2}q^{k/2}q^{−k}c₀ = q^{−k}c₀`, `c₀ = 2⁻¹ζ(1−k)` | ✓ |
| §2.14(d) imprimitive (Check) | `E_k − q^{k−1}E_k(qz)` | `(1−q^{k−1})c₀` at `q ∣ γ`; `(1−q^{k−1}q^{−k})c₀ = (1−q⁻¹)c₀` else | ✓ |
| §2.14 excluded case (Check) | `ℚ`, `k = 2`, `𝔟 = (q)` | `G − qG(qz) = (qE₂(qz)−E₂)/24`, `y⁻¹` terms cancel; constants `(q−1)/24`, `−(1−q⁻¹)/24` | ✓ |
| §2.14 `correctedE2 q` | `q` prime; `q = 6` | prime: both `(1−q) − 24Σ(σ(m)−qσ(m/q))`; `q = 6`: `−144` against `−24` | C03 |
| §2.14(b) weight one | `E_1(φ₁, 1)`, `𝔮 ∣ 𝔞` | `c(𝔮) = φ₁(𝔮) + N𝔮⁰ = 1`; DK-BS §7.3: `U_𝔩` acts as `N𝔩^{k−1}` | ✓ |
| §2.15 constants under `U_𝔮` | normalisation | `N𝔮^{(k−2)/2}·N𝔮^{−k/2}·(N𝔦_β/N𝔦)^k = N𝔮⁻¹(N𝔦_β/N𝔦)^k`; weights `N𝔮⁻¹` or `N𝔮^{k−1}` | ✓ |
| §2.15 `𝔦_{𝒜_β}`, `𝔠_{𝒜_β}` | `𝔮 ∣ 𝔠` or not | `𝔮𝔦 ⊆ 𝔦_β ⊆ 𝔦`; `𝔮 ∣ 𝔠`: `𝔦_β = 𝔦` always; else `β ↦ βγ` is onto `𝔦/𝔮𝔦`, one `β` gives `𝔮𝔦` | ✓ |
| §2.15 criterion, chain step | `𝔮 ∤ 𝔠_𝒜` | `σ(a)c_𝒜 = N𝔮^{k−1}c_{𝒜′}`; cycle: `σ(a)^{2r} = N𝔮^{2(k−1)r}`, impossible as `ι(a)` is a unit, `k ≥ 2` | ✓ |
| §2.15 criterion, descent | `g = Σg_j ⊗ ℓ_j` | `Σ_jσ(ℓ_j)c_𝒜(0, g_j) = 0` for all `σ`, `(σ(ℓ_j))` invertible, so each `g_j` cuspidal | ✓ |
| §2.15 fails without ordinarity (Check) | `ℚ`, level `p`, `g = E_k − E_k(pz)` | `g∣U_p = p^{k−1}g`; 0 at `p ∣ γ`; `(1−p^{−k})c₀` at 0; companion eigenvalue 1, `(1−p^{k−1})c₀` | ✓ |
| §2.15 `C_∞(P_J, 𝔫)` not `C_∞(𝔫)` (Check) | level `ℓ ≠ p` | `P = ℤ`, `e_∅ = 1`; `E_k − E_k(ℓz)`: 0 at `ℓ ∣ γ`, `(1−ℓ^{−k})c₀ ≠ 0` at 0 | ✓ |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.13 | NoncommutativeAndEquivariantIwasawa §F.5 | yes, on `main` | yes: parallel `k ≥ 2` spaces, cusp forms as vanishing of all cusp constants, `q`-expansion principle, Hecke and level-dividing operators with ideal-coefficient formulas, the coefficients of Dasgupta–Darmon–Pollack §2.1 | weight one is not there; §2.13 states it |
| §2.14 | LFunctions §5.1 | yes | yes: `heckeLFunctionC` continued to the plane | |
| §2.14 | LFunctions §5.3 | yes | yes: `gaussSum K 𝔪₀ ρ y` on residue characters | |
| §2.14 | LFunctions Layer 5 (in the text) | yes | yes: finite-order Hecke L-functions | |
| §2.15 | NoncommutativeAndEquivariantIwasawa §F.5 | yes | yes: rational structure, `U_𝔮` for every `𝔮 ∣ 𝔫p`, every totally real degree | |
| §2.15 | IntegralIwasawaTheory §9.3 (`hilbertCuspGeometry`) | yes | yes: a p-unramified cusp maps to an unramified cusp at `P = gcd(p^∞, 𝔫)` | identification only |

- Previous review (it read `5556c3e`; this folder's text has not changed since, only HilbertModularForms and the description have): it had no finding. Its C01, C02 and C03 are not repaired and stand as C01–C03 above. Its C04 is repaired: the description no longer says HilbertModularForms "states nothing about Γ₁-level cusps" and now reads "Its 6.7 states the cusps and constant terms at every compact open level; at the level `K₁(𝔫)` in parallel weight at least 2 it identifies them with those of OrdinaryAutomorphicFormsAndModularityLifting 2.13", which the head shows. Its C05 and N02 stand in untouched text (C04, N03); its N01 is N01.
- The record: six layers at the merge base and at the head, none removed or retitled; the new ids 2.13–2.15 stand at the end of Layer 2. `Suggested.lean` is unchanged against `main`.
- Source locators checked against the text: DK-CT (3)–(15), Definitions 3.1–3.2, Theorem 3.3, Lemma 3.6, Corollary 3.7, (18)–(19), Definition 3.8, Proposition 3.9, Corollaries 3.10 and 3.12, (24), §3.5, Lemma 3.13, §4 p. 15, Definitions 4.1, 4.2, 4.4, Theorem 4.5, Remark 4.6, Theorem 4.7, (47), (49), §5 p. 25, Theorem 5.1, proof 2, (51); DK-BS §7.2.6 p. 46, §7.2.8 p. 47, (97) p. 48, §7.3 p. 49; Sil Definition 4.15 p. 17, Lemma 4.18 p. 18, Proposition 4.21 p. 20, Corollary 6.10 p. 27, Remark 6.12 p. 28. All at the stated number and printed page.
- Library declarations: 49 Tau Ceti names of §§2.13–2.15 located at Tau Ceti `f98bd9c` and `Module.End.maxGenEigenspace` at Mathlib `9a422c5`; statements opened: `slashFactor`, `cuspIdeal`, `cuspLevelIdeal` with their rescaling lemmas, `correctedE2`, `constantTermAt_correctedE2`, `constantTermAt_charEisensteinSeriesMF` and its `Raise` form, `constantTermAt_charE1MF`.
- Cross-roadmap citations resolved: 6, all on `main`. The dependency check prints `depcheck: 34 roadmaps, 173 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line; none of the three cited suppliers cites this roadmap.
- Automatic checks: all passed on this head. No file changes outside the pull request's three roadmap folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `declaration uses sorry` warnings (lines 39, 50, 75, 105) and no error. The change adds no declaration, so no signature or one-tactic probe was due.
- Overlap check: read ClassicalSerreModularity, GL2ModularityLifting, IntegralIwasawaTheoryPartII and PadicFamilies, and for the objects HilbertModularForms (at this head), NoncommutativeAndEquivariantIwasawa and IntegralIwasawaTheory. Owners: the parallel-weight `k ≥ 2` spaces, coefficients and Hecke operators are NoncommutativeAndEquivariantIwasawa §F.5's, cited; unnormalised constant terms for every congruence subgroup and compact open level, `F ≠ ℚ`, weight other than one, are HilbertModularForms §§2.5–2.6 and 6.7's, and its §6.7 takes the `Γ₁(𝔫)` enumeration, admissibility and normalised constants from §2.13 here and "does not enumerate them again"; the two-character constant terms at every cusp and the cuspidality criterion are here. The other four share nothing with the change.

Source independence: changed passages only; 12 passages compared with 3 sources (DK-CT Definitions 3.1, 4.1, 4.2 with its readings, 4.4, (15), §3.5, Theorems 4.5, 4.7, 5.1 and its second proof; DK-BS §7.3; Sil Proposition 4.21), none shared beyond what the mathematics forces (the conditions of admissibility, the formula for `P_𝒜`); §2.15's proof is organised differently from both of DK-CT's and covers every `J`. Largest share in the changed text: DK-CT. Arrangement not compared: the diff adds sections, no layer.

Research link: Layers 4–5 are the commutative algebra and conditional lifting theorems of Skinner–Wiles (1999, 2001). The new §§2.13–2.15 are Dasgupta–Kakde's constant terms of Hilbert Eisenstein series at all cusps and ordinary cuspidality criterion (arXiv:2010.00650, 2020), used in their proof of the Brumer–Stark conjecture (arXiv:2010.00657). Rests on the README and DK-CT §5.

## Not verifiable

- Dasgupta–Darmon–Pollack §2.1, named in §2.13 as the shared coefficient normalisation: not read; DK-CT §4 refers to it for the Eisenstein series.
- Shimura's `M_k(𝔫, K) = M_k(𝔫, ℚ) ⊗ K`, which DK-CT (5) cites and §2.13 asserts in weight one too: not read.
- The description's numerical tests of §2.14(d) over `ℚ`: not reproduced; the case of level 9 at the cusp `1/3` was recomputed by hand.

## Source issues

- **Error** in DK-CT at Theorem 4.7, (45), p. 24: the source says the weight-`k ≥ 2` constant term is depleted only at the primes of `J_{a₁}`; it should be depleted also at primes dividing both conductors but not `cond(χψ⁻¹)`, as its Theorem 4.5(1) gives at `m = 1` (quadratic `χ = ψ` mod 3, `k = 2`, cusp `1/3`: `−i√3/9`, not `−i√3/8`); affects a stated result.
- **Misprint** in DK-CT at Definition 4.4, p. 17: the source says both `J_m` and `J^c_m` consist of the primes `q | m` with `[A]` in `C_0(q, n)`; it should be `[A]` not in `C_0(q, n)` for `J^c_m`, as the proof of Theorem 4.5(2) uses; affects nothing.

## For the human reviewers

- none
