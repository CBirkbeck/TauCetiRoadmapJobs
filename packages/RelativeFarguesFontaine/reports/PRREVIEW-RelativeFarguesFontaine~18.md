# Review of RelativeFarguesFontaine (pull request #8415 at ceecbcd)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 25 changed lines since `5006ff2`. The change adds one section, §3.10 (branch kernels of `A_inf ⊗ O_K`), as a supplier section for PressureLawsAndTaggedPacketsPartIII. Its three assertions, its count of factors and maps, its route and its four Checks were recomputed by hand: on `ℚ(i)` at `p = 2, 3, 5`, on the Frobenius bookkeeping that picks the factor for each `j`, and on the generator criterion it takes from PerfectoidSpaces P1.35. All of them are correct, and its four supplier citations hold, including P1.35, which this pull request adds. Accepted, with one small correction (a pointer to RelativeFarguesFontainePartII, which states the general form of what §3.10 computes) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — §3.10 does not say that, factor by factor, it is the explicit form of two results RelativeFarguesFontainePartII already states

A reader of §3.10 cannot tell that its content is planned elsewhere in general form, so an implementer may prove twice what could be proved once. Take the factor `(𝔭,τ)`, where `E=K_𝔭` is totally ramified over `E_0=W(k_𝔭)[1/p]`. There the kernels of the `e_𝔭` maps `ev_(j,κ)` are the degree-one points of `Y_E` lying over the point `(ξ_j)` of `Y_(E_0)`. The third bullet says that `ξ_j⊗1`, which is primitive of degree `e_𝔭` in that factor, is their product up to a unit. For the element `ξ_j`, these are RelativeFarguesFontainePartII §2.13 and §3.1, which hold over every algebraically closed `F`. §2.13 gives the fibres of degree-one points under totally ramified coefficient change (FF (2017) Proposition 2.3.19, p. 121). §3.1 factors a primitive element of degree `d` into `d` primitive elements of degree one (FF Théorème 2.4.1, p. 122). The route's norm `±E^τ(c)` is the norm of Proposition 2.3.19.

That roadmap consumes this one, so the pointer cannot go on §3.10's *Needs:* line. A sentence in the body of §3.10 would carry it, for instance: "On each factor this is, for `ξ_j`, the explicit integral form of the fibre and factorisation statements of RelativeFarguesFontainePartII §§2.13 and 3.1." Such a sentence adds no dependency edge: with it in the body, the dependency check reports no new edge, and it reports one only when the same citation is put on the *Needs:* line.

## N01 — The *Needs:* line of §3.10 (line 1419) could name the two pinned declarations its route uses

