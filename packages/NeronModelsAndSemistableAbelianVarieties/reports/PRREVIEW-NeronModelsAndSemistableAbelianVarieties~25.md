# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4880 at 8ee6911)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder has 0 changed lines since `e0cd262`, so the one finding of the previous review stands as it was. The opening sentence of 5.3 still makes `K` a general perfect-residue field for the Raynaud filtered realization and the semistable period comparison, whose route and source use a finite residue field. No small corrections; six format notes carried unchanged, none blocking. Nothing is left for a human to decide.

## R01 (P2) — The base field of 5.3 drops the finite-residue hypothesis that the Raynaud realization and its period comparison need

The opening of 5.3 (line 2712) reads "Let `K` be a p-adic field in the sense of PadicPeriodRings and `K₀=W(k)[1/p]`, with `k` its perfect residue field", and only the adapter is restricted ("For finite residue field define `PadicWeilDeligneRealization`", line 2734). The constructions that follow take their `K` from that sentence: "For semistable `A/K`, construct `RaynaudFilteredRealization`" (line 2801), `RaynaudPeriodComparison` (line 2887) and the semistable clause of `PadicComparison` (line 2932) are therefore stated for every complete discretely valued `K` with perfect residue field, for example `K = Frac W(F̄_p)`. An implementer is asked for a construction that neither the route nor the source gives there.

The route builds the `K₀`-structure and Frobenius of `H_Ray` by splitting `0 → H¹(B) → H¹(G) → X_A ⊗ K → 0`: "If `q = p^f`, the `q`-eigenspace of the `K`-linear dagger Frobenius on `H¹_dR(G)` maps isomorphically onto the toric term", the separation coming from the finite-field Frobenius `π_B` having roots of absolute value `√q ≠ q` (lines 2843–2848). Over an infinite perfect `k` there is no `q`, no `K`-linear power of Frobenius and no `π_B`. Slopes do not replace the weights: the toric term has Frobenius `p` (slope 1), and `H¹_cris` of an ordinary `B` has slopes 0 and 1, so slope 1 occurs on both sides. The source agrees: Coleman–Iovita, Chapter I, opens with `K` a finite extension of `ℚ_p` and `f = [k:𝔽_p]` (p. 4; coleman-iovita line 95), and its splitting takes `q = |k|` and the Riemann hypothesis for `B` (§2(ii), p. 12; coleman-iovita lines 352–354). Only the crystalline criterion of the introduction is stated for an arbitrary perfect residue field (p. 3; coleman-iovita lines 73–76). The README on `main` has the hypothesis ("Let `K` be a finite extension of `ℚ_p`").

The smallest change: keep the general `K` for the period carriers, `periodComparison` and the §F.6.4 prefix, and state the restriction where it is needed, as was done for the adapter: "For finite `K/ℚ_p` and semistable `A/K`, construct `RaynaudFilteredRealization`", and the same clause on `RaynaudPeriodComparison` and on the semistable comparison of `PadicComparison`. The good-reduction half of `PadicComparison` may stay on the general base; the source supports it there.

## N01 — 5.3 and the supplier contract cite two different ranges of the same supplier

Lines 2715 and 4746 cite FiniteFlatGroupsAndIntegralPadicHodgeTheory "§§R07.P2–R07.P5"; the `*Needs:*` lines and the scope entry (lines 2775, 2962, 3325, 4367) say "§§R07.P2–R07.P5a". Both resolve; would one range in all six places be meant?

## N02 — The lines this pull request changes mix typographic and straight apostrophes

"R07.3.0’s", "§F.6.4’s" (lines 2715, 2734 and others) beside "§F.6.4's" (lines 2725, 2911, 4376); and "p-adic field" (line 2712) without the code span the rest of the README gives `p`.

## N03 — Untouched text: 5.3, line 2769: one Fontaine range may start a page early

"Exposé VIII, … §§2.3.2–2.3.7, pp. 335–339": an earlier review read §2.3.2 as beginning on p. 336. For a separate pull request.

## N04 — Untouched text: 5.3a, line 3020: the Serre locator looks like a page of the file

"Serre 1970, n° 2.4, cases b), c), p. 10": an earlier review read these cases on the printed page 19-09. For a separate pull request.

## N05 — Untouched text: "From Tau Ceti": `HasNodalReduction` is not listed

3.9a and 6.14 cite `HasNodalReduction` as StableReduction Layer 7's predicate; the "From Tau Ceti" contract does not name `TauCeti.HasNodalReduction`. For a separate pull request.

