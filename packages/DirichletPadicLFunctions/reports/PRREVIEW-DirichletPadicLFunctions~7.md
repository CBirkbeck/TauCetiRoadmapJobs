# Review of DirichletPadicLFunctions (pull request #3457 at b157411)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 41 changed lines since `1632de0`. The new §2.6a, its Lean statement `tameKummerCongruence`, the new reference and the description were checked: the congruence itself is true (recomputed in 2,740 cases, and it follows from §2.6 as the text says), but changes are needed. `Suggested.lean` no longer elaborates (R01); the statement excludes p=2 although it holds there (R02); the Lean form is the `ℤ_p`-valued case of a statement the README makes over every O (R03); and Satz 3 of Kubota–Leopoldt, the only source cited, does not state the congruence (R04). There are two small corrections and one format note; one licence question is left for the human reviewers.

## R01 (P1) — `Suggested.lean` does not elaborate: `ω` is a reserved token in this file

The file is the roadmap's acceptance test, and at this head it fails, so nothing in it is tested. Elaborating `TauCetiRoadmap/DirichletPadicLFunctions/Suggested.lean` at the pins gives one error, at line 199 column 5: `unexpected token 'ω'; expected '_' or identifier`. The cause is line 45 of the same file, `open scoped … ContDiff`: Mathlib's `Mathlib/Analysis/Calculus/ContDiff/FTaylorSeries.lean:118` declares `scoped[ContDiff] notation3 "ω"`, so `ω` cannot be a binder name here. (The description says the block was compiled alone, not at this repository's pins; alone it has no such `open`.)

The smallest change: rename the binders `ω`, `hω`, `ω'` (for example `teich`, `hteich`, `teich'`). With only that renaming the file elaborates with `sorry` as the only warning; I checked on a copy.

## R02 (P2) — §2.6a excludes p=2, where the congruence holds by the same proof

The roadmap fixes "a prime p, possibly 2", and its Conventions give the dyadic Teichmüller character `ω₂` of conductor four; a statement for odd p only is a restriction to good primes that the mathematics does not need. "Let p be odd" (README line 501) and `(hp : p ≠ 2)` in Lean are the restriction. The proof of §2.6a uses only `x ≡ ω(x) mod p` on U and the integral tame measure, and `existsUnique_tameMeasure` has no oddness hypothesis. At p=2 with ω trivial modulo 2 the Lean statement without `hp` holds: I computed all nonprincipal quadratic characters of levels 3, 5, 7, 15, 21 for 1≤n≤10 (90 cases, no failure). The sharper dyadic form also holds in those 90 cases: at level `4D`, with `ω₂` of conductor four, `B_(n,η₄)/n ≡ B_(1,η₄ω₂^(n−1)) mod 4`, because `x ≡ ω₂(x) mod 4`.

The smallest change: drop "p odd" and `hp`, so that the statement is modulo p at every prime. Stating the dyadic form modulo 4 at level `4D` as well would be welcome; the description's sentence should then say which.

## R03 (P2) — The README states the congruence over every O; the Lean statement is its `ℤ_p`-valued case, and the README does not say so

A reader matching `tameKummerCongruence` in the README ("values in the integers O of a finite extension of `Q`", congruence "mod pO") to the Lean declaration finds `χ : DirichletCharacter ℤ_[p] D`, which admits only characters of order dividing `p−1` (for example, no quartic character of conductor 5 at p=3, 7, 11). The general statement is statable at the pins in the form `existsUnique_tameMeasure` already uses. This elaborates at the pins (checked, with `sorry`): `η : DirichletCharacter K D` with `∀ a, ‖η a‖ ≤ 1` over `[NontriviallyNormedField K] [IsUltrametricDist K] [CompleteSpace K] [Algebra ℤ_[p] K] [Algebra ℚ K]`, the Teichmüller character as `teich.ringHomComp (algebraMap ℤ_[p] K)` raised to level `D * p`, and the conclusion `‖B_n(η')/n‖ ≤ 1 ∧ ‖B_1(η'·τ^(n−1))‖ ≤ 1 ∧ ‖B_n(η')/n − B_1(η'·τ^(n−1))‖ ≤ ‖(p : K)‖`.

The smallest change: state the Lean theorem over K as above. Otherwise, say in §2.6a that the Lean form is the case `O = ℤ_p` and name the general form in the module docstring as a further target; the first is the one that matches the README.

## R04 (P2) — Kubota–Leopoldt's Satz 3 does not state the congruence it is cited for

"Source: Kubota–Leopoldt, Satz 3, p.336" (README line 507) and the reference "Satz 3, p.336, for the Kummer congruences of §2.6a" send the reader to a theorem that says something else. In the GDZ scan of the article, Satz 3 on p.336 is the existence and uniqueness of the continuous p-adic function `L(s,χ)` for `χ≠ε` with prescribed values at `s=1−m`, `m≡0 mod p−1`, its analyticity, and the pole at `χ=ε`; formula (4) above it gives `L(1−m,χ)=−(1−χω^(−m)(p)p^(m−1))B_(m,χω^(−m))/m`. Neither is a congruence modulo p between `B_(n,χ)/n` and `B_(1,χω^(n−1))`. The article's quantitative bound is Satz 5, p.339: `|L(1,χ)−L(1−s,χ)| ≤ |ps|` when `pq∤f` and `p∤6`. Applied at `s=n` and `s=1` with formula (4), it gives the congruence for primitive characters and `p≥5` only; it covers neither p=3 nor the imprimitive levels of §2.6a.

The smallest change: cite formula (4), p.336, for the interpolation values and Satz 5, p.339, for the bound (noting `p≥5`, primitive), and say that the statement at p=3, at imprimitive level and over O rests on the measure argument of §2.6 given in the text. The proof in §2.6a does not depend on the source, so the statement stands.

## C01 — The count "264 cases" in the first Check does not follow from the ranges it describes

For "every `1≤n≤2p+1` for the primitive characters of conductors 3, 4 and 5 and for the imprimitive characters of levels 12 and 15, at the primes 3 to 13 not dividing the level" I count 76 + 83 + 216 + 152 + 260 = 787 cases (621 if only `ℤ_p`-valued characters are meant), not 264. The claim that there is no exception is true: I found none in 2,740 cases (levels 3, 4, 5, 7, 8, 9, 12, 15, 16, 20, 21; p from 3 to 13; `1≤n≤2p+2`; every nonprincipal `ℤ_p`-valued character). Give the ranges that produce the count, or drop the count and keep the computed values, which are right (`2/5 ≡ 6 mod 7`, `≡ 7 mod 11`; at conductor four, `p=5, n=5`: both sides 0; `p=7, n=7`: both sides 6).

## C02 — Three sentences of the description do not match the head

"for every nonprincipal Dirichlet character χ of level prime to p and every `n ≥ 1`" omits that the head requires p odd (R02 removes the difference). "it read Kubota–Leopoldt at the cited page" stands beside a citation of Satz 3 that does not contain the congruence (R04). "ShortGRH / IdelicReciprocityCountsAndCyclotomicClassGroups §10.2(a)": on `main`, the README of `ShortGRH` has no section 10.2, and no folder has the second name; name the place where that congruence is stated or drop the sentence. After R01, "It has not been compiled at this repository's pins" should become the result at the pins.

## N01 — The *Needs:* line of §2.6a names §2.7, which stands after it

The route as written uses only §2.6 (the integral measure, its interpolation and the difference bound). Say what of §2.7 is used, or drop it from the line.

## Verified sound

| Statement | Instances | Left side | Right side | Result | Change |
|---|---|---|---|---|---|
| §2.6a congruence, README form (level `Dp`, mod pO) | p=7, ψ quadratic of conductor 5, n=2 | `(1−ψ(7)·7)·(2/5)=16/5 ≡ 6 mod 7` | `B_(1,ψω)` at level 35 `≡ 6 mod 7` | holds | none |
| same, p=11 | ψ quadratic mod 5, n=2 | `(1+11)(2/5) ≡ 2·9 ≡ 7 mod 11` | `B_(1,ψω) ≡ 7 mod 11` | holds | none |
| `tameKummerCongruence` (Lean, `ℤ_p`-valued) | 11 levels, p=3…13, n≤2p+2, all nonprincipal `ℤ_p`-valued χ | both sides integral | difference in `pℤ_p` in 2,740 of 2,740 cases | holds | R01, R03 |
| same at p=2, without `hp` | quadratic χ at D=3,5,7,15,21, n≤10 | `B_(n,χ')/n` integral | `≡ B_(1,χ')` mod 2 in 90 of 90; mod 4 at level 4D with `ω₂` in 90 of 90 | holds; `hp` not needed | R02 |
| Negative control: principal χ | D=4, p=3 (n=2,4,6), p=5 (n=4,8), p=7 (n=6) | `B_(n,χ')/n` not p-integral | — | fails, as the third Check says | none |
| Check, conductor four, p=5, n=5 | `B_(5,χ₄)=−25/2` | `(1−5⁴)(−5/2) ≡ 0 mod 5` | `(1−χ₄(5))B_(1,χ₄)=0` | holds | none |
| Check, conductor four, p=7, n=7 | `B_(7,χ₄)=427/2` | `61/2 ≡ 6 mod 7` | `(1−χ₄(7))(−1/2)=−1 ≡ 6` | holds | none |
| Check, n=1 | `ω⁰=1`; Lean `n−1=0` in ℕ | `B_(1,η_p)` | `B_(1,η_p)` | equal; no junk subtraction since `1≤n` | none |
| Proof step: tests `x^n` and `ω^(n−1)(x)x` | §2.6 moment `ζ_η^U(x^k)=(1−η(p)p^(k−1))L(η,1−k)` | `−B_(n,η_p)/n` at k=n | `−B_(1,η_pω^(n−1))` at χ=ω^(n−1), k=1 | sup-norm difference ≤ 1/p; route sound | none |
| Lean `hω` fixes ω | `ω(a)^(p−1)=1`, `ω(a) ≡ a mod p` | Teichmüller lift | wrong model `ω=1`: fails `hω` at a=2, p≥3 | determined | none |
| Source: Kubota–Leopoldt Satz 3, p.336 | read in the GDZ scan | existence, uniqueness, analyticity of `L(s,χ)` | README cites it for a congruence mod p | not supported; Satz 5, p.339 is the bound | R04 |
| Check count | ranges as described | 787 (or 621) | 264 | not reproduced | C01 |

- Previous review: no finding to repair (the earlier report, of another pull request's head, had none).
- Record: the diff only adds §2.6a, one reference and one Lean theorem; no layer, id or item of the README at the merge base is removed or retitled. Nothing changed outside the folder.
- Source locators checked against the text: 1 (Kubota–Leopoldt, pp.336 and 339, OCR of the GDZ scan). The other seeded targets lie in untouched text and were not re-read.
- Library declarations opened at the pin: `DirichletCharacter.generalizedBernoulli` (Tau Ceti `NumberTheory/DirichletCharacter/GeneralizedBernoulli.lean`, the level-N sum with representative N for 0, so level-`Dp` values carry the Euler factors as §2.6a says); Mathlib `ContDiff` notation `ω` (`Analysis/Calculus/ContDiff/FTaylorSeries.lean:118`). No Kummer congruence for generalized Bernoulli numbers exists in the pinned Tau Ceti (searched by object).
- Cross-roadmap citations resolved: CyclotomicClassGroupsAndStickelberger §3.1 (on `main`, earlier in the merge order; it has the untwisted congruences and the Teichmüller comparison and names this roadmap as a consumer); §§1.6, 2.6, 2.7 of this README.
- Elaboration: one error (R01); with the three binders renamed, `sorry` is the only warning, and the elaborated type of `tameKummerCongruence` keeps every binder. One-tactic probes (`simp`, `rfl`, `infer_instance`, `exact` with zeros) do not close it: not padding.
- Dependency check: `depcheck: 35 roadmaps, 264 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read CyclotomicClassGroupsAndStickelberger, EulerSystemsCyclotomicMainConjecture, ColemanPowerSeries, ColemanIntegration, IntegralIwasawaTheory, ArithmeticKTheory; untwisted Kummer congruences and `B_(1,ω^(k−1))` comparison: CyclotomicClassGroupsAndStickelberger §3.1 (ArithmeticKTheory cites it); twisted congruence for tame characters: this roadmap, no other owner found; the other open pull request touching this folder changes references only and merges cleanly.
- Source independence: changed passages only; 5 passages (statement, proof paragraph, Checks, reference line, Lean docstring) compared with 1 source (Kubota–Leopoldt, German), none shared; largest share Rodrigues Jacinto–Williams as in the earlier full review; arrangement not compared, no layer added, removed or reordered.
- Research link: the roadmap realises Dirichlet L-values as moments of p-adic measures and builds Kubota–Leopoldt p-adic L-functions, following Rodrigues Jacinto–Williams (2025), Kubota–Leopoldt (1964), Morita (1975), Gross–Koblitz (1979); rests on the README's summary and references, and on Kubota–Leopoldt as read.

## Not verifiable

- The Tau Ceti pull requests and the external formalisation named in the description were not opened.
- Washington §5.1 and the other limits recorded by the earlier reviews are unchanged; untouched text was not re-read.

## Source issues

- none

## For the human reviewers

- Licence: the description names an existing formalisation of the conductor-five case in a repository of the author (`FiveFiveBridgeG12.lean`, stated Apache-2.0) and says the specification does not follow it; I did not open it or compare the Lean statement with it.
