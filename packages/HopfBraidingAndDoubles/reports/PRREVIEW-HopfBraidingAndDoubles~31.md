# Review of HopfBraidingAndDoubles (pull request #5469 at 1607c9c)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 19 lines changed since `d99c949`. The change re-points the order bound of §3.7 from FiniteGroupConjugacyAndCentralizers §0.1 to a Tau Ceti declaration, `TauCeti.natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le`, which does not exist in the pinned Tau Ceti, so the effective bound of §3.7 now rests on nothing that is stated anywhere: one finding (P1). Three small corrections and one format note, none blocking; the three remarks of the previous review are not repaired and are carried. One point is left for the human reviewers.

## R01 (P1) — The Tau Ceti declaration that §3.7 cites for Landau's bound does not exist at the pin, and no section states the bound any more

§3.7 proves `r(G)≤R ⇒ |G|≤R^(2^(R−1))` "by applying Landau's bound, Tau Ceti's `TauCeti.natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le`, with Q=R" (lines 437–439), and the name is repeated on the `*Needs:*` line (line 457) and under "From FiniteGroupConjugacyAndCentralizers" (line 620). An implementer who follows the `*Needs:*` line finds nothing: the pinned Tau Ceti (`9843f4f`, the commit `lake-manifest.json` names, the same on `main`) contains no declaration of that name. I searched every `.lean` file of the pinned package for the name and for its parts (`pow_two_pow_sub_one`, `natCard_conjClasses_le`), searched the history of that checkout for the string, and searched by object: the theorems there about `Nat.card (ConjClasses G)` count simple modules, real classes, classes of `Equiv.Perm`, `DihedralGroup` and `GL₂`; none bounds `Nat.card G` by the class number. Mathlib has only the class equation (`sum_conjClasses_card_eq_card`, `Mathlib/GroupTheory/ClassEquation.lean`).

At the head the previous review read, §3.7 took the bound from FiniteGroupConjugacyAndCentralizers §0.1, which stated it as a target. At this head that section also only names the same absent declaration ("this roadmap uses that theorem and does not prove the bound again"), and the only roadmap that states the bound as something to prove, QuasiHopfAlgebrasAndTwists §4.4 on `main`, is a consumer of this roadmap and cannot be cited from here. So the bound has no owner that §3.7 can use, and the finiteness theorem of §3.7, with its "each of order at most R^(2^(R−1))", inherits the gap.

