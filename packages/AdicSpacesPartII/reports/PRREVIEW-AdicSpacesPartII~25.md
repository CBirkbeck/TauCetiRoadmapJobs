# Review of AdicSpacesPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 747 changed lines since `b25317f`. The previous review had no finding and no small correction to repair; this round read every passage the change adds or alters: the new section R0.23 against Lourenço's text at its locators, the *In Tau Ceti:* lines of R0.1a and R0.1b against the pinned library, the reworded `Lean:` lines against the nine `example`s `Suggested.lean` keeps, and the description's sentences on this folder. No finding and no small correction; three format notes, none blocking; nothing is left for a human to decide.

## N01 — Two comments of `Suggested.lean` still point at examples the file no longer has

The section header for R0.16–R0.17 (line 973) lists *etale-standing-class-control*, whose `Lean:` line in the README now reads "README target", and the comment on R0.9 (line 363) says the disc Checks of R0.16–R0.17 "use this general inclusion", which after the removal of the disc `example`s refers to README Checks only. Dropping the label and saying "the README's disc Checks" would do.

## N02 — Scope and ownership names two declarations for R0.1b where three are meant

The rewritten sentence (README, lines 11199–11200) names `Ideal.isNoetherianRing_of_isAdicComplete` and `TauCeti.IsAdicRing.adicCompletion`; the noetherian half of R0.1b (ii) is `Ideal.isNoetherianRing_adicCompletion`, which R0.1b's own *In Tau Ceti:* line and the module docstring name.

## N03 — Untouched text: two Tau Ceti names carry a `TauCeti.` prefix the pin does not have (README R0.1a, lines 386–387; `Suggested.lean`, lines 49–50)

`TauCeti.IsAdic.isTopologicallyNilpotent_iff_mem_radical` and `TauCeti.IsAdic.continuous_of_map_le_radical` are, at the pin, in the root namespace `IsAdic` (`TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`), as the new *In Tau Ceti:* line three lines below writes its neighbours.

## Previous findings

- The previous review (at `7bbc75a`) had no finding and no small correction. Its format notes N01–N03 are not repaired and are written again above; the folder's own change against `main` is the one that review read, and the 183 lines the folder gained since are `main`'s (R1.10, the progress and status files, `metadata.toml`), brought in by a merge.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R0.23 definition of a pseudoaffinoid `O`-algebra | LOU17 Definition 4.1 (LOU17 line 269); zero algebra; `ℚ_p⟨T⟩` | source: complete Tate, noetherian ring of definition formally of finite type, continuous `O`-maps; README the same; zero ring Tate (0 a nilpotent unit) | agrees | none |
| R0.23 (i) tft algebras pseudoaffinoid, `B⁺ = B°`, rational subsets, morphisms tft | LOU17 Lemma 4.2 (1), (2) and the sentence after it (lines 273–283); `{|T| ≤ |p|}` in the disc | source gives all three clauses; `ℚ_p⟨T⟩⟨T/p⟩ = ℚ_p⟨T/p⟩`, `B° = ℤ_p⟨T/p⟩` | agrees | none |
| R0.23 (ii) Jacobson–Tate | LOU17 Definition 3.1 (line 172), Proposition 4.6 (line 314) | definition: strongly noetherian, residue fields complete nonarchimedean, `Spec B → Spec A` keeps maximal ideals; 4.6 asserts it for pseudoaffinoid | agrees | none |
| R0.23 (iii) Jacobson ring, dense maximal-support rank-one points, bijection onto `Max A` | LOU17 Proposition 3.3 (3) (lines 192–194); field `A = K` | source: support map embeds onto `Max A`, inclusion dense, any `A⁺`; `K`: one rank-one point, `Max K` one point | agrees | none |
| R0.23 (iv) excellent ring of definition | LOU17 Proposition 4.6 | source: pseudoaffinoid algebras admit excellent rings of definition; `TauCeti.Excellence.IsExcellentRing` exists at the pin | agrees | none |
| R0.23 second Check, `A = O⟦t⟧⟨u⟩/(tu − π)[1/t]` | mod `π`; `t ↦ π, u ↦ 1`; `O = k⟦π⟧` | mod `π`: `tu = 0`, `t` unit, `u = 0`, quotient `k((t))`; `tu − π ↦ 0`, image in `Frac O` char 0, `A/π` char `p`: no subfield; equal characteristic: `k ⊆ A` | true (LOU17 Example 4.4) | none |
| R0.1a *In Tau Ceti:* line | 14 names opened at the pin | `TauCeti.IsAdicRing` field `∃ I, I.FG ∧ IsAdic I ∧ IsAdicComplete I A` equals README's; all 14 found, namespaces as written | true | none |
| R0.1b *In Tau Ceti:* line | (i) and (ii) against the pin | `Ideal.isNoetherianRing_of_isAdicComplete (I) (hI : I.FG) [IsAdicComplete I R] [IsNoetherianRing (R ⧸ I)]`; `Ideal.isNoetherianRing_adicCompletion`; `TauCeti.IsAdicRing.adicCompletion (hI : I.FG)` | covers (i), (ii) | none |
| Reworded `Lean:` lines and the Examples sentence | the nine `example`s of `Suggested.lean` | discrete standing-class (206), indiscrete `ℤ` (253), chart injective (558), chart square (563), base standing class (650), separated ⇒ weakly finite type (819), zero section (877), centre (896), pullback exists (1047); all proved | each `example` the README names exists | N01 |
| Downstream consumers: "DiamondsAndVStacksPartII D10.7 uses R0.23" | that roadmap's D10.7 at this head | *Needs:* line cites R0.23 *pseudoaffinoid-jacobson*; route uses Jacobson and rational localization, both in (i)–(iii) | true | none |
| Seeded sample (fifteen targets) | position against the diff | all fifteen lie in text the change neither alters nor affects | not reread | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R0.23 | (no other roadmap; R0.1, R0.9 of this roadmap, Tau Ceti `TauCeti.Excellence.IsExcellentRing`) | labels *noetherian-type-huber-ring*, *huber-standing-class*, *affinoid-jacobson* present; class at the pin | yes | no changed *Needs:* line cites another roadmap |
| R0.8 | AdicSpaces §5.1 | `Completed/AdicSpaces/README.md`, heading "5.1 Open and closed subspaces", on main | yes: it defines closed immersions affinoid-locally by quotient Huber pairs of a closed ideal with sheafy quotient, with independence of the cover and the factorisation property, which is the predicate R0.8 names | the change only shortens the sentence after the *Needs:* paragraph (it drops the clause on two `example`s); the citation and the *Needs:* items are as at the merge base |

