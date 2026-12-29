# Review of PeriodsAndSpecialValues (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** An incremental re-review at an unchanged head (0 lines changed in the folder since `5ec944d`), made to read the pull request's title and description against the folder's change. The description's sentences about this roadmap are true at this head; it leaves out that the new §PS.1.9 gives the roadmap three new suppliers. The verdict is accepted: no findings, one small correction (to the description) and one format note carried from the previous review, neither blocking; nothing is left for a human to decide.

## C01 — The description does not say that PeriodsAndSpecialValues gains three suppliers

A reader who plans the merge order from the description learns that §PS.1.9 is new, but not that it makes this roadmap depend on roadmaps it did not name before. At the merge base the README mentions none of GlobalNumberFields, ComplexMultiplicationAndExplicitReciprocity and ShimuraVarieties (0 occurrences each); at this head the *Needs:* paragraph of PS.1.9 (line 480), the Dependencies of Layer PS.1 (line 491) and three new headings of the supplier contracts (lines 2650–2660) cite GlobalNumberFields Layers 9–10, ComplexMultiplicationAndExplicitReciprocity §4.1 and ShimuraVarieties §§5.3, 5.5, 5.8, 5.10, 7.0b and 7.0i. AutomorphicGaloisRepresentationsPartII was a supplier already and gains §AG2.0.4. The description's entry reads "the rank-one motives of algebraic Hecke characters are a new PeriodsAndSpecialValues §PS.1.9" and stops there.

A clause after that sentence would do, for example: "which adds GlobalNumberFields (Layers 9–10), ComplexMultiplicationAndExplicitReciprocity (§4.1) and ShimuraVarieties (§§5.3, 5.5, 5.8, 5.10, 7.0b, 7.0i) as suppliers of PeriodsAndSpecialValues, and cites §AG2.0.4 of AutomorphicGaloisRepresentationsPartII". All three are on main and the direction of supply is sound; only the text is short.

## N01 — Code-font names that the cited supplier does not declare

As in the previous reviews: in PS.1.1 (line 216) and in the supplier contract for PotentialModularityAndCompatibleSystems (line 2560), `rankZeroSystem`, `partialLFunction`, `lFunction`, `partialLFunction_converges`, `partialLFunction_eq_of_lambda` and `completedLFunction` are attributed to §§1.7 and 1.15 of that roadmap, whose README and `Suggested.lean` contain none of them (searched again at this head and on main: no occurrence), so a reader who searches for them finds nothing. Prose ("the rank-zero family of §1.7") would suit. This pull request edits line 216 only in its citation of AutomorphicGaloisRepresentationsPartII; line 2560 is not its text, and the wording of both could as well go in a separate pull request.

## Previous findings

The previous report (at `5ec944d`, this same head) had no findings and no small corrections; its one format note is accounted for here.

