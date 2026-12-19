# Review of AutomorphicLFunctionsAndLocalFactors (pull request #7167 at 76264a5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `7920d6c`. The folder's text is the one the previous review read; I recomputed each changed statement of AL.1 against AnalyticNumberTheoryPartII §5.3j, ArithmeticGaloisRepresentations §2.7 and AdelicAlgebraicGroups §0.4 as they stand at this head (the last was revised since): the unit mass 1 of `O^×`, the evaluations of `1_O` and `ω⁻¹1_(O^×)`, the transform `q^(−ν/2)1_(P^(−ν))` and `ε=χ(ϖ^ν)q^((1/2−s)ν)` all hold. There is no finding. The two small corrections of the previous review stand unrepaired and do not block; there are no format notes, and nothing is left for a human to decide.

## C01 — The ν=1 Check of AL.1.2.1 says that dropping `q^(−1/2)` "loses the different" but gives no computed value, so it does not show what goes wrong

In the second Check of AL.1.2.1 (line 593) the transform `q^(−1/2)1_(P^(−1))` is right, but "dropping the factor `q^(−1/2)` loses the different" names no value, and the different is still visible in the support `P^(−1)`. Without the factor the transform is `1_(P^(−1))`, and `z(1−s,ω⁻¹;1_(P^(−1)))=Σ_(n≥−1)(ω(ϖ)⁻¹q^(s−1))^n=ω(ϖ)q^(1−s)L(1−s,ω⁻¹)`, so the functional equation would give `ε=ω(ϖ)q^(1−s)` in place of `ω(ϖ)q^(1/2−s)`. A version that tests something would end "…and dropping the factor `q^(−1/2)` would give `ε=ω(ϖ)q^(1−s)` instead of `ω(ϖ)q^(1/2−s)`".

## C02 — "In Tate's notation, … `z(s, ω; f) = ζ(f, ωω_s)`" (AL.1.1.2, line 482) no longer says that Tate's own `d^×α` gives `O^×` the volume `N𝔡^(−1/2)`

The change deletes the only sentences that said this ("Tate instead gives `O^×` the volume `N𝔡^{−1/2}`", in the hypothesis paragraphs of AL.1.2.1 and AL.1.2.3 at the merge base). A reader who compares z with Tate's ζ at a place with nontrivial different finds `z=N𝔡^(1/2)ζ`: at the place of `ℚ(i)` above 2, where `N𝔡=4`, `z(s,1;1_O)=(1−2^(−s))⁻¹`, and the same formula built on the self-dual measure gives half of that (§5.3j's last Check at this head computes that unit mass as `1/2`). A clause would settle it: "with the measure above in place of Tate's, which gives `O^×` the volume `N𝔡^(−1/2)`".

## Verified sound

