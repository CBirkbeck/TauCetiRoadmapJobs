# Review of EffectiveClassNumbers (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** Accepted: the omitted archimedean supplier citation is restored, and its explanatory sentence agrees with the supplier. There are no findings, small corrections or format notes. The fingerprint classification remains unverified; no question requires a human decision.

## Previous findings

- C01 — repaired: the supplier-contract heading at line 1163 includes AL.3.3.3; line 1165 identifies its archimedean realization of holomorphic multiples as an input to the growth adapter in §3.1. No blocking finding was carried from the previous report.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Archimedean realization cited at line 1165 | n=m=1, trivial real characters; Gaussian test at s=2, measure dx/abs(x); zero test | ∫ℝ abs(x)exp(−πx²)dx=1/π=Γℝ(2); zero test gives 0=0 | Normalization and linearity agree; the citation preserves the supplier's boundedness and representation hypotheses. |
| §3.1 growth adapter cited by the added sentence: balanced Gamma quotient | Γ(2+it)/Γ(1+it), t=0 and t=1 | Quotient 1 and 1+i; norms 1 and √2; recurrence gives the same values | Agrees; cancellation leaves polynomial growth, not exponential growth. |

Rows for untouched statements stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Supplier heading, line 1163 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes, line 1422 | yes | Analytic pair factors. |
| Supplier heading and added sentence, lines 1163–1165; §3.1 adapter | AutomorphicLFunctionsAndLocalFactors §AL.3.3.3 | yes, line 1473 | yes | Holomorphic multiples with strip bounds; equal-rank realization by finite sums. Identical on main and at this head. |
| Supplier paragraph, line 1165 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes, line 1729 | yes | Completed self-pair poles at 0 and 1. |
| Supplier paragraph, line 1165 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes, line 1746 | yes | Global functional equation. |
| Supplier paragraph, line 1165 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes, line 1758 | yes | Boundary nonvanishing, meromorphic at poles. |
| Supplier paragraph, line 1165 | AutomorphicLFunctionsAndLocalFactors §AL.3.9.3 | yes, line 1894 | yes | Entire niceness excludes the pole case, as the paragraph specifies. |
| Supplier paragraph, line 1165 | AutomorphicLFunctionsAndLocalFactors §AL.3.9.4 | yes, line 1904 | yes | Completed strip bounds outside fixed pole neighborhoods; finite growth remains owned by §3.1. |
| Supplier heading, line 1163 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes, line 2382 | yes | Transport of supplied local comparisons. |
| Supplier heading, line 1163 | AutomorphicLFunctionsAndLocalFactors §AL.5.3.2 | yes, line 2573 | yes | Central vanishing and parity. |
| Supplier heading, line 1163 | AutomorphicLFunctionsAndLocalFactors §AL.5.4.2 | yes, line 2625 | yes | Ramified-character twist of an unramified representation. |

- Changed passages: two lines replaced, no section, target, source or Lean declaration added; the seeded sample touches none of these passages.
- Source locators newly checked: 0. The added sentence identifies an existing supplier target; it adds no literature claim.
- Library declarations opened: `Complex.Gamma_add_one`, `Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean:312`; `PhragmenLindelof.vertical_strip`, `Mathlib/Analysis/Complex/PhragmenLindelof.lean:275`.
- Cross-roadmap citations: the ten supplier ids above resolved; AL.3.3.3 and the five cited analytic sections AL.3.6.1–AL.3.6.3, AL.3.9.3–AL.3.9.4 agree verbatim with main.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check. Independent dependency check: `depcheck: 73 roadmaps, 267 edges, 0 problem(s)`. Independent section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Independent elaboration: `lake env lean` succeeds with only ten `sorry` warnings; Suggested.lean is unchanged. No changed signature requires a new binder or one-tactic probe.
- PR text: the description explicitly says “Align the supplier summaries for class-number growth”; this matches the change. Against the merge base, all outside files belong to the named PR-owned folders or its fingerprint record. `core = true` is present.
- Filed text: none found.

Overlap check: read the scope of ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI and QuadraticCharactersAndReduction; the added citation creates no new ownership. AutomorphicLFunctionsAndLocalFactors owns archimedean realization; EffectiveClassNumbers owns its finite self-pair growth adapter. The earlier overlap audit stands; the description addresses merge order with #4629, and no cited id is reported dropped.

Source independence: 0 source passages compared (changed passages only); the added wording identifies the supplier's mathematical target. No source locator was added. Arrangement not compared again: no layer was added, removed or reordered.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Oesterlé, Astérisque 121–122 (1985); Goldfeld, Astérisque 41–42 (1977); Buhler–Gross–Zagier, Math. Comp. 44 (1985); Montgomery–Weinberger, Acta Arith. 24 (1974), venues read in the texts; Gross–Zagier, Invent. Math. 84 (1986), by citation only.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made; the kinds in the pull request's fingerprint-change record were not checked.
- O88 remains waived and GZ86 uncertified; neither source is touched by this change.

## Source issues

- none

## For the human reviewers

- none
