# Review of RandomSums (pull request #6309 at 60dc791)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (the equality of Gaussian second moments is now cited from Tau Ceti and no longer a target), and the 50 changed lines introduce no false statement; the new target `lawNorm_rademacherMeasure`, the reworded §1.1 and §3.1 and the two new Checks were recomputed and hold. There is one small correction and no format note, none blocking. The main source (Hytönen–van Neerven–Veraar–Weis, volume II) and its errata still could not be read, which the human reviewers are asked to note.

## C01 — §3.1 attributes the corrected form of Corollary 6.2.9 to “the revised manuscript”, which a reader cannot identify

In the last paragraph of §3.1 (README line 147) the text says “In Corollary 6.2.9 the revised manuscript replaces the printed condition η < 1/K² by η < 1/K²ᑫ and the term K√η by Kᑫ√η”. No manuscript is named in the References (the book, its Appendix E and the authors’ errata are), so a reader holding the printed book cannot tell which text carries the correction, and the next sentence says the errata do not. The statement of `small_tail_moment` itself is right as stated (recomputed below), so nothing depends on this. Either name the text (with a link in the References), or say plainly that the correction is this roadmap’s: for instance “The printed Corollary 6.2.9 has η < 1/K² and K√η; the Paley–Zygmund argument above gives η < 1/K²ᑫ and Kᑫ√η.”

## Previous findings

- R01 — repaired: §2.2 now reads “Tau Ceti already proves domination in `TauCeti.gaussianSecondMoment_le_of_weakTwo_le` and equality for coincident forms in `TauCeti.gaussianSecondMoment_eq_of_weakTwo_eq`”; the declaration is gone from `Suggested.lean` and the name is in the supplier contracts.
- C01 — repaired: the Latała–Oleszkiewicz 1994 link now points to the journal’s page for Studia Math. 109 (1), which opens and shows the title and pages 101–104.
- C02 — repaired: §1.1 now says “For one field-symmetric scalar variable a, `polar_law` identifies its law with that of |a|u”, and derives the family version by taking products.
- C03 — repaired: `SidonBound.mono` carries the docstring “A check on the definition of a Sidon bound by restriction to a subset”, and §1.2 presents it as a Check.
- N01 — repaired: §2.4 names the identity as `lawNorm_rademacherMeasure`, stated in `Suggested.lean` for 0 < p < ∞ over any finite index type.
- Question on §3.1 — answered in the text, with the unclear attribution of C01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `polar_law` (reworded) | a field-symmetric, u Haar unit independent; a = 0; real case | conditioning on u: au ~ a; on a: au = \|a\|(a/\|a\|)u ~ \|a\|u; a = 0 gives 0 both sides; real u is a fair sign | true; matches the Lean type on Ω × 𝕜 | none |
| 1.1 family version (new sentence) | independent a₁, a₂ | product of one-coordinate identities: (aⱼ) ~ (\|aⱼ\|uⱼ), uⱼ independent of each other and of (\|aⱼ\|) | true | none |
| 1.2 Check, `SidonBound.mono` | Γ = {2ʲ, j ≥ 0}, Λ = Γ ∖ {1}; Λ empty | polynomial on Λ is one on Γ; bound 4 carries over; empty Λ: 0 ≤ 0 | Check true | none |
| 2.2 equality at p = 2 | pinned library | `TauCeti.gaussianSecondMoment_eq_of_weakTwo_eq`, `GaussianSum/Comparison.lean`, real normed space, finite families | cited, not restated | R01 repaired |
| 2.4 `lawNorm_rademacherMeasure` | I empty; one vector; p = 1/2 | empty: 0 = 0 for p > 0; one vector: ‖x‖ both; in general (2⁻ⁿΣ‖Σεᵢxᵢ‖ᵖ)^{1/p} both sides | true for 0 < p < ∞; not closed by `rfl` or `simp` | none |
| 2.4 Check | two equal unit vectors | norm 0 or 2, each ½: (2ᵖ/2)^{1/p} = 2^{1−1/p}; ½ at p = ½, √2 at p = 2; ratio 2^{1/p−1/q} as in `sign_moment_sharp_low` | Check true | none |
| 3.1 `small_tail_moment` (reworded) | Y = ‖S‖ᑫ, θ = dᑫ/EY < 1; EY ≤ dᑫ | E(Y²) ≤ K²ᑫ(EY)²; η ≥ (1−θ)²/K²ᑫ, so (1−Kᑫ√η)EY ≤ dᑫ; other case immediate since denominator ≤ 1 | true; Lean has `MemLp` at 2q for finiteness | none |

