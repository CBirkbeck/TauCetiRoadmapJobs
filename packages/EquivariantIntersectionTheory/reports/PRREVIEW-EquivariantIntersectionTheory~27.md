# Review of EquivariantIntersectionTheory (pull request #6706 at bc395f8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 233 changed lines since `2eed295`. Changes are needed for one finding. The new §1.5 (descent of linearised invertible sheaves to the quotient by a finite group) holds up against Alper 2013, Theorem 10.3, and against the SchemeAndStackFoundations sections it cites, but it makes this roadmap a second owner of Kempf's descent lemma. ProjectiveModelsAndPeriodBoundsOnShimuraVarieties §9.1 already owns that lemma on main and does not cite §1.5: the revision of 9.1 that settles this exists only in #3027, yet the new list of downstream consumers already reports it. The 24 library declarations on the new `*In Tau Ceti:*` lines elaborate at the pin, and dropping the fifteen sorried restatements from `Suggested.lean` is correct. Two small corrections and two format notes remain, none blocking; nothing is left for a human to decide.

## R01 (P2) — With §1.5, this roadmap and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties both own Kempf's descent lemma for finite quotients, with no citation between them

Once this merges, main carries two independent plans of one theorem. The new sentence on downstream consumers (line 598) also says "ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, §§1.1 and 1.5", which is false at this head and on main.

In `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ProjectiveModelsAndPeriodBoundsOnShimuraVarieties/README.md`, on main and unchanged by this pull request, §9.1 (line 549) states the same descent: a Γ-linearised line bundle on an integral projective `k`-scheme in characteristic `0` descends along `X → X/Γ` when inertia acts trivially on the fibres. It has its own route (Hilbert 90 and averaging over inertia). Its scope (line 572) claims "Kempf's descent of a linearised line bundle to a quotient by a finite group (9.1)", and its Dependencies and supplier contract cite only §1.1 of this roadmap (lines 566, 604–606). Here, §1.5 states the more general theorem (`|G|` invertible in `k`, any projective `X`, condition at closed points), so 9.1 is a special case of it. The scope paragraph now claims it too (lines 605–606), and both Checks of §1.5 repeat those of 9.1. The revision that turns 9.1 into "Corollary of: EquivariantIntersectionTheory §1.5", with §1.5 in its *Needs:* and Dependencies, exists only at the head of #3027 (its §9.1, and its Layer 9 Dependencies at line 710).

This roadmap already supplies §1.1 to that one, so it is the right owner, and the citation has to come from 9.1. There are two ways to do it:
- carry #3027's revision of ProjectiveModelsAndPeriodBoundsOnShimuraVarieties §9.1 into this pull request: the statement stays, marked as a corollary of §1.5, with §1.5 in its *Needs:*, Dependencies and supplier contract;
- or leave §1.5, and the lines added with it, to the part of #3027 that revises that roadmap. Those lines are the Conventions 1 mention, the Layer 1 Dependencies, the scope clause and table cell, the supplier contracts for §§1.17, 1.22 and 1.23, the two references, the docstring entry, and the ProjectiveModelsAndPeriodBoundsOnShimuraVarieties entry among the downstream consumers.

Dropping only that entry from the consumers sentence would make the sentence true but would leave two owners.

## C01 — The docstring says 1.5 lacks a quotient of schemes by a finite group, which the pinned Tau Ceti constructs

`Suggested.lean`, line 22: "1.5 lacks in addition the quotient `X/G` of a projective scheme by a finite group (§1.17)". At the pin, `TauCeti/AlgebraicGeometry/Quotient/FiniteGroup/Glued/Basic.lean` defines `TauCeti.InvariantQuotient.quotient σ` for any finite group acting on a scheme. It also gives the projection `TauCeti.InvariantQuotient.projection σ hσ`, integral, surjective and categorical, under `TauCeti.InvariantQuotient.HasInvariantAffineCover σ`. The library proves that hypothesis only for affine `X` (`hasInvariantAffineCover_of_isAffine`) and for actions along an affine morphism. What 1.5 lacks is therefore the invariant affine cover of a projective scheme and the projectivity of `X/G`, not the quotient itself. The conclusion stands, since linearised invertible sheaves and `Stacks.QCoh` on the stack are absent. A clause such as "1.5 lacks in addition that a projective scheme has the invariant affine cover under which Tau Ceti's `TauCeti.InvariantQuotient.projection` is defined, and the projectivity of the quotient (§1.17)" would point an implementer to the right place.

