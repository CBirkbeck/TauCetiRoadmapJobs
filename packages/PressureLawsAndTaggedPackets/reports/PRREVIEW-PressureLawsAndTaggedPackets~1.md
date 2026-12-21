# Review of PressureLawsAndTaggedPackets (pull request #7656 at b527f10)

**Verdict:** needs changes

**Summary.** The README summary and the `Suggested.lean` module docstring state destruction under the world rules alone. Sections 5.2 and 5.8, and the library they follow, assume WAPI, which adds the tag rule that merging uses (R01). The other mathematics checked holds for every number field: Layers 3–4 were re-derived by hand and tested numerically, and the routes of 5.4 and 5.6 were followed step by step. Two corrections concern the merge order and one library pointer.

## R01 (P2) — The summary and the Lean docstring state destruction without the tag rule

**Why it matters.** The README summary says "Under the world rules, a setup over a number field satisfying the pressure laws, harvest and rebates has caps … and … turns the coarse input into calibration". The destruction bullet of the `Suggested.lean` module docstring says the same. Section 2.1 defines the world rules as clauses (i)–(ix). It defines the tag rule separately, and makes WAPI "the conjunction of the world rules and the tag rule". Sections 5.2 (`Coarse ⇒ Fade`) and 5.8 both assume WAPI. So the roadmap proves the calibration half only under the tag rule as well, and the summary asks for more than any section proves.

**How I know.** Step (2) of 5.2's route merges batches tagged at colours `σ_i`. Merging needs the tags to pass along `Carries`, which is exactly what the tag rule asserts. In OAI26lib, Analytic/DES/Merge.lean works under `[IsGalois ℚ K]` and `[Spectrum.WAPI]` (lines 41 and 110). It gets the tags of the paired desk by `PowerTag.carry` (lines 159–163). WAPI.lean keeps `TagRules` as a separate class (line 127, "Tag transport placeholder") and does not derive it from `Rules`. Caps (2.13) need only Laws and Rebates, so the caps half of the sentence is right.

**Smallest change.** In the summary, write "Under WAPI (the world rules and the tag rule, 2.1),". In the docstring, write "satisfying WAPI (the world rules and the tag rule, §2.1), the pressure laws, harvest and rebates".

## C01 — The merge order in the pull request description leaves out RankAndOrderOfVanishing (#7620)

The Conventions, 2.11, 3.8 and the supplier contracts cite RankAndOrderOfVanishing §4.1. That roadmap is not on main; the open pull request #7620 adds it. The description lists only "#3027 (VonNeumannAlgebras) → **this pull request** (#7656)". It also says "everything else named in the README is a consumer, not a prerequisite", which is false for RankAndOrderOfVanishing. Name #7620 in the merge-order block as a pull request that must merge first.

## C02 — The library pointer of 3.3 reads as covering every `K`, but OAI26lib proves it only for Galois `K`

Section 3.3 is stated "For every number field `K`" and ends "(OAI26lib: Analytic/Zeta/Mellin.lean.)". In that file, `moment_mellin` sits under `variable [IsGalois ℚ K]` (line 46) and has a closed form with one gamma factor type. Section 3.4 explicitly calls its pointers Galois-free, and 3.6 and 4.2–5.6 mark the Galois-only library results. Add ", for Galois `K`" to 3.3's pointer. The route given in 3.3 is general and correct.

## N01 — The OAI26lib reference names no commit

The `[OAI26lib]` entry gives the repository and folder but no commit or date. The paths and declarations cited in the README match openai/math at commit 25d68c0. The repository changes between commits, so pin the one consulted. Add the commit to the reference.

## Verified sound

