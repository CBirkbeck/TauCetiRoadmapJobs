# Review of DerivedDeRhamCohomology (pull request #7897 at 4c4c733)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 117 changed lines since `53d7dd4`. The change is a supplier addition: §0.27 on p-bases of rings in characteristic `p` (formal smoothness over a perfect base, p-basis members in `𝔪` independent in `𝔪/𝔪²`, and a derivation-count regularity criterion over a perfect field), with four Checks and seven declarations appended to `Suggested.lean`. Every statement, the route and each Check were recomputed and are correct, and the three theorems combine as ResolutionInPositiveCharacteristicPartV §7.3 uses them. There is no finding, only three small corrections (the route's use of §0.23 over a perfect base, the description, and one in untouched text) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The route of §0.27(c) applies §0.23, which is about differentials over `F_p`, to differentials over the perfect field `k`

Someone implementing the route has to supply a step that the text does not state. The route uses §0.23 twice, in README lines 439–440 and 449–450. The first use gets `dim_κ Ω_(κ/k) = trdeg_k κ`, and the second concludes that the family is a p-basis of `L` from a basis of the differentials of `L` over `k`. But §0.23 states both facts for `Ω¹` over `F_p`. They carry over because a perfect `k` lies in the `p`-th powers, so `d` kills `k`. The pinned Tau Ceti already has this in the needed form. `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (`TauCeti/RingTheory/Kaehler/PBasis.lean`) take any base ring whose image lies in the `p`-th powers, so they apply over `k`. The needs line names neither.

Nothing stated is false. One fix would add those two declarations to the needs line. Another would add the clause "`k` lies in the `p`-th powers, being perfect, so differentials over `k` and over `F_p` agree" at the first use.

## C02 — The description says nothing else in the supplier folders changes, but this folder's `Suggested.lean` gains seven declarations

A reader of the description would expect only README sections in this folder. The description reads: "Supplier additions: `TauCetiRoadmap/DerivedDeRhamCohomology`, `TauCetiRoadmap/PurityForFlatCohomology` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". At this head, `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` also gains `pMonomialSum`, `IsPIndependentFamily`, `IsPSpanningFamily`, `IsPBasisFamily` and three theorems, at lines 196–250. Those declarations are part of the addition, as the rules for additions provide. A suggested wording: "Supplier additions: DerivedDeRhamCohomology §0.27 (four definitions and three theorems appended to its `Suggested.lean`) and PurityForFlatCohomology (a new section at the end of a layer); no other line of those folders changes."

## C03 — Untouched text: §0.23 is now realised by the pinned Tau Ceti, and `Suggested.lean` still restates it with `sorry`

This is for a separate pull request. A reader of §0.23 (README lines 296–334) is not told that the library proves it. The new §0.27 identifies §0.23's p-basis with `TauCeti.IsPBasis`, while §0.23 names only its own `DerivedDeRham.IsPBasis`. The pinned Tau Ceti proves every statement of §0.23:

- `TauCeti.IsPBasis`, `TauCeti.isPBasis_iff_fintype` and `TauCeti.exists_isPBasis`, in `TauCeti/FieldTheory/Frobenius/PBasis.lean`;
- `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, in `TauCeti/RingTheory/Kaehler/PBasis.lean`;
- `TauCeti.finiteDimensional_kaehlerDifferential_iff` and `TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential`, in the same file, both over any base whose image lies in the `p`-th powers, so over `ZMod p`.

`Suggested.lean` lines 51–80 still state `pBasis_kaehler_basis` and `kaehler_finiteDimensional_iff` with `sorry`. A later revision would add an `*In Tau Ceti:*` line to §0.23 naming these declarations, keep §0.23's statements, and drop the two `sorry` restatements from `Suggested.lean`.

## N01 — The roadmap's own lists do not record §0.27

The downstream consumers name PurityForFlatCohomology §1.2 as the user of §0.26 (README lines 5413–5414), but not ResolutionInPositiveCharacteristicPartV §7.3 as the user of §0.27. "From Tau Ceti" under the supplier contracts does not list the Tau Ceti declarations that §0.27 uses either. The rules for additions allow one line in each place.

## N02 — Untouched text: the module docstring of `Suggested.lean` does not mention §0.27

