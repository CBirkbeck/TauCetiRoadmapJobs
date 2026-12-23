# Review of PadicHodgeTheory (pull request #7907 at 021968c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `24c1923`. The change rewrites three passages of §0.5: the import of the maximal period rings, the construction of the logarithm `λ`, and the formula for `λ_st`. I checked each against PadicPeriodRings §§5.2, 5.4 and 5.7 at this head and against Brinon–Conrad Lemma 9.2.2; every cited section exists and states what §0.5 uses, and the new formula `λ(y)=m⁻¹ log[y^m]` is correct, `p=2` included. Accepted with no findings. There are two small corrections, neither blocking: the all-units logarithm is restricted to residue fields algebraic over `𝔽_p` although the cited source constructs it for every perfect residue field, and the new supplier section §5.7 is missing from Layer 0's Dependencies. Nothing is left for a human to decide.

## C01 — The extension of `λ` to all units is restricted to `k` algebraic over `𝔽_p`, but the cited lemma gives it for every perfect residue field

The new paragraph of §0.5 (lines 201–208) opens "For every complete discretely valued mixed-characteristic `K` with perfect residue field" and then extends the logarithm to `(O_C^♭)ˣ` only "If `k` is algebraic over `𝔽_p`"; the `λ_st` formula (line 216) carries the same restriction. A reader concludes that the extension needs roots of unity. It does not. Brinon–Conrad, in the text right after Lemma 9.2.2 (pp. 137–138), define `λ` on `R× = k̄× × (1+𝔪_R)` as trivial on `k̄×`, for their general `K` (perfect residue field), and Lemma 9.2.7 is proved from that decomposition. For `C=C_K` the factor `k̄×` is canonical: the completion of the maximal unramified extension of `K₀` in `C` has ring of integers `W(k̄)`, and `x↦([x^(1/pⁿ)])_n` is a `G_K`-equivariant ring section `k̄→O_C^♭` of the residue map. So `λ(y)=log[y/s(ȳ)]` works for every perfect `k`, and equals `m⁻¹ log[y^m]` when `ȳ` has finite order `m`. For `k=𝔽_p(x)^perf` the class of `x` has infinite order, so only the first form applies.

The smallest change: state the extension for every perfect `k` as "zero on the image of `k̄×` under the section coming from `W(k̄)⊂O_C`", keep `m⁻¹ log[y^m]` as the description when `k` is algebraic over `𝔽_p`, and drop the restriction from the `λ_st` sentence. The closing sentence of PadicPeriodRings §5.7, which this pull request also writes, would then follow.

## C02 — Layer 0's Dependencies does not list PadicPeriodRings §5.7, so the tools do not see the new supplier of §0.5

§0.5 now takes the principal-unit logarithm from PadicPeriodRings §5.7 (line 202), but §0.5 has no *Needs:* line and Layer 0's Dependencies paragraph (line 271) still reads "PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4". The content tools read the needs of §0.5 from that paragraph: their edges for §0.5 reach PadicPeriodRings §§5.1–5.6 and stop before §5.7, which nothing else in the closure brings in (§5.7 needs §5.5, not the reverse). §0.5 can therefore be scheduled before the series it uses exists.

Writing `5.1–5.7` in that paragraph repairs it. The paragraph is part of every Layer 0 section's fingerprint, so the record would then need an `editorial` entry for each of them.

## Verified sound

