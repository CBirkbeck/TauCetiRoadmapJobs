<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26716#issuecomment-7485388003 -->
Red team round 1 pass a (claude) of fe5345d

Verdict: accepted

**Source independence:** 14 passages compared with 5 sources (the statements of §§5.3, 8.3, 9.3, 10.2, 12.1, the Check of §12.9 and the routes of §§6.1, 7.1 (c), 5.4 (b), 7.6 beside huneke-swanson, stacks-algebra, temkin-2023-relative-log, lejeune-teissier, lipman-1969), none shared beyond statements that can be written in one way only (longest shared run 7 words, huneke-swanson line 631); largest share huneke-swanson, about 180 of about 195 numbered locators; contents compared with huneke-swanson: independent at the level of layers (Layers 6, 8, 10 and 12 each draw on three or more chapters and the appendix, and the chapter order 1, 5, 6, B, 8, 4, 9, 10, 11 is not the book's), while the sections of Layer 9 run parallel to its §§8.1, 8.2, 8.5, 8.3, 8.4, 8.6.

**Research link:** the headlines are the theorems of Rees (valuations, multiplicity, analytic unramifiedness), Ratliff, McAdam, Burch and Böger as given in Swanson–Huneke 2006; the README's scope section names Lipman 1969, Temkin 2023, Ma–Schwede 2018, Das–Roy 2024 and Kodiyalam–Verma 2025 as work built on them. Rests on the README and on the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Three small corrections and two format notes, none blocking. The whole
README (1972 lines) and the whole `Suggested.lean` (382 lines) were read. No Lean was run in this
pass: the elaborated type of each of the 32 declarations at this head was compared by hand with
its README statement, no declaration has lost a binder its statement needs, and nothing was
changed.

## C01 — The rationality of the asymptotic Samuel function holds for every ideal of a Noetherian ring, so the hypothesis "in no minimal prime" on that headline is not needed

A reader of §12.3 and of `asymptoticSamuelFunction_eq_top_or_exists_div` concludes that
rationality may fail when `I` lies in a minimal prime, and the third Check of §7.6 ("For
Noetherian rings the values are rational (§12.3)", README line 631) cites §12.3 for more than
§12.3 states. The stronger statement follows from two things the roadmap already has. By the
criterion of §7.6 and the base's §1.5, `p/q ≤ v̄_I(x)` exactly when `x^q ∈ (I^p)‾`, exactly when
this holds modulo every minimal prime `P`; so `v̄_I(x)` is the minimum over the finitely many
minimal primes of `v̄_{I(R/P)}(x̄)`. Where `I ⊄ P` the value is rational or `∞` by §12.3 in the
domain `R/P` (for `R/P` a field the image of `I` is the unit ideal and the value is `∞`); where
`I ⊆ P` the image is `0` and the value is `0` for `x ∉ P` and `∞` for `x ∈ P`. Instance: `I = 0`
in a domain gives only the values `0` and `∞`; `R = k[x, y]/(xy)`, `I = (x)` gives
`v̄_I(x) = 1`, `v̄_I(y) = 0`, `v̄_I(x + y) = 0`. Huneke–Swanson state the range without the
hypothesis (the sentence after Definition 6.9.3; only the formula `min vᵢ/vᵢ(I)` of Lemma 10.1.5
needs it). Smallest change: in §12.3 say that the formula `min vᵢ/vᵢ(I)` needs `I` in no minimal
prime while the values are rational or `∞` for every ideal, by the reduction above; drop `hI`
from `asymptoticSamuelFunction_eq_top_or_exists_div`. The Summary's sentence stays true as it is.

## C02 — Huneke–Swanson's Lemma 5.4.4 is an input of two proof routes and is stated nowhere

The routes of §12.5 (b) ("Lemma 5.4.4 makes `m` associated to `(Iⁿ)‾`", line 1418) and of §12.6
(c) ("Lemma 5.4.4 passes to `R/p`", line 1472) rest on a lemma that the README names only by its
number, so an implementer cannot tell what has to be proved, and the two uses are of two
different statements. The lemma (huneke-swanson line 4881) has two parts: for `P` associated to
`Ī` there is a minimal prime `p ⊆ P` with `P/p` associated to the closure of `I(R/p)`; and for a
minimal prime `p` and a prime `P` minimal over `I + p`, `P` is associated to every ideal between
`Iⁿ` and `(Iⁿ)‾` for all large `n`. §12.6 (c) uses the first, §12.5 (b) the second. Smallest
change: add the two statements as an item of §12.5 (after (b), with the locator HS Lemma 5.4.4)
and let the two routes refer to it. The same applies, with less weight, to Lemma 10.2.1 and
Proposition 10.2.3 in the route of §12.2 (b) (line 1314), whose content ("a Rees valuation ring
seen in one chart is seen in every chart `R[I/a]` with `aV = IV`"; "an irredundant family for
`IR̄` is one for `I`") is one clause each.

## C03 — §12.6 (b) restricts Huneke–Swanson's Theorem 10.4.2 to `P ⊇ I` without saying that the printed statement is false otherwise

Elsewhere the README says where it departs from the print (§7.3 (c), §12.2 (a), §12.7 (c)); here
"stated here for `P ⊇ I`" (line 1462) reads as a choice of scope, and only the first Check of the
section hints at the reason. With the base's `ℓ(R) = 1`, the printed first assertion fails: in
`R = k[x, y]`, `I = (x)`, `P = (y)`, `I_P = R_P`, so `ℓ(I_P) = 1 = dim R_P`, while the only Rees
valuation of `(x)` is `ord_x` (§12.1 (d)), with centre `(x) ≠ (y)`. Smallest change: replace
"stated here for `P ⊇ I`" by "corrected here to `P ⊇ I`: for `P ⊉ I` the localization is the
unit ideal, of analytic spread `1`", and add the instance to the Checks.

## N01 — Three *Needs:* lines omit a section their route uses

§7.5 (d) uses the reduction criterion of the base's §1.1 (line 596) and the line lists only base
§1.5; §10.1 (a) uses §5.2 (line 989) and the line lists §§5.4, 5.5, 8.1; §13.2 uses §12.10 (a)
(line 1670) and the line does not list it. None creates a cycle.

## N02 — The third condition of §7.3 (b) is the one Huneke–Swanson print, the second is the one proved here

The parenthesis "(HS Theorem 6.8.3 (1) ⇔ (2), and the form with all ring maps, proved here)"
(line 524) is clear only to a reader who has the book open: HS's (2) is the README's third
condition. Naming the conditions in the README's own order would remove the doubt.

## Verified sound

Counts: 32 declarations of `Suggested.lean` read (14 definitions and 18 theorems, all in the
table below); 9 layers and 48 numbered sections of the README read, with the 127 Check bullets
recomputed or compared with their source; about 185 source locators opened (about 170 in
Huneke–Swanson, 4 in Lejeune-Jalabert–Teissier, 2 in Lipman, 2 in Temkin, 1 in Das–Roy, the 7
Stacks tags, and the errata read in full); 32 supplier sections of 12 roadmaps resolved (13 of
the base at its open head, 19 of 11 roadmaps on main); every library name of the supplier
contracts that I searched (about 40 in Mathlib, 14 in Tau Ceti) found at the pins under the
namespace the README gives.

### Dependency check

```
depcheck: 50 roadmaps, 252 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Every named supplier except the base is on main and earlier in the
merge order (PadicLocalLanglandsForGL2Qp 35, ClassicalAdicEtaleCohomology 82,
DeformationAndDerivedPatchingAlgebraPartII 85, DeformationAndDerivedPatchingAlgebra 86,
TorsionCohomologyInfrastructure 198, LocalFieldsRamificationPartII 423,
AdicCoefficientsAndComparisonsPartII 424, LogicAndDefinabilityInNumberTheoryPartII 428; this
roadmap 429; GroebnerGeometry, SchemeAndStackFoundations and AdicSpacesPartIII on main). The
base, IntegralClosureOfIdealsAndReductions, is neither on main nor in the merge order: it is an
open pull request that adds a new roadmap folder, which is an allowed supplier; this roadmap
cannot merge before it. Its README and `Suggested.lean` at that head were read: §§1.1–1.6,
2.1–2.3, 3.1–3.3, 4.1 exist with the statements cited, the Checks cited (the basic maximal ideal
of `𝔽₂[[x, y]]/(xy(x + y))` in §2.2, the non-finite closure in §3.3, the Layer 1 Example) are
there, and the six repeated definitions have the same bodies; `IsReductionOf`,
`IsMinimalReductionOf`, `fibreConeSubalgebra` are declared there. The namespaces differ, so no
fully qualified name is shared.

### Supplier citations resolved (on main)

DeformationAndDerivedPatchingAlgebra §3.11 (cumulative function, polynomial of degree
`dim Supp M`), §3.12 (`multiplicityCoefficient`, `e(Iʳ) = rᵈe(I)`, completion, flat and finite
local maps), §3.13 (`A(t)`, superficial elements over an infinite residue field, the
Cohen–Macaulay length equality, formally unmixed with the implication to equidimensionality);
DeformationAndDerivedPatchingAlgebraPartII §K3.6 (both statements, as quoted in the contracts);
PadicLocalLanglandsForGL2Qp §0.5; GroebnerGeometry §4.2; AdicSpacesPartIII §R2.10
*adic-local-flatness-criterion* with its Noetherian form; SchemeAndStackFoundations §§0.7a,
0.16, 0.17, 0.20, 0.21, 4.13 with `exists_linear_normalization`,
`Ring.IsJapanese.of_complete_local`, `Ring.IsNagata.of_complete_local`, *IsNagata.of_finiteType*,
*IsNagata.integralClosure_finite*, *excellent_examples*, *IsCatenary.test_nagata* (also present
at the heads of its two open revisions, with the same section numbers);
LogicAndDefinabilityInNumberTheoryPartII §6.3; ClassicalAdicEtaleCohomology §5.3;
TorsionCohomologyInfrastructure §0.7; LocalFieldsRamificationPartII, Conventions;
AdicCoefficientsAndComparisonsPartII §4.2.

### Ownership

Krull domains, the Mori–Nagata theorem, formal equidimensionality, the dimension formula as a
property of a domain, Rees valuations, the asymptotic Samuel function, divisorial valuations and
Newton polyhedra of monomial ideals: searched by object in the roadmaps on main; the only hits
are uses (AutomorphicCongruences assumes a Krull domain; EtaleDualityAndPerverseSheavesPartII
and SpringerResolutionAndCharacteristicCycles use Ratliff's theorem and analytic unramifiedness
inside routes), no statement of them as targets. The same searches over the heads of the open
roadmap pull requests return no owner either: no match at all for `IsKrullDomain`, "Mori–Nagata",
"asymptotic Samuel", "Rees valuation", "graded Noether normalization" and "reduction number"
outside this roadmap and its base; "divisorial valuation" occurs in JetSchemesAndArcSpaces §7.4,
which means prime divisors over a variety (valuations of a function field, cited there from
another roadmap) and not the notion of §12.7 relative to a Noetherian domain. This roadmap is
the owner of the objects listed, as its scope section says. The pinned Mathlib and Tau Ceti have
no `IsKrullDomain`, Rees valuation, asymptotic Samuel function, formal equidimensionality or
dimension-formula declaration.

### Headline theorems and padding

Headlines of the Summary: valuative criterion (general, Noetherian, Samuel form): stated;
Rees valuations (existence, uniqueness, `v̄_I` through them, rationality, asymptotic primes):
stated; Ratliff (colon, heights, dimension-formula equivalence), `ht I ≤ ℓ(I) ≤ dim R`, Burch,
McAdam: stated; Rees's and Böger's multiplicity theorems: stated; in addition Mori–Nagata and
Rees's birational finiteness theorem. None is missing and none goes through a stand-in. The
one-tactic probe finds no padding: no theorem restates a definition, mirrors a Check or treats a
boundary case; every definition is used by a stated theorem. Policy: the pull request changes
only the package folder; no `lemma`, `set_option`, `#eval`, sorry'd data, pull-request number,
process narrative or machine path in the README or the Lean file; imports are `import Mathlib`
and one Tau Ceti module, which exists at the pin.

### Table: declarations of `Suggested.lean`

| Declaration | Context | Instances tried, values | Result |
|---|---|---|---|
| `IsIntegralOverIdeal`, `idealIntegralClosure` | `{R} [CommRing R]` | `k[x,y]`, `I=(x²,y²)`, `xy`: `T²−x²y²`, coefficient in `I²`: integral; `x`: order `1 < 2`: not; zero ring: `p = 1` | same bodies as the base |
| `fibreCone`, `analyticSpread` | `[IsLocalRing R]` | `I=R`: `k[t]`, `ℓ=1`; `I=0`: `k`, `ℓ=0`; `m ⊂ k[[x,y]]`: `k[X,Y]`, `ℓ=2` | same bodies as the base |
| `hilbertSamuelFunction`, `multiplicityCoefficient`, `IsHilbertSamuelPolynomial` | `(A) (M)` explicit | `k[[x,y]]`, `m²`: `(n+1)(2n+3)`, `2!·2 = 4`; Artinian `A`: constant `λ(A)`; uniqueness of `P` from infinitely many values | sound |
| `idealOrder`, `asymptoticSamuelFunction` | `{R}` | `k[x]`, `(x²)`: `ord(x³)=1`, `ord(x⁴)=2`, sup of `⌊n/2⌋/n` is `1/2`; `I=R`: `∞`; nilpotent `x`: `∞`; `1` with `I` proper: `0` | sound |
| `mem_idealIntegralClosure_iff_forall_valuationRing` | `R : Type u`, `V : Type u` | zero ring: both sides true; field, `I=0`, `r=1`: `V=k`, `1 ∉ 0`: both false; `κ(P)` lies in `Type u` | true as typed |
| `mem_…_iff_forall_isNoetherianRing_valuationRing` | `[IsNoetherianRing R]` | field, `I=0`, `r=1`: the field itself is a Noetherian valuation ring, `1 ∉ 0`: both false; `k[ε]/(ε²)`, `I=0`, `r=ε`: maps to domains kill `ε`: both true | true as typed |
| `natCast_le_asymptoticSamuelFunction_iff` | `[IsNoetherianRing R]` | `c=0`: both true; `k[ε]/(ε²)`, `I=(ε)`, `r=1`, `c=1`: `v̄=0`, `1 ∉ (ε)`; `k[x,y]/(xy)`, `I=(x)`, `r=x`: `v̄=1`, `x ∈ Ī`, `x ∉ (I²)‾`; supremum not attained: handled through valuations | true |
| `SatisfiesDimensionFormula` | `[IsDomain R]`, `S : Type u` | `k ⊂ k[x,y]`, `Q=(x)`: `1+1 = 0+2`; `k[x] ⊂ k[x,x⁻¹]`, `Q=(x−1)`: `1+0 = 1+0` | matches HS Definition B.3.3 |
| `height_le_analyticSpread_and_…` | `I ≠ ⊤` | `I=0`: `0 ≤ 0 ≤ dim`; `I=R`, field: `ℓ=1 > 0`: excluded; `(x²,xy) ⊂ k[[x,y]]`: `1 ≤ 2 ≤ 2` | true |
| `IsKrullDomain` | `[IsDomain A]` | field: no height-one prime, clause 2 asks `Frac A = A`: true; rank-two valuation ring: clause 2 fails (`R_P ⊋ R`); `k[x₁,x₂,…]`: holds | determines HS 4.10.1 |
| `isKrullDomain_integralClosure` | `[IsDomain R] [IsNoetherianRing R]` | field; `k[t²,t³]`: closure `k[t]` | true (Mori–Nagata) |
| `IsFormallyEquidimensional`, `IsLocallyFormallyEquidimensional` | `[IsLocalRing R]`; any ring | `k[[x,y,z]]/(xy,xz)`: quotients of dimension `2`, `1`: fails; `k[[x,y]]/(x²,xy)`: one minimal prime: holds; zero ring: vacuous | sound |
| `isReduced_adicCompletion_iff_…` | local Noetherian domain | field: both true; `k[[x]]`, `S=k((x))`: closed | matches HS 9.2.2 |
| `IsReesValuationSet` | `{R}` | `I=R`: only `∅` (a member with `v(1)=1` is omissible); two equivalent members: one omissible, excluded; `I=0`, domain not a field: any one discrete valuation; field, `I=0`: none; `k[x,y]/(xy)`, `I=(x)`: `ord_x` on `k[x]` and any discrete valuation of `k(y)` over `k[y]`, both needed | determines HS 10.1.1 |
| `IsReesValuationSet.exists_isEquiv` | `I` in no minimal prime | zero ring: `S=T=∅`; `I=0` in a domain: excluded (non-unique); irredundancy of the set gives irredundancy of `min vᵢ/vᵢ(I)` | true (HS 10.1.6, errata: no Noetherian hypothesis) |
| `exists_isReesValuationSet` | no prime minimal and maximal contains `I` | field, `I=0`: excluded and false; `k×k[x]`, `I=k×(x)`: `ord_x∘pr₂`; hypothesis shown necessary and sufficient | true |
| `…div_le_asymptoticSamuelFunction_iff` | `0 < q` | `p=0`: both true (`a=1`); `(x²) ⊂ k[x]`, `x`, `p=1,q=2`: `1/2 ≤ 1/2`, `2 ≥ 2`; `p=2,q=1`: `2 > 1/2`, `1 ≥ 4` false; `I=0`, `x≠0`, `p ≥ 1`: both false | true |
| `asymptoticSamuelFunction_eq_top_or_exists_div` | `I` in no minimal prime | `(x²,xy)`: `v̄(x)=1/2`, `v̄(y)=0`; zero ring: `⊤` | true; hypothesis not needed (C01) |
| `…setOf_mem_associatedPrimes_eq` | `I` in no minimal prime | `n=0`: no associated prime; `(x²,xy) ⊂ k[x,y]`: `(x)`, `(x,y)` both sides; `I=0`, domain: `{0}` against a nonzero centre: excluded | true |
| `mem_idealIntegralClosure_of_mul_mem_of_le_height` | `x : Fin (n+1) → R` | `n=0`, `m ≥ 1`: `x₀` in no minimal prime is a nonzerodivisor modulo the nilradical; `m=0`: trivial; unit ideal `(x, x−1)`: an associated prime containing `x₁` would contain `1` | true |
| `height_eq_of_mem_associatedPrimes_…` | `x : Fin n → R` | `n=0`, `m ≥ 1`: minimal primes, height `0`; `m=0` or unit ideal: no associated prime | true |
| `tfae_isUniversallyCatenary_satisfiesDimensionFormula` | Noetherian domain, `R : Type u` | field: all three hold; the class at the pin quantifies over `Type u` algebras, as the definition does | matches HS B.5.1 |
| `exists_maximalIdeal_mem_…_iff_analyticSpread_eq` | `I ≠ ⊤` | `dim 0`: `(Iⁿ)‾ = m`, `ℓ = 0`: both true; `I=0`, `dim>0`: both false; `k[[x,y]]/(xy)`, `(x)`: `ℓ=1`, `m = ann(xⁿ⁻¹)` modulo `(xⁿ)`, `n ≥ 2`; `I=R`, `dim 1`: excluded | true |
| `exists_forall_maximalIdeal_mem_…` | `I ≠ ⊤` | `dim 0`: all `n ≥ 1`; `(x²,xy) ⊂ k[[x,y]]`: `xⁿmⁿ` | true |
| `le_idealIntegralClosure_iff_multiplicityCoefficient_eq` | formally equidimensional | `d=0`: both sides always true; `(x²,y²) ⊂ (x,y²)`: `4 ≠ 2`, `x ∉ Ī`; `J=⊤` excluded by `hJ` (would give `e=0`) | true |
| `le_…_forall_mem_minimalPrimes_multiplicityCoefficient_eq` | `ℓ(I) = ht I`, `J ≤ √I` | `I=⊤`: `ℓ=1 ≠ ⊤`: excluded; `I=0`: both true; `(x²,xy)`, `J=(x)`: `ht 1 < ℓ 2`: excluded, and the conclusion fails there | true |

### Table: README targets (values computed on each side)

| Section | Instances and values | Result |
|---|---|---|
| Conventions, witnesses | `ord_{(x²)}(x³)=1`, `(x⁴)=2`, `v̄=1/2`; `I_{1/2}=(x,y)` for `(x²,y²)`; `ℓ(R)=1` | agree |
| 5.1 | `(x²,y²):(x,y) = (x,y)²`; `(x,y)²:(x,y) = (x,y)`; `0̄=(ε)` | agree |
| 5.2 | `k[x,ε]/(ε²,εx)`, `(x²)‾ = (x²,ε)` | agree |
| 5.3 | `(x²,y²)(x,y)² = (x,y)⁴`; `M=0` gives `r` nilpotent | agree with HS 1.1.8 |
| 5.4 | `(x²y)² = x³·xy²`; cusp: `(t³)² = (t²)³ ∈ (t²)²`; route of (b) rechecked | agree |
| 5.5 | `k[x]→k`: preimage `(x)` against `0`; `(1+i)² = 2i` | agree |
| 6.1 | characteristic `2`: `(Y+Z)² = X³`; `X³+Y²+Z²` homogeneous for the parity of `Y`; `Z` transcendental | agree with HS 2.3.3 |
| 6.2 | `ℤ·½ ⊂ ℚ`: closure `ℤ·½`; `J=0`: nilradical | agree |
| 6.3 | degree-`m` part of `(t⁻ⁿS)‾` is `((Iᵐ⁺ⁿ)‾ ∩ Iᵐ)tᵐ`; (f) converse rederived: a homogeneous colon by `xtʳ` contracts to `(Iʳ⁺ⁿ)‾ : x`, and `r+n ≥ 1`; `(x³y)² = x⁴·x²y²` | agree |
| 6.4 | `(3,1)` above `(3,2/3)`, `(2,1)` below `(2,4/3)`; `(X³,XY,Y²)` closed | agree |
| 6.5 | `k[ε]/(ε²)`, `I=0`: total ring of fractions is `R`, printed formula adds `εtⁿ`; cusp: `s³ ∈ s²k[s]`, `s³ ∉ s²R` | correction to HS 5.2.4 is right |
| 6.6 | `R,(ε),(ε),…` not stable; `(x,y)²ⁿ`: stable from `1` | agree |
| 6.7 | Mathlib statement read at the pin; `k[X²,Y²] ⊂ k[X,Y]` | agree |
| 7.1–7.4 | field has no discrete valuation ring over it; `v(I⁰)=0` against `0·∞` | agree |
| 7.3 | printed (3) and 6.8.4 at a field: vacuous, would give `1 ∈ 0̄` | corrections are right |
| 7.5 | (c) route rechecked case by case; (d): `a=⌊m/2⌋`, `b=m−1−a ≤ m/2`; (e): `c=d+e` exists by prime avoidance | agree |
| 7.6 | superadditivity, power law, `ℤ[X^{ℝ≥0}]`: `⌊λ⌋`, `λ` | agree with LJT 0.2.4 |
| 8.1–8.3 | `1+1=0+2`; `1+0=1+0`; `dim R[It]=2` for `k[x,y]/(xy)`, `(x)`; `X²+XY+Y²` over `𝔽₂`; `A/(X²,Y)=k⊕kX` | agree |
| 9.1–9.7 | `X_{n+2}^{n+1} ≠ 0`; degree-8 monomials; `k[X²,X³]/(X⁵,X⁶)`: `J∩mI=(X⁴)`, `mJ=0`; six products span the five quartics, one relation | agree; the correction to HS 8.6.6 is right |
| 10.1–10.2 | node: two primes, two minimal primes; `(2+i)(2−i)=5`; rank-two valuation ring | agree |
| 10.3 | (d) rederived without catenarity; converse of (e): `in(z·J) = z·(y,z)`, `gr = k[x,y,z]/(yz,z²)`, one minimal prime, `m²/m³` of dimension `4` | the counterexample to HS B.4.6 is right |
| 11.1–11.4 | `PR̂ = 0 :_{R̂} c` radical; `k[ε]/(ε²)` Nagata, closure not finite; `(2x) ⊂ ℤ[x]` | agree |
| 12.1–12.4 | charts of `(x,y)` and `(x²,xy)`: `ord_x`, `ord_{(x,y)}`; `min(1,1/2)`, `min(0,1/2)`; `xⁿmⁿ` | agree |
| 12.5 | `gr_{(x)}(k[[x,y]]/(xy)) = k[[y]][X]/(yX)`; the flatness step of HS B.5.2 fails for `k[[x,y]]/(y−f)`: an annihilator in `R_P` would be a nonzero polynomial in `(y−f)` | agree; both remarks on HS are right |
| 12.6 | `k[[x,y,z]]/(xy,xz)`, `(x+y)`: `m = ann(x)` modulo `(I²)‾`, `ℓ=1<2` | agree |
| 12.7–12.10 | `k(y/x)`; `v₁(X)=1=v₁(IJ)`; facets `a+b=2`, `a+2b=3`, `v₁(X³Y²)=5<6`; `I_{3/2}=m³` | agree |
| 13.1–13.3 | `e(m)=1`, `λ=2` for `k[[x,y]]/(x²,xy)`; `e(I)=e(m)=1` on the plane, `x ∉ Ī` on the line; `e=4` against `2`; `Ī = x(x,y) ∌ x` | agree |

## Not verifiable

- Hits of the ownership searches inside the open pull requests that revise many roadmaps at once
  were not opened one by one; the roadmaps they touch are on main, where the same searches were
  read and show uses only.
- The steps the routes take from Huneke–Swanson by reference ("HS's argument" in §§9.1, 10.1 (e),
  (f), 12.1 (c), 12.10, and Schaub's proof in §13.2) were compared with the statements at their
  locators, not re-derived line by line.
- Illusie–Temkin §2.2, Ma–Schwede Appendix A, Kodiyalam–Verma Theorem 1, the EGA locators and
  Huneke–Swanson Chapter 19 are cited only for what is outside the roadmap; their locators were
  not opened beyond Corollary 19.2.5, Example 19.2.6 and Corollary 19.5.2.
- Flenner–Manaresi is cited by locator only (no text).
- No Lean was elaborated in this pass.

Source independence: 14 passages compared with 5 sources (the statements of §§5.3, 8.3, 9.3, 10.2, 12.1, the Check of §12.9 and the routes of §§6.1, 7.1 (c), 5.4 (b), 7.6 beside huneke-swanson, stacks-algebra, temkin-2023-relative-log, lejeune-teissier, lipman-1969), none shared beyond statements that can be written in one way only (longest shared run 7 words, huneke-swanson line 631); largest share huneke-swanson, about 180 of about 195 numbered locators; contents compared with huneke-swanson: independent at the level of layers (Layers 6, 8, 10 and 12 each draw on three or more chapters and the appendix, and the chapter order 1, 5, 6, B, 8, 4, 9, 10, 11 is not the book's), while the sections of Layer 9 run parallel to its §§8.1, 8.2, 8.5, 8.3, 8.4, 8.6.

Research link: the headlines are the theorems of Rees (valuations, multiplicity, analytic unramifiedness), Ratliff, McAdam, Burch and Böger as given in Swanson–Huneke 2006; the README's scope section names Lipman 1969, Temkin 2023, Ma–Schwede 2018, Das–Roy 2024 and Kodiyalam–Verma 2025 as work built on them. Rests on the README and on the sources read.

## Source issues

- **Error** in huneke-swanson at Theorem 6.8.3 (3) and Proposition 6.8.4, p. 140: the source says rank-one discrete valuation rings suffice for a Noetherian ring; it should be also the fields `κ(P)` (false for a field, `I = 0`, `r = 1`); affects a stated result.
- **Error** in huneke-swanson at Proposition 5.2.4, p. 102: the source says the formula for the closure of `R[It]` in its total ring of fractions holds for any ring; it should be for a domain (or reduced ring); fails for `k[ε]/(ε²)`, `I = 0`; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.2.2 (1), p. 200: the source says every ideal of a Noetherian ring has Rees valuations; it should be every ideal in no prime both minimal and maximal (zero ideal of a field); affects a stated result.
- **Error** in huneke-swanson at Theorem 10.4.2, p. 209: the source says `ℓ(I_P) = dim R_P` makes any prime `P` a centre; it should be for `P ⊇ I` (`I = (x)`, `P = (y)` in `k[x, y]`); affects a stated result.
- **Error** in huneke-swanson at Proposition 10.4.3, p. 209: the source says the residue transcendence degree formula holds for every ideal; it should be for ideals in no minimal prime (zero ideal with a non-divisorial valuation); affects a stated result.
- **Error** in huneke-swanson at Lemma B.4.6, p. 417: the source says `gr_m(R)` is equidimensional if and only if `R` is; it should be only that `R` equidimensional implies it (plane with a tangent parabola); affects a stated result.
- **Gap** in huneke-swanson at Lemma B.4.7, proof, pp. 417–418: the source says equidimensionality of the completion follows from that of its associated graded ring; it should be argued otherwise, the converse of B.4.6 being false; affects the proof.
- **Error** in huneke-swanson at Theorem B.5.2, proof, p. 419: the source says every finite module over the completion of `R_P` is the completion of a finite `R_P`-module; it should use the local flatness criterion; affects the proof.
- **Error** in huneke-swanson at Theorem 8.6.6, second paragraph, p. 173: the source says a reduction of reduction number `n` gives a nonempty open set of such `l`-generated reductions; it should assume that reduction generated by `l` elements; affects a stated result.
- **Error** in huneke-swanson at Corollaries 8.3.9 and 8.4.3, Theorem 5.4.6 and Proposition 5.4.7, pp. 165, 167, 109: the source says the statements hold for every ideal; it should be every proper ideal, since the unit ideal has analytic spread one; affects a stated result.
- **Gap** in huneke-swanson at Corollary 11.3.2, p. 232: the source says nothing on `J` beyond `I ⊆ J`; it should assume `J ⊆ √I`, so that `e(J_P)` is defined at the minimal primes of `I`; affects a stated result.

Page numbers are read from the running heads of the text held by the operator, which is the
version on the authors' book page (the README's References say so); the print may differ by a
page. Places in that text: huneke-swanson lines 6256, 6266, 4652, 8796, 9188, 9202, 18643,
18662, 18731, 7667, 7324, 7396, 4914, 4936, 10392. None of the eleven is in the authors' errata
(huneke-swanson-errata, read in full).

## For the human reviewers

- **Scope / sources.** One book, Swanson–Huneke 2006 (with its errata), carries about 180 of about 195 numbered locators; the sections of Layer 9 parallel its §§8.1–8.6. I judged the arrangement independent (see `Source independence:`); a human may weigh it.
- **Licence.** Every source but the Stacks project is recorded in `sources.toml` as `operator-local`; no host was classified in this pass.
- **Corrections to a published book.** The README departs from Huneke–Swanson in eleven places not covered by the authors' errata (listed under Source issues); each was checked on an instance here, none against a second published source.
- **Merge order.** The base roadmap IntegralClosureOfIdealsAndReductions is an open pull request and not in the merge order; this package cannot be ported before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fe5345dbda708ed7964bd18048a4515229105749", "job": "RT-IntegralClosureOfIdealsAndReductionsPartII~1a", "model": "fable", "worker": "chris-x30"} -->
