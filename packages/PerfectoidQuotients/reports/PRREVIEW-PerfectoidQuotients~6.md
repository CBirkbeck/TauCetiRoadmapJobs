# Review of PerfectoidQuotients (pull request #8415 at ceecbcd)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 53 changed lines since `5006ff2`. The change adds one section, §0.8 (the ghost map of Witt vectors of a tilt), as a supplier addition for PressureLawsAndTaggedPacketsPartIII §2.11. I checked its statement, its proof route and both Checks by hand, and all of them are correct. There is one finding: §0.8 sets as new work the injectivity of the ghost map, together with its proof, but the pinned Tau Ceti already proves this for exactly these rings, so the section should cite it. There are three small corrections (one on untouched text) and one format note, none blocking, and nothing for a human to decide.

## R01 (P2) — §0.8 sets as new work the injectivity of the ghost map, its proof and the values at j ≤ 0, which the pinned Tau Ceti already proves for the same rings

The statement asks the reader to "Prove that the ghost map `x ↦ (θ_j(x))_(j∈ℤ)` is an injective ring map" (line 797). The route then gives a five-line injectivity argument (line 808): reduce modulo `p` to the zeroth Witt coordinate, divide by `p`, and use separation. An implementer who follows the section would re-prove a theorem that is already in the library. A reader of the roadmap is also told that this is open work when it is not.

The pinned Tau Ceti has this in `TauCeti/RingTheory/Perfectoid/ShiftedFontaineTheta.lean`. That file's hypotheses are an `A` that is `p`-adically complete, with `p` not a unit and a nonzerodivisor, which is exactly §0.8's "nonzero `p`-torsion-free `p`-adically complete". It defines `θ_(−n)` as `TauCeti.WittVector.fontaineThetaShifted n = θ ∘ φ^(−n)` and proves three things:
- `TauCeti.WittVector.eq_zero_of_forall_fontaineThetaShifted_eq_zero`: an element killed by every `θ_(−n)`, `n ≥ 0`, is zero. This is stronger than §0.8's clause, since only `j ≤ 0` is used, and its proof is §0.8's route.
- `TauCeti.WittVector.mk_fontaineThetaShifted_eq_coeff`: modulo `p`, `θ_(−n)(x)` is the `n`th component of `x_0`. This is the congruence the route invokes.
- `TauCeti.WittVector.fontaineThetaShifted_teichmuller`: `θ_(−n)([b]) = (b^(p^(−n)))♯`. This is the Teichmüller clause for `j ≤ 0`.

A three-line probe derives §0.8's injectivity from the first of these by a single term application, and elaborates without error against the pins.

The smallest repair is in §0.8:
- Say that injectivity, already through the `θ_j` with `j ≤ 0`, is the Tau Ceti theorem above.
- Replace the injectivity sentences of the route by that citation.
- Add the three declarations to the *Needs:* line (line 839).

The image description and the relation for `θ_j − θ_(j−1)^p` remain the section's targets, and the consumer's citation of §0.8 is unaffected.

## C01 — The *Needs:* line of §0.8 omits the Mathlib Witt-vector facts that make `δ` exist and that the route uses

§0.8 defines `δ` by `φ(x) = x^p + p·δ(x)`. That definition needs `W(R♭)` to be `p`-torsion-free and `φ(x) − x^p` to lie in `p·W(R♭)`. The route also passes from `x_0 = 0` to `x = p·x′`. At the pin these facts are Mathlib `WittVector.eq_zero_of_p_mul_eq_zero`, `WittVector.coeff_frobenius_charP` and `WittVector.mem_span_p_iff_coeff_zero_eq_zero`, but the *Needs:* line names none of them. Adding them would list every input of the route.

They should not be taken from PrismaticCohomology's δ-structure on Witt vectors: PrismaticCohomology consumes this roadmap, so citing it would reverse the supply.

## C02 — Downstream consumers does not name the roadmap §0.8 is written for

`## Downstream consumers` (line 1177) names AInfCohomology, PrismaticCohomology, PadicHodgeTheory and PerfectoidQuotientsPartII. It does not name PressureLawsAndTaggedPacketsPartIII, whose §2.11 is the only user of §0.8. A sentence there saying that this roadmap uses §0.8 for its comparison of the ghost-sequence ring with `W(R♭)` would let a reader of this roadmap find the consumer.

## C03 — Untouched text: `Suggested.lean` (module docstring, line 19) and README `## How to read the build` (line 88) call the integral-perfectoid predicate absent at the pins

The pinned Tau Ceti declares `TauCeti.Perfectoid.IsIntegralPerfectoid` in `TauCeti/RingTheory/Perfectoid/Integral/Basic.lean`. It states the same three conditions as the README's Summary: `π`-adic completeness with `π^p | p`, surjective Frobenius on `R/p`, and principal `ker θ`. Neither sentence is touched by this pull request. A separate pull request would correct them, and would decide whether the Layer 0 headlines become statable.

## N01 — §0.8 would read as anchored in the literature with one locator

