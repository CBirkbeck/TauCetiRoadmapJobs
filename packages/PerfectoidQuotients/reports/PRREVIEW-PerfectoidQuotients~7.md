# Review of PerfectoidQuotients (pull request #8415 at 16cd648)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 70 changed lines since `5006ff2`. The change adds §0.8 (the ghost map of Witt vectors of a tilt) at the end of Layer 0 and one sentence to the downstream consumers. I checked the statement, the route, both Checks, the new source paragraph against BMS1, every cited library declaration at the pins, and the consumer sentence against PressureLawsAndTaggedPacketsPartIII §2.11. The previous review's finding is repaired and no finding remains. There are two small corrections, both on untouched text and neither blocking, and nothing for a human to decide.

## C01 — Untouched text: four lists of PerfectoidSpaces sections in `README.md` (the *Needs:* lines at lines 866, 1113 and 1182, and the paragraph at line 1186) carry no section sign

"PerfectoidSpaces P0.6–P0.7, P1.20, P1.24–P1.25 and P4.15.1–P4.15.2" (line 866) and the three lists like it name the supplier once and then give bare ids. The repository's reader of *Needs:* lines is not sure that an id after the first belongs to PerfectoidSpaces, and drops it whenever this roadmap has a section of that number, so a supplier edge can be lost without a trace. No section of this roadmap has such a number today, so nothing is lost at this head. A separate pull request would write `PerfectoidSpaces §§P0.6–P0.7, P1.20, P1.24–P1.25 and P4.15.1–P4.15.2`, and the other three the same way. This pull request did not write these lines.

## C02 — Untouched text: `Suggested.lean` (module docstring, line 19) and README `## How to read the build` (line 88) call the integral-perfectoid predicate absent at the pins

The pinned Tau Ceti declares `TauCeti.Perfectoid.IsIntegralPerfectoid` in `TauCeti/RingTheory/Perfectoid/Integral/Basic.lean`, with the three conditions of the README's Summary. Neither sentence is touched by this pull request; the remark is carried from the previous review for a separate pull request, which would also decide whether the Layer 0 headlines become statable.

## Verified sound

