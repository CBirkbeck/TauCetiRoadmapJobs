# Review of FieldOfNorms (pull request #4880 at e0cd262)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 78 changed lines since `a7c9b7b`. Checked: the widening of the base field from nonarchimedean local fields to complete discretely valued fields with perfect residue field (against Wintenberger 1983, whose standing hypothesis it is, and against the suppliers' sections as they are at this head), the new §0.7, the restricted §0.6, the layer-by-layer record, the Lean file and the description. One finding: the ownership list in Scope still claims the APF property of abelian extensions with finite residue extension, now over every perfect residue field, where it is false and where §0.6 no longer proves it. Ten small corrections and one format note, none blocking; five of the corrections and the note concern untouched text. Nothing new is left for a human to decide.

## R01 (P2) — The ownership list claims the APF property of abelian extensions with finite residue extension over every perfect residue field, where it fails

A consumer reading Scope would cite this roadmap for "abelian with finite residue extension ⇒ APF" over a base with infinite residue field; that statement is false, and §0.6 at this head proves it only "with finite residue field and finite residue extension". The first ownership bullet (README, Scope and ownership, line 623) now opens "APF and strictly APF extensions over complete discretely valued fields with perfect residue field" and continues, unchanged, "the APF property of finite separable extensions, of abelian extensions with finite residue extension".

Counterexample: `K' = Frac W(𝔽̄_p)(ζ_p)` and `L` the compositum of all cyclic extensions of degree `p` of `K'`. The residue extension is trivial. By Kummer theory `Gal(L/K')` is dual to `K'^×/K'^{×p}`, which maps onto `U¹/U² ≅ 𝔽̄_p` (for `p` odd `(1 + aπ)^p ∈ U²`; for `p = 2`, `(1 + 2a)² ∈ U²`), so it is infinite. Every cyclic degree-`p` extension has upper break at most `p e/(p − 1)`, so `Gal(L/K')^u = 1` for `u` beyond that, which is not open: `L/K'` is not APF. The smallest repair is in the bullet: "of abelian extensions with finite residue extension over a finite residue field (0.6), of the cyclotomic tower over a mixed-characteristic base (0.7)". The Sen bullet of the same section (line 674, "the strictly APF extensions used are abelian (0.6) or …") needs "(0.6, 0.7)" for the same reason: the tower of §0.7 over an infinite residue field is not covered by §0.6.

## C01 — §§3.2 and 3.3 still take their filtrations from FilteredLocalGaloisGroups 2.1, which is stated for finite residue fields only

Affected by the new base field. "The left side is the quotient filtration of FilteredLocalGaloisGroups 2.1" (3.2, line 361) and "FilteredLocalGaloisGroups 2.1 applied to the local field `X_K(L)`" (3.3, line 369): that section builds `F_K` from ClassFieldTheory Layer 7 for a nonarchimedean local field, and `X_K(L)` now may have residue field `𝔽̄_p`. The statements stay true with the Conventions' own definition (the image of `G_K(u)`, with `G_K(u)` of RamificationOfCompleteDiscretelyValuedFields §4a.1, whose second bullet gives the surjection onto every finite level over a perfect residue field). Cite §4a.1 with FilteredLocalGaloisGroups §1.3 in both places, and keep 2.1 as the finite-residue specialization.

## C02 — The supplier contracts and the dependency paragraph do not list what §0.7 consumes

§0.7 needs "PadicPeriodRings §0.6; RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2 and 4a.1" (line 239). The dependency paragraph still says "Layer 0 needs FilteredLocalGaloisGroups Layers 1–2 and RamificationOfCompleteDiscretelyValuedFields §§4a.1–4a.2" and names PadicPeriodRings for Layer 4 only (lines 682–687); the contracts list PadicPeriodRings §1.2 and §§2.1, 2.8 and RamificationOfCompleteDiscretelyValuedFields §§4a.1, 4a.2. Add §0.6 (`cyclotomicTower`, with the open image of the cyclotomic character) and §§3a.1–3a.2 (lower filtration and Herbrand functions at finite level over a perfect residue field) to both. Both sections exist and state this at this head; PadicPeriodRings does not cite this roadmap, so no cycle arises.