The smallest repair: restore the three changed passages to cite a stated target. Either FiniteGroupConjugacyAndCentralizers §0.1 states `k(G)≤K ⇒ |G|≤K^(2^(K−1))` again as a target (from Mathlib's `sum_conjClasses_card_eq_card`) and §3.7 cites it as before, or §3.7 states the bound itself with that route. If the declaration has been added to Tau Ceti after the pinned commit, it can be named once the pin contains it; a roadmap is checked against the pin, and a name that is not there is not a supplier.

## C01 — The module docstring of `Suggested.lean` does not name the finite-group headlines as not statable

Not repaired from the previous review (`Suggested.lean` is unchanged). The Summary announces three results for a finite group G (the simple modules of the double of ℂG, the agreement of the CGR matrices with the categorical trace and twist, finiteness for bounded rank); none is stated in Lean, rightly, since the double has no carrier at the pin, but the docstring names only "The double D(H) and its braided centre equivalence". One sentence would do: the finite-group results of §§3.3–3.8 are not statable for the same reason.

## C02 — The description does not say how this change is ordered against the open revision that adds Layer 4

Not repaired. Pull request #6892 by the same author still conflicts with this one in `TauCetiRoadmap/HopfBraidingAndDoubles/README.md` (the Summary sentence and the place after §3.2), and the description names no order. Add one sentence, for instance "this change merges before the Layer 4 revision, which is then rebased onto it".

## C03 — The description says Tau Ceti "already proves" the order bound, which the pin does not bear out

"The class-number order bound is Landau's theorem, which Tau Ceti already proves as `TauCeti.natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le` for QuasiHopfAlgebrasAndTwists §4.4", and the §3.7 bullet "from Tau Ceti's Landau bound". The declaration is not in the pinned Tau Ceti (R01), and QuasiHopfAlgebrasAndTwists §4.4 on `main` carries no line naming a declaration that realises it: it reads "Prove the order bound … here from Mathlib's `sum_conjClasses_card_eq_card`". After the repair of R01 the paragraph "Shared order bound" should say which section states the bound.

## N01 — In the list of §3.8 the bare section numbers are the supplier's

Not repaired. "S₃ (§3.1), A₄ (§3.2), S₄ and S₅ (§3.3) … (§3.7)" (lines 465–475) cite sections of FiniteGroupConjugacyAndCentralizers, but only the first bullet says "there", and this README has sections of the same numbers on other subjects. A sentence before the list saying that all section numbers in it are the supplier's would remove the ambiguity.

## Previous findings

The previous review (at `d99c949`) had no finding. Its remarks at this head:

- C01 — not repaired: the docstring still names only "The double D(H) and its braided centre equivalence"; carried as C01.
- C02 — not repaired: the description is silent on the conflicting Layer 4 revision; carried as C02.
- N01 — not repaired: "S₃ (§3.1), A₄ (§3.2), S₄ and S₅ (§3.3)"; carried as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §3.7 effective bound `r(G)≤R ⇒ \|G\|≤R^(2^(R−1))` via Landau at Q=R | trivial group, R=1; C₂, R=4; S₃, R=8; S₃ at R=7 | r=1: 1 ≤ 1; r(C₂)=4: 2 ≤ 4⁸; r(S₃)=8, k=3: 6 ≤ 3⁴=81 ≤ 8^128; R=7 < r(S₃): hypothesis fails, nothing claimed; k ≤ r ≤ R and monotonicity of Q^(2^(Q−1)) give the step | true as mathematics; its cited provider is absent at the pin | R01 |
| §3.7 finiteness for `r(G)≤R` | R=1; R=4 | R=1: only the trivial group (r=1); R=4: groups with r ≤ 4 are 1 and C₂ (r(C₃)=9), both of order ≤ 4⁸ | true; order clause rests on the bound of R01 | R01 |
| Scope paragraph: FiniteGroupConjugacyAndCentralizers owns "the finiteness of the groups with bounded class number" | its §0.1 at this head | §0.1 states finiteness for `k(G)≤K` with members of order ≤ K^(2^(K−1)); K=2 gives 1 and C₂ | agrees with the supplier's text | none |

The rows of the previous review for the untouched statements stand as in that review, of `d99c949`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.7 | FiniteGroupConjugacyAndCentralizers §0.1 | yes, in this pull request | yes, for finiteness; no longer for the order bound | §0.1 now names the Tau Ceti declaration for the bound instead of stating it |
| 3.7 | Tau Ceti `TauCeti.natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le` | no, not at the pin | no | R01 |

- Library declarations checked at the pin: the cited Tau Ceti name (absent from the package's sources and from the history of the pinned checkout); `sum_conjClasses_card_eq_card` and `Group.sum_card_conj_classes_eq_card` (`Mathlib/GroupTheory/ClassEquation.lean`, present); Tau Ceti theorems on `Nat.card (ConjClasses G)` read by statement, none an order bound.
- Cross-roadmap citations resolved: FiniteGroupConjugacyAndCentralizers §§0.1 and 0.3 at this head; QuasiHopfAlgebrasAndTwists §4.4 on `main` (states the bound as its own target, cites this roadmap's §§3.1–3.2, so it is a consumer).
- Record against the merge base: no layer or item removed, retitled or renumbered; `Suggested.lean` and `metadata.toml` unchanged since `d99c949`; nothing changed outside the pull request's two folders and its fingerprint record. Fingerprint record: 13 units `editorial`, read as such by the check; the change since `d99c949` touches none of them (it lies in the new §3.7, the scope paragraph and the supplier contracts); kind correct.
- Dependency check: `depcheck: 169 roadmaps, 1168 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7883fe9c39d7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: two `sorry` warnings (lines 53 and 61), nothing else.
- Source locators: the change adds none; no seeded-sample locator falls in the changed passages.
- Pull request text against this head: C02 and C03.
- Filed text: none found.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, BraidedFusionAndModularData and FiniteGroupConjugacyAndCentralizers; the untwisted finite-group double is owned here, its 3-cocycle extension and the class-equation order bound as a stated target by QuasiHopfAlgebrasAndTwists §§4.3–4.4, the explicit groups, κ and finiteness for bounded class number by FiniteGroupConjugacyAndCentralizers; nothing is owned twice, and the order bound has no owner this roadmap can cite (R01).

Source independence: changed passages only; 3 passages compared with 0 sources (the change cites no source and adds no locator), none shared; largest share [CGR] as in the previous review; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: §§3.3–3.8 state the modular data of the Drinfeld double of a finite group as in Coste–Gannon–Ruelle (2000), inside the double and centre theory of Etingof–Gelaki–Nikshych–Ostrik (2015); rests on the README's sources and on [CGR] §2.2 and Theorem 2 as read.

Scope: mainstream mathematics — Coste–Gannon–Ruelle, Nucl. Phys. B 581 (2000) 679–717 (journal reference on its arXiv record, read at the earlier review) states the S/T formulas, the 33-group theorem and S-separation; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015 (imprint read in the text) states the double; no source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Whether a Tau Ceti commit later than the pinned one declares `TauCeti.natCard_le_pow_two_pow_sub_one_of_natCard_conjClasses_le`: only the pin was searched, as the review is held to it.
- [VL85], [VL86] (Israel J. Math. 51 and 56): paywalled; cited only in the literature remark of §3.8, on which no target depends.

## Source issues

- none

## For the human reviewers

- Scope of §3.8: it makes the ranks and S-separation of 33 named groups targets of a roadmap on Hopf doubles, resting on a new group-catalogue roadmap added by the same pull request. Whether such finite lists belong here is yours to decide.
