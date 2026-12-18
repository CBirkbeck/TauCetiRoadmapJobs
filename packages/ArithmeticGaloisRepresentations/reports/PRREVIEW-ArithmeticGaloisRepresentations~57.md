# Review of ArithmeticGaloisRepresentations (pull request #7167 at 01b395a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `7920d6c`. I recomputed §2.7's new normalisation (a multiplicative measure giving `O_v^×` mass 1, the unscaled test functions `1_{O_v}` and `ω⁻¹1_{O_v^×}`, the transform `q^(−ν/2)1_{ϖ^(−ν)O_v}`) for unramified and ramified `ω` and general `ν`, against the Gauss-sum definition of *tateLocalConstant* and Deligne 1973, 3.3–3.4: both zeta-integral identities hold, the local constants are unchanged, the text agrees with AnalyticNumberTheoryPartII §5.3j as this pull request restates it, the untouched passages citing §5.3j still agree, and no layer, item or declaration of `main` is lost. Accepted with one small correction (a leftover restriction to the standard character) and no format notes. One question is left for the human reviewers: whether the pull request should commit the regenerated goal lists.

## C01 — The identification of `z_v` with §5.3j's local zeta integral is still restricted to the standard character, although the same sentence now says `z_v` does not depend on the character

The sentence that opens the standard-test-function evaluations (lines 2064–2067) begins "For a quasi-character `ω = ω₀ |·|_v^t` with `ω₀` unitary and the standard character `ψ_v`". It then adds that `d^×x` and `z_v` do not depend on the additive character. That restriction was needed when `d^×x` was built on `dx_ψ`, which agrees with §5.3j's measure only for the standard character. Now `d^×x` is built on the measure with `vol(O_v) = 1`, and `z_v(g,ω,s)` involves only `g`, `ω` and `d^×x`. A reader may therefore think that the identification fails for `ψ_v(b·)`, which it does not. Dropping "and the standard character `ψ_v`" would make the opening agree with the rest of the sentence.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Global inputs: §5.3j's measures give `O_v^×` mass 1 at every finite place (line 2055) | `ℚ_p`; the ramified place of `ℚ(i)` above 2 | `ℚ_p`: `(1−p⁻¹)⁻¹(1−p⁻¹) = 1`; `ℚ(i)`, `q = 2`: `dx_v(O_v^×) = 1/2`, mass `2·(1/2) = 1`; §5.3j at this head states the same | agree | none |
| `d^×x = (1−q⁻¹)⁻¹dx/|x|_v`, `vol_dx(O_v) = 1`, has `O_v^×` mass 1 (line 2073) | wrong model built on `dx_ψ`; `ν = 1`, `q = 2` | stated: `1`; on `dx_ψ`: `q^(−ν/2) = 2^(−1/2) ≈ 0.707` | holds; `vol_dx(O_v) = 1` excludes the wrong model | none |
| `d^×x`, `z_v` independent of `ψ`; the self-dual measure for `ψ_v(b·)` is `|b|^(1/2)dx_ψ` | `v(b) = 1` | `ψ_b` trivial exactly on `ϖ^(−ν−1)O`, so `vol(O) = q^(−(ν+1)/2) = q^(−ν/2)|b|^(1/2)`; `d^×x` uses no `ψ` | holds | none |
| `z_v(g,ω,s)` is §5.3j's `z(g,ω₀,s+t)`, "standard character" clause | `ψ_v` against `ψ_v(b·)` | the integral involves `g`, `ω`, `d^×x` only; the same value for both characters | holds without the clause | C01 |
| `z_v(f_ω,ω,s) = L_v(s,ω)` | `c = 0`; `c ≥ 1` | `c = 0`: `Σ_(n≥0)(ω(ϖ)q^(−s))ⁿ·1 = (1−ω(ϖ)q^(−s))⁻¹`; `c ≥ 1`: `∫_(O^×) 1 d^×x = 1 = L_v` | agree | none |
| `f̂_ω = q^(−ν/2)1_(ϖ^(−ν)O_v)` for `c = 0` (line 2082) | `ν = 0, 1`; Deligne 3.4's `n(ψ)` | `ψ` trivial exactly on `ϖ^(−ν)O` (Deligne 3.4, p. 527); `∫_O ψ(xy)dx_ψ = q^(−ν/2)·[v(y) ≥ −ν]` | agree | none |
| `z_v(f̂_ω,ω⁻¹,1−s) = ε_v(s,ω)L_v(1−s,ω⁻¹)`, `c = 0` | general `ν` | left: `q^(−ν/2)Σ_(n≥−ν)ω(ϖ)^(−n)q^(−n(1−s)) = ω(ϖ)^ν q^(ν(1/2−s))L`; Gauss-sum definition with `a = 0`: `ω(ϖ)^ν q^(−νs)·q^ν·q^(−ν/2)`, the same | agree | none |
| the same, `c ≥ 1` | general `ν`, `c`; `v(c') = c+ν` | left: `ω(c')q^((ν+c)(1−s))q^(−ν/2−c)Σ_y ω⁻¹(y)ψ(y/c')`; definition: `ω(c')q^(−(c+ν)s)q^(ν/2)Σ`; both have exponent `ν/2−(ν+c)s` | agree; `ε` does not depend on `d^×x` (Deligne 3.3, p. 527) | none |
| Check: unramified `ω`, `ν = 1` (lines 2111–2113) | general `q`, `ω(ϖ)` | `z(f̂) = q^(−1/2)Σ_(n≥−1)… = q^(−1/2)ω(ϖ)q^(1−s)L(1−s,ω⁻¹)`; `ε = ω(ϖ)q^(1/2−s)`; definition `ω(ϖ)q^(−s)·q·q^(−1/2)`, the same | agree | none |
| Check: unramified `ω`, `ν = 0` | — | `vol_ψ(O) = 1`, so `f_ω = f̂_ω = 1_O` and `ε = 1` | agree | none |
| Check: quadratic `ω` over `ℚ₃`, `ν = 0` (unchanged, in the affected section) | `c = 1`, `ψ = exp(−2πi{x}_3)` | `Σ = e^(−2πi/3) − e^(−4πi/3) = −i√3`; `ε(1/2) = 3^(−1/2)(−i√3) = −i`; `z(f_ω) = d^×x(ℤ₃^×) = 1` | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7, standard-test-function evaluations (*Needs:*, line 2105) | AnalyticNumberTheoryPartII §5.3g (this head) | yes | yes: standard character with conductor `𝔇_v^(−1)`, self-dual `N(𝔇_v)^(−1/2)dx_v`, transform with positive kernel | consistent with `vol(O_v) = q^(−ν/2)` at line 2082 |
| 2.7, standard-test-function evaluations (*Needs:*, line 2105) | AnalyticNumberTheoryPartII §5.3j (this head) | yes | yes: `d^×x_v = (1−q_v^(−1))^(−1)dx_v/|x|_v`, `dx_v(O_v) = 1`, unit mass 1; local zeta integrals on `Re s > 0` | the same formula as line 2073 |
| 2.7, standard-test-function evaluations (*Needs:*, line 2106) | ClassFieldTheory Layer 7 (main) | yes | yes: the absolute local Artin map, its normalisations, conductors | citation unchanged |
| 2.7, global inputs (line 2056) | AnalyticNumberTheoryPartII §§5.3g, 5.3h, 5.3j (this head) | yes | yes: trace character, `adeleRing_selfDual`, adelic Schwartz–Bruhat space, Poisson summation, unit-mass multiplicative measures | — |
| 2.7, arithmetic character constants (*Needs:*, line 2034) | ClassFieldTheory Layer 7 (main) | yes | yes: `artinMap` and its normalisations; a character's conductor exponent equals the Artin conductor (ClassFieldTheory 7.1) | untouched text |
| 2.7, root-number product formula (*Needs:*, lines 2162–2163) | GlobalNumberFields Layers 4–6 and 9–10 (Completed, main) | yes | yes: finite and full adeles, ideles (4–6); Hecke characters, local components, finite conductor, unitary part (9); archimedean characters (10) | untouched text |
| 2.7, root-number product formula (*Needs:*, line 2163) | AnalyticNumberTheoryPartII §§5.3g, 5.3h (this head) | yes | yes: the standard trace character and its triviality on `F` | untouched text |
| 2.7, finite-order character globalisation (*Needs:*, line 2212) | ClassFieldTheory Layers 7, 9, 11–12 (main) | yes | yes: local Artin map, local Weil group, global reciprocity and existence; ClassFieldTheory excludes Grunwald–Wang (Scope and ownership), so §2.7 proves its corollary itself | untouched text |
| 2.7, finite-order character globalisation (*Needs:*, line 2213) | GlobalNumberFields Layers 9–10 (Completed, main) | yes | yes: Hecke characters, finite-order characters, finite-order infinity types | untouched text |
| 2.7, arithmetic character constants (line 2037, downstream) | AutomorphicLFunctionsAndLocalFactors AL.1.3.2 (this head) | yes | not a supplier: AL.1.3.2 identifies its `ε(s,χ,ψ)` with §2.7's constants through the standard vectors | consumer, later in the merge order; no *Needs:* edge |
| 2.7, root-number product formula (line 2155, downstream) | AutomorphicLFunctionsAndLocalFactors AL.1.6.1 (this head) | yes | not a supplier: AL.1.6.1 consumes §2.7's product formula and standard evaluations, with AnalyticNumberTheoryPartI §2.3a | consumer, later in the merge order; no *Needs:* edge |

