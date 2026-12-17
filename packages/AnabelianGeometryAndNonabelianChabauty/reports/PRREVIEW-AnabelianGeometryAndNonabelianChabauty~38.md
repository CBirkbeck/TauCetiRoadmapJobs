# Review of AnabelianGeometryAndNonabelianChabauty (pull request #6704 at 907b156)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 45 changed lines since `2eed295`. I checked that the head repairs the previous review's finding and its two lesser remarks, then re-checked the new §2.0a against Hoffman §2 and Theorem 2.2 and by direct computation, the hypothesis sentence of §0.31 against (H20), (H22) and (H25), the three corrected locators against their sources, and the description against the head. The previous finding is repaired: §2.0a now takes its Lyndon words from CombinatoricsOfWords §2.1 and Tau Ceti's `List.IsLyndon`, and the ownership sentence claims Radford's theorem only. Accepted, with no finding, no small correction and one format note that asks for nothing; nothing is left for a human to decide.

**The previous review's remarks.**

- R01 (Lyndon words defined and claimed here, although CombinatoricsOfWords owns them): repaired. §2.0a (line 4486) now reads "`Lyn(𝔄)⊆𝔄*` is the set of Lyndon words of CombinatoricsOfWords §2.1, Tau Ceti's `List.IsLyndon` for Mathlib's lexicographic order on `List 𝔄`", with a one-clause gloss. The `*Needs:*` line of §2.0a, the Layer 2 Dependencies and a new supplier contract "From CombinatoricsOfWords" cite the same section, and the ownership sentence reads "Section 2.0a owns Radford's theorem … the Lyndon words themselves are CombinatoricsOfWords §2.1". The gloss agrees with the supplier and with the library (table below).
- C01 (the description left out the §0.31 sentence and the three locators): repaired. The description now lists the hypothesis sentence, the three locators, the new supplier, and the passage from Hoffman's alphabets and subfields of `ℂ` to the general case.
- N01 (Radford cited without a theorem number): repaired. The sources line gives Hoffman's Theorem 2.2 as the locator and Radford as the credit.

## N01 — §2.0a is added by this pull request and by #3027

