# Review of DerivedDeRhamCohomology (pull request #7897 at 0fcf12c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 117 changed lines since `53d7dd4`. The change is a supplier addition, §0.27 on p-bases of rings of characteristic `p` (formal smoothness over a perfect base, p-basis members in `𝔪` independent in `𝔪/𝔪²`, and a derivation-count regularity criterion over a perfect field), with four Checks and seven declarations appended to `Suggested.lean`; the folder is unchanged since the previous review. Each statement, the route and each Check were recomputed and hold, the cited library declarations exist at the pins, and the three theorems compose as ResolutionInPositiveCharacteristicPartV §7.3 uses them. There is no finding; three small corrections and two format notes, all carried from the previous review and none blocking; nothing is left for a human to decide.

## C01 — The route of §0.27(c) applies §0.23, which is about differentials over `F_p`, to differentials over the perfect field `k`

An implementer following the route must supply a step the text does not state. The route uses §0.23 for `dim_κ Ω_(κ/k) = trdeg_k κ` (README lines 439–440) and to conclude that a family whose differentials form a basis of the differentials of `L` over `k` is a p-basis of `L` (lines 449–450). §0.23 states both facts for `Ω¹` over `F_p`. They carry over because a perfect `k` lies in the `p`-th powers, so `d` kills `k`; the pinned Tau Ceti has exactly this form: `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (`TauCeti/RingTheory/Kaehler/PBasis.lean`) take any base ring whose image lies in the `p`-th powers. The needs line names neither.

Nothing stated is false. Either add those two declarations to the needs line, or add at the first use the clause "`k` lies in the `p`-th powers, being perfect, so differentials over `k` and over `F_p` agree".

## C02 — The description says nothing else in the supplier folders changes, but this folder's `Suggested.lean` gains seven declarations

The description reads: "Supplier additions: `TauCetiRoadmap/DerivedDeRhamCohomology`, `TauCetiRoadmap/PurityForFlatCohomology` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". At this head `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` also gains four definitions and three theorems (lines 196–250), which is a proper part of the addition but is not what the sentence says. A wording that would be right: "Supplier additions: DerivedDeRhamCohomology §0.27 (four definitions and three theorems appended to its `Suggested.lean`) and PurityForFlatCohomology (a new section at the end of a layer); no other line of those folders changes."

## C03 — Untouched text: §0.23 is realised by the pinned Tau Ceti, and `Suggested.lean` still restates it with `sorry`

For a separate pull request. The new §0.27 identifies the p-basis of §0.23 with `TauCeti.IsPBasis`, while §0.23 (README lines 296–334) names only its own `DerivedDeRham.IsPBasis` and does not say the library proves it. The pinned Tau Ceti has `TauCeti.IsPBasis`, `TauCeti.isPBasis_iff_fintype`, `TauCeti.exists_isPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`) and `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (`TauCeti/RingTheory/Kaehler/PBasis.lean`), the last two over any base whose image lies in the `p`-th powers, so over `ZMod p`. `Suggested.lean` lines 51–80 still state `pBasis_kaehler_basis` and `kaehler_finiteDimensional_iff` with `sorry`. A later revision would keep §0.23's statements, add an `*In Tau Ceti:*` line naming these declarations, and drop the `sorry` restatements the library proves.

## N01 — The roadmap's own lists do not record §0.27

The downstream consumers name PurityForFlatCohomology §1.2 as the user of §0.26 (README lines 5413–5414) but not ResolutionInPositiveCharacteristicPartV §7.3 as the user of §0.27, and "From Tau Ceti" under the supplier contracts does not list the Tau Ceti declarations §0.27 uses. One line in each place would record them.

## N02 — Untouched text: the module docstring of `Suggested.lean` does not mention §0.27

