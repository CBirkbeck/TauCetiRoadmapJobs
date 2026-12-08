# Review of SymmetricPolynomialsAndBinaryForms (pull request #4778 at acc946c)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 19 lines changed since `90dd0e4`: the theorem of 3.2 is renamed consistently in the README and the Lean file, and the reworded locator of 3.1 describes Prasolov's proof correctly, as read on the printed page of the Russian edition (the misprint it reports is recorded under *Source issues*). The questions left for the human reviewers are those of the previous reviews.

## Previous findings

The previous review, of `90dd0e4`, had no finding; its format note and its question are accounted for here.

- N01 — repaired: the theorem of 3.2 is `IsAlternating.exists_isSymmetric_eq_alternant_mul` in the Lean declaration, the module docstring and the README bullet of 3.2; the old name occurs nowhere in the folder or in the description.
- Question on the substitution in 3.1 — settled: the README now says the proof "changes variables by `x₁ = u + v`, `x₂ = u − v`" and then concludes divisibility by `u`, and that it is `v` that vanishes. The printed page (Russian edition, Theorem 11.2, p. 95) reads so; the previous review's reading of that page was wrong.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.1 locator: Prasolov's change of variables | `f = x₁ − x₂`; `x₁ = u + v`, `x₂ = u − v` | `f₁(u, v) = 2v`; `f₁(0, v) = 2v ≠ 0`, `f₁(u, 0) = 0`; `u = (x₁ + x₂)/2`, `v = (x₁ − x₂)/2` | README's description true: `v` vanishes, both letters divide by `2` |
| 3.2 `IsAlternating.exists_isSymmetric_eq_alternant_mul` (renamed, statement unchanged) | `n = 2`, `f = Δ³`; `n ≤ 1`; `𝔽₂` | `g = (x₁ − x₀)² = e₁² − 4e₂`, symmetric; `Δ = 1`, `g = f`; over `𝔽₂`, `f = 1` is alternating and no multiple of `Δ = x₀ + x₁`; `IsRegular 2` fails there | holds; name now matches the `∃ … IsSymmetric ∧ …` conclusion |

The rows for the untouched statements stand as in the previous review, of `90dd0e4`.

- Source locators checked against the text: 1 (Prasolov, Theorem 3.1.2 and its proof, in the Russian third edition from the author's page, Theorem 11.2, printed p. 95; Prasolov text line 2894–2902 and the rendered page). The statement has `g` symmetric and no uniqueness, as the README says; the proof inverts `2`.
- Library declarations opened at the pin: none new; the 20 `#check` lines of the file elaborate, among them `TauCeti.alternant_ne_zero_of_injective`.
- Cross-roadmap citations resolved for the changed passages: none are cited there. The tool's list of citations found nowhere is empty; its three Lean names found nowhere (`BinaryQuartic.invI`, `BinaryQuartic.invJ`, the renamed theorem) are all declared in `Suggested.lean`.
- Dependency check: `depcheck: 49 roadmaps, 190 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration: `Suggested.lean` elaborates with 21 warnings, all `sorry`, and no error. The renamed theorem's signature is unchanged (`{n : ℕ}`, `IsRegular (2 : R)`, `f`, `IsAlternating f`).
- Automatic checks: all passed at this head apart from the placement in the merge order just described; nothing outside the roadmap folder is changed.
- Description against the head: it does not name the theorem of 3.2 and says of 3.2 "exactly one polynomial `g`, which is symmetric, when `2` is a non-zero-divisor"; 21 admitted statements, three proved: it agrees with the files.

Overlap check: read ReflectionInvariantTheory (main, and its open revision, which drops no id cited here), SymmetricFunctions and MacdonaldPolynomials (open; it leaves binary forms to this roadmap by name); owners as in the previous review: `IsBasicInvariants`, freeness over a system of parameters and the characteristic-`0` statements 2.2, 2.4, 3.5, 3.6: ReflectionInvariantTheory, cited here; the stable symmetric functions: SymmetricFunctions and SchurWeyl, consumed; nothing else shared.

Source independence: changed passages only; 2 passages (the locator of 3.1 and the bullet of 3.2) compared with 1 source (Prasolov, Theorem 11.2 of the Russian edition and its proof), none shared beyond the formulas of the change of variables and a quoted clause of six words; the README's route (division by the monic `xᵢ − xⱼ`) is not the source's. No layer was added, removed or reordered, so the arrangement was not compared again. Largest share Benson and Macdonald, 8 locators each; neither table of contents could be read.

Research link: Layer 4 states the nonmodular converse of Chevalley–Shephard–Todd and the degree identities as in Benson 1993 and Derksen–Kemper 2015; Layer 5 Hilbert's finiteness theorem and the Cayley–Sylvester formula as in Sturmfels 2008 and Olver 1999. This rests on the README's citations; those texts were not read.

## Not verifiable

- Prasolov, *Polynomials*, English edition, p. 81: the page number and the English wording of the clause the README quotes in 3.1 could not be read; the Russian edition has the same change of variables and the same clause.
- Macdonald I (2.8)–(2.14′); Bourbaki, *Algebra* IV §6; Lang, p. 194 and Exercise IV.12; Benson; Olver; Sturmfels; Derksen–Kemper; Smith: as in the previous reviews, no legal copy could be read, so their locators (untouched by this change) are unchecked.
- The Check of 4.3 on the Hilbert functions of the 15 subgroups of `GL₂(𝔽₃)` not generated by pseudoreflections: untouched, and not recomputed.

Automatic checks set aside as false positives: the dependency check reports that the roadmap is not in the merge order; it is a new roadmap, placed after its last supplier, and the check finds no upward or cyclic edge.

## Source issues

- **Misprint** in Prasolov, *Polynomials*, at the proof of Theorem 3.1.2, p. 81 (Russian third edition: Theorem 11.2, p. 95): the source says that after `x₁ = u + v`, `x₂ = u − v` the case `x₁ = x₂` gives `u = 0`, and divides by `u`; it should be `v = 0` and division by `v` (or the change `x₁ = v + u`, `x₂ = v − u`); affects nothing.

## For the human reviewers

- **Scope.** Layer 4 states the converse of Chevalley–Shephard–Todd, `∏ dᵢ = |G|` and `∑ dᵢ = n + N` for `|G|` invertible or every field; ReflectionInvariantTheory 2.2, 2.4, 3.6 on main state them in characteristic `0` (README, *Scope and ownership*). Whether Layer 4 belongs in a Part II of that roadmap is yours to decide.
- **Scope.** Layers 1–3 are textbook algebra (Macdonald I §2, Lang Exercise IV.12, Prasolov §3.1); all nine sources are published books. No downstream consumer is named in the README.
- **Licence.** `Suggested.lean` shares names and statements with the author's own lean-POLY (Apache 2.0, commit `ee86ee8`), for example `esymm_two_notMem_adjoin_psum`; the README discloses it under *Prior formalization*.
- **Not tested.** Benson and Macdonald hold the largest shares of the locators (8 each); neither text nor its table of contents could be read, so wording and arrangement were not compared with them.
- **Scope.** The description says Tau Ceti after the pin proves several targets in characteristic `0` (the product and sum of the degrees, the converse, division by the Vandermonde product). At the pin none is proved; the claim about later revisions was not checked.