- Downstream use: DiamondsAndVStacksPartII D10.7 (a rational subset of a pseudorigid chart is Jacobson), 3 clauses: pseudoaffinoid algebra → R0.23 definition; rational localization pseudoaffinoid → R0.23 (i); Jacobson → R0.23 (iii).
- Source locators checked against the text: 5 (LOU17 Definitions 3.1, 4.1, Lemma 4.2, Propositions 3.3, 4.6), plus Example 4.4 for the Check.
- Library declarations opened at the pin: 20 (`TauCeti/RingTheory/AdicRing/Basic.lean`, `.../AdicRing/Padic.lean`, `TauCeti/RingTheory/AdicCompletion/Noetherian.lean`, `TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean`, `TauCeti/RingTheory/RegularLocalRing/Excellent.lean`).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 69 `sorry` warnings, all on theorems, and no other message; no `set_option`, no `lemma`, no admitted `example`.
- Dependency check: `depcheck: 108 roadmaps, 490 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed on this head.
- The record: against the merge base no layer or heading is removed or retitled; one heading is added (R0.23, at the end of Layer R0, the next free id after R0.22); R0.1a and R0.1b keep their statements and name the realising declarations; the five declarations `Suggested.lean` drops restate them.
- Overlaps: no id cited here is dropped by an open pull request and none is dropped here; #2772 also changes this roadmap and conflicts only in another folder; the doubly added ids listed lie in ReductiveGroups and SchemeAndStackFoundations. No other roadmap, Mathlib or Tau Ceti states pseudoaffinoid algebras (searched by object).
- Overlap check: read AdicSpacesPartIII, AdicSpacesPartIV, AdicEtaleGeometry, PerfectoidSpaces, DiamondsAndVStacks; nothing shared by the change.
- Filed text: none found.

Source independence: changed passages only; 6 passages of R0.23 compared with 1 source (LOU17), none shared beyond what the mathematics forces; largest share of the README's locators Huber96, not reread; contents not compared, the change adding, removing and reordering no layer.

Research link: R0.23 states Lourenço's 2017 results on pseudoaffinoid algebras (the pseudorigid spaces of Johansson–Newton), used by DiamondsAndVStacksPartII D10.7; the roadmap otherwise builds Huber's foundations of adic spaces (1993, 1994, 1996). Rests on the README's overview and LOU17 §§3–4, read.

Scope: mainstream mathematics — arithmetic geometry; headline targets are Huber's: Math. Z. 217 (1994) 513–551 and Aspects of Mathematics E30, Vieweg 1996, venues as the README's references give them, not reopened. R0.23 rests on an arXiv preprint (Lourenço 2017, read) beside that literature. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Huber96 (a book, not readable legally here): the locators of the fifteen sampled statements were not reread; all lie in text the change does not touch or affect.
- The kinds the pull request's fingerprint-change record gives: the fingerprint report for this head could not be made, so they were not checked and are not guessed.
- Whether LOU17 has appeared in a journal, and the venue of Johansson–Newton's papers on pseudorigid spaces (preprints in LOU17's bibliography), were not looked up.
- The description's counts over all roadmaps ("Thirty-nine layers", "2468 sections in 86 roadmaps") were not recomputed; only its sentences on this folder were read against the head.

## Source issues

- none

## For the human reviewers

- none
