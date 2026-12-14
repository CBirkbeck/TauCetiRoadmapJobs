# Review of AlgebraicModuliForArithmeticGeometry (pull request #3027 at 96d16ca)

**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `f9436a3`. The change is the merge of `main`, which brought the section on flatness of the Picard space under the number 7.10.3, and the renumbering of this pull request's own section on relative representability of Picard sheaves from 7.10.3 to 7.10.6, with its citations; the renumbering is consistent everywhere and the description already says §7.10.6. No finding; one small correction and two format notes, none blocking, and nothing new for a human to decide.

## C01 — The description states no order against the other open pull request that appends to Layer 7

The pull request that closes the supplier gaps of the automorphic forms and representations roadmaps (#4856) appends §§7.10.4–7.10.5 after §7.10.3 at its head, and this head appends §7.10.6 at the same place, so the two READMEs conflict textually although the numbers no longer collide. A reader of either description cannot tell which is rebased on the other. One sentence in the description would do: "conflicts with #4856 in Layer 7 of AlgebraicModuliForArithmeticGeometry; whichever merges second places §7.10.6 after §§7.10.4–7.10.5". No citation needs to change.

## N01 — Untouched text: `AlgebraicGeometry.Scheme.Pullback` in the `*Needs:*` line of §7.6a is a namespace

Line 9333 cites Mathlib `AlgebraicGeometry.Scheme.Pullback`, which at the pin is a namespace, not a declaration. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used. Carried over; for a separate pull request.

## N02 — Two sentences on nefness name the pinned commit by its hash

The sentences of §9.10 (line 10105) and of the Tau Ceti contracts (line 10476) say "the Tau Ceti commit `f98bd9c` that `lake-manifest.json` pins". The hash is right today and goes out of date at the next change of the pin; "the pinned Tau Ceti" says the same without ageing.

## Previous findings

The previous report has no finding and no small correction; its three format notes are accounted for.

- N01 — not repaired: line 9333 still reads "Mathlib `AlgebraicGeometry.Scheme.Pullback`"; untouched text, written again as N01.
- N02 — repaired in part: the section is now "### 7.10.6 Relative representability of Picard sheaves along surjective proper morphisms"; `main` owns 7.10.3 and the other open pull request 7.10.4–7.10.5. The textual conflict remains (C01).
- N03 — not repaired: lines 10105 and 10476 still name the commit `f98bd9c`; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.6 (renumbered, text unchanged) | every occurrence of 7.10.3 and 7.10.6 at the head | heading line 9471; Downstream consumers line 10301 says §7.10.6; Part II cites §7.10.6 at lines 421, 423, 489, 643, in its §§2.1, 2.5 and Layer 2 Dependencies; no citation of the old number for this subject remains | Consistent; the text of the section is identical to the one the previous review read |
| §7.10.3 (text of `main`, brought by the merge) | genus-g curve; K3; supersingular Enriques in characteristic 2; relation count | `g = g − 0`; `0 ≠ 0 − 1 = −1`; `0 = 1 − 1` with `Pic^τ = α₂`; ring `Λ[[t_1..t_{h¹}]]/(f_1..f_r)`, `r ≤ h²`, fibre dimension `h¹ − h² ≥ h¹ − r` forces `r = h²` and a regular sequence | True; identical to `main`, not part of this pull request's change against its base |
| §7.10.3 against its source | Ekedahl–Hyland–Shepherd-Barron Proposition 4.2 | source: smooth proper, `h² = h¹ − b₁/2` on geometric fibres, Pic flat, quotient locally constant for projective f (`EHS12` lines 1369–1398, printed pp. 31–32) | README says where it differs (`dim Pic` for `b₁/2`, open `Pic^τ` for projective, étale for locally constant); agrees |
| Layer 7 Dependencies and supplier contracts, sentences on §7.10.3 | each named section | the seven sections exist with the cited subject (table below) | True |

The rows for the untouched statements stand as in the previous review, of `f9436a3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §1.14a | yes | yes | "Artin's bootstrap and fppf descent of algebraic spaces" |
| §7.10.3 | SchemeAndStackFoundations §4.1 | yes | yes | formally smooth morphisms and the lifting criterion |
| §7.10.3 | SchemeAndStackFoundations §4.4 | yes | yes | "Versality, hulls and Schlessinger's theorem" |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §1.10 | yes | yes | faithfully flat local `R→R'` with prescribed residue extension and `m_R R' = m_R'` |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §2.5 | yes | yes | hull `Λ[[X_1..X_d]]/(f_1..f_r)`, `d = dim T_F`, `r ≤ dim V` for a complete obstruction space V |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §3.3 | yes | yes | "a fibre nonzerodivisor lifts and its quotient is A-flat" for a finite module flat over A |
| §7.10.3 | AdicSpacesPartIII R2.1 | yes | yes | *adic-local-flatness-criterion*: flatness from flatness modulo powers of an ideal |
| §7.10.6 | none (Mathlib and §7.6.1 only) | – | – | `*Needs:*` line unchanged |

- **Source locators checked against the text:** 1 (Ekedahl–Hyland–Shepherd-Barron, Proposition 4.2 and its proof, `EHS12` lines 1369–1398). The locator of §7.10.6 (Kleiman, Theorem 4.18.5) was checked by the previous review and its text did not change.
- **Seeded sample.** None of the fifteen targets lies in a changed passage. The README flags no locator as unverified.
- **Library declarations opened at the pin:** none new; the change names no library declaration.
- **Cross-roadmap citations resolved:** 7 (table above), at this head; of the cited roadmaps the pull request changes only DeformationAndDerivedPatchingAlgebra, and not in §§1.10, 2.5 or 3.3.
- **Record.** Against the merge base: 0 headings removed, 3 added (7.10.6, 8.4, 9.12), 9 layers kept under their ids; `main`'s §7.10.3 is kept line for line; no Lean declaration added, removed or restated.
- **Automatic checks and elaboration.** The worker's run passed every check. Dependency check: `depcheck: 24 roadmaps, 104 edges, 0 problem(s)`; no UPWARD or CYCLE line. `Suggested.lean`, unchanged since `f9436a3`, elaborates with five `sorry` warnings (lines 51, 76, 90, 122, 134) and nothing else.
- **Changes outside the folder.** Every file the pull request changes against `main` lies under a roadmap folder that is the pull request's own.
- **Pull request text.** The description, read in full, says the roadmap "gains §8.4 … and §7.10.6 (pullback of Picard sheaves along a surjective morphism of proper schemes …), which Part II's §4.7, respectively §§2.1 and 2.5, cite"; this agrees with the head. Its other sentences on this roadmap (§9.12, the three glosses, the docstring) are unaffected by the change.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero; nothing shared. One other open pull request appends to the same layer under other numbers (C01).

Source independence: changed passages only; 1 passage compared with 1 source (Ekedahl–Hyland–Shepherd-Barron), none shared: the README's route by sections and hulls is not the source's argument, and no run of more than 3 consecutive words is shared. Arrangement not compared: no layer added, removed or reordered.

Research link: §9.12 is Ein and Lazarsfeld's global division theorem (1999), the algebraic Skoda theorem behind their geometric effective Nullstellensatz; §7.10.6 is the Grothendieck–Raynaud relative representability behind Murre–Oort's Picard scheme of a proper variety (Kleiman 2005); §8.4 is the Hilbert space of the Stacks project. Rests on the README and the sources read.

## Not verifiable

- Raynaud's proof of the theorem of §7.10.6 (Kleiman's reference [Ra71], an exposé of SGA 6, Springer Lecture Notes 225): no legal copy found; only Kleiman's statement and attribution were read, by the previous review.
- Lazarsfeld 2004, *Positivity in Algebraic Geometry II*, §9.6 (secondary locator of §9.12): a paywalled book, recorded as uncertified; not read.

## Source issues

- none

## For the human reviewers

- The decision on sections of the family that a general roadmap states in full was applied: §9.12 states Ein–Lazarsfeld's theorem in full, and MultiplierIdealsOfPairsAndPointSeparation 9.12 cites it on a `*Corollary of:*` line.