- Source locators read against the text: Deligne 1973, 3.2–3.4, pp. 526–528 (deligne-1973-constantes lines 683–755), and 5.5–5.8, pp. 548–550 (lines 1248–1310), page numbers read from the page heads. These are the only locators in the changed or affected text. Of the seeded sample only §2.7 falls in the change.
- Library opened at the pin: `TauCeti.unitsHaar` with `unitsHaar_unitFiltration_zero` (TauCeti/NumberTheory/LocalField/Units/Haar/Basic.lean:70, :78) gives `𝒪[K]ˣ` mass one, so it is §2.7's `d^×x`. `TauCeti.GlobalNumberFields.ideleHaar` (TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.lean:58) exists, as the description says.
- Cross-roadmap sections read: AnalyticNumberTheoryPartII §§5.3f, 5.3g, 5.3h, 5.3j at this head; ClassFieldTheory Layer 7 on main; AutomorphicLFunctionsAndLocalFactors AL.1.2.1, AL.1.2.3 and AL.1.3.2 at this head, which consume §2.7 with the same unscaled functions; ArtinRepresentations on main, whose §2.7 contracts use only `ε` and `dx_ψ`. The untouched in-folder passages citing §5.3j (lines 2038, 2392, 5729, 5892, 6168, 6394) agree with the head.
- Record: the merge base has 7 layers, all kept with their titles. No heading, item or Lean declaration is removed. The one deleted sentence described the former `q^(ν/2)` scaling. `Suggested.lean` is unchanged and states nothing about §2.7.
- The previous review read another pull request's head. It had no findings, and its two small corrections concern text that pull request adds (a §1.19 sentence and a §5.13a *Needs:* line), which is absent here. Nothing is carried over.
- Pull request text: the sentence on ArithmeticGaloisRepresentations §2.7 (the test functions `1_{O_v}` and `ω^{−1}1_{O_v^×}`, the transform `q^{−ν/2}1_{ϖ^{−ν}O_v}`, the local constants unchanged) matches the head, and so does the title. Other open pull requests change this roadmap: #6712 (a conflict is reported in this README), #7026 and #5417. The description's merge-order paragraph says that whichever merges second is rebased onto the first.
- Dependency check: `depcheck: 42 roadmaps, 148 edges, 0 problem(s)`. Elaboration of `Suggested.lean` with `lake env lean`: 20 `sorry` warnings and no other message. The repository's goal generator, run in check mode at this head, reports `Goals in sync: GRH (4227 items), LMFDB (1187 items)`. The downstream-use check was not run, because this is a review of the change and no headline changed.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII and NeronModelsAndSemistableAbelianVarieties. AnalyticNumberTheoryPartII §5.3j owns the multiplicative measure, which this roadmap cites. This roadmap owns the scalar constants of §2.7, which ArtinRepresentations §2.4 consumes unchanged. Nothing else is shared.

