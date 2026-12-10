# Review of NeronModelsAndSemistableAbelianVarieties (pull request #4880 at c6b0513)

**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `8ee6911`: the one finding of the previous review is repaired. In 5.3 the Raynaud filtered realization, the geometric period comparison, `AbelianVariety.deRham` and the semistable clause of `PadicComparison` are now stated for finite `K/ℚ_p`, and only the good-reduction clause stays on the general perfect-residue base, where the source supports it. No finding remains; two small corrections and six format notes, none blocking. Nothing is left for a human to decide.

## C01 — The good-reduction clause of `PadicComparison` is now on a wider base than the constructions its paragraph routes it through

In 5.3 (line 2932) the clause "over a general p-adic field, good reduction implies that `V_p(A)` is crystalline" is the only part of `PadicComparison` on the general base. The rest of the paragraph still routes the good case through objects that now exist only for finite `K/ℚ_p`: "For the good abelian quotient `B`, retain the crystalline/de Rham bridge constructed in `RaynaudFilteredRealization` and compared … by `RaynaudPeriodComparison`" (lines 2957–2959), and the single `*Needs:*` line (line 2960) lists both for every clause. An implementer of the general-base clause is thus sent to two constructions that are not available on that base. The statement itself is supported (Coleman–Iovita, introduction, p. 3, for any perfect residue field), and the inputs exist on the general base: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0 states `periodComparison` for "a p-adic field, `k` its perfect residue field".

One clause would do: say that the general-base good-reduction clause uses 1.8, the `p`-divisible group of the abelian scheme and §R07.3.0 with §§R07.P2–R07.P5 only, and that the two Raynaud targets are needed for the finite-`K/ℚ_p` clauses.

## C02 — A consumer in the same pull request still reads `AbelianVariety.deRham` on the general base

PadicHodgeTheory §8.3 (in `TauCetiRoadmap/PadicHodgeTheory/README.md`, line 1364) uses "§5.3’s `AbelianVariety.deRham` and good-reduction `PadicComparison`" and "the supplied de Rham abelian theorem, regardless of reduction" without naming a base; the last base it fixes is §8.1's general p-adic field (line 1312). After this change §5.3 supplies `AbelianVariety.deRham` "for every `A/K` on this domain", that is for finite `K/ℚ_p`. The other consumers read here already say finite `K` (PadicHodgeRegulators §1.9, "Let K/ℚₚ be finite"; SelmerIwasawaCohomology §4.26, "finite-K comparison contracts"). Adding "for finite `K/ℚ_p`" to the de Rham sentence of §8.3 would make the two agree; on the general base §8.1's own proper smooth comparison already gives the de Rham property.

## N01 — 5.3 and the supplier contract cite two different ranges of the same supplier

Lines 2715 and 4747 cite FiniteFlatGroupsAndIntegralPadicHodgeTheory "§§R07.P2–R07.P5"; the `*Needs:*` lines and the scope entry (lines 2775, 2963, 3326, 4368) say "§§R07.P2–R07.P5a". Both resolve; would one range in all six places be meant?

## N02 — The lines this pull request changes mix typographic and straight apostrophes

"R07.3.0’s", "§F.6.4’s" (lines 2715, 2734, 2931) beside "§F.6.4's" (lines 2725, 2911); and "p-adic field" (lines 2712, 2932) without the code span the rest of the README gives `p`.

## N03 — Untouched text: 5.3, line 2769: one Fontaine range may start a page early

"Exposé VIII, … §§2.3.2–2.3.7, pp. 335–339": an earlier review read §2.3.2 as beginning on p. 336. For a separate pull request.

## N04 — Untouched text: 5.3a: the Serre locator looks like a page of the file

"Serre 1970, n° 2.4, cases b), c), p. 10": an earlier review read these cases on the printed page 19-09. For a separate pull request.

## N05 — Untouched text: "From Tau Ceti": `HasNodalReduction` is not listed

3.9a and 6.14 cite `HasNodalReduction` as StableReduction Layer 7's predicate; the "From Tau Ceti" contract does not name `TauCeti.HasNodalReduction`. For a separate pull request.

## N06 — Untouched text: 5.1a and the Examples of Layer 6: two sentences

"of the kernel of `I_K` on `A[m]`" does not name the base field meant, and "The worked comparisons of this roadmap combines" should read "combine". For a separate pull request.

## Previous findings

- R01 — repaired: "For finite `K/ℚ_p` and semistable `A/K`, construct `RaynaudFilteredRealization`" (line 2801); "For finite `K/ℚ_p` construct `RaynaudPeriodComparison`" (line 2887); "For finite `K/ℚ_p`, if `A` has semistable reduction" (line 2933). The repair leaves the point of C01.

