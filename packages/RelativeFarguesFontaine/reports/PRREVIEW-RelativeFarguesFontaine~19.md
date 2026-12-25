# Review of RelativeFarguesFontaine (pull request #8415 at 16cd648)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `5006ff2`. The change is one new section, §3.10 (branch kernels of `A_inf ⊗ O_K`), unchanged since the previous review, which had no finding. Its three assertions, its count of factors and maps, its route and its four Checks were recomputed (on `ℚ(i)` at `p = 2, 3, 5`, on the Frobenius bookkeeping that selects the factor for each `j`, and on the generator criterion taken from PerfectoidSpaces P1.35) and are correct; its four supplier citations hold. Accepted, with one small correction and one format note, both carried over from the previous review and neither blocking; nothing is left for a human to decide.

## C01 — §3.10 does not say that, factor by factor, it is the explicit form of two results RelativeFarguesFontainePartII already states

A reader of §3.10 cannot tell that its content is planned elsewhere in general form, so an implementer may prove twice what could be proved once. On the factor `(𝔭,τ)`, where `E=K_𝔭` is totally ramified over `E_0=W(k_𝔭)[1/p]`, the kernels of the `e_𝔭` maps `ev_(j,κ)` are the degree-one points of `Y_E` over the point `(ξ_j)` of `Y_(E_0)`, and the third bullet says that `ξ_j⊗1`, primitive of degree `e_𝔭` there, is their product up to a unit. For the element `ξ_j` these are RelativeFarguesFontainePartII §2.13 (fibres of primitive points under totally ramified coefficient change; FF17 Proposition 2.3.19, p. 121) and §3.1 (factorisation of primitive equations), both stated over every algebraically closed `F`.

That roadmap consumes this one, so the pointer cannot stand on the *Needs:* line of §3.10. A sentence in the body would carry it, for instance: "On each factor this is, for `ξ_j`, the explicit integral form of the fibre and factorisation statements of RelativeFarguesFontainePartII §§2.13 and 3.1."

## N01 — The *Needs:* line of §3.10 (line 1419) could name the two pinned declarations its route uses