The README already cites BMS1 Lemma 3.2, p. 19 (in §0.2) for `A_inf(R) ≅ lim_F W_r(R)`. Combined with the ghost components of `θ_r` (the proof of BMS1 Proposition 3.17, p. 25), §0.8 is the ghost-coordinate form of that identification for `p`-torsion-free `R`. A source line citing Lemma 3.2 would say so; this is optional, since the route is written out in full.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.8 ring map, `φ` ↦ shift | `R = ℤ_2`, so `R♭ = 𝔽_2` and `W(R♭) = ℤ_2` | `φ = id`, every `θ_j = id`; ghost(x) is the constant sequence x; its shift is itself, which is ghost(φx) | Holds | None |
| §0.8 relation `θ_j − θ_(j−1)^p = p·θ_(j−1)(δx)` | `R = ℤ_3`, `x = 2`, `j = 1` | LHS `2 − 2³ = −6`; `δ(2) = (2 − 8)/3 = −2`, RHS `3·(−2) = −6` | Holds | None |
| §0.8 injectivity: need for `p`-torsion-freeness | `R = 𝔽_p[[t]]` (`p = 0`, complete, nonzero) | `R♭ = 𝔽_p`, `W = ℤ_p`, each `θ_j` is reduction; `x = p ≠ 0` has every `θ_j(x) = 0` | Fails without the hypothesis, which excludes this ring | None |
| §0.8 injectivity: need for negative `j` | `R` = completed `ℤ_p[ζ_(p^∞)]`, `x = [ε] − 1` | `θ_j(x) = 1 − 1 = 0` for `j ≥ 0`; `θ_(−1)(x) = ζ_p − 1 ≠ 0` | Two-sided indexing is needed, as the route uses | None |
| §0.8 injectivity against Tau Ceti | `eq_zero_of_forall_fontaineThetaShifted_eq_zero`: `p`-complete, `p` non-unit, `p ∈ A⁰` | Same class as §0.8's hypotheses; a one-term probe proves §0.8's clause from it | Already proved at the pin | R01 |
| §0.8 image: Check 1 | `ℤ_2`; the sequence is 1 before `j_0` and 3 from `j_0` | `Δ` values `0`, `(3−1)/2 = 1`, `(3−9)/2 = −3`, all in `ℤ_2`; `Δ²` at `j_0` is `(1 − 0²)/2 = 1/2` | Check true; the sequence is excluded | None |
| §0.8 image: constants | `ℤ_3`, constant `c` | `Δc = (c − c³)/3 ∈ ℤ_3`, constant again, equal to `δ(c)` since `φ = id` | In the image, as claimed | None |
| §0.8: `Δ` corresponds to `φ^(−1)δ` | `x = [ε] − 1` as above | `Δ(ghost x)_0 = −(ζ_p − 1)^p/p`, of valuation `p/(p−1) − 1 ≥ 0`; `Δ(ghost x)_j = 0` for `j ≥ 1` | Integral, consistent | None |
| §0.8 Teichmüller ghosts | `[b]`, `b ∈ R♭` | Ghosts `(b^(p^j))♯`; `Δ = ((b^(p^j))♯ − ((b^(p^(j−1)))♯)^p)/p = 0`, and `φ^(−1)δ[b] = 0` | Consistent | None |
| Route: `Δ(pz) = z − p^(p−1)s(z)^p` | `p = 2, 3` | `(2z − 4s(z)²)/2 = z − 2s(z)²`; `(3z − 27s(z)³)/3 = z − 9s(z)³` | Holds | None |
| Route: `Δ` of a product | `ℤ_2`, `y = z = 3` constant | `Δ(9) = (9 − 81)/2 = −36`; `9·(−3) + 9·(−3) + 2·9 = −36` | Holds | None |
| Route: `z ∈ V_m ⇒ z ∈ V_(m+1)`, `m ≥ 1` | General | `Δ(pz) ∈ V_(m+1)` because `pz` lies in every `V_m`; `p^(p−1)s(z)^p ∈ p·V_m ⊆ V_(m+1)`; base case `V_1 = ∏R` | Holds; `m ≥ 1` is stated | None |
| Route: `θ_j([a]) ≡ y_j` mod `p`, `j > 0` | `y` in every `V_m` | `(a^(p^j))^(0) = (y_0)^(p^j)`, and `y_j ≡ y_(j−1)^p ≡ … ≡ y_0^(p^j)` mod `p` | Holds | None |
| Check 2: zero ring | `R = 0` | Mathlib's `θ` requires `Fact ¬IsUnit (p : R)`; `p` is a unit in `0` | Check true | None |
| Headline §0.3 (untouched; `Suggested.lean`) | `ξ = p²`, `k = 𝔽_p`, `x = 1`, `n = 2` | Coordinate one of `p²` is `0`; in `ℤ/p²`, `p²·1 = 0` and `p·1 ≠ 0` | The hypothesis excludes this case; elaborates with `sorry` | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.8 | Mathlib `PreTilt` | `Mathlib/RingTheory/Perfection.lean` | yes | Inverse limit of `R/p` under Frobenius |
| §0.8 | Mathlib `WittVector.frobeniusEquiv` | `Mathlib/RingTheory/WittVector/Frobenius.lean` | yes | Needs `PerfectRing`, which `PreTilt` has |
| §0.8 | Mathlib `WittVector.fontaineTheta` | `Mathlib/RingTheory/Perfectoid/FontaineTheta.lean` | yes | Requires `Fact ¬IsUnit p` and `p`-adic completeness |
| §0.8 | Mathlib `WittVector.fontaineTheta_teichmuller` | same file | yes | `θ([x]) = x♯` |
| §0.8 | Mathlib `WittVector.mk_fontaineTheta` | same file | yes | `θ(x)` mod `p` is component 0 of `x_0` |
| §0.8 | Mathlib `WittVector.isAdicCompleteIdealSpanP` | `Mathlib/RingTheory/WittVector/Complete.lean` | yes | Perfect coefficient ring |

