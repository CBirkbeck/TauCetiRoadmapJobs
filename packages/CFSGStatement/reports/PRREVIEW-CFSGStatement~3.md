# Review of CFSGStatement (pull request #4172 at 1218a13)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f141f54`. The one changed line, the *Needs:* line of §3.1, now cites ReductiveGroups §9B.9. That is correct: this pull request gives the number §9B.9 to the ReductiveGroups subsection holding the special isogenies and the explicit short-root, symplectic and tripled-D₄ carriers that the comparisons of §3.1 use. Their exponents and signs agree with this README's conventions, and the new edge creates no cycle. There are no findings. There are four small corrections: the pull request's description reports changes to roadmaps this head does not touch, and three pointers in untouched supplier contracts name a declaration, a module or an item that is not there; one of these is the earlier review's module locator. There is one format note, also in untouched text, and nothing is left for the human reviewers.

## C01 — The description reports changes to roadmaps that this head does not touch

A reader of the description expects this pull request to carry, among others, "`AdelicAlgebraicGroups`: §1.6, the archimedean Lie-group statement", "`CotangentLagrangian`: §2.4", the BelyiMaps, FuchsianOrbifolds and KleinianGroups items, and the paragraph that begins "Every other roadmap (109 groups in 79 roadmaps …". At this head none of AdelicAlgebraicGroups, SymplecticGeometry/CotangentLagrangian, BelyiMaps, FuchsianOrbifolds, KleinianGroups, BanachSpaceTheory or TypeAHeckeAlgebras has any change. The pull request changes 42 files in 41 roadmap folders. The sentence "With them, no cycle remains among the stated needs of the tree" therefore describes more than this pull request does. The smallest repair would be either to drop those paragraphs or to say which pull request carries them. The entry that covers this folder ("Eighteen other READMEs: a citation follows the material it uses to its new number") is accurate.

## C02 — Untouched text: the supplier contracts (From Tau Ceti, lines 516–517) give the wrong module for the half-Frobenius datum map

An implementer who imports the named module to reach `TauCeti.SuzukiReeIndex.datumSteinberg` gets an unknown constant. At the pinned Tau Ceti, `TauCeti/GroupTheory/SpecificGroups/CFSG/Datum/Steinberg.lean` declares only `TauCeti.GraphTwistedIndex.datumSteinberg` and has no `SuzukiReeIndex` declaration at all. `TauCeti.SuzukiReeIndex.datumSteinberg` is defined in `TauCeti/GroupTheory/SpecificGroups/CFSG/HalfFrobenius.lean`, together with its square law `datumSteinberg_mul_self`. The fix is to keep `Datum/Steinberg.lean` for the graph-twisted map and name `HalfFrobenius.lean` for the half-Frobenius one. The earlier review raised this point and it is not yet repaired.

## C03 — Untouched text: the universe-transport theorem named at line 549 does not exist at the pin

The supplier contract names `TauCeti.exists_mulEquiv_of_forall_finite_isSimpleGroup_zero`, which the pinned Tau Ceti does not have, so the transport step of §6.1 points at nothing. `TauCeti/GroupTheory/SimpleGroupUniverse.lean` declares `TauCeti.exists_mulEquiv_of_forall_finite_isSimpleGroup`. That theorem transports a classification from any universe `Type x` to any `Type u`, and `TauCeti.classificationStatement_of_zero` applies it with `x = 0`. The fix is to name `TauCeti.exists_mulEquiv_of_forall_finite_isSimpleGroup`.

## C04 — Untouched text: the ReductiveGroups contract (lines 560–562) consumes an item, "The isomorphism theorem for pinned groups", that ReductiveGroups does not have

A reader who looks for that title in ReductiveGroups finds nothing, at the merge base or at this head. The statement it stands for, that an isomorphism of based root data induces a unique pinned isomorphism of the group schemes over `ℤ` (Conrad, Theorem 6.1.17), is ReductiveGroups §9B.3, "Pinned comparison". The fix is to cite §9B.3 for it. The same sentence could also say that "Points over an algebraically closed field", "Special isogenies in characteristics two and three" and "Explicit carriers with numbered symmetries" are §9B.9, the section that §3.1 now cites.

## N01 — Untouched text: lines 190 and 585 cite "(ree2021 line 133)", a line of a text extraction that no reader holds