## C02 — The record line of 0.5 omits the declaration that proves 0.5's own conclusion

Item 0.5 concludes that "the homogeneous unit degrees of `k[a₂, …, aₘ]_Δ` … are then `m (m − 1) ℤ` in characteristic `0`". At the pin, `TauCeti.homogeneousUnitDegrees_awayGrading_depressedDiscr` proves exactly that, over a domain with `2 ≠ 0` and `m ≥ 2` invertible (`TauCeti/RingTheory/Polynomial/Resultant/GenericDepressed/Units.lean`). For the Layer 0 example with weights `4, 6`, the same file has `TauCeti.homogeneousUnitDegrees_awayGrading_depressedDiscr_three_four_six` and `TauCeti.shiftClassGroupAwayGradingDepressedDiscrThreeFourSixEquiv`. The new line under 0.5 (line 207) names seven declarations but not the first, so a reader of the record would think that conclusion still open. Adding it to the line would complete the record.

## N01 — No Check of §1.5 tests the two hypotheses that make it true

This note is carried from the previous review. Both Checks still pass if the invertibility of `|G|` is dropped, or if "inertia group" is read as "stabiliser". Two Checks that would fail are:
- in characteristic `p`, `ℤ/p` acting on `ℙ¹` by `t ↦ t + 1` fixes only `∞`, where it acts trivially on the fibre of `O([∞])` (`s ↦ s/(1 + s)` has derivative `1`), yet that sheaf has degree `1 ∉ pℤ`;
- for `t ↦ −t` over a field with a non-square `a`, the closed point `t² = a` is fixed, but its inertia group is trivial.

## N02 — The docstring's opening sentence no longer describes the file

This note is carried from the previous review. Lines 8–11 say that the file "states the roadmap's headline theorems … each with `sorry`, together with the definitions their statements need", and line 13 says "No theorem is stated". The opening could say that the headline theorems would be stated here, and that none is at present.

## Previous findings

