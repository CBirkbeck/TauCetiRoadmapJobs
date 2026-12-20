# Review of WordAndPermutationStatistics (pull request #6060 at 4610b53)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every identity, bijection, count and Check of Layers 1 to 4 was recomputed by brute force for small n (permutations up to n = 7, multiset words up to length 7) and holds, the EC1 locators agree with the text, and no statement of `Suggested.lean` closes in one tactic. There are two small corrections (the convention of the Foata–Schützenberger map, two locator slips) and three format notes, none blocking. One question of reuse (declaration names shared with the Axiom formalisation) is left to the human reviewers.

## C01 — Foata–Schützenberger's Définition 1.8 is the fundamental map of the inverse permutation, not the map of §1.5

A reader who opens the second source of §1.5 (README line 306) to check the map `σ ↦ σ̂` finds a different permutation. §1.5 writes each cycle as `(m, σ m, σ² m, …)` (Stanley's convention, EC1 Prop. 1.3.1). Foata–Schützenberger order the elements of a cycle by the number of applications of σ needed to reach the maximum, which writes the cycle as `(m, σ⁻¹ m, σ⁻² m, …)`. On their own example after Déf. 1.8, `σ = 6 4 1 2 5 3` (one-indexed), they obtain `4 2 5 6 1 3`; the rule of §1.5 gives `4 2 5 6 3 1`. Their map is the map of §1.5 applied to `σ⁻¹`, and with it descents correspond to strict excedances (their Théorème 1.12), while §1.5 has `n − des(σ̂) = wexc(σ)`.

Lemme 1.9 (records are cycle maxima) holds in both conventions, so no stated result changes. A clause after the locator would do: "(their `σ̂` is the map above applied to `σ⁻¹`)".

## C02 — Two locators name the wrong place

In the Source line of §2.4 (README line 479) the equations (1.45)–(1.47) are listed after "Lemma 1.4.11", and the References list has no Lemma 1.4.12; the three equations are parts (a) and (b) of Lemma 1.4.12 (EC1 p. 45), as the docstring of `card_isCompatible_fin` already says. Add "Lemma 1.4.12" to both places.

In the Source line of §2.2 (line 395), "Ch. I §4 (excedances and rises)" misnames the section: Ch. I §4 of Foata–Schützenberger relates excedances and descents (Théorème 1.12, p. 8), and excedances and rises are §6 (p. 10). §4 is the section §2.2 uses, so only the gloss changes: "(excedances and descents)".

## N01 — Three of the ten hidden `UNVERIFIED` comments can go, and the rest are process text in the README

Checked against the texts: Foata–Schützenberger's Théorème 4.2 opens at the foot of p. 32 and its formula (5) is on p. 33 (the formula is `Σ uⁿ/n! A_n(t) = (1 − t)/(−t + exp((t − 1)u))`, the identity of §2.2); Bergeron–Flajolet–Salvy §1 ("Classical tree models") defines recursive trees; the survey is pp. 165–196 of Contemporary Mathematics 531 by the publisher's record. The other seven (Knuth, Aigner twice, Macdonald, Graham–Knuth–Patashnik, Gessel, Bóna) could not be read here; a locator that stays unchecked is better cited by section alone than carried with a hidden comment.

## N02 — The Conventions cite names that exist nowhere at the pins

"A q-binomial coefficient proposed for Mathlib (`qBinomial`, with `qNat` and `qFactorial`)" (lines 106–107) names declarations that neither the pinned Mathlib nor Tau Ceti has, and describes a state of affairs that will date. The sentence about sitting beside `List.multinomial`, `Multiset.multinomial` and `Finsupp.multinomial` (all in `Mathlib/Data/Nat/Choose/Multinomial.lean`) carries the design reason by itself.

## N03 — Mathlib has the descending stable sort that §2.4 spells out

`Tuple.sort (OrderDual.toDual ∘ f)` in the first bullet of §2.4 and in `isCompatible_iff` is by definition `Tuple.sortDesc f`, and `Tuple.eq_sortDesc_iff` (`σ = sortDesc f ↔ Antitone (f ∘ σ) ∧ IsStable f σ`, `Mathlib/Data/Fin/Tuple/Sort.lean`) is the characterisation the route needs. Naming them on the `*Needs:*` line would save an implementer the search.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 descent set, maj, standardization | `1 3 0 2`; `1 0`; `1 1 0`; all σ, n ≤ 5; complement, reversal | `{1}`, maj 2; maj 1; `1 2 0`; complement gives `range(n−1) \ D`, maj `C(n,2) − maj` | holds | none |
| 1.2 inversion table and code | `2 0 1`; `1 3 0 2`; all σ, n ≤ 5; word `1 1 0` | table `(1,1,0)`, code `(2,0,0)`; `(2,0,1,0)`, `(1,2,0,0)`; n! distinct tables, sum = inv; inv 2 | holds | none |
| 1.3 q-multinomial, MacMahon | contents `0011`, `0012`, `01122`, `112225`; lists `(2,1,3)`, `(0,2,2)`, `(3,0,0,2)` | `1+q+2q²+q³+q⁴`; `1+2q+3q²+3q³+2q⁴+q⁵`; all orders equal; factorial form equal | holds | none |
| 1.3 standardization onto `{σ : D(σ⁻¹) ⊆ B_M}` | six contents up to length 6 | image equals target set, same cardinality; descent set and inv preserved | holds | none |
| 1.4 Rothe diagram | all σ, n ≤ 5; `2 0 1`; reversal | row counts = code, column counts = table, transpose = diagram of σ⁻¹; `{(0,0),(0,1)}` | holds | none |
| 1.5 fundamental bijection, records | all σ, n ≤ 6; `1 0 2`; `1 3 0 2`; n = 0 | bijective; cycles = records; `n − des(σ̂) = wexc`; `1 0 2`, `3 2 0 1`; record counts `c(n,k)`; zeros of tables `c(n,k)` | holds | none |
| 2.1 α_n(S), β_n(S) | all S, n ≤ 6; n = 0; `{1}` n = 3; `{1,3}` n = 4 | `α · Π parts! = n!`; β symmetric under complement and `s ↦ n − s`; 3 and 2; 12 and 5 | holds | none |
| 2.2 excedances, Eulerian EGF | n ≤ 6, all k; n = 0; coefficients of `t^0..t^6` | exc counts `A(n,k)`; wexc `k+1` counts `A(n,k)` for n ≥ 1, fails at n = 0 as stated; product is `x − 1` | holds | none |
| 2.3 Foata step and map (transcribed from the Lean body) | all σ, n ≤ 6; five contents; all γ over 3 letters, r ≤ 5 | bijective; maj = inv∘φ; inverse descent set kept; inv grows by r or 0; step injective; `2 3 0 1 4`, `1 1 0 0` | holds | none |
| 2.3 joint distributions | n ≤ 6, three pairs | each count table symmetric | holds | none |
| 2.4 compatible functions | d ≤ 4, m ≤ 4, all f; d = 0; m ≤ des | exactly one σ, equal to the stable descending sort; count `multichoose(m − des, d)`; least sum = maj, attained once | holds | none |
| 2.5 periodic descent classes | k = 1, 2, 3 up to degree 6 | product series `1`; `β_{2n}`: 1, 1, 5, 61; `β_6({3}) = 19` | holds | none |
| 3.1 avoiders | n ≤ 6; `1 0 2`; `0 2 1` | both classes `C_n`; `L_σ` Dyck, injective on `2 1 0`-avoiders; Young-shaped diagram iff avoids `0 2 1`; codes = `Λ_n`; `UUDDUD` | holds | none |
| 4.1 increasing binary trees | n ≤ 7; `1 3 0 2` | child pattern matches rise/fall type; left children = des; complete trees 1, 2, 16, 272 | holds | none |
| 4.2 increasing trees | n ≤ 6; n = 0 | `T′` bijective onto `P_n`; root children = left-to-right minima, counts `c(n,k)`; endpoints `k+1` count `A(n,k)` | holds | none |
| 4.3 (1,2)-trees and flips | n ≤ 7 | `f = 1, 1, 2, 5, 16, 61, 272`; recursion holds n ≤ 6; flip classes `E_n` | holds | none |
| 4.4 min-max trees, cd-index | n ≤ 7 (operators n ≤ 6, commutation n ≤ 5); n = 0, 1 | shape kept, involutions, commute; class size `2^ι`; one alternating per class; `θ(Φ_σ)` = class sum; `Φ_5 = c⁴+3c²d+5cdc+3dc²+4d²`; terms 1, 1, 2, 3, 5, 8, 13 | holds | none |
| 4.4 ω(S) statements, Cor. 1.6.5 | all S, T, n ≤ 7 | β = count of alternating σ with d-positions in ω(S); strict monotonicity; `β ≤ E_n`, equality only at the two alternating sets | holds | none |
| `Multiset.multinomial` at the pin | definition read | parts-based: `{1,2,2} ↦ 30`, so `qMultinomial_one` and the third bullet of 2.1 compare like with like | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | StirlingLahAndBellNumbers §3.3 | yes, at this head | yes | words of content M and their count |
| 2.1 | StirlingLahAndBellNumbers §3.3 | yes | yes | |
| 2.1 | SymbolicMethodAndCombinatorialClasses §1.1 | yes | yes | subset inversion over an additive commutative group |
| 2.3 | StirlingLahAndBellNumbers §3.3 | yes | yes | |
| 2.5 | SymbolicMethodAndCombinatorialClasses §1.1 | yes | yes | |
| 3.1 | SymbolicMethodAndCombinatorialClasses §6.2 | yes | yes | `Equiv.Perm.ContainsPattern`, same body as the copy in the Lean file |
| 4.1 | ClassicalArithmeticCompletion §§2.4, 2.29 | yes, on main | yes | zigzag numbers; alternating means descents at even zero-based positions, as here |
| 4.3 | ClassicalArithmeticCompletion §§2.4, 2.29, 2.30 | yes | yes | 2.30 gives `2E_{n+1} = Σ C(n,k) E_k E_{n−k}` |
| 4.4 | EulerianPosetsAndCdIndex §3.2 | yes | yes | injectivity of the substitution; same letters and `u_S` |
| 4.4 | ClassicalArithmeticCompletion §§2.4, 2.29 | yes | yes | |

- Downstream use: MacMahon's inversion distribution (consumers SieveMethodsAndRookTheory, MatricesOverFiniteFields, PartitionProductsAndShapes), 4 clauses: words of content M → StirlingLahAndBellNumbers §3.3; inversions → Tau Ceti `Finset.inversions`; q-multinomial → §1.3 on `TauCeti.gaussianBinomial`; commutative semiring → the signature of `sum_wordsOfContent_pow_card_inversions`.
- Downstream use: Foata's bijection with `maj = inv ∘ φ` (the Summary's second headline), 4 clauses: major index → §1.1; the map → `foataStep`, `foataList` with real bodies; bijectivity on a content class → `exists_foata_wordsOfContent`; inverse descent set → `exists_foata`.
- Downstream use: the cd-index of `S_n` (the Summary's fifth headline), 4 clauses: ab-index → `abIndex` on §2.1's descent subsets; substitution → `cdSubst`, as in EulerianPosetsAndCdIndex; uniqueness → EulerianPosetsAndCdIndex §3.2; `E_n` → the count of alternating permutations (ClassicalArithmeticCompletion §2.29), the zigzag numbers not being in the pinned Tau Ceti.
- Source locators checked against the text: 38 in EC1 (author's version of 15 July 2011, printed page read from the foot of each page), 9 in Stanley's survey (arXiv v1), 4 in Foata–Schützenberger (arXiv re-edition), 1 in Bergeron–Flajolet–Salvy; three bibliographic records (Stanley 2010, Foata 1968, Hetyei–Reiner 1998) confirmed in Crossref.
- Library declarations opened at the pins: 26 of Tau Ceti and 17 of Mathlib named in the supplier contracts, all present with the stated meaning (among them `Finset.inversions`, `Equiv.Perm.descentCount`, `TauCeti.eulerianNumber`, `TauCeti.gaussianBinomial` with the recursion `[n+1 k+1] = [n k] + q^(k+1)[n k+1]`, `Tuple.eq_sort_iff`, `Multiset.multinomial`). No pinned declaration states a target of this roadmap (searched for major index, code, excedances, q-multinomial).
- Cross-roadmap citations resolved: 10 on `*Needs:*` lines (table above) and 7 in the Scope; the six roadmaps named as consumers each cite this roadmap's sections.
- Automatic checks: the dependency check reports 52 roadmaps, 175 edges and no problem; the section check and the check of citation signs report none; the targeted build passes.
- Elaboration: a copy of the Lean file with every `sorry` replaced by `first | rfl | simp` fails at all 41 theorems, so none closes in one tactic; the elaborated signatures carry every binder the README states.
- Overlap check: read EulerianPosetsAndCdIndex, RiffleShufflesAndFiniteFieldPolynomials, SymbolicMethodAndCombinatorialClasses; the substitution and `u_S` are owned by EulerianPosetsAndCdIndex (§4.4 uses its §3.2 and proves existence for `S_n` by min-max trees), descent sets and standardization of words by this roadmap (RiffleShufflesAndFiniteFieldPolynomials cites §1.1), pattern containment by SymbolicMethodAndCombinatorialClasses §6.2. A search of the open roadmap pull requests and of main for twelve of the objects (Foata's map, inversion table, min-max trees, excedances, q-multinomials and others) found no second owner.

Source independence: 13 passages compared with 3 sources (EC1, Stanley's survey, Foata–Schützenberger), none shared; largest share EC1, 42 of 69 locators; contents compared with EC1 Chapter 1, §§1.3–1.7: independent (Layer 1 draws on §§1.4, 1.3, 1.7, 1.5, 1.3 in that order and Layer 2 adds §1.6.1 and §1.7; §§2.1–2.4 keep the order of the propositions of §1.4, where §2.2 needs §1.5 and §2.3 needs §1.3).

Research link: The cd-index of `S_n` by min-max trees is Stanley 2010 §6 (after Hetyei–Reiner 1998), the Boolean case of the cd-index of Eulerian posets; Foata's bijection (Foata 1968) and MacMahon's theorem are the base of Mahonian statistics; six roadmaps consume §§1.1–2.1. Rests on the README and on Stanley 2010.

Scope: mainstream mathematics — Stanley, Enumerative Combinatorics 1 (Cambridge University Press, 2nd ed. 2012; author's version read); Stanley's survey (Contemp. Math. 531, AMS, 2010); Foata (Proc. Amer. Math. Soc. 19, 1968); Foata–Schützenberger (Springer LNM 138, 1970). Venues of the three articles from Crossref or the texts.

## Not verifiable

- Foata 1968, pp. 236–240: the publisher's page refuses automated access; only the bibliographic record was confirmed.
- MacMahon 1916, §1: no legal copy found; volume and pages confirmed in Crossref.
- Hetyei–Reiner 1998: paywalled; volume and pages confirmed in Crossref.
- Gessel 1984, §1: the author's page could not be reached (certificate error).
- Knuth §5.1.1, Aigner pp. 27–29 and p. 40, Graham–Knuth–Patashnik §6.2, Bóna Ch. 4, Macdonald 1991 Ch. I: books with no legal copy to read.

## Source issues

- **Misprint** in Stanley EC1 at the paragraph after Theorem 1.6.3, p. 61: the source says the number of terms of the cd-index is the number of cd-monomials of degree n; it should be degree n − 1; affects nothing.

## For the human reviewers

- Licence: 17 declaration names of `TauCetiRoadmap/WordAndPermutationStatistics/Suggested.lean` (for example `foataStep`, `rotheDiagram_injective`, `card_increasingTrees_endpoints`) also occur in AxiomMath/EnumerativeCombinatorics (Apache-2.0, cited in the README); the bodies compared differ.