The docstring (lines 10–15) lists by README section the statements the file makes on pinned carriers; the list now omits §0.27. An addition leaves old lines as they are, so this is for a later revision.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.27 definition (`pMonomialSum`, `IsPBasisFamily`) | zero ring; `ι` empty; `𝔽₂[t]`, `x = (t)`; `k[η]/(η²)` | `0 → 0` bijective; empty: `c ↦ c^p`; `t³+t+1 = 1² + (t+1)²·t`; `η ↦ η^p = 0`, not injective | Determines the object; rejects "basis over `R^p`" model on nonreduced rings | None |
| Field case equals §0.23 / `TauCeti.IsPBasis` | `𝔽_p(t)`, `{t}` | Frobenius injective, so bijectivity ⇔ p-monomials a `k^p`-basis; `isPBasis_iff_fintype` states that form over `(frobenius k p).fieldRange` | Holds | None |
| Cartier coefficients: additive, `c_e(a^p r) = a·c_e(r)` | `𝔽₂[t]`, `r = t³+t+1`, `a = t` | `c₀(r) = 1`, `c₁(r) = t+1`; `t²r = t² + (t²+t)²t`: `c₀ = t`, `c₁ = t(t+1)` | Holds | None |
| (a) p-basis ⇒ formally smooth over perfect base | zero ring; `𝔽₂[t]`; route's lift; wrap-around `x_i^p` | zero algebra lifts trivially; `(b+j)^p = b^p` for `j² = 0`; lift multiplicative since `F̃(x_i) = y_i^p`; `c₀(a) = a^(1/p)` gives `k`-linearity | True | None |
| (a) base must be perfect | `𝔽_p(u)/𝔽_p(s)`, `u^p = s` | p-basis `{u}`; `Ω = K·du ≠ 0`, finite inseparable ⇒ not formally smooth | Hypothesis necessary (Check 3) | None |
| (b) members in `𝔪` independent in `𝔪/𝔪²` | `k[s,t]_(s,t)` with `(s, s+t)` and `(s, t+1)`; a field | classes `[s],[s+t]` independent; only `s ∈ 𝔪`, `[s] ≠ 0`; field: no member in `𝔪 = 0` (0 in a family kills injectivity) | True: `D(x_j) = δ_ij` is a derivation into `κ`, kills `𝔪²` | None |
| (c) `dim Der_k(R,κ) = embdim R + trdeg_k κ`; regular ⇔ `≤ trdeg_k R` | cusp; node; `k[s,t]_(s)`; `k(t)` | `2+0 > 1`; `2+0 > 1`; `1+1 = 2`; `0+1 = 1` | Holds | None |
| Route: `trdeg_k R = dim R + trdeg_k κ` for non-domains | `k[x,y,z]_(x,y,z)/(xz,yz)`; node | `max(2,1) = 2 = 2+0`; `1 = 1+0`; product-of-polynomials argument valid as `k[X]` is a domain | Holds | None |
| (c) `isPBasisFamily_of_isPSpanningFamily` | `R = k` finite over `k`, `ι` empty; `k[t]_(t)`, `{t}`; cusp, one element | `0 ≤ 0`, `c ↦ c^p` bijective, regular; `1 ≤ 1`, p-basis; cusp: Der-dimension 2 > 1 so no single p-spanning element | True; `[Finite ι]` prevents `Nat.card` junk value | None |
| Route (c), last step, through §0.23 over `k` | `L = k(t)` | `Ω_(L/k) = Ω_(L/F_p)` since `d` kills `k = k^p`; Tau Ceti states the equivalence over such a base | True; step unstated | C01 |
| Checks 1–4 | `k[t]_(t)`; cusp at `p = 2, 3`; `𝔽_p(s^(1/p))`; `k[η]/(η²)` | `f/g = f g^(p−1)/g^p`; `𝔪/𝔪²` basis `t², t³`; degree-`p` purely inseparable; `(η·δ₀) ↦ 0` | All true, each tests something | None |
| Identifier 0.27 | Layer 0 headings at the merge base | 0.18–0.24 and 0.26 used; 0.27 free and uncited before the change | Correct | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.27 | DerivedDeRhamCohomology §0.23 (this roadmap) | yes | yes: p-basis ⇔ differentials form a basis | stated over `F_p`; the use over `k` is C01 |

