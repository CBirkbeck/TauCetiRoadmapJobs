# Review of GrossZagierAndArithmeticHeights (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 145 lines changed since `279a23c`. The pull request's own part of them is the repair of the previous review's small correction: `Suggested.lean` no longer restates the rational extension of the canonical height, and §0.2 names the six Tau Ceti declarations that realise it; all six exist at the pin with the statements §0.2 gives. The rest of the change (the generated `STATUS.md` and `PROGRESS.md`, `metadata.toml`, other README lines) came with the merge of `main`. There are no findings and no small corrections; one format note on untouched text is carried. Nothing is left for a human to decide.

## N01 — Untouched text: §7 (README lines 2900, 2923 and the contract row at line 5486) writes `SerreTate.homCriterion` in code font, but nothing at the pins declares it

It is a name AbelianSchemesAndArithmeticModuli A4.10 proposes in prose, so a reader who searches the pinned libraries for it finds nothing. "The Hom criterion of AbelianSchemesAndArithmeticModuli A4.10" without code font would make clear that it is not a declaration. Carried from the previous review; this pull request neither changes nor affects the passage, so it is for a separate pull request.

## Previous findings

- The previous report (of `279a23c`) had no finding R01, R02, …: nothing to repair.
- C01 of that report — repaired: `Suggested.lean` "declares nothing"; §0.2 ends with "*In Tau Ceti:* `WeierstrassCurve.Affine.canonicalHeightRat`, … `neronTatePairingRat`", and keeps its statement, outline, API bullets and Checks.
- N01 of that report — not repaired: carried as N01 above, on text that is not the pull request's.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §0.2 with its new *In Tau Ceti:* line (README line 285) | q = 1, 1/2, 2; torsion P; the six names at the pin | pin `canonicalHeightRat_tmul`: q²·h_x(P), so 1 ↦ h_x, 1/2 ↦ h_x/4, 2 ↦ 4h_x; README Checks give the same; torsion: 1 ⊗ P = 0, value 0 | agree; all six names declared in `CanonicalHeight/Rational.lean` |
| §0.2 headline against pinned `canonicalHeightRat_exists_unique` | binders and body | pin: Field F, AdmissibleAbsValues, DecidableEq, IsElliptic; `∃! q : QuadraticMap ℚ (ℚ ⊗[ℤ] W.Point) ℝ, ∀ P, q (1 ⊗ₜ P) = P.canonicalHeight`; README: same | identical |
| "the same holds for the pairings B_x" against `neronTatePairingRat` | (a ⊗ P, b ⊗ Q) | pin: `liftBaseChange ℚ (neronTatePairing W)`, value a·b·B_x(P,Q); diagonal a = b, P = Q: a²·h_x(P) | extension of B_x, consistent with h_ℚ |
| §9.7 (lines 5104, 5108): `|a_p| < p + 1` from EllipticCurves §3.4 | p = 2, 3, 5 | 2√p = 2.83, 3.46, 4.47 against p + 1 = 3, 4, 6 | strict; citation resolves |

