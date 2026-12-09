# Review of FieldOfNorms (pull request #4880 at 8ee6911)

**Verdict:** needs changes

**Summary.** An incremental re-review: the folder `TauCetiRoadmap/FieldOfNorms/` is unchanged since `e0cd262` (0 lines), so the one finding of the previous review stands unrepaired: the ownership list in Scope still claims the APF property of abelian extensions with finite residue extension over every perfect residue field, where it is false and where §0.6 proves it only over a finite residue field. The ten small corrections and the one format note also stand, none blocking. The six README files the pull request changed in other folders since `e0cd262` do not mention this roadmap and change no section it cites. Nothing new is left for a human to decide.

## R01 (P2) — The ownership list claims the APF property of abelian extensions with finite residue extension over every perfect residue field, where it fails

A consumer reading Scope would cite this roadmap for "abelian with finite residue extension ⇒ APF" over a base with infinite residue field; that statement is false, and §0.6 proves it only for "An abelian `L/K` with finite residue field and finite residue extension" (README, line 211). The first ownership bullet (README, Scope and ownership, lines 621–624) opens "APF and strictly APF extensions over complete discretely valued fields with perfect residue field" and continues "the APF property of finite separable extensions, of abelian extensions with finite residue extension".

Counterexample, recomputed for this review: `K' = Frac W(𝔽̄_p)(ζ_p)` and `L` the compositum of all cyclic extensions of degree `p` of `K'`. The residue extension is trivial. By Kummer theory `Gal(L/K')` is dual to `K'^×/K'^{×p}`; a `p`-th power lying in `U¹` is `u^p` with `u ∈ U¹` up to a root of unity, and `(1 + aπ)^p ∈ U²` (for `p` odd the terms `p a π` and `a^p π^p` have valuation `≥ p`; for `p = 2`, `(1 + 2a)² = 1 + 4(a + a²)`), so the quotient maps onto `U¹/U² ≅ 𝔽̄_p` and is infinite. Every cyclic degree-`p` extension of `K'` has upper break at most `p e/(p − 1)` with `e = p − 1`, so `Gal(L/K')^u = 1` for `u > p`, which is not open in an infinite profinite group: `L/K'` is not APF. The smallest repair is in the bullet: "of abelian extensions with finite residue extension over a finite residue field (0.6), of the cyclotomic tower over a mixed-characteristic base (0.7)". The Sen bullet of the same section (line 674, "the strictly APF extensions used are abelian (0.6) or …") needs "(0.6, 0.7)" for the same reason: the tower of §0.7 over an infinite residue field is not covered by §0.6.

## C01 — §§3.2 and 3.3 still take their filtrations from FilteredLocalGaloisGroups 2.1, which is stated for finite residue fields only

"The left side is the quotient filtration of FilteredLocalGaloisGroups 2.1" (3.2, line 361) and "FilteredLocalGaloisGroups 2.1 applied to the local field `X_K(L)`" (3.3, line 369): that section builds `F_K` for a nonarchimedean local field, and `X_K(L)` may now have residue field `𝔽̄_p`. The statements stay true with the Conventions' own definition (the image of `G_K(u)` of RamificationOfCompleteDiscretelyValuedFields §4a.1). Cite §4a.1 with FilteredLocalGaloisGroups §1.3 in both places, and keep 2.1 as the finite-residue specialization.

## C02 — The supplier contracts and the dependency paragraph do not list what §0.7 consumes

§0.7 needs "PadicPeriodRings §0.6; RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2 and 4a.1" (line 239). The dependency paragraph (lines 682–687) still gives Layer 0 only FilteredLocalGaloisGroups Layers 1–2 and RamificationOfCompleteDiscretelyValuedFields §§4a.1–4a.2, and names PadicPeriodRings for Layer 4 only; the contracts list PadicPeriodRings §1.2 and §§2.1, 2.8. Add PadicPeriodRings §0.6 and RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2 to both.

## C03 — §0.7 gives a route but never states its result, and has no locator

