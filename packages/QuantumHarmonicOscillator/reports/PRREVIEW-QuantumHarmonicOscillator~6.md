# Review of QuantumHarmonicOscillator (pull request #3033 at 04f7360)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: after the move to the new pins, the pinned Tau Ceti proves the first two statements of 4.0 (polynomial growth of the Schwartz seminorms of the Hermite functions), yet the README still sets them as targets and `Suggested.lean` still states them with `sorry`; each closes with one `exact` of the library theorem. The third statement of 4.0, the new import and the corrected file path are right. There are three small corrections and one format note, none blocking, and three facts for the human reviewers.

## R01 (P2) — The first two statements of 4.0 are theorems of the pinned Tau Ceti, and are still set as targets and stated with `sorry`

A new roadmap cites what the pinned library has and does not plan it again; as the text stands an implementer is asked to prove two results that are proved, and the acceptance test counts them among its ten open headlines. The README says so itself and then contradicts it: "At the pins Tau Ceti has the first two, with the same names and statements … They are still stated here; they are discharged by citation" (4.0, lines 454–457), after "Prove `exists_seminorm_hermiteSchwartzMap_le`" and "Prove `exists_hermiteSchwartzMap_le_of_continuous`" (lines 444, 447) and "All three proved here" (line 454), and beside "Owned here: … the polynomial growth of the Schwartz seminorms of the Hermite functions" in the scope section (line 650).

At the pin, `TauCeti.exists_seminorm_hermiteSchwartzMap_le` and `TauCeti.exists_hermiteSchwartzMap_le_of_continuous` are in `TauCeti/Analysis/SpecialFunctions/Hermite/Function/Schwartz/Seminorm.lean`, with statements identical to those of `Suggested.lean` (lines 223–234) up to the notation `𝓢(ℝ, ℝ)`. On a copy of the two declarations that imports that module, `exact TauCeti.exists_seminorm_hermiteSchwartzMap_le k m` and `exact TauCeti.exists_hermiteSchwartzMap_le_of_continuous p hp` close them. The third statement, `hasSum_hermiteSchwartzMap_expansion`, is not in the pinned library and remains a real target.

The smallest change: remove the two theorems from `Suggested.lean` (eight headlines remain; the import of `Schwartz.Basic` still suffices, since the third statement uses only `TauCeti.hermiteSchwartzMap`). In 4.0, keep the section and its number, replace the two "Prove" sentences by the statement that these are the two library theorems, by name, and reduce steps (a)–(d) of the route to that citation, with `TauCeti.hermiteFunction_sq_le` for (a); "All three proved here" becomes a statement about the third alone. Put the two names on the *Needs:* lines of 4.0 and 4.2 and under "From Tau Ceti", move the polynomial growth from "Owned here" to the list "Already in the library or on main", and cite the library name where 4.2 step (ii) uses the bound (line 593). The Checks of 4.0 on the growth bound can stay as Checks of the cited theorems.

## C01 — SegalBargmannSpaceAndCoherentStates does not develop the Segal–Bargmann transform from the ladder theorem of this roadmap

Unchanged from the previous review. The scope section says the transform and coherent states are what "the roadmap SegalBargmannSpaceAndCoherentStates develops from the ladder theorem here" (line 682). At its open head that roadmap builds on SpecialFunctionsAffineHeisenbergGroups, and names 1.1–1.2 of this roadmap as "instantiated in an Example" (`TauCetiRoadmap/SegalBargmannSpaceAndCoherentStates/README.md`, supplier contract for this roadmap).

The clause would be true as "and which the roadmap SegalBargmannSpaceAndCoherentStates develops, with the ladder theorem here instantiated on the Fock space as an Example".

## C02 — The transfer of the seminorm bound to complex Schwartz space in 4.2 is also in the pinned Tau Ceti