The six format notes of the previous report are on text that is unchanged in the respects they name and are carried above under the same numbers.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or supplier at this head | Result |
|---|---|---|---|---|
| `RaynaudFilteredRealization`, Frobenius splitting (lines 2801, 2843–2848) | `k = 𝔽₂`, `B: y²+y=x³`; `k = F̄_p`, `B` ordinary | `𝔽₂`: `q = 2`, roots `±i√2`, `√2 ≠ 2`: separated. `F̄_p`: now outside the domain (finite `K/ℚ_p`) | Coleman–Iovita Ch. I: `K` finite over `ℚ_p` (p. 4); `q = \|k\|`, RH for `B` (p. 12) | Agree; R01 repaired |
| `RaynaudPeriodComparison` (line 2887) | Tate curve over `ℚ₅`, period 5; `K = Frac W(F̄_p)` | `H_Ray` of dimension 2, `N ≠ 0`, `B_st` comparison; second instance excluded by "finite `K/ℚ_p`" | Coleman–Iovita, introduction pp. 2–3, with Ch. I's finite `K` | Agree |
| `PadicComparison`, semistable clause (line 2933) | `g = 1` split Tate curve, `e_K = 2`, period `π⁵` | `D_st` of dimension `2g = 2`, `N_K = 5 = e_K·(5/2)`; domain finite `K/ℚ_p` | §F.6.4: "for all finite `K/ℚ_p`" (scope entry, line 4363); adapter restricted to finite residue field | Agree |
| `PadicComparison`, good-reduction clause (line 2932) | general perfect `k`; `K = Frac W(F̄_p)`, ordinary `B` | `V_p(A)` crystalline; slopes of `D_cris` are `{0,−1}` homologically, `g` each, no `q` needed | Coleman–Iovita, introduction p. 3: any perfect residue field; §R07.3.0: `K` a p-adic field with perfect `k` | Supported; routing: C01 |
| `AbelianVariety.deRham` (lines 2930–2932) | finite `K/ℚ_p`, additive reduction; general `K` | finite `K`: 3.10 + semistable comparison + §F.6.4 descent, all on finite `K`; general `K`: not claimed | §F.6.4 supplies descent for finite `K/ℚ_p`; PadicHodgeRegulators §1.9 and SelmerIwasawaCohomology §4.26 consume on finite `K` | Agree; PadicHodgeTheory §8.3: C02 |

All other statements stand as in the previous review, of `8ee6911`.

- Source locators checked against the text: 0 new; the three Coleman–Iovita locators of the previous review (p. 3, p. 4, p. 12) are the ones the repair rests on and were not re-read. No target of the seeded sample lies in a changed passage (all four changed sentences are in 5.3).
- Cross-roadmap citations resolved at this head: 6 (FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.0 and §R07.P5; NoncommutativeAndEquivariantIwasawa §F.6.4, line 4012 of its README; PadicHodgeTheory §§5.3, 8.3; PadicHodgeRegulators §1.9; SelmerIwasawaCohomology §4.26).
- Library declarations opened at the pin: 0; the change names none.
- The record: 6 layers at the merge base, 6 at the head; 0 headings and 0 Lean declarations removed, added or restated.
- Files changed outside the folder since `8ee6911`: five READMEs (FieldOfNorms, NoncommutativeAndEquivariantIwasawa, PadicDifferentialEquationsAndRigidCohomology, PadicHodgeRegulators, PhiGammaModulesAndIwasawaCohomology), all folders of this pull request; their diff adds no line on this roadmap's objects.
- Automatic checks: all passed at this head; none set aside.
- Elaboration: `sorry` warnings at lines 68, 83, 112, 124 of `Suggested.lean` and nothing else.
- Pull request text against this head: the description's last paragraph ("retain their original domains … cite the general period constructions for the operations that precede those specializations") now describes 5.3 as it stands; no heading, declaration or supplier of this folder is added or dropped.

Dependency check output:

```text
depcheck: 34 roadmaps, 167 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Overlap check: read FaltingsFinitenessAndIsogenyTheorems, AbelianSchemesAndArithmeticModuli, RelativeJacobiansAndIntegralCurveModels; nothing shared (as in the previous review; the change adds no object). The conflicts of other open pull requests with #4880 are in other folders.

Source independence: changed passages only: 4 changed sentences of 5.3 compared with 1 source (Coleman–Iovita, as read for the previous review), none shared (each adds a hypothesis clause); largest share of locators not recounted; contents not compared (no layer added, removed or reordered).

Research link: 5.3, the section this change touches, states the semistable comparison of Coleman–Iovita (1999) for abelian varieties with Fontaine's period rings (1994), on top of Grothendieck's semistable reduction theorem (SGA 7 I, 1972) in 3.10–3.12. Rests on the README's sources and on the Coleman–Iovita text read for the previous review.

## Not verifiable

- Fontaine, Exposé III, §5.2.1, p. 158 (the normalisation `N_K = e_K N_p`): the Astérisque volume was not read; the locator is unchanged from `main`.
- Chapter II of Coleman–Iovita was read only for its statement in the introduction; its standing hypotheses on `K` were not located in the text.

## Source issues

- none

## For the human reviewers

- none
