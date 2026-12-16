# Review of AnabelianGeometryAndNonabelianChabauty (pull request #6704 at 8118a5d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 41 changed lines since `2eed295`. I checked the new §2.0a against Hoffman §2 and Theorem 2.2 and by direct computation, the rewritten hypothesis sentence of §0.31 against (H19)–(H25), and the three corrected locators against Kim 2005, Balakrishnan–Dogra II and the Stacks book. Radford's theorem, its reduction to Hoffman's finite case, its two Checks, the §0.31 sentence and the three locators are all correct. One finding blocks: §2.0a defines Lyndon words and the Scope section claims them for this roadmap, but CombinatoricsOfWords on `main` already owns Lyndon words, and the pinned Tau Ceti has the same definition as `List.IsLyndon`. There is also one small correction (the description leaves out the locator and hypothesis edits) and one format note. Nothing is left for a human to decide.

## R01 (P2) — Section 2.0a defines Lyndon words and claims them in Scope and ownership, but CombinatoricsOfWords on main owns them and Tau Ceti already has the same definition

This leaves one object with two owners. Someone implementing §2.0a would build a second Lyndon predicate next to the one the library already has, and the Scope section would contradict CombinatoricsOfWords.

The evidence:
- §2.0a (line 4486) defines the lexicographic order on words and the Lyndon words itself.
- The new Scope sentence (line 8988) says "Section 2.0a owns Lyndon words on a linearly ordered alphabet and Radford's theorem".
- CombinatoricsOfWords on `main` defines `IsLyndon` in §2.1 (lines 148–152) for any linearly ordered alphabet: a nonempty word strictly smaller than each of its nonempty proper suffixes. Its Conventions use Mathlib's lexicographic order on lists, where a proper prefix comes first. Its Scope and ownership (lines 472–475) claims "Lyndon words with their characterizations".
- The pinned Tau Ceti realises the same definition. `List.IsLyndon` (`TauCeti/Combinatorics/Words/Lyndon/Basic.lean`, line 34) is `w ≠ [] ∧ ∀ i, 0 < i → i < w.length → w < w.drop i` for `[LinearOrder α]`, using Mathlib's `LinearOrder (List α)` (`Mathlib/Data/List/Lex.lean`).
- On the words aa, ab, ba, aab, aba and abb, the definition in §2.0a and `List.IsLyndon` pick out the same words (ab, aab and abb).

The smallest repair has three parts:
1. In §2.0a, replace the two sentences that define the order and the Lyndon words with a citation. For example: "`Lyn(𝔄)` is the set of Lyndon words, Tau Ceti's `List.IsLyndon` for Mathlib's lexicographic order on `List 𝔄` (CombinatoricsOfWords §2.1); these are the order and the definition of Hoffman §2." A one-clause gloss of the definition can stay.
2. Add `List.IsLyndon` and CombinatoricsOfWords §2.1 to the *Needs:* line of §2.0a, to the Layer 2 Dependencies and to the supplier contracts.
3. Let the Scope sentence claim Radford's theorem only.

Both roadmaps are on `main`, so this citation is allowed.

## C01 — The description lists only §2.0a for this roadmap, but the head also rewrites the hypothesis sentence of §0.31 and corrects three locators

For this roadmap the description says only "AnabelianGeometryAndNonabelianChabauty §2.0a: Lyndon words and Radford's theorem." The head makes four more edits:
- The hypothesis paragraph of §0.31 (line 2722) now assigns (H22), (H20) and (H25) to its parts.
- The Kim 2005 page range in §0.31 becomes printed pp. 4–7 and 9.
- The twisted height module cites Balakrishnan–Dogra II §§3.2–3.3 instead of §3.1.
- §7.3 now cites Lemma 59.97.9 by its own tag, 0F1P, instead of 0F13, which is the tag of Section 59.97.

Separately, "Anabelian §2.0a passes from finite to arbitrary alphabets" leaves out that the section also passes from subfields of `ℂ` to every field of characteristic zero.