Source independence: changed passages only; 4 passages compared with 1 source, none shared. The passages are the global-inputs sentence, the `z_v` paragraph, the *finiteStandardEvaluation* paragraph and the `ν = 1` Check, compared with Deligne 1973, 3.3–3.4 and 5.5–5.8. The largest share is Clozel–Harris–Taylor 2008, as in the previous full count (not recounted, since the change adds or removes no locator). Contents not compared, since the change adds, removes or reorders no layer.

Research link: the roadmap builds the language of Serre's modularity conjecture (Khare–Wintenberger 2009) and of automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021). §2.7, the changed section, gives Deligne 1973's local constants (3.3–3.4, read), which ArtinRepresentations §2.4 extends to Weil representations. This rests on the README's summary and on Deligne 1973.

Scope: mainstream mathematics — Khare–Wintenberger, Invent. Math. 178 (2009); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008); Deligne, Antwerp 1972 volume, Springer LNM 349 (1973), from its page heads. The change adds no section, target or source.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the two generated GRH lists, `goals/GRH-items.md` and `umbrellas/GRH-targets.md`. They are the repository generator's output for the sections this pull request changes, and in check mode the generator finds them in sync at this head. The repository's goals workflow accepts such files in a pull request and checks them against its head. They carry no roadmap text, so they edit no other roadmap.

## Source issues

- none

## For the human reviewers

- The pull request commits regenerated `goals/GRH-items.md` and `umbrellas/GRH-targets.md`. The sync bot otherwise writes them on main, and `.github/workflows/goals.yml` says authors are not asked to. They match the generator at this head. Whether to keep them in this pull request is a maintainers' choice.