Previous review: it had no finding. Its two small corrections concern lines 593 and 482, which this head leaves as they were: not repaired, carried as C01 and C02. Its question to the human reviewers (two regenerated goal lists outside the roadmap folders) is settled: this head no longer changes them, and the pull request changes nothing outside its seven roadmap folders.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (line 41) | AnalyticNumberTheoryPartII §§5.3g, 5.3j | yes, at this head | yes | §5.3j: `d^×x_v=(1−q_v^(−1))^(−1)dx_v/|x|_v`, `dx_v(O_v)=1`, so `O_v^×` has mass 1 at every finite v |
| AL.1.1.2 hypotheses | AnalyticNumberTheoryPartII §5.3j | yes | yes | ℝ: `dx/|x|`; ℂ: `2dxdy/|z|_ℂ`, AL's twice-Lebesgue measure over `|x|=xx̄` |
| AL.1.1.2, and the Dependencies of AL.1 | AdelicAlgebraicGroups Layer 0 (§§0.1–0.4) | yes, at this head | yes | §0.4 now takes `d^×x` from §5.3j and proves it a restricted product with `vol(𝒪_v^×)=1`: the same measure as AL's |
| AL.1.2.1 | ArithmeticGaloisRepresentations §2.7, Standard-test-function evaluations, `finiteStandardEvaluation` | yes; the anchor resolves | yes | `F_v/ℚ_p` finite, c=0: `f_ω=1_(O_v)`, `z=L`, `f̂_ω=q^(−ν/2)1_(ϖ^(−ν)O_v)` |
| AL.1.2.1 hypotheses | AnalyticNumberTheoryPartII §5.3j | yes | yes | as above |
| AL.1.2.3 | ArithmeticGaloisRepresentations §2.7, `finiteStandardEvaluation` | yes | yes | c≥1: `f_ω=ω⁻¹` on `O_v^×`, `z=1`, `f̂_ω` supported on `ϖ^(−ν−c)O_v^×` |
| AL.1.2.3 hypotheses | AnalyticNumberTheoryPartII §5.3j | yes | yes | as above |
| AL.1.3.2 (first Check changed) | ArithmeticGaloisRepresentations §2.7, Arithmetic character constants and Standard-test-function evaluations | yes; both anchors resolve | yes | unramified `ε` from `f̂_ω=q^(−ν/2)1_(ϖ^(−ν)O_v)`; §2.7's own ν=1 Check gives `q^(−1/2)·ω(ϖ)q^(1−s)L(1−s,ω⁻¹)` |
| AL.1.3.2 | AnalyticNumberTheoryPartII §5.3g | yes, at this head | yes | §5.3g, `V=F_v`, `B(x,y)=xy`: self-dual measure, `f↦f̂` bijective on `S(F_v)`, `f̂̂(x)=f(−x)`; number-field completions only, as the Needs line says |
| Supplier table, standard-function row (line 2387) | ArithmeticGaloisRepresentations §2.7 | yes | yes | finite functions carry no `q^(ν/2)`; the complex ones carry `π⁻¹` |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: finite-place `d^×x` gives `O^×` volume 1, as §5.3j does | `ℚ(i)` above 2 (`q=2`, `N𝔇=4`); `ℚ_p` | §5.3j: `2·dx(O^×)=2·(1/2)=1`; AL: 1. Built on self-dual: `2·(1/4)=1/2`. `ℚ_p`: `(1−p⁻¹)⁻¹(1−p⁻¹)=1` | agree | none |
| AL.1.1.2: measures are §5.3j's | ℝ, `e^(−πx²)`; ℂ, `e^(−2π|z|²)`; finite, `1_O` | ℝ: `π^(−1/2)Γ(1/2)=1` at s=1; ℂ: `(2π)^(1−s)Γ(s)=1` at s=1; finite: `(1−tq^(−s))⁻¹` | same on both sides | none |
| AL.1.2.1: `f_ω=1_O=f^o`, `⟨z₀,1_O⟩=1` | ω unramified, `ω(ϖ)=t` | `z=Σ_(n≥0)(tq^(−s))^n=L`; `1_O−r(ϖ⁻¹)1_O=1_(O^×)`, `∫_(O^×)d^×x=1` | true | none |
| AL.1.2.1, Check ν=1 | `vol_ψ(O)=q^(−1/2)`, `O^⊥=P^(−1)` | `f̂=q^(−1/2)1_(P^(−1))`; without the factor `ε=tq^(1−s)`, not `tq^(1/2−s)` | true; wording vague | C01 |
| AL.1.2.3: `f^o=ω⁻¹1_(O^×)` has value 1; Check ν=1 | ω ramified; q=3 | `∫_(O^×)1 d^×x=1`; on `dx_ψ`: `(1−q⁻¹)⁻¹·q^(−1/2)(1−q⁻¹)=q^(−1/2)`, `3^(−1/2)` at q=3 | true | none |
| AL.1.3.2, first Check | unramified χ, ν=0, 1, 2 | `q^(−ν/2)Σ_(n≥−ν)(χ(ϖ)⁻¹q^(s−1))^n=χ(ϖ)^ν q^((1/2−s)ν)L(1−s,χ⁻¹)`: ε is 1, `χ(ϖ)q^(1/2−s)`, `χ(ϖ)²q^(1−2s)` | true | none |
| Supplier row, "finite evaluations directly" | §2.7 at head | finite `f_ω` unscaled; complex `π⁻¹z^a z̄^b e^(−2πzz̄)` against the unscaled Gaussian: ratio π | true | none |
| AL.1.1.2, "In Tate's notation" (untouched; affected) | `ℚ(i)` above 2, `f=1_O`, ω=1 | this measure: `(1−2^(−s))⁻¹`; on the self-dual measure: half of it; ratio `N𝔡^(1/2)=2` | ambiguous now | C02 |
| AL.1.2.1, third Check (untouched; affected) | ω=1, s=0, general f | `Σ_n(g(n)−g(n−1))=g(∞)−g(−∞)=f(0)`, `g(n)=∫_(O^×)f(ϖ^n u)d^×u`; needs unit mass 1 | `z₀(0,1)=δ₀`, true | none |
| AL.3.5.1, Check for the theta-Mellin formula (seeded; untouched) | n=2, `|det g|=3`, `θ₀=5`, `|a|=2`, η=1, s=1 | `3·5·2^(2·1)=60`; without n, `3·5·2=30`; source: `|det g|^s∫Θ′(a,g)|a|^(ns)η(a)d^×a`, Re s>1, η unitary | true; source supports it | none |

