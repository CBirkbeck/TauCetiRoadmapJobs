# Review of EquivariantIntersectionTheory (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 228 changed lines since `0d4c554`. Accepted, with no finding: the new §1.5 was checked against Alper 2013 in its published text and against the supplier sections it cites, the 24 library declarations named on the new `*In Tau Ceti:*` lines of Layer 0 were all elaborated at the pin, and the new list of downstream consumers was checked roadmap by roadmap. Two small corrections and two format notes remain, none blocking; nothing is left for a human to decide.

## C01 — The description does not say that this roadmap's `Suggested.lean` loses all fifteen declarations

A reader of the description learns of this folder only that §1.5 is added ("in EquivariantIntersectionTheory §1.5 for a finite group of order invertible in the base field acting on a projective scheme, and for invertible sheaves"). The head also removes every declaration of `TauCetiRoadmap/EquivariantIntersectionTheory/Suggested.lean` (nine theorems and six definitions of Layer 0), names on `*In Tau Ceti:*` lines of 0.1–0.5 the library declarations that realise them, and replaces the sentence "No roadmap on main cites this one" by the list of consumers. The description says the like for DiamondsAndVStacks; one sentence would do here: "EquivariantIntersectionTheory also names, on `*In Tau Ceti:*` lines, the pinned Tau Ceti declarations that prove Layer 0 (0.1–0.5), drops their fifteen restatements from its `Suggested.lean`, which now states no theorem, and lists its downstream consumers."

## C02 — The `Suggested.lean` docstring says two carriers are lacking which the pinned Tau Ceti has

The docstring gives, as part of the reason Layers 1–3 are not statable, that they lack "the quotient stacks `actionQuotient G X` (§1.21)" and "the Chow groups `ChowGroup κ X k`". At the pin the library declares `CategoryTheory.Over.actionQuotient` (the fppf quotient stack of an action, `TauCeti/AlgebraicGeometry/Stack/ActionQuotient.lean`) and `TauCeti.AlgebraicGeometry.Chow.ChowGroup` (`TauCeti/AlgebraicGeometry/Chow/Basic.lean`, with flat pullback, pushforward and localisation beside it), so an implementer who trusts the docstring would look for neither.

The conclusion stands: I found at the pin no linearised invertible sheaves, no quasi-coherent modules or Picard group on a stack, no equivariant Chow groups and no moduli stacks of curves, and none of these is a simple definition. The smallest change is to name what is still missing: for Layer 1, linearised invertible sheaves and `Stacks.QCoh` on the quotient stack (the stack itself being in the library); for Layer 2, the mixed spaces `X ×^G U` and the equivariant groups built on the library's `ChowGroup`, with Chern classes and Gysin maps.

## N01 — No Check of §1.5 tests the two hypotheses that make it true

Carried from the previous review. Both Checks still pass if the invertibility of `|G|` is dropped or "inertia group" is read as "stabiliser". Two that would fail: in characteristic `p`, `ℤ/p` on `ℙ¹` by `t ↦ t + 1` has no fixed point but `∞`, where it acts trivially on the fibre of `O([∞])` (in `s = 1/t`, `s ↦ s/(1 + s)` has derivative `1`), yet that sheaf has degree `1 ∉ pℤ`; and for `t ↦ −t` over a field with a non-square `a`, the closed point `t² = a` is fixed with trivial inertia group.

## N02 — The docstring's opening sentence no longer describes the file

`Suggested.lean` opens "This file states the roadmap's headline theorems against the pinned Mathlib, each with `sorry`, together with the definitions their statements need", and the next paragraph says "No theorem is stated". The first sentence could say that the file is where the headline theorems would be stated and that none is at present.

## Previous findings

The previous review had no finding (R); its small corrections and format note are accounted for here.

