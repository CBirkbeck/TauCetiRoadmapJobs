# Review of WordAndPermutationStatistics (pull request #6060 at b831d87)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 62 lines changed since 4610b53: both small corrections and all three format notes of the previous review are repaired, and the repairs introduce no new problem. The one changed Lean statement (`isCompatible_iff`, now through `Tuple.sortDesc`) is definitionally the previous statement, was recomputed by brute force, and does not close in one tactic. There are no small corrections and no format notes. The question of reuse (declaration names shared with the Axiom formalisation) stays with the human reviewers.

## Previous findings

- C01 — repaired: the Source line of §1.5 now ends the Foata–Schützenberger locator with "(their `σ̂` is the map above applied to `σ⁻¹`)"; recomputed on `6 4 1 2 5 3`: §1.5 on `σ⁻¹` gives `4 2 5 6 1 3`, their value.
- C02 — repaired: §2.4 cites "Lemma 1.4.11, Lemma 1.4.12 with (1.45)–(1.47)", the References list "Lemmas 1.4.11, 1.4.12", and §2.2 reads "Ch. I §4 (excedances and descents)".
- N01 — repaired: no hidden comment remains; Théorème 4.2 is cited "pp. 32–33"; the unread books are cited by section or chapter alone, and the References name the five works whose locators were not compared with the text.
- N02 — repaired: the Conventions no longer name `qBinomial`, `qNat` or a proposed `qFactorial`; the sentence on Mathlib's multinomials stands alone.
- N03 — repaired: §2.4 and `isCompatible_iff` use `Tuple.sortDesc f`; the `*Needs:*` line and the Mathlib contract name `Tuple.sortDesc` and `Tuple.eq_sortDesc_iff`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.4 first bullet and `isCompatible_iff`: f is σ-compatible iff `σ = Tuple.sortDesc f` | all σ and all `f : Fin n → Fin m`, n ≤ 4, m ≤ 4 (9170 pairs); `(0,1)`, `(1,1)`, `(2,0,2,1)` | 0 disagreements; sorts `1 0`, `0 1`, `0 2 3 1`; the Check's swap for `(0,1)` agrees | holds | none |
| `Tuple.sortDesc f` against the previous form `Tuple.sort (OrderDual.toDual ∘ f)` | `example … := rfl` in a probe copy of the file | elaborates: the two sides are definitionally equal, so the statement is the one reviewed at 4610b53 | holds | none |
| 2.4, "that is, `σ = (standardize (OrderDual.toDual ∘ f))⁻¹`" | definition of `standardize` in the Lean file | `standardize w = (Tuple.sort w)⁻¹`, so the inverse is `Tuple.sort (toDual ∘ f) = Tuple.sortDesc f` | holds | none |
| 1.5 Source clause on Foata–Schützenberger's `σ̂` | `σ = 6 4 1 2 5 3` (one-indexed) | §1.5 on σ: `4 2 5 6 3 1`; §1.5 on `σ⁻¹`: `4 2 5 6 1 3`, the value of their example | holds | none |
| Scope: "SymmetricFunctions §5.2 owns P-partitions of labelled posets" | SymmetricFunctions §5.2 and the supplier contract of LabelledPosetsAndRankSelection at this head | §5.2 defines labelled posets, `(P, γ)`-partitions and the fundamental theorem; LabelledPosetsAndRankSelection cites §5.2 for them and keeps the flag h-vector | holds | none |

The rows of the previous review for the untouched statements stand as in the previous review, of 4610b53.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | StirlingLahAndBellNumbers §3.3 | yes, at this head | yes | `wordsOfContent` and the count of words; only the Source line of 1.3 changed |
| 3.1 | SymbolicMethodAndCombinatorialClasses §6.2 | yes, at this head | yes | `Equiv.Perm.ContainsPattern`; only the Source line of 3.1 changed |

