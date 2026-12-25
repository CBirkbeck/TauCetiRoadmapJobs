# Review of VectorBundlesAndIsocrystals (pull request #9029 at 4032e91)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `333c0ed`. It checks the corrected definition of the section ring of a compact relative annulus and the new Check in *Relative annuli and their section rings*, plus the untouched text and the other roadmaps that rely on that ring. The correction is right: the ring now completed is the one Kedlaya–Liu Definition 5.1.1 completes, and the counterexample in the new Check computes as stated. The old definition contradicted that section's first Check and its consumers in RelativeFarguesFontaine and RelativeFarguesFontainePartII; the new one agrees with them. Accepted, with one small correction (the new Check silently assumes a normalisation of the norm on R) and no format notes; nothing is left for a human to decide beyond the final approval.

## C01 — The new Check takes `|ϖ^(−n)|` to be `|ϖ|^(−n)`, which needs the norm on R to be normalised at ϖ, and the README never says which norm `|x_n|` is

A reader who uses another natural norm on R gets a different value. Take `S = Spa(K×K, O_K×O_K)` for a perfectoid field K, `ϖ = (t,t²)`, and let `|·|` be the larger of the two field norms. Then `|ϖ| = |t|` but `|ϖ^(−1)| = |t|^(−2)`. When `|t|^s = |π|`, the terms of `Σ π^n[ϖ^(−n)]` at s are `|π|^(−n)`, so the norm at s is infinite, not `1` (third Check of *Relative annuli and their section rings*, line 73). The Check is right under the normalisation that the radius convention already needs: every rank-one point scaled so that `|ϖ| = |π|`, so that `|[ϖ]|_ρ = |π|^ρ` matches the radius `rad_ϖ` that RelativeFarguesFontaine §1.2 uses. Under that normalisation the Check's hypothesis just says `s = 1`.

Either of two changes would fix this. The Gauss-norm sentence at line 65 could say "where `|·|` is the spectral norm of R, normalised so that `|ϖ| = |π|` at every rank-one point". Or the Check could add the hypothesis `|ϖy| = |ϖ||y|` for `y ∈ R`.

## Previous findings