The rows for the untouched statements stand as in the previous review, of `249e50b`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | BanachValuedMartingales §7.2 | yes, on main | yes | real signs and unit-circle variables |
| 1.1 | BochnerSpaces §1.1 | yes, on main | yes | Pettis measurability |
| 1.1 | EntropyMethodAndProductConcentration §7.2 | yes, on main | yes | Lévy’s inequalities |
| 1.2 | BanachSpaceTheory §5.4 | yes, on main | yes | dual of C(K) |
| 2.4 | BochnerSpaces §§2.4, 4.1 | yes, on main | yes | localized Fubini, Minkowski |
| 2.4 | GaussianIsoperimetryAndClusters §§8.1, 9.5 | yes, on main | yes | Borell–Sudakov–Tsirelson, Ehrhard for convex sets |
| 3.1 | EntropyMethodAndProductConcentration §1.4 | yes, on main | yes | Paley–Zygmund |

- Source locators checked against the text: 0 new in the changed passages that could be read (see Not verifiable); the two new external links were opened: the journal page for Latała–Oleszkiewicz 1994 (title and pp. 101–104 agree) and the licence file of the linked formalisation (Apache License 2.0, as the README says).
- Library declarations opened at the pin (Tau Ceti f98bd9c): `TauCeti.rademacherMoment`, `TauCeti.rademacherMoment_def` (`Analysis/Normed/Module/RademacherSum/Moment.lean`), `TauCeti.Probability.rademacherMeasure`, `rademacherMeasure_eq` (`Probability/Distributions/Rademacher/Basic.lean`), `TauCeti.gaussianSecondMoment_le_of_weakTwo_le`, `gaussianSecondMoment_eq_of_weakTwo_eq` (`Analysis/Normed/Module/GaussianSum/Comparison.lean`); the three new permalinks land on the named declarations. No pinned declaration identifies the product sign law norm with `rademacherMoment`, so the new target is not a duplicate.
- Cross-roadmap citations resolved: the 7 rows above, all on main.
- Dependency check: `depcheck: 32 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `Suggested.lean` elaborates with 89 `sorry` warnings and no error (88 before, one new target, the removed theorem had a proof); no `set_option`, no `sorry` in a definition. `#check @lawNorm_rademacherMeasure` compared with §2.4: same generality.
- Changes outside the folder: none. Pull-request title and description read against this head: no sentence contradicted, nothing they describe changed.

Overlap check: read BanachValuedMartingales, UMDSpaces, HilbertTransformAndLittlewoodPaleyTheory (the three closest lists, unchanged since the previous review); nothing shared. The change adds one object, the identification of the product sign-law norm with Tau Ceti’s cube moment, which no roadmap and no pinned declaration states.

Source independence: changed passages only; 5 changed passages (§1.1 polar factorization, §1.2 Check, §2.4 identification, §2.4 Check, §3.1 derivation) are the roadmap’s own derivations with no source text to set beside them that could be read; largest share Hytönen–van Neerven–Veraar–Weis volume II, 30 of about 43 locators, text and contents not readable; no layer added, removed or reordered, so the arrangement stands as in the previous review.

Research link: the layers state the Kahane–Khintchine inequalities with the constants of Latała–Oleszkiewicz (1994, 1999), Weissler (1980), the Itô–Nisio theorem (1968), the Hoffmann-Jørgensen–Kwapień theorem (Kwapień 1974) and Pisier’s Sidon comparison; the README’s scope names type, cotype, R-boundedness and γ-radonifying operators as users. Rests on the README and the three texts read in the previous review.

## Not verifiable

- Hytönen, van Neerven, Veraar, Weis, volume II, Corollary 6.2.9, p. 25: what the printed statement says (the condition η < 1/K² and the term K√η, as §3.1 reports) could not be checked; the publisher’s DOI is paywalled.
- Authors’ errata for volume II: whether it is dated 12 December 2025 and omits a correction to 6.2.9, as §3.1 says; the host timed out on two attempts.
- The remaining items of the previous review stand (Weissler 1980, Kwapień 1974, the book’s Chapter 6 and Appendix E).

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators (Hytönen–van Neerven–Veraar–Weis II, 30 of about 43) could not be read: neither the wording nor the arrangement was compared with it. The pull-request description says the roadmap covers the book’s Chapter 6.
- **Licence.** README §2.4 links a file of a public formalisation (`cslib-community/cslib-frontier`, `KhintchineKahane.lean`) for the bound `R₂ ≤ √2 R₁` and now names its licence, Apache 2.0 (the linked licence file confirms it); any reuse in `sign_moment_sharp_low` was not examined.
- **Licence.** The copy of Latała–Oleszkiewicz 1999 the README links is on the first author’s university page.
- **Source.** README §3.1 (line 147) says the printed Corollary 6.2.9 of the book needs a correction that the authors’ errata omit, citing an unnamed “revised manuscript”; neither the book nor the errata could be read here.