## C03 — §0.7 gives a route but never states its result, and has no locator

The section says to "identify the APF and strict APF bounds with those over `ℚ_p`" and to apply §0.3; the conclusion that NoncommutativeAndEquivariantIwasawa §F.6.1 consumes ("the cyclotomic strictly APF tower of FieldOfNorms §0.7") is not written. Open with it: for `K` complete discretely valued of characteristic `0` with perfect residue field `k` of characteristic `p`, `K(μ_{p^∞})/K` is infinite and strictly APF; over `K₀ = W(k)[1/p]`, `Gal^u = 1 + p^n ℤ_p` on `(n − 1, n]` and `ψ(n) = p^n − 1`, as over `ℚ_p`. A locator exists: Wintenberger 1983, 1.2.2 states that a Galois extension with finite residue extension and `p`-adic Lie group is strictly APF, in characteristic `0` by Sen, over any local field in the paper's sense (perfect residue field).

## C04 — The Lean file does not say that its norm estimates are the finite-residue case of a statement the README now makes over perfect residue fields

README 1.3 is now stated for the base fields of the Conventions, and the Conventions say the `Suggested.lean` statements "supply that specialization". The docstring of `norm_add_sub_norm_sub_norm_mem` says only "The README states it for finite separable `L/K`", and the module docstring's list of what is not statable does not mention the general form. It is not statable at the pins: `TauCeti.LocalFieldsRamification.upperRamificationGroup` (`NumberTheory/LocalField/Herbrand/Basic.lean`) assumes `IsNonarchimedeanLocalField` on both fields. Add one line to the module docstring saying so, and "over a perfect residue field" to the theorem's docstring.

## C05 — The description does not say that this roadmap's standing hypothesis changes in both characteristics, nor that it gains a section and suppliers

The description speaks of "complete discretely valued mixed-characteristic fields with perfect residue field" and, for this folder, of "the cyclotomic field of norms". At this head the Conventions of FieldOfNorms make every `K` of Layers 0–3 and 5 complete and discretely valued with perfect residue field of characteristic `0` or `p`; §0.6's abelian criterion is restricted to finite residue fields; Layer 4 is kept at finite residue fields; §0.7 is new; Layer 0 gains PadicPeriodRings §0.6 and RamificationOfCompleteDiscretelyValuedFields §§3a.1–3a.2 as suppliers; and the Scope bullet excluding infinite perfect residue fields is removed. A sentence saying this would be right, for example: "FieldOfNorms: Layers 0–3 and 5 are restated over complete discretely valued fields with perfect residue field, in both characteristics; §0.6 and Layer 4 stay over finite residue fields; new §0.7 proves the cyclotomic tower strictly APF, using PadicPeriodRings §0.6."

## C06 — Untouched text: the Kummer worked example (README, Worked examples, line 595) identifies its elementary tower by the criterion that §0.5 says does not suffice

"The levels increase strictly, so by 0.5 this is the elementary tower." §0.5 requires `b_n → ∞` and ends "Strictly increasing levels alone do not suffice". Here `d = 1`, `r_n = 1`, `i_n = p^n/(p − 1)`, so `b_n = p/(p − 1) + (n − 1) → ∞`; say so in the sentence.

## C07 — Untouched text: the summary (README, line 18) states the tilt comparison for every APF extension; Layer 5 proves it for strictly APF ones

"The completed perfection of `X_K(L)` is the tilt of the completion of `L`" follows a paragraph that fixes `L/K` APF; Layer 5 opens "Let `L/K` be an infinite strictly APF extension". Insert "for `L/K` strictly APF".

