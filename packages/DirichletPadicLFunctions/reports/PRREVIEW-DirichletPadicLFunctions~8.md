# Review of DirichletPadicLFunctions (pull request #3457 at ccac8a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `b157411`: accepted. The four findings of the previous review are repaired: `Suggested.lean` elaborates with `sorry` as its only warning, §2.6a and `tameKummerCongruence` now hold at every prime and over the general coefficient field, and the citation is to formula (4), p.336, and Satz 5, p.339, of Kubota–Leopoldt, which say what the text takes from them. I recomputed the Check's counts (841 cases, 816 at odd p, 324 failures modulo `p²`) and found them exact, and tested the general-coefficient statement on characters that are not `ℤ_p`-valued. There is one small correction, not blocking; one licence question is left for the human reviewers.

## C01 — The sentence of §2.6a describing the Lean hypotheses omits characteristic zero

"a complete ultrametric field K with a bounded `Z`-algebra action, and η with values of norm at most 1" (README line 507) is satisfied by `K = F_p((t))` with `ℤ_p` acting through its residue field, where the Bernoulli values `B_(n,η_p)/n` are not defined. The Lean statement has `[Algebra ℚ K]`, and the Conventions say that characteristic zero "is imposed exactly where indicated"; §2.6a does not indicate it. Add "of characteristic zero" to the sentence.

## Previous findings

- R01 — repaired: the binders are `teich`, `hteich`, `teich'`; the file elaborates at the pins with `sorry` as the only warning (23 warnings, no error).
- R02 — repaired: "Let p be a prime, possibly 2"; `hp : p ≠ 2` is gone; the text says the congruence is modulo 2 at p=2 and that the sharper form modulo 4 is not this target.
- R03 — repaired: `η : DirichletCharacter K D` with `‖η a‖ ≤ 1` over the coefficient hypotheses of `existsUnique_tameMeasure`; the conclusion is three norm inequalities, the last against `‖(p : K)‖`; the README says so.
- R04 — repaired: "Kubota–Leopoldt, formula (4), p.336, for the interpolation values, and Satz 5, p.339, for the bound", with the limits (primitive χ, `p≥5`) stated; both locators read in the scan.
- C01 — repaired: the ranges are restated (every nonprincipal `Z`-valued character of levels 3, 4, 5, 12, 15, primes 2 to 13) and give 841; recomputed.
- C02 — repaired: the description states every prime including 2, the general coefficient field, the new locators and the result of the build; the sentence naming a section of another roadmap that is not there is gone.
- N01 — repaired: the *Needs:* line of §2.6a no longer names §2.7.

## Verified sound

| Statement | Instances | Left side | Right side | Result | Change |
|---|---|---|---|---|---|
| `tameKummerCongruence`, `ℤ_p`-valued η | levels 3, 4, 5, 12, 15; p=2…13 prime to level; `1≤n≤2p+1`; all nonprincipal `ℤ_p`-valued η | `v_p(B_(n,η_p)/n) ≥ 0` in 841 of 841 | `v_p(B_(1,η_pω^(n−1))) ≥ 0`, `v_p(difference) ≥ 1` in 841 of 841 | holds | none |
| Check count | same ranges | 841 total, 816 at odd p | README: 841, 816 | equal | none |
| Check, "modulo `p²` fails in 324" | same ranges | `v_p(difference) < 2` in 324 cases | README: 324 | equal; modulus p is sharp | none |
| same, K = `ℚ_3(ζ_3)` (ramified), η cubic mod 7 | n=2 | `−2/7 − (20/7)ζ` | `−2 − 2ζ`; difference `12/7 − (6/7)ζ ∈ 3O` | holds; 12 of 12 for n≤12 | none |
| same, K = `ℚ_2(ζ_3)`, p=2, ω trivial | cubic η mod 7, n=2 | `16/7 + (6/7)ζ` | `0` (η even); difference in `2O` | holds; 12 of 12 | none |
| same, K = `ℚ_2(i)` (ramified), p=2 | quartic η mod 5, n=3 | `12/5 − (14/5)i` | `−4/5 + (2/5)i`; difference `(16/5)(1−i) ∈ 2O` | holds; 12 of 12 | none |
| same, K = `ℚ_3(i)` | quartic η mod 5, n=3 | `−14/5 + (38/5)i` | `−2/5 − (4/5)i`; difference `−12/5 + (42/5)i ∈ 3O` | holds; 12 of 12 | none |
| Dropped hypotheses `IsUnit (D:K)`, `‖(D:K)‖=1` | bounded action, `p∤D` | `‖D‖_K ≤ ‖D‖_p = 1` | `1 ≤ ‖D⁻¹‖_p‖D‖_K = ‖D‖_K` | automatic; not needed in the signature | none |
| Bound `‖(p:K)‖` under a rescaled norm | `K=ℚ_p` with norm `|x|_p²` (bounded action holds) | test difference `x^n − ω^(n−1)(x)x = p·g`, g integral | value `p·∫g`, norm `≤ ‖p‖_K = p⁻²` | `‖(p:K)‖` is the right bound, not `p⁻¹` | none |
| `hteich` at p=2 | `a=1` only | `toZMod(teich 1) = 1` | holds for the trivial character, the only one mod 2 | teich determined at every p | none |
| README sentence on the Lean hypotheses | `K = F_p((t))`, `ℤ_p` acting through `F_p` | satisfies the sentence | no `ℚ`-algebra; Bernoulli values undefined | sentence omits characteristic zero | C01 |
| Source: Kubota–Leopoldt (4), p.336 | scan, page headed 336 | `L(1−m,χ)` with factor `1 − χω^(−m)(p)p^(m−1)` and `B_m/m` | README: "interpolation values" | supported | none |
| Source: Kubota–Leopoldt Satz 5, p.339 | scan, page headed 339 | `|L(1,χ) − L(1−s,χ)| ≤ |ps|` when `pq∤f` and `p∤6` | README: the bound, "primitive χ and `p≥5` only" | supported | none |

