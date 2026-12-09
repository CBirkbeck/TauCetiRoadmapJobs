# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4880 at e0cd262)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 41 changed lines since `a7c9b7b`. Every changed passage of 5.3, the scope and the supplier contracts was read against the three supplier sections it now cites, at this head, and against the untouched constructions of 5.3 that the new opening sentence governs. One finding: that sentence makes `K` a general perfect-residue field for the whole of 5.3, but the Raynaud filtered realization and the period comparison built on it use a finite residue field in their route and in their source, and only the Weil–Deligne adapter was given the restriction. No small corrections; six format notes (two on the change, four carried on untouched text), none blocking. Nothing is left for a human to decide.

## R01 (P2) — The new base field of 5.3 drops the finite-residue hypothesis that the Raynaud realization and its period comparison need

The opening of 5.3 (line 2712) now reads "Let `K` be a p-adic field in the sense of PadicPeriodRings and `K₀=W(k)[1/p]`, with `k` its perfect residue field", and the change restricts only the adapter ("For finite residue field define `PadicWeilDeligneRealization`", line 2734). The untouched constructions that follow take their `K` from that sentence: "For semistable `A/K`, construct `RaynaudFilteredRealization`" (line 2801), `RaynaudPeriodComparison` (line 2887) and the semistable clause of `PadicComparison` (line 2932) are now stated for every complete discretely valued `K` with perfect residue field, for example `K = Frac W(F̄_p)`. An implementer is asked for a construction that neither the route nor the source gives there.

The route builds the `K₀`-structure and Frobenius of `H_Ray` by splitting `0 → H¹(B) → H¹(G) → X_A ⊗ K → 0`: "If `q = p^f`, the `q`-eigenspace of the `K`-linear dagger Frobenius on `H¹_dR(G)` maps isomorphically onto the toric term", with the separation proved from the finite-field Frobenius `π_B` having roots of absolute value `√q ≠ q` (lines 2844–2849). Over an infinite perfect `k` there is no `q`, no `K`-linear power of Frobenius and no `π_B`. Slopes do not replace the weights: the toric term has Frobenius `p` (slope 1), and `H¹_cris` of an ordinary `B` has slopes 0 and 1, so slope 1 occurs on both sides. The source agrees: Coleman–Iovita, Chapter I, opens with `K` a finite extension of `ℚ_p` and `f = [k:𝔽_p]` (p. 4; coleman-iovita line 95), and its splitting takes `q = |k|` and the Riemann hypothesis for `B` (§2(ii), p. 12; coleman-iovita lines 352–354). Only the crystalline criterion of the introduction is stated there for an arbitrary perfect residue field (p. 3; coleman-iovita lines 73–76). The text at the merge base had the hypothesis ("Let `K` be a finite extension of `ℚ_p`"), and the layer's own preamble promises that statements needing a finite residue field say so.

The smallest change: keep the general `K` for the period carriers, `periodComparison` and the §F.6.4 prefix, and state the restriction where it is needed, as was done for the adapter: "For finite `K/ℚ_p` and semistable `A/K`, construct `RaynaudFilteredRealization`", and the same clause on `RaynaudPeriodComparison` and on the semistable comparison of `PadicComparison`. The good-reduction half of `PadicComparison` may stay on the general base; the source supports it there.

## N01 — 5.3 and the supplier contract now cite two different ranges of the same supplier

The changed sentences (lines 2715 and 4746) cite FiniteFlatGroupsAndIntegralPadicHodgeTheory "§§R07.P2–R07.P5"; the `*Needs:*` lines of the same section and the scope entry (lines 2775, 2962, 3325, 4367) still say "§§R07.P2–R07.P5a". Both resolve at this head (R07.P5a holds the integral predicates over the unramified base); would one range in all six places be meant?

## N02 — The changed lines mix typographic and straight apostrophes

"R07.3.0’s", "§F.6.4’s" (lines 2715, 2734, 2744, 2753, 2758, 2931, 4746) beside "§F.6.4's" (lines 2725, 2911, 4376); and "p-adic field" without the code span the rest of the README gives `p`.

