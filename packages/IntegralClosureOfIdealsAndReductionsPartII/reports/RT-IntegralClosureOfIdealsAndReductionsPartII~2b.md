<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26716#issuecomment-7488370572 -->
Red team round 2 pass b (claude) of 87e6422

Verdict: accepted

**Source independence:** 20 passages compared with 3 sources (17 with huneke-swanson: the statements of §§8.3, 9.3 (c), 10.2, 11.3, 12.1 (c), 12.5 (i), 12.6 (b), 12.7 (b), 13.1 (c), 8.2 (a), the definition of §8.1 (c), and the routes of §§5.5, 7.3, 7.5 (c), 10.3 (d), 12.5 (b), 12.5 (i) beside the book's proofs; 2 with stacks-algebra, §§7.1 (c), 11.4; 1 with lejeune-teissier, §7.6), none shared beyond statements that can be written in one way only (longest shared run seven words, huneke-swanson line 4882; closest route, §12.5 (i), see N01); largest share huneke-swanson, about 210 of about 240 locators; contents compared with huneke-swanson: independent (Layer 9 takes its §§8.1, 8.2, 8.5, 8.3, 8.4, 8.6 in another order and merges 8.3.9 with 8.4.3; Layer 12 joins its §§10.1–10.5 with 5.4, 9.3, B.4 and B.5; Layers 5, 6, 8, 10 each regroup three or more chapters; the order of Layers 7, 9, 11, 12, 13 is forced by the *Needs:* lines of §§12.2, 12.7 and 13.2).

**Research link:** rests on the README and huneke-swanson: the headlines are the theorems of Rees (valuations, analytic unramifiedness, multiplicity), Ratliff, McAdam, Burch and Böger as Swanson–Huneke (2006) give them; the README's scope names Lipman (1969), Temkin (2023), Das–Roy (2024) and Kodiyalam–Verma (2025) as work that uses or continues them.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). One small correction and one format note, neither blocking. Every line of
`packages/IntegralClosureOfIdealsAndReductionsPartII/README.md` (2018 lines) and of
`packages/IntegralClosureOfIdealsAndReductionsPartII/Suggested.lean` (381 lines) was read. No Lean
was run in this pass (the pass is read-only): the elaborated types of the 32 declarations at this
head were compared one by one with their README statements; none has lost a binder and nothing was
changed.

## Round 1, finding by finding

Round 1 raised no finding; its seven small corrections and four format notes are all applied at
this head, and none of the repairs introduced an error that I could find (each repaired statement
was recomputed, see the second table below).

| Round-1 remark | Repaired passage at this head | Status |
|---|---|---|
| pass a, C01: rationality of `v̄_I` needs no hypothesis on minimal primes | §12.3, lines 1353–1363: "The formula needs `I` in no minimal prime, the rationality does not: for every ideal `I` of a Noetherian ring, `v̄_I` takes values in `ℚ≥0 ∪ {∞}`", with the reduction modulo minimal primes as route; new Check lines 1370–1373; §7.6 Check line 638 "rational or `∞`"; `asymptoticSamuelFunction_eq_top_or_exists_div` (Lean lines 264–270) has no `hI` | repaired |
| pass a, C02: HS Lemma 5.4.4 stated nowhere | §12.5 (i), lines 1431–1434, both parts with hypotheses; route lines 1470–1476; §12.5 (b) and §12.6 (c) cite the part used; §12.2 (b) route (lines 1322–1327) states the content of HS Lemma 10.2.1 and Proposition 10.2.3 | repaired |
| pass a, C03: §12.6 (b) restricts HS Theorem 10.4.2 silently | lines 1498–1499: "corrected here to `P ⊇ I`: for `P ⊉ I` the localization `I_P` is the unit ideal, of analytic spread `1`"; instance in the first Check, lines 1521–1523 | repaired |
| pass a, N01 = pass b, C01: three *Needs:* lines | §7.5 line 608 "base §§1.1, 1.5"; §10.1 line 1005 "§§5.2, 5.4, 5.5, 8.1"; §13.2 line 1722 "…, 12.5, 12.10, 13.1" | repaired |
| pass a, N02: order of the conditions of §7.3 (b) | lines 531–532: "the first and third conditions are HS Theorem 6.8.3 (1) and (2); the second, with all ring maps, is proved here" | repaired |
| pass b, C02: the closure used by TorsionCohomologyInfrastructure §0.7 | §6.2 lines 287–291 (closure of the image of `I`; equal to `(IS)‾` for `S` integral over `R`, with the reason); Check lines 306–308; scope paragraph lines 1814–1816 | repaired |
| pass b, C03: first Check of §12.8 | lines 1593–1598: the three facets `a + b = 1`, `a + c = 1`, `a + b + c = 2` of the Newton polyhedron of `(X², XY, XZ, YZ)` | repaired |
| pass b, C04: Kodiyalam–Verma, Theorem 1 | lines 1846–1850: Rees algebras of submodules of free modules, multi-Rees algebras as the case `M = I₁ ⊕ ⋯ ⊕ I_r` | repaired |
| pass b, N01: EGA III range | line 1840: "(2.3.5)–(2.3.7)", as in the reference list | repaired |
| pass b, N02: §12.4 and HS Corollary 10.2.4 | lines 1387–1389: "stated there for every ideal and corrected here" | repaired |

## C01 — The finiteness statement of §11.2 (c) is for every analytically unramified local ring, while the corollary cited for it is about domains

A reader who opens the citation finds less than the item states. §11.2 (c) (lines 1169–1171) says
that for an analytically unramified Noetherian local ring the integral closure in the total ring of
fractions is a finite module, and the list of sources heading the section gives HS Corollary 4.6.2
(1) for it; that corollary (huneke-swanson line 3646) is stated for a Noetherian semi-local
*domain*. The statement is true as written: such a ring `R` is reduced, its closure is the product
over the minimal primes `P` of the closures of the domains `R/P` (the product decomposition already
used in §6.5), each `R/P` is analytically unramified by (a), and a finite product of finite
`R/P`-modules is a finite `R`-module; the route given (through the normalization of `R̂`) also
covers it. Smallest change: after the citation add "for a domain; the reduced case follows by the
product decomposition of §6.5 and (a)".

## N01 — The route of the second claim of §12.5 (i) keeps the source's proof step by step

The four clauses of lines 1473–1476 are those of the proof of HS Lemma 5.4.4 (2) (huneke-swanson
lines 4892–4895) in the same order, with the same letters and exponents (`P^k ⊆ I + p`, the element
`x`, `P^{2nk} ⊆ (I + p)^{2n} ⊆ Iⁿ + pⁿ`); the longest run of shared words is five. The formulas are
forced and the idea is nobody's, so this is no finding, but the passage is new at this head and is
the one place where the README's wording sits closest to the book's. A wording that keeps the idea
and drops the source's bookkeeping would be: "Since `p` is minimal, some `x ∉ p` kills a power
`p^k` (an element of the other primary components of `0`); the closures `(Iⁿ)‾` intersect in the
nilradical (the formula quoted in (b)), so `x ∉ (I^k)‾` after enlarging `k`. As `P` is the radical
of `I + p`, for each `n ≥ k` a power of `P` lies in `Iⁿ + pⁿ`, and `x` times it lies in `Iⁿ ⊆ J`;
but `x ∉ J`, because `J ⊆ (Iⁿ)‾ ⊆ (I^k)‾`. So `J : x` is a proper ideal containing a power of the
maximal ideal `P`."

## Verified sound

**Counts.** Declarations read: 32 (14 definitions, 18 theorems). README targets read: 48 numbered
sections in 9 layers, with all their Checks and the layer Examples. Source locators opened in this
pass: about 98 (74 in huneke-swanson, 14 errata entries, the 7 Stacks tags, 3 in lejeune-teissier).
Checks recomputed: all the computational ones (about 100); none is false, vacuous or a restatement.
Sibling citations checked: 13 sections of the base at the head of its open pull request and 19
sections or named targets of 11 roadmaps on main, all present with the content cited. Pinned
declarations opened: 36 in Mathlib, 15 in Tau Ceti, all present under the names and files the
supplier contracts give.

**Dependency check** (the merge-order direction check, run at this head):

```
depcheck: 48 roadmaps, 214 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. Every supplier but the base is on main. The base,
IntegralClosureOfIdealsAndReductions, is an open pull request that adds a new roadmap folder (an
allowed supplier) and is not in the merge order. Its README and `Suggested.lean` at that head were
read in full: Conventions and §§1.1–1.6, 2.1–2.3, 3.1–3.3, 4.1 exist with the statements this
roadmap cites (§1.3 for finitely generated `I`, used here only over Noetherian rings or for
finitely generated ideals; §2.2 with infinite residue field, used here after passing to `R(X)`;
§3.2 (2), (3); §3.3 with `((I^ℓ)‾)ⁿ = (I^{ℓn})‾`, which is what §13.2 uses), the Checks pointed to
are there (§2.2 over `𝔽₂` and `𝔽₄`, §3.3 for `k[ε]/(ε²)`, the Layer 1 Example), and the six
repeated definitions have the same bodies. The namespaces differ, so no fully qualified name is
shared. Declared supplier gaps: none, and none is needed.

**Suppliers on main, resolved again.** DeformationAndDerivedPatchingAlgebra §3.11 (cumulative
function and eventual polynomial), §3.12 (`multiplicityCoefficient`, `e_(I^r)(M) = r^d e_I(M)`,
completion, flat local maps with `m_B = m_A B`, the factor `[k_B : k_A]`), §3.13 (`A(t)`,
superficial elements over an infinite residue field, equality with `length(M/(x)M)` exactly for
Cohen–Macaulay `M`, formally unmixed with its implication to equidimensionality);
DeformationAndDerivedPatchingAlgebraPartII §K3.6 (both statements, as quoted);
PadicLocalLanglandsForGL2Qp §0.5; GroebnerGeometry §4.2; AdicSpacesPartIII §R2.10
*adic-local-flatness-criterion* with its Noetherian form; SchemeAndStackFoundations §§0.7a, 0.16
(*IsCatenary.test_nagata*), 0.17, 0.20 (`Ring.IsJapanese.of_complete_local`,
`Ring.IsNagata.of_complete_local`, *IsNagata.of_finiteType*, *IsNagata.integralClosure_finite*),
0.21 (`excellent_examples`), 4.13; LogicAndDefinabilityInNumberTheoryPartII §6.3;
ClassicalAdicEtaleCohomology §5.3; TorsionCohomologyInfrastructure §0.7;
LocalFieldsRamificationPartII, Conventions; AdicCoefficientsAndComparisonsPartII §4.2.

**Pins.** `TauCeti.Excellence.IsUniversallyCatenary` (`TauCeti/RingTheory/UniversallyCatenary.lean`)
is a class with fields `isNoetherianRing` and catenarity of the finite-type algebras in the
universe of `R`, which is what `tfae_isUniversallyCatenary_satisfiesDimensionFormula` needs;
`TensorProduct.toIntegralClosure_bijective_of_smooth` is stated for an arbitrary algebra `B`;
`Ideal.Filtration.submodule_fg_iff_stable` asks for finitely generated pieces;
`TauCeti.IsIntegralClosure.isNoetherianRing` asks for dimension at most one and `L` finite over
`K`; `TauCeti.Ring.IsNagata` extends `IsNoetherianRing` (so the ideals of §11.4 are finitely
generated) and `IsNagata.quotient` is an instance there; `Valuation.leIdeal` is an ideal of the
valuation's integers, as §7.2 uses it ("preimages of"). Searched by object in both libraries: Krull
domains, Rees valuations, the asymptotic Samuel function, the dimension formula for extension
domains, formal equidimensionality, analytic spread, fibre cone, integral closure of an ideal,
analytic unramifiedness, superficial elements, reductions: no declaration states any target.

**Ownership.** The board's package ReesValuationsAndNormalizedBlowUps holds only a target
description from which this roadmap was designed; it is not a second plan. Roadmaps on main and
the open heads were searched for the same objects as above: uses only, no second owner. Ownership
against open pull requests was checked through the search over their heads, not by reading each.

**Headlines and padding.** Headlines of the Summary: valuative criterion (all rings, Noetherian
form, `v̄_I(r) ≥ c`); Rees valuations (existence, uniqueness, `v̄_I` through them, rationality,
asymptotic primes); Ratliff (colon, heights, dimension formula theorem), `ht I ≤ ℓ(I) ≤ dim R`,
Burch, McAdam; Rees and Böger; with Mori–Nagata and Rees's birational finiteness. All are stated
and none through a stand-in; the docstring's claim that none is unstatable is right. One-tactic
probe: the nearest case, `IsReesValuationSet.div_le_asymptoticSamuelFunction_iff`, needs the
criterion of §7.6 and the power law `v̄_I(x^q) = q·v̄_I(x)` (a convergence statement), so it is
not padding; every definition is used by a stated theorem. Policy: the pull request changes only
the package folder; no `lemma`, `set_option`, `#eval`, sorry'd data, pull-request number, process
word or machine path in the README or the Lean file; all 32 Lean names occur in the README.

### Table: declarations of `Suggested.lean`

| Declaration | Context | Instances and values on each side | Result |
|---|---|---|---|
| `IsIntegralOverIdeal`, `idealIntegralClosure` | `{R} [CommRing R]` | `(x²,y²) ⊂ k[x,y]`: `xy` root of `T² − x²y²`, yes; `x`: order `1 < 2`, no | bodies equal the base's |
| `fibreCone`, `analyticSpread` | `[IsLocalRing R]` | `I = 0`: `k`, `ℓ = 0`; `I = R`: `k[t]`, `ℓ = 1`; nilpotent `I`: finite-dimensional, `ℓ = 0` | bodies equal the base's |
| `hilbertSamuelFunction`, `multiplicityCoefficient`, `IsHilbertSamuelPolynomial` | `(A : Type u) (M : Type v)` explicit | `k[[x,y]]`, `m²`: `(n+1)(2n+3)`, `2!·2 = 4`; Artinian: constant `λ(A)` | sound |
| `idealOrder`, `asymptoticSamuelFunction` | `{R}` | `(x²) ⊂ k[x]`: `⌊n/2⌋/n`, sup `1/2`; nilpotent `x`: some `ord = ⊤`, then all later ones, value `⊤`; `I = R`: `⊤`; `x = 1`, `I` proper: `0` | sound; index `n + 1` avoids `0/0` |
| `mem_idealIntegralClosure_iff_forall_valuationRing` | `R V : Type u` | zero ring: T/T; field, `I = 0`, `r = 1`: `V = k`, F/F; `(x²,y²)`, `xy`: T/T, `x`: F/F | true as typed |
| `…_iff_forall_isNoetherianRing_valuationRing` | `[IsNoetherianRing R]` | field, `I = 0`, `r = 1`: the field is an admitted `V`, F/F; `k[ε]/(ε²)`, `I = 0`, `r = ε`: T/T | true |
| `natCast_le_asymptoticSamuelFunction_iff` | `[IsNoetherianRing R]` | `c = 0`: T/T; `(x²)`, `x`, `c = 1`: `1/2 ≥ 1` F, `x ∉ (x²)` F; `I ⊆ P` minimal, `c ≥ 1`: `v̄ ≥ 1` forces some `rᵐ ∈ I ⊆ P`; `r = 0`: T/T | true |
| `SatisfiesDimensionFormula` | `[IsDomain R]`, `S : Type u` | `k ⊂ k[x,y]`, `(x)`: `1+1 = 0+2`; `k[x] ⊂ k[x]_{(x)}` is not of finite type, not tested by the definition | matches HS B.3.3 (line 18561) |
| `height_le_analyticSpread_and_…` | `I ≠ ⊤` | `I = 0`: `0 ≤ 0 ≤ d`; nilpotent `I`: `0 ≤ 0`; `(x²,xy) ⊂ k[[x,y]]`: `1 ≤ 2 ≤ 2`; field, `I = R`: `1 > 0`, excluded | true |
| `IsKrullDomain` | `[IsDomain A]` | field: no height-one prime, clause 2 gives `Frac A = A`; rank-two valuation ring: clause 2 fails; `k[x₁, x₂, …]`: holds | HS 4.10.1 (line 4146) |
| `isKrullDomain_integralClosure` | Noetherian domain | field; `k[t²,t³]`: `k[t]` | true |
| `IsFormallyEquidimensional`, `IsLocallyFormallyEquidimensional` | `[IsLocalRing R]`; any ring | `k[[x,y,z]]/(xy,xz)`: `2, 1`, F; `k[[x,y]]/(x²,xy)`: one minimal prime, T; dimension `0`: T | sound |
| `isReduced_adicCompletion_iff_…` | Noetherian local domain | field: T/T; `k[[x]]`, `S = k((x))`: T/T | HS 9.2.2 (line 8316) |
| `IsReesValuationSet` | `{R}` | `I = R`: only `∅`; `v` and `v²` both in `S`: one omissible, excluded; `n = 0`: `∃ a ∈ R, v x ≤ v a` always; `I ⊆ supp v`, `n ≥ 1`: condition is `x ∈ supp v`; zero ring: `S = ∅` | equals HS 10.1.1 (line 8580); irredundancy member by member is equivalent to "no proper subset" because `(Iⁿ)‾` lies in every `φ⁻¹(IⁿV)` |
| `IsReesValuationSet.exists_isEquiv` | `I` in no minimal prime | `I = 0` in a domain: two inequivalent one-element sets, excluded; `I = R`: `∅, ∅`; irredundancy of the set ⇔ of `min vᵢ/vᵢ(I)` (apply the defining equality to `x^q`) | true (HS 10.1.5, 10.1.6, errata line 348) |
| `exists_isReesValuationSet` | no minimal and maximal prime contains `I` | field, `I = 0`: excluded, none exists; `k × k[x]`, `I = k × 0`: one valuation with support `k × 0`, `(Iⁿ)‾ = k × 0`; `I = k × (x)`: `ord_x ∘ pr₂` | true; hypothesis necessary (the idempotent of the isolated point) |
| `…div_le_asymptoticSamuelFunction_iff` | `0 < q` | `p = 0`: T/T; `(x²)`, `x`, `(1,2)`: T/T, `(2,1)`: F/F; `I = 0`, `x ≠ 0`, `p ≥ 1`: F/F | true |
| `asymptoticSamuelFunction_eq_top_or_exists_div` | every ideal | `k[x,y]/(xy)`, `(x)`: `1`, `0`, `0`; `k[ε]/(ε²)`, `(ε)`, `1`: `0`; zero ring: `⊤`; domain `R/P` a field with `I ⊄ P`: image is the unit ideal, value `∞` | true |
| `…setOf_mem_associatedPrimes_eq` | `I` in no minimal prime | `n = 0`: no associated prime; `(x²,xy)`: `{(x),(x,y)}` both sides; `k × k[x]`, `k × (x)`: `{k × (x)}` both sides | true |
| `mem_idealIntegralClosure_of_mul_mem_of_le_height` | `x : Fin (n+1) → R` | unit ideal: `xₙ` is a unit modulo `J`, hence modulo `(Jᵐ)‾`; `n = 0`, `m ≥ 1`: nonzerodivisor modulo the nilradical; `m = 0`: trivial | true (HS 5.4.1, line 4809) |
| `height_eq_of_mem_associatedPrimes_…` | `x : Fin n → R` | `n = 0`, `m ≥ 1`: minimal primes, height `0`; `m = 0` or unit ideal: none | true |
| `tfae_isUniversallyCatenary_satisfiesDimensionFormula` | Noetherian domain, `Type u` | field: T, T, T | HS B.5.1 (line 18704) |
| McAdam | `I ≠ ⊤`, formally equidimensional | `dim 0`: `(Iⁿ)‾ = m`, T/T; `I = 0`, `dim > 0`: F/F; `k[[x,y,z]]/(xy,xz)`, `(x+y)`: `m` kills `(0, x^{n−1})` modulo `(Iⁿ)‾`, T, while `ℓ = 1 ≠ 2`: hypothesis needed | true |
| Burch | `I ≠ ⊤` | nilpotent `I`, `dim > 0`: `ℓ = 0`, excluded; `(x²,xy)`: `xⁿmⁿ` | true |
| Rees multiplicity | `d = dim A` | `d = 0`: `Ī = m`, both T; `(x²,y²) ⊆ (x,y²)`: `4 ≠ 2`, F/F | true |
| Böger | `ℓ(I) = ht I`, `J ≤ √I` | `I = 0`: `J` nil, both T (`λ(A_P)` both sides); `I = ⊤`: `1 ≠ ⊤`, excluded; `(x²,xy) ⊆ (x)`: excluded, conclusion fails there | true |

### Table: README targets (values computed on each side)

| Section | Instances and values | Result |
|---|---|---|
| Conventions, witnesses | `ord(x³) = 1`, `ord(x⁴) = 2`, `v̄ = 1/2`; `I_{1/2} = (x,y)` | agree |
| 5.1 | `(x²,y²) : (x,y) = (x,y)²` (no linear form: `(ax+by)x ∈ I` forces `b = 0`, then `axy ∉ I`); `(x,y)² : (x,y) = (x,y)` | agree |
| 5.2–5.5 | `(x²)‾ = (x², ε)` in `k[x,ε]/(ε²,εx)`; `M = (J+(r))ⁿT ∋ rⁿ`, so `aM = 0` gives `arⁿ = 0`; `(1+i)² = 2i` | agree |
| 6.1 | characteristic `2`: `(Y+Z)² = X³`; `Z` transcendental over `k(X)` | agree |
| 6.2 (repaired) | `ℤ·½`: `2ⁱaᵢ ∈ ℤ`, so `2s ∈ ℤ`; `R = k`, `S = k[x]`: `k` against `k[x]`; idempotence through the Rees algebra | agree |
| 6.3 | degree `m` of `(t⁻ⁿS)‾`: `bᵢ ∈ I^{(m+n)i}`; `x³y ∈ (I²)‾ = (x,y)⁴`, `∉ I²` | agree |
| 6.4 | hull of `(4,0),(1,2),(0,3)`: edges `2a+3b = 8`, `a+b = 3`; `(3,1)`: `9 ≥ 8` in, `(2,1)`: `7 < 8` out | agree |
| 6.5–6.7 | `s³ ∈ s²k[s]`, `s³ ∉ s²k[s²,s³]`; `I·m²ⁿ = m²ⁿ⁺²`; `(S ⊗ R[It]) ⊗_{R[It]} R[t] = S[t]` | agree |
| 7.1–7.4 | field: no discrete valuation ring over it; `v(I⁰) = 0` against `0·∞` | agree |
| 7.5 (c) | case `Ix ⊆ (Iⁿ⁺¹)‾`: modulo `p ⊉ I` by (b), modulo `p ⊇ I` by `Px ⊆ p`, `P ≠ p`; tested on `k[x,y]/(xy)`, `(x)`: `{(x)} ⊆ {(x),(x,y)}` | agree |
| 7.6 | Fekete with values in `ℕ ∪ {∞}`: one infinite term makes all later ones infinite | agree |
| 8.1–8.3 | `1+0 = 1+0`; `dim R[It]`: `2` and `1` for `(x)`, `0` in `k[x,y]/(xy)`; `X²+XY+Y²` over `𝔽₂` | agree |
| 9.1–9.7 | (e) converse: `JI^{mn+m−1} ⊇ JᵐI^{mn}`; (f): `a ≥ n+1` or `b ≥ m+1`; `k[X²,X³]/(X⁵,X⁶)`: `X⁷ = X²·X⁵ = 0`, `m³ = 0`, `J ∩ mI = (X⁴)`, `mJ = 0`; six products, one relation, five quartics | agree |
| 10.1 (a) | a nonzerodivisor of `R̂` avoids the associated primes, hence the minimal ones, so stays one in `R̂_red` | agree |
| 10.3 (d), (e) | `dim S/pS = dim S`, `dim R/p = dim S − dim S/mS`; `(yz, z² − x²z) = (z) ∩ (y, z − x²)`, initial ideal `z·(y,z)`, one minimal prime | agree; the converse in the book fails |
| 11.1–11.4 | nilradical of `R̂` against `0̄R̂ = 0`; `ℤ[x]`, `(2x)`: `k = 0` | agree |
| 12.1–12.2 | charts of `(x²,xy)`: `k[x, y/x]` gives `ord_{(x,y)}`; `k[x/y, y]`, `xy = w y²` gives `ord_x` and `ord_{(x,y)}` | agree |
| 12.3 (repaired) | `min(∞,1) = 1`, `min(0,∞) = 0`, `min(0,1) = 0`; direct `xⁿ ∈ Iⁿ ∖ Iⁿ⁺¹` | agree |
| 12.4 | each `φᵢ⁻¹(IⁿVᵢ)` primary as `0 < vᵢ(I) < ∞`; a component that cannot be removed has its radical associated | agree |
| 12.5 (i) (new) | `x` in the other primary components kills `p^k`; `⋂ (Iⁿ)‾ = √0` in the local ring; `k[[x,y]]/(xy)`, `p = (y)`, `P = m`: associated to `(xⁿ)` for `n ≥ 2`, not for `n = 1` | holds; "large `n`" needed |
| 12.5 (b), (d), (g) | `ht m ≤ j < dim R`; flatness modulo `Pⁿ` and the local criterion; `dim (R̂/q)[X]_{Q′}` independent of `q` | routes sound, not circular |
| 12.6 (repaired) | `k[x,y]`, `(x)`, `P = (y)`: `ℓ = 1 = dim`, centre `(x)` | agree |
| 12.8 (repaired) | values of `a+b`, `a+c`, `a+b+c` on the four exponents: `(2,2,1,1)`, `(2,1,2,1)`, `(2,2,2,2)`; the first two faces contain the direction of the third and second axis, so are two-dimensional | agree |
| 12.9, 12.10 | `(X³,Y) ∩ (X,Y²) = (X³,XY,Y²)`; `X³Y²`: `9 ≥ 9`, `8 ≥ 6`, `v₁ = 5 < 6`; `I_{>0} = √I`; `I_{1/2} = (x)` for `(x²,xy)` | agree |
| 13.1–13.3 | `ym = m²`, `e = 1`, `λ = 2`; `0 → (IⁿM : x)/Iⁿ⁻¹M → ⋯`; `e(I) = e(m) = 1` on the plane, `x ∉ Ī` on the line; `4 = 4`, `2 ≠ 4` | agree |

Source independence: 20 passages compared with 3 sources (17 with huneke-swanson: the statements of §§8.3, 9.3 (c), 10.2, 11.3, 12.1 (c), 12.5 (i), 12.6 (b), 12.7 (b), 13.1 (c), 8.2 (a), the definition of §8.1 (c), and the routes of §§5.5, 7.3, 7.5 (c), 10.3 (d), 12.5 (b), 12.5 (i) beside the book's proofs; 2 with stacks-algebra, §§7.1 (c), 11.4; 1 with lejeune-teissier, §7.6), none shared beyond statements that can be written in one way only (longest shared run seven words, huneke-swanson line 4882; closest route, §12.5 (i), see N01); largest share huneke-swanson, about 210 of about 240 locators; contents compared with huneke-swanson: independent (Layer 9 takes its §§8.1, 8.2, 8.5, 8.3, 8.4, 8.6 in another order and merges 8.3.9 with 8.4.3; Layer 12 joins its §§10.1–10.5 with 5.4, 9.3, B.4 and B.5; Layers 5, 6, 8, 10 each regroup three or more chapters; the order of Layers 7, 9, 11, 12, 13 is forced by the *Needs:* lines of §§12.2, 12.7 and 13.2).

Research link: rests on the README and huneke-swanson: the headlines are the theorems of Rees (valuations, analytic unramifiedness, multiplicity), Ratliff, McAdam, Burch and Böger as Swanson–Huneke (2006) give them; the README's scope names Lipman (1969), Temkin (2023), Das–Roy (2024) and Kodiyalam–Verma (2025) as work that uses or continues them.

## Not verifiable

- flenner-manaresi: recorded as uncertified; cited once, in the scope list, by its locator.
- No Lean was elaborated in this pass; the comparison used the elaborated types of the declarations
  as they stand at this head.
- The steps taken from the book by reference ("HS's argument" in §§9.1, 10.1 (e), (f), 12.1 (c),
  12.10, and Schaub's proof in §13.2) were compared with the statements at their locators and
  checked for the inputs they name, not re-derived line by line.
- Of the README's departures from the book, HS Theorem 6.8.3 (3), Proposition 5.2.4 and the proof
  of Lemma B.4.7 were not opened again in this pass; the instances given for them in the README
  were recomputed.
- Lipman §5, Temkin Appendix A, Das–Roy Lemma 3.1, Illusie–Temkin §2.2, Ma–Schwede Appendix A,
  Kodiyalam–Verma Theorem 1 and the EGA locators were not opened again in this pass.

## Source issues

- **Error** in huneke-swanson at Theorem 10.2.2 (1), §10.2: the source says every ideal of a Noetherian ring has a set of Rees valuations; it should be every ideal contained in no prime both minimal and maximal (zero ideal of a field); affects a stated result.
- **Error** in huneke-swanson at Corollary 10.2.4, §10.2: the source says for every ideal the associated primes of the closures of the powers are the centres of the Rees valuations; it should be for ideals in no minimal prime; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.4.2, §10.4: the source says equality of analytic spread and dimension at any prime makes it a centre; it should be for primes containing the ideal (`(x)` and `(y)` in `k[x, y]`); affects a stated result.
- **Error** in huneke-swanson at Proposition 10.4.3, §10.4: the source says the residue transcendence degree formula holds for Rees valuation rings of any ideal; it should be for ideals in no minimal prime (zero ideal, non-divisorial valuation); affects a stated result.
- **Error** in huneke-swanson at Lemma B.4.6, §B.4: the source says the associated graded ring is equidimensional if and only if the ring is; it should be only that an equidimensional ring gives an equidimensional graded ring (`k[x,y,z]_{(x,y,z)}/(yz, z² − x²z)`); affects a stated result.
- **Error** in huneke-swanson at Theorem B.5.2, §B.5, proof: the source says every finite module over the completion of a localization is the completion of a finite module; it should use the local criterion of flatness; affects the proof.
- **Error** in huneke-swanson at Theorem 8.6.6, §8.6, second paragraph: the source says any reduction of reduction number `n` gives an open set of `l`-generated reductions of number at most `n`; it should assume that reduction generated by `l` elements; affects a stated result.
- **Misprint** in huneke-swanson at Theorem 5.4.6 and Proposition 5.4.7, §5.4: the source says "an ideal"; it should be a proper ideal, the unit ideal having analytic spread one and no associated prime; affects a stated result.
- **Gap** in huneke-swanson at Corollary 11.3.2, §11.3: the source says nothing on the larger ideal beyond containing the smaller; it should assume it inside the radical, so that its localizations have multiplicities; affects a stated result.

Places in the operator's text: huneke-swanson lines 8797, 8880, 9188, 9202, 18643, 18731, 7672,
4914, 4936, 10392. None is in the authors' errata (huneke-swanson-errata, searched for each
number).

## For the human reviewers

- **Scope.** One book, Swanson–Huneke 2006 with its errata, carries about 210 of about 240 locators; I judged the arrangement independent (see `Source independence:`), and the route of §12.5 (i) is the passage closest to its wording (N01).
- **Scope.** The README departs from that refereed book in at least nine places the authors' errata do not cover (listed under Source issues); each was recomputed here on an instance, none against a second published source.
- **Licence.** Every source but the Stacks project is recorded in `packages/IntegralClosureOfIdealsAndReductionsPartII/sources.toml` as `operator-local`; flenner-manaresi is `uncertified`. No host was classified in this pass.
- **Licence.** The base roadmap's README (its "Related formal work") says a public Apache-2.0 formalisation has a fibre cone and analytic spread with the same bodies as `fibreCone` and `analyticSpread`, which `Suggested.lean` here repeats from the base.
- **Supplier.** The base, IntegralClosureOfIdealsAndReductions, is an open pull request of a new roadmap, neither on main nor in the merge order; this package cannot be ported before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87e64225c482a7c764a9e44c68ff4edcafedb148", "job": "RT-IntegralClosureOfIdealsAndReductionsPartII~2b", "model": "fable", "worker": "chris-x26"} -->
