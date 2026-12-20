# Review of ShalikaModelsAndPadicLFunctions (pull request #7238 at 957ceed)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no finding remains. §2.5 now cites AutomorphicGaloisRepresentationsPartII §AG2.3.2 for the split CM base change and derives the two hypotheses that section asks for (`π^∨ ≅ π ⊗ η⁻¹` and `η_v(−1)` independent of the real place); both derivations were recomputed and hold. The new Gauss-sum conversion and the comparison with Tate's epsilon factor in §2.4 were recomputed from the definitions and agree. There are no small corrections and no format notes; one question on unpublished sources stays with the human reviewers.

## Previous findings

- R01 — repaired: §2.5 reads "use AutomorphicGaloisRepresentationsPartII §AG2.3.2 to choose a quadratic CM extension K/F split at v with cuspidal base change", lists §AG2.3.2 on its `*Needs:*` line, and derives `π^∨ ≅ π ⊗ η⁻¹` from GR Proposition 3.1.4.
- C01 — repaired: `metadata.toml` has `core = true` after the topic.
- C02 — repaired: §0.1 reads "Jacquet–Rallis and Nien for trivial η_v, as cited in GR Remark 3.8.2, and Chen–Sun Theorem A for general η_v at every place".
- C03 — repaired: §0.3 reads "Use the critical branching functionals jointly normalized as in BDW Definition 5.10", with the value (−1)^(dnj) at the unipotent matrix.
- N01 — repaired: the totally positive units are in a code span.
- N02 — repaired: §2.4 displays `τ(χ_v,ψ_v) = q_v^(c_v/2) χ_v(ϖ_v)^(−c_v−δ_v) 𝔤(χ_v⁻¹,ψ_v)` and has a Check at `F_v = ℚ_p`, `c_v = 1`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 local uniqueness credit | Chen–Sun Theorem A; its introduction | Theorem A: Hom of the Shalika subgroup at most one-dimensional for every character, every local field of characteristic 0; trivial restriction to the diagonal is Jacquet–Rallis | agrees | none |
| 0.3 joint normalization | BDW Lemma 5.8, Notation 5.9, Def. 5.10, Remark 5.13 | value of the dual branching vector at `(1 1; 0 1)` is (−1)^(dnj) times one generator of the `det^w` line, same for all j; sign due to ξ | agrees | none |
| 2.4 conversion to the unitary Gauss sum | general c > 0, δ; c = 1, δ = 0, χ(p) = 1 | `τ = q^(c+δ/2) χ(ϖ)^(−c−δ) ∫ χψ du`, `𝔤(χ⁻¹,ψ) = q^((c+δ)/2) ∫ χψ du`: ratio `q^(c/2) χ(ϖ)^(−c−δ)`. Check: τ = Σ_u χ(u)ψ(u/p) = √p·𝔤 | agrees | none |
| 2.4 Tate epsilon factor | s = 1/2, s = 0; direct integral over `ϖ^(−c−δ)O^×` | AL.1.3.5(ii) at ω = χ⁻¹: `χ(ϖ)^(−c−δ) q^((1/2−s)(c+δ)) 𝔤 = q^(−sc+(1/2−s)δ) τ`; s = 1/2: `q^(−c/2)τ`; s = 0, unit volume: `q^(δ/2)·q^(δ/2) τ = q^δ τ`; direct integral `q^(c+δ)(1−q⁻¹)∫χψ d×u = q^δ τ` | agrees | none |
| 2.4 Weil-side character | x = ϖ | `rec_arith(x) = rec_geom(x⁻¹)`: `r(rec_arith x) = χ⁻¹(x⁻¹) = χ(x)`; Deligne §2.3 matches uniformizers with geometric Frobenius; ClassFieldTheory §7.1 `artinMap` sends ϖ to arithmetic Frobenius | agrees | none |
| 2.5 essential self-duality and parity | GR (3.4.1), n = 1 | summands `D(ℓ_i)|det|^(w/2)`, ℓ_i distinct: `φ_i^∨ ⊗ η` has weights ±ℓ_i, so pairs with φ_i only; alternating on a plane gives `det φ_i = η_v = sgn^(ℓ_i+1)|·|^w`; `ℓ_i ≡ 1−w (mod 2)`, so `η_v(−1) = (−1)^w` for every v | agrees | none |
| 2.5 split CM base change | hypotheses of §AG2.3.2 and §AG2.5.3 | §AG2.3.2 needs regular algebraic cuspidal, `π^∨ ≅ π⊗χ⁻¹`, `χ_v(−1)` constant: all derived; it gives K split at v, cuspidal base change, restriction = CM member; §AG2.5.3 needs CSD cuspidal over CM, supplied by §AG2.2.3 | hypotheses covered | none |

