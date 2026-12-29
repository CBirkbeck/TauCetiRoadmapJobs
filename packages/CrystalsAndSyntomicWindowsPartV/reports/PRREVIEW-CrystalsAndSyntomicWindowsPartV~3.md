# Review of CrystalsAndSyntomicWindowsPartV (pull request #9838 at 123463e)
**Verdict:** accepted

**Summary.** Accepted: the corrected Witt-vector citation supplies the completeness used in the trace argument, with no change to its statement or hypotheses. There are no findings, one small correction to the description and one carried format note. The automatic checks and Lean elaboration pass; nothing further is left for a human to decide beyond final approval.

## C01 — The validation paragraph needs to identify the folders excluded from its diff count

The validation paragraph reports “0 path(s)” without naming the folders excluded from that count, so a reader cannot tell whether it includes the two declared supplier additions. Changes must be confined to this roadmap and its declared supplier folders. The head also changes TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md and TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md. Replace the final clause of the validation paragraph with “There are no changes outside this roadmap and its two declared supplier folders.”

## N01 — In §2.2 (c), the letter ρ still names two maps

In TauCetiRoadmap/CrystalsAndSyntomicWindowsPartV/README.md, line 501 uses “a model m over some ρ” for a ring map, while line 520 uses “ρ = ρ_n” for the matrix realisation. Another letter for the first would remove the clash (previous N02).

## Previous findings

The review of 2fbda04 had no P1 or P2 findings. Its four nonblocking remarks are accounted for here:

- C01 — repaired: the description's Dependencies paragraph now identifies CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII as suppliers that must reach main first.
- C02 — repaired: README lines 506 and 692 now cite CrystalsAndSyntomicWindows §§1.1 (e) and 1.1 (f), covering completeness as well as reduction and regularity.
- N01 — repaired: both supplier READMEs now name this consumer: AbelianSchemesAndArithmeticModuli lines 4761–4762 and FiniteFlatGroupsAndIntegralPadicHodgeTheory lines 9557–9558.
- N02 — not repaired: README lines 501 and 520 still use ρ for the base ring map and the matrix realisation; carried as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.2 (c), completeness supplied by CrystalsAndSyntomicWindows §1.1 (e) | p = 2, k = 𝔽₂, W(k) = ℤ₂; constant sequence x_n = 1 | Partial sums 1, 3, 7; limit −1; differences −2, −4, −8 belong to 2^Nℤ₂ for N = 1, 2, 3. | The complete ring supplies the required weak sum. | Citation repaired. |
| §2.2 (c), reduction and regularity supplied by §1.1 (f)(i) | p = 2, W(𝔽₂) = ℤ₂, π = reduction modulo 2 | π(2) = 0; ker π = 2ℤ₂; 2x = 0 iff x = 0. | Reduction and regularity remain supplied. | No mathematical change. |

The rows for untouched statements stand as in the previous review, of 2fbda04; no Lean statement changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (c) | CrystalsAndSyntomicWindows §1.1 (e) | yes, #9840, README lines 237–240 | yes | Perfect rings have p-adically complete, separated, hence weakly complete Witt vectors. |
| 2.2 (c) | CrystalsAndSyntomicWindows §1.1 (f) | yes, #9840, README lines 260–266 | yes | Clause (i) supplies reduction and regularity for every perfect characteristic-p ring. |
| 2.2 (c) | CrystalsAndSyntomicWindowsPartIV §3.4 (g) | yes, #9807, README line 875 | yes | Comparisons at a reduction, including identity and composition laws. |
| 2.2 (c) | AbelianDualityAndLiftingPartII §1.1 (a) | yes, board package README line 117 | yes | Completeness implies weak completeness; finite reduction implies dagger-finiteness. |
| 2.2 (c) | AbelianDualityAndLiftingPartII §1.2 (e) | yes, board package README line 269 | yes | (UV) supplies universal vector extensions over a principal ideal domain, including a field. |
| 2.2 (c) | AbelianDualityAndLiftingPartII §3.5 (e) | yes, board package README line 635 | yes | (Mod)'s field clause supplies a model with precisely the verified ring hypotheses. |
| 2.2 (c) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | yes, README line 3594 | yes | The p-adic constants inject and are exactly the Frobenius-fixed Witt vectors. |

Overlap check: read the scope of CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartIV and FunctionFieldLeadingTermsPartIV. The base owns the Witt-vector interface; Part II owns logarithmic derivatives and Cartier theory; Part III owns weak universality and model coordinates; Part IV owns crystal comparisons; FunctionFieldLeadingTermsPartIV consumes this roadmap's trace identity. The citation repair transfers no ownership.

Dependency check: `depcheck: 167 roadmaps, 1147 edges, 0 problem(s)`.

Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. It resolved the open suppliers CrystalsAndSyntomicWindowsPartIII (#9802 at 4dbecf5), CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d) and AbelianDualityAndLifting (#9810 at 49522a4).

- Source locators: 3 checked in OAI26lib, FrobeniusPolynomials/CrystalInstance.lean: witt_test, private ext and fibreTrace; the finite-field hypotheses and six class inputs agree with §2.2 (c).
- Pinned library declarations: Mathlib/RingTheory/WittVector/Complete.lean, ker_constantCoeff (line 101) and isAdicCompleteIdealSpanP (line 119); TauCeti/RingTheory/WittVector/Units.lean, p_mem_nonZeroDivisors_iff_isReduced (line 252).
- Cross-roadmap citations: 7 rows resolved above; the corrected clause applies because every finite field is perfect.
- Automatic checks: all passed at this head, including the targeted build, dependency, section and supplier-gap checks; the independent dependency and section outputs are above.
- Lean: targeted build and direct elaboration passed with only four sorry warnings; one probe printed all 7 elaborated signatures, with no required binder lost. The unchanged one-tactic checks stand from 2fbda04.
- Filed text: one paragraph compared, §2 (c) of board issue 45405; departures: none. Beyond the filed text: no mathematical addition in this change.
- PR text and scope: title, prose and roadmap-summary block checked against the addition and current README; C01 only. No paths changed outside the three declared folders; metadata has core = true. Supplier consumer entries and the Mathlib-only prerequisite list of §A6.44 agree with their uses here.

Source independence: changed passages only — two citation-bearing lines compared with one source, OAI26lib, CrystalInstance.lean (witt_test, private ext and fibreTrace); no copied expression or reused material introduced. No layer was added, removed or reordered, so the prior arrangement assessment stands: independent, largest share OAI26lib, about 41 of 49 locators.

Research link: §2.2 (e) is an input of OAI26lib's formal proof of the Birch–Swinnerton-Dyer formula over function fields (CrystalSpec, CrystalInstance), which DivisorClassesOnSurfacesOverFiniteFields states given named inputs; §2.2 (f) follows the degree, determinant and resultant route of AbelianSchemesAndArithmeticModuliPartII §F1.3; §1.1 (b) is Demazure 1972, Ch. II §5. Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”) meets the published, personal and fit tests for the degree, trace-identity and realisation headlines and the crystal notions, all in OAI26lib's FunctionFieldBSD folder; field: arithmetic geometry; height one: Demazure, Springer LNM 302, 1972 (checked in Stix's bibliography); no cited source is the pull request author's; lowest rung extends Tau Ceti's determinant bound.

## Not verifiable

- Demazure 1972, Chapter II §5 remains settled as uncertified; this repair adds no reliance on it. No new verification limitation affects the changed passages.

## Source issues

- none

## For the human reviewers

- none