The published locator, arXiv:2108.06291v2, §2.2, printed p. 4, already stands beside it in both places, so the parenthetical can go.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.1 *Needs:* (changed line 275): provider of the explicit carriers | ReductiveGroups at head: the 9B introduction against §9B.9 | Introduction: construction, base change, root maps. §9B.9: Sp₄ τ; G₂ in GL₇ over 𝔽₃; F₄ in GL₂₆ over 𝔽₂; tripled D₄ in GL₂₄ | Without §9B.9 the Suzuki, Ree and ³D₄ rows have no listed provider. The change is correct | None |
| §3.1 table dimensions against §9B.9 | Weight counts | G₂: 6 short roots + 1 zero weight = 7. F₄: 24 + 2 = 26. D₄: 8+8+8 = 24. Doubled E₆: 27+27 = 54 | Agree with GL₇, GL₂₆, GL₂₄, GL₅₄ | None |
| §3.1 exceptional rows: exponents of the §9B.9 carriers | Native G₂ `specialIsogenyExponent`, F₄ `isogenyExponent`, `SpStd` C₂ equations | G₂ (3,1), swapped; F₄ (1,1,2,2), reversed; C₂ (2,1), so B₂ (1,2) after the swap | Match README: G₂ m=1 gives (9,3), products 27; F₄ products 2 | None |
| §3.1 intertwining: signs of the model τ | Pinning theorems on positive and negative simple roots | Sign +1 on all simple root groups of G₂ (4), F₄ (8) and Sp₄ (4). ChevalleyGroups §7.1's torus-conjugation caveat is not triggered | Exact root equations consistent | None |
| §3.1 character direction through §9B.9 | B₂, p = 2, from γ′(τt) = γ(t)^(a_γ) | τ*(short) = long, τ*(long) = 2·short, so (τ*)² = 2 = Frob₂*. The reversed table also squares to 2 | README's "square law does not specify the map" holds | None |
| §2.2 Check, reversed exponents (cited by §3.1) | B₂ over 𝔽₈, s of order 7 | Correct table: −2 = −2. Reversed: −1 ≡ 6 against −4 ≡ 3 mod 7 | Negative control separates | None |
| Supply order of the new edge | §9B.9 *Needs:*: §§9B.1–9B.3, 9A, Layers 0, 2, 3 | None of them cites CFSGStatement. Dependency check: 51 roadmaps, 246 edges, 0 problems | No cycle, no upward edge | None |
| Record: merge base against head | 6 layers, 7 numbered sections | 0 removed, 0 retitled, 0 added; one line changed | Record kept | None |
| Other open pull requests changing this README | #4186, #4189, #4349, #4355, #4396 | The first three carry the identical line. #4355 and #4396 also rename C-ids to layers. §9B.9 exists at each ReductiveGroups head | Stacked on this one, no conflict | None |
| Headlines (`Suggested.lean`, unchanged) | Docstring: Layers 2–6 headlines not statable | 0 declarations. The C2 canonical point carrier is absent at the pin. Elaboration exit 0, no output | Unchanged by this diff | None |
| C02 | `TauCeti.SuzukiReeIndex.datumSteinberg` | Absent from `Datum/Steinberg.lean`; `CFSG/HalfFrobenius.lean:174`, namespace at line 92 | Wrong module | C02 |
| C03 | `…_isSimpleGroup_zero` | Absent at pin. `SimpleGroupUniverse.lean:47` has the universe-generic theorem; `Classification.lean:69` uses it with x = 0 | Wrong name | C03 |
| C04 | "The isomorphism theorem for pinned groups" | No such item at f141f54 or head. §9B.3 states the unique pinned isomorphism (Conrad 6.1.17) | Pointer wrong | C04 |

Earlier review, finding by finding:

| Earlier point | Passage at this head | Status |
| --- | --- | --- |
| Manifest of the two sources in the folder | Folder has README, Suggested, metadata, STATUS, PROGRESS | Not repaired. Not a folder defect: 0 of 1029 roadmap folders on main keep a manifest, which lives on the board |
| Exceptional datum map in the wrong module | Lines 516–517: "`Datum/Steinberg.lean` supplies `TauCeti.GraphTwistedIndex.datumSteinberg` and `TauCeti.SuzukiReeIndex.datumSteinberg`" | Not repaired; untouched → C02 |

- Literature locators: the changed text has none. Seven cross-roadmap citations of §3.1 were resolved at this head: ReductiveGroups 9A, 9B, §9B.9; ChevalleyGroups C4 (§4.4 "Points" via its C-id table), C5, C6, C7. ReductiveGroups §9B.3 was also checked, for C04.
- Library declarations opened at Tau Ceti `2fd255d`. In `Algebra/Lie`: `G2/ShortRoot/PrimeField/SpecialIsogeny.lean:142, 147, 380`; `F4/ShortRoot/Quotient/Pinning/Basic.lean:29, 33`; `F4/ShortRoot/PrimeField/QuotientSpecialIsogeny.lean:354`; `Symplectic/StandardCarrier/SpecialIsogeny.lean:146, 158, 186, 198`. In `GroupTheory`: `SimpleGroupUniverse.lean:47`; `SpecificGroups/CFSG/Classification.lean:41, 54, 67`; `CFSG/HalfFrobenius.lean:174`; `CFSG/Datum/Steinberg.lean:123`. All 42 distinct backticked `TauCeti.*` names of the README were searched; only the C03 name is absent.
- Automatic checks: the worker's checks all passed. Run by hand, every check is zero except the folder-scope check, which lists the 41 other folders this pull request owns. The diff outside those folders is empty.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. With no named declarations, the `#check @name` audit and the one-tactic probe have nothing to test.
- Dependency check output: `depcheck: 51 roadmaps, 246 edges, 0 problem(s)`.
- Ownership: the change adds no object, so ownership is as on main. Downstream-use check not run (incremental review).
- Overlap check: read CFSGBasicProperties (main; also at #4355 and #4396), FiniteTwoTransitiveGroups, SporadicOrders and ChevalleyGroups at this head. Nothing is shared. Finiteness and simplicity belong to CFSGBasicProperties, which this README cites as a consumer. The permutation models of FiniteTwoTransitiveGroups and SporadicOrders are other objects. ChevalleyGroups supplies C2–C7.

Source independence: 1 changed passage compared (changed passages only); it holds roadmap section ids and no source wording. Largest share: ree2021, 2 of 2 literature locators. Arrangement not compared, since no layer was added, removed or reordered.

Research link: the roadmap states CFSG uniformly through Steinberg endomorphisms of simply connected Chevalley groups and proves this statement equivalent to Tau Ceti's model-based one. Its half-Frobenius maps follow Radu (2021, arXiv:2108.06291, §2.2) on Suzuki–Ree groups and exceptional isogenies. This rests on the README's statement of purpose and on ree2021.

## Not verifiable

- none (the changed text cites no literature; every roadmap section and pinned declaration it relies on was opened)

## Source issues

- none

## For the human reviewers

- none