Suggested replacement text:
- "AnabelianGeometryAndNonabelianChabauty §2.0a: Lyndon words and Radford's theorem; the same part restates the hypotheses of §0.31 through its standing hypotheses and corrects three locators (Kim 2005 pages in §0.31, Balakrishnan–Dogra II §§3.2–3.3 in the twisted height module, the Stacks tag of Lemma 59.97.9 in §7.3)".
- "Anabelian §2.0a passes from finite alphabets over subfields of ℂ to arbitrary linearly ordered alphabets over fields of characteristic zero".

## N01 — Radford is cited in §2.0a without a theorem number

The sources line of §2.0a (line 4501) lists Radford with no locator. Either give his theorem number, or keep him as the credit and let Hoffman's Theorem 2.2 serve as the locator, as the route paragraph already does.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.0a Radford's theorem | 𝔄 = ∅; 𝔄 = {a} | ∅: `Sh=k`, `Lyn=∅`, `k[∅]=k`. {a}: `a^⧢n = n!·aⁿ`, so `t_a ↦ a` is bijective in each degree | holds | none |
| 2.0a characteristic hypothesis (negative control) | p = 2, p = 3 | `a⧢a = 2aa = 0` in char 2; `a⧢a⧢a = 6aaa = 0` in char 3; nonzero nilpotent, polynomial rings reduced | hypothesis needed, as the Check says | none |
| 2.0a Check on {a<b} | lengths 2 and 3 | Lyndon: a, b, ab, aab, abb; `L(2,3)=(8−2)/3=2`; weight-2 monomials 4 = 2², weight-3 monomials 8 = 2³; `a⧢b=ab+ba` | true | none |
| 2.0a Lyndon definition | aa, ab, ba, aab, aba, abb | Lyndon: ab, aab, abb; not: aa (a<aa), ba (a<ba), aba (a<aba); same set as `List.IsLyndon` | correct; duplicates Tau Ceti | R01 |
| 2.0a route, finite to infinite alphabet | relation in letters a₁…a_m of an infinite 𝔄 | lies in `Sh_ℚ({a₁…a_m})`; Lyndon words of a subalphabet are those of 𝔄 in its letters; integer shuffle constants give `Sh_k=k⊗Sh_ℚ` | valid | none |
| 0.31 hypothesis sentence | (H19) vs (H20), (H24) vs (H25), (H22) | (H20) is (H19) plus topological-group clauses; (H25) is (H24) plus the same; (H22) requires f surjective for the invariant action | true, slightly stronger than needed | none |
| 0.31 orbit–fibre instance | G trivial, U=S₃, V=C₂, f the sign | `K=A₃`, `A_c=C₂`, `H¹(1,K)` a point, fibre over `[f∘c]` a point; one orbit ↔ one point | consistent | none |
| 0.31 Kim 2005 locator | printed pp. 4–7 and 9 | p.4–5 filtered torsors, Prop. 1; p.5–6 cocycles, gauge `u·c(g)·g(u⁻¹)`; p.6–7 twisted action ρ_c; p.9 pointed exact sequence | supported (kim2005 lines 143–416) | none |
| Twisted height module, BD II locator | §3.1 vs §§3.2–3.3 | §3.1 pp.10–11 mixed extensions; §3.2 p.12 twisting; §3.3 pp.13–14, `A(b)(P)` and `A(b,z)` on p.14 | new locator correct (bdii lines 486–662) | none |
| 7.3 Stacks locator | Tag 0F13 vs 0F1P | 0F13 is Section 59.97; Lemma 59.97.9 is 0F1P, book p. 4974: separably closed k, finite type X, Y, n invertible | correct (stacks line 237893) | none |
| 0.8 twisting (sample target, cited by the changed twisted height module) | `τ_c(c′)=c′·c` | `c′(gh)c(gh)=c′(g)c(g)·g(c′(h)c(h))`; gauge `u·c′ ↦ u·τ_c(c′)` | holds, Kim p.6 convention | none |
| Headline `anabelian_isom` (unchanged) | genus 0 conics; genus ≥ 2 | P¹ and a pointless conic over ℚ both have π₁ = G_ℚ, so Isom fails; `2 ≤ genus` excludes them | unchanged, elaborates | none |