The route's splitting of `ℤ_p⊗_ℤ O_K` into the completions above `p` is Tau Ceti's `IsDedekindDomain.HeightOneSpectrum.adicCompletionIntegersSemilocalEquiv`, and the Eisenstein presentation `O_(K_𝔭)=W(k_𝔭)[T]/E(T)` is `TauCeti.IsTotallyRamified.exists_eisenstein_adjoin_eq_top`. Naming them would tell an implementer that these steps exist.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §3.10(i): `A_inf⊗_ℤ O_K=∏_(𝔭,τ) A_inf⊗_(W(k_𝔭),τ)O_(K_𝔭)` | `K=ℚ(i)`, `p=2,3,5`; `K=ℚ` | number of factors `Σ_𝔭 f_𝔭`: 1 (`e=2`), 2 (`f=2`), 1+1; `ℚ`: 1. Checks say 1, 2, 2, 1 | true | none |
| §3.10(ii): general rule for the factor | residue of `θ_j∘W(τ)` | `θ(φ^j[τ(x)])=(τ(x)^(p^j))♯`, residue `τ∘Frob^j`; equals `κ̄` iff `τ=κ̄∘Frob^(−j)`; this is `κ̄` iff `f_𝔭∣j` | true | none |
| §3.10(ii) on `ℚ(i)`, `p=3` | `j=0,1` | `[η♭]²=[−1]=−1`; `θ(φ[η♭])=η³=−η`; `ev_(1,κ)`: `X−[η♭]↦2η≠0`, `X+[η♭]↦0`; `j=0`: `X−[η♭]↦0` | true: factor `X=−[η♭]` for `j=1`, `X=[η♭]` for `j=0` | none |
| §3.10(ii): `θ_E` preceded by `φ_p^j⊗id` | any `(𝔭,τ)` | `φ^j∘W(κ̄∘Frob^(−j))=W(κ̄)`; composite `x⊗a↦θ(φ^j x)κ(a)=ev_(j,κ)(x⊗a)` | true | none |
| §3.10(ii): kernel `(T−c)` on the factor | general `e` | `A_inf[T]/(E^τ,T−c)=A_inf/(E^τ(c))=A_inf/ker θ_j=𝒪_C`; norm of `T−c` is `(−1)^e E^τ(c)≠0` in a domain | true, nonzerodivisor | none |
| route: digit criterion for `E^τ(c)` | Eisenstein `E`, `c=[c_0]` | `E^τ(c)≡c^e` mod `p`, first digit `c_0^e`; `|θ_j([c_0^e])|=|κ(T)|^e=|p|`; for `ℚ(i)`, `p=2`: `(2^(−1/2))²=2^(−1)` | P1.35(b) applies with `R=𝒪_C` | none |
| §3.10(iii): product of kernels `=(ξ_j⊗1)` | `ℚ(i)`, `p=2`, `π=1+i` | `π²−2π+2=2i−2−2i+2=0`; `∏(T−c_κ)≡E^τ(T)` mod `ξ_j` (both monic, same roots `1±√−1`); ranks over `𝒪_C`: 1 for one kernel, 2 for `(ξ_j)` | true; one kernel alone is not `(ξ_j)` | none |
| route: "in each prime, hence in their product" | distinct principal primes, quotients `𝒪_C` | primes of `𝒪_C` are `0`, `𝔪`, and `𝒪_C/𝔪` is a field, so the primes are incomparable; `x=a₁y`, `a₁∉P₂` gives `y∈P₂` | valid | none |
| count `Σ_𝔭 e_𝔭f_𝔭=[K:ℚ]`, `e_𝔭` maps per factor | `ℚ(i)`, `p=2,3,5` | `2·1`, `1·2`, `1+1`, each 2; per factor 2, 1, 1 maps | true | none |
| ideal product over all `κ`, on one factor | `κ` not belonging to the factor | its kernel contains that whole factor, so it contributes the unit ideal there; each factor has `e_𝔭≥1` maps | consistent with (iii) | none |
| wrong variant: "the factor of `κ̄` for every `j`" | `p=3`, `j=1` | `ev_(1,κ)` kills the factor of `κ̄` (value above) | excluded by the fourth Check | none |
| §3.1 (cited): `θ_E` surjective, principal regular kernel | `E=ℚ₂(i)`, untilt `𝒪_C` | kernel `(π−c)` with `θ(c)=κ(π)`, agreeing with `(T−c)` of §3.10 at `j=0` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.10 | RelativeFarguesFontaine §3.1 | yes | yes: `θ_E`:`W_OE(R⁺)→R♯+` surjective with principal regular kernel | identifies `ev_(j,κ)` on its factor |
| §3.10 | VectorBundlesAndIsocrystals Layer 0, “Ramified coefficient rings and coefficient changes” | yes, on main | yes: `W_(𝒪_E)(A)`, strict lifts of perfect `𝔽_q`-algebras, comparison under finite coefficient-field extensions | identifies the factor with `W_(O_E)(𝒪_C♭)` |
| §3.10 | PerfectoidSpaces P1.18/fontaine-theta-and-primitive-kernel | yes, on main | yes: `θ` surjective, kernel generated by a primitive nonzerodivisor; `(p−[p♭])` for `ℂ_p` | `ξ_j` through `φ^(−j)` |
| §3.10 | PerfectoidSpaces P1.35/frobenius-twisted-theta-kernels | yes, added by this pull request, unchanged since the previous review | yes: (a) `ker θ_j=(ξ_j)`; (b) the digit criterion, `𝒪_C` named among its examples | generator `E^τ(c)` |

Downstream use: §3.10 as PressureLawsAndTaggedPacketsPartIII reads it in its 2.11 and its supplier contracts, 7 clauses: `C`, `A_inf`, `φ_p`, `θ_j` → Mathlib `PreTilt`, `WittVector`, `WittVector.frobeniusEquiv`, `WittVector.fontaineTheta`; `K`, `O_K`, `κ` → Mathlib number fields and ring maps; `ℤ_p⊗O_K` → Tau Ceti `adicCompletionIntegersSemilocalEquiv`; the factors → VectorBundlesAndIsocrystals Layer 0; `θ_E` → §3.1; the generator criterion → PerfectoidSpaces P1.35(b); the product of kernels → §3.10(iii). The consumer's account of §3.10 agrees with §3.10 clause for clause.

