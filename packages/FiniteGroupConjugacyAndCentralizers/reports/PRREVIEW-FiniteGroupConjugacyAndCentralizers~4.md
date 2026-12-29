# Review of FiniteGroupConjugacyAndCentralizers (pull request #5469 at df1662d)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the 40 changed lines introduce no new defect. The product-centralizer identity of §0.2 is now cited from Mathlib as an input, and the added Mathlib citations for the even dihedral centre and the A₇ splitting test in §1.2 say what the pinned declarations state. There is one small correction (a clause of the description) and no format note; the unread source locators remain for a human, as before.

## C01 — The description still says Layer 0 proves the centralizer formula for direct products.

The description's Layer 0 bullet says it "proves … reusable class/centralizer formulas for direct products, inversion extensions, fixed-point-free semidirect products, and dihedral and generalized quaternion groups (§0.2)". At this head §0.2 case 1 takes both the product classes (Tau Ceti's `ConjClasses.prodEquiv`, `ConjClasses.natCard_prod`) and the product centralizer (Mathlib's `Set.centralizer_prod`) as inputs and proves only `κ(G×H)=κ(G)κ(H)`; likewise the centre of the even dihedral group and the parity test of §1.2 are now Mathlib inputs. A sentence that would be right: "for direct products it proves `κ(G×H)=κ(G)κ(H)` from the library's product-class and product-centralizer identities", with a clause naming the Mathlib inputs added in §§0.2 and 1.2.

## Previous findings

- R01 — repaired: §0.2 case 1 now reads "The centralizer identity `C_(G×H)(g,h)=C_G(g)×C_H(h)` is an input, not a target: it is the singleton case of Mathlib's `Set.centralizer_prod`"; the *Needs:* line and the Mathlib supplier contract name it; `κ(G×H)=κ(G)κ(H)` stays a target.

## Verified sound

| Statement | Instances tried | Computed side | Stated side | Result; change |
|---|---|---|---|---|
| §0.2 case 1: product centralizer as the singleton case of `Set.centralizer_prod` | arbitrary groups G, H, elements g, h (elaborated at the pin); S₃×S₃, two transpositions | subgroup identity proved from the cited theorem with `SetLike.coe_injective` and `Set.singleton_prod_singleton`; order 2·2=4 | "singleton case … `Subgroup.centralizer` form follows by" those two names | agree; none |
| §0.2 case 1: κ(G×H)=κ(G)κ(H) from the inputs | C₂×S₃; S₃×S₃ | 32; 64 | 4·8; 8² | agree; none |
| §0.2 even dihedral: first two centralizers from `DihedralGroup.center_eq_closure_of_even_ne_two` | even n≠2 (elaborated: centralizer of `r(n/2)` is ⊤); n=2; n=4 | centre = powers of `r(n/2)`; n=2 gives V₄, abelian, 0 rotation classes; n=4 centre of order 2 | "the center is `⟨a^(n/2)⟩`; at `n=2` the group is abelian" | agree; none |
| §0.2 even dihedral κ | n=2, 4, 12 | 16, 22, 86 | n²/2+14 = 16, 22, 86 | agree; none |
| §1.2 parity test via `Equiv.Perm.centralizer_le_alternating_iff` | the eight even cycle types of 7 | condition (all cycles odd, 7 ≤ sum+1, multiplicities ≤1): 1⁷ fails (sum 0), 2²1³ fails, 3·1⁴ fails (3+1<7), 3²·1 fails (multiplicity 2), 3·2² fails, 4·2·1 fails, 5·1² fails (5+1<7), 7 holds | "among the displayed types holds only for 7" | agree; none |
| §1.2 non-splitting via `alternatingGroup.isConj_of` | types with ≥2 fixed points: 1⁷, 2²1³, 3·1⁴, 5·1² | support 0, 4, 3, 5; each +2 ≤ 7 | "For the types with at least two fixed points … gives the non-splitting directly" | agree; none |
| §1.2 centralizer orders via `Equiv.Perm.nat_card_centralizer` | type 3² (elaborated); 7; 2²1³ | (7−6)!·9·2!=18; 0!·7·1=7; 3!·4·2!=48 | S₇-centralizers of orders 18, 7, 48 (A₇ halves 9, 7, 24; class sizes 280, 360+360, 105) | agree; none |

The rows of the previous review for the untouched statements stand as in the previous review, of `6c4a992`.

- Library declarations opened at the pin (7): `Set.centralizer_prod` (`Mathlib/Algebra/Group/Center.lean`), `Set.singleton_prod_singleton` (`Mathlib/Data/Set/Prod.lean`), `DihedralGroup.center_eq_closure_of_even_ne_two` (`Mathlib/GroupTheory/SpecificGroups/Dihedral.lean`), `Equiv.Perm.nat_card_centralizer` and `Equiv.Perm.card_isConj_eq` (`Mathlib/GroupTheory/Perm/Centralizer.lean`), `Equiv.Perm.centralizer_le_alternating_iff` (`Mathlib/GroupTheory/SpecificGroups/Alternating/Centralizer.lean`), `alternatingGroup.isConj_of` (`Mathlib/GroupTheory/SpecificGroups/Alternating.lean`). Each exists under the namespace and in the file the README gives, with the hypotheses the README states (nonempty sets; even n≠2; support+2 ≤ card).
- Source locators: the diff adds or changes none; the seeded sample falls outside the changed passages except §§0.2 and 1.2, whose changed sentences cite the library only.
- Cross-roadmap citations: the changed *Needs:* line of §0.2 keeps CharacterTheory §8.1 (table below); §1.2 cites only Mathlib.
- Automatic checks rerun at this head: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; `sections: 0 finding(s) against db419a78e7ac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; the targeted build passed; no supplier gap; no change outside the pull request's own folders and its fingerprint record; no unit of this folder changes fingerprint.
- Lean: `Suggested.lean` is unchanged since `6c4a992`; direct elaboration gives 25 `sorry` warnings and nothing else. Scratch probes of the product-centralizer specialization, the dihedral centralizer of `r(n/2)` and the order 18 of the 3² centralizer elaborated.
- PR text: read against this head; one out-of-date clause (C01). Title, new-roadmap statement, suppliers and Lean endpoints agree with the head.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | CharacterTheory §8.1 | main, `TauCetiRoadmap/RepresentationTheory/CharacterTheory/README.md` | yes | Frobenius complement for case 3; citation unchanged by the diff |

Overlap check: read GlaubermanZStar, FiniteTwoTransitiveGroups, OddOrderTheorem (and PrimitiveGroupSocles among the open ones) as in the previous review; nothing shared. The diff moves three objects to their library owners: the product centralizer, the even dihedral centre and the centralizer parity criterion belong to Mathlib and are cited.

Source independence: changed passages only — 3 passages compared (§0.2 case 1, §0.2 case 5, §1.2 splitting paragraph); they cite library declarations and no source, none shared; largest share VLsocle86, eight of 27 locators, its text and contents unreadable as before; no layer added, removed or reordered.

Research link: the centralizer sum and explicit low-rank groups serve Drinfeld-double simple modules and finite-group modular data in Coste–Gannon–Ruelle (2000), equation (2.25) and Theorem 2. The M(9) model is a member of the sharply three-transitive family studied by Pavlíková–Širáň (2022). These connections appear in the source texts and the stated downstream consumers.

Scope: mainstream mathematics — finite-group theory: CGR, [Nuclear Physics B 581 (2000)](https://www.sciencedirect.com/science/article/pii/S0550321300002856); PS20, [Communications in Algebra 50 (2022)](https://www.tandfonline.com/doi/full/10.1080/00927872.2022.2057505); Landau, [Mathematische Annalen 56 (1903)](https://www.cambridge.org/core/books/abs/essays-in-classical-number-theory/bibliography/83E9389F8C301AAB5DCE0F2EE23E58D0); Vera López, [Padova 73 (1985)](https://www.numdam.org/item/RSMUP_1985__73__209_0/), [Rev. R. Acad. Cienc. 80 (1986)](https://eudml.org/doc/42759). Venues verified through publisher records/bibliography, Numdam and EuDML.

## Filed text

Filed text: none found.

## Not verifiable

- Landau03, printed pp. 674–676; Landauer, printed p. 3 and Table I; VLsocle86, Theorems 1–4 and Lemma 4; VLproperties86, Theorem 2 and Corollary; VLnil85, Example 1(b) and Theorem 2 (formulas lost in extraction); VL85 and VL86: unread as in the previous review; the diff touches none of these citations.

Automatic checks set aside as false positives: the process-word scan's six occurrences of “catalogue” name the mathematical collection of finite groups, not workflow history.

## Source issues

- none

## For the human reviewers

- VLsocle86 is the most-cited source, but only its bibliographic record was readable. Its wording and arrangement could not be checked against Layer 3; the reported theorem locators also remain uncertified.
- The Landau03 and Landauer page locators and the reported Vera López classification passages remain unverified. Their mathematical model computations were checked independently; access to the cited texts would settle the remaining source questions.