Previous review (at `ceecbcd`), remark by remark:
- R01 (injectivity set as new work): repaired. §0.8 now reads "It is injective, already through the `θ_j` with `j ≤ 0`: this is the Tau Ceti theorem `TauCeti.WittVector.eq_zero_of_forall_fontaineThetaShifted_eq_zero`"; the route says "Injectivity is the Tau Ceti theorem above"; the three declarations are on the *Needs:* line.
- C01 (inputs of `δ` not on the *Needs:* line): repaired, by citing Tau Ceti's δ-structure on Witt vectors of a perfect ring (`TauCeti.instDeltaRingWittVector`, `TauCeti.frobenius_wittVector`, `TauCeti.DeltaRing.frobenius_sub_pow`); the step from `x_0 = 0` to `x = p·x′` left the route with the injectivity argument.
- C02 (consumer not named): repaired, lines 1205–1207.
- C03 (predicate called absent): untouched text, stands; C02 here.
- N01 (a locator): taken up, "Source: BMS1 Lemmas 3.2–3.4, pp.19–21".

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.8 ring map, `φ` ↦ shift | `R = ℤ_2`, `R♭ = 𝔽_2`, `W(R♭) = ℤ_2` | `φ = id`, every `θ_j = id`; ghost(x) constant x; shift of it is itself = ghost(φx) | Holds | None |
| §0.8 relation `θ_j − θ_(j−1)^p = p·θ_(j−1)(δx)` | `R = ℤ_3`, `x = 2` | LHS `2 − 2³ = −6`; `δ(2) = (2 − 8)/3 = −2`, RHS `3·(−2) = −6` | Holds | None |
| §0.8 injectivity, cited | Tau Ceti theorem elaborated: `p`-complete `A`, `¬IsUnit p`, `p ∈ nonZeroDivisors A`; `∀ n : ℕ, θ_(−n) a = 0 → a = 0` | Same class as "nonzero, `p`-torsion-free, `p`-complete"; uses only `j ≤ 0`, as §0.8 says | Citation states what is used | None |
| §0.8 injectivity: need for torsion-freeness | `R = 𝔽_p[[t]]` | `R♭ = 𝔽_p`, `W = ℤ_p`; `x = p ≠ 0`, every `θ_j(p) = p = 0` in `R` | Fails without it; hypothesis excludes it | None |
| §0.8 `δ` and `φ(x) = x^p + p·δ(x)` | Tau Ceti instance for `k` perfect of characteristic `p`; `R♭` is such | `frobenius = WittVector.frobenius`; `frobenius x − x^p = p·delta x` | Provided at the pin | None |
| §0.8: `Δ` ↔ `φ^(−1)δ` | General `x` | `Δ(ghost x)_j = θ_(j−1)(δx) = θ_j(φ^(−1)δx)`, division by `p` legitimate as `R` is torsion-free | Holds | None |
| §0.8 Teichmüller ghosts, `j ≤ 0` | `[b]`, `j = −n` | Tau Ceti: `θ_(−n)([b]) = (φ^(−n) b)♯ = (b^(p^(−n)))♯`; `Δ` of it `= 0` | Holds | None |
| Check 1 | `ℤ_2`; 1 before `j_0`, 3 from `j_0` | `Δ`: `0`, `(3−1)/2 = 1`, `(3−9)/2 = −3`; `Δ²` at `j_0`: `(1 − 0²)/2 = 1/2 ∉ ℤ_2` | True; tests the iterates | None |
| Check 2 | `R = 0` | `p` is a unit; Mathlib's `θ` needs `Fact ¬IsUnit (p : R)` | True | None |
| Route: `Δ(pz) = z − p^(p−1)·s(z)^p` | `p = 2, 3` | `(2z_j − 4z_(j−1)²)/2 = z_j − 2z_(j−1)²`; `(3z_j − 27z_(j−1)³)/3 = z_j − 9z_(j−1)³` | Holds | None |
| Route: `z ∈ V_m ⇒ z ∈ V_(m+1)` | General, `m ≥ 1` | `Δ(pz) ∈ V_(m+1)`; `p^(p−1)s(z)^p ∈ p·V_m ⊆ V_(m+1)`; base `V_1 = ∏R` | Holds | None |
| Source paragraph: projection to `W_r(R)` | BMS1 Lemma 3.3: `θ̃_r([x]) = [x^(r)]` | Ghost components `(x^(r))^(p^i) = x^(r−i)`, `i = 0..r−1`, i.e. `θ_(−r)([x]), …, θ_(−1)([x])` | As §0.8 says | None |
| Source paragraph: restriction ↔ `φ^(−1)` | BMS1 Lemma 3.2, last sentence; Lemma 3.4, second set of squares | `R∘θ̃_(r+1) = θ̃_r∘φ^(−1)`, `F∘θ̃_(r+1) = θ̃_r` | As §0.8 says; hypothesis (`π`-complete, `π ∣ p`) covers `p`-complete `R` | None |
| Consumer sentence (lines 1205–1207) | PressureLawsAndTaggedPacketsPartIII §2.11 | Its route: unit ball of a complete normed `ℂ_p`-algebra `A ≠ 0`, `p^n R` = ball of radius `p^(−n)`; cites §0.8 for `W(R♭) ≅ W(A)` | True; names a consumer and the section used, nothing else | None |
| Headline §0.3 (untouched; `Suggested.lean`) | `ξ = p²`, `k = 𝔽_p`, `n = 2` | `ξ.coeff 1 = 0`, not a unit; in `ℤ/p²`, `p·1 ≠ 0` | Hypothesis excludes it; elaborates with `sorry` | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.8 | Mathlib `PreTilt`, `WittVector.frobeniusEquiv`, `WittVector.fontaineTheta`, `WittVector.fontaineTheta_teichmuller`, `WittVector.mk_fontaineTheta`, `WittVector.isAdicCompleteIdealSpanP` | at the pin | yes | no other roadmap is cited by §0.8 |
| §0.8 | Tau Ceti `TauCeti.instDeltaRingWittVector`, `TauCeti.frobenius_wittVector`, `TauCeti.DeltaRing.frobenius_sub_pow`, `TauCeti.WittVector.eq_zero_of_forall_fontaineThetaShifted_eq_zero`, `TauCeti.WittVector.mk_fontaineThetaShifted_eq_coeff`, `TauCeti.WittVector.fontaineThetaShifted_teichmuller` | at the pin | yes | all six elaborate under `#check` |

