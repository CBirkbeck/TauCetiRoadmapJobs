# Review of FieldOfNorms (pull request #4880 at c6b0513)

**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines of `TauCetiRoadmap/FieldOfNorms/README.md` changed since `8ee6911`: the one finding of the previous review is repaired, since the ownership list now restricts the abelian APF criterion to a finite base residue field (§0.6) and names the cyclotomic tower over a perfect residue field separately (§0.7), and the Sen bullet cites §§0.6–0.7. No finding remains. The ten small corrections and the one format note of the previous review are untouched and are written again, none blocking. Nothing new is left for a human to decide.

## C01 — §§3.2 and 3.3 still take their filtrations from FilteredLocalGaloisGroups 2.1, which is stated for finite residue fields only

"The left side is the quotient filtration of FilteredLocalGaloisGroups 2.1" (3.2, line 361) and "FilteredLocalGaloisGroups 2.1 applied to the local field `X_K(L)`" (3.3, line 369): that section builds `F_K` for a nonarchimedean local field, and `X_K(L)` may now have residue field `𝔽̄_p`. The statements stay true with the Conventions' own definition (the image of `G_K(u)` of RamificationOfCompleteDiscretelyValuedFields §4a.1). Cite §4a.1 with FilteredLocalGaloisGroups §1.3 in both places, and keep 2.1 as the finite-residue specialization.

## C02 — The supplier contracts and the dependency paragraph do not list what §0.7 consumes

§0.7 needs "PadicPeriodRings §0.6; RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2 and 4a.1" (line 239). The dependency paragraph (lines 683–688) still gives Layer 0 only FilteredLocalGaloisGroups Layers 1–2 and RamificationOfCompleteDiscretelyValuedFields §§4a.1–4a.2, and names PadicPeriodRings for Layer 4 only; the contracts list PadicPeriodRings §1.2 and §§2.1, 2.8. Add PadicPeriodRings §0.6 and RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2 to both.

## C03 — §0.7 gives a route but never states its result, and has no locator

The section says to identify the APF and strict APF bounds with those over `ℚ_p` and to apply §0.3; the conclusion that NoncommutativeAndEquivariantIwasawa §F.6.1 consumes, and that the ownership list now names, is not written. Open with it: for `K` complete discretely valued of characteristic `0` with perfect residue field `k` of characteristic `p`, `K(μ_{p^∞})/K` is infinite and strictly APF; over `K₀ = W(k)[1/p]`, `Gal^u = 1 + p^n ℤ_p` on `(n − 1, n]` and `ψ(n) = p^n − 1`. A locator exists: Wintenberger 1983, 1.2.2.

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

- R01 — repaired: "of abelian extensions with finite residue extension over a finite base residue field (§0.6), of the cyclotomic tower over a mixed-characteristic base with perfect residue field (§0.7)"; the Sen bullet reads "come from §§0.6–0.7 or contain a `ℤ_p`-extension of finite index (Layer 4)". No new problem.
- The previous small corrections C01–C10 and format note N01 are not repaired (the change touches only the two Scope bullets) and are written again above under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Scope, first ownership bullet (changed): abelian criterion over a finite base residue field, §0.6 | `ℚ_p(μ_{p^∞})/ℚ_p`; `K' = Frac W(𝔽̄_p)(ζ_p)` with `L` the exponent-`p` compositum | First: ratio of 0.4 `≥ I_n/I_{n+1} ≥ 1/p`. Second: `Gal^u = 1` for `u > p`, not open in an infinite group; now excluded, residue field infinite | true as scoped; agrees with §0.6 line 211 |
| Scope, same bullet (changed): cyclotomic tower over mixed-characteristic base with perfect residue field, §0.7 | `K = Frac W(𝔽̄_p)`; `K = ℚ_p`; `p = 2` | index `(p−1)p^{n−1}` on `(n−1, n]`, `ψ(n) = 1 + Σ_{j<n}(p−1)p^j = p^n − 1`; ratio `ψ(u)/index ≥ (p^{n−1}−1)/((p−1)p^{n−1})`, bounded below for `n ≥ 2`; `p = 2`: `ψ(n) = 2^n − 1` | true; matches §0.7's hypothesis ("mixed-characteristic base of the Conventions") |
| Sen bullet (changed): strictly APF extensions come from §§0.6–0.7 or Layer 4 | cyclotomic tower over `Frac W(𝔽̄_p)` (infinite residue field); `ℤ_p`-extension over a finite extension of `ℚ_p` | first is outside §0.6 (`q_L` infinite) and inside §0.7; second is §0.6; neither needs a `p`-adic Lie hypothesis | true; Sen 1972 not used |

The rows for the untouched statements stand as in the previous review, of `8ee6911`.

- Change since `8ee6911`: 3 lines added and 2 removed, all in Scope and ownership of the README; `Suggested.lean` unchanged. Five README files of other folders of this pull request changed; no changed line of theirs mentions FieldOfNorms.
- Source locators checked: none new (the changed passages carry no locator; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: none new; the Lean file is unchanged.
- Cross-roadmap citations resolved at this head: NoncommutativeAndEquivariantIwasawa §F.6.1 (heading present, its Needs line cites FieldOfNorms §§0.7, 1.5, 2.2–2.3, 5.1–5.2), PhiGammaModulesAndIwasawaCohomology §1.0, PadicPeriodRings §0.6; the resolver lists no unresolved cross-roadmap citation and no dropped id.
- Record: against the README at the merge base, no layer removed, retitled or added; one section added (0.7), as before.
- Dependency check: `depcheck: 34 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FieldOfNorms/Suggested.lean` gives three `declaration uses sorry` warnings (lines 74, 95, 104) and nothing else. Automatic checks: all pass (a note about the bare `import Mathlib`, not raised).
- Pull request text: title and description read against this head; C05 stands. No file changed outside roadmap folders.

Overlap check: read LocalAnabelianGeometryPartII, RamificationOfCompleteDiscretelyValuedFields, FilteredLocalGaloisGroups, PadicPeriodRings; nothing shared: the absolute upper filtration and finite Herbrand package over perfect residue fields are owned by RamificationOfCompleteDiscretelyValuedFields §§3a–4a, the full cyclotomic tower by PadicPeriodRings §0.6, and both are cited; APF extensions and the field of norms are owned here only.

Source independence: changed passages only: 2 passages compared (the two Scope bullets, the roadmap's own bookkeeping prose with no source counterpart), none shared; largest share Wintenberger 1983, about 32 of 51 locators; contents not compared, no layer added, removed or reordered.

Research link: The construction is Fontaine–Wintenberger's (Wintenberger 1983), now at that paper's generality; Layer 4 is Wintenberger 2004, Thm. 2, used by Abrashkin 2010, §7 for the local Grothendieck conjecture; §0.7 feeds the cyclotomic `(φ, Γ)`-module theory over perfect residue fields. Rests on the README and on both Wintenberger texts as read.

## Not verifiable

- Sen 1972 (strictly APF property of `p`-adic Lie extensions): paywalled, recorded uncertified; no statement of the roadmap uses it.
- Tate 1967, §3.3 Thm. 2: paywalled, recorded uncertified; used only through PadicPeriodRings §2.8.

## Source issues

- none

## For the human reviewers

- **Scope / arrangement.** Unchanged by this pull request: Wintenberger 1983 carries about 32 of 51 locators and Layers 0–3 and 5 run in the order of its §§1–4; no layer changed, so the arrangement was not compared again.
- **Licence.** Wintenberger 1983, the most-cited source, is not in the roadmap's source manifest; an earlier review read it from Numdam (ASENS 1983, 16, 59–89).