The previous review (of the same text at the head of #3027) had no finding.
- C01 (the description did not say that `Suggested.lean` loses its declarations): repaired. This description says "EquivariantIntersectionTheory states no theorem any more, because Tau Ceti now proves its Layer 0; its README names the declarations."
- C02 (the docstring called the quotient stack and `ChowGroup` lacking): repaired. Lines 21 and 25 name `CategoryTheory.Over.actionQuotient` and `TauCeti.AlgebraicGeometry.Chow.ChowGroup`. The new clause on line 22 is C01 above.
- N01 (Checks of §1.5): not repaired; written again as N01.
- N02 (docstring opening): not repaired; written again as N02.
- Why R01 is new: at #3027's head, ProjectiveModelsAndPeriodBoundsOnShimuraVarieties §9.1 cites §1.5 as a corollary. In this part that revision is absent.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5, descent iff inertia trivial on fibres at closed points | `{±1}` on `ℙ¹`, `t ↦ −t`; `O([0])`, `O(2[0])` | `O([0])`: `−1` on fibre at `0`, degree `1` odd, no descent; `O(2[0])`: `+1` at `0`, `∞`, equals `π^*O(1)` | both sides agree | none |
| 1.5, degenerate cases | `ℤ/2` trivial on `Spec k`; `ℤ/2` swapping `Spec k ⊔ Spec k`; `G = 1` | `Pic^G = {±1}`, only `+1` descends; free action: inertia trivial, every `L` descends; `G = 1`: vacuous, `π = id` | both sides agree | none |
| 1.5, inertia not stabiliser | closed point `t² = a`, `a` non-square, `t ↦ −t` | `g` fixes the point, acts on `κ(x) = k(√a)` by `√a ↦ −√a`; inertia trivial; two geometric points swapped, stabilisers trivial | statement's reading correct | N01 |
| 1.5, hypothesis `|G|` invertible | `ℤ/p` in char `p`, `t ↦ t + 1`, `O([∞])` | trivial action on fibre at `∞`; other inertia trivial; degree `1`, pull-backs have degree in `pℤ` | hypothesis needed and stated | N01 |
| 1.5 against Alper 2013, Def 10.1, Thm 10.3 | geometric point over closed `x` of `X` | stabiliser in `[X/G]` = `{g : gx = x, g|κ(x) = id}`; `κ(x)`-linear action on `L ⊗ κ(x)`; `[X/G]` noetherian; rank `1` preserved | source supports the iff | none |
| 1.5 route, good moduli space | Alper Rmk 4.2 (p. 2362), Ex 8.1 (p. 2380) | finite inertia; tame coarse space is cohomologically affine with `O_Y = φ_*O_X` | as cited | none |
| 1.5 against Drezet–Narasimhan Thm 2.3 | HAL author deposit | reductive `G`, integral `Y` over `ℂ`, good quotient, vector bundles, closed points with closed orbit, credited to Kempf | README's description exact | none |
| Conventions 1, "In 1.3, 1.5 and …" | finite constant `G`, projective `X` | `G` étale, smooth, affine, finite type; `X` separated, finite type | fits | none |
| 0.1 `*In Tau Ceti:*` (7 names) | `#check` at pin | `mem_homogeneousUnitDegrees_iff` under `GradedRing`; `eq_map_mulLeft_of_isUnit_mem`: `ℳ n = map (mulLeft u) (𝒜 (n − c))` | names and statements match | none |
| 0.2 `*In Tau Ceti:*` (3 names) | `#check`; zero ring; `k[ε]/(ε²)` | `LaurentPolynomial.isUnit_iff` needs `NoZeroDivisors` (Tau Ceti file); connected results need `PreconnectedSpace (PrimeSpectrum A)`; zero ring: `u = 0` works | parentheticals exact | none |
| 0.3 `*In Tau Ceti:*` (4 names) | `#check` | `isInternal_awayGrading : IsInternal (awayGrading 𝒜 hf)`; `awayGradingZeroEquiv : Away 𝒜 f ≃+* awayGrading 𝒜 hf 0` | as described | none |
| 0.4 `*In Tau Ceti:*` (3 names) | `#check`; `f = x²`; `f = xy`, weights `2, 3` | `of_prime` needs `Prime f`, `IsLeftRegular f` (automatic over a field); `x²`: group `ℤ`; `xy`: `⟨2, 3⟩ = ℤ` | covers README | none |
| 0.5 `*In Tau Ceti:*` (7 names) | `m = 2, 3`; char `2`, `3`, `5` | `−4X₀`; `−4X₀³ − 27X₁²`; char `2`, `m = 3`: `X₁²` not prime; char `3`: `−X₀³`; char `5` prime | hypotheses exact | C02 |
| Downstream consumers (line 598) | 7 roadmaps read on main | six entries match their citations; ProjectiveModelsAndPeriodBoundsOnShimuraVarieties cites §1.1 only, its 9.1 owns the descent | one entry false | R01 |
| Scope, "owns … the descent" (605–606) | ProjectiveModelsAndPeriodBoundsOnShimuraVarieties line 572 | both claim Kempf's descent for finite quotients; 9.1 is the char-`0` integral case of 1.5 | two owners | R01 |
| Docstring, Layers 1–3 not statable | library searched by object | linearised sheaves, `Stacks.QCoh`, equivariant Chow, moduli stacks absent; `InvariantQuotient.quotient` present | conclusion holds; one reason out of date | C01 |
| `Suggested.lean`, 15 declarations removed | 6 Tau Ceti files | every Layer 0 statement proved at the pin, no `sorry` in those files | removal follows record rule | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.5 | SchemeAndStackFoundations §1.17 | yes, on main | yes | `finiteGroupQuotient_projective`: Noetherian base, projective `Y`, finite `Γ`; `q` finite surjective, `O_{Y/Γ} = (q_*O_Y)^Γ`, orbits in `Γ`-stable affine opens |
| 1.5 | SchemeAndStackFoundations §1.22 | yes, on main | yes | `Stacks.QCoh`, `QCoh.presentationEquiv`, `QCoh.pushforward` for qcqs morphisms |
| 1.5 | SchemeAndStackFoundations §1.23 | yes, on main | yes | `finite_quotient_coarse` for `Spec A`; `IsTame` = exact coarse push-forward; `.geometric_fibres` |

- Downstream use: §1.5, 6 clauses: field `k`, finite constant `G`, `|G|` invertible → Conventions 1; action on projective `X` → SchemeAndStackFoundations §1.13; quotient `π` → §1.17; linearised invertible sheaf → 1.1; inertia group and fibre → stated in 1.5; `π^*N` with linearisation → 1.1 (pull-back), 1.4.
- Source locators checked against the text: 5. Alper 2013: Remark 4.2 p. 2362, Example 8.1 p. 2380, Theorem 10.3 p. 2386, in the published Numdam text, with numbering agreeing with arXiv:0804.2242v3. Drezet–Narasimhan 1989: §2, Théorème 2.3, in the authors' HAL deposit. Layer 0 cites no source; the rest of the seeded sample lies in untouched text.
- Library declarations opened at the pin: the 24 on the new `*In Tau Ceti:*` lines, all elaborated with `#check`. Also opened: `CategoryTheory.Over.actionQuotient`, `TauCeti.AlgebraicGeometry.Chow.ChowGroup`, `TauCeti.InvariantQuotient.quotient`, `.projection`, `.HasInvariantAffineCover`, and `TauCeti.homogeneousUnitDegrees_awayGrading_depressedDiscr` and its weight-`4, 6` companions (source read).
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§1.17, 1.22, 1.23 on main, and the supplier names `finiteGroupQuotient_projective`, `finite_quotient_coarse`, `IsTame`, `QCoh.pushforward` there. Seven citing roadmaps were read for the consumers list, and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties was read on main and at #3027's head. No other roadmap cites the Lean names that 0.2–0.4 drop or rename.
- Dependency check, verbatim: `depcheck: 37 roadmaps, 144 edges, 0 problem(s)`.
- Automatic checks at this head: all pass (only the note on the bare Mathlib import, never a finding). Elaboration of `Suggested.lean`: no error, no warning (it declares nothing). One-tactic probe: nothing to probe.
- Record check against the merge base: no heading, layer or item is removed; §1.5 is added. 0.2–0.4 rename or drop Lean names in prose but keep every statement.
- Ownership against open pull requests: checked by object with the open-roadmap search. The folder is identical at #3027's head; #5417 merges cleanly.

Overlap check: read VirtualFundamentalClassPartII, VirtualFundamentalClass, SchemeAndStackFoundations (main), WeightedBlowUps, and also ProjectiveModelsAndPeriodBoundsOnShimuraVarieties. Kempf's descent for finite quotients is claimed by both this roadmap (§1.5) and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties (9.1, on main), which is R01. The integral Edidin–Graham groups are owned here, as VirtualFundamentalClass states. WeightedBlowUps only consumes §§0.3, 1.1, 1.4 and 3.2. AlgebraicModuliForArithmeticGeometry §5.3 applies Alper's Theorem 10.3 to finite locally free algebras, a different object.

Source independence: changed passages only. 5 passages were compared with 2 sources (the statement of 1.5 with Alper's Definition 10.1 and Theorem 10.3; the route with Remark 4.2 and Example 8.1; the Drezet–Narasimhan description with its Théorème 2.3; the two Checks with Alper's Remark 10.4). No wording is shared beyond the mathematical terms. Largest share: Edidin–Graham 1998, 9 of about 29 source mentions in the layers. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layers 2–3 build the equivariant Chow groups of Edidin–Graham 1998, which Arsie–Vistoli 2004 and Edidin–Hu 2025 use for stacks of hyperelliptic curves, and they recover `Pic M_{1,1} = ℤ/12` (Mumford 1965; Fulton–Olsson 2010). §1.5 is the finite-group case of Alper 2013, Theorem 10.3, and of Kempf's lemma in Drezet–Narasimhan 1989. This rests on the README, Alper 2013 and Drezet–Narasimhan 1989.

## Not verifiable

- Drezet–Narasimhan 1989, printed page 63: the HAL deposit has its own pagination. Théorème 2.3 is on its p. 11, which matches journal p. 63 only if the deposit keeps the journal's page breaks; the journal page itself is behind a paywall.

## Source issues

- **Misprint** in Drezet–Narasimhan 1989 at Théorème 2.3 (HAL author deposit, p. 11): the source says the bundle named in the hypothesis is F, then that E descends; it should say F descends; affects nothing.

## For the human reviewers

- none