## N03 — Untouched text: README, 5.3, line 2769: one Fontaine range may start a page early

"Exposé VIII, … §§2.3.2–2.3.7, pp. 335–339": an earlier review read §2.3.2 as beginning on p. 336. Carried unchanged; for a separate pull request.

## N04 — Untouched text: README, 5.3a, line 3020: the Serre locator looks like a page of the file

"Serre 1970, n° 2.4, cases b), c), p. 10": an earlier review read these cases on the printed page 19-09. Carried unchanged; for a separate pull request.

## N05 — Untouched text: README, "From Tau Ceti": `HasNodalReduction` is not listed

3.9a and 6.14 cite `HasNodalReduction` as StableReduction Layer 7's predicate; the "From Tau Ceti" contract does not name `TauCeti.HasNodalReduction`. For a separate pull request.

## N06 — Untouched text: README, 5.1a (line 2668) and the Examples of Layer 6 (line 4052): two sentences

"of the kernel of `I_K` on `A[m]`" does not name the base field meant, and "The worked comparisons of this roadmap combines" should read "combine". For a separate pull request.

## Previous findings

The previous review (of an earlier pull request, at `dbc05b1`) had no findings and no small corrections. Its four format notes, all on untouched text:

- N01 — not repaired: line 2769 still reads "§§2.3.2–2.3.7, pp. 335–339" (N03 above).
- N02 — not repaired: line 3020 still reads "n° 2.4, cases b), c), p. 10" (N04 above).
- N03 — not repaired: "From Tau Ceti" does not list `TauCeti.HasNodalReduction` (N05 above).
- N04 — not repaired: both sentences are unchanged (N06 above).

## Verified sound

| Statement | Instances tried | Values, this README | Values, supplier or source at this head | Result |
|---|---|---|---|---|
| 5.3 opening (line 2712): `K` a p-adic field, `K₀=W(k)[1/p]` | `ℚ_p`; `ℚ₂(√2)`; `Frac W(F̄_p)` | `K₀ = ℚ_p`; `K₀ = ℚ₂`, `e_K = 2`; `K₀ = K`, `k` infinite | PadicPeriodRings Summary and Conventions: characteristic 0, complete discrete valuation, perfect `k`, `K₀ = W(k)[1/p]`, `p = 2` allowed | Same notion; the term resolves |
| `periodComparison` (lines 2715–2716, 2741, 2910, 4746) | general `K`; finite `K/ℚ_p` | identifies crystalline/de Rham structures with PadicPeriodRings carriers | R07.3.0 "Prove `periodComparison`", `K` a p-adic field; R07.P2, P3, P4, P5, P5a all present; old name `finiteKPeriodComparison` absent | Resolves |
| §F.6.4 prefix (line 2725): `D_st^F`, `D_pst`, `N_p`, descent | `ℚ_p(r)`; Tate curve, `d = 2` | supplies invariant modules, colimit, nilpotent `N_p`, `D_dR,K ≅ D_dR,F^{Gal}` | F.6.4: `D_pst = colim_E D_st,E`; `N_p^d = 0`, Tate: `N_p ≠ 0`, `N_p² = 0`; `ℚ_p(r)`: rank one over `K`, jump `−r` | Supplied as cited |
| Adapter (line 2734): `r(g) = g_D ∘ φ^{−a_K(g)}`, `a_K = [k_K:𝔽_p] α_K` | `ℚ_p(1)`, `φ = p⁻¹`; `k = F̄_p` | arithmetic Frobenius: `φ^{−f} = p^f = q_K`; from `Nφ = pφN`: `φ^{−a}Nφ^{a} = p^{a}N` | F.6.4: `r(w) = w_D ∘ φ^(−f_K deg_K(w))`, `r N_p r⁻¹ = q_K^{deg} N_p`, finite residue field; `k = F̄_p`: no `f` | Agree; the new "For finite residue field" is needed and present |
| `N_K = e_K N_p` (lines 2718, 2734) | Tate period `π⁵`, `e_K = 2`; ramified quadratic `L/K` | `5` and `5/2`; `10` and `5/2` | F.6.4 Check: `5`, `5/2`; `10`, `5/2`; R07.3.0: `N = e N_p` | Agree |
| Raynaud Frobenius splitting (lines 2844–2849), now under general `K` | `k = 𝔽_q`; `k = F̄_p`, `B` ordinary | `𝔽_q`: toric eigenvalue `q`, abelian `√q`, separated since `q ≥ 2`; `F̄_p`: no `q`; slopes toric `{1}`, abelian `{0,1}` | Coleman–Iovita Ch. I: `K` finite over `ℚ_p` (p. 4), `q = |k|` and RH for `B` (p. 12) | Unsupported on the general base: R01 |
| `PadicComparison`, good-reduction clause (line 2932) | general perfect `k` | `V_p(A)` crystalline iff good reduction | Coleman–Iovita, introduction, p. 3: any complete discrete `K` of characteristic 0 with perfect residue field | Supported on the general base |
| 5.4 and 5.6 (sampled; untouched) | dependence on the base of 5.3 | each states "nonarchimedean local field", finite residue field, `ℓ ≠ char k` | no use of 5.3's `K` | Not affected by the change |