- C01 (the pinned Tau Ceti proves the nine Layer 0 statements) — repaired: 0.1–0.5 each carry a line `*In Tau Ceti:*` (for 0.5, "`TauCeti.depressedDiscr_prime` (over a domain with `2 ≠ 0` and `m` invertible)"), every statement stays, and `Suggested.lean` reads "No theorem is stated: Tau Ceti proves those of Layer 0".
- C02 (Downstream sentence) — repaired: the section now reads "AbelianSchemesAndArithmeticModuli uses §§1.1 and 1.4; GroupSchemesOverABase, §§1.1 and 1.3; …", and each entry agrees with the citing roadmap.
- N01 (Checks of §1.5) — not repaired: the two Checks are unchanged; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5, descent iff inertia acts trivially on fibres at closed points | `{±1}` on `ℙ¹`, `t ↦ −t`, `O([0])` and `O(2[0])`; `ℤ/2` on `Spec k`; closed point `t² = a`, `a` non-square | `O([0])`: `−1` on the fibre at `0`, degree `1` odd, no descent; `O(2[0])`: `+1` at `0`, `∞`, equals `π^*O(1)`; `Spec k`: `Pic^G = {±1}`, only `+1` descends; `t² = a`: inertia trivial | both sides agree in each instance | none |
| 1.5 against Alper 2013, Definition 10.1 and Theorem 10.3 | geometric point `x̄` over closed `x`; `[X/G]` of finite type over `k` | stabiliser of `x̄` in `[X/G]` is `{g : gx = x, g = 1 on κ(x)}`; action on `L ⊗ κ(x)` is `κ(x)`-linear; `[X/G]` locally noetherian; pull-back is an equivalence onto bundles with trivial stabiliser action | the source supports "if and only if" | none |
| 1.5, good moduli space | `|G|` invertible; `ℤ/p` in characteristic `p`, `t ↦ t + 1` on `ℙ¹`, `O([∞])` | subgroups of `G` linearly reductive, so tame; Remark 4.2 and Example 8.1: tame coarse space is a good moduli space; without invertibility: trivial fibre action, degree `1 ∉ pℤ` | hypothesis used and sufficient | N01 |
| Conventions 1, "In 1.3, 1.5 and in Layers 2 and 3" | finite constant group over `k` | étale, so smooth, affine, of finite type; `X` projective is separated of finite type | 1.5 fits the convention | none |
| 0.1 `*In Tau Ceti:*` | 7 names elaborated | `mem_homogeneousUnitDegrees_iff`: `d ∈ … ↔ ∃ u : Aˣ, ↑u ∈ 𝒜 d` under `GradedRing`; `eq_map_mulLeft_of_isUnit_mem`: `ℳ n = (𝒜 (n − c)).map (mulLeft u)` | library states the README's statements, more generally | none |
| 0.2 `*In Tau Ceti:*` | 3 names elaborated; `k[ε]/(ε²)` | `LaurentPolynomial.isUnit_iff` needs `NoZeroDivisors`; connected-spectrum theorems need `PreconnectedSpace (PrimeSpectrum A)`; `(1 + εt)(1 − εt) = 1` | the two parenthetical hypotheses are the library's | none |
| 0.3 `*In Tau Ceti:*` | 4 names elaborated | `isInternal_awayGrading : IsInternal (awayGrading 𝒜 hf)`; `awayGradingZeroEquiv : HomogeneousLocalization.Away 𝒜 f ≃+* awayGrading 𝒜 hf 0` | as described; the comparison with the nonnegative interface is not claimed | none |
| 0.4 `*In Tau Ceti:*` | 3 names elaborated; `f = x²`, `f = xy` weights `2, 3` | `… = ⊥`; `Prime f → IsLeftRegular f → … = zmultiples e`; product form gives `closure (d '' t)`; `x²`: unit `x` of degree `1`; `xy`: `⟨2, 3⟩ = ℤ` | library covers a field, where `f ≠ 0` is regular | none |
| 0.5 `*In Tau Ceti:*` | 7 names elaborated; `m = 2, 3`; characteristic `3`, `5` | `depressedDiscr R 2 = −4 X₀`, `R 3 = −4 X₀³ − 27 X₁²`; weight `m(m − 1)`: `2`, `6`; prime needs domain, `2 ≠ 0`, `m` a unit: fails for `m = 3` in characteristic `3` (`−a₂³`), holds in characteristic `5` | README's note on the hypotheses is exact | none |
| Downstream consumers | 7 roadmaps opened | each named roadmap cites the sections listed (StableReductionPartII: §§1.4, 2.1, 2.2, 2.4; MotivicStructuresInModuliOfCurves: §§2.1–2.3, 3.3; ProjectiveModelsAndPeriodBoundsOnShimuraVarieties: §§1.1, 1.5) | true | none |
| Docstring: Layers 1–3 not statable | library searched by object | quotient stack and `ChowGroup` present; linearised sheaves, `Stacks.QCoh`, Picard group of a stack, equivariant Chow groups, `Mbar` absent | conclusion holds, two reasons out of date | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.5 | SchemeAndStackFoundations §1.17 | yes, on main | yes | `finiteGroupQuotient_projective`: Noetherian base, projective `Y`, finite `Γ`; `q` finite surjective, `O_{Y/Γ} = (q_*O_Y)^Γ`, orbits in `Γ`-stable affine opens |
| 1.5 | SchemeAndStackFoundations §1.22 | yes, on main | yes | `Stacks.QCoh`, `QCoh.presentationEquiv`, `QCoh.pushforward` |
| 1.5 | SchemeAndStackFoundations §1.23 | yes, on main | yes | `finite_quotient_coarse` for `Spec A`, `IsTame` as exactness of the push-forward, `.geometric_fibres` |
| 0.3 | AlgebraicVectorBundles L2A | yes, on main | yes | untouched citation; the change adds only the record line |