The docstring (lines 10–15) lists, by README section, the statements the file makes on pinned carriers, and that list now leaves out §0.27. The rules for additions keep old lines as they are, so this belongs to a later revision.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.27 p-monomial map and p-basis (`pMonomialSum`, `IsPBasisFamily`) | `𝔽₂[t]`, `x = (t)`; wrong model: independence over `R^p` only | `(c₀,c₁) ↦ c₀² + c₁²t`; `t³+t+1 = 1² + (t+1)²·t`, bijective. `k[η]/(η²)`, p = 2: `{η}` is an `R^p = k`-basis, yet `c₀ = η ↦ 0`, so not injective | Definition excludes the wrong model; matches Berthelot–Messing Def. 1.1.1 | None |
| Field case is §0.23 / `TauCeti.IsPBasis` | `𝔽_p(t)`, `{t}` | Frobenius injective on a field, so bijectivity ⇔ `k^p`-basis of p-monomials; `TauCeti.isPBasis_iff_fintype` gives that form | Holds | None |
| Cartier coefficients additive, `c_e(a^p r) = a·c_e(r)` | `𝔽₂[t]`, `r = t³+t+1`, `a = t` | `c₀(r)=1, c₁(r)=t+1`; `t²r = t² + (t²+t)²·t`, so `c₀ = t = t·1`, `c₁ = t(t+1)` | Holds | None |
| (a) p-basis ⇒ formally smooth over perfect base | `𝔽₂[t]/𝔽₂`; `𝔽_p(u)/𝔽_p(s)`, `u^p = s`; route's lift | Polynomial ring: smooth. `Ω = K·du ≠ 0`, finite type ⇒ not formally smooth (non-perfect base). `(a+j)² = a²` for `j² = 0` | True; base hypothesis necessary | None |
| (b) members in `𝔪` independent in `𝔪/𝔪²` | `k[s,t]_(s,t)` with `(s, s+t)`, `(s, t+1)`; a field | `[s],[s+t]` independent; only `s ∈ 𝔪`, `[s] ≠ 0`; field: `0` is never a member, subtype empty | True (dual derivations `D(x_j)=δ_ij` kill `𝔪²`) | None |
| (c) `dim Der_k(R,κ) = embdim R + trdeg_k κ`; regular ⇔ `≤ trdeg_k R` | cusp; node; `k[s,t]_(s)`; `k(t)` | `2+0 > 1`; `2+0 > 1`; `1+1 = 2 = 2`; `0+1 = 1 = 1` | Holds in all four | None |
| Route: `trdeg_k R = dim R + trdeg_k κ`, `R` not a domain | `k[x,y,z]_(x,y,z)/(xz,yz)` (plane ∪ line); node | `max(2,1) = 2 = 2+0`; `x+y` algebraically independent, `trdeg = 1 = 1+0` | Holds | None |
| (c) Lean `isPBasisFamily_of_isPSpanningFamily` | `R = k`, `ι` empty; `k[t]_(t)` with `{t}`, `{t+1}`; `k[t^(1/p^∞)]_(t)` | perfect ⇒ p-basis, regular; `1 ≤ 1`, both p-bases; perfect non-Noetherian: empty family p-spans, not regular (excluded by `EssFiniteType`) | True; `EssFiniteType` and `[Finite ι]` both used (no `Nat.card` junk) | None |
| Route (c) via §0.23 over `k` | `L = k(t)` | `Ω_(L/k) = Ω_(L/F_p)` as `dk = 0`; Tau Ceti states it over `k` directly | True, step unstated | C01 |
| Check 1: `{t}` p-spans `k[t]_(t)` | `f/g`, `g(0) ≠ 0` | `f/g = f g^(p−1)/g^p`, `f g^(p−1) = Σ h_e^p t^e` (k perfect) | Correct | None |
| Check 2: cusp not regular | `k[t²,t³]_(t²,t³)`, p = 2, 3 | `𝔪/𝔪²` basis `t², t³`; relation `X³−Y²` has zero differential at 0; `2 > 1` | Correct in every `p` | None |
| Check 3: base must be perfect | `𝔽_p(s^(1/p))/𝔽_p(s)` | p-basis `{s^(1/p)}`; purely inseparable of degree `p`, `Ω ≠ 0` | Correct negative control | None |
| Check 4: nonreduced has no p-basis | `k[η]/(η²)`, p = 2, 3 | `η^p = 0`, so `η·δ₀ ↦ 0`; general nonreduced: some `b ≠ 0`, `b^p = 0` | Correct | None |
| Identifier 0.27 | Layer 0 headings at the merge base | 0.18–0.24, 0.26 used; 0.27 unused and uncited before the change | Correct | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.27 | DerivedDeRhamCohomology §0.23 (this roadmap) | yes | yes: p-basis ⇔ differentials form a basis; finite p-basis ⇔ finite `Ω¹` | Over `F_p`; use over `k` is C01 |

§0.27 cites no other roadmap.