§0.27 cites no other roadmap.

- Previous review's remarks: no finding; C01, C02, C03, N01, N02 are not repaired (the folder and the quoted sentence of the description are unchanged) and are written again above.
- Downstream use: ResolutionInPositiveCharacteristicPartV §7.3 steps 3 and 5, 6 clauses: local `R` essentially of finite type over perfect `k` → consumer; finite p-spanning family → consumer 7.2; at most `trdeg_k R` members → consumer 7.3; p-basis and regular → §0.27(c); formally smooth → §0.27(a); members in `𝔪` independent → §0.27(b). A scratch composition of (c) then (a) elaborates.
- Library declarations opened at the pins (all exist): Tau Ceti `TauCeti.IsPBasis`, `TauCeti.isPBasis_iff_fintype` (FieldTheory/Frobenius/PBasis.lean); `KaehlerDifferential.kerCotangentToTensor_injective_of_formallySmooth` (RingTheory/Kaehler/Conormal.lean); `Ideal.ringKrullDim_quotient_eq_toNat_trdeg_residueField`, `PrimeSpectrum.topologicalKrullDimAt_eq_ringKrullDim_localization_add_toNat_trdeg_residueField` (RingTheory/KrullDimension/FiniteType.lean); `TauCeti.formallySmooth_of_isRegularLocalRing` (RingTheory/RegularLocalRing/Smooth.lean); Mathlib `Algebra.FormallySmooth.of_perfectField`, `exists_isTranscendenceBasis_and_isSeparable_of_perfectField`, `Algebra.trdeg`, `IsRegularLocalRing`, `Algebra.EssFiniteType`, `Ideal.toCotangent`.
- Duplication: the pinned libraries have p-bases of fields only; a search of the roadmaps on main and the open heads finds p-bases of rings, and the three statements, only in this pull request. `exact?` on (a) and (c) finds only the new theorems themselves.
- Elaboration of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`: eleven `sorry` warnings (lines 63–243), nothing else. The elaborated types of the three new theorems agree with README (a)–(c). One-tactic probes (`infer_instance`, `simp_all`) close neither (a) nor (c).
- Dependency check: `depcheck: 131 roadmaps, 622 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 53d7dd4294cb`. No file changes outside the pull request's own three folders.
- Record: against `53d7dd4`, 0 headings removed, 1 added (§0.27); 8 layers kept with their titles; 117 insertions, 0 deletions; no old line and no Lean declaration altered. §0.27 has no source line and no record line; its statements follow from §0.23 and the pinned declarations by the route given. The seeded sample (15 targets) lies outside the changed and affected passages; the README flags no locator as unverified.
- Filed text: none found.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology and PrismaticCohomologyPartII (main) and the open PrismaticCohomology and AInfCohomology; nothing shared with §0.27. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; §0.27 cites no source, and its 9 passages (definition, (a)–(c), the three routes, the Checks, the docstrings) were compared with the 3 cached texts of this roadmap, none shared beyond formulas; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 develop Bhatt's (2012) p-adic derived de Rham cohomology and its recovery of Fontaine's period rings (README summary, Bhatt12). The added §0.27 is the standard theory of rings with a p-basis, used by ResolutionInPositiveCharacteristicPartV §7.3 for regularity at blow-up points.

Scope: mainstream mathematics — §0.27 is stated in Berthelot–Messing (Grothendieck Festschrift I, Progr. Math. 86, Birkhäuser 1990), de Jong (Publ. Math. IHÉS 82, 1995), Tyc (Proc. AMS 103, 1988) and Kimura–Niitsuma (J. Math. Soc. Japan 32, 1980). Venues taken from the bibliographies of arXiv:1810.11853 and arXiv:2510.10582 and from the AMS index.

## Filed text

Filed text: none found.

## Not verifiable

- Berthelot–Messing 1990, de Jong 1995, Tyc 1988 and Kimura–Niitsuma 1980 were not opened in this round (the scope line is carried from the previous review); §0.27 cites none of them.

## Source issues

- none

## For the human reviewers

- none