The route takes two steps from the pinned Tau Ceti: the splitting of `ℤ_p⊗_ℤ O_K` into the completions at the primes above `p` (`IsDedekindDomain.HeightOneSpectrum.adicCompletionIntegersSemilocalEquiv`), and the Eisenstein presentation of a totally ramified extension (`TauCeti.IsTotallyRamified.exists_eisenstein_adjoin_eq_top`). Naming them on the *Needs:* line would tell an implementer that these steps are already done.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §3.10(i): `A_inf⊗_ℤ O_K=∏_(𝔭,τ) A_inf⊗_(W(k_𝔭),τ)O_(K_𝔭)` | `K=ℚ(i)`, `p=2,3,5` | `Σ_𝔭 f_𝔭`: `p=2` gives 1 (e=2), `p=3` gives 2 (f=2), `p=5` gives 1+1. The Checks say 1, 2, 2 | true | none |
| §3.10(ii): the factor is `κ̄∘Frob^(−j)` | `ℚ(i)`, `p=3`, `j=0,1,−1` | `φ[η♭]=[η♭]³=−[η♭]`; `ev_(1,κ)`: `X−[η♭]↦2η`, `X+[η♭]↦0`, so `τ(i)=−[η♭]`, `τ=κ̄∘Frob`. `j=0` gives `κ̄`; `j=−1` gives `κ̄∘Frob` | true | none |
| §3.10(ii): general rule | residue of `θ_j∘W(τ)` | the residue map is `τ∘Frob^j`, equal to `κ̄` iff `τ=κ̄∘Frob^(−j)`, and this is `κ̄` iff `f_𝔭∣j` | true | none |
| §3.10(ii): `θ_E` preceded by `φ^j⊗id` | any `(𝔭,τ)` | `φ^j∘W(κ̄∘Frob^(−j))=W(κ̄)`, so `φ^j⊗id` maps factor `τ` onto factor `κ̄`; the composite is `x⊗a↦θ(φ^j x)κ(a)=ev_(j,κ)` | true | none |
| §3.10(iii): `∏_κ ker ev_(j,κ)=(ξ_j⊗1)` | `ℚ(i)`, `p=2`, `π=1+i` | kernels `(π−c_±)` with `θ_j(c_±)=1±√−1`; their product is `≡π²−2π+2≡0` mod `ξ_j`; quotient ranks over `𝒪_C`: 1 for one kernel, 2 for `(ξ_j)` | true; one kernel alone is not `(ξ_j)` | none |
| (iii) product against intersection | the same factor, `e=2` | `𝒪_C[π]/(E)→𝒪_C²` has Vandermonde determinant `2√−1≠0`, so `∩ ker=(ξ_j)` too and contains the product | consistent | none |
| route: digit criterion for `E^τ(c)` | `ℚ(i)`, `p=2` | first digit `c_0^e`; `|θ_j([c_0^2])|=|κ(π)|²=(2^(−1/2))²=|2|`, so P1.35(b) gives a generator | true | none |
| P1.35(b) as used, at `j≠0` | `t=ξ_j, pξ_j, [p♭]ξ_j` | `θ_j([t_0])=(t_0♯)^(p^j)`, of absolute values `|p|`, `0` and `|p|²`; only `ξ_j` generates | true | none |
| route: "in each prime, hence in their product" | distinct principal primes with quotient `𝒪_C` | incomparable, since `𝒪_C/𝔪=k_C≇𝒪_C`; from `x=a₁y` and `a₁∉P₂` follows `y∈P₂` | valid, though terse | none |
| route: norm of `T−c` | `e=2` | `det(·(T−c))=(−1)²E^τ(c)≠0` in the domain `A_inf`, so `T−c` is a nonzerodivisor | true | none |
| count `Σe_𝔭f_𝔭=[K:ℚ]` | `ℚ(i)`, `p=2,3,5` | `2·1`, `1·2`, `1+1`; each equals 2 | true | none |
| Check `K=ℚ` | `e=f=1` | one factor; `ev_(j,κ)=θ_j`, with kernel `(ξ_j)` | true | none |
| wrong variant "the factor of `κ̄` for every `j`" | `p=3`, `j=1` | `ev_(1,κ)` kills the factor of `κ̄`, as computed above | the variant is refuted, as the Check says | none |
| sign `[−x]=−[x]` | `p=3` against `p=2` | only the `p=3` Check uses it; it holds for odd `p` | true | none |
| generality against this roadmap | local `E/ℚ_p` against a number field `K` | the number-field form is the product of the local forms, and every finite `E/ℚ_p` is some `K_𝔭`; the base is a geometric point, as in FF chapter 2 | equivalent | none |
| §3.1 (cited): kernel of `θ_E` principal and regular | `E=ℚ₂(i)`, untilt `𝒪_C` via `κ` | kernel `(π−c)`, `c` Teichmüller with `θ(c)=κ(π)`; agrees with §3.10's `(T−c)` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.10 | RelativeFarguesFontaine §3.1 | yes, line 1141 | yes: `θ_E` of an `O_E`-untilt, surjective with a principal regular kernel | identifies `ev_(j,κ)` on its factor |
| §3.10 | VectorBundlesAndIsocrystals Layer 0, “Ramified coefficient rings and coefficient changes” | yes, on main | yes: `W_(O_E)(A)` and its comparison under finite coefficient-field extensions | identifies the factor with `W_(O_E)(𝒪_C♭)` |
| §3.10 | PerfectoidSpaces P1.18/fontaine-theta-and-primitive-kernel | yes, on main | yes: `ker θ` is generated by a primitive nonzerodivisor of degree one, and (c) its generators are the primitive elements | through `φ^(−j)`, gives `ξ_j` as generator of `ker θ_j` |
| §3.10 | PerfectoidSpaces P1.35/frobenius-twisted-theta-kernels | yes, added by this pull request | yes: (a) `ker θ_j=(ξ_j)`; (b) the digit criterion, for `R=𝒪_C` among others | `𝒪_C` is `p`-torsion free, complete and `p`-root closed |

Downstream use: §3.10 as PressureLawsAndTaggedPacketsPartIII 2.11 reads it (its comparison with 4.9(a) at `A=ℂ_p`), 7 clauses: `C`, `A_inf`, `φ_p`, `θ_j` → Mathlib `PreTilt`, `WittVector`, `WittVector.frobeniusEquiv`, `WittVector.fontaineTheta`; `K`, `O_K`, `κ` → Mathlib `NumberField.RingOfIntegers` and ring maps; `ℤ_p⊗O_K` → Tau Ceti `adicCompletionIntegersSemilocalEquiv`; the factors as `W_(O_E)(𝒪_C♭)` → VectorBundlesAndIsocrystals Layer 0; `θ_E` → §3.1; the generator criterion → PerfectoidSpaces P1.35(b); the product of the kernels → §3.10(iii). The consumer's account of §3.10 in its supplier contracts agrees with §3.10.