- Source locators read against the text: 1 (Cogdell, Columbia lectures, §1.1.3, printed pp. 4–5; CogdellColumbia lines 251–290, the formula at lines 264–267, the page-5 running head at line 272).
- Supplier sections opened at this head: AnalyticNumberTheoryPartII §§5.3f (normalizations) and 5.3j with its four Checks; ArithmeticGaloisRepresentations §2.7 (Standard-test-function evaluations, finite, real and complex); AdelicAlgebraicGroups §0.4 and its Dependencies paragraph. Nine supplier citations resolve (table above).
- Record against the merge base: no heading, layer, Check or Lean declaration removed or added; the scaling law under `d^×x↦c·d^×x` stays in the Conventions and in AL.1.1.2's API. No untouched passage of the README still uses a `q^(ν/2)` test vector or a unit volume `N𝔡^(−1/2)`; the Tate constant `ρ` of AL.1.3.2 is a ratio and does not depend on the multiplicative measure.
- Dependency check: `depcheck: 47 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 14 `sorry` warnings, no error; `TateZeta.localZetaIntegral` and the local functional equations take an arbitrary Haar `ν`, so the change leaves them as stated.
- Automatic checks: all passed. Nothing is changed outside the pull request's seven roadmap folders.
- Trial merge with `main` at `1d4f76f` is clean. `main` has added text to this README since `7920d6c` (the Hecke-module description of `S(F)`), which uses `O^×` of volume 1, as the change does; the merged README has no residue of the older normalisation. No cited id is dropped by an open pull request and none is defined only by an open revision; #2772 merges cleanly with this one and #3027's conflicts lie in other folders.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer and AutomorphicLFunctionsAndLocalFactorsPartII (on `main`); they take from AL.1 the L- and ε-factors only, which do not depend on the multiplicative measure. Nothing shared: the measure is owned by AnalyticNumberTheoryPartII §5.3j.
- Pull request's text: the title and the sentence "AdelicAlgebraicGroups §0.4, AutomorphicLFunctionsAndLocalFactors AL.1 and GlobalFields §4.3 state one multiplicative measure and carry no conversion between two" agree with this head; the §2.7 sentence (`1_{O_v}`, `ω^{−1}1_{O_v^×}`, transform `q^{−ν/2}1_{ϖ^{−ν}O_v}`) agrees with what AL.1 consumes. The full downstream-use check was not run: this is a review of a change.

Source independence: changed passages only. Ten changed passages compared (the Conventions sentence, three hypothesis sentences, the AL.1.2.1 and AL.1.2.3 paragraphs, three Checks, the supplier row); they cite no source text, only AnalyticNumberTheoryPartII §5.3j and ArithmeticGaloisRepresentations §2.7, and are formulas in the roadmap's own words. The one source read, Cogdell's Columbia lectures §1.1.3, shares only the defining formula with AL.3.5.1. Arrangement not compared: no layer added, removed or reordered.

Research link: AL.1 is Tate's rank-one theory in Kudla's distributional form (Birkhäuser 2004), the n=1 case of the Godement–Jacquet theory (LNM 260, Springer 1972) that AL.2 builds; AL.3 carries strong multiplicity one (Jacquet–Shalika, Amer. J. Math. 103, 1981) and Lafforgue's function-field correspondence (2002). Rests on the README's summary and reference list.

Scope: mainstream mathematics — automorphic L-functions of `GL_n`: Luo–Rudnick–Sarnak, Geom. Funct. Anal. 5 (1995), read in the journal's scan; Jacquet, Contemporary Mathematics (AMS), from its running head; Mok's (2.5.9), read in arXiv v5; its Memoirs AMS 235 (2015) venue is from the reference entry, not verified here.

The change adds no section, target or source since the head the previous review read; the line is written again as the rule for a re-review says.

## Not verifiable

- Kudla, "Tate's Thesis" (Birkhäuser 2004), §3, the measure convention the changed hypothesis paragraphs name: no legal copy in the sources cache.
- Tate's thesis (1950): not read; C02 rests on the README at the merge base and on §5.3j's Check at this head.

## Source issues

- none

## For the human reviewers

- none
