# Review of BMWAlgebras (pull request #7188 at c56e455)
**Verdict:** accepted

**Summary.** Accepted: no finding. The change since `fee35e7` rewrites the proof route of 4.1 so that the Brauer relations between two cup-caps are taken from SchurWeyl §9.1 and the forms the Birman–Murakami–Wenzl relations need are derived from them by algebra; every step of that derivation was recomputed and holds, the cited section on main states the three relations used, and the five Tau Ceti lemmas named exist at the pin with the stated content. There is one format note, carried over and not blocking, and one question carried over. Nothing is left for a human to decide.

## N01 — Three Needs lines still cite another roadmap's section without the section sign

The Needs lines of 2.3 (`GeometricTopology 4.6.1`, line 243), 7.3 (`QuantumEnvelopingAlgebras 5.3; QuantumGroupsAtRootsOfUnity 6.3`, line 488) and 8.1 (`QuantumEnvelopingAlgebras 3.3`, line 524) keep the bare form, while the rest of the README, including the new `SchurWeyl §9.1` of 4.1, writes the sign. Each names a single section, so no supplier edge is lost today; `§4.6.1`, `§5.3`, `§6.3`, `§3.3` would make them uniform.

## Questions for the author

- 5.1: is "At `q = 1`, `ζ = 1` this is the cellular basis of the Brauer algebra (Enyang–Goodman §6.3)" your comparison of their formulas (6.2) with §6.3.1? It looks right, but Enyang–Goodman do not state it and I did not compare the branching factors of their Theorem 5.7 term by term (carried over; the sentence is unchanged).

## Previous findings

- The previous report had no finding (R-numbered); nothing to carry.
- N01 (previous format note) — not repaired: the three Needs lines of 2.3, 7.3 and 8.1 are unchanged; written again as N01 above.

The change introduced no new problem: the names of the two-cup-cap diagram identities are gone from 4.1, its Needs line, the Scope table and the Tau Ceti contract consistently, and SchurWeyl §9.1 is named in each of those places for exactly the three relations the derivation starts from.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 4.1, "`s_ie_{i±1}e_i = s_{i±1}e_i` for both signs" | from `s_ie_{i+1}e_i = s_{i+1}e_i` times `e_{i+1}` on the right | left: `s_i(e_{i+1}e_ie_{i+1}) = s_ie_{i+1}`; right: `s_{i+1}e_ie_{i+1}`; reindex `j = i+1`: `s_je_{j−1}e_j = s_{j−1}e_j` | holds | none |
| 4.1, `s_is_{i±1}e_i = e_{i±1}e_i` and `e_is_{i±1}e_i = e_i` | substitute `s_{i±1}e_i = s_ie_{i±1}e_i` | `s_i·s_ie_{i±1}e_i = e_{i±1}e_i`; `e_i·s_ie_{i±1}e_i = e_ie_{i±1}e_i = e_i` | holds | none |
| 4.1, `e_ie_{i+1}s_i = e_is_{i+1}` | `n = 3`, points 1, 2, 3 | `s_1e_{2,3}s_1 = e_{1,3} = s_2e_{1,2}s_2`; `e_1s_1·e_{1,3} = e_1s_2e_1s_2 = e_1s_2` | holds | none |
| 4.1, `e_ie_{i±1}s_i = e_is_{i±1}`, then `e_is_{i±1}s_i = e_ie_{i±1}` | left-multiply by `e_{i+1}` | `e_{i+1}e_ie_{i+1}s_i = e_{i+1}s_i`; right: `e_{i+1}e_is_{i+1}`; reindexed gives the minus sign; `·s_i` gives the last | holds | none |
| 4.1, the map respects every relation of 1.1 at `λ = 1`, `z = 0` | the 14 constructors of `Rel`, `g_i⁻¹ ↦ s_i` | inverse pair, skein (`s − s = 0`), `e² = δe`, braid, three distant commutations, `eee`, `gge`, `egg`, `ge`, `eg`, `ege` with `λ⁻¹ = 1`: each is listed or derived | all covered | none |
| 4.1, bijectivity | surjection between free modules on `BrauerDiagram n` | generation by permutations and one cup-cap; rank `(2n−1)!!` on both sides: `3` at `n = 2`, `15` at `n = 3`; surjective endomorphism of a finite free module is injective | holds | none |
| 4.1 Check, `n = 3` | `e_1s_2e_1` | diagram: no closed loop, coefficient `1`; algebra: `e_1(s_1e_2e_1) = e_1e_2e_1 = e_1`; `λ⁻¹e_1` at `λ = 1` is `e_1` | agree | none |
| 8.1, added sentence on SchurWeyl §9.3 | hypotheses of §9.3 on main | infinite field, no characteristic restriction in the symplectic case, commutant of `Sp_(2l)` is the image of `B_k(−2l)` | sentence true | none |

