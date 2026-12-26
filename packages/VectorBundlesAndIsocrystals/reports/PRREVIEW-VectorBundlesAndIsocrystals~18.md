# Review of VectorBundlesAndIsocrystals (pull request #9029 at 4032e91)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `333c0ed`. The corrected definition of the section ring of a compact relative annulus and the new Check in *Relative annuli and their section rings* were recomputed, read against Kedlaya–Liu Definition 5.1.1, and compared with the untouched text and the other roadmaps that use that ring. The correction is right: the ring now completed is the one the source completes, the counterexample of the new Check computes as stated, and the section's consumers in RelativeFarguesFontaine and RelativeFarguesFontainePartII already read the ring this way. Accepted, with one small correction (the new Check uses `|ϖ^(−n)| = |ϖ|^(−n)`, which depends on a normalisation of the norm on R that the README does not state) and no format notes; nothing is left for a human to decide beyond the final approval.

## C01 — The new Check takes `|ϖ^(−n)|` to be `|ϖ|^(−n)`, which holds only when the norm on R is multiplicative at ϖ, and the README does not say which norm `|x_n|` is

A reader who takes the spectral norm of R for a general topologically nilpotent unit gets another value. For `R = K×K` with K a perfectoid field, `ϖ = (t,t²)` and the larger of the two field norms, `|ϖ| = |t|` while `|ϖ^(−1)| = |t|^(−2)`; when `|t|^s = |π|` the terms of `Σ π^n[ϖ^(−n)]` at s are `|π|^(−n)`, so the norm at s is infinite and not `1` (third Check of *Relative annuli and their section rings*, line 73). The Check is true as soon as `|ϖy| = |ϖ||y|` for every `y ∈ R`, which is also what the radius convention needs for `|[ϖ]|_ρ = |ϖ|^ρ` to be the radius of the chart.

Either of two changes would do: say in the Gauss-norm sentence (line 65) that `|·|` is the spectral norm of R normalised so that ϖ is multiplicative for it (every rank-one point scaled to the same value at ϖ); or add to the Check the hypothesis that `|ϖy| = |ϖ||y|` for `y ∈ R`.

## Previous findings

The previous review of this folder read this same head. It had no finding; its one small correction is C01 above, which the unchanged head still carries. It had no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 65: `W_𝒪_E(R⁺)[1/π,1/[ϖ]]` = expansions with bounded coefficients, finitely many negative π-powers | `[ϖ]^(−m)π^(−N)Σπ^n[y_n]`, `y_n ∈ R⁺`; bounded `x_n` | equals `π^(−N)Σπ^n[ϖ^(−m)y_n]`, coefficients ≤ `\|ϖ^(−m)\|`; conversely `ϖR° ⊂ R°° ⊂ R⁺`, so bounded `x_n ∈ ϖ^(−m)R⁺` | true both ways | none |
| Line 65: independent of R⁺ and ϖ; every Gauss norm finite on it | coefficients bounded by C, powers `n ≥ −N` | description uses only bounded subsets of R; terms ≤ `\|π\|^(−N)·max(1,C)^ρ` | true | none |
| Line 65: equivalently complete expansions with terms → 0 at s; bounded ones dense | truncations `x_{≤N}`; endpoint `r ≤ s` | tail `Σ_{n>N}π^n[x_n]` has norm `sup_{n>N}` of its terms → 0 at s; at r each term ≤ `max(\|π\|^n, term at s)` → 0 | true; KL Def. 5.1.1 completes `R̃^(bd,r)`, r the larger endpoint | none |
| Line 65: the finite-endpoint-norm expansions form a strictly larger set | element of the new Check | finite norms, outside the closure (next two rows) | true | none |
| Line 73: `\|ϖ\|^s = \|π\|`, `x = Σ_{n≥0}π^n[ϖ^(−n)]` has both endpoint norms 1 | `\|π\| = \|ϖ\| = 1/2`, `s = 1`, `r = 1/2`; `r = s` | at s terms `(\|π\|/\|ϖ\|^s)^n = 1`; at r terms `2^(−n/2)`, sup 1 at `n = 0`; `r = s`: 1 | true when ϖ is multiplicative | C01 |
| Line 73: x at distance ≥ 1 from bounded expansions | `x = w + y`, `\|w\|_s = ε`, y bounded by C | `\|(w+y)_n\| ≤ max_{i≤n}(\|w_i\|,\|y_i\|)`; term n ≤ `max(ε, \|π\|^n C^s)`, lim sup ≤ ε; x's terms are 1 | `ε ≥ 1`: true | none |
| Negative control for `\|ϖ\|^s = \|π\|` | `\|ϖ\|^s < \|π\|`; `\|ϖ\|^s > \|π\|` | first: terms `(\|π\|/\|ϖ\|^s)^n → ∞`; second: terms → 0, x in the completed ring | equality is the boundary case | none |
| C01: norm on R not multiplicative at ϖ | `R = K×K`, `ϖ = (t,t²)`, larger field norm, `\|t\|^s = \|π\|` | `\|ϖ\| = \|t\|`, `\|ϖ^(−n)\| = \|t\|^(−2n)`; terms at s `\|π\|^(−n)`, norm ∞ | value depends on an unstated normalisation | C01 |
| Line 71, first Check (affected): agreement with AdicSpaces §6.3 | Kedlaya's `B^I`, `λ_I = max(λ_s,λ_r)` | `B^I` is a completion of the bounded ring, as line 65 now is; the old set contains x, which `B^I` lacks | the change makes this Check consistent | none |
| Consumers: RelativeFarguesFontaine §1.2 `B_[a,b]`; RelativeFarguesFontainePartII §0.1 `Bᵇ = A[1/π,1/[ϖ]]` | their text on main against line 65 | both take the completed rational localisation, resp. the completion of `Bᵇ`; neither states the finite-norm form | consistent with the new text | none |
| Fingerprint record: Layer 0 `strengthened` | old and new line 65 | the completed ring changes from a strictly larger set to the chart ring | right kind, not a rewording | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Relative annuli and their section rings | PadicHodgeTheory §7.5 | yes (main, "Relative analytic periods and chartwise curves") | yes: the p-typical relative carriers | citation unchanged |
| Relative annuli and their section rings | AdicSpacesPartIII §§R3.1–R3.5 | yes (acyclicity, Kiehl, finite algebras, quasi-Stein, bundles on sheafy Tate affinoids) | yes, for the quasi-Stein and finite projective API | citation unchanged |
| Relative annuli and their section rings | AdicSpacesPartII §§R0.3–R0.5 | yes (completed tensor product; spectral seminorm; Banach modules) | yes, for rational base change and the spectral norm | citation unchanged |
| Relative annuli and their section rings | PerfectoidSpaces Layers P1–P3 | yes (perfectoid Tate rings; rational localisation and sheaf theorem; almost purity) | yes, for sheafiness and boundedness of R° | citation unchanged |
| Relative annuli and their section rings | SchemeAndStackFoundations §§2.2 and 2.5 | yes (Leray and Čech spectral sequences; Grothendieck vanishing) | yes, for the Čech-to-derived comparison | citation unchanged |
| Relative annuli and their section rings | AdicSpaces §6.3 (text and first Check) | yes (Completed/AdicSpaces, "Interval rings") | yes: `B^I` with the maximum of the endpoint norms | the corrected ring agrees with it |

