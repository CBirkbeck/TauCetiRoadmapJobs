# Review of EffectiveClassNumbers (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: no finding remains in this unchanged folder, and the title and description match its citation-only revision. There are no small corrections or format notes. Fingerprint classification remains unverified; no question requires a human decision.

## Previous findings

- C01 — repaired: the supplier heading in `TauCetiRoadmap/EffectiveClassNumbers/README.md`, line 1163, still includes AL.3.3.3; line 1165 identifies its archimedean realization as an input to §3.1. No blocking findings were carried forward.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §3.1 balanced Gamma quotient, the growth adapter named by the supplier summary | Γ(3+it)/Γ(1+it), t=0, 2, −2 | Recurrence gives 2, −2+6i, −2−6i; (1+it)(2+it) gives the same; norms 2, √40, √40 | Polynomial growth agrees; no change. |

Rows for untouched statements stand as in the previous review, of `b41d2ab`.

- Incremental scope: 0 changed lines since `b41d2ab`; no section, target, source or Lean declaration changed, so no seeded source locator requires rechecking.
- Source locators newly checked: 0; library declaration opened: `Complex.Gamma_add_one`, `Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean:312`.
- Supplier repair: AL.3.3.3 was reread on main and at this head; both retain the representation and strip-boundedness hypotheses. No supplier passage used here changed since `b41d2ab`.
- Automatic checks at this head: all passed, including the targeted build, dependency check, section check and supplier-gap check; none set aside.
- Independent dependency output: `depcheck: 155 roadmaps, 806 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Independent elaboration: `lake env lean` succeeds with only ten `sorry` warnings. The 17 declarations are unchanged; the earlier signature and padding checks stand.
- PR text and scope: “Align the supplier summaries for class-number growth” describes the three-line revision against main; no layer or Lean declaration is removed. All outside changes belong to the named PR-owned folders or its fingerprint record; `core = true` remains present.
- Filed text: none found.

Overlap check: the prior audit of ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI and QuadraticCharactersAndReduction stands. AutomorphicLFunctionsAndLocalFactors owns archimedean realization; EffectiveClassNumbers owns its finite self-pair growth adapter. No cited id is reported dropped; the description retains the merge-order arrangement with #4629.

Source independence: 0 passages compared with sources (changed passages only: none). No source or locator changed. The prior wording and reuse assessment stands; arrangement was not compared again because no layer changed.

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
