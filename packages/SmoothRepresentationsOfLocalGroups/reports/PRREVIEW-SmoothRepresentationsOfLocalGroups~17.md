# Review of SmoothRepresentationsOfLocalGroups (pull request #5277 at beb795b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `9c39f15`. The change adds §SR.5.4 (the inertial K-types σ(τ) of GL_n(O_F)), its two Checks, a row in the downstream-consumers table and the [CEGGPS] reference. I checked all of these against CEGGPS Theorem 3.7, §1.8, §3.6 and §3.13, and against this README's own sections. The statement, the passage from CEGGPS's geometric normalisation to this roadmap's arithmetic one (σ_CEGGPS(τ) = σ(τ∨)), both Checks and the consumer row all hold, so there is no finding. There are six small corrections, none blocking:
- §SR.5.4 writes rec(π), although this README's rec goes from parameters to representations.
- The Scope paragraph still says this roadmap has no K-types beyond the Iwahori case except one.
- The description does not mention this addition.
- Another open pull request adds a different §SR.5.4.
- Two remarks concern text the change does not touch.

There are also two format notes, and nothing is left for a human to decide.

## C01 — §SR.5.4 applies rec to a representation, but this README's rec goes from parameters to representations

If an implementer writes §SR.5.4 against the README's rec, the types do not match, and they have to guess that the inverse bijection is meant. *classical-llc-normalization* says that "rec sends a parameter over ℂ to a smooth representation of GL_n(F)" (lines 4389–4390), and its rank-one Check makes rec(ρ) a character of GL_1(F). §SR.5.4, however, writes "rec(π)|_{I_F}" and "the monodromy operator N of rec(π)" with π a representation of G (line 4552), and the same expression appears again at line 4561. The fix is to write "the parameter ρ_π with rec(ρ_π) ≅ π" (or rec⁻¹(π)) in both places. The consumer's contract already says "the classical parameter of π".

## C02 — The Scope paragraph still says this roadmap has no Bushnell–Kutzko types beyond the Iwahori case except one; §SR.5.4 is now a second

The Scope says such types "are not here, with one exception" (lines 5059–5060). A reader of the Scope therefore misses §SR.5.4. An implementer of §SR.5.4 also cannot tell whether the construction behind it is planned in this roadmap. That construction is CEGGPS §3.6 (p. 40): there σ(τ) is the Schneider–Zink summand σ_P(λ) of Ind_J^K λ, where (J, λ) is the semisimple Bushnell–Kutzko type of the component (CEGGPS lines 1602–1618).

A supplier addition cannot change the Scope line. Within §SR.5.4, one clause after "it is not derived in this section" would make the two agree. It would say that §SR.5.4, like the classical correspondence of *classical-llc-normalization*, is an input theorem here, and that its construction from semisimple types (Schneider–Zink, Dat) is outside this roadmap. Alternatively, a separate pull request could add §SR.5.4 to the Scope's list of exceptions.

## C03 — The description was written before this addition and does not mention it

The description never says that this pull request revises SmoothRepresentationsOfLocalGroups by adding §SR.5.4. Its table of new units has no row for this roadmap, and the count "24 new units in 11 supplier roadmaps" leaves the addition out. Two of its sentences are also out of date:
- "CompletedCohomologyAndLocalGlobalCompatibilityPartII keeps eight other declarations, which stand in passages this pull request does not change." At this head that README declares no gap, and `crystalline-inertial-types` is now a citation of §SR.5.4.
- "since SmoothRepresentationsOfLocalGroups states no Bushnell–Kutzko types beyond the Iwahori case other than its maximal distinguished cuspidal types". This would read correctly with "and, in §SR.5.4, the K-types of inertial types" added.

Repair: add the row "SmoothRepresentationsOfLocalGroups | §SR.5.4 | CompletedCohomologyAndLocalGlobalCompatibilityPartII (`crystalline-inertial-types`)" and the other units added in the same round, correct the counts, and rewrite the two sentences.

## C04 — Pull request #4856 adds a different §SR.5.4 to this README, and the two heads conflict

#4856 puts "SR.5.4 Unitary principal series of GL_k" and §SR.5.5 in the same place, after §SR.5.3. Its head conflicts with this one in this README, and the merge-order paragraph here gives no order for this folder. Whichever pull request merges second renumbers its addition and its citations. For this pull request that means the heading at line 4544, the consumers row at line 4949, and the citations in CompletedCohomologyAndLocalGlobalCompatibilityPartII: §§6.2–6.3, its Scope and its supplier contracts.

## C05 — Untouched text: README §SR.6.1, line 4647, names the Weil group under a namespace that does not exist