- Source locators checked: the changed Source lines of §§1.2, 1.3, 1.4, 1.5, 2.2, 2.4, 3.1, 4.2. Those into EC1 (Lemma 1.4.12 with (1.45)–(1.47)), Foata–Schützenberger (Déf. 1.8, Ch. I §4, Théorème 4.2 on pp. 32–33) and Bergeron–Flajolet–Salvy §1 agree with what the previous review read in the texts; the rest are under Not verifiable.
- Library declarations opened at the pin: `Tuple.sortDesc` (defined as `sort (OrderDual.toDual ∘ f)`), `Tuple.eq_sortDesc_iff` (`σ = sortDesc f ↔ Antitone (f ∘ σ) ∧ IsStable f σ`), both in `Mathlib/Data/Fin/Tuple/Sort.lean`.
- One-tactic probe on `isCompatible_iff`: `rfl`, `simp`, `exact Tuple.eq_sortDesc_iff.symm`, `simp [IsCompatible, Tuple.eq_sortDesc_iff]` and `rw [Tuple.eq_sortDesc_iff]; rfl` all fail; what is left is `IsCompatible σ f ↔ Antitone (f ∘ σ) ∧ IsStable f σ`, a real statement.
- Elaboration: `Suggested.lean` elaborates with 41 `sorry` warnings and nothing else; `#check @isCompatible_iff` shows `{n} {T} [LinearOrder T] (σ) (f)`, as the README states.
- Automatic checks: the dependency check reports 66 roadmaps, 232 edges and no problem, with no UPWARD or CYCLE line; the section check reports no finding; the targeted build passes; no change outside the folders the pull request owns.
- Cross-roadmap citations resolved in changed passages: 2 on `*Needs:*` lines (table above), 2 in the Scope (SymmetricFunctions §5.2, LabelledPosetsAndRankSelection).
- Pull request's text: the title and description read against this head; nothing they say of this folder is contradicted (the new sentence of the References matches "the References say so").
- Overlap check: read EulerianPosetsAndCdIndex, RiffleShufflesAndFiniteFieldPolynomials, SymbolicMethodAndCombinatorialClasses; owners unchanged from the previous review (the substitution and `u_S`: EulerianPosetsAndCdIndex; descent sets and standardization of words: this roadmap; pattern containment: SymbolicMethodAndCombinatorialClasses §6.2). The diff adds no object.
- Filed text: none found.

Source independence: changed passages only; the 8 changed Source lines, the clause on Foata–Schützenberger's convention, the sentence of the Conventions, the bullet of §2.4 and the sentence of the Scope are locators and the roadmap's own wording, none taken from a source (the clause was set beside Foata–Schützenberger's Déf. 1.8 in the previous review's reading); largest share EC1, 42 of 69 locators at 4610b53, to which the diff adds Lemma 1.4.12 and from which it drops three page locators of other sources; contents compared with EC1 Chapter 1 in the previous review: independent, and the diff adds, removes or reorders no layer.

Research link: The cd-index of `S_n` by min-max trees is Stanley 2010 §6 (after Hetyei–Reiner 1998), the Boolean case of the cd-index of Eulerian posets; Foata's bijection (Foata 1968) and MacMahon's theorem are the base of Mahonian statistics; six roadmaps consume §§1.1–2.1. Rests on the README and on Stanley 2010.

Scope: mainstream mathematics — Stanley, Enumerative Combinatorics 1 (Cambridge University Press, 2nd ed. 2012; author's version read); Stanley's survey (Contemp. Math. 531, AMS, 2010); Foata (Proc. Amer. Math. Soc. 19, 1968); Foata–Schützenberger (Springer LNM 138, 1970). Venues of the three articles from Crossref or the texts.

## Filed text

Filed text: none found.

## Not verifiable

- Knuth §5.1.1, Graham–Knuth–Patashnik §6.2, Bóna Ch. 4, Macdonald 1991 Ch. I, Gessel 1984 §1: the five locators the References call unconfirmed; books and a volume with no legal copy to read (Gessel's page could not be reached in the previous review).
- Aigner, cited in §§1.2 and 1.3 without a locator: no legal copy to read.
- MacMahon 1916 §1, Foata 1968 p. 236, Hetyei–Reiner 1998: as in the previous review, only the bibliographic records were confirmed.

## Source issues

- **Misprint** in Stanley EC1 at the paragraph after Theorem 1.6.3, p. 61: the source says the number of terms of the cd-index is the number of cd-monomials of degree n; it should be degree n − 1; affects nothing.

## For the human reviewers

- Licence: 17 declaration names of `TauCetiRoadmap/WordAndPermutationStatistics/Suggested.lean` (for example `foataStep`, `rotheDiagram_injective`, `card_increasingTrees_endpoints`) also occur in AxiomMath/EnumerativeCombinatorics (Apache-2.0, cited in the README); the bodies compared differ.