The rows for untouched statements stand as in the previous review, of `897992e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AutomorphicFormsOnReductiveGroups §§3.4, 4.2 | yes | yes | unchanged line |
| 0.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes | yes | unchanged line |
| 0.3 | ArithmeticLocallySymmetricSpaces §§ALS.0.12, ALS.5a.3, ALS.5b.5–ALS.5b.6 | yes | yes | unchanged line |
| 0.3 | PeriodsAndSpecialValues §§PS.0.3, PS.1.3 | yes | yes | unchanged line |
| 1.2 | ArithmeticLocallySymmetricSpaces §§ALS.0.12, ALS.1.4, ALS.3.5, ALS.3.8–ALS.3.9, ALS.5a.3 | yes | yes | unchanged line |
| 1.2 | ClassFieldTheory §13.1; AdelicAlgebraicGroups §4.2 | yes | yes | unchanged line |
| 2.4 | LocallyAnalyticDistributions §§2.1–2.3, 3.3 | yes | yes | unchanged |
| 2.4 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.4–AL.1.3.5 | yes | yes | Gauss integral with self-dual measure; (ii) `ε = ω(ϖ^(ν+c)) q^((1/2−s)(ν+c)) 𝔤(ω,ψ)` |
| 2.4 | ClassFieldTheory §7.1 | yes | yes | absolute Artin map, arithmetic on uniformizers; geometric variant by inversion |
| 2.5 | PadicFamilies §§2a.8–2a.14, 2a.17 | yes | yes | unchanged |
| 2.5 | AutomorphicGaloisRepresentationsPartII §§AG2.2.3, AG2.3.2, AG2.4.1, AG2.5.2–AG2.5.3 | yes | yes | §AG2.3.2: S-general quadratic CM extensions split at chosen places, cuspidal base change, restriction to K is the polarized CM member |
| 2.5 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | unchanged |

- Source locators checked against the text: 11 (Chen–Sun Theorem A; BDW Definition 4.2, Notation 5.9, Definition 5.10, Remark 5.13; GR Proposition 3.1.4, (3.4.1), the appendix; Deligne §2.3, §3.3, Théorème 4.1), all at the cited number.
- Cross-roadmap citations of the changed sections resolved on main: 12 groups, all present; the three new ids (§AG2.3.2, §AL.1.3.5, ClassFieldTheory §7.1) state what is used.
- Dependency check: `depcheck: 53 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` is unchanged and elaborates with no message.
- Automatic checks: every check passed.
- No change outside the roadmap folder; the title and description still describe the head.

Overlap check: read AutomorphicLFunctionsAndLocalFactors, PadicFamilies, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (the new epsilon-factor comparison cites §AL.1.3.5 and states only the conversion of this roadmap's own Gauss sum; no open pull request changes this roadmap or drops a cited id).

Source independence: changed passages only: 6 passages compared with 4 sources (BDW, GR, Deligne, Chen–Sun), none shared beyond formulas and standard names; largest share BDW, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the targets are the theorems of Grobner–Raghuram (2014), Dimitrov–Januszewski–Raghuram (2020) and Barrera Salazar–Dimitrov–Williams (2026) on critical values and p-adic L-functions for GL₂ₙ with Shalika models, continued by Barrera Salazar–Dimitrov–Graham–Jorza–Williams (2025); from the sources read.

Scope: mainstream mathematics — number theory; headline targets in Amer. J. Math. 136 (2014) and Compos. Math. 156 (2020), both read in BDW's bibliography, and Adv. Math. 486 (2026) and J. Assoc. Math. Res. 3 (2025), both verified through Crossref; no cited author is the pull request's author; built on roadmaps on main. The change adds no target; its one new source is Deligne, Springer Lecture Notes in Mathematics 349 (1973).

## Not verifiable

- Deligne §3.4, the displayed formulas (3.4.3.1)–(3.4.3.2): not legible in the text read; the ramified formula was checked against the direct integral over `ϖ^(−c−δ)O^×` instead.
- Chen–Sun: the arXiv version was read, not the published one; the theorem's letter is the one GR Remark 3.8.2 cites.
- FJ, JS, Sun (Duke 2019), Barrera Salazar–Williams, Chenevier, Bellaïche–Chenevier, Jacquet–Rallis, Nien: as in the previous review, not read; the passages citing them are unchanged apart from the wording of §0.1.

## Source issues

- none

## For the human reviewers

- The archimedean factor of §2.4 rests, through BDW Theorem 5.17, on Jiang–Sun–Tian (arXiv:1909.03476) and Geng (arXiv:2501.11917), which the README now labels as arXiv preprints; a Crossref search found no published record of the first.