- Changed passages: `README.md` line 65 (one sentence replaced by five) and line 73 (one Check added). `Suggested.lean` unchanged; no heading, layer or declaration removed or added (7 layers at the merge base and at the head). The only other changed file is the pull request's own fingerprint record.
- Source locators checked against the text: 1, KL Definition 5.1.1 with Hypothesis 5.0.1 and Proposition 5.1.2 (printed pp. 113–114; KL lines 4446–4500): the integral ring is defined by terms tending to zero at r, and `R̃^[s,r]` completes `R̃^(bd,r)`. The seeded sample names only API paragraphs; the one in the changed section is untouched and adds no locator.
- Cross-roadmap citations resolved on main: 6 (table above). Consumers read: RelativeFarguesFontaine §1.2, RelativeFarguesFontainePartII §§0.1–0.2.
- Automatic checks: all passed at this head. Dependency check, run again: `depcheck: 150 roadmaps, 783 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check, run again: `sections: 0 finding(s) against 333c0edb2835 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81. The file is unchanged by the pull request, so the one-tactic probe and the `#check @` comparison were not rerun.
- Pull request text: title and description agree with the head (one Layer 0 target changed, one Check added, `Suggested.lean` untouched, record `strengthened`).
- Other open pull requests that change this roadmap: two, both merging cleanly with this head.
- Filed text: none found.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory. One object is shared, the relative annulus ring: its owner for general E is this roadmap's Layer 0; RelativeFarguesFontaine §1.2 and RelativeFarguesFontainePartII §§0.1–0.2 consume it, and PadicHodgeTheory §7.5 owns the p-typical carriers this section consumes. The change adds no object.

Source independence: changed passages only. 2 passages (the new ring definition and the new Check) compared with 1 source, KL Definition 5.1.1; nothing shared beyond the formulas. Largest share of the locators: FS, as on main; the change adds no locator. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and Fargues–Fontaine's classification (Astérisque 406, 2018); the corrected Layer 0 ring is Kedlaya–Liu's interval ring (Relative p-adic Hodge theory: Foundations, Def. 5.1.1). Rests on the README's summary and references and on KL §5.1.

Scope: mainstream mathematics — Fargues–Fontaine, Astérisque 406 (SMF, 2018; publisher's page); Caraiani–Scholze, Annals of Math. 186 (2017; journal page); Colmez–Nizioł, Duke Math. J. 174 (2025; arXiv journal reference); Fargues–Scholze, accepted preprint. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- FS §II.1 (pp. 47–50), CS §3.3 (Proposition 3.3.1 and Theorem 3.3.4, pp. 682–683) and KL §§5.2–5.3 and §6.1 on the changed line were not reopened in this round: their locators are unchanged, and the corrected statement was checked against KL Definition 5.1.1.

## Source issues

- none

## For the human reviewers

- none