The section says to identify the APF and strict APF bounds with those over `ℚ_p` and to apply §0.3; the conclusion that NoncommutativeAndEquivariantIwasawa §F.6.1 consumes is not written. Open with it: for `K` complete discretely valued of characteristic `0` with perfect residue field `k` of characteristic `p`, `K(μ_{p^∞})/K` is infinite and strictly APF; over `K₀ = W(k)[1/p]`, `Gal^u = 1 + p^n ℤ_p` on `(n − 1, n]` and `ψ(n) = p^n − 1`. A locator exists: Wintenberger 1983, 1.2.2.

## C04 — The Lean file does not say that its norm estimates are the finite-residue case of a statement the README makes over perfect residue fields

README 1.3 is stated for the base fields of the Conventions; the docstring of `norm_add_sub_norm_sub_norm_mem` says only "The README states it for finite separable `L/K`", and the module docstring's list of what is not statable does not mention the general form (not statable at the pins: `TauCeti.LocalFieldsRamification.upperRamificationGroup`, in `NumberTheory/LocalField/Herbrand/Basic.lean`, assumes `IsNonarchimedeanLocalField` on both fields). Add one line to the module docstring saying so, and "over a perfect residue field" to the theorem's docstring.

## C05 — The description does not say that this roadmap's standing hypothesis changes in both characteristics, nor that it gains a section and suppliers

The description speaks of "complete discretely valued mixed-characteristic fields with perfect residue field" and, for this folder, of "The cyclotomic field of norms". At this head the Conventions of FieldOfNorms make every `K` of Layers 0–3 and 5 complete and discretely valued with perfect residue field of characteristic `0` or `p`; §0.6's abelian criterion and Layer 4 stay over finite residue fields; §0.7 is new; Layer 0 gains PadicPeriodRings §0.6 and RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2 as suppliers. A sentence that would be right: "FieldOfNorms: Layers 0–3 and 5 are restated over complete discretely valued fields with perfect residue field, in both characteristics; §0.6 and Layer 4 stay over finite residue fields; new §0.7 proves the cyclotomic tower strictly APF, using PadicPeriodRings §0.6."

## C06 — Untouched text: the Kummer worked example (README, Worked examples, line 595) identifies its elementary tower by the criterion that §0.5 says does not suffice

"The levels increase strictly, so by 0.5 this is the elementary tower." §0.5 requires `b_n → ∞`. Here `b_n = p/(p − 1) + (n − 1) → ∞`; say so in the sentence.

## C07 — Untouched text: the summary (README, line 18) states the tilt comparison for every APF extension; Layer 5 proves it for strictly APF ones

Insert "for `L/K` strictly APF" in "The completed perfection of `X_K(L)` is the tilt of the completion of `L`".

## C08 — Untouched text: the proof note of §0.3 (README, line 163) names the integrand of `ψ_{M/K}` where the other factor is the one whose monotonicity is used

The integrand of `ψ_{N/K}` is `A(v)·B(v)` with `A(v) = (G_K^0 : G_M^0 G_K(v))` and `B(v) = (G_M^0 : (G_M^0 ∩ G_K(v))G_N^0)`; the comparison `ψ_{N/K}(u) ≤ B(u)·ψ_{M/K}(u)` uses `B(v) ≤ B(u)`. Replace the function named by `B`.

## C09 — Untouched text: the description of `X(i)` in §4.1 (README, line 405) leaves the base field of §2.1 unclear

What is meant is the formula of Wintenberger 2004, 2.7: `X(i)(α)_{K'_m} = i(α_{K_{m+n_0}})`. Writing it in the item would let an implementer define the functor.

## C10 — Untouched text: the Conventions (README, line 103) and the contract cite PadicPeriodRings §2.1 for the construction of `C_K`; it is in §1.1

Write "of PadicPeriodRings §1.1, identified in its §2.1 with …", and "§§1.1, 2.1, 2.8" in the contract.

## N01 — Untouched text: in §1.4 (README, line 283) the family `s(E)` needs its index set

`0 < s(E) ≤ r(E)` is impossible for `E = K_0 ≠ K_1`, where `r(E) = 0`; the restriction `E ⊇ K_1` stands on the next clause only.

## Previous findings