## N06 — Untouched text: 5.1a (line 2668) and the Examples of Layer 6 (line 4052): two sentences

"of the kernel of `I_K` on `A[m]`" does not name the base field meant, and "The worked comparisons of this roadmap combines" should read "combine". For a separate pull request.

## Previous findings

- R01 — not repaired: line 2712 still reads "Let `K` be a p-adic field in the sense of PadicPeriodRings", and lines 2801, 2887, 2932 carry no finite-residue clause; the folder is unchanged since `e0cd262` (R01 above).

The six format notes of the previous report are on unchanged text and are carried above under the same numbers.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or supplier at this head | Result |
|---|---|---|---|---|
| Raynaud Frobenius splitting (lines 2843–2848) under the `K` of line 2712 | `k = 𝔽₂`, `B: y²+y=x³`; `k = F̄_p`, `B` ordinary of dimension `g` | `𝔽₂`: trace 0, roots `±i√2`, absolute value `√2 ≠ 2 = q`, toric eigenvalue 2: separated. `F̄_p`: no `q`; slopes toric `{1}`, abelian `{0,1}` (`g` each): not separated | Coleman–Iovita Ch. I: `K` finite over `ℚ_p`, `f = [k:𝔽_p]` (p. 4); `q = \|k\|` and RH for `B` (p. 12) | Unsupported on the general base: R01 |
| `PadicComparison`, good-reduction clause (line 2932) | general perfect `k` | `V_p(A)` crystalline iff good reduction | Coleman–Iovita, introduction, p. 3: any complete discrete `K` of characteristic 0 with perfect residue field | Supported on the general base |
| Adapter (line 2734), `N_K = e_K N_p` | Tate period `π⁵`, `e_K = 2` | `N_K = 5`, `N_p = 5/2`; restricted to finite residue field | PadicHodgeTheory §5.3 at this head: sends `(r,N_K)` to `(r,N_K/e_K)`, i.e. `5 ↦ 5/2` | Agree; consumer unchanged in substance |

All other statements stand as in the previous review, of `e0cd262`: the diff of the folder is empty.

- Source locators checked against the text: 3, all in Coleman–Iovita (arXiv math/9701229v1): Chapter I opening, p. 4 (line 95); §2(ii), p. 12 (lines 352–354); introduction, p. 3 (lines 73–76). No target of the seeded sample lies in a changed passage (there is none).
- Cross-roadmap citations resolved at this head: the six README files changed outside the folder since `e0cd262` (BreuilKisinModules, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, PadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, ProetaleCohomologyOfPAdicCurvesAndTowers, SmallRamificationAndAbelianVarietyBaseCasesPartII) are none of them suppliers of this README; their diff adds or changes no line naming this roadmap's objects. PadicHodgeTheory still cites §5.3 here for the adapter, `AbelianVariety.deRham`, the good-reduction `PadicComparison` and the semistable abelian comparison.
- Library declarations opened at the pin: 0; nothing changed names one.
- The record: 6 layers at the merge base, 6 at the head; 0 headings and 0 Lean declarations removed, added or restated.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `sorry` warnings at lines 68, 83, 112, 124 of `Suggested.lean` and nothing else.
- Pull request text against this head: the description's last paragraph (the Néron comparisons cite the general period constructions for what precedes their specializations) describes the state R01's repair restores; the sentences added for this head concern other folders. No heading, declaration or supplier of this folder is added or dropped.

Dependency check output:

```text
depcheck: 36 roadmaps, 167 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, RelativeJacobiansAndIntegralCurveModels; nothing shared (as in the previous review; the folder is unchanged). The conflicts of other open pull requests with #4880 are in other folders.

Source independence: changed passages only: 0 passages changed since `e0cd262`; the 2 passages of the pull request's change in 5.3 (its opening and the adapter sentence) compared with 1 source (Coleman–Iovita), none shared; largest share of locators not recounted; contents not compared (no layer added, removed or reordered).

Research link: 5.3, the section this change touches, states the semistable comparison of Coleman–Iovita (1999) for abelian varieties with Fontaine's period rings (1994), on top of Grothendieck's semistable reduction theorem (SGA 7 I, 1972) in 3.10–3.12. Rests on the README's sources and on the Coleman–Iovita text read here.

## Not verifiable

- Fontaine, Exposé III, §5.2.1, p. 158 (the normalisation `N_K = e_K N_p`): the Astérisque volume was not read; the locator is unchanged from `main`.
- Chapter II of Coleman–Iovita was read only for its statement in the introduction; its standing hypotheses on `K` were not located in the text.

## Source issues

- none

## For the human reviewers

- none
