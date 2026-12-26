# Review of PeriodsAndSpecialValues (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `ff00df2`: one sentence of PS.1.9, which now builds the Hecke motive from h¹ of CM abelian varieties and h⁰ of finite étale F-schemes, as the previous review's first format note suggested. The change is correct and agrees with the section's route and Checks. The verdict is accepted: no findings, no small corrections and one format note carried from the previous review, not blocking; nothing is left for a human to decide.

## N01 — Code-font names that the cited supplier does not declare

As in the previous reviews: in PS.1.1 (line 216) and in the supplier contract for PotentialModularityAndCompatibleSystems (line 2560), `rankZeroSystem`, `partialLFunction`, `lFunction`, `partialLFunction_converges`, `partialLFunction_eq_of_lambda` and `completedLFunction` are attributed to §§1.7 and 1.15 of that roadmap, whose README and `Suggested.lean` do not contain them (searched again at this head: no occurrence), so a reader who searches for them finds nothing. Prose ("the rank-zero family of §1.7") would suit. This pull request edits line 216 only in its citation of AutomorphicGaloisRepresentationsPartII; line 2560 is not its text, and the wording of both could as well go in a separate pull request.

## Previous findings

The previous report (at `ff00df2`) had no findings and no small corrections; its two format notes are accounted for here.

- N01 — repaired: line 458 now reads "built from the motives h¹ of abelian varieties with complex multiplication and h⁰ of finite étale F-schemes"; nothing else in the sentence changed.
- N02 — not repaired: the names stand at lines 216 and 2560; written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| PS.1.9, building blocks of M(χ): h¹ of CM abelian varieties, h⁰ of finite étale F-schemes, duals, Tate twists, tensor products, idempotent factors | quadratic character of ℚ of conductor 4; N_ℚ; ψ of y² = x³ − x over ℚ(i) | h⁰(Spec ℚ(i)) has rank 2 = unit ⊕ sign line, F∞ = −1 on the sign line (h¹ of it would be 0). N_ℚ: dual of the Tate twist of h⁰(Spec ℚ), ℚ(−1), Frobenius p. ψ: σ-component of h¹(C), type (1, 0) | agrees with the route ("an Artin motive twisted by a Tate motive") and with the first three Checks | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.1.9 | GlobalNumberFields Layers 9–10 | yes, "Layer 9: Hecke and ray class characters", "Layer 10: archimedean characters, infinity types, and cyclotomic arithmetic" (completed roadmap) | yes | unchanged citation |
| PS.1.9 | ComplexMultiplicationAndExplicitReciprocity §4.1 | yes, "Attached character, coefficient components and Frobenius" | yes | unchanged |
| PS.1.9 | ShimuraVarieties §§5.3, 5.5, 5.8 and 5.10 | yes, four headings (CM abelian varieties, number-field models, Shimura–Taniyama, main theorem) | yes | unchanged |
| PS.1.9 | ShimuraVarieties §7.0b | yes, "Taniyama extension and torsors" | yes | unchanged |
| PS.1.9 | ShimuraVarieties §7.0i | yes, "Absolute Hodge tensors on abelian varieties" | yes | unchanged |
| PS.1.9 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, the l-adic character of an algebraic Hecke character | yes | unchanged |
| PS.1.9 | MotivesAndAlgebraicCycles Layer 1 | yes, "pure motives, twists, and duality" | yes: projectors | unchanged |
| PS.1.9 | MotivesAndAlgebraicCycles §6.10 | yes, "Artin and pure Tate acceptance cases" | yes: the Artin motives the changed sentence now names as h⁰ | unchanged |
| PS.1.9 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes, 2.1 through 2.8 | yes: realizations | unchanged |

- Source locators checked against the text: 0 new; the changed sentence alters no locator (Kufner, Definition 3.2 and Theorem 3.3, stand as read in the earlier full review).
- Seeded sample ("Fixed-fibre projective map", "Residue coordinates and the small prime"): both lie in Layer PS.8, outside the changed passage; they stand as checked in the earlier full review.
- Cross-roadmap citations resolved: 9, all of the *Needs:* paragraph of PS.1.9 (table above); 0 missing.
- Record check: since `ff00df2` the folder differs in one line of the README; `Suggested.lean` did not change. Against main: 0 headings removed, 5 added, 0 layers removed or retitled.
- Elaboration of `Suggested.lean`: exit 0, 13 warnings, all `declaration uses sorry`.
- Automatic checks: the worker's run passed every check on this head; one note about the bare `import Mathlib`, form only.
- Dependency check: `depcheck: 152 roadmaps, 820 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Pull request text: its sentence on PS.1.9 ("the rank-one motives of algebraic Hecke characters are a new PeriodsAndSpecialValues §PS.1.9") describes this head; the description names the other open pull request that changes this folder and says whichever merges second is rebased, so the conflict in this README has a stated order. The files changed outside the folder since `ff00df2` are all in the pull request's own roadmap folders or its fingerprint-change record.
- Filed text: none found.

Overlap check: read BorelRegulators, KatoEulerSystems, NoncommutativeAndEquivariantIwasawa; nothing shared with the changed passage.

Source independence: changed passages only; 1 passage (the changed sentence of PS.1.9) compared with 1 source, Kufner Definition 3.2, none shared: the changed words are a standard name (h⁰); largest share and contents not compared again (no layer added, removed or reordered).

Research link: The roadmap states Deligne's critical-value conjecture (Deligne, 1979), the Bloch–Kato conjecture (1990) and the Burns–Flach equivariant Tamagawa number conjecture (2001), and plans Brown's theorem on mixed Tate motives over ℤ (2011); PS.1.1 supplies the motivic Euler products they use. Rests on the README's summary and references.

Scope: mainstream mathematics — Deligne (Proc. Sympos. Pure Math. 33, 1979), Bloch–Kato (Grothendieck Festschrift I, 1990), Burns–Flach (Documenta Math. 6, 2001), Deligne–Goncharov (Ann. Sci. ÉNS 38, 2005), Brown (2011 preprint read), Nikulin (Izv. 43, 1979); Burns–Flach and Nikulin venues read on their first pages, the others from the README.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made, so they were not checked.
- Whether Deligne's text states the motive of an algebraic Hecke character in the form of PS.1.9: the manifest records it as cited by locator only, so it was not read; the section cites Kufner, which was read in an earlier review.

## Source issues

- none

## For the human reviewers

- none
