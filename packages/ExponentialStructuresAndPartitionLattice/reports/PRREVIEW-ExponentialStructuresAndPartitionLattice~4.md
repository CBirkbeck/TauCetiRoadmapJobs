# Review of ExponentialStructuresAndPartitionLattice (pull request #6060 at 2b09c67)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired, and the repairs introduce no false statement. The coefficient interpretation of §4.2 now carries its factor `n!²`, the negative Checks of §§2.2 and 2.3 are stated over `ℚ`, and the `Setoid` interval decomposition is left to MobiusFunctionsOfLattices §4.1. There are two small corrections, neither blocking: two sentences still describe the removed `Setoid` target. Source access to EC2 and the possible reuse of the cited external formalization remain for the human reviewers.

## C01 — MobiusFunctionsOfLattices still says this roadmap states a `Setoid` form of the interval decomposition

The removal of the `Setoid` bullet from §1.1 makes a sentence of the same pull request out of date. In `TauCetiRoadmap/MobiusFunctionsOfLattices/README.md`, Scope and ownership (line 567), the interval decomposition on `Finpartition` is given to this roadmap "with a `Setoid` form stated as a target of its own". At this head §1.1 states no such target and says the `Setoid` decomposition "belongs to MobiusFunctionsOfLattices §4.1 (Step 2 of its route) and is not restated"; `Suggested.lean` no longer declares `Setoid.exists_orderIso_Icc`. A reader of the other roadmap is sent here for a statement that is not here.

Drop the clause there, so that the sentence reads: the interval decomposition on `Finpartition` belongs to ExponentialStructuresAndPartitionLattice (its 1.1). The ownership itself is now consistent in both texts.

## C02 — The supplier contract still lists the `Finpartition`–`Setoid` isomorphism, which nothing here uses any more

Under "From GradedPosetsAndGeometricLattices" (`TauCetiRoadmap/ExponentialStructuresAndPartitionLattice/README.md`, lines 755–756) the contract lists the order isomorphism `Finpartition s ≃o Setoid s` (`Finpartition.exists_orderIso_setoid`). Its only use was the compatibility clause of the removed `Setoid` bullet of §1.1; the remaining statements of §1.1 use Mathlib's `Finpartition.ofSetoid` and the upper and lower intervals of that section. The contract would be exact without that clause; the Scope sentence that the isomorphism belongs to GradedPosetsAndGeometricLattices §1.2 (line 685) is true and can stay.

## Previous findings

- R01 — repaired: §4.2 now reads "for `n = ∑ i a_i`, `n!² [Xⁿ ∏ t_i^{a_i}]` of the right-hand series is the number of matrices with `a_i` irreducible components of size `i`"; recomputed for `r = 2`, `n = 2` below.
- R02 — repaired: the Checks of §2.2 open "over `ℚ`; over the zero ring the monoid has one element, and over a ring of characteristic `2` the first witness fails"; the Check of §2.3 says "over `K = ℚ`, `F` is not a unit".
- R03 — repaired: the `Setoid` bullet of §1.1 and `Setoid.exists_orderIso_Icc` are gone; §1.1, the Summary and the Scope give the `Setoid` decomposition to MobiusFunctionsOfLattices §4.1, whose Step 2 states it. Two leftover sentences are C01 and C02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 4.2 coefficient interpretation after Proposition 5.5.8 | `r = 2`, `n = 2`: matrices `2I`, `2P`, all-ones | right-hand series `exp(t₁X + t₂X²/4)`: `[X²] = t₁²/2 + t₂/4`; times `2!² = 4`: `2t₁² + t₂`; matrices: 2 with type (1,1), 1 with type (2) | agrees | none |
| 4.2 same, `r = 2`, `n = 3` | `f₂ = 1, 1, 6` | `36·[X³] = 36·(t₁³/6 + t₁t₂/4 + t₃/6) = 6t₁³ + 9t₁t₂ + 6t₃`; total 21 = `H₃(2)` | agrees | none |
| 2.2 Checks, scope over `ℚ` | `X²`, `X + X²` over `ℚ`; zero ring; characteristic 2 | `(X+X²)² = X²+2X³+X⁴` against `X²+X⁴`, difference `2X³ ≠ 0` over `ℚ`, `= 0` in characteristic 2; zero ring: one series | scope line true | none |
| 2.2 unit Check | inverse of `X + X²` to degree 4 | `ψ = X − X² + 2X³ − 5X⁴`; `ψ + ψ²`: `X²`: `−1+1 = 0`, `X³`: `2−2 = 0`, `X⁴`: `−5+5 = 0` | agrees | none |
| 2.3 Check with linear coefficient zero | `f(2) = 1`, `G = ζ`, `n = 4`, `K = ℚ` | `(FG)₄(⊥,⊤)` = perfect matchings = 3; `4!·[X⁴](e^{X²/2} − 1) = 24/8 = 3`; `f(1) = 0` not a unit of `ℚ` | agrees | none |
| 1.1 interval decomposition (statement unchanged, surrounding text changed) | `1|2|3|45 ≤ 123|45` | interval has 5 elements `= #Π₃·#Π₁ = 5·1`; `τ = π` goes to `(⊤, ⊤)`, `#τ = 2 = 1 + 1` | agrees | none |
| 1.1 attribution of the `Setoid` form to MobiusFunctionsOfLattices §4.1 | `01|2 ≤ 012` in that section's Step 2 | quotient by `σ` has 2 points, `ρ = ⊤`, one block of size 2: `[σ, π] ≅ Π₂`, 2 elements; here `Finpartition` form gives `Π₂`, 2 elements | same object, one owner | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `b831d87`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GradedPosetsAndGeometricLattices §1.2 | yes, at this head | yes | upper and lower intervals `Finpartition.exists_orderIso_Ici`, `…_Iic` named there |
| 1.1 (prose, Summary, Scope) | MobiusFunctionsOfLattices §4.1 | yes, on main and at this head | yes | Step 2 of its route: `[σ, π] ≅ [⊥, ρ] ≅` product of partition lattices of blocks, inverse maps and monotonicity stated; not a need of §1.1 |
| 2.3 | BellPolynomialsAndRiordanArrays §§4.1, 5.1 | yes | yes | unchanged since the previous review; headings present |
| 2.3 | ExponentialFormulaAndLabelledStructures §1.1 | yes | yes | unchanged; heading present |
| 4.2 | LatticePointEnumeration §6.1 | yes, at this head | yes | magic squares and `H_n(r)`; unchanged |