Step (ii) of the route of 4.2 (lines 583–594) builds the complex Hermite function as the image of `TauCeti.hermiteSchwartzMap n` under `SchwartzMap.postcompCLM Complex.ofRealCLM` and argues that the seminorms and the `L²` class are unchanged. At the new pin these are `TauCeti.complexHermiteSchwartzMap`, `TauCeti.seminorm_complexHermiteSchwartzMap`, `TauCeti.toLp_complexHermiteSchwartzMap` and `TauCeti.exists_seminorm_complexHermiteSchwartzMap_le` (`.../Hermite/Function/Schwartz/Complex.lean`), so an implementer following the route would rebuild them. Naming them in the route and in the *Needs:* line of 4.2 is enough; no statement changes.

## C03 — The description counts ten open headlines and says that no theorem closes in one tactic

The description says of `Suggested.lean` that "its 10 headline theorems are `sorry`" and, under AI use, reports "a one-tactic probe of every theorem (none closes)". At this head two of the ten close with one `exact` (R01). After the repair of R01 the right text is eight headline theorems, and the bullet on 4.0 would say that the first two statements are cited from Tau Ceti and that the convergence of Hermite expansions in Schwartz space is the target.

## N01 — The Mathlib supplier bullet for 4.0 lacks the two inputs of its route

Unchanged from the previous review: the *Needs:* line of 4.0 lists `WithSeminorms.tendsto_nhds` and `tendsto_tsum_compl_atTop_zero` (lines 508–509); the bullet for 4.0 under "From Mathlib" (line 704) lists only the other three names.

## Previous findings

The previous report, of `7c5e877`, raised no finding; its small correction and two format notes are accounted for here.

- C01 (scope clause on SegalBargmannSpaceAndCoherentStates) — not repaired: "which the roadmap SegalBargmannSpaceAndCoherentStates develops from the ladder theorem here" (line 682). Written again as C01.
- N01 (sentences on Tau Ceti after the pin) — repaired: "At the pins Tau Ceti has the first two, with the same names and statements, in `TauCeti/Analysis/SpecialFunctions/Hermite/Function/Schwartz/Seminorm.lean`" (lines 454–455), true at the pin; the pin now containing them is what R01 is about.
- N02 (Mathlib bullet for 4.0) — not repaired: "`SchwartzMap.seminorm`, `schwartz_withSeminorms`, `Seminorm.bound_of_continuous` (4.0)" (line 704). Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `exists_seminorm_hermiteSchwartzMap_le` (4.0, first) | copy importing `Schwartz/Seminorm`; `k = m = 0` | `exact TauCeti.exists_seminorm_hermiteSchwartzMap_le k m` closes it; `k = m = 0`: `sup |hₙ| ≤ √(2(n+1))`, so `C = 2`, `N = 1` | true; already in the pinned library | R01 |
| `exists_hermiteSchwartzMap_le_of_continuous` (4.0, second) | same copy; `p = 0` | `exact TauCeti.exists_hermiteSchwartzMap_le_of_continuous p hp` closes it; `p = 0`: `0 ≤ C`, any `C ≥ 0` | true; already in the pinned library | R01 |
| `hasSum_hermiteSchwartzMap_expansion` (4.0, third) | search of the pinned Tau Ceti; `f = h₃`; `f = 0` | no `HasSum` statement on `hermiteSchwartzMap` in `Hermite/Function/Schwartz/` (Basic, Seminorm, Complex); `f = h₃`: `cₙ = δ_{n3}`, sum `h₃`; `f = 0`: zero series | holds; a real target | none |
| Supplier path of `TauCeti.hermiteSchwartzMap` | pinned Tau Ceti | defined in `Hermite/Function/Schwartz/Basic.lean`; `Schwartz.lean` no longer exists, `Schwartz/` holds Basic, Complex, Seminorm | README path and new import correct | none |
| `TauCeti.hermiteFunction_sq_le` (step (a) of 4.0) | pinned Tau Ceti; `n = 0`, `x = 0` | statement `hermiteFunction n x ^ 2 ≤ 2 * (n + 1)` in `Schwartz/Seminorm.lean`; `h₀(0)² = π^(−1/2) ≈ 0.564 ≤ 2` | as the README cites it | none |
| 4.2 step (ii), complex transfer | pinned Tau Ceti | `seminorm_complexHermiteSchwartzMap`: `seminorm ℂ k m` of the complexified `hₙ` equals `seminorm ℝ k m (hermiteSchwartzMap n)`; agrees with the README's argument | holds; in the library | C02 |

