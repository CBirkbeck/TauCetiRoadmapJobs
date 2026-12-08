# Review of PolynomialsOverFiniteFields (pull request #4762 at 03ada80)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 58 lines changed since `5584ae0`: the previous review had no finding, and its three small corrections and two format notes are all repaired, with no new problem introduced. The changed passages state nothing false: the two reworded Checks of Layer 4 were recomputed, the three roadmaps now named in *Scope and ownership* hold what is said of them at their open heads, and the Tau Ceti files added to the dependency lists exist at the pin with the declarations the sections use. There are no small corrections and no format notes. As before, none of the five cited books could be read from a legal place, which is left to the human reviewers together with the scope and the overlap of names with the author's earlier formalization.

## Previous findings

The previous review, of `5584ae0`, had no finding (no R item). Its small corrections and format notes, at this head:

- C01 — repaired: module docstring, "They are sanity checks of the three definitions `order`, `IsPermutationPolynomial` and `IsLinearized` and test nothing else about the finished roadmap"; README *Conventions* and *Scope* say the same; the three docstrings say "holds by `rfl`".
- C02 — repaired: 4.1 "Composition: for `q = 2`, over `𝔽₄`, `(X² + X) ∘ (X² + X) = X⁴ + X`"; 4.2 "For `q = 2`, over `𝔽₄`, `X⁴ + X² = (X² + X)²` has the roots `0, 1`".
- C03 — repaired: *Scope and ownership* names FactorizationOfPolynomials (1.2, Layer 2, Layer 3), PolynomialDecompositionAndRittTheory (Layer 4, Layers 5 to 7) and SolvingPolynomialEquationsByRadicals 7.2; each exists at its open head with that content.
- N01 — repaired: `section Layer1 … end Layer1` under the comment `## Layer 1`.
- N02 — repaired: Layer 2 *Dependencies* adds `TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean` (2.3); Layer 3 adds `TauCeti/FieldTheory/Finite/PowerSums.lean` (3.2) beside the Dickson file (3.3).

## Verified sound

The diff changes no Lean statement (three docstrings, one section name, the module docstring) and no README theorem; the rows are for the two reworded Checks and the statements the changed text cites.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.1 Check, composition (reworded) | `q = 2`, coefficients in `𝔽₄`; reading `q = 4` | `(X²+X)² + (X²+X) = X⁴ + X² + X² + X = X⁴ + X`; exponents `1, 2, 4` are powers of `2`; `2` is not a power of `4` | true as now worded | none |
| 4.2 Check, multiplicity (reworded) | `q = 2`, `𝔽₄` | `X⁴ + X² = (X² + X)² = X²(X+1)²`; roots `0, 1`, multiplicity `2` each; trailing degree `2` | true | none |
| `order_def` (docstring changed) | `f = 0`, `f = X + 1` over `𝔽₂` | `order 0 = sInf ∅ = 0`; `X + 1 ∣ X − 1`, so order `1`; closes by `rfl` as the docstring says | holds | none |
| 1.1 density (cited by the new Scope sentence) | `(q, n) = (2, 2), (3, 2), (2, 3)` | `4 ≤ 2·2·1 = 4`; `9 ≤ 2·2·3 = 12`; `8 ≤ 2·3·2 = 12` | holds | none |
| 3.3 Dickson criterion (cited by the new Scope sentence) | `D₃(X, 1)` on `𝔽₅`; `D₅(X, 1)` on `𝔽₃` | values `0,3,2,3,2`, not injective, `gcd(3, 24) = 3`; `X⁵+X³+2X` gives `0,1,2`, `gcd(5, 8) = 1` | holds | none |
| 6.1 order of the Galois group (cited by the new Scope sentence) | `(X²+X+1)(X³+X+1)` over `𝔽₂` | splitting field `𝔽₆₄`, degree `6 = lcm(2, 3)` | holds | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `5584ae0`.

