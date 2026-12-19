# Review of ArithmeticGaloisRepresentations (pull request #7167 at 43ce76d)
**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `76264a5`, and a check of the pull request's title and description against this head. The one change drops the leftover restriction "and the standard character `ψ_v`" from the sentence of §2.7 that identifies `z_v(g,ω,s)` with AnalyticNumberTheoryPartII §5.3j's local zeta integral, which is the small correction the previous review asked for; the sentence is now consistent and true for every additive character. The title and the description's sentence on §2.7 agree with the head. Accepted, with no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- C01 — repaired: "For a quasi-character `ω = ω₀ |·|_v^t` with `ω₀` unitary, `z_v(g,ω,s)` is AnalyticNumberTheoryPartII §5.3j's local zeta integral `z(g,ω₀,s+t)` … `d^×x` and `z_v` do not depend on the additive character" (lines 2064–2067). The previous review had no findings.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `z_v(g,ω,s)` is §5.3j's `z(g,ω₀,s+t)` for every additive character (lines 2064–2067) | `ψ_v` against `ψ_v(b·)`, `v(b) = 1`; `ω = ω₀|·|^t` | integrand `g·ω₀·|x|^(s+t)` and `d^×x` built on `dx(O_v) = 1`: no `ψ` enters; both sides the same integral, convergent on `Re(s+t) > 0` | holds | none |
| the same sentence: self-dual measure for `ψ_v(b·)` is `|b|_v^(1/2)dx_ψ` | `v(b) = 1` | `n(ψ_b) = ν+1`; `vol(O_v) = q^(−(ν+1)/2) = q^(−ν/2)·q^(−1/2) = q^(−ν/2)|b|^(1/2)` | holds | none |
| `z_v(f_ω,ω,s) = L_v(s,ω)` with `f_ω` unscaled, which the changed sentence introduces (lines 2072–2078) | `c = 0`; `c ≥ 1` | `c = 0`: `Σ_(n≥0)(ω(ϖ)q^(−s))ⁿ·1 = (1−ω(ϖ)q^(−s))⁻¹`; `c ≥ 1`: `∫_(O^×)1 d^×x = 1` | agree | none |

The rows for the untouched statements stand as in the previous review, of `76264a5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7, standard-test-function evaluations (changed sentence, line 2065; *Needs:*, line 2105) | AnalyticNumberTheoryPartII §5.3j (this head) | yes | yes: `d^×x_v = (1−q_v^(−1))^(−1)dx_v/|x|_v` with `dx_v(O_v) = 1`, unit mass 1, and `z(f_v,ω_v,s)` for unitary `ω_v`, convergent on `Re s > 0` | no additive character enters §5.3j's integral either |
| 2.7, standard-test-function evaluations (line 2062; *Needs:*, line 2105) | AnalyticNumberTheoryPartII §5.3g (this head) | yes | yes: local Schwartz–Bruhat functions, positive-kernel transform, self-dual `N(𝔇_v)^(−1/2)dx_v` | citation unchanged |
| 2.7, standard-test-function evaluations (*Needs:*, line 2107) | ClassFieldTheory Layer 7 (main) | yes | yes: local Artin map and character conductors | citation unchanged |

- Source locators read against the text: none new; the change touches no locator, and no target of the seeded sample lies in the changed sentence.
- Cross-roadmap sections read at this head: AnalyticNumberTheoryPartII §5.3j (README line 657) and its consumer entry for ArithmeticGaloisRepresentations §2.7 (line 3106), which says no conversion factor enters; both agree with the changed sentence.
- Record: against the merge base `7920d6c` the folder differs by 13 inserted and 13 deleted README lines, all in §2.7; 7 layers kept with their titles, no heading and no Lean declaration removed, added or restated. `Suggested.lean` is unchanged.
- Pull request text: the title and the description's sentence on §2.7 (unscaled `1_{O_v}` and `ω^{−1}1_{O_v^×}`, transform `q^{−ν/2}1_{ϖ^{−ν}O_v}`, local constants unchanged) match lines 2072–2083; the description names the other open pull request that changes this README (#6712) and says the second to merge is rebased on the first. The head merges with `main` without conflict, and the pull request changes nothing outside its own roadmap folders.
- Dependency check: `depcheck: 51 roadmaps, 187 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7920d6c0d914 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed.
- Elaboration of `Suggested.lean` with `lake env lean`: 20 `sorry` warnings, no other message.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII and NeronModelsAndSemistableAbelianVarieties. AnalyticNumberTheoryPartII §5.3j owns the multiplicative measure, which this roadmap cites; this roadmap owns the scalar constants of §2.7, which ArtinRepresentations §2.4 consumes unchanged. Nothing else is shared.

Source independence: changed passages only; 1 passage compared with 1 source, none shared (the changed sentence of §2.7 against Deligne 1973, 3.3–3.4). Largest share Clozel–Harris–Taylor 2008, not recounted since the change adds or removes no locator; contents not compared, since the change adds, removes or reorders no layer.

Research link: the roadmap builds the language of Serre's modularity conjecture (Khare–Wintenberger 2009) and of automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021). §2.7, the changed section, gives Deligne 1973's local constants (3.3–3.4, read), which ArtinRepresentations §2.4 extends to Weil representations. Rests on the README's summary and on Deligne 1973.

Scope: mainstream mathematics — Khare–Wintenberger, Invent. Math. 178 (2009); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008); Deligne, Antwerp 1972 volume, Springer LNM 349 (1973), from its page heads. The change adds no section, target or source.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