The rows for the untouched statements stand as in the previous review, of `7c5e877`.

- Changed passages reviewed: the parenthesis after the three statements of 4.0, the sentence of the scope section on what a pinned library states, the file path of `TauCeti.hermiteSchwartzMap` in the supplier contracts, the import line of `Suggested.lean`; and what depends on them (the two Lean statements, 4.2 step (ii), the *Needs:* lines).
- Source locators checked against the text: 0; the changed passages cite no source. The seeded sample falls in the changed text only at 4.0.
- Library declarations opened at the pin: `TauCeti.exists_seminorm_hermiteSchwartzMap_le`, `TauCeti.exists_hermiteSchwartzMap_le_of_continuous`, `TauCeti.hermiteFunction_sq_le` (`Schwartz/Seminorm.lean`), `TauCeti.hermiteSchwartzMap` (`Schwartz/Basic.lean`), `TauCeti.complexHermiteSchwartzMap` with its three lemmas (`Schwartz/Complex.lean`).
- Cross-roadmap citations resolved: SegalBargmannSpaceAndCoherentStates at its open head (C01). FractionalFourierTransform, an open new roadmap, cites 4.0 of this roadmap for the first statement; the section number stays under the repair of R01.
- Elaboration: `Suggested.lean` elaborates at the new pins with `sorry` the only warning (10 theorems). One-tactic probe on a scratch copy: the two theorems of R01 close with `exact`. Automatic checks: all passed.
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against the base.
- The pull request's title and description against this head: the import line and the sentence on 4.0 agree with it; see C03.

Overlap check: read SegalBargmannSpaceAndCoherentStates (supplier contract for this roadmap) and FractionalFourierTransform (its citation of 4.0), and OrnsteinUhlenbeckSemigroup as in the previous review; the polynomial growth of the Schwartz seminorms of the Hermite functions is owned by the pinned Tau Ceti (R01); the ladder theorem (1.1–1.2) and the convergence of Hermite expansions in Schwartz space are owned here; nothing else shared.

Source independence: changed passages only; 3 passages (the parenthesis of 4.0, the scope sentence, the supplier path) compared with 0 sources, since none has a source counterpart; largest share Dixmier, 5 of 12 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 2 is the uniqueness theorem of Dixmier (1958), sharpening Rellich (1946), for the canonical commutation relation; Layers 3–4 are Mehler's formula (DLMF 18.18.28) for the oscillator semigroup and group, tied to the Ornstein–Uhlenbeck semigroup and, in 4.2, to the metaplectic action of rotations. Rests on the README and on Dixmier's text.

## Not verifiable

- Teschl, 2nd ed., Dixmier (1958) and Rellich (1946): not opened this round; the change does not touch the passages that cite them.
- The physlib development named in the scope section was not compared with `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Duplication at the pin: the pinned Tau Ceti proves the first two statements of 4.0 under the same names (`TauCeti/Analysis/SpecialFunctions/Hermite/Function/Schwartz/Seminorm.lean`); the README says so and `Suggested.lean` still states them with `sorry` (R01).
- Licence: the README (scope section, "Related formal work") names the physlib library's oscillator development and says nothing is taken from it; the declarations of `Suggested.lean` were not compared with that repository.
- Scope: five of the seven original targets (1.1, 1.2, 3.1, 4.1, 4.2) and 4.0 are marked "Proved here" and carry no refereed locator for the statement itself; the cited sources are Dixmier (Compositio Math., 1958), Teschl (AMS, 2014) and DLMF.
