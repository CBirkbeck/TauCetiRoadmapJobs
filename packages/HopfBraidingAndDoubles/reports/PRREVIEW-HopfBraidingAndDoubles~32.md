# Review of HopfBraidingAndDoubles (pull request #5469 at 6c4a992)
**Verdict:** accepted

**Summary.** An incremental re-review of the 37 lines changed since `1607c9c`. The one finding of the previous review is repaired: §3.7 again takes the order bound `k(G)≤K ⇒ |G|≤K^(2^(K−1))` from FiniteGroupConjugacyAndCentralizers §0.1, which at this head states it as a target with its class-equation route, and no absent Tau Ceti declaration is cited any more. The three small corrections and the format note of the previous review are repaired as well, and the changed passages introduce no new problem: no finding, no small correction, no format note. One point is left for the human reviewers.

## Previous findings

- R01 — repaired: §3.7 reads "by applying the class-number order bound of FiniteGroupConjugacyAndCentralizers §0.1 at K=R"; that section now opens "For every integer `K≥1` prove Landau's bound"; the absent declaration is named nowhere in the folder.
- C01 — repaired: the module docstring now says "the finite-group results of README 3.3–3.8 are not stated … all statements about modules over D(ℂG), which has no carrier at the pin".
- C02 — repaired: the description's paragraph "Merge order with #6892" says this change merges first and the Layer 4 revision is rebased onto it.
- C03 — repaired: the description's "Shared order bound" says the bound is a target of FiniteGroupConjugacyAndCentralizers §0.1 alone and "No Tau Ceti declaration is cited for the bound".
- N01 — repaired: before the list of §3.8, "Every section number in this list refers to FiniteGroupConjugacyAndCentralizers, not to this roadmap".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §3.7 effective bound `r(G)≤R ⇒ \|G\|≤R^(2^(R−1))` from the supplier's §0.1 at K=R | trivial group, R=1; C₂, R=4; S₃, R=8 and R=7; C₃, R=9 | R=1: 1 ≤ 1^(2⁰)=1; r(C₂)=4, k=2: 2 ≤ 2²=4 ≤ 4⁸; r(S₃)=3+3+2=8, k=3: 6 ≤ 3⁴=81 ≤ 8^128; R=7<8: hypothesis fails; r(C₃)=9: 3 ≤ 81 | true; k(G)≤r(G)≤R meets the hypothesis `k(G)≤K` of §0.1 at K=R directly | none |
| §3.7 finiteness for `r(G)≤R` from the supplier's finiteness theorem | R=1; R=4 | R=1: trivial group only; R=4: 1 and C₂ (r=1, 4; r(C₃)=9), a subfamily of the K=4 family, orders ≤ 4⁸ | true; a subfamily of a finite family of pairwise nonisomorphic groups | none |
| Supplier §0.1, the bound as now stated (used by §3.7) | K=1, 2, 3; route step `d_j≤(k−j+1)P_j` on S₃ | B₁=1 (trivial group); B₂=4 ≥ 2; B₃=81 ≥ 6; S₃: d=(2,3,6), 1/2+1/3+1/6=1; d₂=3 ≤ 2·2, d₃=6 ≤ 1·6 | true; route consistent | none |
| §3.8 list, section numbers now declared the supplier's | S₃ (§3.1), abelian (§2.1), PSL₂(F₇) (§1.1), SL₂(F₃) (§3.7) | supplier headings: Layer 1 simple, Layer 2 abelian and nilpotent, Layer 3 nonsimple nonabelian; its `Suggested.lean` gives κ(PSL₂(F₇))=32, κ(SL₂(F₃))=42, both ≤ 50 | agrees | none |
| Scope paragraph: the supplier owns "the class-number order bound" | supplier's scope section at this head | "It owns the class-number order bound and the finiteness theorem of §0.1" | agrees | none |

The rows of the earlier reviews for the untouched statements stand as in the previous review, of `1607c9c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.7 | FiniteGroupConjugacyAndCentralizers §0.1 | yes, in this pull request | yes: the bound `k(G)≤K ⇒ \|G\|≤K^(2^(K−1))` for every K≥1 and the finiteness theorem, both as targets | used at K=R with k(G)≤r(G) |
| 3.8 | FiniteGroupConjugacyAndCentralizers §§0.3, 1.1, 1.3, 2.1, 2.2, 3.1–3.4, 3.7 | yes, in this pull request | yes: `κ≤50 ⇒ k≤9` (§0.3) and the models with their values of κ | the `*Needs:*` line is unchanged; only the prose around the list changed |

- Library declarations checked at the pin (Tau Ceti `9843f4f`): `natCard_le_pow_two_pow_sub_one…` occurs nowhere in the package and is no longer cited by this folder; `TauCeti.card_conjClasses_dihedralGroup_even`, which the supplier now cites, is in `TauCeti/GroupTheory/SpecificGroups/Dihedral/Basic.lean`.
- Cross-roadmap citations resolved: FiniteGroupConjugacyAndCentralizers §§0.1 and 0.3 at this head; QuasiHopfAlgebrasAndTwists §4.4 at this head now cites the same §0.1 and this roadmap's §3.7, so it stays a consumer and the bound has one owner.
- Record against the merge base: no layer or item removed, retitled or renumbered; no Lean declaration added or removed; nothing changed outside the pull request's three folders and its fingerprint record. Fingerprint record: the 13 units of this roadmap are `editorial` and read as such; the change since `1607c9c` touches none of them; kind correct.
- Dependency check: `depcheck: 169 roadmaps, 1168 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against db419a78e7ac (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings (lines 58 and 66), nothing else; only the docstring changed.
- Source locators: the change adds none. In the sampled §3.8, [CGR] Theorem 2 on printed p. 13 confirmed (CGR line 593, page foot 13 at line 613).
- Pull request text against this head: title and description agree with it (§3.7 from §0.1, the shared order bound, the order against the Layer 4 revision).
- Filed text: none found.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, BraidedFusionAndModularData and FiniteGroupConjugacyAndCentralizers; the untwisted finite-group double is owned here, its 3-cocycle extension by QuasiHopfAlgebrasAndTwists §§4.3–4.4, the explicit groups, κ, the class-number order bound and finiteness for bounded class number by FiniteGroupConjugacyAndCentralizers; nothing is owned twice.

Source independence: changed passages only; 4 passages compared with 1 source ([CGR] at Theorem 2), none shared; largest share [CGR] as in the previous review; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §§3.3–3.8 state the modular data of the Drinfeld double of a finite group as in Coste–Gannon–Ruelle (2000), inside the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 and Theorem 2 as read.

Scope: mainstream mathematics — Coste–Gannon–Ruelle, Nucl. Phys. B 581 (2000) 679–717 (journal reference on its arXiv record, read at the earlier review) states the S/T formulas, the 33-group theorem and S-separation; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015 (imprint read in the text) states the double; no source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- [VL85], [VL86] (Israel J. Math. 51 and 56): paywalled; cited only in the literature remark of §3.8, on which no target depends.

## Source issues

- none

## For the human reviewers

- Scope of §3.8: it makes the ranks and S-separation of 33 named groups targets of a roadmap on Hopf doubles, resting on a new group-catalogue roadmap added by the same pull request. Whether such finite lists belong here is yours to decide.