The previous review of this folder, made at the head of another pull request that changes this roadmap, had no finding and no small correction. Its two format notes were about that pull request's text, not about this change. The passage of its N02 (line 1607, "In the left heart of nonarchimedean locally convex `ℚ_p`-spaces") is `main`'s text, which this change does not touch or affect. The passage of its N01 is not in this head. Neither is raised again.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 65: complete `W_𝒪_E(R⁺)[1/π,1/[ϖ]]` under `max(\|·\|_r,\|·\|_s)` | `r = s`; equal characteristic `R⁺[[π]]`; FS charts | `log\|x\|_ρ` is a maximum of functions linear in ρ, so `\|x\|_ρ ≤ max(\|x\|_r,\|x\|_s)` on `[r,s]`; FS p. 48: charts are completed rational localisations | true | none |
| Line 65: that ring = expansions with bounded coefficients, finitely many negative π-powers | `[ϖ]^(−m)Σπ^n[y_n]`, `y_n ∈ R⁺`; bounded `x_n` | `[ϖ]^(−m)Σπ^n[y_n] = Σπ^n[ϖ^(−m)y_n]`, coefficients ≤ `\|ϖ\|^(−m)`; conversely `ϖ^k R° ⊂ R⁺` (R° bounded, R⁺ open) | true both ways | none |
| Line 65: independent of R⁺ and ϖ; every Gauss norm finite | `ϖ′` with `ϖ` dividing `ϖ′^n`; coefficients bounded by C | bounded subsets of R involve neither; terms ≤ `\|π\|^(−N)·max(1,C)^ρ` | true | none |
| Line 65: equivalently complete expansions with terms → 0 at s; bounded ones dense | truncations `x_{≤N}`; endpoint r | `x − x_{≤N} = Σ_{n>N}π^n[x_n]`; its largest term → 0 at s, hence at `r ≤ s` by interpolation | true; KL Def. 5.1.1 completes `R̃^(bd,r)`, r the larger endpoint | none |
| Line 65: finite-endpoint-norm expansions form a strictly larger set | the element of the new Check | finite endpoint norms, not in the closure (next rows) | true | none |
| Line 73: `\|ϖ\|^s = \|π\|`, `x = Σ_{n≥0}π^n[ϖ^(−n)]` has both endpoint norms 1 | `\|π\| = \|ϖ\| = 1/2`, `s = 1`, `r = 1/2`; `r = s` | at s terms `(\|π\|/\|ϖ\|^s)^n = 1`, norm 1; at r terms `2^(−n/2)`, norm 1; `r = s`: 1 | true under normalisation at ϖ | C01 |
| Line 73: x at distance ≥ 1 from bounded expansions | `w = x − y`, y bounded, scaled by `π^N` | coefficient n of `w+y` is a sum of degree-one monomials; lim sup of its terms at s ≤ `\|w\|_s`; x's terms are 1 | true: `\|x−y\|_s ≥ 1` | none |
| Negative control for the hypothesis `\|ϖ\|^s = \|π\|` | `\|ϖ\|^s < \|π\|`; `\|ϖ\|^s > \|π\|` | first: terms grow, norm ∞; second: terms → 0, x lies in the completed ring | equality is the boundary case | none |
| C01: norm on R not normalised at ϖ | `R = K×K`, `ϖ = (t,t²)`, larger field norm, `\|t\|^s = \|π\|` | `\|ϖ\| = \|t\|`, `\|ϖ^(−1)\| = \|t\|^(−2)`; terms at s are `\|π\|^(−n)`, norm ∞ | value depends on an unstated normalisation | C01 |
| Line 71, first Check (affected): agreement with AdicSpaces §6.3 | Kedlaya's `B^I`, `λ_I = max(λ_s,λ_r)` | `B^I` completes the bounded ring, as line 65 now does; the old set contains x, which `B^I` lacks | the change makes this Check true | none |
| Line 376 (affected): `R̃_R = colim_r lim_{s→0} Γ(Y_{S,[s,r]},O)` | KL `R̃^r`, Fréchet over `t ∈ (0,r]` | `lim_{s→0}` of corrected `[s,r]` rings is `R̃^r`; union over r is `R̃` | consistent | none |
| Consumers: RelativeFarguesFontaine §1.2 `B_[a,b]`; RelativeFarguesFontainePartII §0.2 dense `Bᵇ` | their statements against new line 65 | both read the ring as the completion of `W(R⁺)[1/π,1/[ϖ]]`; the old text gave a larger ring | contradiction removed | none |
| Fingerprint record: Layer0 `strengthened` | old and new line 65 | completed ring changes from a strictly larger set to `O(Y_{S,I})` | right kind, not a rewording | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Relative annuli and their section rings | PadicHodgeTheory §7.5 | yes (main, "Relative analytic periods and chartwise curves") | yes: p-typical interval sections, through PhiGammaModulesAndIwasawaCohomology §1.0b | unchanged citation |
| Relative annuli and their section rings | AdicSpacesPartIII §§R3.1–R3.5 | yes (sheaves and acyclicity, Kiehl, finite algebras, quasi-Stein, bundles on sheafy Tate affinoids) | yes, for the quasi-Stein and finite projective API | unchanged citation |
| Relative annuli and their section rings | AdicSpacesPartII §§R0.3–R0.5 | yes (completed tensor products; spectral seminorm and uniformization; Banach modules) | yes, for rational base change and the spectral norm | unchanged citation |
| Relative annuli and their section rings | PerfectoidSpaces Layers P1–P3 | yes (P1 perfectoid Tate rings; P2 rational localisation and sheaf theorem; P3 almost purity) | yes, for boundedness of R° and sheafiness | unchanged citation |
| Relative annuli and their section rings | SchemeAndStackFoundations §§2.2 and 2.5 | yes (Leray and Čech spectral sequences; Grothendieck vanishing) | yes, for the Čech-to-derived comparison | unchanged citation |
| Relative annuli and their section rings | AdicSpaces §6.3 (in the text and the first Check) | yes (Completed/AdicSpaces, "Interval rings") | yes: Kedlaya's `B^I` with the maximum of the endpoint norms | the corrected ring now agrees with it |