Overlap check: read RelativeFarguesFontainePartII, VectorBundlesAndIsocrystals, FarguesFontaineDiamonds; shared: the fibres of degree-one points under totally ramified coefficient change and the factorisation of primitive elements, owner RelativeFarguesFontainePartII §§2.13 and 3.1 over any algebraically closed `F`; §3.10 is their explicit integral form for `ξ_j` and restates neither (C01). Nothing else is shared.

- Previous review (at ceecbcd): no finding. Its C01 and N01 are not applied, the folder being unchanged since; both are repeated above. Between that head and this one only PerfectoidQuotients changed; PerfectoidSpaces P1.35, which §3.10 cites, is unchanged.
- Changed passages: §3.10 only. No other section of this roadmap cites it; §§3.1, 4.9 and 4.12 agree with it. None of the fifteen seeded-sample targets lies in changed or affected text; the README flags no locator as unverified.
- Library declarations opened at the pin: Tau Ceti `IsDedekindDomain.HeightOneSpectrum.adicCompletionIntegersSemilocalEquiv` (`RingTheory/DedekindDomain/AdicValuation/Semilocal.lean`), `TauCeti.IsTotallyRamified.exists_eisenstein_adjoin_eq_top` (`NumberTheory/LocalField/Eisenstein/TotallyRamified.lean`).
- Cross-roadmap citations resolved: 3 on the *Needs:* line (table), 2 for C01 (RelativeFarguesFontainePartII §§2.13, 3.1 on main), 3 consumer citations of §3.10 in PressureLawsAndTaggedPacketsPartIII.
- Automatic checks: all passed. My runs: dependency check `depcheck: 125 roadmaps, 570 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 5006ff29e224`; `lake env lean` on `TauCetiRoadmap/RelativeFarguesFontaine/Suggested.lean` (unchanged by the pull request): 14 `sorry` warnings, no error, no other warning.
- Record and overlap: no layer or item removed or renumbered (25 insertions, 0 deletions); no fingerprint changes. #4629 and #6810 also change this roadmap, both merge cleanly with this head, and neither adds an id this one adds.
- Pull request text: the description says this folder "gains §3.10 at the end of its Layer 3. Nothing else in those folders changes"; the head agrees (one section, no Lean change).
- Filed text: none found.

Source independence: 6 passages compared, changed passages only (the statement of §3.10, its count line, its three route paragraphs, its Checks), with 1 source, FF (2017) §§2.3.4–2.4, as the previous review read it; none shared: §3.10 has no source line, and its number-field setting and `ℚ(i)` examples have no counterpart there. Contents not compared: the change adds, removes and reorders no layer.

Research link: §3.10 is the explicit integral form, over a number field, of Fargues–Fontaine's coefficient change for degree-one points and their factorisation of primitive elements (Astérisque 406, 2018, Proposition 2.3.19 and Théorème 2.4.1), which underlie the divisors of this roadmap's Layer 3; rests on the README Summary and FF §§2.3.4–2.4.

Scope: mainstream mathematics — the change adds §3.10; on each local factor it is Fargues–Fontaine, Astérisque 406 (SMF, 2018), Proposition 2.3.19 with Théorème 2.4.1, applied to ξ_j (venue confirmed on Crossref, DOI 10.24033/ast.1056; statements read in the authors' 2017 copy, pp. 121–122). The author's name matches no source author.

## Not verifiable

- Fargues–Fontaine, Astérisque 406, as published: not opened. The scope line is carried from the previous review, which read Proposition 2.3.19 and Théorème 2.4.1 in the authors' 2017 copy; this round re-read only the locator RelativeFarguesFontainePartII §2.13 gives for them.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
