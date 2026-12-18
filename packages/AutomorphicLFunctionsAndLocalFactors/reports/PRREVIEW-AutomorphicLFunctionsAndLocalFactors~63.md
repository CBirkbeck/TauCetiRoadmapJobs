# Review of AutomorphicLFunctionsAndLocalFactors (pull request #7167 at 01b395a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `7920d6c`. I recomputed every changed statement of AL.1 against AnalyticNumberTheoryPartII §5.3j and ArithmeticGaloisRepresentations §2.7 as this pull request revises them: the unit mass 1 of `O^×`, the evaluations of `1_O` and `ω⁻¹1_(O^×)`, the transform `q^(−ν/2)1_(P^(−ν))` and `ε=χ(ϖ^ν)q^((1/2−s)ν)`. All of them hold, and the change also makes "at completions of number fields it is §5.3j's local zeta integral" (AL.1.1.2) true at places with nontrivial different. There is no finding. Two small corrections do not block: a Check of AL.1.2.1 that names no computed value, and the "Tate's notation" sentence of AL.1.1.2, which has lost its warning about Tate's measure. There are no format notes. One question goes to the human reviewers: the pull request commits two regenerated goal lists that lie outside the roadmap folders.

## C01 — The ν=1 Check of AL.1.2.1 says that dropping `q^(−1/2)` "loses the different" but gives no computed value, so it does not show what goes wrong

In the second Check of AL.1.2.1 (line 593), the transform `q^(−1/2)1_(P^(−1))` is right. "Dropping the factor `q^(−1/2)` loses the different" names no value. Without the factor, the transform is `1_(P^(−1))`, and `z(1−s,ω⁻¹;1_(P^(−1)))=Σ_(n≥−1)(ω(ϖ)⁻¹q^(s−1))^n=ω(ϖ)q^(1−s)L(1−s,ω⁻¹)`, so the functional equation gives `ε=ω(ϖ)q^(1−s)` in place of `ω(ϖ)q^(1/2−s)`. The different is still visible in the support `P^(−1)`. A version that tests something would end "…and dropping the factor `q^(−1/2)` would give `ε=ω(ϖ)q^(1−s)` instead of `ω(ϖ)q^(1/2−s)`".

## C02 — "In Tate's notation, … `z(s, ω; f) = ζ(f, ωω_s)`" (AL.1.1.2, line 482) no longer says that Tate's own `d^×α` gives `O^×` the volume `N𝔡^(−1/2)`

The change deletes the only sentences that said this ("Tate instead gives `O^×` the volume `N𝔡^{−1/2}`", in the hypothesis paragraphs of AL.1.2.1 and AL.1.2.3 at the merge base). A reader who compares z with Tate's ζ at a place with nontrivial different will find `z=N𝔡^(1/2)ζ`. Take the place of `ℚ(i)` above 2, where `N𝔡=4`: `z(s,1;1_O)=(1−2^(−s))⁻¹`, and the same formula built on the self-dual measure gives half of that value (§5.3j's last Check at this head computes the unit mass `1/2`). A clause would settle it: "with the measure above in place of Tate's, which gives `O^×` the volume `N𝔡^(−1/2)`".

## Verified sound

