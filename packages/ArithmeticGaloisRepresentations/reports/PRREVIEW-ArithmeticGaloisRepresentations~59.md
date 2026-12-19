# Review of ArithmeticGaloisRepresentations (pull request #7167 at 76264a5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `7920d6c`. The folder's text is the one the previous review read; I recomputed §2.7's new normalisation (a multiplicative measure giving `O_v^×` mass 1, the unscaled test functions `1_{O_v}` and `ω⁻¹1_{O_v^×}`, the transform `q^(−ν/2)1_{ϖ^(−ν)O_v}` for the self-dual measure) for unramified and ramified `ω` and general `ν`, against the Gauss-sum definition of *tateLocalConstant* and Deligne 1973, 3.3–3.4: both zeta-integral identities hold, the local constants are unchanged, and the text agrees with AnalyticNumberTheoryPartII §5.3j as this pull request restates it. Accepted with one small correction, carried over from the previous review and not yet made (a leftover restriction to the standard character), and no format notes; nothing is left for a human to decide.

## C01 — The identification of `z_v` with §5.3j's local zeta integral is still restricted to the standard character, although the same sentence now says `z_v` does not depend on the character

Not repaired since the previous review. The sentence that opens the standard-test-function evaluations (lines 2064–2067) begins "For a quasi-character `ω = ω₀ |·|_v^t` with `ω₀` unitary and the standard character `ψ_v`" and then adds that `d^×x` and `z_v` do not depend on the additive character. The restriction was needed when `d^×x` was built on `dx_ψ`; now `d^×x` is built on the measure with `vol(O_v) = 1`, and `z_v(g,ω,s)` involves only `g`, `ω` and `d^×x`. A reader may take the identification to fail for `ψ_v(b·)`, which it does not. Dropping "and the standard character `ψ_v`" makes the opening agree with the rest of the sentence.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Global inputs: §5.3j's measures give `O_v^×` mass 1 at every finite place (line 2055) | `ℚ_p`; a ramified place with `q = 2` | `(1−q⁻¹)⁻¹·dx(O^×) = (1−q⁻¹)⁻¹(1−q⁻¹) = 1`; `q = 2`: `2·(1/2) = 1`; §5.3j at this head says the same | agree | none |
| `d^×x = (1−q⁻¹)⁻¹dx/|x|_v` with `vol_dx(O_v) = 1` has unit mass 1 (line 2073) | wrong model on `dx_ψ`, `ν = 1`, `q = 2` | stated: `1`; on `dx_ψ`: `q^(−ν/2) = 2^(−1/2)` | holds; `vol_dx(O_v) = 1` excludes the wrong model | none |
| `d^×x`, `z_v` independent of `ψ`; self-dual measure for `ψ_v(b·)` is `|b|^(1/2)dx_ψ` | `v(b) = 1` | `n(ψ_b) = ν+1`, `vol(O) = q^(−(ν+1)/2) = q^(−ν/2)·|b|^(1/2)` | holds | none |
| `z_v(g,ω,s)` is §5.3j's `z(g,ω₀,s+t)`, "standard character" clause | `ψ_v` against `ψ_v(b·)` | the integral involves `g`, `ω`, `d^×x` only: the same value for both | holds without the clause | C01 |
| `z_v(f_ω,ω,s) = L_v(s,ω)` | `c = 0`; `c ≥ 1` | `c = 0`: `Σ_(n≥0)(ω(ϖ)q^(−s))ⁿ·1 = (1−ω(ϖ)q^(−s))⁻¹`; `c ≥ 1`: `∫_(O^×)1 d^×x = 1` | agree | none |
| `f̂_ω = q^(−ν/2)1_(ϖ^(−ν)O_v)`, `c = 0` (line 2082) | `ν = 0, 1` | `∫_O ψ(xy)dx_ψ = q^(−ν/2)·[v(y) ≥ −ν]`, since `ψ` is trivial exactly on `ϖ^(−ν)O` (Deligne 3.4) | agree | none |
| `z_v(f̂_ω,ω⁻¹,1−s) = ε_v(s,ω)L_v(1−s,ω⁻¹)`, `c = 0` | general `ν` | left: `q^(−ν/2)Σ_(n≥−ν)(ω(ϖ)⁻¹q^(s−1))ⁿ = ω(ϖ)^ν q^(ν(1/2−s))L`; definition: `ω(ϖ)^ν q^(−νs)·q^ν·q^(−ν/2)` | agree | none |
| the same, `c ≥ 1` | general `ν`, `c`; shell `v(u) = −ν−c` | left: `q^((ν+c)(1−s))q^(−ν/2)(1−q⁻¹)∫ω⁻¹ψ d^×u`; definition: `q^(−(ν+c)s)q^(−ν/2)q^(ν+c)(1−q⁻¹)∫ω⁻¹ψ d^×u` | equal; `ε` is independent of `d^×x` (Deligne 3.3) | none |
| support of `f̂_ω` is `ϖ^(−ν−c)O_v^×`, `c ≥ 1` | `v(y) > −ν−c`; `v(y) < −ν−c` | first: `x ↦ ψ(xy)` constant on cosets of `1+ϖ^(c−1)O`, `ω` not, sum 0; second: `ω⁻¹` constant on cosets where `ψ(xy)` is not, sum 0 | agree | none |
| Check: unramified `ω`, `ν = 1` (lines 2111–2113) | general `q`, `ω(ϖ)` | `z(f̂) = q^(−1/2)·ω(ϖ)q^(1−s)L(1−s,ω⁻¹)`; `ε = ω(ϖ)q^(1/2−s)`; the Check on the constants gives the same value | agree | none |
| Check: unramified `ω`, `ν = 0` | — | `vol_ψ(O) = 1`, `f_ω = f̂_ω = 1_O`, `ε = 1` | agree | none |
| Check: quadratic `ω` over `ℚ₃`, `ν = 0` (unchanged, affected section) | `c = 1` | `Σ = e^(−2πi/3) − e^(−4πi/3) = −i√3`; `ε(1/2) = 3^(−1/2)(−i√3) = −i`; `z(f_ω) = d^×x(ℤ₃^×) = 1` | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7, standard-test-function evaluations (*Needs:*, line 2105) | AnalyticNumberTheoryPartII §5.3g (this head) | yes | yes: standard character with conductor `𝔇_v^(−1)`, self-dual `N(𝔇_v)^(−1/2)dx_v`, positive-kernel transform | agrees with `vol(O_v) = q^(−ν/2)` at line 2081 |
| 2.7, standard-test-function evaluations (*Needs:*, line 2105) | AnalyticNumberTheoryPartII §5.3j (this head) | yes | yes: `d^×x_v = (1−q_v^(−1))^(−1)dx_v/|x|_v`, `dx_v(O_v) = 1`, unit mass 1; local zeta integrals on `Re s > 0` | the formula of line 2073 |
| 2.7, standard-test-function evaluations (*Needs:*, line 2107) | ClassFieldTheory Layer 7 (main) | yes | yes: the local Artin map and character conductors | citation unchanged |
| 2.7, global inputs (line 2056) | AnalyticNumberTheoryPartII §§5.3g, 5.3h, 5.3j (this head) | yes | yes: trace character, `adeleRing_selfDual`, adelic Schwartz–Bruhat space, Poisson summation, unit-mass multiplicative measures | — |
| 2.7, arithmetic character constants (line 2037) | AutomorphicLFunctionsAndLocalFactors AL.1.3.2 (this head) | yes | yes: the rank-one local functional equation, whose `ε(s,χ,ψ)` it identifies with §2.7's finite-sum constant on the standard vector | downstream consumer, not on a *Needs:* line; untouched sentence |
| 2.7, root-number product formula (line 2155) | AutomorphicLFunctionsAndLocalFactors AL.1.6.1 (this head) | yes | yes: identifies `W_H(ω) = ε(1/2,ω)` with the root number of AnalyticNumberTheoryPartI §2.3a for unitary `ω` | downstream consumer, not on a *Needs:* line; untouched sentence |
| 2.7, root-number product formula (*Needs:*, line 2162) and Layer 2 Dependencies (line 2392) | GlobalNumberFields Layers 4–6 and 9–10 (main, completed) | yes | yes: finite and full adeles, ideles, Hecke characters, the archimedean classification `|x|^s sgn^ε`, `(z/|z|)^k|z|^s` | citation unchanged; the folder is not changed by the pull request |
| 2.7, finite-order character globalisation (*Needs:*, line 2213) | GlobalNumberFields Layers 9–10 (main, completed) | yes | yes: idele-class (Hecke) characters and their archimedean components | citation unchanged |