The sentence after *crossed-cocycles* places the discretized subgroup "inside the pinned Weil group `TauCetiRoadmap.ClassFieldTheory.WeilGroup`". At the Tau Ceti pin the carrier is `TauCeti.ClassFieldTheory.WeilGroup`, in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`, and ClassFieldTheory's `Suggested.lean` declares no such name. The fix is to write the Tau Ceti name. The change does not affect this sentence, so the fix belongs in a separate pull request. It is the one remark of the previous review of this folder, and it is not repaired.

## C06 — Untouched text: two later roadmaps state special cases of the §SR.5.4 type

Two roadmaps on main, both consumers of this one, state special cases of σ(τ):
- **LocalGaloisDeformationRings §2.26.1** constructs the GL_d(O_K) types of the inertial classes of its §2.27, "including the Schneider–Zink partition refinements". The maximal refinement is σ(τ).
- **PadicLocalLanglandsForGL2Qp §4.4** states Henniart's σ^cr(τ) for GL_2(ℚ_p) under geometric reciprocity. That is σ(τ∨) here, for n = 2.

Neither restates the whole of §SR.5.4, so this is not a duplication by the change. When those roadmaps are next revised, citing §SR.5.4 for the N = 0 type would give the object a single owner.

## N01 — TeX subscripts and superscripts in §SR.5.4 stand outside code spans

`rec(π)|_{I_F}` (lines 4552 and 4561), `σ(τ)_C ⊗_{C,ι} ℂ` (line 4557) and `τ^{−1}` (line 4567) would read correctly in code spans or in Unicode.

## N02 — The restriction of a parameter to inertia is a pinned Tau Ceti declaration

`TauCeti.WeilDeligneParameter.inertialType` (`TauCeti/RepresentationTheory/WeilDeligne/InertialType.lean`) is the restriction of a Weil–Deligne parameter to inertia. Naming it for "rec(π)|_{I_F}" would tie §SR.5.4 to the pinned carrier, as the README already does with `WeilDeligneParameter.IsFrobeniusSemisimple`.

## Verified sound

Previous review of this folder (of pull request #4856 at bfdff7d): its single remark, C01 (the Weil group namespace in §SR.6.1), is not repaired. It lies in untouched text that this change does not affect, and is C05 above.

| statement | instances tried | values computed (source side / roadmap side) | result | change |
|---|---|---|---|---|
| SR.5.4, n = 1 | π = χ, τ a character of I_F | CEGGPS: σ = τ∘Art_geom; here σ = χ restricted to O_F^× = τ∘Art_arith; N = 0 automatic; multiplicity 1 | holds | none |
| SR.5.4 transport to arithmetic rec | general n | rec(π∨) = rec(π)∨ gives param_arith(π) = param_geom(π)∨; (r, N)∨ = (r∨, −Nᵗ) has N = 0 iff N = 0; σ_CEGGPS(τ) = σ(τ∨) | holds | none |
| SR.5.4, N = 0 clause | n = 2, τ trivial | 1_G: parameter `|·|^{1/2} ⊕ |·|^{−1/2}`, N = 0, contains 1_K; St: N ≠ 0, St^K = 0; unramified irreducible principal series: dim π^K = 1 | holds | none |
| SR.5.4, multiplicity one | n = 2, τ = χ₁ ⊕ χ₂ tame, χ₁ ≠ χ₂ on k^× | σ = inflated `Ind_{B(k)}^{GL₂(k)}(χ₁⊗χ₂)`, dim q+1; for π = Ind(χ̃₁⊗χ̃₂), π^{K(1)} is that induced module: one copy | holds | none |
| SR.5.4, all irreducible π | n = 2, F = ℚ_p, τ = χ ⊕ χ | σ = χ∘det (Henniart's σ^cr, PLL §4.4); the 1-dimensional χ̃∘det contains it, St⊗χ̃ does not; CEGGPS 3.7 also covers finite-dimensional π | holds | none |
| SR.5.4, commutative Hecke algebra | n = 1; n = 2 with τ trivial | `End(c-Ind_{O^×}^{F^×} χ) ≅ ℂ[t^{±1}]`; spherical algebra ≅ `ℂ[T₁, T₂^{±1}]` | holds | none |
| SR.5.4, rationality clause | C = ℚ_p with ι: ℚ̄_p ≅ ℂ; C = ℝ | σ factors through K/K(m) and is realisable over ℚ(ζ_N), N the exponent (Brauer); C' = C(ι⁻¹ζ_N); for C = ℝ, C' = ℂ | holds | none |
| Check 1 | n = 1 | Art_geom(u) = Art_arith(u)⁻¹, so the geometric source gives τ∘Art_geom = τ⁻¹∘Art_arith = σ(τ⁻¹) | holds | none |
| Check 2 | n = 2, the condition N = 0 dropped | 1_G forces σ(1) = 1_K; then St would contain 1_K, but St^K = 0, so no K-type exists for that variant | holds | none |
| rec direction | lines 4389 and 4552 | rec maps parameters to representations; §SR.5.4 applies it to π | notation slip | C01 |
| Scope sentence | line 5059 | excludes types beyond Iwahori but one; σ(τ) = σ_P(λ) ⊆ Ind_J^K λ (CEGGPS p. 40) | out of date | C02 |
| Consumers row (line 4949) | consumer r_p = rec_p(π⊗`|det|^{(1−d)/2}`), geometric Art | n = 1: the r_p-type of τ is τ∘Art_geom = σ(τ∨); general n as in the transport row | true | none |
| Reference [CEGGPS] (line 5448) | arXiv v5, printed pages | Thm 3.7 on p. 41 (CEGGPS line 1651); model σ(τ)_E on p. 48 (line 1950); proof of Lemma 3.26 on p. 49; §3.13 opens on p. 44 | true | none |
| Previous C01 (§SR.6.1) | Tau Ceti pin | `TauCeti.ClassFieldTheory.WeilGroup` in `.../WeilGroup/Basic.lean`; the roadmap namespace does not exist | untouched | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| SR.5.4 | this roadmap *classical-llc-normalization* | yes (line 4361) | yes | rec, arithmetic reciprocity (line 4373), transport by inversion; direction C01 |
| SR.5.4 | this roadmap *bernstein-components*, *bernstein-decomposition* | yes (lines 2310, 2374) | yes | complex coefficients, G reductive over F |
| SR.5.4 | this roadmap *compact-induction* | yes (line 1535) | yes | H open, `End_G(c-Ind_K^G σ)` |
| SR.5.4 | this roadmap *distinguished-cuspidal-types* | yes (line 3484) | yes, for route context | maximal simple types only; semisimple types not here (C02) |
| CompletedCohomologyAndLocalGlobalCompatibilityPartII §§6.2–6.3 (consumer, this head) | SmoothRepresentationsOfLocalGroups §SR.5.4 | yes (line 4544) | yes | model over L via ι: L̄ ≅ ℂ; τ∨ conversion as in its contract (its line 592) |

- Downstream use: CompletedCohomologyAndLocalGlobalCompatibilityPartII §6.2 with §SR.5.4, 5 clauses: inertial type τ → definition in §SR.5.4 (Tau Ceti `inertialType` for parameters); nonzero K-type σ(τ) → §SR.5.4; occurrence iff `r_p(π)|_{I_F} ≅ τ` and N = 0 → §SR.5.4 at τ∨ with its transport sentence; finite coefficient model over L → the rationality clause with C = L; `c-Ind` and its Hecke algebra → *compact-induction*.
- Source locators read at the text: CEGGPS Theorem 3.7 and Remark 3.8 (p. 41, lines 1651–1668); §1.8 conventions (pp. 13–14, lines 481–497 and 533–535, where Art is geometric and rec is Harris–Taylor's); §3.6 (p. 40, lines 1602–1628); §3.13 model (p. 48, lines 1950–1952). The locator in the unit matches the consumer's on main (its line 578).
- Seeded sample: none of the 15 targets lies in or is cited by the change; they lie in untouched text that the change does not affect. The five sections the change cites were read for what §SR.5.4 uses.
- Library declarations opened at the pin: `TauCeti.WeilDeligneParameter.inertialType` (`TauCeti/RepresentationTheory/WeilDeligne/InertialType.lean`); `TauCeti.ClassFieldTheory.WeilGroup` (`TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Basic.lean`). Neither pin has a local Langlands correspondence or an inertial K-type.
- Cross-roadmap citations resolved: 8 (the consumer's lines 423, 437, 484, 502, 590 and 592 at this head and its gap contract on main; #4856's §SR.5.4 heading).
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: one form check failed (TeX in §SR.5.4), which is N01.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 12 `sorry` warnings, no error. The three flagged binders are `[TopologicalSpace _]` on algebraic definitions that do not use the topology, as before.
- Record: 30 insertions and no deletion; no heading, layer, item or Lean declaration removed; §§SR.5.1–SR.5.3 keep their ids. §SR.5.4 is a `###` unit after the last unit of §SR.5.3 and before the layer's Examples. Added list lines: one consumers row (line 4949) and one reference (line 5448), each naming only the new unit, its consumer and its source.