The rows of the previous review for untouched statements stand as in that review, of `b157411`.

- Source locators checked against the text: 2 (Kubota–Leopoldt formula (4), p.336, at `fff67f90…` line 414; Satz 5, p.339, at lines 559–560; OCR of the GDZ scan, printed page numbers read from the running heads).
- Library declarations opened at the pin: `DirichletCharacter.generalizedBernoulli` (Tau Ceti `NumberTheory/DirichletCharacter/GeneralizedBernoulli.lean`: needs `[CommRing R] [Algebra ℚ R]`, representative N for the class 0). No twisted Kummer congruence in the pinned Tau Ceti (searched by object and by name).
- Cross-roadmap citations resolved: CyclotomicClassGroupsAndStickelberger §3.1 (on `main`, "Bernoulli evaluation and p-adic congruences", earlier in the merge order); §2.6 of this README (`tameCharacterValue_sub_le` and the interpolation formula are there).
- Elaboration of `Suggested.lean` at the pins: no error, `sorry` the only warning. The elaborated type of `tameKummerCongruence` keeps every binder. One-tactic probes (`simp`, `rfl`, `intros; simp_all`, three `simp`s) do not close it: not padding.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: the change since `b157411` edits §2.6a, one reference line and one Lean theorem; no layer, id or item is removed or retitled; nothing changed outside the folder. The description and title agree with this head.
- Overlap check: read CyclotomicClassGroupsAndStickelberger, EulerSystemsCyclotomicMainConjecture, ColemanPowerSeries, ColemanIntegration, IntegralIwasawaTheory, ArithmeticKTheory (as in the previous review; this round re-read CyclotomicClassGroupsAndStickelberger §3.1 and searched all roadmaps for the congruence); untwisted Kummer congruences: CyclotomicClassGroupsAndStickelberger §3.1; twisted congruence for tame characters: this roadmap, no other owner; the other open pull request touching this folder changes references only and merges cleanly.
- Source independence: changed passages only; 4 passages (the coefficient paragraph, the source sentence, the first Check, the Lean docstring) compared with 1 source (Kubota–Leopoldt, German), none shared; largest share Rodrigues Jacinto–Williams as in the earlier full review; arrangement not compared, no layer added, removed or reordered.
- Research link: the roadmap realises Dirichlet L-values as moments of p-adic measures and builds Kubota–Leopoldt p-adic L-functions, following Rodrigues Jacinto–Williams (2025), Kubota–Leopoldt (1964), Morita (1975), Gross–Koblitz (1979); rests on the README's summary and references, and on Kubota–Leopoldt as read.

## Not verifiable

- The Tau Ceti pull requests and the external formalisation named in the description were not opened.
- The sharper dyadic congruence modulo 4 that §2.6a mentions and excludes was not recomputed this round (the previous review computed it in 90 cases).
- Washington §5.1 and the other limits recorded by the earlier reviews are unchanged; untouched text was not re-read.

## Source issues

- none

## For the human reviewers

- Licence: the description names an existing formalisation of the conductor-five case in a repository of the author (`FiveFiveBridgeG12.lean`, stated Apache-2.0) and says the specification does not follow it; I did not open it or compare the Lean statement with it.