- Source locators checked against the text: 0; the change adds or alters no locator. The sampled sections' locators stand as in the previous review (see Not verifiable).
- Library declarations opened: none new; the change removes one Lean statement and adds none. `Suggested.lean` at this head: 43 `sorry` warnings, no other message, exit 0; no `set_option`; no `Setoid` left in the file.
- Cross-roadmap citations resolved: 5 rows above; the suppliers' sentences naming this roadmap were read (MobiusFunctionsOfLattices line 567 is C01).
- Dependency check: `depcheck: 77 roadmaps, 269 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Changes outside the pull request's own folders and its fingerprint record: none. `metadata.toml` has `topic = "math.CO"` and `core = true`.
- Pull request text: title and description read against this head; the row for this roadmap and the list of changes to existing roadmaps are not contradicted by the change (the description does not mention the `Setoid` target).
- No statement was added, so the one-tactic probe and the headline list stand as in the previous review; the removed `Setoid.exists_orderIso_Icc` was not a headline.
- Filed text: none found.

Overlap check: read MobiusFunctionsOfLattices, GradedPosetsAndGeometricLattices, BellPolynomialsAndRiordanArrays, SymbolicMethodAndCombinatorialClasses, ExponentialFormulaAndLabelledStructures, FiniteOperatorCalculus, RandomMappingsAndFunctionalGraphs; `Setoid` interval decomposition → MobiusFunctionsOfLattices §4.1 (no longer shared); `Finpartition` interval decomposition → this roadmap; Bell polynomials and matrices → BellPolynomialsAndRiordanArrays; upper and lower intervals → GradedPosetsAndGeometricLattices; nothing else shared.

Source independence: changed passages only; 5 changed passages (the Summary sentence, the §1.1 paragraph, the two Check scopes, the §4.2 sentence) are the author's own bookkeeping and normalization remarks with no source wording to compare; 0 sources readable. Largest share EC2, cited in 12 of 13 numbered sections; its text and contents could not be read, so wording and arrangement stay uncertified, as in the previous review. No layer was added, removed or reordered.

Research link: the README connects multiplicative incidence functions to composition and generalizes labelled enumeration to exponential structures, then to matrices with prescribed line sums. Stanley's Enumerative Combinatorics volume 2 (1999) covers composition and generating functions; its [publisher](https://www.cambridge.org/core/books/enumerative-combinatorics/D8DDDFF7E8EBF0BCFE99F5E6918CE2A8) describes it as a graduate and research reference. This connection rests on the README and publisher description, not newly verified theorem text.

Scope: mainstream mathematics — enumerative combinatorics, carried by Stanley’s [EC1](https://www.cambridge.org/core/books/enumerative-combinatorics/3155CDE1D973D49F873BDE2EAF8D7651) and [EC2](https://www.cambridge.org/core/books/enumerative-combinatorics/D8DDDFF7E8EBF0BCFE99F5E6918CE2A8) (Cambridge University Press, 2012/1999), and [Exponential Structures](https://onlinelibrary.wiley.com/doi/abs/10.1002/sapm197859173) (Studies in Applied Mathematics 59, 1978); venues verified on publisher pages. No cited author matches chrisromanmiller. Native partitions, incidence algebras and power series supply the base.

## Filed text

Filed text: none found.

## Not verifiable

- EC2 locators ((5.11), Lemma 5.1.10, Theorem 5.1.11, Proposition 5.1.12, Definition 5.5.1 through Corollary 5.5.11): no legally readable text; not opened in this incremental round, whose change touches no locator.
- Stanley 1978, Doubilet–Rota–Stanley §5.2, Bergeron–Labelle–Leroux, Comtet, Pitman, Anand–Dumir–Gupta: paywalled or unresolved in the previous round; not reopened.
- EC1 Example 3.10.4: not reread in this round.
- The external formalization cited under Provenance (commit 21382f1) was not compared with `Suggested.lean`.

Automatic checks set aside as false positives: the choice inside the definition of the type of an element of an exponential structure builds a partition from axiom E3, and its independence of the choice is a separate stated target; the three backticked names reported as undeclared are attributed in the supplier contracts to GradedPosetsAndGeometricLattices §1.2 and BellPolynomialsAndRiordanArrays §§4.2 and 6.4, whose READMEs carry them (the first of them is the subject of C02).

## Source issues

- none

## For the human reviewers

- Not tested: EC2's text and contents could not be read; it is cited in 12 of 13 numbered sections. This review does not certify source locators, wording independence or arrangement against it.
- Licence: the README's Provenance section cites AxiomMath/EnumerativeCombinatorics, commit 21382f1, as prior formalization. Any adaptation of that code needs licence review; the external files were not compared here.