- Source locators checked against the text: 5, in 4 sources (Hoffman §2 order, Lyndon definition and Theorem 2.2, p. 3; Kim 2005 §1, pp. 4–9; Balakrishnan–Dogra II §§3.1–3.3, pp. 10–15; Stacks Tag 0F13 and Lemma 59.97.9).
- Library declarations opened at the pins: Tau Ceti `List.IsLyndon` (`Combinatorics/Words/Lyndon/Basic.lean` line 34) and `List.shuffles` (`Data/List/Shuffle.lean`); Mathlib `FreeMonoid` (`Algebra/FreeMonoid/Basic.lean` line 51), `MvPolynomial` (`Algebra/MvPolynomial/Basic.lean` line 79), `LinearOrder (List α)` (`Data/List/Lex.lean` line 141) and the `Algebra.TensorProduct` namespace.
- Cross-roadmap citations resolved: CombinatoricsOfWords on `main` (§2.1, Conventions, Scope); the consumer of §2.0a, BaseChangeAndGaloisRepresentationsForUnitaryGroups §13.0a in #3027. The changed sections cite no other roadmap.
- Record: the merge base and the head have the same 8 layers, none removed or retitled; no heading is removed and 3 are added (§2.0a and two references); no existing id changes.
- No target of the seeded sample lies in the changed text. §0.8 was checked because the changed twisted height module cites it.
- Automatic checks: all passed. The dependency check prints `depcheck: 38 roadmaps, 170 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` (which this pull request does not change) gives one warning, `declaration uses 'sorry'` at line 61. The file is unchanged, so its three recorded elaborated signatures still stand; no binder is lost.
- Outside this folder, only the pull request's own folders change. The diff contains no hidden or bidirectional characters.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.0a | own §2.0, Word algebra and shuffle coordinates | yes, line 4472 | yes: shuffle coordinate algebra of a finite-dimensional space, with the words as basis | — |
| §2.0a | Mathlib `FreeMonoid`, `MvPolynomial`, `Algebra.TensorProduct` | yes, at the pin | yes | — |
| §2.0a | Lyndon words and lexicographic order (not cited) | Tau Ceti `List.IsLyndon`; CombinatoricsOfWords §2.1 | not cited | R01 |
| §0.31 | own (H20), (H22), (H25) and its six cited units | yes | yes; (H20) ⊇ (H19), (H25) ⊇ (H24) | — |
| Layer 2 Dependencies | the same Mathlib names | yes | yes | add `List.IsLyndon` (R01) |

Overlap check: read PadicDifferentialEquationsAndRigidCohomology, InverseGaloisAndArithmeticFundamentalGroups, PadicHodgeTheory; nothing shared with the changed text. Outside these lists, Lyndon words are shared with CombinatoricsOfWords (the owner, on `main`; R01). The open pull requests that change this roadmap (#3027, #5417, #6684) merge cleanly with it here; #3027 carries the same text, and the description says this part merges first.

Source independence: changed passages only; 6 passages compared with 4 sources (hoffman-quasi-shuffle, kim2005, bdii, stacks). The order-and-Lyndon definition in §2.0a shares about 20 words with Hoffman §2 (hoffman-quasi-shuffle lines 114–117). It is a definition with essentially one wording and is attributed in the text, so this is no finding. Nothing else is shared. Largest share: kim2005, 136 of 522 reference citations. Contents not compared (no layer added, removed or reordered).

Research link: the changed text serves Layer 0's nonabelian cohomology and Layer 2's shuffle coordinates. These carry Kim's Chabauty–Kim method (Kim 2005, 2009) and quadratic Chabauty (Balakrishnan–Dogra; Balakrishnan–Dogra–Müller–Tuitman–Vonk 2019). This rests on the README summary and kim2009 §1.

## Not verifiable

- Radford, *A natural ring basis for the shuffle algebra*, J. Algebra 58 (1979): the DOI resolves only to a paywalled publisher page, so the paper was not read. §2.0a gives no locator in it; the statement was checked against Hoffman's Theorem 2.2 instead.

## Source issues

- **Misprint** in hoffman-quasi-shuffle at the proof of Theorem 2.1, p. 3: the source writes the second word as `bu` and then uses `v` for its tail; it should be `w₂ = bv`; affects nothing.
- **Misprint** in kim2005 at the Claim in the proof of Proposition 2, p. 9: the source concludes that the projected group element equals 0; it should be the identity element 1, since the group is written multiplicatively; affects nothing.

## For the human reviewers

- none
