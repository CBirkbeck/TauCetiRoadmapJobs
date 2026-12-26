<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46391#issuecomment-8092643396 -->
Red team round 1 pass b (claude) of 3fd6214

Verdict: needs_changes

**Source independence:** 20 passages compared with 2 sources (OAI26BSD at its 9 locators; OAI26lib at the definitions of its files Atlas, Theta, Phase, Section and Torus), none shared: the library is Lean code and the README restates its definitions in prose; largest share OAI26lib, 14 of 15 locator paragraphs; contents compared with OAI26lib's list of files: sections 1.1–1.3, 2.5–2.7 and 3.8–3.10 follow its files in import order, an order the needs lines 1.3 → 2.5 → 2.6 → 2.7 → 3.8 → 3.10 → 4.11 → 4.12 → 4.13 → 4.14 force; the four layers are the roadmap's own. Seventeen of its 22 cited files were not read by this pass.

**Research link:** the objects are the elliptic input of the source collection's formal arguments on the Birch and Swinnerton-Dyer conjecture (OpenAI, 2026: manuscript and Lean library, unrefereed), built on the classical theory of θ₁, Weierstrass functions and the Weil pairing; rests on the README's Summary and on OAI26BSD §§3.2–3.3, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for the openai/math collection (OAI26lib, Lean, commit 25d68c0; OAI26BSD, preprint; both unrefereed, read from the repository). Field: number theory, mathematics. No cited author is the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Sections 4.11 and 4.13 depend on DeligneWeightsAndPurity §0.20, which main does not have, for a fact the pinned libraries already give

   A reader who follows the `*Needs:*` lines of 4.11 and 4.13 (lines 339 and 395; the Dependencies paragraph of Layer 4, line 442; the contract entry, line 543) is sent to a section that DeligneWeightsAndPurity on main does not contain: its Layer DWP.0 ends at §0.19. §0.20 exists only at the head of the open pull request that adds GlobalAndLocalRegisters, a roadmap the merge order lists at line 624, while this roadmap stands at line 93, right after DeligneWeightsAndPurity. So the roadmap cannot merge at its place: it waits for a roadmap five hundred places later. The dependency check does not see this, because the citation names DeligneWeightsAndPurity and, on the `*Needs:*` lines, only its layer.

   The dependency is not needed. The package uses three clauses of §0.20. Clauses (vi) and (vii) it already takes from Tau Ceti (`TauCeti.IsAlgClosed.exists_ringEquiv_extend`, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`), as 4.12 does on its `*Needs:*` line. Clause (v), #ℂ_p = 𝔠, is the only one cited as a prerequisite (route of 4.11(a), line 337; route of 4.13(d), line 393), and it follows from three declarations at the pins, which I opened: the instance `PadicComplex.separableSpace` (Tau Ceti, `TauCeti/NumberTheory/Padics/Complex/Basic.lean`: the algebraic numbers are a countable dense subset of ℂ_p), `TauCeti.mk_le_continuum_of_secondCountableTopology` (Tau Ceti, `TauCeti/Topology/Bases.lean`: a second-countable T₀ space has at most 𝔠 points; a separable metric space is second countable by Mathlib `UniformSpace.secondCountable_of_separable`), and Mathlib `continuum_le_cardinal_of_nontriviallyNormedField` (`Mathlib/Topology/Algebra/Module/Cardinality.lean`: a complete nontrivially normed field has at least 𝔠 elements). The Tau Ceti pin of the content repository is f98bd9c, the commit at which §0.20 itself, at that head, says clause (v) "is cited" from these declarations. (The package report's sentence that the fact is not at the pins is out of date; the README does not repeat it.)

   The smallest repair is the one the package already made for clause (vii) in 4.12: in the routes of 4.11(a) and 4.13(d) derive #ℂ_p = 𝔠 from the three declarations, keep "DeligneWeightsAndPurity §0.20, clause (v)" named beside them as the section that states it (the filed citation stays, in the route); put the three declarations on the `*Needs:*` lines of 4.11 and 4.13 and in the Tau Ceti and Mathlib contract lists; and remove "DeligneWeightsAndPurity Layer DWP.0 (its section on …)" from those two `*Needs:*` lines and from the Dependencies paragraph of Layer 4. DeligneWeightsAndPurity §0.5 stays (main has it, and its clause (ii) is the extension used). Tested on the instance: with E = ℂ, L = ℂ_p, K = ℚ, `exists_ringEquiv_extend` needs ℵ₀ < #ℂ (Mathlib `Cardinal.mk_complex`) and #ℂ = #ℂ_p, which the three declarations give; nothing else of §0.20 is used. The same edit corrects the description of §0.20 in the contract entry and in the three places that call it the section "on cardinalities through dense subsets": at the head that defines it the section is titled "The cardinality of ℂ_p, isomorphisms extending two embeddings, and fixed fields of automorphism groups", and the general dense-subset bound is no longer in it.

One finding (P2), three small corrections, two format notes. The mathematics of the fourteen sections, the seven Lean headline statements and the supplier addition was recomputed and stands.

## C01 — The addition's second route for the tangent case uses two Tau Ceti declarations its needs line does not list

The unit added to EllipticFunctionsLiouvilleTheory (§4.5) gives an alternative route for z = w through `PeriodPair.weierstrassSigma_two_mul` and `PeriodPair.logDeriv_weierstrassSigma` (both exist at the pin, in `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Addition.lean` and `…/Weierstrass/Sigma.lean`), but its `*Needs:*` line names neither. The supplier's own §4.3 lists the inputs of its alternative route on that line after "for the alternative route". Add "for the alternative route Tau Ceti `PeriodPair.weierstrassSigma_two_mul`, `PeriodPair.logDeriv_weierstrassSigma`" in the same way.

## C02 — The first route of 2.4(d) redoes by hand a step that is a pinned declaration

"A basis (ω₁, ω₂) of Λ with Im(ω₂/ω₁) > 0 (swap the two if needed) gives Λ = ω₁Λ_τ" (line 132) is Tau Ceti `PeriodPair.exists_lattice_eq_smul_periodPair` (`TauCeti/Analysis/Complex/UpperHalfPlane/PeriodPair.lean`: every lattice is c·(ℤτ + ℤ) for some unit c and τ ∈ ℍ). Cite it there and on the `*Needs:*` line; an implementer then composes it with `PeriodPair.exists_g₂_g₃_eq` and `PeriodPair.g₂_smul`, `PeriodPair.g₃_smul` and writes no basis argument.

## C03 — The witness for flipped primes does not say which curve it is about

In the Conventions (line 37), "for ρ = −1 the prime 7 is flipped and 2√7·cos(θ_7 + π) = 4" depends on the base's curve: θ_7 is that of y² = x³ + 1 (tr(7) = −4, from the bullet above). Say "for y² = x³ + 1 and ρ = −1", as the Check of 4.14 does.

## N01 — The docstring of `latticeMultiplier` in `Suggested.lean` is labelled "1.2"; the README defines μ and ε in 2.5.

## N02 — On the `*Needs:*` line of 2.4 and in the Dependencies of Layer 2 the added section is cited by its layer and in words; once the supplier carries the unit, the citation is `EllipticFunctionsLiouvilleTheory §4.5`, as the route, the Status line and the contracts already write it.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | ModularCurvesPartII §1.5 | main | yes | e_N((aω₁ + bω₂)/N, (cω₁ + dω₂)/N) = exp(−2πi(ad − bc)/N) for Im(ω₂/ω₁) > 0; its Check e(1/3, τ/3) = ζ₃⁻¹ is the README's |
| 2.4 | SpecialFunctionsTheta §§1.1, 1.2, 1.3, 4.1 and 4.2 | main | yes | §1.2 parity, §1.3 lattice translations, §4.2 products, zeros, simple zeros, θ₁′(0) ≠ 0; §§1.1 and 4.1 are the series and the triple product behind them |
| 2.4 | EllipticFunctionsLiouvilleTheory §§2.1, 3.1 and 4.3 | main | yes | §2.1 entire and periodic is constant; §3.1 ζ′ = −℘, quasi-periods, and in its route the principal part 1/(z − u) of ζ(z − u); §4.3 addition theorems where ℘(z) ≠ ℘(w) |
| 2.4 | EllipticFunctionsLiouvilleTheory Layer 4 (its section on the chord law with ζ-slope) | the unit this package adds, id 4.5 | yes | reviewed below; 4.5 is free in the supplier on main (its Layer 4 ends at 4.4, and "V.4.5" is part of a longer id) |
| 2.4 | ModularForms §10D | main | yes | uniformisation u ↦ (℘, ℘′/2) onto Y² = X³ − (g₂/4)X − g₃/4; every curve is E_(Λ_z) |
| 2.4 | ModularCurvesPartII §§1.1 and 1.3 | main | yes | discriminant g₂³ − 27g₃² ≠ 0; g₂(uΛ) = u⁻⁴g₂(Λ), g₃(uΛ) = u⁻⁶g₃(Λ) |
| 2.7 | EllipticFunctionsLiouvilleTheory §2.1 | main | yes | |
| 4.11 | DeligneWeightsAndPurity §0.5 | main | yes | clause (ii) |
| 4.11 | DeligneWeightsAndPurity Layer DWP.0 (its section on cardinalities …) | not on main; §0.20 at the head of the open pull request adding GlobalAndLocalRegisters | yes there, clause (v) | R01 |
| 4.13 | DeligneWeightsAndPurity §0.5 | main | yes | clause (ii) |
| 4.13 | DeligneWeightsAndPurity Layer DWP.0 (the same section) | as for 4.11 | yes there | R01 |
| 4.14 | EllipticCurves Layer 3 | main | yes | the Hasse bound; its trace counts the singular point, as the README says |

Named in prose only, and checked: ModularCurvesPartII §1.4a (states the sign (−1)^(a+b+ab) the Check of 2.5 quotes), SpecialFunctionsLame §5.1, SpecialFunctionsTheta §1.5, EllipticFunctionsLiouvilleTheory §3.2, HeightsRationalPointsAndObstructions §§0.19, 0.23, 0.24 (headings exist on main), RankAndOrderOfVanishing §5.3 (exists at the head of its open pull request).

## Verified sound

**Counts.** Declarations read: 38 of `Suggested.lean` (7 theorems, 31 definitions and structures) and the one declaration of the addition. README targets read: 14 sections with all their clauses, 44 Checks and the 7 witnesses of the Conventions, every line of the file. Locators verified: 9 of the manuscript (all it has), and 113 declaration names of the formal library in five of its files. Checks and witnesses evaluated: 51. Supplier citations checked: 12 on `*Needs:*` lines, 8 in prose. Library names opened at the pins: 46.

**Declarations of `Suggested.lean`** (context: `namespace TauCetiRoadmap.EllipticCurveEnvironments`; the only `variable` line is `(β : HamelProjection) (T : ThetaData)` inside `namespace ThetaData`; no instance variables; elaborated types compared with the README for all 38, none has lost a binder).

| declaration | README | compared, with the instance computed | result |
| --- | --- | --- | --- |
| `RealTorus`, `torusProj`, `torusLift`, `planeArea` | Conventions, 1.1 | lift through `AddCircle.equivIco 1 (−1/2)`, values in [−1/2, 1/2); area((1, 0), (0, 1)) = 1 | agree; the collection's lift is the same interval |
| `HamelProjection` | 1.3(a) | fields: additive, identity on ℤ², n·β(z) ∈ ℤ² for some n > 0; β∘β = β follows (n·β(z) integral gives β(β(z)) = β(z)) | agrees |
| `hamelPhase`, `gridPairing` | 1.3(b), (c) | φ((1, 0), (0, 1/2)) = exp(πi/2) = i; χ_n(P, Q) = φ(Q̃, P̃)^(2n), order of arguments as in the collection's pairing | agree |
| `gridPairing_perfect` | 1.3(c) | lifts (i′/n, j′/n), (k′/n, l′/n): φ^(2n) = e(n·(k′j′ − l′i′)/n²) = e((jk − il)/n), independent of the representatives; n = 3, (1, 0, 0, 1): e(−1/3); n = 1: 1; nondegeneracy by Q = [(0, 1)/n], [(−1, 0)/n] | true as typed, for every β |
| `normalizedTheta`, `thetaLogDeriv` | 2.4(a) | product and quotient at τ = 0.3 + 1.1i, w = 0.23 + 0.17i: both 0.2404476552 + 0.1334527955i; θ(w + τ)/θ(w) = −e(−τ/2 − w); L(w + τ) − L(w) = −2πi, L(w + 1) = L(w); division by zero gives the value 0 at the lattice | agree |
| `TorusBichar`, `ThetaData`, `periodCoord`, `periodCoordInv` | 1.2, 2.5 | c(c⁻¹w) = (Im w/Im τ)τ + Re w − (Im w/Im τ)Re τ = w | agree |
| `latticeMultiplier` | 2.5 | ε(1, 0) = ε(0, 1) = ε(1, 1) = −1, ε(2, 0) = 1; ε(l + k) = ε(l)ε(k)φ(l, k), exponents differing by 2(ac + bc + bd) | agrees |
| `ThetaData.gaugedFrame`, `symFrame`, `thetaSigma`, `thetaTranslate`, `frameChange` | 2.5 | Φ(l, y): exponent area(l, y) − area(l, y) − area(βy, l) = area(βl, βy); q(x + y, x + y) = q(x, x)q(y, y)λ(x, y)Φ(x, y); σ(l + x) = μ(l, x)σ(x) at l = (1, 0): −φ(l, x); at l = (0, 1): −e(−τ/2 − c)·e(τ/2)·e(c)·φ = −φ | agree, and agree with the collection's definitions, read at their file |
| `ThetaData.thetaSectionSpace` | 2.5 | carrier: multiplier law for all (a, b) ∈ ℤ² and analyticity at 0 of t ↦ f(x + c⁻¹(t/s))/C(x, c⁻¹(t/s)); real body with its three closure proofs | agrees |
| `ThetaData.exists_factorization` | 2.7(b) | d < 0: no nonzero f; d = 0: z = l ∈ ℤ², empty product; d = 1: c·ψ_z with l = 0 | true as typed |
| `ThetaData.linearEquiv_thetaSections` | 2.7(d) | C(0, x + y)/C(x, y) = (q(x, x)λ(x, y))^d Φ(z, x)φ(z, x); Φ(z, l)φ(z, l) = e(−area(l, z)); l = (1, 0): (−1)^d e(v(z)); l = (0, 1): (−e(−τ/2))^d e(−u(z) − dw); Tau Ceti's law is exp(2πiβ − πikτ − 2πikz), read at its definition | α = d/2 + v(z), β = d/2 − u(z) as stated |
| `ThetaData.xCoord`, `yCoord`, `periodicZeta` | 2.5, 3.8 | period pair of τ has ω₁ = τ, ω₂ = 1, lattice ℤτ + ℤ; lift (0, 1) further: L drops by 2πi, 2πi·v rises by 2πi; ζ(0) = 0 | agree |
| `ThetaData.FitsCurve`, `shortWeierstrass`, `exists_thetaData_fitsCurve`, `FitsCurve.exists_addEquiv_point` | 3.10(a), (b) | g₂(sΛ) = s⁻⁴g₂(Λ): fit ⟺ g₂(τ) = −4a·s⁴; p³ − 27q² at p = −4a, q = −4b: −16(4a³ + 27b²); (y)² = (℘′/2s³)² = x³ + ax + b | true as typed |
| `ThetaModel`, `ThetaModel.periodicZeta_act` | 3.10(c), (d) | D(Q) = ζ(g·Q) − g(ζ(Q)) is additive since m(g·P, g·Q) = g(m(P, Q)) (uniqueness of chord slopes; both sides 0 when P, Q or P + Q is 0); at 2-torsion both sides are 0 | true as typed |
| `ComplexPlace`, `ComplexPlace.absVal`, `ThetaModel.IsGoodPrime`, `MetrizedThetaModel` | 4.11 | field by field against 4.11(c) and against the collection's structure: the 12 fields: seven laws, C_geo ≥ 1 and the data | agree |
| `ThetaBase` | 4.12 | field by field: 28 fields against the five bullets | agrees |
| `ThetaBase.rank_bound` | 4.12(a) | g(x(P)) = x(g·P) = x(P) for all g gives x(P) ∈ ℚ; a subgroup within distance C of every vector spans ℝ^r ((C + 1)e for a unit e orthogonal to the span is at distance ≥ C + 1); r = 2 with Γ cyclic is excluded | true as typed |

**Adversarial pass, further rows.**

| statement | instances | values | result |
| --- | --- | --- | --- |
| 1.1 | G₁, G₀, G₂; z = (0.7, 0.2); z/0 | {0}; T²; three points of norm 1/2; 0.3 < 0.7; 0·(z/0) = 0 | hold |
| 1.2 orthogonality | A = 0; (ℤ/2)² with (−1)^(ad − bc); ℤ/3 with ω^(xy); trivial bicharacter of ℤ/2 | 1; Σ_(c,d)(−1)^d = 0; Σ_t ω^(2t) = 0 ≠ 3; 2 ≠ 0 | both hypotheses needed, as the Checks say |
| 2.4(c) and the added §4.5 | τ = 0.3 + 1.1i; z = w = 0.13 + 0.21i; z = 0.23 + 0.17i, w = −0.31 + 0.42i (θ₁ series, 40 terms, independent code) | tangent: m = −6.022971 + 10.496729i = ℘″/℘′, half-slope −3.011485 + 5.248364i; generic: m = −3.939023 + 4.449991i = (℘′(z) − ℘′(w))/(℘(z) − ℘(w)); ℘″(z) = −725.488100 − 490.408103i on both sides; ℘(z + w) = −3.033636 − 0.388940i and ℘′(z + w) = −8.831091 − 12.813941i on both sides, the supplier's own Check values | the four identities hold; the unit's three Checks are right |
| §4.5, route | principal parts at 0 and −w | F and G both −1/z − ℘(w)z; residue 1 at −w for 2w ∉ Λ (−2℘′(w)/(−2℘′(w))) and for 2w ∈ Λ (℘″(w)(z − w)/(℘″(w)(z − w)²)) | route closes; m′ = 2(℘(z) − ℘(z + w)) gives the fourth identity |
| 2.6 | translate, pull-back, ψ relations | φ(l, u)^d φ(du, l) = 1; μ(nl, nx) = μ(l, x)^(n²); ψ_(l+z)(x) = μ(l, z)ψ_z(x)φ(l, x)²; ψ_z(l + x) = μ(l, x)ψ_z(x) | hold |
| 3.8 | scaling of 2.4(c) by s | m = m_τ/(2s); x(P + Q) = m² − x(P) − x(Q); (6℘² − g₂/2)/(2s⁴) = 3x² + A = m·2y in the tangent case | holds |
| 3.9 | (2, 3) on y² = x³ + 1; five random rational points | slope 2, 2P = (0, 1), 3P = (−1, 0), order 6; pair sum 4 = a − 2m(y − mx), product 0 = (y − mx)² − b; the discriminant identity exact at all five | holds |
| 4.11, 4.14 traces | y² = x³ + 1 at 3, 5, 7; y² = x³ − 1 at 7 | nonsingular counts 3, 6, 12, traces 1, 0, −4; all points at 3: 4, trace 0, which is Tau Ceti's `frobeniusTrace` by its definition through `pointCount`; twist: 4 points, trace 4 = (−1/7)(−4) | hold |
| 4.13 | ℚ(i) at 2 and 5; ℚ(∛2); 32d⁷ < d⁸ | norm 1/2 and 1 of −2e(i); Aut = 1; d ≥ 100 > 32 | hold |
| 4.14(c) | Δ at a₁ = a₂ = a₃ = 0 | −8(2a₄)³ − 27(4a₆)² = −16(4a₄³ + 27a₆²); −432 for y² = x³ + 1 | holds |
| 4.11(c) with 4.12, consistency | the trivial gauge at multiples nP of a seed | \|σ(nz)\| stays bounded while δ·exp(N) grows like exp(n²\|ν(P)\|²): a base forces a gauge with \|γ(P, P)\| > 1, which theta data allow ("nothing links γ to τ or s") | no contradiction; the structures are not shown inhabited here, which is the existence statement and Part II |

**Headlines and padding.** The four headline bullets of the Summary are stated by the seven theorems; the comparison 1.3(d) is not statable (the pinned libraries have algebraic Weil pairings only; no analytic pairing on ℂ/Λ) and the module docstring says so; the existence statement 4.14(d) is named there as not stated, with its reason. No declaration follows by one tactic or one library lemma: `exists_thetaData_fitsCurve` needs `PeriodPair.exists_g₂_g₃_eq`, the normalisation of C02 and the homogeneity of g₂, g₃; every definition is used by a headline.

**Ownership.** No roadmap on main or open states Hamel projections, theta data on ℝ², metrized theta models or the chord law with ζ-slope (searched by object). Tau Ceti's `PeriodPair.weierstrassZeta_add` assumes ℘(u) ≠ ℘(v), and Tau Ceti has no duplication formula for ζ, so the addition is not a duplicate. The consumers named in Downstream consumers are packages on the board. No name of `Suggested.lean` is declared by another roadmap.

**The addition.** Placed after the supplier's last unit of Layer 4 (a `###` heading, as §4.4), id 4.5, no source line, no record line, a needs line; its declaration follows the supplier's convention (prototypes in the roadmap's namespace, binders as `weierstrassP_add`).

**Dependency check.**

```
depcheck: 154 roadmaps, 797 edges, 0 problem(s)
```

**Section check.**

```
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither check sees R01, for the reason given there.

Filed text: 20 sections compared (the four opening paragraphs, §§1–15, Why it matters, Known sources, the licence paragraph, with the name); departures: none. The auxiliary torsion point as a datum of a job, the Hamel projection as a parameter and the citation of §0.20 for the items filed under GlobalAndLocalRegisters are the readings the package report records; the repair of R01 keeps the filed citation in the route.

Source independence: 20 passages compared with 2 sources (OAI26BSD at its 9 locators; OAI26lib at the definitions of its files Atlas, Theta, Phase, Section and Torus), none shared: the library is Lean code and the README restates its definitions in prose; largest share OAI26lib, 14 of 15 locator paragraphs; contents compared with OAI26lib's list of files: sections 1.1–1.3, 2.5–2.7 and 3.8–3.10 follow its files in import order, an order the needs lines 1.3 → 2.5 → 2.6 → 2.7 → 3.8 → 3.10 → 4.11 → 4.12 → 4.13 → 4.14 force; the four layers are the roadmap's own. Seventeen of its 22 cited files were not read by this pass.

Research link: the objects are the elliptic input of the source collection's formal arguments on the Birch and Swinnerton-Dyer conjecture (OpenAI, 2026: manuscript and Lean library, unrefereed), built on the classical theory of θ₁, Weierstrass functions and the Weil pairing; rests on the README's Summary and on OAI26BSD §§3.2–3.3, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for the openai/math collection (OAI26lib, Lean, commit 25d68c0; OAI26BSD, preprint; both unrefereed, read from the repository). Field: number theory, mathematics. No cited author is the pull request's author.

## Not verifiable

- The existence statement 4.14(d): no route is given and the collection's term was not opened (a locator only). Its statement agrees with the collection's proposition, read in Atlas.lean.
- The locators into the library's files Bichar, Sigma, Division, Factor, Coord, Curve, Model, Job, Extend, Existence, Place, Analytic/HW and the four files of Transcendence/MixedTate/Elliptic: these texts were not read by this pass. The statements they are cited for were checked as mathematics.
- Elaboration of `Suggested.lean` and of the addition's declaration: no Lean was run; the elaborated signatures supplied for the 38 declarations were compared with the README.

## Source issues

- none

## For the human reviewers

- **Licence.** `ThetaData`, `ThetaModel`, `MetrizedThetaModel`, `ThetaBase` and `ComplexPlace` of `Suggested.lean` restate, field for field under other names, `Theta`, `Model`, `Geo`, `Base` and `World` of openai/math, lean/OAI/NumberTheory/RankCircuits/EC (Theta.lean, Atlas.lean); the filing gives Apache-2.0, files without a copyright line.
- **Arrangement.** Nine of the fourteen sections correspond one to one, or two files to one section, to the library's files in their import order; the needs lines force that order and the filed text fixes the section list.
- **Not tested.** Seventeen of the 22 files of OAI26lib that the README cites were not read by this pass, so wording and locators were not compared with them.
- **Headline.** The filed headline of this part, the existence statement 4.14(d), is not in `Suggested.lean`: the roadmap gives it no route (status T3 as filed), and the module docstring says so.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3fd6214413b2954339ec29f660f4e2475d8073b9", "job": "RT-EllipticCurveEnvironments~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