Previous findings: the previous report was written for another pull request's head and had no finding and no small correction. Its format note and its deferred item concern text that this change does not touch.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (line 41) | AnalyticNumberTheoryPartII §§5.3g, 5.3j | yes, at this head | yes | §5.3j: `d^×x_v=(1−q_v^(−1))^(−1)dx_v/|x|_v`, `dx_v(O_v)=1`, so `O_v^×` has mass 1 at every finite v |
| AL.1.1.2 hypotheses | AnalyticNumberTheoryPartII §5.3j | yes | yes | ℝ: `dx/|x|`; ℂ: `2dxdy/|z|_ℂ`, which is AL's twice-Lebesgue `dx/|x|` with `|x|=xx̄` |
| AL.1.1.2 | AdelicAlgebraicGroups Layer 0 (§0.1 *local-haar-character*; §0.4, normalized Haar measure on the ideles) | yes, at this head; §0.1 untouched by the change | yes | §0.1: unique `μ_E(O)=1`, modulus `q^(−v(a))`, every nonarchimedean local field, `𝔽_q((t))` included; §0.4: `d^×x=(1−q⁻¹)⁻¹dx/|x|`, `O_v^×` mass 1, as AL |
| AL.1.2.1 | ArithmeticGaloisRepresentations §2.7, Standard-test-function evaluations, `finiteStandardEvaluation` | yes; anchor `#standard-test-function-evaluations` at this head | yes | for `F_v/ℚ_p` finite and c=0: `f_ω=1_(O_v)`, `z=L`, `f̂_ω=q^(−ν/2)1_(ϖ^(−ν)O_v)` |
| AL.1.2.1 hypotheses | AnalyticNumberTheoryPartII §5.3j | yes | yes | as above |
| AL.1.2.3 | ArithmeticGaloisRepresentations §2.7, `finiteStandardEvaluation` | yes | yes | c≥1: `f_ω=ω⁻¹` on `O_v^×`, `z=1`, `f̂_ω` supported on `ϖ^(−ν−c)O_v^×` |
| AL.1.2.3 hypotheses | AnalyticNumberTheoryPartII §5.3j | yes | yes | as above |
| AL.1.3.2 | AnalyticNumberTheoryPartII §5.3g, local Fourier transform and inversion | yes | yes | positive kernel `ψ_v(xy)`, self-dual `dx_ψ`, `f̂̂(x)=f(−x)`, `vol(L)vol(L^⊥)=1`; every nontrivial `ψ_v(a·)` covered through the pairing `aB` |
| AL.1.3.2 | ArithmeticGaloisRepresentations §2.7, Arithmetic character constants (`#local-constant-gauss-sum`) and Standard-test-function evaluations | yes; both anchors resolve at this head | yes | any finite `K/ℚ_p`, any nontrivial ψ: unramified `ε=ω(ϖ^ν)q^((1/2−s)ν)`; ℚ₃ quadratic `−i·3^(1/2−s)`, and `−i·3^(1−2s)` for `ψ(3·)`, as AL's Checks |
| Supplier table, standard-function row (line 2387) | ArithmeticGaloisRepresentations §2.7 | yes | yes | the finite functions carry no `q^(ν/2)`; the complex ones carry `π⁻¹` |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: finite-place `d^×x` gives `O^×` volume 1, as §5.3j does | `ℚ(i)` above 2 (`q=2`, `N𝔇=4`); `ℚ_p` | §5.3j at head: `2·dx(O^×)=2·(1/2)=1`; AL: 1. Old §5.3j: `2·(1/4)=1/2`. `ℚ_p`: `(1−p⁻¹)⁻¹(1−p⁻¹)=1` | agree | none |
| AL.1.1.2: measures are §5.3j's | ℝ, `e^(−πx²)`; ℂ, `e^(−2π|z|²)`; finite, `1_O` | ℝ: `Γ_ℝ(1)=π^(−1/2)Γ(1/2)=1`; ℂ: `(2π)^(1−s)Γ(s)=1` at s=1; finite: `(1−tq^(−s))⁻¹` | same values in AL's Checks and §5.3j's Checks | none |
| AL.1.2.1: `f_ω=1_O=f^o`, `⟨z₀,1_O⟩=1` | ω unramified, `ω(ϖ)=t` | `z=Σ_(n≥0)(tq^(−s))^n=L`; `1_O−1_P=1_(O^×)`, `∫_(O^×)d^×x=1`; (3.5): `z−tq^(−s)z=z/L` | true | none |
| AL.1.2.1, Check ν=1 | `vol_ψ(O)=q^(−1/2)`, `O^⊥=P^(−1)` | `f̂=q^(−1/2)1_(P^(−1))`; without the factor, `ε=tq^(1−s)` instead of `tq^(1/2−s)` | true; wording vague | C01 |
| AL.1.2.3: `f^o=ω⁻¹1_(O^×)` has value 1 | ω ramified, any ν | `∫_(O^×)1 d^×x=1`; built on `dx_ψ` at ν=1: `(1−q⁻¹)⁻¹q^(−1/2)(1−q⁻¹)=q^(−1/2)`, which is `3^(−1/2)` at q=3 | true | none |
| AL.1.3.2, first Check | unramified χ, ν=0, 1, 2 | `q^(−ν/2)Σ_(n≥−ν)(χ(ϖ)⁻¹q^(s−1))^n=χ(ϖ)^ν q^((1/2−s)ν)L(1−s,χ⁻¹)`, so ε is 1, `χ(ϖ)q^(1/2−s)`, `χ(ϖ)²q^(1−2s)` | true; matches §2.7's Check at ν=1 | none |
| Supplier table row, "finite evaluations directly" | §2.7 at head | finite `f_ω` unscaled; complex `f_(a,b)=π⁻¹z^a z̄^b e^(−2π|z|²)` against Kudla's `z^a z̄^b e^(−2π|z|²)`: ratio π | true | none |
| AL.1.1.2, "In Tate's notation" (untouched; affected) | `ℚ(i)` above 2, `f=1_O`, ω=1 | this measure: `(1−2^(−s))⁻¹`; the one built on the self-dual measure: `(1/2)(1−2^(−s))⁻¹`; ratio `N𝔡^(1/2)=2` | ambiguous now | C02 |
| AL.3.5.1, Check for the theta-Mellin formula (seeded; untouched) | point mass, n=2, `|det g|=3`, `θ₀=5`, `|a|=2`, η=1, s=1 | `3·5·2^(2·1)=60`; without n, `3·5·2=30`; Cogdell §1.1.3, p. 4: `|det g|^s∫Θ′(a,g)|a|^(ns)η(a)d^×a`, Re s>1, η unitary | true; source supports it as stated | none |