## C08 — Untouched text: the proof note of §0.3 (README, line 163) names the integrand of `ψ_{M/K}` where the other factor is the one whose monotonicity is used

The integrand of `ψ_{N/K}` is `A(v)·B(v)` with `A(v) = (G_K^0 : G_M^0 G_K(v))` and `B(v) = (G_M^0 : (G_M^0 ∩ G_K(v))G_N^0)`. The comparison is `ψ_{N/K}(u) ≤ B(u)·ψ_{M/K}(u)`, from `B(v) ≤ B(u)` under the integral. Replace the function named by `B`.

## C09 — Untouched text: the description of `X(i)` in §4.1 (README, line 405) leaves the base field of §2.1 unclear

§2.1 defines `X_K(τ)` for two extensions of one base, and `L` is not an extension of `K'`; also `i(K_n) ⊆ K'` holds for every `n ≤ n_0`. What is meant is the formula of Wintenberger 2004, 2.7: `X(i)(α)_{K'_m} = i(α_{K_{m+n_0}})`. Writing it in the item would let an implementer define the functor.

## C10 — Untouched text: the Conventions (README, line 102) and the contract (line 729) cite PadicPeriodRings §2.1 for the construction of `C_K`; it is in §1.1

At this head §2.1 opens "Use `PadicFieldCompletion` and the general action and fixed-point theorems of §§1.1–1.2" and states the comparison with `ℂ_p`; "Construct `PadicFieldCompletion`" stands in §1.1. Write "of PadicPeriodRings §1.1, identified in its §2.1 with …", and "§§1.1, 2.1, 2.8" in the contract.

## N01 — Untouched text: in §1.4 (README, line 283) the family `s(E)` needs its index set

`0 < s(E) ≤ r(E)` is impossible for `E = K_0 ≠ K_1`, where `i(L/E) = 0` and `r(E) = 0`; the restriction `E ⊇ K_1` stands on the next clause only.

## Previous findings