| target | what was checked | values |
| --- | --- | --- |
| 1.11 edge, target | computed at refBand from the definitions | edge 0.318257; `target_ℚ(i)` 0.0988437; `target_ℚ` 0.050897 |
| 2.1 world rules | (ii), (iii) from the definition of Hit; WAPI.lean `Rules` clause by clause against (i)–(ix) | (ii), (iii) follow as claimed; all nine clauses match |
| 2.13 caps | covolume in Hartley coordinates; ball volume bound | `2^(−r₂)·abs(d)^(1/2)` times `2^(r₂)` gives `abs(d)^(1/2)`; `Γ(N/2+1) ≥ (N/(2e))^(N/2)` gives `(2πe)^(N/2)R^N` |
| 3.3 Mellin transform | integral per place with `u = e^(2y)` | real place `Γ_ℝ(s)/2`, complex place `Γ_ℂ(s)/4`; product `2^(−r₁−2r₂) = 2^(−n)` |
| 3.4 pole, reflection | `pole_K = 2^(r₁+r₂−n)hR/w`; inversion factor; `deg(J′,−y) = −deg(J,y)` | `ℚ(i)` 1/8; `ℚ(√2)` 0.440687; `ξ_ℚ(0) = ξ_ℚ(1) = 1/2` |
| 3.5 `Z(K)` ⇔ ERH | against Tau Ceti `ExtendedRiemannHypothesis` (`ZeroFreeRightOf (1/2)`) and the functional equation | equivalence holds for every `K` |
| 3.7 explicit formula, `ℚ` | re-derived from the Riesz contour; 30 zeros plus a tail bound | x = 0.5: RHS −0.046898, zeros −0.0457; x = 0.37: −0.0298 / −0.0296; x = 0.9: −0.0510 / −0.0517 |
| 3.7 limit `x → 0` | `S = 2 + γ − log 4π` against ZerosOfLFunctions §5.6 | `S/2 = 0.0230957 = Σ Re(1/ρ)` |
| 3.7 constant `D` | from the functional equation, every `K` | `n(log 2π + γ) − log abs(d) − EK`; with `log 2π` dropped, the `ℚ` value is off by 0.126 |
| 4.1 four-corner identity | factor `e^((j−i)(z−1/2))`; flash nonzero off `Re z = 0` | holds |
| 4.3 kernel = `2n·target` | `ℚ(i)` at refBand; ramps vanish for `a/b ≥ 1/2` | 0.395365 (series) vs 0.395375; `ℚ` gives 0.068232 ≠ 0.101793, so total complexity is needed |
| Worked example `ℚ(i)` | ramps from `(1 + i)` alone below norm 3 | `ramps(1/3) = (log 2)/6`; `arch₁(0.37) = −0.65895` in both forms |
| 4.4 zero criterion | sign of Landau's trailing coefficient; cases (a)–(c) | each direction holds; the lower bound needs no real zero, as stated |
| 5.4 shadow ⇒ `Z(ℚ)`, `Z(K)` | `t = {τ}` with `c = 0, 1, −1/n_K` | `c = 0` gives 4.4(b); `c = 1` and `c = −1/n_K` give the two bounds that 4.4(a) needs |
| 5.6 `H ≥ 0` | spectral energy on the line; nonnegative diagonals; harmonic weights | energy `a_N/H_N`; the exponential sums cancel at finitely many ordinates, the possible zero at `1/2` included |
| Scope, CAC §5.0 | weight `max(sinh((log(1/x) − u)/2), 0)` | zero side `−x^(−1/2)(x^z + x^(1−z) − 1 − x)/(2z(1−z))`, as stated |

