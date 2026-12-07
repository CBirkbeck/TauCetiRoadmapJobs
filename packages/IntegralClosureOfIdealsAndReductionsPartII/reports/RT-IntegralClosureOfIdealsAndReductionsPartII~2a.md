<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26716#issuecomment-7487949836 -->
Red team round 2 pass a (claude) of 87e6422

Verdict: accepted

**Source independence:** 41 passages compared with 6 sources (35 with huneke-swanson, 2 with lejeune-teissier, one each with temkin-2023-relative-log, stacks-algebra, das-roy, kodiyalam-verma), none shared beyond what the mathematics forces (longest shared run five words, "the p-primary component of 0", huneke-swanson line 4892); largest share huneke-swanson, about 180 of about 205 locators; contents compared with huneke-swanson: independent at the level of layers (Layers 5 to 13 draw on its Chapters 1; 1, 2, 5, 19; 6; 4, 5, B; 8; 4, B; 9; 5, 9, 10, B; 11, an order that is not the book's and that the *Needs:* lines force where it agrees: §12.2 needs §§7.1, 7.5, 10.2, §13.2 needs §12.5), while the sections of Layer 9 run beside its §§8.1, 8.2, 8.5, 8.3, 8.4, 8.6 and those of Layer 12 other than 12.3 to 12.5 beside its §§10.1, 10.2, 10.4, 9.3, 10.4, 10.3, 10.5.

**Research link:** the headlines are the theorems of Rees (valuations, multiplicity, analytic unramifiedness), Ratliff, McAdam, Burch and Böger as Swanson–Huneke (2006) give them; the README's scope section names Lipman (1969), Temkin (2023), Ma–Schwede (2018), Das–Roy (2024) and Kodiyalam–Verma (2025) as work that builds on them. Rests on the README and on the sources read.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). One small correction, none blocking. Every line of
`packages/IntegralClosureOfIdealsAndReductionsPartII/README.md` (2018 lines) and of
`packages/IntegralClosureOfIdealsAndReductionsPartII/Suggested.lean` (381 lines) was read. No Lean
was run in this pass: the elaborated type of each of the 32 declarations at this head was compared
by hand with its README statement; none has lost a binder its statement needs, and nothing was
changed.

## Round 1, finding by finding

Both round-1 passes raised no finding; their small corrections and format notes were all applied.
Each is checked here at this head.

| Round-1 item | Repaired passage at this head | Status |
|---|---|---|
| a/C01, rationality of `v̄_I` for every ideal | §12.3: "The formula needs `I` in no minimal prime, the rationality does not: for every ideal `I` of a Noetherian ring, `v̄_I` takes values in `ℚ≥0 ∪ {∞}`", with the reduction modulo minimal primes as route and a new Check on `k[x, y]/(xy)`; §7.6 Check: "rational or `∞`"; `asymptoticSamuelFunction_eq_top_or_exists_div` has no `hI`, and its docstring says "For every ideal" | repaired; recomputed: `min(∞, 1) = 1`, `min(0, ∞) = 0`, `min(0, 1) = 0`; zero ring: `⊤`; field, `I = 0`, `x = 1`: `0 = 0/1` |
| a/C02, HS Lemma 5.4.4 stated nowhere | §12.5 (i): "if `P` is associated to `Ī`, there is a minimal prime `p ⊆ P` such that `P/p` is associated to the closure of `I(R/p)`; and if `p` is a minimal prime and `P` a prime minimal over `I + p`, then for all large `n`, `P` is associated to every ideal `J` with `Iⁿ ⊆ J ⊆ (Iⁿ)‾`"; the routes of §12.5 (b) and §12.6 (c) cite "the second claim of (i)" and "the first claim of §12.5 (i)"; §12.2 (b) states the content of HS Lemma 10.2.1 and Proposition 10.2.3 | repaired; the statement agrees with huneke-swanson line 4881, and the route was rederived (see the table). The repair leaves one input of that route without a statement of its own: C01 below |
| a/C03, §12.6 (b) restricts HS Theorem 10.4.2 silently | "corrected here to `P ⊇ I`: for `P ⊉ I` the localization `I_P` is the unit ideal, of analytic spread `1`, see the first Check"; (c), (d): "stated there for every ideal; properness is needed" | repaired; `k[x, y]`, `I = (x)`, `P = (y)`: `ℓ(I_P) = 1 = dim R_P`, centre `(x) ≠ (y)` |
| a/N01 = b/C01, three *Needs:* lines | §7.5: "base §§1.1, 1.5"; §10.1: "§§5.2, 5.4, 5.5, 8.1"; §13.2: "§§5.5, 6.5, 9.3, 9.5, 10.2, 10.3, 12.5, 12.10, 13.1" | repaired |
| a/N02, §7.3 (b) | "the first and third conditions are HS Theorem 6.8.3 (1) and (2); the second, with all ring maps, is proved here" | repaired |
| b/C02, the closure TorsionCohomologyInfrastructure §0.7 uses | §6.2: "for `J` the image of an ideal `I` of `R` … `J̄` is the closure that TorsionCohomologyInfrastructure §0.7 uses, with coefficients in the `Iⁱ`, and when `S` is integral over `R` it is the closure `(IS)‾` of the ideal `IS`", with a new Check and the scope paragraph reworded | repaired; §0.7 on main takes `a_k ∈ I^k`; `R = k`, `S = k[x]`, `I = R`: `k` against `k[x]`; `n = 0`: both sides are `S` when `S` is integral |
| b/C03, §12.8 first Check | "The extra member is `ord_{(X, Y, Z)}`, with value `2`: … the facets `a + b = 1`, `a + c = 1` and `a + b + c = 2`" | repaired; on the exponents `(2,0,0), (1,1,0), (1,0,1), (0,1,1)`: `a + b` takes `2, 2, 1, 1`, `a + c` takes `2, 1, 2, 1`, `a + b + c` takes `2` four times, and the four points span a plane |
| b/C04, Kodiyalam–Verma | "the Rees algebra of a submodule `M` of a finitely generated free module `F` in the symmetric algebra of `F`, of which multi-Rees algebras are the case `M = I₁ ⊕ ⋯ ⊕ I_r ⊆ R^r`" | repaired; agrees with kodiyalam-verma line 16 |
| b/N01, EGA III range | "(2.3.5)–(2.3.7)" in the scope paragraph, the reference list and the manifest | repaired |
| b/N02, §12.4 | "stated there for every ideal and corrected here: for `I` in a minimal prime the union need not consist of centres, as the third Check shows" | repaired |

No repair introduced a false statement. The one loose end is C01.

## C01 — The intersection formula `⋂ₙ (Iⁿ)‾ = ⋂ {P minimal : I + P ≠ R}` is an input of the route of §12.5 (i) but is stated only inside a parenthesis, with an exercise as its locator, no route, and no section of its proof in the *Needs:* line

An implementer of §12.5 (i) reaches "enlarging `k`, `x ∉ (I^k)‾` by the intersection formula quoted
in (b)" (line 1474) and finds the formula only in the citation of (b) (line 1416: "with (i) and,
for a Noetherian ring, `⋂ₙ (Iⁿ)‾ = ⋂ {P minimal : I + P ≠ R}`, HS Exercise 5.15"). The source is an
exercise (huneke-swanson line 5256), so there is no proof to follow, and the natural proof uses a
discrete valuation ring centred on a prime containing `I`, that is §7.1 (c) and §7.2, which the
*Needs:* line of §12.5 (lines 1476–1478) does not list (it has no section of Layer 7). The formula
is true; I checked it on `k × k` with `I = k × 0` (both sides `k × 0`), on `k[ε]/(ε²)` with `I = 0`
(both `(ε)`), on a domain with `I` proper (both `0`) and on `I = R` (both `R`, the empty
intersection). Smallest change: give it its own item in §12.5 (the next free letter, so that no id
moves) with a route, for instance: "`⊇`: by the base's §1.5, since modulo a minimal prime `P` the
image of `I` is the unit ideal when `I + P = R`, and the image of `x` is `0` when `x ∈ P`. `⊆`: for
a minimal prime `P` with `I + P ≠ R` and `x ∉ P`, either `I ⊆ P`, and the closure of the zero ideal
of the domain `R/P` is `0`; or the image of `I` lies in a nonzero prime of `R/P`, a discrete
valuation ring `V` between `R/P` and `κ(P)` is centred on it (§7.1 (c)), and `v(x̄) ≥ n·v(I) ≥ n`
for every `n` (§7.2) is impossible for `x̄ ≠ 0`"; let (b) and (i) refer to that item, and add
§§7.1, 7.2 to the *Needs:* line. No cycle arises: Layer 7 precedes Layer 12.

## Verified sound

Counts: 32 declarations of `Suggested.lean` read (14 definitions, 18 theorems), each compared with
its elaborated type and its README statement; 9 layers and 48 numbered sections of the README
read, with their Checks recomputed or compared with the text they cite; 50 source locators opened
in this pass (35 in huneke-swanson, one errata entry, 4 in lejeune-teissier, the 7 Stacks tags,
Temkin Lemma A.1.1, Das–Roy Lemma 3.1, Kodiyalam–Verma Theorem 1); 32 supplier sections of 12 roadmaps resolved again
at this head; about 45 library names of the supplier contracts opened at the pins (about 31 in Mathlib
`1b1ccf4`, 14 in Tau Ceti `2fd255d`), all present under the namespace and in the file the README gives.

### Dependency check

```
depcheck: 49 roadmaps, 229 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The pull request changes only the package folder (README.md,
Suggested.lean, metadata.toml, sources.toml and two reports). No pull-request number, process
narrative, machine path, `lemma`, `set_option`, `#eval`, `True` placeholder or sorry'd definition in
the README or the Lean file; imports are `import Mathlib` and `TauCeti.RingTheory.UniversallyCatenary`,
which exists at the pin. Declared supplier gaps: none, and none is needed.

### Supplier citations, resolved at this head

- **IntegralClosureOfIdealsAndReductions** (an open pull request that adds a new roadmap folder,
  read at its head; not on main and not in the merge order). Conventions and §§1.1–1.6, 2.1–2.3,
  3.1–3.3, 4.1 exist with the statements cited. Hypotheses compared at each use: §1.3 needs `I`
  finitely generated (used here only over Noetherian rings: §§7.6, 9.1 (d), 13.1 (a)); §1.5 is for
  every commutative ring (used so in §7.3 (b)); §2.2 needs an infinite residue field (§§9.6, 9.7,
  13.1 (b), 13.3 pass to `R(X)` or assume it first); §3.2 (3) takes `√J = m` (§11.3 uses `J = m^l`);
  §3.3 gives `((I^ℓ)‾)ⁿ = (I^{ℓn})‾`, which makes `(I^{kl})‾` normal as §13.2 says; §4.1 takes
  `√I = m`. The Checks cited are there (§2.2 over `𝔽₂` and `𝔽₄`, §3.3, the Layer 1 Example). The six
  repeated definitions have the same bodies; `IsReductionOf`, `IsMinimalReductionOf` and
  `fibreConeSubalgebra` are declared there; the namespaces differ, so no fully qualified name is
  shared.
- **On main:** DeformationAndDerivedPatchingAlgebra §3.11 (cumulative function, degree
  `dim Supp M`), §3.12 (`multiplicityCoefficient`, `e(Iʳ) = rᵈe(I)`, completion, flat local maps
  with `m_B = m_A B`, the factor `[k_B : k_A]`), §3.13 (`A(t)`, superficial elements over an
  infinite residue field, equality `λ(M/(x)M) = e_(x)(M)` exactly for Cohen–Macaulay `M`, formally
  unmixed with its implication to equidimensionality); DeformationAndDerivedPatchingAlgebraPartII
  §K3.6 (the finite-type height inequality with no catenarity hypothesis; `dim A[Jt] ≤ dim A + 1`);
  PadicLocalLanglandsForGL2Qp §0.5; GroebnerGeometry §4.2; AdicSpacesPartIII §R2.10
  *adic-local-flatness-criterion*, whose text gives the Noetherian form quoted in the contracts;
  SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13 with `exists_linear_normalization`,
  `Ring.IsJapanese.of_complete_local`, `Ring.IsNagata.of_complete_local`, *IsNagata.of_finiteType*,
  *IsNagata.integralClosure_finite*, `excellent_examples`, *IsCatenary.test_nagata*;
  LogicAndDefinabilityInNumberTheoryPartII §6.3; ClassicalAdicEtaleCohomology §5.3 (`V(T)`, its
  localization form and residue field `κ(T)`); TorsionCohomologyInfrastructure §0.7;
  LocalFieldsRamificationPartII, Conventions; AdicCoefficientsAndComparisonsPartII §4.2. No open
  pull request drops an id cited here.

### Library declarations at the pins

`Algebra.Smooth.flat` is an instance in `Mathlib/RingTheory/Smooth/Flat.lean`;
`TensorProduct.toIntegralClosure_bijective_of_smooth` takes `[Algebra.Smooth R S]` and an arbitrary
`R`-algebra `B`, which is what the route of §6.7 needs for the base change `R[It] → S ⊗_R R[It]` and
`B = R[t]`; `Ideal.Filtration.submodule_fg_iff_stable` needs finitely generated pieces;
`Ideal.height_eq_height_add_of_liesOver_of_hasGoingDown` is in
`Mathlib/RingTheory/Ideal/KrullsHeightTheorem.lean`; `Valuation.leIdeal` is in
`Mathlib/RingTheory/Valuation/Integers.lean`; `Algebra.trdeg` is cardinal-valued, in the universe
of the algebra, so both sides of `SatisfiesDimensionFormula` live in one universe;
`TauCeti.Excellence.IsUniversallyCatenary` includes Noetherianity and quantifies over algebras in
the universe of `R`, with `isCatenary_of_finiteType` for every universe;
`Ideal.isNoetherianRing_adicCompletion` and `AdicCompletion.faithfullyFlat_of_isLocalRing` are
instances under those names. No pinned declaration states a target of this roadmap.

### Ownership

Searched by object on main, at the heads of the open roadmap pull requests and in the board's
packages: Krull domain, Mori–Nagata, formally equidimensional (quasi-unmixed), Rees valuation,
asymptotic Samuel function, dimension formula, graded Noether normalization, divisorial valuation,
reduction number, analytically unramified, Newton polyhedron, superficial element. The only
statements of these objects as targets are in this roadmap and its base (which lists Rees
valuations, the valuative criterion, `ht I ≤ ℓ(I) ≤ dim R` and Rees's multiplicity theorem as not
treated). The other hits are uses: AutomorphicCongruences assumes a Krull domain;
JetSchemesAndArcSpaces and the heights roadmaps mean prime divisors over a variety by "divisorial
valuation"; "dimension formula" elsewhere is a different statement (secant sequences, quantum
groups, modular forms); DirectSummandsAndBigCohenMacaulay and PurityForFlatCohomology state none of
them. This roadmap is the owner, as its scope section says. The board's package
ReesValuationsAndNormalizedBlowUps is the filed target from which this roadmap was designed, not a
second plan.