The rows of the previous reviews stand for every untouched statement, as in the previous review, of `fee35e7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | SchurWeyl §9.1 | yes (main) | yes | its generator presentation lists `e_i e_(i±1) e_i = e_i`, `s_i e_(i+1) e_i = s_(i+1) e_i` and commutation at distance, for `e_i = TauCeti.capCup i (i+1)` over every commutative ring |
| 7.2 | QuantumEnvelopingAlgebras §§3.1, 4.1, 5.3 | yes (main) | yes | Needs line unchanged by the diff; §3.1 the integral form `U_A`, §4.1 the lattices `V_A(λ)`, §5.3 the modified algebra `U̇_A` |
| 7.2 | QuantumGroupsAtRootsOfUnity §§6.1–6.3 | yes (main) | yes | Needs line unchanged by the diff; §§6.1–6.2 based modules and their tensor products, §6.3 the filtration theorem through the canonical basis of `U̇` |
| 7.4 | QuantumGroupsAtRootsOfUnity §§1.3–1.5, 6.1–6.4, 8.1–8.2 | yes (main) | yes | Needs line unchanged by the diff; §§1.3–1.5 Weyl, dual Weyl and simple modules with the highest-weight structure, §6.4 base change, §§8.1–8.2 tilting modules |
| 8.1 | QuantumEnvelopingAlgebras 3.3 | yes | yes | unchanged citation, resolved in the earlier reviews |

- Library declarations opened at the pin (TauCeti/Algebra/BrauerAlgebra/Basic.lean and Generation.lean): `BrauerAlgebra.ofPerm` (an algebra map from the group algebra), `of_capCup_mul_of_capCup` (`e² = δ e`, `a ≠ b`), `of_permToBrauer_swap_mul_of_capCup`, `of_capCup_mul_of_permToBrauer_swap`, `of_permToBrauer_mul_of_capCup_mul_of_permToBrauer_inv` (`σ e_{a,b} σ⁻¹ = e_{σa,σb}`), `adjoin_insert_of_capCup_range_of_permToBrauer`, `finrank_eq_doubleFactorial`: 7, each as the README uses it.
- Cross-roadmap citations resolved on main: SchurWeyl §9.1 and §9.3 read; the open revision of SchurWeyl keeps both ids and states the same three relations.
- Source locators: the diff adds none; the sampled sections 7.2, 7.3, 7.4 and 8.1 change only by emphasis removed from Hu's theorem numbers and by the sentence on §9.3.
- Automatic checks: every check passed. Dependency check: `depcheck: 53 roadmaps, 182 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Nothing changed outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (six theorems). The diff changes one docstring; no signature changed.
- The pull request's text against this head: it names SchurWeyl §9.1 for the relations between two cup-caps, says that 4.1 takes the rest from Tau Ceti and derives the needed forms, and that §9.3 is cited and not stated; all three agree with the head. `metadata.toml` gains `core = true`, right for a roadmap in algebra.
- Ownership: the relations between two cup-caps have one roadmap owner (SchurWeyl §9.1) and are cited, not restated, here.

Overlap check: read SchurWeyl, SpidersAndWebs, CyclotomicHeckeAlgebras, QuantumTypeAWebs, TypeAHeckeAlgebras; SchurWeyl owns §9.1 (Brauer's relations) and §9.3 (the symplectic first fundamental theorem), cited here; TypeAHeckeAlgebras owns §1.2, cited; nothing else shared.

Source independence: changed passages only: 2 passages (the derivation of 4.1 and the contract for SchurWeyl) compared with SchurWeyl §9.1 and with no published source, since the diff adds no locator; none shared. The largest share is Hu, about 45 of about 90 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again (independent, as in the earlier reviews).

Research link: Layers 3, 5 and 7 are Morton–Wassermann's basis theorem, Enyang–Goodman's (2017) Murphy cellular basis and Hu's (2011) integral type C Schur–Weyl duality; Layer 8 recovers Dipper–Doty–Hu (2008) at `q = 1`. This line rests on the README's sources and on Hu §1 as read.

Scope: mainstream mathematics — the headline targets are stated in Enyang–Goodman, Algebr. Represent. Theory 20 (2017) 71–121 (Theorems 6.4, 6.15), and Hu, Represent. Theory 15 (2011) 1–62 (Theorems 1.4, 1.5, Corollary 1.6). Morton–Wassermann is an unpublished arXiv preprint whose basis theorem Enyang–Goodman restate as Theorem 6.4. Venues were verified on Crossref and arXiv. No cited author is the pull request's author.

## Not verifiable

- The items of the earlier reviews stand (Kauffman 1990, Birman–Wenzl, Murakami, Lusztig 29.1.1 and 29.2, Oehms, Kashiwara, Du–Parshall–Scott, Dipper–Doty–Hu, Enyang 2004, Chari–Pressley, Hayashi, Murphy 1995, Xi 2000): not opened; the diff touches none of their locators.

## Source issues

- none

## For the human reviewers

- none