- Source locators checked against the text: 0; the changed passages add or alter no source locator (see *Not verifiable*).
- Library declarations opened at the pin: `Polynomial.monicIrreduciblesOfDegree` (`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean`), `TauCeti.FiniteField.sum_pow_of_lt` (`TauCeti/FieldTheory/Finite/PowerSums.lean`), `Polynomial.dickson_one_eval₂_add` (`TauCeti/Algebra/Polynomial/Dickson.lean`); 2.3, 3.2 and 3.3 name them on their `*Needs:*` lines, as the new dependency lists say.
- Cross-roadmap citations resolved at the open heads: FactorizationOfPolynomials 1.2 (distinct-degree factorization), Layer 2 (Berlekamp), Layer 3 (equal-degree splitting), and its Scope sentence naming 1.1 and 2.1 here with "None of these is used here"; PolynomialDecompositionAndRittTheory Layer 4 (Dickson polynomials), Layers 5 to 7, and its Scope sentence naming §3.3 here with "no route of this roadmap uses the criterion"; SolvingPolynomialEquationsByRadicals 7.2 (factorization patterns of a monic `f ∈ ℤ[X]` modulo primes), which names 6.1 here.
- Dependency check: `depcheck: 47 roadmaps, 174 edges, 0 problem(s)`; no upward or cyclic edge. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with 37 `sorry` warnings and no error or other warning; 45 theorems, 5 definitions, 15 `#check` lines, as the description counts them. No statement changed, so the elaborated types and the one-tactic probe of the previous review stand.
- Pull request text against this head: the description already describes the eight proved statements as sanity checks and names the three open roadmaps with the same section numbers; its counts (45, 37, 8, 15) agree with the file. Nothing to correct.

Overlap check: read FactorizationOfPolynomials, PolynomialDecompositionAndRittTheory and SolvingPolynomialEquationsByRadicals (the three the change names), and the overlap list (PolynomialRemainderSequencesAndResultants, CharacterSumsOverFiniteFields as in the previous review); nothing shared. Each of the three names this roadmap as owner of the density bound and the order of a polynomial, of the Dickson permutation criterion, and of 6.1 respectively, and this roadmap leaves the factorization algorithms, the Dickson decomposition theory and the density of factorization patterns to them.

Source independence: changed passages only; 0 passages compared with 0 sources, since none of the five cited texts could be read and the change adds no passage with a source locator; largest share Lidl–Niederreiter, 49 of 58 named citations; no layer added, removed or reordered, so the arrangement was not compared again (previous result: Layers 2, 3, 4, 5 ↔ Ch. 3, 7, 3, 6 at chapter level, not the source's order).

Research link: the README names no research result that uses its targets; *Beyond this roadmap* lists exceptional polynomials, Carlitz's conjecture and the primitive normal basis theorem as what lies past it, without authors or years. Three open roadmaps (FactorizationOfPolynomials, PolynomialDecompositionAndRittTheory, SolvingPolynomialEquationsByRadicals) name its targets as borders. Rests on the README.

## Not verifiable

- Lidl–Niederreiter, *Finite Fields* (all locators of Layers 2 to 5 and of the sampled sections 2.1–5.2): no legal copy found; unchanged by this revision.
- von zur Gathen–Gerhard, Lemma 14.38 and Theorem 14.2 (1.1, 1.2, Scope): no legal copy; publisher's page closed.
- Lang, Chapter V, Theorem 5.5; Prasolov, Theorem 5.4.5; Pohst–Zassenhaus, (9.40) (6.1): no legal copy found.
- The description's sentence that every locator was checked against the printed page in local copies: not checkable here for the same reason.

Automatic checks set aside as false positives: the rule that a finite field is given by `[Finite K]` and not `[Fintype K]` flagged the last section of Layer 3, where the three statements contain a sum over `K` or Mathlib's `quadraticChar`, both of which need `Fintype`; the README's Conventions say so.

## Source issues

- none

## For the human reviewers

- **Not tested.** Lidl–Niederreiter carries 49 of the 58 named citations; its text could not be read, so wording and section-level arrangement were not compared with it. Chapter order was compared and differs.
- **Scope.** The headline theorems are classical results of refereed textbooks (Lidl–Niederreiter 1997; von zur Gathen–Gerhard 2013). The README names no current research that uses them; three open roadmaps name its targets as borders.
- **Licence.** README, *Prior formalization*: the author's repository lean-POLY (stated Apache-2.0). Its file on permutation polynomials shares at least eight declaration names with `Suggested.lean` (for example `isPermutationPolynomial_iff_hermite`); statements were not compared line by line.