- Previous review (at `01b395a`): no findings; its one small correction is not repaired and is C01 above. Its question for the human reviewers, on the regenerated goal lists, no longer arises: this head does not change them.
- Source locators read against the text: Deligne 1973, 3.2–3.4, printed pp. 526–528 (deligne-1973-constantes lines 683–755; page numbers from the page heads). Of the seeded sample no target lies in the changed or affected text.
- Library opened at the pin: `TauCeti.unitsHaar` and `TauCeti.unitsHaar_unitFiltration_zero` (TauCeti/NumberTheory/LocalField/Units/Haar/Basic.lean:70, :78): the units have mass one.
- Cross-roadmap sections read: AnalyticNumberTheoryPartII §§5.3f, 5.3g, 5.3j and its consumer line for §2.7 at this head; AutomorphicLFunctionsAndLocalFactors AL.1.2.1 and AL.1.3.1 at this head, which consume §2.7 with `f_ω = 1_O` unscaled and the same self-dual measure. The untouched in-folder passages citing §5.3j (lines 2038, 2392, 5729, 5893, 5906, 6168, 6394) agree with the head; no `q^(ν/2)` scaling remains in the README.
- Record: 7 layers at the merge base, all kept with their titles; no heading, item or Lean declaration removed. `Suggested.lean` is unchanged and states nothing of §2.7.
- Pull request text: the sentence on ArithmeticGaloisRepresentations §2.7 and the title match the head. Another open pull request (#6712) conflicts in this README; the description's merge-order paragraph names it and says the second to merge is rebased on the first. This head merges with `main` without conflict, and nothing outside the pull request's own roadmap folders is changed.
- Dependency check: `depcheck: 46 roadmaps, 164 edges, 0 problem(s)`. Elaboration of `Suggested.lean` with `lake env lean`: 20 `sorry` warnings, no other message. The automatic checks all passed. The downstream-use check was not run: a review of the change, and no headline changed.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII and NeronModelsAndSemistableAbelianVarieties. AnalyticNumberTheoryPartII §5.3j owns the multiplicative measure, which this roadmap cites; this roadmap owns the scalar constants of §2.7, which ArtinRepresentations §2.4 consumes unchanged. Nothing else is shared.

Source independence: changed passages only; 4 passages compared with 1 source, none shared (the global-inputs sentence, the `z_v` paragraph, the *finiteStandardEvaluation* paragraph and the `ν = 1` Check, against Deligne 1973, 3.3–3.4). Largest share Clozel–Harris–Taylor 2008, not recounted since the change adds or removes no locator; contents not compared, since the change adds, removes or reorders no layer.

Research link: the roadmap builds the language of Serre's modularity conjecture (Khare–Wintenberger 2009) and of automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021). §2.7, the changed section, gives Deligne 1973's local constants (3.3–3.4, read), which ArtinRepresentations §2.4 extends to Weil representations. Rests on the README's summary and on Deligne 1973.

Scope: mainstream mathematics — Khare–Wintenberger, Invent. Math. 178 (2009); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008); Deligne, Antwerp 1972 volume, Springer LNM 349 (1973), from its page heads. The change adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