- Downstream use: §1.5, 6 clauses: field `k` and finite constant `G` with `|G|` invertible → Conventions 1; projective `X` with action → SchemeAndStackFoundations §1.13; quotient `π : X → X/G` → §1.17; `G`-linearised invertible sheaf → 1.1; inertia group and fibre → stated in 1.5; `π^*N` with its linearisation → 1.1 (pullback) and 1.4.
- Source locators checked against the text: 3 (Alper 2013, Remark 4.2 on printed p. 2362, Example 8.1 on p. 2380, Theorem 10.3 on p. 2386, read in the published text on Numdam and in arXiv:0804.2242v3; the numbering agrees). Layer 0 cites no source.
- Library declarations opened at the pin: 24 on the `*In Tau Ceti:*` lines, each elaborated with `#check` after building its six modules, all found under the names given; and `CategoryTheory.Over.actionQuotient`, `TauCeti.AlgebraicGeometry.Chow.ChowGroup`.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§1.17, 1.22, 1.23 on main (this pull request does not change that roadmap); 7 citing roadmaps read for the consumers list.
- Dependency check, verbatim: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`.
- Automatic checks at this head: all pass. Elaboration of `Suggested.lean`: no error and no warning (it declares nothing). One-tactic probe: nothing to probe.
- Record check: against the merge base the head removes no heading, layer or item of the README and adds §1.5; the two names dropped from the prose of 0.4 leave their statements in place.

Overlap check: read VirtualFundamentalClassPartII, VirtualFundamentalClass, SchemeAndStackFoundations (main), WeightedBlowUps; nothing shared. AlgebraicModuliForArithmeticGeometry applies the same theorem of Alper to finite locally free algebras on a tame stack, a different object. The open pull request that marks the core roadmaps merges cleanly with this one.

Source independence: changed passages only; 4 passages compared (the statement of 1.5, its route's three steps) with 1 source (Alper 2013), none shared; largest share Edidin–Graham 1998, 12 of 33 citations by name in the layers; arrangement not compared, no layer being added, removed or reordered. Drezet–Narasimhan 1989 was not read.

Research link: Layers 2–3 build the equivariant Chow groups of Edidin–Graham 1998, used by Arsie–Vistoli 2004 and Edidin–Hu 2025 for stacks of hyperelliptic curves, and recover `Pic M_{1,1} = ℤ/12` (Fulton–Olsson 2010). §1.5 is the finite-group case of Alper 2013, Theorem 10.3. Rests on the README and on Alper 2013.

## Not verifiable

- Drezet–Narasimhan 1989, Théorème 2.3, p. 63: the article resolves only to a paywalled page and was not read in this review; §1.5 rests on Alper 2013, which was.

## Source issues

- none

## For the human reviewers

- none