| statement | instances tried | values computed (this side / other side) | result | change |
|---|---|---|---|---|
| `λ(y)=m⁻¹ log[y^m]`, `m` the order of the residue | `y=ζ̃ε`, `ζ̃` the order-`m` lift; `p=2`, `m=3`; `m`→`mk` | `y^m=ε^m`, `log=mt`, `λ=t` / killing `ζ̃` gives `λ(ε)=t`. `3⁻¹∈ℤ₂`. `(mk)⁻¹·k·log[y^m]` unchanged | Agree | none |
| `φλ=pλ` for the new formula | `φ[y]=[y^p]`, residue order `m` prime to `p` | `m⁻¹log[y^(pm)]=p·m⁻¹log[y^m]` / PadicPeriodRings §5.7 `φ(log[x])=p·log[x]` | Agree | none |
| "If `k` is algebraic over `𝔽_p`, the residue field of `C^♭` is `𝔽̄_p`" | `K` the completion of `ℚ_p^ur`; `k=𝔽_p(x)^perf` | `k̄=𝔽̄_p`, every nonzero class of finite order / class of `x` of infinite order, no `m` exists | True as stated; restriction not needed (BC line 5797–5803) | C01 |
| Extension of `λ` at general perfect `k` | `y=s(x)·ε`, `k=𝔽_p(x)^perf` | BC: `λ(y)=log[ε]=t` / head: `λ` not defined | Head narrower than BC Lemma 9.2.2 | C01 |
| `λ_st(y)=v^♭(y)u+λ(y/(p^♭)^(v^♭y))` | `y=p^♭`; `y=π^♭`, `π^e=p·v` | `1·u+λ(1)=u` / `u=λ_st(p^♭)`. `N(u_π)=(1/e)N(u)=−1/e` / line 216 `−1/e_K` | Agree | none |
| `A_max` presentation from PadicPeriodRings §5.2 | `γ₂(ξ)` at `p=2`; `ξ/p` | `ξ²/2=(2²/2!)(ξ/2)²` / Check line 190 `(pⁿ/n!)(ξ/p)ⁿ`. §5.2: `A[I/p]=A[ξ/p]` for every generator | Agree | none |
| Principal-unit series of PadicPeriodRings §5.7 at `p=2` | `x` with `|x^♯−1|>|2|` | `z_m=[x]^(2^m)−1∈2A_inf+ker θ` for large `m`; `log[x]=2^(−m)·logOneAdd(z_m)` / BC: `([x]−1)^N=pw₁+ξw₂` | Both converge in `B_cris⁺` | none |
| Lemma 9.2.7 locator for `λ(y)=log_dR([y]/y^♯)+log(y^♯)` | hypothesis `y^♯∈O_K̄×` | README "when `y^♯` is algebraic" / BC line 5931, printed p. 140 | Agree | none |
| Supplier edges of §0.5 as the tools read them | Closure of the content tools at this head | PadicPeriodRings lines 511–649 (§§5.1–5.6) present, line 680 (§5.7) absent | Edge to §5.7 not read | C02 |
| Kind of `PadicHodgeTheory.0.5` | merge base against head | Base: one `λ` under the finite-`K` convention. Head: series for every perfect `k`, `λ` for `k` algebraic over `𝔽_p` | `strengthened` is right | none |
| Headline `potentiallyMultiplicativeTwistReduction` (unchanged) | elaboration | `lake env lean` exits 0, one `sorry` warning at line 70 | Unaffected | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | PadicPeriodRings §5.2 | yes (this head) | yes | Ideal-based `AMax`, `BMaxPlus`, `BMax`; presentations `A[ξ/p]` and `BMaxPlus[1/t]`; Frobenius, Galois, `θ`, `A_cris→A_max`, maps to `B_dR⁺` |
| 0.5 | PadicPeriodRings §5.4 | yes (main) | yes | `A_max,K` from `v=([π^♭]−π)/π`, `B_max,K⁺≅K⊗_{K₀}B_max⁺`, `θ_v` expansion and injectivity |
| 0.5 | PadicPeriodRings §5.7 | yes (this head) | yes | `log[x]` on `1+𝔪_{C^♭}` for every `C`, `p=2` included; additivity, `φ`, `θ`, `log[ε]=t`. Not in Layer 0's Dependencies (C02) |
| 0.5 | PadicPeriodRings §§3.1–3.3, 5.1–5.6 | yes (main) | yes | §5.5: `B_st=B_cris[u]`, `N_p(u)=−1`, `φ(u)=pu`, `g(u)=u+c(g)t` |
| 0.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0 | yes (main) | yes | Comparison of period rings and realizations; citation unchanged by the diff |
| 0.5 | NeronModelsAndSemistableAbelianVarieties §5.3 | yes (main) | yes | Period rings at the residue prime; citation unchanged by the diff |
| 0.5 | NoncommutativeAndEquivariantIwasawa §F.6 | yes (main) | yes | De Rham comparison and Weil–Deligne realization; citation unchanged by the diff |

- Previous review: the earlier report of this folder is of another pull request (#7831, the *Needs:* line of §4.4); none of its three small corrections concerns §0.5 or this change.
- Source locators checked against the text: 2 (BC Lemma 9.2.2 with the definition of `λ` after it, pp. 137–138; BC Lemma 9.2.7, p. 140). The Colmez locators of the first paragraph are unchanged by the diff.
- Cross-roadmap citations resolved: 7 rows above, in 4 roadmaps; PadicPeriodRings read at this head, the others on `main`.
- Automatic checks: all passed at this head. Dependency check, re-run: `depcheck: 92 roadmaps, 407 edges, 0 problem(s)`. Section check, re-run: `sections: 0 finding(s) against 24c1923d74b6 (CYCLE, UNRESOLVED and HELD block)`. Elaboration: `sorry` at line 70 the only warning; the change touches no Lean.
- Record against the merge base: no layer, heading, item or Lean declaration removed, retitled or added. `metadata.toml` has `topic = "math.NT"` and `core = true`. Outside the folder the pull request changes only `TauCetiRoadmap/PadicPeriodRings/README.md` and its two record files.
- Seeded sample: none of its 15 targets falls in the changed or affected passages; the README flags no locator as unverified.
- Overlap check: read PadicPeriodRings, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons. The maximal period rings and the principal-unit series → PadicPeriodRings §§5.2, 5.7; the all-units `λ` → this roadmap §0.5 (PadicPeriodRings §5.7 says so); nothing else shared. #6712 and #3027 conflict in this README already at the merge base, in hunks at lines 716 and later, not in §0.5: the conflicts are theirs with `main`, not with this change. #4629 and #7831 merge cleanly.
- Pull request's text: the title and both bullets agree with the head. Filed text: none found.

Source independence: changed passages only. 2 passages compared with 1 source (BC, at Lemma 9.2.2 and Lemma 9.2.7), none shared; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §0.5 supplies the period logarithms from which `B_st` and its embedding in `B_dR` are built (Fontaine, *Le corps des périodes p-adiques*, 1994; Brinon–Conrad notes §9.2), used by the semistable comparison and Tate-curve periods of Layers 8–9. Rests on the README's sources and on BC §9.2 as read.

Scope: mainstream mathematics — the change adds no target. Its statements are in Brinon–Conrad, CMI summer school notes (author's page, read; unrefereed notes) and, per the README's references, Fontaine, Astérisque 223 (1994) and Colmez, J. Inst. Math. Jussieu 1 (2002); the last two venues not re-verified here.

## Not verifiable

- Colmez, *Espaces de Banach de dimension finie*, §§8.4–8.5: not opened in this review; its locators stand in text the diff does not change.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