### Headline theorems and padding

Headlines of the Summary: the valuative criterion (every ring; Noetherian form; `v̄_I(r) ≥ c`);
existence and uniqueness of Rees valuations, `v̄_I` through them, rationality, asymptotic primes;
Ratliff's theorems on parameter ideals and the dimension formula theorem; `ht I ≤ ℓ(I) ≤ dim R`;
Burch; McAdam; Rees's and Böger's multiplicity theorems. All are stated in `Suggested.lean`, with
Mori–Nagata and Rees's birational finiteness theorem in addition; the docstring's claim that none is
unstatable is correct. One-tactic probe: none of the 18 theorems restates a definition, follows
from one library lemma, mirrors a Check or treats a boundary case. The closest to a corollary is
`IsReesValuationSet.div_le_asymptoticSamuelFunction_iff`, which is
`natCast_le_asymptoticSamuelFunction_iff` at `x^q` rewritten by the third clause of the definition,
but it also needs the power law `v̄_I(x^q) = q·v̄_I(x)` (Fekete), and the README's route says so; it
is the form in which the headline `v̄_I = min vᵢ/vᵢ(I)` is stated. Each of the 14 definitions is
used by a stated theorem.

### Table: declarations of `Suggested.lean`

| Declaration | Context | Instances tried, values on each side | Result |
|---|---|---|---|
| `IsIntegralOverIdeal`, `idealIntegralClosure` | `{R} [CommRing R]` | `k[x,y]`, `(x²,y²)`: `xy` root of `T² − x²y²`, `x²y² ∈ I²`: integral; `x`: order `1 < 2`: not; zero ring: `p = 1` | bodies equal the base's |
| `fibreCone`, `analyticSpread` | `[IsLocalRing R]` | `I = R`: `k[t]`, `1`; `I = 0`: `k`, `0`; `(ε) ⊂ k[ε]/(ε²)`: `k[T]/(T²)`, `0`; `m ⊂ k[[x,y]]`: `2` | bodies equal the base's |
| `hilbertSamuelFunction`, `multiplicityCoefficient`, `IsHilbertSamuelPolynomial` | `(A) (M)` explicit | `k[[x,y]]`, `m²`: `(n+1)(2n+3)`, `2!·2 = 4`; `(x²,y²)`: `2(n+1)(n+2)`, `4`; Artinian `A`: constant `λ(A)`; non-primary `I`: length `⊤`, no `P` | sound |
| `idealOrder`, `asymptoticSamuelFunction` | `{R}` | `k[x]`, `(x²)`: `ord(xⁿ) = ⌊n/2⌋`, sup `1/2`; `I = R`: `⊤`; nilpotent `x`: `⊤`; `x = 1`, `I` proper: `0`; zero ring: `⊤` | sound |
| `mem_idealIntegralClosure_iff_forall_valuationRing` | `R V : Type u` | zero ring: no `V`, both true; field, `I = 0`, `r = 1`: `V = k`, `1 ∉ 0`, both false; `(x²,y²)`: `xy` both true, `x` both false (`ord 1 < 2`) | true; every `κ(P)` is in `Type u` |
| `…_iff_forall_isNoetherianRing_valuationRing` | `[IsNoetherianRing R]` | field, `I = 0`, `r = 1`: the field is an admissible `V`, both false; `k[ε]/(ε²)`, `I = 0`, `r = ε`: every `φ` kills `ε`, both true | true |
| `natCast_le_asymptoticSamuelFunction_iff` | `[IsNoetherianRing R]` | `c = 0`: both true; `(x²) ⊂ k[x]`, `r = x`, `c = 1`: `1/2 ≥ 1` false, `x ∉ (x²)` false; `k[x,y]/(xy)`, `I = (x)`, `r = x`: `c = 1` true/true, `c = 2`: `1 ≥ 2` false, `x ∉ (x²)‾ = (x²)` false; `I = 0`, `r` nilpotent, `c = 1`: `⊤`, `r ∈ √0` | true |
| `SatisfiesDimensionFormula` | `[IsDomain R]`, `S : Type u`, injective structure map | `k ⊂ k[x,y]`, `Q = (x)`: `1 + 1 = 0 + 2`; `k[x] ⊂ k[x,x⁻¹]`, `Q = (x−1)`: `1 + 0 = 1 + 0`; `R` a field: `ht Q + trdeg κ(Q) = trdeg S` | matches HS Definition B.3.3 |
| `height_le_analyticSpread_and_…` | `I ≠ ⊤` | `I = 0`: `0 ≤ 0 ≤ d`; `(ε) ⊂ k[ε]/(ε²)`: `0 ≤ 0 ≤ 0`; `(x²,xy) ⊂ k[[x,y]]`: `1 ≤ 2 ≤ 2`; `I = R`: `⊤ ≤ 1` false, excluded | true |
| `IsKrullDomain` | `[IsDomain A]` | field: no height-one prime, clause 2 reads `Frac A = A`: holds; rank-two valuation ring: `x ∈ A_P ∖ A` refutes clause 2; `k[t²,t³]`: the localization at `(t²,t³)` is not integrally closed; `k[x₁,x₂,…]`: holds | determines HS Definition 4.10.1 |
| `isKrullDomain_integralClosure` | Noetherian domain | field: closure the field; `k[t²,t³]`: `k[t]` | true |
| `IsFormallyEquidimensional`, `IsLocallyFormallyEquidimensional` | `[IsLocalRing R]`; any ring | `k[[x,y,z]]/(xy,xz)`: quotients of dimension `2`, `1`: fails; `k[[x,y]]/(x²,xy)`: one minimal prime: holds; field: holds | sound |
| `isReduced_adicCompletion_iff_…` | Noetherian local domain | field: `S = K`, both true; `k[[x]]`, `S = k((x))`: closed; matches huneke-swanson line 8316 | true |
| `IsReesValuationSet` | `{R}` | `I = R`: only `∅` (a member with `v(I) = 0` is omissible); zero ring: `∅`; two equivalent members: one omissible; `I = 0`, domain not a field: any one discrete valuation; field, `I = 0`: none (`∅` gives `R ≠ 0`); `k × k[x]`, `I = k × (x)`: `{ord_x ∘ pr₂}` | determines HS Definition 10.1.1 up to equivalence |
| `IsReesValuationSet.exists_isEquiv` | `I` in no minimal prime, no Noetherian hypothesis | the function `min v/v(I)` of a set is fixed by the closures of the powers (`w ≥ p/q` iff `x^q ∈ (I^p)‾`, each `v(I^p) = p·v(I)` attained), so two sets give one `w`; `I = 0` in a domain: two inequivalent sets, excluded | true (huneke-swanson line 8700: "a ring") |
| `exists_isReesValuationSet` | no prime minimal and maximal contains `I` | field, `I = 0`: excluded, and none exists; `(ε) ⊂ k[ε]/(ε²)`: excluded, none exists; `I = 0 ⊂ k[x]`: `{ord_x}`; `k × k[x]`, `I = k × (x)`: allowed, `{ord_x ∘ pr₂}` | true; hypothesis necessary |
| `…div_le_asymptoticSamuelFunction_iff` | `0 < q`, any `I` | `(x²) ⊂ k[x]`, `x`: `p = 1, q = 2`: `1/2 ≤ 1/2`, `2 ≥ 2`; `p = 2, q = 1`: false, `1 ≥ 4` false; `I = 0 ⊂ k[x]`, `x ≠ 0`, `p ≥ 1`: `0 ≥ p/q` false, `v(x)^q ≤ v(0) = 0` false; `p = 0`: both true | true |
| `asymptoticSamuelFunction_eq_top_or_exists_div` | every ideal | `(x²,xy)`: `1/2`, `0`; `k[x,y]/(xy)`, `(x)`: `1`, `0`, `0`; zero ring: `⊤` | true |
| `…setOf_mem_associatedPrimes_eq` | `I` in no minimal prime | `n = 0`: no associated prime; `(x²,xy) ⊂ k[x,y]`: `{(x), (x,y)}` both sides; `k[x,ε]/(ε²,εx)`, `(x)`: `(Iⁿ)‾ = (xⁿ,ε)`, `{(x,ε)}` both sides; `k × k[x]`, `k × (x)`: `{k × (x)}` both sides; `I = R`: `∅ = ∅` | true |
| `mem_idealIntegralClosure_of_mul_mem_of_le_height` | `x : Fin (n+1) → R` | `n = 0`, `m ≥ 1`: `r x₀` nilpotent with `x₀` in no minimal prime gives `r` nilpotent; `m = 0`: trivial; unit ideal (`k × k`, `x₀ = (1,0)`, `x₁ = (0,1)`): `(a,b)(0,1) ∈ k × 0` gives `b = 0` | true |
| `height_eq_of_mem_associatedPrimes_…` | `x : Fin n → R` | `n = 0`, `m ≥ 1`: `Ass(R/√0)` = minimal primes, height `0`; `m = 0` or unit ideal: no associated prime | true |
| `tfae_isUniversallyCatenary_satisfiesDimensionFormula` | Noetherian domain, `R : Type u` | field: all three; `k[x,y]`: all three | matches HS Theorem B.5.1 |
| `exists_maximalIdeal_mem_…_iff_analyticSpread_eq` | `I ≠ ⊤`, formally equidimensional | `k[[x,ε]]/(ε²)`, `I = (ε)`: `(Iⁿ)‾ = (ε)`, `Ass = {(ε)}`, `ℓ = 0 ≠ 1`: false/false; `k[[x,y]]/(xy)`, `(x)`: `m = ann(xⁿ⁻¹)` mod `(xⁿ)`, `ℓ = 1 = dim`; dimension `0`: true/true | true |
| `exists_forall_maximalIdeal_mem_…` | `I ≠ ⊤` | `(ε) ⊂ k[ε]/(ε²)`: `ℓ = 0 = dim`, `m` associated to `(ε)`; `(x²,xy) ⊂ k[[x,y]]`: `xⁿmⁿ` | true |
| `le_idealIntegralClosure_iff_multiplicityCoefficient_eq` | formally equidimensional | `d = 0`: `Ī = m ⊇ J`, both polynomials `λ(A)`: true/true; `(x²,y²) ⊆ m²`: `4 = 4`; `(x²,y²) ⊆ (x,y²)`: `4 ≠ 2`, `x ∉ Ī`; `k[[x,y,z]]/(xy,xz)`, `(y,z,x²) ⊆ m`: `1 = 1` but `x ∉ Ī`: hypothesis needed | true |
| `le_…_forall_mem_minimalPrimes_multiplicityCoefficient_eq` | `ℓ(I) = ht I`, `J ≤ √I` | `I = ⊤`: `1 ≠ ⊤`, excluded; `I = 0`: `J` nilpotent, both sides true (`λ(R_P)` twice); `k[[x,y,z]]`, `(x²,y²)`: `4 = 4` and `2 ≠ 4`; `(x²,xy) ⊆ (x)`: `ht 1 < ℓ 2`, excluded, and the conclusion fails | true |

