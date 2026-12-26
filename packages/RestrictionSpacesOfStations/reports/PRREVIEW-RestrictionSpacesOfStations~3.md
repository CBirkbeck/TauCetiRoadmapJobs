# Review of RestrictionSpacesOfStations (pull request #9131 at cbeab32)
**Verdict:** accepted

**Summary.** Accepted, with no findings, no small corrections and no format notes. The roadmap folder is unchanged since the head the previous review accepted; the one change of the pull request since then rewrites two proof routes of the supplier addition ClassicalArithmeticCompletion §3.68 to cite two Tau Ceti declarations, both of which exist at the pin and give what the routes take from them, and no statement changes. The description now names the three HyperfiniteLengthCategories roadmaps as suppliers, which repairs the previous small correction, and its remaining sentences agree with this head. Two questions are left for the human reviewers: the merge order against three suppliers that have no pull request, and the licence of the public formalisation the Lean statements match.

## Previous findings

- No finding (R01, …) was raised by the previous review, of `6d21986`.
- C01 (the previous small correction) — repaired: the description now reads "The roadmap also rests on HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII, cited by section … neither on main nor in a pull request yet, and must reach main first."

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| ClassicalArithmeticCompletion §3.68 (iii), "if" half, new route through `TauCeti.IsLocalRing.nonempty_linearEquiv_prod_pi_of_length_torsionBy_eq_add_mul` | (ℤ/p³)², B = 3, m = 2; ℤ/p ⊕ ℤ/p³, B = 3; B = 0; m = 0 | ℓ(M[pⁱ]) = 2, 4, 6 = 2i, class of p in ℤ/p³ is 3, N = 0, t = 2 gives (ℤ/p³)²; 2, 3, 4 ≠ m·i; R/(1) = 0 is not local; d_M = 0 gives M = 0 | holds; the route's restriction to B ≥ 1 is needed and stated | none |
| §3.68 (iv), self-injectivity of R/(π^B), new route through `Module.Injective.quotient_self` | ℤ/4; B = 1; B = 0 | (4) ≠ ⊥ in ℤ, 2ℤ/4 → ℤ/4, 2 ↦ 2 extends by the identity; R/(π) a field; (π⁰) = ⊤ still ≠ ⊥, and (iv) assumes B ≥ 1 | holds; (π^B) ≠ ⊥ as a prime element is nonzero | none |

The rows for the statements of the folder, which no change touches, stand as in the previous review, of `6d21986`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| ClassicalArithmeticCompletion 3.68 | ClassicalArithmeticCompletion §3.4 (its own section, by anchor) | yes (main and head) | yes | λ′_j as dimensions of π^(j−1)M/π^jM over R/(π) |
| ClassicalArithmeticCompletion 3.68 | ClassicalArithmeticCompletion §3.41 (its own section, by anchor) | yes (main and head) | yes | invariant-factor decomposition |

- Change since `6d21986`: 0 lines in the roadmap folder; 3 lines replaced in TauCetiRoadmap/ClassicalArithmeticCompletion/README.md, all inside §3.68 (the routes of (iii) and (iv) and the *Needs:* line). Against the base the supplier's change is still one hunk of 32 added lines, the new §3.68 after §3.67; no old line changes and the section carries no record line.
- Library declarations opened at the pin: `TauCeti.IsLocalRing.nonempty_linearEquiv_prod_pi_of_length_torsionBy_eq_add_mul` (TauCeti/Algebra/Module/PrincipalArtinian.lean; hypotheses: maximal ideal spanned by a nilpotent ϖ, M and N finite, ℓ(M[ϖⁱ]) = ℓ(N[ϖⁱ]) + t·i for i up to the nilpotency class; conclusion M ≃ N × Rᵗ) and `Module.Injective.quotient_self` (TauCeti/Algebra/Module/Injective/PrincipalIdealRing.lean; a principal ideal domain modulo an ideal I ≠ ⊥ is injective over itself). The route supplies each hypothesis. `Module.Baer.injective` is no longer on the *Needs:* line and no longer used. This roadmap's own text on §3.68 (2.9, 2.10, the consumers, the supplier contract) names neither route and stays true.
- The pull request's text against this head: title and description read in full. Adds a roadmap (863 lines, 42 headings, 9 Lean declarations): stated. Supplier addition §3.68 and "nothing else in that folder changes": true. The 62 unsigned citations on the *Needs:* lines of 1.5–1.7, 2.8–2.10, 3.11–3.13 and 5.17–5.19: counted, 62. "Five other families": the Downstream consumers name five besides Parts II–VI. The summary block's end goal and chain are the ones the README's Summary gives. No sentence contradicted.
- Automatic checks, run again: every check of the gate passes; `depcheck: 163 roadmaps, 884 edges, 0 problem(s)`; `sections: 0 finding(s) against f72d124025c6`, the three open suppliers read at their heads (PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV, SimultaneousArithmeticRealizationPartII); no supplier gap; nothing outside the two folders changes. The unsigned HyperfiniteLengthCategories items are not read by either check.
- Elaboration: `Suggested.lean` gives the four `sorry` warnings and nothing else.
- Filed text: one paragraph compared (the filed addition to ClassicalArithmeticCompletion, in the section on depth and free bars of the filed text, board issue 41560): the statement of §3.68 is unchanged and only its route changed; departures: none.
- Overlaps: no other open pull request changes this roadmap, drops an id it cites or adds §3.68; the three HyperfiniteLengthCategories roadmaps are still neither on main nor in an open pull request.

Overlap check: read RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartVI and RestrictionSpacesOfStationsPartIII (no roadmap on main is among the closest); nothing shared. They are later parts of the family and cite this roadmap's sections; none owns an object stated here.

Source independence: changed passages only: 2 passages compared with 1 source (the two new route sentences of §3.68 against the docstrings of the two Tau Ceti declarations), none shared beyond the statement of self-injectivity in a dozen words; largest share OAI26lib, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the README's Summary places this vocabulary in one step of the collection's formal assemblies for zeros of completed L-functions of elliptic curves over ℚ, rank equal to order of vanishing, and finiteness of Ш (OpenAI 2026; OAI26TSF §§7.5.5, 16.1 and OAI26BSD §3.4.1, read). Classical counterpart: modules over a principal ideal domain (Con25PID Theorem 5.7).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics, and importance and fit: openai/math at 25d68c0 carries all four headlines (RowHt, RowPrice, BarDepth, Flow/Height, QBar/Rebate, read). Field: mathematics (number fields, modular lattices with dimension, entropy-type inequalities). Cited authors (OpenAI, K. Conrad) do not match the pull request's author.

## Not verifiable

- The three HyperfiniteLengthCategories roadmaps are not in the repository, on main or in an open pull request; the 62 citations of them were not read again in this round and stand as the previous review checked them, against the accepted designs.
- The description's sentence on AI assistance (the number of review rounds before the port) describes the history of the text, not the change, and was not checked.

## Source issues

- none

## For the human reviewers

- Merge order: HyperfiniteLengthCategories and its Parts II and III are above this roadmap in the merge order but are neither on main nor pull requests; 62 of 74 cross-roadmap *Needs:* items cite them, unsigned (README line 31), so no check reads them. Should this pull request wait for them?
- Licence: `rowHt`, `commonPrice` and the four theorems of `Suggested.lean` match in name or statement the public formalisation openai/math, lean/OAI/NumberTheory/RankCircuits/Square/RowHt.lean and RowPrice.lean, at 25d68c0; the filed text reports Apache-2.0 with the copyright placeholder unfilled.