Overlap check: read RelativeFarguesFontainePartII, VectorBundlesAndIsocrystals and FarguesFontaineDiamonds, and also CohomologyComparisons §2.18, which uses `A_inf⊗_(W(k))O_K`. Shared: the fibres of degree-one points under totally ramified coefficient change and the factorisation of primitive elements, whose owner is RelativeFarguesFontainePartII §§2.13 and 3.1, over any algebraically closed `F`. §3.10 restates neither and is their explicit integral form (C01). Nothing else is shared.

- Changed passages: §3.10 only (lines 1396–1419). No section of this roadmap cites it or depends on it, and it contradicts none (§§3.1, 4.9 and 4.12 agree with it). None of the fifteen seeded-sample targets lies in changed or affected text, and the README flags no locator as unverified.
- Source locators checked against the text: FF (2017) §2.3.4 (Lemme 2.3.18 and Proposition 2.3.19, printed p. 121) and Théorème 2.4.1 (p. 122), read in the cached copy for the scope test. §3.10 has no source line.
- Library declarations opened at the pin: Tau Ceti `IsDedekindDomain.HeightOneSpectrum.adicCompletionIntegersSemilocalEquiv` (`RingTheory/DedekindDomain/AdicValuation/Semilocal.lean`) and `TauCeti.IsTotallyRamified.exists_eisenstein_adjoin_eq_top` (`NumberTheory/LocalField/Eisenstein/TotallyRamified.lean`); Mathlib `WittVector.frobeniusEquiv` (`RingTheory/WittVector/Frobenius.lean`).
- Automatic checks: the worker's run passed every check. My runs gave: dependency check "105 roadmaps, 477 edges, 0 problem(s)"; section check "0 finding(s) against 5006ff29e224"; full gate zero on every check except changes outside the folder, and those were the three files of PressureLawsAndTaggedPacketsPartIII, the new roadmap this pull request adds. `lake env lean` on `TauCetiRoadmap/RelativeFarguesFontaine/Suggested.lean` (unchanged) gave 14 `sorry` warnings, no error and no other warning. Of the signature leads, the "dropped" `hπ`, `hK` are present as unnamed arrows; `ExactSquare`'s `kernel` field forces the square to commute without the tower instances.
- Fingerprints: no unit of this folder changes fingerprint, since §3.10 is new. Layer 3's Dependencies paragraph does not name P1.35, but §3.10's *Needs:* carries it. A sentence appended there would move the fingerprint of Layer 3 and of each of its sections, so it is not asked for.
- Overlap with open pull requests: #4629 and #8323 also change this roadmap. Both merge cleanly with this head, and at both heads Layer 3 ends at §3.9, so no id collides. No id this README cites is dropped, and this pull request drops none.
- Pull request text: the description lists this folder among the supplier additions ("new sections at the end of a layer … nothing else in those folders changes"), and the head agrees: one section, 25 added lines, no Lean change. The previous report (of #8323 at 0ab3aec) had no finding, and its two format notes concern §0.12 as #8323 rewrites it, text this pull request does not touch.
- Filed text: none found.

Source independence: 6 passages compared, changed passages only (§3.10's statement, its count line, its three route paragraphs and its Checks), with 1 source, FF (2017) §§2.3.4–2.4 (pp. 121–123). None is shared: §3.10 has no source line, and its wording, its integral number-field setting and its `ℚ(i)` examples have no counterpart there. Contents not compared: the change adds, removes and reorders no layer.

Research link: §3.10 is the explicit integral form, over a number field, of Fargues–Fontaine's coefficient change for degree-one points and their factorisation of primitive elements (Astérisque 406, 2018, Proposition 2.3.19 and Théorème 2.4.1), which underlie the divisors of this roadmap's Layer 3; rests on the README Summary and FF §§2.3.4–2.4.

Scope: mainstream mathematics — the change adds §3.10; on each local factor it is Fargues–Fontaine, Astérisque 406 (SMF, 2018), Proposition 2.3.19 with Théorème 2.4.1, applied to ξ_j (venue confirmed on Crossref, DOI 10.24033/ast.1056; statements read in the authors' 2017 copy, pp. 121–122). The author's name matches no source author.

## Not verifiable

- Fargues–Fontaine, Astérisque 406, as published: not opened. The numbering of Proposition 2.3.19 and Théorème 2.4.1 was read in the authors' 2017 copy, which the roadmap cites as FF (2017); the scope test rests on that copy and on the Crossref record.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