- N01 — not repaired: the head is unchanged; the names stand at lines 216 and 2560; written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| PS.1.9, fourth Check (cited by the description's entry on §PS.1.9 and by AutomorphicPadicLFunctionsPartII §5.9): F = E = ℚ(i), χ((λ)) = λ⁻⁴ | Hodge types of Res M(χ); critical integers by p < s ≤ q; cross-check with the weight-5 CM form | μ = (−4, 0): types (−4, 0), (0, −4); Γ_ℂ(s+4) and Γ_ℂ(1−s) pole-free for −4 < s ≤ 0: {−3, −2, −1, 0}. L(χ, s) = L(ψ̄⁴, s+4), critical s+4 ∈ {1,…,4}: same set | agrees | none |
| PS.1.9, first Check: M(N_ℚ) = ℚ(−1) | Frobenius, Hodge type, L-function | geometric Frobenius p; type (1, 1); L(N_ℚ, s) = Σ n·n⁻ˢ = ζ(s−1), Γ_ℝ(s−1): consistent with p = 1 | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.1.9 | GlobalNumberFields Layers 9–10 | yes (completed roadmap) | yes | resolved again at this head |
| PS.1.9 | ComplexMultiplicationAndExplicitReciprocity §4.1 | yes, "Attached character, coefficient components and Frobenius" | yes | resolved again |
| PS.1.9 | ShimuraVarieties §§5.3, 5.5, 5.8 and 5.10 | yes, four headings | yes | resolved again |
| PS.1.9 | ShimuraVarieties §7.0b | yes, "Taniyama extension and torsors" | yes | resolved again |
| PS.1.9 | ShimuraVarieties §7.0i | yes, "Absolute Hodge tensors on abelian varieties" | yes | resolved again |
| PS.1.9 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, the l-adic character of an algebraic Hecke character | yes | resolved again |
| PS.1.9 | MotivesAndAlgebraicCycles Layer 1, §6.10, §§2.1–2.8 | yes | yes | as in the previous review |
| PS.1.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes, "Arbitrary-rank compatible data and operations" | yes | the citation the pull request narrowed from AG2.P |

- Pull request text against the head: title and the description's prose read whole. Its entry on this roadmap ("a new PeriodsAndSpecialValues §PS.1.9", "§5.9 of the former cites it and derives the criticality … which it assumed") holds: at the merge base §5.9 of AutomorphicPadicLFunctionsPartII assumed the Hecke motive as a declared gap, at the head it cites PS.0.4, PS.1.3 and PS.1.9. The totals "91 READMEs and 15 `Suggested.lean` files" and "48 strengthened" were counted and agree. The folder's other changes are citations narrowed to §AG2.P.4, which the description's opening paragraph covers. One omission: C01.
- Record check against the merge base `b25317f`: 0 headings removed, 5 added; 0 layers removed or retitled; `Suggested.lean` unchanged.
- Source locators checked against the text: 0 new (no passage changed). Seeded sample ("Fixed-fibre projective map", "Residue coordinates and the small prime"): both in Layer PS.8, outside any changed passage; they stand as checked in the earlier full review.
- Cross-roadmap citations resolved: 8 rows above, 0 missing. Library declarations opened: 0 new.
- Elaboration of `Suggested.lean`: exit 0, 13 warnings, all `declaration uses sorry`.
- Automatic checks: the worker's run passed every check at this head; one note about the bare `import Mathlib`, form only. Dependency check: `depcheck: 168 roadmaps, 1184 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Overlaps: one other open pull request changes this folder (the one specifying braid-computation suppliers); the two heads merge cleanly, so no order needs stating. No cited id is dropped by an open pull request; this pull request drops no id of this roadmap.
- Filed text: none found.

Overlap check: read BorelRegulators, KatoEulerSystems, NoncommutativeAndEquivariantIwasawa; nothing shared.

Source independence: changed passages only; 0 passages changed since the previous review, so none compared anew; largest share and contents not compared again (no layer added, removed or reordered).

Research link: The roadmap states Deligne's critical-value conjecture (Deligne, 1979), the Bloch–Kato conjecture (1990) and the Burns–Flach equivariant Tamagawa number conjecture (2001), and plans Brown's theorem on mixed Tate motives over ℤ (2011); PS.1.1 supplies the motivic Euler products they use. Rests on the README's summary and references.

Scope: mainstream mathematics — Deligne (Proc. Sympos. Pure Math. 33, 1979), Bloch–Kato (Grothendieck Festschrift I, 1990), Burns–Flach (Documenta Math. 6, 2001), Deligne–Goncharov (Ann. Sci. ÉNS 38, 2005), Brown (2011 preprint read), Nikulin (Izv. 43, 1979); Burns–Flach and Nikulin venues read on their first pages, the others from the README.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds given in the pull request's fingerprint-change record: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into), so they were not checked.
- Whether Deligne's text states the motive of an algebraic Hecke character in the form of PS.1.9: the manifest records it as cited by locator only, so it was not read; the section cites Kufner, which was read in an earlier review.

## Source issues

- none

## For the human reviewers

- none