- Source locators read against the text: 1 (Cogdell, Columbia lectures, §1.1.3, printed pp. 4–5, the seeded sample; CogdellColumbia lines 251–290).
- Supplier sections opened at this head: AnalyticNumberTheoryPartII §§5.3f and 5.3j, with their Checks; ArithmeticGaloisRepresentations §2.7 (global inputs, Standard-test-function evaluations, Checks); AdelicAlgebraicGroups §0.4 (cited as Layer 0 by AL.1.1.2), which now states one idele measure and changes nothing AL uses. Ten supplier citations resolve (table above).
- Record against the merge base: no heading, layer, Check or Lean declaration is removed. AL.1.2.1, AL.1.2.3 and AL.1.3.2 keep 3, 3 and 4 Checks, rewritten for the unit-mass measure. The scaling law under `d^×x↦c·d^×x` stays as AL.1.1.2's API bullet and last Check. In `Suggested.lean`, `TateZeta.localZetaIntegral` and both local functional equations take an arbitrary Haar `ν`, so the change leaves them as stated.
- Dependency check: `depcheck: 42 roadmaps, 149 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 14 `sorry` warnings and no error.
- Trial merge with `main` at `f50dae0` is clean. Since `7920d6c`, `main` has not changed this folder, AnalyticNumberTheoryPartII, ArithmeticGaloisRepresentations or the goal lists. The four other open pull requests that revise this README carry the old lines unchanged, and each merges cleanly with this one. No cited id is dropped, and no id is defined only by an open revision.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII (on `main`). They take AL.1.1.1, AL.1.2.1, AL.1.2.3 and AL.1.3.2–AL.1.3.3 for L- and ε-factors only, and these do not depend on the multiplicative measure. Nothing is shared: the measure itself belongs to AnalyticNumberTheoryPartII §5.3j.
- Downstream-use check: this is a review of a change, so the full check was not run. The consumers above use only measure-independent factors.

Source independence: changed passages only. I compared ten changed passages (the Conventions paragraph, three hypothesis sentences, the AL.1.2.1 and AL.1.2.3 paragraphs, three Checks and the supplier row). They cite no source text, only AnalyticNumberTheoryPartII §5.3j and ArithmeticGaloisRepresentations §2.7, and they are formulas in the roadmap's own words. The one source text read, Cogdell's Columbia lectures §1.1.3, shares only the defining formula with AL.3.5.1. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: AL.1 is Tate's rank-one theory in Kudla's distributional form (Birkhäuser 2004), and it is the n=1 case of the Godement–Jacquet theory (LNM 260, Springer 1972) that AL.2 builds. AL.3 carries strong multiplicity one (Jacquet–Shalika, Amer. J. Math. 103, 1981) and Lafforgue's function-field correspondence (2002). This rests on the README's summary and reference list.

Scope: mainstream mathematics — automorphic L-functions of `GL_n`: Luo–Rudnick–Sarnak, Geom. Funct. Anal. 5 (1995), read in the journal's scan; Jacquet, Contemporary Mathematics (AMS), from its running head; Mok's (2.5.9), read in arXiv v5; its Memoirs AMS 235 (2015) venue is from the reference entry, not verified here.

The change adds no section, target or source. It corrects one normalisation, so the scope check passes without more.

## Not verifiable

- Kudla, "Tate's Thesis" (Birkhäuser 2004), §3, p. 117, the measure convention the changed hypothesis paragraphs name: there is no legal copy in the sources cache.
- Tate's thesis (1950): the README links to a copy on a third party's course page, which I did not read. C02 rests on the README at the merge base and on §5.3j's Check at this head.
- I did not recompute whether the committed goal lists equal the generator's output at this head.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders flagged `goals/GRH-items.md` and `umbrellas/GRH-targets.md`. Both are lists generated from the READMEs, and for this roadmap their changed entries are section fingerprints, with no hand-written text. The description declares them, and the repository's goals workflow compares committed item lists with the generator's output.

## Source issues

- none

## For the human reviewers

- Besides its seven roadmap folders, the pull request commits regenerated `goals/GRH-items.md` and `umbrellas/GRH-targets.md` (60 changed lines each). The goals workflow says a README change need not regenerate them and that `main` does so after merging. Whether to keep them is yours to decide.