### Table: README targets (values computed on each side)

| Section | Instances and values | Result |
|---|---|---|
| Conventions, witnesses | `ord_{(x²)}(x³) = 1`, `(x⁴) = 2`, `v̄ = 1/2`; `I_{1/2} = (x,y)` for `(x²,y²)`; `ℓ(R) = 1`, `ht R = ∞` | agree |
| 5.1–5.2 | `(x²,y²) : (x,y) = (x,y)²`, `(x,y)² : (x,y) = (x,y)`; `0̄ = (ε)`; `k[x,ε]/(ε²,εx)`: `(x²)‾ = (x²,ε)` | agree |
| 5.3–5.5 | `(x²,y²)(x,y)² = (x,y)⁴`; `(x²y)² = x³·xy²`; cusp `(t³)² = (t²)³`; route of 5.5: `rⁿ⁺¹ ∈ J(J+(r))ⁿT`, and `aM = 0` gives `arⁿ = 0`; `(1+i)² = 2i` | agree with HS 1.1.8 (line 622), 1.5.2, 1.6.1 |
| 6.1–6.2 | characteristic `2`: `(Y+Z)² = X³`, `Z` transcendental over `k(X)`; `ℤ·½ ⊂ ℚ`: `(2s)ⁿ + ⋯`, closure `ℤ·½`; idempotence through `R[J̄t]` integral over `R[Jt]` | agree |
| 6.3–6.4 | degree `m ≤ −n` of `(t⁻ⁿS)‾` is `R`; `(x³y)² = x⁴·x²y²`; `(3,1)` above `(3,2/3)`, `(2,1)` below `(2,4/3)`; `(X³,XY,Y²)`: `(2,0)` has `a + 2b = 2 < 3` | agree |
| 6.5–6.7 | `k[ε]/(ε²)`, `I = 0`: total ring `R`, printed formula adds `εtⁿ`; cusp: `s³ ∈ s²k[s]`, `s³ ∉ s²R`; `(x,y)²ⁿ` stable from `1`; the Mathlib base-change statement read at the pin | agree |
| 7.1–7.5 | field: no discrete valuation ring over it; `v(I⁰) = 0` against `0·∞`; (b) `n = 0` and a zero generator; (c) minimal `P ⊇ I`; (d) `a = ⌊m/2⌋`, `b = m − 1 − a ≤ m/2`; (e), (f) through `κ(P)` when `I ⊆ P` | agree with HS 6.8.12, 6.8.14 (lines 6362, 6403) |
| 7.6 | superadditivity; power law at `k = 0` fails (`v̄(1) = 0`); `ℤ[X^{ℝ≥0}]`: `⌊λ⌋`, `λ` | agree with lejeune-teissier lines 235–267 |
| 8.1–8.3 | `1 + 1 = 0 + 2`; `1 + 0 = 1 + 0`; `ht Q′ = ht 𝔫 + ht(Q′/𝔫)` in catenary `R[x]`; `dim R[It] = 2` for `k[x,y]/(xy)`, `(x)`; `X² + XY + Y²` coprime to `XY(X+Y)` over `𝔽₂`; `A/(X²,Y) = k ⊕ kX` | agree with HS 5.1.4, 5.1.6, 5.1.7, 4.2.3 (lines 4540, 4581, 4595, 2970) |
| 9.1–9.7 | `X_{n+2}^{n+1} ≠ 0`; (g) by Nakayama on `Iⁿ⁺¹`; `k[X²,X³]/(X⁵,X⁶)`: `mI = (X⁴)`, `mJ = 0`; (b) of 9.3: `(0 : x)I^c ⊆ (0 : x) ∩ I^cM = 0`; syzygies of coprime quadrics: one relation among six products | agree with HS 8.1.8, 8.3.3, 8.5.4, 8.5.7, 8.4.2 (lines 7088, 7215, 7442, 7493, 7365) |
| 10.1–10.2 | `ht P = ht Q` in (c) by going up and uniqueness; node: two primes; `(2+i)(2−i) = 5`; rank-two valuation ring | agree with HS 4.8.2, 4.8.6 (lines 3884, 4004) |
| 10.3 | (d): `dim S/pS ≥ dim S/q = dim S`, then `dim R/p = dim S − dim S/mS = dim R`, no catenarity used (HS B.4.5, line 18632, assumes it); converse of (e): `(yz, z² − x²z) = z·(y, z − x²)`, initial ideal `(yz, z²)`, one minimal prime | the README's two departures from the book are right |
| 11.1–11.4 | (b) of 11.1 on `k[ε]/(ε²)` (`(ε) ⊄ 0`) and on a field; Stacks 032Y, 0331, 03GH, 0334 read; `ℤ[x]`, `(2x)` | agree with HS 9.1.2 (4), 9.2.2 (lines 8225, 8316) |
| 12.1–12.4 | charts of `(x²,xy)`: `k[x,y/x]` gives `ord_{(x,y)}`, `k[x/y,y]` gives `ord_x` and `ord_{(x,y)}`; `P` minimal and maximal with `I ⊆ P`: `x` in the other minimal primes; `min(1,1/2)`; grouping by centre in the primary decomposition | agree |
| 12.5 | (i), second claim: `x` in the other primary components and outside `p` exists; `P^{2nk} ⊆ Iⁿ + pⁿ`, `xpⁿ = 0`; (b): `ht m ≤ j < dim R`; (c) (2) ⇒ (3) through §6.5, §10.1 (f); intersection formula on four instances (C01) | agree with HS 5.4.4, 5.4.5 (lines 4881, 4897) |
| 12.6 | Burch: `dim S/Q = ℓ(I) = dim R` forces `ht Q = 1`; `k[[x,y,z]]/(xy,xz)`, `(x+y)`: `x^{n−1}` shows `ord_x` on the line is not omissible, `ℓ = 1 < 2` | agree |
| 12.7–12.10 | `k(y/x)`; facets of `(X²,XY,XZ,YZ)`; `(X²,XY)`: facets `a = 1`, `a + b = 2`; `X³Y²`: `9 ≥ 9`, `8 ≥ 6`, `5 < 6`; `I_α` well defined (`yᵏ` integral over `Jᵏ` gives `y` integral over `J`) and an ideal through §§6.1, 6.2; `I_{1/2} = (x)` for `(x²,xy)` | agree with HS 10.2.5, 10.4.3, 10.4.4, 10.4.8, 10.5.2, 10.5.5, 10.5.6 |
| 13.1–13.3 | (c): first difference of the exact sequence, statement equals HS 11.1.7 (2) (line 9942); `k[[x,y]]/(x²,xy)`: `ym = m²`, `e = 1`, `λ = 2`; `R_{(x)}` a field in `k[[x,y,z]]/(xy,xz)`; Layer 13 Example by Rees's theorem with `J = Ī` | agree |