- Change: one section at the end of Layer 0 under the next free id, one sentence in the downstream consumers; no old line changed, no Lean declaration added, no layer removed or retitled. Outside the folder only the pull request's own folders change.
- Source locators checked against the text: 1 (BMS1 Lemmas 3.2–3.4, printed pp. 19–21; BMS1 lines 863–1003). The locator is one the README already gives in §0.2. Of the seeded sample only §0.8 lies in the change; the other thirteen sections are as on `main`.
- Library declarations opened at the pins: 10 (4 Mathlib, 6 Tau Ceti) by `#check` in a probe file, with `fontaineThetaShifted` and the δ-instance read in `TauCeti/RingTheory/Perfectoid/ShiftedFontaineTheta.lean` and `TauCeti/RingTheory/DeltaRing/WittVector.lean`.
- Automatic checks: all passed. Dependency check: `depcheck: 125 roadmaps, 565 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: one warning, `declaration uses sorry`, line 43. The check of citation signs reports the four lists of C01.
- Pull request's text: the description says that PerfectoidQuotients gains §0.8 at the end of Layer 0 and a sentence in its downstream consumers naming §2.11; the head agrees.
- Downstream use: PressureLawsAndTaggedPacketsPartIII §2.11's route through §0.8, 6 clauses: `R` nonzero, torsion-free, complete → §0.8's hypotheses; injective ring map → §0.8 with the Tau Ceti theorem; `φ` ↦ shift → §0.8; the relation with `δ` → §0.8; image = sequences with every `Δ`-iterate integral → §0.8; Teichmüller ghosts → §0.8 and Mathlib `WittVector.fontaineTheta_teichmuller`.
- Filed text: none found.

Overlap check: read PerfectoidQuotientsPartII, PrismaticCohomology, AInfCohomology; nothing shared (none states the two-sided ghost map of `W(R♭)` or its image; AInfCohomology has `θ∘φ^(−1)` and the finite `θ_r`, PrismaticCohomology the δ-structure of `W` of a perfect ring, which §0.8 takes from Tau Ceti). The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 5 passages of §0.8 (statement, route, Checks, source paragraph, consumer sentence) compared with 1 source (BMS1 Lemmas 3.2–3.4), none shared beyond notation; largest share of the README's locators BMS1; arrangement not compared, since no layer is added, removed or reordered.

Research link: §0.8 describes Fontaine's ring `A_inf(R) = W(R♭)` through the Frobenius twists `θ∘φ^j`, the ghost-coordinate form of `A_inf(R) ≅ lim_F W_r(R)` of Bhatt–Morrow–Scholze (2018, Lemmas 3.2–3.4), read in the source; PressureLawsAndTaggedPacketsPartIII §2.11 uses it, by the README.

Scope: mainstream mathematics — the added §0.8 is the ghost-coordinate form, for p-torsion-free R, of A_inf(R) ≅ lim_F W_r(R) (BMS1, Publ. Math. IHÉS 128 (2018), Lemmas 3.2–3.4, pp. 19–21, read in the text; venue verified on Numdam in the previous round); its description of the image is derived in full.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