The rows of the previous review for untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §9.7 (line 5104) | EllipticCurves §3.4 | yes, heading "3.4 The Hasse bound" at this head | yes: `#E(𝔽_q)` within `2√q` of `q + 1` | §3.4 is a section this pull request numbers |
| §9.7 *Needs:* (line 5108) | EllipticCurves §3.4 | yes | yes | as above |
| §9.7 (lines 5104, 5108) | AutomorphicGaloisRepresentations §4.2 | yes, heading "4.2 Hilbert Ramanujan–Petersson" | yes: `|t_v| ≤ 2q_v^((w+1)/2)`, F = ℚ, w = 0 | |
| §4.7 | AutomorphicLFunctionsAndLocalFactors AL.2 (GL₂ newvectors) | yes, "AL.2.2 GL₂ newvectors" | yes: AL.2.2.5 is the `K₁(p^c(π))`-fixed Whittaker vector with `W(1)=1` | untouched *Needs:* line; only a source locator of 4.7 changed |
| §4.7 | AutomorphicLFunctionsAndLocalFactors AL.3 | yes, "Layer AL.3: Rankin–Selberg theory and function-field factors" | yes: AL.3.1 Whittaker realizations, AL.3.2–3.3 the local integrals and factors | a whole layer is named; untouched line |
| §6.19b | QSeriesPartitionsAndMockModularForms §8.2 | yes, "8.2 holomorphic-weight differential operators" | yes: `R_k=2i∂τ+k/y`, `A_k→A_(k+2)` | section came with the merge of `main` |
| §6.19b | QSeriesPartitionsAndMockModularForms §8.3 | yes, "8.3 harmonic weak Maass spaces" | yes: `H_k(Γ,ρ)` and `H_k⁺` as the preimage of cusp forms under ξ_k |  |
| §6.19b | QSeriesPartitionsAndMockModularForms §8.5 | yes, "8.5 Weil Fourier parts and the xi kernel" | yes: F⁺+F⁻ for every k∈½ℤ, k≠1 (k = 1 − p/2 − 2j ≤ ½); vanishing of the n≥0 nonholomorphic coefficients on H⁺; `ρ_L(T)e_h=e(Q(h))e_h` in its conventions |  |
| §6.19b | MetaplecticAutomorphicForms §4.5 | yes, "4.5 Adelic Weil representation" | yes: the oscillator action on `S(X(𝔸))`, descending to `Mp(W)(𝔸)` |  |
| §6.19b | MetaplecticAutomorphicForms §4.7 | yes, "4.7 Finite Weil representation" | yes: ω_L on ℂ[L∨/L], ρ_L its conjugate, T acting by `exp(2πiq(μ))` in ρ_L: the sign 6.19b uses |  |
| §6.19b | MetaplecticAutomorphicForms §5.1 | yes, "5.1 Theta kernel" | yes: `θφ(g)=Σ_x(ω(g)φ)(x)` with its automorphy |  |
| §6.20a | ShimuraVarieties §§0.5, 2.3, 2.7, 2.8, 6.7 and 8.1 | yes, all six: "0.5 Finite analytic component decomposition", "2.3 Analytic automorphic graded ring", "2.7 Baily–Borel algebraization", "2.8 Koecher principle and boundary codimension", "6.7 Canonical models of abelian type", "8.1 Canonical algebraic level tower" | yes: components `Γ∖D′⁺`, Baily–Borel for projectivity, the canonical model of the GSpin tower | only `§6.19b;` was added to this *Needs:* line |
| §6.20a | QSeriesPartitionsAndMockModularForms §8.5 | yes | yes: ρ_L and the coefficients of vector-valued forms | as above |
| §6.20a | ArithmeticLocallySymmetricSpaces ALS.5b.1 and ALS.5b.4 | yes, "ALS.5b.1 Betti, de Rham and relative Lie algebra cohomology in characteristic zero", "ALS.5b.4 The automorphic comparison and Franke's input" | yes: the Betti–de Rham–(𝔤, K) comparison for neat K and the automorphic comparison |  |
| §6.20a | AutomorphicSpectralTheory §§5.10, 5.12 and 5.14 | yes, "5.10 Franke ordinary-cohomology comparison", "5.12 Franke–Schwermer cuspidal-support decomposition", "5.14 Kostant weights in proper cuspidal-support cohomology" | yes: cohomology in terms of automorphic representations (Matsushima in the cocompact case) |  |
| §6.20a | AutomorphicFormsOnReductiveGroups §5.4 | yes, "5.4 Vogan–Zuckerman modules in every degree" | yes: the `A_𝔮(λ)` and their (𝔤, K)-cohomology by degree |  |
| §6.20a | ComplexKahlerGeometry §§4.5 and 6.3 | yes, "4.5 Holomorphic Picard groups and the exponential comparison", "6.3 Compact Kähler Hodge theory" | yes: Pic through the exponential sequence, and the Hodge decomposition of H¹ and H² |  |
| §6.20a | ComplexComparisonPartII §C1.9 | yes, "C1.9 Projective and proper coherent GAGA" | yes: coherent analytification is an equivalence on a closed subscheme of `P^r_ℂ` |  |
| §6.20a | MetaplecticAutomorphicForms §§4.5 and 5.1 | yes | yes, as for 6.19b |  |
| §6.20a | SchemeAndStackFoundations §§5.1 and 5.3 | yes, "5.1 Rational equivalence, Chow groups and the divisor class comparison", "5.3 The first Chern class" | yes: CH¹, its comparison with Pic, and c₁ |  |
| §6.79 | MetaplecticAutomorphicForms §§4.5 and 4.6 | yes, "4.5 Adelic Weil representation", "4.6 Adelic choice compatibility" | yes: §4.6 gives the isomorphic oscillator model under a change of polarization | section came with the merge of `main` |
| §6.79 | GeometryOfNumbersAndQuadraticArithmetic §4.3 | yes, "4.3 Oppenheim and Duke" | yes: its coefficient bridge proves the triple product for `0<|q|<1`, `x≠0`, the range ϑ₁ needs on ℍ | stated there as an intermediate of `jacobi_product_specialization` |
| §6.79 | AnalyticNumberTheoryPartI §2.1b | yes, "2.1b The level-one nonholomorphic Eisenstein series" | yes: `completed_eisenstein_fourier` with constant terms `Λ(2s)y^s+Λ(2−2s)y^(1−s)` and the continuation with its residues |  |