**Order of the build.** No cycle: every *Needs:* line points to earlier sections, the base or main;
within §12.5 the order is (a), (i), (b), (1) ⇒ (2) ⇒ (3) of (c), (g), (h), (3) ⇒ (1), (d), (e), (f).

## Not verifiable

- Flenner–Manaresi is cited by locator only (no text); HS Theorem 11.3.5 states it and says its
  proof is beyond the book (huneke-swanson line 10453), as the README reports.
- The steps the routes take from Huneke–Swanson by reference ("HS's argument" in §§9.1, 10.1 (e),
  (f), 12.1 (c), 12.10 (c), and Schaub's proof in §13.2) were compared with the statements at
  their locators, not re-derived line by line.
- Lipman §§5–6, Illusie–Temkin §2.2, Ma–Schwede Appendix A and the EGA locators are cited only for
  what is outside the roadmap; they were not opened again in this pass.
- No Lean was elaborated in this pass.

Source independence: 41 passages compared with 6 sources (35 with huneke-swanson, 2 with lejeune-teissier, one each with temkin-2023-relative-log, stacks-algebra, das-roy, kodiyalam-verma), none shared beyond what the mathematics forces (longest shared run five words, "the p-primary component of 0", huneke-swanson line 4892); largest share huneke-swanson, about 180 of about 205 locators; contents compared with huneke-swanson: independent at the level of layers (Layers 5 to 13 draw on its Chapters 1; 1, 2, 5, 19; 6; 4, 5, B; 8; 4, B; 9; 5, 9, 10, B; 11, an order that is not the book's and that the *Needs:* lines force where it agrees: §12.2 needs §§7.1, 7.5, 10.2, §13.2 needs §12.5), while the sections of Layer 9 run beside its §§8.1, 8.2, 8.5, 8.3, 8.4, 8.6 and those of Layer 12 other than 12.3 to 12.5 beside its §§10.1, 10.2, 10.4, 9.3, 10.4, 10.3, 10.5.

Research link: the headlines are the theorems of Rees (valuations, multiplicity, analytic unramifiedness), Ratliff, McAdam, Burch and Böger as Swanson–Huneke (2006) give them; the README's scope section names Lipman (1969), Temkin (2023), Ma–Schwede (2018), Das–Roy (2024) and Kodiyalam–Verma (2025) as work that builds on them. Rests on the README and on the sources read.

## Source issues

- **Misprint** in huneke-swanson at Proposition 5.1.6, §5.1: the source says the bound `ℓ(I) ≤ dim gr_I(R) = dim R` holds for any ideal; it should be any proper ideal, the associated graded ring of the unit ideal being zero; affects a stated result.

The place in the text read is huneke-swanson line 4581; the authors' errata entry for 5.1.6
(huneke-swanson-errata line 263) corrects the ideal `M` only. The README already states §8.2 (b)
for proper ideals.

The eleven huneke-swanson entries and the das-roy entry of the round-1 reports were reread at
their locators and stand as written there; they are not repeated.

## For the human reviewers

- **Scope.** One book, huneke-swanson, carries about 180 of about 205 locators; Layers 9 and 12 have sections parallel to its §§8.1–8.6 and 10.1–10.5. I judged the arrangement independent (see `Source independence:`).
- **Licence.** The route of §12.5 (i) (README lines 1470–1476) has the steps, order and letters of the book's proof of Lemma 5.4.4 (huneke-swanson lines 4887–4895); longest shared run five words. I judged it forced by the mathematics.
- **Licence.** Every source but the Stacks project is recorded in `sources.toml` as `operator-local`; the manifest says the service did not accept the authors' page for huneke-swanson.
- **Licence.** The base's README says a public Apache-2.0 formalisation has `fibreCone` and `analyticSpread` with the same bodies; `Suggested.lean` here repeats them from the base.
- **Scope.** The README departs from the book in the eleven places listed under Source issues in round 1; none is in the authors' errata, each was recomputed, none checked against a second published source.
- **Supplier.** The base, IntegralClosureOfIdealsAndReductions, is an open pull request of another author, neither on main nor in the merge order; this roadmap cannot merge before it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87e64225c482a7c764a9e44c68ff4edcafedb148", "job": "RT-IntegralClosureOfIdealsAndReductionsPartII~2a", "model": "fable", "worker": "chris-x29"} -->