- Read: all 44 numbered sections, the Conventions, Scope, contracts and References, and all 41 declarations of `Suggested.lean`.
- OAI26RHE: all 20 locators in the References match the printed pages. Lemma 3.130's coarse input (`t³ ≤ m ≤ 2e^(t/2)`, `0 < θ < e^(−5t)`) is as 2.11 describes.
- OAI26lib: the pointers of 1.11, 2.1–2.6, 2.9, 2.10, 2.12, 3.2–3.4, 3.7 and 5.3–5.5 were compared clause by clause. They match, apart from C02.
- Lean: the file elaborates with only 8 `sorry` warnings. A one-tactic probe (`rfl`, `simp`, `norm_num`, `infer_instance`) closes none of the 8. The Tau Ceti names used exist at the pin.
- Filed text: none found.
- Downstream use: no roadmap on main or in an open pull request cites this one. The planned Parts II and III are named only as consumers of 2.1, 2.5–2.8 and 2.10–2.12.
- Overlap check: I read ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, RiemannHypothesisStatementsAndConsequences, GeneralizedRiemannHypothesisFromWindowBounds, ZerosOfLFunctions, LFunctions, ClassicalArithmeticCompletion and PositivityOfDirichletSeriesWithKernels. The shared objects (`P(σ)`, the Riesz formula, the entire completion, Landau's theorem, admissible weights) are cited to their owners. No other roadmap defines glass functions, four-corner kernels, shadows or tagged packets.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 2.11, 3.8 | RankAndOrderOfVanishing §4.1 | open #7620 at 8f1df4a | yes: `P(σ)` with one constant on `[1, ∞)`; (b) RH ⇒ `P(1/2)` | not on main; C01 |
| 3.1, 3.4 | LFunctions §1.2 | main | yes: theta inversion, one parameter per place, complex places counted once | |
| 3.4 | LFunctions §3.5 | main | yes: completed Dedekind zeta, residue, functional equation | |
| 3.4, 3.5 | ZerosOfLFunctions §0.2 | main | yes: entire completion, nonvanishing at cleared poles, orders | |
| 3.5 | RiemannHypothesisStatementsAndConsequences §§9.3, 9.5 | main | yes: ERH and its Records bullet | |
| 3.6 | ZerosOfLFunctions §§5.6a, 6.5 | main | yes: closed strip, summability of `m_ρ/(1+(Im ρ)²)`, no zero on `Re s = 0, 1` | |
| 3.7 | ZerosOfLFunctions §§1.4, 5.6 | main | yes: digamma at `1/2`, `1`; `Σ Re(1/ρ) ≈ 0.0230957` | |
| Scope (3.7) | RiemannHypothesisStatementsAndConsequences §8.4a | main | yes: first Riesz explicit formula | |
| Scope (3.7) | ClassicalArithmeticCompletion §5.0 | main | yes: explicit formula for admissible weights | |
| Scope (4.4) | PositivityOfDirichletSeriesWithKernels §§6.3, 6.4 | main | yes: one-sided Landau theorem | |
| Scope | GeneralizedRiemannHypothesisFromWindowBounds §§5.1, 5.2 | main | yes: GRH for Dirichlet L-functions; `RiemannHypothesis` as a target | |
| Scope | AnalyticNumberTheoryPartI §2.42 | main | yes: ERH for abelian `K` from RH and GRH for Dirichlet L-functions | |

## Not verifiable

- ClassicalArithmeticCompletion §5.0 could not be read at the head of #3027, which goes first in the merge order. Only main's text was compared.
- The OAI26lib file that defines `PowerTag.carry` (Sharp/Protocols/Batches.lean) is not in the source cache. R01 rests on Merge.lean's use of it and on WAPI.lean.
- 2.13, 5.2, 5.5 and 5.8 were compared with the library by statement and step list, not re-derived.

Automatic checks set aside as false positives: `Shadow.height_nonneg` and `Shadow.zerosOnLine`, reported as found nowhere, are this roadmap's own `Suggested.lean` declarations.

## Source issues

- none

## Filed text

Filed text: none found.

Source independence: OAI26RHE and OAI26lib have one author, and the library formalises the manuscript's route. Layers 3–4 were checked against classical facts (Hecke–Tate theta inversion, the Riesz explicit formula, Landau) as formalised in Tau Ceti.

Research link: OAI26RHE §3.6 (pp. 242–286), the merge inequality and calibration route toward `Z(K)` for Galois totally complex `K`. Here it is recast as the measure form of `ξ_K`, the zero criterion and shadows.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published, personal and fit tests for OAI26RHE and OAI26lib. Both are openai/math RankCircuits work built on arithmetic tensor geometry: OAI26RHE line 808 and reference [AR]. Field: analytic number theory. The all-`K` forms of Layers 3–5 rest on classical results that Tau Ceti formalises.

## For the human reviewers

- `Suggested.lean`'s `Shadow`, `down` and `Amount` follow the signatures of OAI26lib's Analytic/DES/Shadow.lean and Fade.lean. The cached RankCircuits files carry no licence header, so confirm the licence of openai/math.
- RankAndOrderOfVanishing (#7620) must merge first. The operator's merge order lists it under its former name, RankAndOrderOfVanishingForRationalEllipticCurves, below this roadmap, so the dependency check does not see the edge.