Both pull requests add §2.0a to this roadmap, and their heads now differ in this README: the second to merge renumbers its addition and its citations. The description already settles this (once this part merges and `main` is merged into #3027, #3027 no longer carries these files), so nothing is asked here.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.0a Lyndon words, as cited | aa, ab, ba, aab, aba, abb under prefix-first order | Lyndon: ab, aab, abb; aa fails (a<aa), ba fails (a<ba), aba fails (a<aba); same as `w ≠ [] ∧ ∀ 0<i<|w|, w < w.drop i` | gloss = CombinatoricsOfWords §2.1 = `List.IsLyndon` = Hoffman §2 | none |
| 2.0a Radford's theorem | 𝔄 = ∅; 𝔄 = {a} | ∅: `Sh=k`, `Lyn=∅`, `k[∅]=k`. {a}: n-fold shuffle power of a is `n!·aⁿ`, so `t_a ↦ a` is bijective degree by degree | holds | none |
| 2.0a characteristic hypothesis | p = 2, 3 | `a⧢a = 2aa = 0` in char 2; `a⧢a⧢a = 6aaa = 0` in char 3: nonzero nilpotent | hypothesis needed, as the Check says | none |
| 2.0a Check on {a<b} | degrees 2 and 3 | degree 2: a², a⧢b, b², ab: 4 = 2²; `ba = a⧢b − ab`. Degree 3: 4 cubics + a⧢ab, b⧢ab + aab, abb = 8 = 2³ | true | none |
| 2.0a route to the general case | a relation among finitely many Lyndon words of an infinite 𝔄 | lies in `Sh_ℚ(𝔅)`, 𝔅 finite; list order of words in 𝔅 is the induced one; shuffle constants are integers, so `Sh_k = k⊗_ℚ Sh_ℚ` | valid; Hoffman's k ⊂ ℂ, locally finite letters (line 82) covers finite 𝔅 over ℚ | none |
| 0.31 hypothesis sentence (sample) | (H22), (H20), (H25) as stated in Conventions | (H22): topological groups, joint continuity, "invariant-action and kernel-orbit statements require f surjective"; (H20) = (H19) + topological-group clauses; (H25) = (H24) + same, i a topological embedding | sentence true | none |
| 0.31 orbit–fibre instance (sample) | G trivial, U = S₃, V = C₂, f = sign | `K = A₃`, `A_c = C₂`, `H¹(1,K)` one point; fibre over `[f∘c]` one point; one orbit ↔ one point | consistent | none |
| 0.31 Kim 2005 locator (sample) | pp. 4–7 and 9 | pp. 4–5 torsors and Proposition 1 (kim2005 lines 193–223); p. 6 cocycles and twisting (240–304); p. 7 twisted action; p. 9 exact sequence of pointed sets (389–412) | supported | none |
| 0.8 twisting (cited by the changed height module) | `τ_c(c′) = c′·c` | `c′(gh)c(gh) = c′(g)c(g)·g(c′(h)c(h))` under the twisted action | holds | none |
| Twisted height module, BD II locator | §3.1 vs §§3.2–3.3 | §3.1 starts p. 10; §3.2 "Twisting and mixed extensions" p. 12; §3.3 pp. 13–14; §3.4 p. 15 (bdii lines 486–697) | §§3.2–3.3, pp. 12–14 correct | none |
| 7.3 Stacks locator | 0F13 vs 0F1P | Lemma 59.97.9 carries 0F1P (stacks line 237893); 0F13 heads Section 59.97 (line 237490) | correct | none |
| Headline `anabelian_isom` (unchanged) | genus 0 | P¹ and a pointless conic over ℚ have the same π₁; `2 ≤ genus` excludes them | unchanged, elaborates | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.0a | CombinatoricsOfWords §2.1 | yes, on `main` (README lines 148–152) | yes: `IsLyndon` for any linearly ordered alphabet, nonempty and smaller than every nonempty proper suffix, Mathlib's list order | Tau Ceti `List.IsLyndon`, `[LinearOrder α]`, no finiteness |
| §2.0a | own §2.0, Word algebra and shuffle coordinates | yes | yes | — |
| Layer 2 Dependencies | CombinatoricsOfWords §2.1 | yes | yes | same citation |
| Supplier contracts, From CombinatoricsOfWords | CombinatoricsOfWords §2.1 | yes | yes; module `TauCeti.Combinatorics.Words.Lyndon.Basic` exists at the pin | — |
| Scope and ownership | CombinatoricsOfWords §2.1 | yes | yes; its Scope claims Lyndon words | — |

- Source locators checked against the text: 5 in 4 sources (Hoffman §2 and Theorem 2.2, p. 3; Kim 2005 §1, pp. 4–7 and 9; Balakrishnan–Dogra II §§3.2–3.3, pp. 12–14; Stacks Lemma 59.97.9, Tag 0F1P).
- Library declarations opened at the pins: Tau Ceti `List.IsLyndon` (`TauCeti/Combinatorics/Words/Lyndon/Basic.lean`); Mathlib `LinearOrder (List α)` (`Mathlib/Data/List/Lex.lean`).
- Cross-roadmap citations resolved: CombinatoricsOfWords §2.1 on `main` (five places). It is on `main`, so the citation is allowed for a roadmap on `main`.
- Seeded sample: of the fifteen targets only §0.31 lies in changed text; it is checked above. §0.8 was checked because the changed height module cites it.
- Record: the head has the same layers as the merge base; no heading or id is removed; three headings are added (§2.0a, two references) and one supplier subsection.
- Automatic checks: all passed. Dependency check: `depcheck: 40 roadmaps, 176 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 61. The pull request does not change the file, so its three elaborated signatures stand; no binder lost.
- Outside the folder only the pull request's own folders change. The description was read against the head: 19 sections in twelve roadmaps, the new supplier, and the eight roadmaps whose text differs from #3027 are all as it says.

Overlap check: read InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology, PadicHodgeTheory; nothing shared with the changed text. Lyndon words: owner CombinatoricsOfWords (on `main`), cited here. #5417 merges cleanly; #3027 adds the same §2.0a (N01).

Source independence: changed passages only; 6 passages compared with 4 sources (hoffman-quasi-shuffle, kim2005, bdii, stacks), none shared: the definition of the order and of Lyndon words that the previous head shared with Hoffman §2 is replaced by a citation and a gloss in other words. Largest share kim2005, 136 of 522 reference citations. Contents not compared (no layer added, removed or reordered).

Research link: the changed text serves Layer 0's nonabelian cohomology and Layer 2's shuffle coordinates, which carry Kim's Chabauty–Kim method (Kim 2005, 2009) and quadratic Chabauty (Balakrishnan–Dogra 2021; Balakrishnan–Dogra–Müller–Tuitman–Vonk 2019); Radford's theorem (1979) gives polynomial coordinates. Rests on the README summary and kim2005 §1.

## Not verifiable

- Radford, *A natural ring basis for the shuffle algebra*, J. Algebra 58 (1979): recorded as uncertified, not read. §2.0a gives no locator in it; the statement was checked against Hoffman's Theorem 2.2.

## Source issues

- **Misprint** in hoffman-quasi-shuffle at the proof of Theorem 2.1, p. 3: the source writes the second word as b followed by u and then uses v for its tail; it should be `w₂ = bv`; affects nothing.

## For the human reviewers

- none