- Downstream use: ResolutionInPositiveCharacteristicPartV §7.3, steps 3 and 5, in the same pull request. It has 6 clauses: local `R`, essentially of finite type over perfect `k` → consumer, LocalUniformization §2.6(d); finite p-spanning family `u′_i`, `i ∈ Q` → consumer 7.2; `|Q| ≤ trdeg_k R` → consumer 7.3 step 2; p-basis and regular → §0.27(c); formally smooth → §0.27(a); members in `𝔪` independent → §0.27(b). A probe file composing the three theorems elaborates; it needs only `CharP R p` from Mathlib `charP_of_injective_algebraMap`.
- Library declarations opened at the pins:
  - Mathlib: `Algebra.FormallySmooth` (RingTheory/Smooth/Basic.lean), `Algebra.FormallySmooth.of_perfectField` (RingTheory/Smooth/Field.lean), `exists_isTranscendenceBasis_and_isSeparable_of_perfectField` (FieldTheory/SeparablyGenerated.lean), `Algebra.trdeg` (RingTheory/AlgebraicIndependent/Basic.lean), `IsRegularLocalRing` (RingTheory/RegularLocalRing/Defs.lean).
  - Tau Ceti: `TauCeti.IsPBasis` and `TauCeti.isPBasis_iff_fintype` (FieldTheory/Frobenius/PBasis.lean); `KaehlerDifferential.kerCotangentToTensor_injective_of_formallySmooth` (RingTheory/Kaehler/Conormal.lean); `Ideal.ringKrullDim_quotient_eq_toNat_trdeg_residueField` and `PrimeSpectrum.topologicalKrullDimAt_eq_ringKrullDim_localization_add_toNat_trdeg_residueField` (RingTheory/KrullDimension/FiniteType.lean); `TauCeti.formallySmooth_of_isRegularLocalRing` (RingTheory/RegularLocalRing/Smooth.lean); the p-basis Kähler file (C01, C03).
  - All cited names exist. The κ-structure on `𝔪/𝔪²` in (b) is `IsLocalRing.instModuleResidueFieldCotangentSpace`.
- Duplication: Mathlib and Tau Ceti have p-bases of fields only. Among the roadmaps on main and the open pull requests, only fields appear: valuation p-bases in PadicDifferentialEquationsAndRigidCohomology §RD.0.48, field p-bases in MetricUltraproductsOfNormedRings and LocalExplicitReciprocity. None has p-bases of rings, formal smoothness from a p-basis, or the derivation-count criterion.
- Source locators: §0.27 gives none, and its route derives each claim from §0.23 and pinned declarations. The seeded sample (15 targets) lies outside the changed and affected passages and was not checked. The README flags no locator as unverified.
- Elaboration of `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean`: eleven `sorry` warnings (lines 63, 73, 85, 96, 111, 139, 166, 181, 222, 232, 243), nothing else. `#check @name` of the three new theorems agrees with README (a)–(c). One-tactic probes (`infer_instance`, `simp_all`) close none of them.
- Dependency check: `depcheck: 76 roadmaps, 281 edges, 0 problem(s)`. Section check: 0 findings against `53d7dd4`. Files changed outside the folder lie in the pull request's own folders.
- Record: against `53d7dd4`, 0 headings removed and 1 added (§0.27); 8 layers kept with their titles; 117 insertions, 0 deletions; no Lean declaration removed or restated.
- Filed text: none found.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra and PrismaticCohomology (main), and PrismaticCohomology, AInfCohomology, RefinedTraceMethods, EnhancedDerivedSheaves and PadicPeriodRings (open). None shares an object with §0.27. ResolutionInPositiveCharacteristicPartV §2.1 (same pull request) restates the p-monomial map and the Cartier-coefficient laws for fields with a finite p-basis. The ring statement belongs here to §0.27, the earlier owner, so any citation is for that roadmap's own review.

Source independence: changed passages only. Compared 9 passages: definition paragraph, (a), (b), (c), routes (a), (b) and (c), the Checks, and three Lean docstrings. The sources were 2 readable texts: Drinfeld, arXiv:1810.11853 v3, Lemma 2.1.1 and Remark 2.1.5 (extraction lines 90–114), and Langer–Zhang, arXiv:2510.10582, §4 (extraction lines 514–551). Nothing is shared beyond formulas and the standard unique-expansion definition. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 develop Bhatt's (2012) derived de Rham cohomology recovering Fontaine's period rings. The added §0.27 is the theory of rings with a p-basis (Berthelot–Messing 1990, Tyc 1988, Kimura–Niitsuma 1980). ResolutionInPositiveCharacteristicPartV §7.3 uses it for regularity at blow-up points. This rests on the README's summary, Bhatt12, and arXiv:1810.11853 Remark 2.1.5.

Scope: mainstream mathematics — §0.27 is stated in Berthelot–Messing (Grothendieck Festschrift I, Progr. Math. 86, Birkhäuser 1990), de Jong (Publ. Math. IHÉS 82, 1995), Tyc (Proc. AMS 103, 1988) and Kimura–Niitsuma (J. Math. Soc. Japan 32, 1980). Venues taken from the bibliographies of arXiv:1810.11853 and arXiv:2510.10582 and from the AMS index.

## Filed text

Filed text: none found.

## Not verifiable

- Berthelot–Messing 1990 §1.1, de Jong 1995 Lemma 1.1.2 and Kimura–Niitsuma 1980 were not opened. I know their content only through arXiv:1810.11853, Remark 2.1.5, and arXiv:2510.10582, §4. §0.27 cites none of them.
- Tyc 1988 (DOI 10.1090/S0002-9939-1988-0943051-5): the sources service was refused by ams.org (HTTP 403).
- The consumer's OAI26lib files FR/PBasis.lean, FR/Etale.lean and FR/RegularLocalRing.lean were not opened. Their declaration names, as the consumer lists them, differ from §0.27's, and the repository states the Apache-2.0 licence.

## Source issues

- none

## For the human reviewers

- none