The previous report (of another pull request's head, with this folder as it then was) had no finding. Its small corrections against this head:

- C01 (Kummer tower, "so by 0.5") — not repaired, untouched: C06 above.
- C02 (summary, tilt for APF) — not repaired, untouched: C07 above.
- C03 (§0.3 proof note) — not repaired, untouched: C08 above.
- C04 (`X(i)` in §4.1) — not repaired, untouched: C09 above.
- C05 (PadicPeriodRings §2.1 for the construction) — not repaired, untouched: C10 above.
- C06 ("`Frac W(F̄_p)`" is not a base field here) — repaired by the change: the Conventions now read "`K` is complete and discretely valued, with perfect residue field", so that field is a base field.
- C07 — concerned the other pull request's description; not applicable.
- N01 (§1.4 index set) — not repaired, untouched: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Conventions, Base fields: perfect residue field, char `0` or `p` | Wintenberger 1983 standing hypothesis; 2.1.3(ii) | w1983 lines 28–29: all local fields have perfect residue field of char `p`; 2.1.3(ii) (line 279): `X_K(L)` local, char `p`, residue `k_L` | matches source; main was narrower |
| Conventions, upper filtration from §4a.1 | `ℚ_2(μ_8)/ℚ_2`; `Frac W(𝔽̄_p)(ζ_p)`; `u < −1` | images: all for `u ≤ 1`, `{1,5}` on `(1,2]`, trivial after; break `0`, trivial for `u > 0`; `G_K` | agrees with FilteredLocalGaloisGroups 2.1 Check and §3a Check |
| §0.1, `K^ur` not APF when infinite | `k = 𝔽̄_p`; `k = 𝔽_p`; `k = 𝔽_p(t)^perf` | `K^ur = K`, finite, APF; index of `G_{K^ur}` infinite in the other two | true as restated; main's unconditional sentence would fail for `𝔽̄_p` |
| §0.2, `F_E` is the restriction of `F_K` by §4a.2 | `E/K` unramified; `ℚ_3(ζ_3)/ℚ_3` | `ψ = id`, `G_E(w) = G_K(w) ∩ G_E`; `ψ(u) = 2u`, `G_E(w) = G_K(w/2) ∩ G_E` | §4a.2 open-subgroup identity and absolute integral formula give it over perfect `k` |
| §0.6, abelian ⇒ strictly APF, now with finite residue field | `ℚ_p(μ_{p^∞})`; exponent-`p` compositum over `Frac W(𝔽̄_p)(ζ_p)` | ratio `≥ (p^{n−1} − 1)/((p − 1)p^{n−1}) → 1/(p − 1)`; second: `Gal^u = 1` for `u > pe/(p−1)`, group infinite | restriction is needed; Scope not updated: R01 |
| §0.7, cyclotomic tower over `K₀ = W(k)[1/p]` | `σ_a` on `ζ_{p^n}`, `p` odd and `p = 2`; `k = 𝔽̄_p` | `v(ζ^a − ζ) = p^{v_p(a−1)}` with uniformizer `ζ − 1`, Eisenstein `Φ_{p^n}(X+1)`; index `(p−1)p^{n−1}` on `(n−1,n]`; `ψ(n) = p^n − 1` | same as over `ℚ_p`; strictly APF; result unstated: C03 |
| §0.7, general `K` by §0.3 | `K/K₀` finite, `N = K(μ_{p^∞})`, `M = K₀(μ_{p^∞})` | `N/M` finite ⇒ `N/K₀` strictly APF (1.2.3(ii)); `K/K₀` finite ⇒ `N/K` strictly APF (1.2.3(i)) | sound; w1983 lines 156–160 |
| §0.7 Check, `K = Frac W(𝔽̄_p)` | residue field of tower; uniformizer | totally ramified at every stage; `k_L = 𝔽̄_p`; `X ≅ 𝔽̄_p((π))`, `v(π) = 1` | true; excludes a finite-residue-only reading |
| §1.5, residue field perfect, instance when finite | `K = ℚ_p`, cyclotomic; `K = Frac W(𝔽̄_p)` | `𝔽_p((π))`, locally compact; `𝔽̄_p((π))`, not locally compact, no local-field instance | consistent with the restated bullet |
| Summary line 8–9 | as §1.5 | `k_L` finite over perfect `k`, so perfect | true |
| Scope, first ownership bullet | as §0.6 second instance | not APF | false as scoped: R01 |
| `norm_add_sub_norm_sub_norm_mem`, `exists_norm_sub_mem` (unchanged) | `ℚ_2(i)/ℚ_2`, `i = 1` | exponent `⌈1/2⌉ = 1`; `N(1+1) − 2 = 2 ∈ 𝔪`, not `𝔪²`; `a` odd: `α = 1`, even: `N(1+i) = 2` | true; finite-residue case of README 1.3: C04 |

- Source locators checked against the text: Wintenberger 1983 standing hypothesis, 1.2.1, 1.2.2, 1.2.3, 1.3.1, 1.4.1, 1.4.2, 2.1.1–2.1.4, 2.2.3–2.2.4, 2.3.1, 3.1.1–3.1.2, 3.3.1–3.3.2, 3.4.1 (each at perfect residue field); Wintenberger 2004, Introduction (definition of local field, `K` finite over `Frac W(k)`) and 2.7.
- Seeded sample: 0.3, 0.4, 0.5, 1.1, 1.4, 1.5, 2.1, 3.1, 3.4 checked at the new hypotheses against the source; 0.7 computed (no source locator: C03); 0.0, 4.4, 5.0, 5.3, 5.4 are untouched and unaffected (0.0 is field-general, 4.4 is kept at local fields, Layer 5's inputs are general in the source, 4.3.2 and 4.3.4).
- Library declarations opened at the pin: `TauCeti.IsLocalRing.lowerIndex` (`RingTheory/LocalRing/RamificationGroup.lean`, any discrete valuation ring), `upperRamificationGroup` (`NumberTheory/LocalField/Herbrand/Basic.lean`, local fields only), `normalizedValuation_norm`, `exists_norm_one_add_eq_of_mem_maximalIdeal_pow`, `ramificationGroupGradedToResidueField`, `finiteIntermediateFieldValuativeRel`.
- Cross-roadmap citations resolved at this head: RamificationOfCompleteDiscretelyValuedFields §§3a.1, 3a.2, 4a.1, 4a.2 (unchanged by this pull request); FilteredLocalGaloisGroups §§1.1, 1.4, 1.5, 2.1, 2.2; PadicPeriodRings §§0.6, 1.1, 1.2, 2.1, 2.8; NoncommutativeAndEquivariantIwasawa §F.6.1 (heading exists; it cites §0.7 here as a supplier, and this README names it in a Check and in Scope only).
- Record: against the README at `a7c9b7b`, no layer, section or item removed or retitled; one section added (0.7); the removed Scope bullet was an exclusion that the change turns into ownership.
- Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FieldOfNorms/Suggested.lean` gives three `declaration uses sorry` warnings (lines 74, 95, 104) and nothing else; the file is unchanged, so the signature comparison and one-tactic probe of the earlier reviews stand. Automatic checks: all pass.
- Pull request text: title and description read against the folder's change; one omission, C05. No file changed outside roadmap folders.

Downstream use: `K(μ_{p^∞})/K` strictly APF with its field of norms, as NoncommutativeAndEquivariantIwasawa §F.6.1 consumes it, 5 clauses: base field → Conventions; tower → PadicPeriodRings §0.6; strictly APF → §0.7 with §0.3; field, equivalence, action → §§1.5, 2.2–2.3; tilt comparison → §§5.1–5.2 (stated for strictly APF, general base).

Overlap check: read LocalAnabelianGeometryPartII, RamificationOfCompleteDiscretelyValuedFields, FilteredLocalGaloisGroups, PadicPeriodRings; nothing shared: the absolute upper filtration and finite Herbrand package over perfect residue fields are owned by RamificationOfCompleteDiscretelyValuedFields §§3a–4a, the tower `cyclotomicTower` by PadicPeriodRings §0.6, and both are cited; APF extensions and the field of norms are owned here only.

Source independence: changed passages only: 6 passages compared with 2 sources (Wintenberger 1983, Wintenberger 2004), none shared; largest share Wintenberger 1983, about 32 of 51 locators; contents not compared, no layer added, removed or reordered.

Research link: The construction is Fontaine–Wintenberger's (Wintenberger 1983), now at that paper's generality; Layer 4 is Wintenberger 2004, Thm. 2, used by Abrashkin 2010, §7 for the local Grothendieck conjecture; §0.7 feeds the cyclotomic `(φ, Γ)`-module theory over perfect residue fields. Rests on the README and on both Wintenberger texts as read.

## Not verifiable

- Sen 1972 (the strictly APF property of `p`-adic Lie extensions, to which Wintenberger 1983, 1.2.2 attributes the characteristic-`0` case): paywalled, recorded uncertified; §0.7's own route does not use it.
- Tate 1967, §3.3 Thm. 2: paywalled, recorded uncertified; used only through PadicPeriodRings §2.8.

## Source issues

- none

## For the human reviewers

- **Scope / arrangement.** Unchanged by this pull request: Wintenberger 1983 carries about 32 of 51 locators and Layers 0–3 and 5 run in the order of its §§1–4; no layer changed, so the arrangement was not compared again.
- **Licence.** Wintenberger 1983, the most-cited source, is not in the roadmap's source manifest; it was read for this review from Numdam (ASENS 1983, 16, 59–89).