- Change: one section added at the end of Layer 0 with the next free id (after §0.7). No old line changed, no list line added, no Lean declaration added; outside the folder, only the folders this pull request owns change.
- Previous review: no finding open. Its one remark on untouched text (the integral-perfectoid predicate called absent) still stands; it is C03 here.
- Seeded sample: of the fourteen sampled sections only §0.8 lies in the change, and it carries no locator. The other thirteen are word for word as on `main`, so they were not re-checked in this mode.
- Library declarations opened at the pins: 6 Mathlib (table), plus `WittVector.eq_zero_of_p_mul_eq_zero`, `coeff_frobenius_charP` and `mem_span_p_iff_coeff_zero_eq_zero`; 8 Tau Ceti declarations in `ShiftedFontaineTheta.lean` and `TauCeti.Perfectoid.IsIntegralPerfectoid`.
- Source text read: BMS1 (arXiv v3) Lemmas 3.2–3.3, pp. 19–20, and the proof of Proposition 3.17, p. 25 (ghost components `(θ, θφ, …, θφ^(r−1))` of `θ_r`); venue Publ. Math. IHÉS 128 (2018), 219–397, verified on Numdam.
- Automatic checks: all passed at this head. The dependency check gives `depcheck: 104 roadmaps, 460 edges, 0 problem(s)` and the section check `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry`, at line 43. The one name reported as found nowhere, `Witt.witt_principal_quotient_p_torsion`, is declared at `Suggested.lean` line 43.
- Downstream use: PressureLawsAndTaggedPacketsPartIII §2.11's route through §0.8, 6 clauses, each with its provider:
  - `R` nonzero, `p`-torsion-free and `p`-complete → §0.8's hypotheses;
  - injective ring map → §0.8, and Tau Ceti `eq_zero_of_forall_fontaineThetaShifted_eq_zero`;
  - `φ` goes to the shift → §0.8;
  - the relation `θ_j − θ_(j−1)^p = p·θ_(j−1)(δx)` → §0.8;
  - the image is the sequences with every iterate of `Δ` integral → §0.8;
  - Teichmüller ghosts → §0.8 and Mathlib `fontaineTheta_teichmuller`.
- Filed text: none found.

Overlap check: searched main and every open head by object (`θ∘φ^j`, shifted `θ`, ghost map of a tilt, `lim_F W`). I read the hits in AInfCohomology (`θ̃ = θ∘φ^(−1)`, finite `θ_r`), ShortGRH/CrystallineRepresentationsAndKisinModules §§1.1–1.2 (`θ_n = θ∘φ^(−n)` for `O_C` only), PrismaticCohomology (cofree δ-ring `W(R)`), PerfectoidSpaces and PerfectoidQuotientsPartII. None states the two-sided ghost map or its image, so §0.8 is owned here, with its injectivity clause already in Tau Ceti (R01).

Source independence: changed passages only; 4 passages of §0.8 (statement, route, Checks, prerequisites) compared with 1 source (BMS1 Lemmas 3.2–3.3 and the proof of Proposition 3.17); nothing shared beyond notation; §0.8 cites no source; largest share of the README's locators BMS1 (16 citations in the body, the most of any key); arrangement not compared again, since no layer is added, removed or reordered.

Research link: §0.8 describes Fontaine's ring `A_inf(R) = W(R♭)` through the Frobenius twists `θ∘φ^j`. These are the maps Bhatt–Morrow–Scholze (2018, §3, Lemma 3.2 and Proposition 3.17) use to compare `A_inf` with the Witt vectors of `R`. PressureLawsAndTaggedPacketsPartIII §2.11 uses §0.8 to identify its ghost-sequence ring with `A_inf`. This rests on BMS1 as read, and on the README.

Scope: mainstream mathematics — the added §0.8 is the ghost-coordinate form, for p-torsion-free R, of A_inf(R) ≅ lim_F W_r(R) with ghosts θ∘φ^j (BMS1, Publ. Math. IHÉS 128 (2018), Lemma 3.2, p. 19; proof of Proposition 3.17, p. 25; venue verified on Numdam); its iterated-Δ image wording is proved in full.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