- R01 — not repaired: the folder is unchanged; Scope still reads "the APF property of finite separable extensions, of abelian extensions with finite residue extension" under a bullet scoped to every perfect residue field. Written again as R01 above.
- The previous small corrections C01–C10 and format note N01 are not repaired (no line of the folder changed) and are written again above under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Scope, first ownership bullet: abelian with finite residue extension is APF over perfect residue field | `K' = Frac W(𝔽̄_p)(ζ_p)`, `L` = exponent-`p` compositum; `p` odd and `p = 2`; `ℚ_p(μ_{p^∞})/ℚ_p` | `K'^×/K'^{×p}` surjects onto `U¹/U² ≅ 𝔽̄_p`: infinite group; `Gal^u = 1` for `u > p`, not open. Over `ℚ_p`: every `Gal^u` open | false as scoped: R01 |
| §0.6, abelian with finite residue field and finite residue extension is strictly APF | `ℚ_p(μ_{p^∞})/ℚ_p`; same `L/K'` | ratio of 0.4 `≥ I_n/I_{n+1} ≥ 1/q_L = 1/p`; second instance excluded by the finite-residue hypothesis (`q_L` infinite) | true as stated; hypothesis needed |
| §0.7 cited by the Sen bullet of Scope | `K = Frac W(𝔽̄_p)`, cyclotomic tower | abelian, residue field infinite, so outside §0.6; index `(p−1)p^{n−1}` on `(n−1, n]`, `ψ(n) = p^n − 1`: strictly APF by §0.7 only | bullet must cite 0.7: R01 |

The rows for the untouched statements stand as in the previous review, of `e0cd262`.

- Change since `e0cd262`: the folder's diff is empty (checked with `git diff`); six README files of other roadmap folders of this pull request changed, none mentions FieldOfNorms in a changed hunk, and PadicPeriodRings, RamificationOfCompleteDiscretelyValuedFields and NoncommutativeAndEquivariantIwasawa, whose sections this README cites, did not change.
- Source locators checked: none new (no changed passage; the seeded sample falls in no changed passage). R01's computation rests on Kummer theory and the upper-break bound, not on a locator.
- Library declarations opened at the pin: none new; the Lean file is unchanged.
- Cross-roadmap citations: the worker's resolver lists none unresolved; no id dropped or redefined by an open pull request.
- Record: against the README at `a7c9b7b`, no layer removed, retitled or added; one section added (0.7).
- Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FieldOfNorms/Suggested.lean` gives three `declaration uses sorry` warnings (lines 74, 95, 104) and nothing else. Automatic checks: all pass (a note about the bare `import Mathlib`, not raised).
- Pull request text: title and description read against this head; C05 stands. No file changed outside roadmap folders.

Overlap check: read LocalAnabelianGeometryPartII, RamificationOfCompleteDiscretelyValuedFields, FilteredLocalGaloisGroups, PadicPeriodRings; nothing shared: the absolute upper filtration and finite Herbrand package over perfect residue fields are owned by RamificationOfCompleteDiscretelyValuedFields §§3a–4a, the tower `cyclotomicTower` by PadicPeriodRings §0.6, and both are cited; APF extensions and the field of norms are owned here only.

Source independence: changed passages only: 0 passages compared (the folder has no changed passage since `e0cd262`); largest share Wintenberger 1983, about 32 of 51 locators; contents not compared, no layer added, removed or reordered.

Research link: The construction is Fontaine–Wintenberger's (Wintenberger 1983), now at that paper's generality; Layer 4 is Wintenberger 2004, Thm. 2, used by Abrashkin 2010, §7 for the local Grothendieck conjecture; §0.7 feeds the cyclotomic `(φ, Γ)`-module theory over perfect residue fields. Rests on the README and on both Wintenberger texts as read.

## Not verifiable

- Sen 1972 (strictly APF property of `p`-adic Lie extensions): paywalled, recorded uncertified; §0.7's own route does not use it.
- Tate 1967, §3.3 Thm. 2: paywalled, recorded uncertified; used only through PadicPeriodRings §2.8.

## Source issues

- none

## For the human reviewers

- **Scope / arrangement.** Unchanged by this pull request: Wintenberger 1983 carries about 32 of 51 locators and Layers 0–3 and 5 run in the order of its §§1–4; no layer changed, so the arrangement was not compared again.
- **Licence.** Wintenberger 1983, the most-cited source, is not in the roadmap's source manifest; the previous review read it from Numdam (ASENS 1983, 16, 59–89).