- Change since `279a23c`: README 80 lines, `Suggested.lean` 25, `STATUS.md` 32, `PROGRESS.md` 7, `metadata.toml` 1. Against the merge base the folder's change is 33 lines: §0.2 (two passages), §9.7 (two citations), and `Suggested.lean`; 0 headings and 0 layers removed, renamed or added; 1 Lean declaration removed (proved at the pin, named in §0.2).
- Library declarations opened at the Tau Ceti pin `f98bd9c`: 7 in `TauCeti/AlgebraicGeometry/EllipticCurve/CanonicalHeight/Rational.lean` (`canonicalHeightRat`, `canonicalHeightRat_tmul`, `eq_canonicalHeightRat_iff`, `canonicalHeightRat_exists_unique`, `canonicalHeightRat_nonneg`, `neronTatePairingRat`, `neronTatePairingRat_tmul`) and `neronTatePairing` in `CanonicalHeight/Basic.lean`.
- Cross-roadmap citations resolved: 2 in the pull request's own changed text (EllipticCurves §3.4, AutomorphicGaloisRepresentations §4.2) and 20 more on the *Needs:* lines of the sections the change since `279a23c` touches (4.7, 6.19b, 6.20a, 6.79), all at this head; every cited section exists and states what is used.
- Source locators checked against the text: 0. No target of the seeded sample (2.11, 3.4, 4.3, 4.7, 5.6, 6.26, 6.28, 6.35, 6.55, 7.21, 7.35, 7.36, 7.55, 7.58, 9.15) lies in a changed passage, and the changed passages add no locator.
- Overlap check: read HeegnerPointEulerSystems, GrossZagierAndArithmeticHeightsPartII, ModularIwasawaMainConjectures, RankOneConverse, MetaplecticAutomorphicForms; nothing shared in the changed text. No cited id is dropped or defined only by an open revision; the one other open pull request that changes this folder conflicts with this one only in another folder, and the description states that whichever merges second is rebased.
- Automatic checks at this head all pass. Dependency check: `depcheck: 117 roadmaps, 557 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. `Suggested.lean` elaborates with no message at all (it declares nothing, and no `TauCeti.*` import remains).
- Changes outside the folder against `main`: 91 READMEs and 15 `Suggested.lean` files, each in a folder the pull request carries as its own, and the fingerprint-change record.
- Pull request text: "GrossZagierAndArithmeticHeights: `Suggested.lean` drops its one theorem, which the pin proves, and declares nothing; §0.2 names the pinned declarations" holds at this head; "91 READMEs and 15 `Suggested.lean` files" matches the count. The §9.7 citations fall under "Citations … name that section". No section, layer or supplier of this folder is removed or added.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Filed text: none found.

Source independence: changed passages only; the pull request's changed passages are a line of declaration names, two section citations and a module docstring, with no source locator, so 0 passages were compared with 0 sources, none shared. Largest share gz86, as in the previous review. Contents not compared, because no layer is added, removed or reordered.

Research link: the roadmap builds the Gross–Zagier formula on modular curves (Gross–Zagier 1986) and on quaternionic Shimura curves (Yuan–Zhang–Zhang 2013), the explicit forms of Cai–Shu–Tian 2014, and the weight-two anticyclotomic p-adic formulas of Bertolini–Darmon–Prasanna 2013 and Brooks 2015 used by Jetchev–Skinner–Wan 2015; this rests on the README's summary and references.

Scope: mainstream mathematics — number theory; headlines in Gross–Zagier, Invent. Math. 84 (1986), Bertolini–Darmon–Prasanna, Duke Math. J. (2013), Brooks, IMRN 2015 no. 12 (venues read on the texts' first pages); Yuan–Zhang–Zhang, Annals of Math. Studies 184, Princeton 2013 (from the README's reference, text not held). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made at this head, so the kinds the pull request's record gives for this folder's two changed sections were not checked.
- Yuan–Zhang–Zhang's book is cited by locator only (no text held), so its venue in the `Scope:` line is the README's own reference entry.

## Source issues

- none

## For the human reviewers

- none