Overlap check: read LocalFactorsOfTwistsAndTypes (main, #3027), SmoothRepresentationsOfLocalGroupsPartII (main, #5317, #4628, #4629) and LocallyAnalyticRepresentationsOfLocalGroups (main, #4856); none states inertial K-types. Beyond the closest lists, LocalGaloisDeformationRings §2.26.1 (Schneider–Zink types for the classes of its §2.27) and PadicLocalLanglandsForGL2Qp §4.4 (Henniart's GL_2(ℚ_p) types) state special cases. Both are consumers of this roadmap, so §SR.5.4 is the earlier owner (C06). #3027 changes this README (it adds §SR.5.2a) and merges cleanly; #4856 adds another §SR.5.4 and conflicts (C04).

Source independence: changed passages only; 6 passages compared (the statement of §SR.5.4, its definition of inertial type, its model sentence, its normalisation sentence, its Checks, the consumers row) with 1 source (CEGGPS). The longest shared runs are the one-line standard definition of an inertial type (about 15 words; forced by the mathematics) and 7 words of the theorem's statement. The largest share is Ber92, 43 of 426 bracketed citations. No layer was added, removed or reordered, so contents were not compared.

Research link: §SR.5.4 is the inertial local Langlands correspondence for GL_n in the potentially crystalline case (Schneider–Zink 1999 and Dat 1999, as assembled by Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin 2016, Theorem 3.7). The patching argument and the density of potentially crystalline points use it. This rests on the README's Summary and on CEGGPS Remark 3.8 and §3.6.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