- Changed passages: `README.md` lines 65 (one sentence replaced by five) and 73 (one Check added). `Suggested.lean` is unchanged: no headline or declaration was removed. Record: 7 layers at the merge base and at the head, none removed or retitled. The only other file is the pull request's own fingerprint record.
- Source locators checked against the text: KL Definition 5.1.1 and Proposition 5.1.2 (printed pp. 113–115; KL lines 4463–4530). FS §II.1, pp. 47–50 (FS lines 1784–1911); its SHA-256 matches the one in the README's References.
- Cross-roadmap citations resolved: 6 suppliers of the changed section (table above). Consumers read: RelativeFarguesFontaine §§1.1, 1.2, 1.4; RelativeFarguesFontainePartII §§0.1, 0.2 and its supplier contract; PadicHodgeTheory §7.5; PhiGammaModulesAndIwasawaCohomology §1.0b. None of these states the "finite endpoint norms" form.
- Downstream use: RelativeFarguesFontaine §1.2's ring `B_[a,b]`, 3 clauses: the completed rational chart → line 65 (completion of `W_𝒪_E(R⁺)[1/π,1/[ϖ]]`); the radius `rad_ϖ` → line 65 and RelativeFarguesFontaine §1.2; the plus ring → line 65 (integral closure). RelativeFarguesFontainePartII §0.2's dense ring `Bᵇ` → line 65.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 135 roadmaps, 660 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 333c0edb2835 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry`, at line 81. The file is unchanged, so the one-tactic probe and the `#check @` comparison were not rerun; the elaborated signatures still match those reviewed before.
- Other open pull requests that change this roadmap: two. Both keep `main`'s old line 65 untouched and merge cleanly with this head, so the correction survives either merge order.
- Filed text: none found.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory. One object is shared: the relative annulus ring. Its owner for general E is this roadmap's Layer 0. RelativeFarguesFontaine §§1.1–1.2 and RelativeFarguesFontainePartII §§0.1–0.2 consume it, and PadicHodgeTheory §7.5 (through PhiGammaModulesAndIwasawaCohomology §1.0b) owns the p-typical carriers that this section consumes. The change adds no object.

Source independence: changed passages only. 2 passages (the new ring definition and the new Check) were compared with 2 sources, KL Definition 5.1.1 and FS §II.1 pp. 47–50. They share no wording beyond formulas and the six-word fact that the construction does not depend on ϖ. The largest share of locators is FS's, as before; the change adds no locator. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and of Fargues–Fontaine's classification (Astérisque 406, 2018). The corrected Layer 0 ring is Kedlaya–Liu's interval ring (Relative p-adic Hodge theory: Foundations, Def. 5.1.1). This rests on the README's summary and references, FS Ch. II and KL §5.1.

Scope: mainstream mathematics — Fargues–Fontaine, Astérisque 406 (SMF, 2018; publisher's page); Caraiani–Scholze, Annals of Math. 186 (2017; journal page); Colmez–Nizioł, Duke Math. J. 174 (2025; arXiv journal reference); Fargues–Scholze, accepted preprint. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- CS §3.3 (Proposition 3.3.1 and Theorem 3.3.4, pp. 682–683) and KL §§5.2–5.3 and §6.1 on the changed line were not reopened. Their locators are unchanged, and the corrected statement is carried by KL Definition 5.1.1 and FS §II.1, which were read.

## Source issues

- none

## For the human reviewers

- none