- Source locators checked against the text: 3, all in Coleman–Iovita (arXiv math/9701229v1): Chapter I opening, p. 4; §2(ii), p. 12; introduction, pp. 2–3. Of the seeded sample (1.1, 1.4, 2.1, 2.8, 3.9a, 4.4, 4.10, 5.0a, 5.3d, 5.4, 5.6, 6.0, 6.4a, 6.13, 6.14) none lies in a changed or affected passage; 5.4 and 5.6 were read for dependence on 5.3's base field and have none.
- Cross-roadmap citations resolved at this head: NoncommutativeAndEquivariantIwasawa §F.6.4 (cited on 12 lines; the heading is added by this pull request in its own folder), FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5, R07.P5a, R07.3.0, R07.4.27, R07.1.20, and PadicPeriodRings' definition of a `p`-adic field.
- Library declarations opened at the pin: 0; the change names none.
- The record: 6 layers at the merge base, 6 at the head; 0 headings and 0 Lean declarations removed, added or restated; `Suggested.lean` is unchanged.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `sorry` warnings at lines 68, 83, 112, 124 of `Suggested.lean` and nothing else.
- Pull request text against this head: the description's sentence that the Néron comparisons keep their specializations is what R01's repair restores; no other sentence concerns this folder, and no heading, declaration or supplier of this folder is added or dropped. The other folders the pull request changes are its own.
- Consumers of 5.3 at this head (PadicHodgeTheory §§0.6 and 5.3) cite the adapter as the uniformizer-normalized output with `N_K/e_K`; consistent with the head.

Dependency check output:

```text
depcheck: 36 roadmaps, 167 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The three suppliers the change cites are on `main`.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, RelativeJacobiansAndIntegralCurveModels (searched for the adapter, the Raynaud realization and the period comparison: none stated there); nothing shared. NoncommutativeAndEquivariantIwasawa §F.6.4 owns the period-realization prefix and names 5.3 here as owner of `PadicWeilDeligneRealization`. The conflicts of other open pull requests with #4880 are in other folders.

Source independence: changed passages only: 2 passages (the opening of 5.3 and the adapter sentence) compared with 1 source (Coleman–Iovita), none shared; largest share of locators not recounted (conrad-semistable in earlier reviews); contents not compared (no layer added, removed or reordered).

Research link: 5.3, the section this change touches, states the semistable comparison of Coleman–Iovita (1999) for abelian varieties with Fontaine's period rings (1994), on top of Grothendieck's semistable reduction theorem (SGA 7 I, 1972) in 3.10–3.12. Rests on the README's sources and on the Coleman–Iovita text read here.

## Not verifiable

- Fontaine, Exposé III, §5.2.1, p. 158 (the normalisation `N_K = e_K N_p`, in a sentence whose context the change rewrites): the Astérisque volume was not read; the locator is unchanged from `main`.
- Chapter II of Coleman–Iovita was read only for its statement in the introduction; its standing hypotheses on `K` were not located in the text.

## Source issues

- none

## For the human reviewers

- none
