<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26758#issuecomment-7487499546 -->
Red team round 1 pass b (claude) of 260211e

Verdict: accepted

**Source independence:** 16 passages compared with 11 sources (the routes of 1.4, 2.1, 2.3, 3.1, 4.4, 5.2, the definitions of 7.2, 9.1, 9.5, 9.6, 10.1, 11.1, 11.2 and four docstrings), none shared beyond formulas and standard names; largest share druel2021, 15 of 126 locators; contents compared with druel2021 (its §§2–8) and mcquillan2008 (its I–V): independent, only 8.3, 8.4, 9.1 and 11.3 meet Druel's §§3.1, 3.2, 3.4, 4.1, and not in a run.

**Research link:** Layers 7–11 state the definitions and first lemmas of the foliated minimal model programme (McQuillan 2008; Cascini–Spicer 2021, 2025; Druel 2021); Layers 1–3 are Seidenberg 1966 and Brown–Kuan 1972; Layers 4–5 the formal part of Martinet 1981; Layer 10 Saito 1980. Rests on the README's citations and the texts read.

No finding (P1 or P2). Four small corrections and three format notes, none blocking. Every Lean
statement was instantiated on degenerate cases and found true as typed; every worked example and
Check was recomputed; every supplier citation and pinned declaration was resolved; the locators of
the fourteen sources whose text is available were opened.

## C01 — The comparison of 11.2 with pairs holds for two of the four classes only

In 11.2 (the "Prove" sentence, line 1300) the README says that for `F = T_X` "the conditions are
those of §9.10a on exceptional divisors". An implementer looking for the terminal and canonical
conditions in the cited section finds nothing to compare with:
MultiplierIdealsOfPairsAndPointSeparation §9.10a defines only *klt* (`a > −1`) and *lc* (`a ≥ −1`),
and quantifies them over all prime divisors of all normal birational models, exceptional or not.
With `ε(E) = 1` the log terminal and log canonical inequalities of 11.2 are indeed `a > −1` and
`a ≥ −1`, so the smallest change is: "the log terminal and log canonical conditions are the klt and
lc inequalities of §9.10a, there imposed on every prime divisor, here on the exceptional ones; the
terminal and canonical conditions have no counterpart in that section".

## C02 — Saito's criterion is stated in characteristic zero although its route uses only that the components are generically smooth

The Summary says characteristic zero is a hypothesis exactly of the statements that use it. The
route of the criterion in 10.2 (lines 1174–1179) uses three things: factoriality of the regular
local ring, Cramer's rule, and the last item of 10.1, whose stated hypothesis is that every
component is generically smooth over `k` (which the fourth item of 10.1 says holds whenever `k` is
perfect). The README's own example agrees: in characteristic `2` the module along the cusp is free
on `h∂_x`, `∂_y` (Layer 10, Examples), with determinant `h`, as the criterion predicts outside its
stated hypothesis; and the only counterexample given (`h = x^p − s` over `𝔽_p(s)`, third Check of
10.1: `Der` is free on `d/dx`, determinant `1`) has an imperfect ground field. So the criterion, and
`free_logDerivations_iff`, would be at the generality of their own proof with "`k` perfect"
(`[PerfectField k]`) in place of `[CharZero k]`; if characteristic zero is kept, the sentence of the
Summary needs "or a weaker hypothesis suffices" for this item. I did not check whether the duality
item of 10.2 also survives over a perfect field. Two further hypotheses are unused by the routes as
written, of the same kind: in 9.3 the proof (a Lie derivative on `Ω_{A/k}` and a Laplace expansion)
never uses that `k` is a field; in 3.1 and 3.2 the argument uses `x ∈ m` and `m`-adic completeness
and separatedness, which `IsAdicComplete` already gives, and not that `O` is Noetherian (it is
Brown–Kuan's standing convention).

## C03 — The scope section gives the singularity theory to a roadmap that does not exist

"Scope and ownership" says the theory resting on Layers 4, 9 and 11 "belongs to *AlgebraicFoliations,
Part II*, which starts where this roadmap stops" (line 1395), and "Downstream consumers" lists that
second part as a consumer (line 1347). There is no such roadmap on main, among the open roadmap pull
requests, or among the board's packages, so a reader who looks for the owner of Seidenberg's
reduction theorem or of the criteria for foliations by curves finds none. The paragraph already
says what such a roadmap would need (formal intersection multiplicity of plane curve germs,
Noether's blow-up formula); the change is one of wording: "is outside this roadmap and is planned as
a second part", in both places.

## C04 — The common denominator in the route of 2.3 must clear mixed monomials

The route of 2.3 (lines 346–349) takes "a common denominator `d'` of their powers and of the powers
of `α`" for `δ_1(α), …, δ_{i−1}(α)`. Read literally, `d'` clears each family of powers separately,
but the expansion of `(τ_δ(α) − α − δ_1(α)t − ⋯)^p` contains the mixed monomials
`α^b δ_1(α)^{c_1} ⋯ δ_{i−1}(α)^{c_{i−1}}`, for which a product of the `i` separate denominators is
needed (Seidenberg's own second step uses a fourth power of `d`; seidenberg1966 line 257). Since the
almost integral elements form a ring such a `d'` exists, and the stated lowest coefficient
`d'²(δ_i α)^p` is then correct. Say "a common denominator of all monomials in `α, δ_1(α), …,
δ_{i−1}(α)`".

## N01 — The same symbol `T(−log D)` has a second definition in an open roadmap

LogCalabiYauPairs §7.8 (open; characteristic zero, cycle pairs on surfaces) takes `T_Y(−log D)` to
be the dual of `Ω¹_Y(log D)`; 10.1 defines it as the stabiliser of `I_D`. The two agree there by the
duality item of 10.2. A clause in 10.2 or 10.3 saying that the dual description is the one that
roadmap uses would let it cite this one.

## N02 — The rescaled example of 3.1 distinguishes the two expansions only when `2 ≠ 0`

In the route of 3.1 (line 393) the coefficient of `x²` in the expansion of `y` is `−1` and
`τ_x(δ_2 y) = 1`; in characteristic `2` they coincide. Adding "char `k ≠ 2`" keeps the remark exact.

## N03 — "always in characteristic zero" and "always when `k` is perfect" for one hypothesis

Items four and five of 10.1 attach different parentheses to the same hypothesis (components
generically smooth over `k`). Both are true; using "always when `k` is perfect" in both would show
that the two items have the same range.

## The adversarial pass

`Suggested.lean` declarations (12). The elaborated type of each declaration was compared with its
README statement: every instance and hypothesis the statement needs is in the declaration's own
signature, none was lost from a section variable, and nothing needs changing.

| Declaration (section) | Instances tried | Values computed | Result |
|---|---|---|---|
| `IsHigherDerivationStable` (1.1; `CommRing A`) | Taylor on `𝔽_p[x]`, `I = (x^p)`; exponential of `d/dx` on `ℚ[x]`, `I = (x²)` | `coeff p (τ x^p) = 1 ∉ I`; `coeff 1 (τ x²) = 2x ∉ I` | separates stable from unstable; real body |
| `stable_associatedPrimes_and_primaryDecomposition` (1.4; Noetherian) | zero ring; `I = ⊤`; `I = (x², xy)` with `D = x∂_x + (x+y)∂_y`, char 0; `𝔽_p[x]`, `(x^p)`, Taylor | `⊤`: no associated prime, `t = ∅`; `D(x²) = 2x²`, `D(xy) = 2xy + x²`, primes `(x)`, `(x,y)` stable, `(x) ∩ (x,y)²` stable, `(x², y)` not (`D y = x + y`); `(x^p)` not stable so hypothesis fails | true; "exists a decomposition" is the right quantifier |
| `derivation_mem_completeIntegralClosure` (2.1; domain, `Algebra ℚ A`) | `A = K`; cusp `k[t², t³]`, `D = t d/dt`; char `p` curve `y^p = x^p + x^{p+1}` | `D(t) = t`; coefficient of `t^p` in `d·E(d)(Eα − α)^p` is `d²(Dα)^p`; char `p`: `D(y/x) = 1/x` not integral, excluded by `Algebra ℚ A` | true; hypothesis used |
| `higherDerivation_mem_completeIntegralClosure` (2.3; any characteristic) | same curve; `τ` with first component the bad `D` | no such `τ` preserves `A` (Check of 2.3) | true; consistent with 2.2 |
| `exists_powerSeries_equiv_of_higherDerivation` (3.1) | `k⟦x,y⟧`, exponential of `∂_y`; `τ(x) = x+t`, `τ(y) = y+t²`; Brown–Kuan Examples 2, 3 | `τ_y(a) = a(x,0)`, `O₁ = k⟦x⟧`; `O₁ = k⟦y + x²⟧`, `y = (y+x²) − x²`; `τ_x` idempotent with kernel `xO`; `xz = 0 ⇒ z = ±xⁿδ_n(z)` | true; Lean form implies the three README items |
| `exists_powerSeries_equiv_ker_derivation` (3.2; `Algebra ℚ O`) | `D = (1+x)∂_y`; char `q` Example 2 | `ker D = k⟦x⟧`; series for `D'(τ_x a)` telescopes to `0`; char `q`: coefficient of `y^q` gives `a_0^q a_q = 1` with `a_0 ∈ m` | true; `ℚ` used |
| `existsUnique_formalJordanDecomposition` (4.4; perfect `k`, residue field `k`) | `j = 0, 1`; `(x+y)∂_x + y∂_y`; `x∂_x + (2y + x²)∂_y` (also char 2); `x²∂_x` | `j = 0`: zero module; `D_S` Euler, `D_N = y∂_x`; `[x∂_x + 2y∂_y, x²∂_y] = (2·1 − 2)x²∂_y = 0`; `x²∂_x` nilpotent on each `k[x]/(xʲ)` | true; uniqueness from Jordan–Chevalley on each `O/mʲ` and separatedness |
| `coefficientJacobian` (4.2) | `D = y∂_x`; `x∂_x + (2y+x²)∂_y` | entry `(x,y) = 1`, transpose of the matrix of `D̄`; `diag(1,2)` | as README; transpose convention pinned by the Check |
| `exists_formalCoordinates_poincareDulac` (5.2) | `n = 0`; `μ = 0, N = D` as wrong model; `P = 0`; `λ = (1,2)`, `(1,−1)`, `(1,1)` in char 0 and `p` | `n = 0`: `D = 0`; wrong model excluded by nilpotency of the linear part of `N` unless `D̄` is nilpotent, where it is right; `P = 0` forces `μ_i = 0` and is excluded since `φ⁻¹Dφ` preserves `m`; resonances `x²∂_y`; `(xy)^m x∂_x`; `x^{p+1}∂_x` since `p + 1 = 1` | true; determines `(D_S, D_N)` |
| `fittingIdeal_kaehlerDifferential_stable` (9.3) | cusp in char 0, 2, 3; `k[x]/(x²)` char `≠ 2` and `= 2`; `𝔽_p[x]/(x^p)` | `Fitt_1 = (x², y)`, `(x²)`, `(y)`, stable in each; `Fitt_0 = (x)` with `D(x) = bx`; `Fitt_0 = 0` | true in every characteristic; index convention `(n − j)`-minors matches `TauCeti.fittingIdeal` |
| `logDerivations` (10.1) | `h = xy`; variant `∂h = 0` | `x∂_x(xy) = xy ∈ (h)`, `∂_x(xy) = y ∉ (h)` | real body; variant excluded |
| `free_logDerivations_iff` (10.2) | `h` a unit; `n = 0`; `h = 0` (excluded); cusp; `xy`; `x^p − s` over `𝔽_p(s)` | unit: all of `Der`, `det b = 1 ∼ h`; `n = 0`: empty determinant `1`; `h = 0` would give `det = 1 ≁ 0`, excluded by `hh`; `det(E, H) = −6h`; `det = xy`; imperfect field: `det = 1`, excluded by `CharZero` | true (see C02 on the hypothesis) |

README targets (42 sections read; values recomputed for every Check and example; the rows with
arithmetic beyond inspection):

| Statement | Computed | Result |
|---|---|---|
| 0.1 colon and saturation | `aD(y) = D(ya) − yD(a)`; `s²D(a) = sD(sa) − saD(s)` | true |
| 0.3 Check | `∂/∂x(y) = 3x²/(2y) = 3t/2` for `x = t², y = t³` | true |
| 1.1 inverse | `Σ_{i=0}^n δ_i δ⁻¹_{n−i} = 0` | true |
| 1.2 saturation for higher derivations | `sδ_n(a) = δ_n(sa) − Σ_{i≥1} δ_i(s)δ_{n−i}(a)`, induction on `n` | true |
| 1.3 primary ideals of `A⟦t⟧` | zero divisors of `(A/q)⟦t⟧` lie in the nilpotent `N⟦t⟧`; `2 + t` in `(ℤ/4)⟦t⟧` | true |
| 2.2 cusp, conductor | `(t², t³)A = t²k[t]`; char 2: `D(tⁿ) = n t^{n−3}` | true |
| 3 Examples, cone | `(∂_y + (2y/x)∂_z)(xz − y²) = 0` | true |
| 4.3 Checks | `D²(x²) = 4x² ≠ 2x²`; eigenvalues `0, 1, 2` | true |
| 4.4 Examples | `λ = (1,3)`: degree-two weights `2, 4, 6`; resonant in char 3 (`xy∂_x`, `y²∂_y`) and 5 (`y²∂_x`); `D(y + x²) = 3(y + x²)` | true |
| 6.1 Checks | `O²/O(x,y) ≅ (x,y)` by `(a,b) ↦ ay − bx` | true |
| 7.1 cusp | `t⁻¹A ∩ t⁻²A = t k[t]` | true |
| 7.5 sign of `K_F` | `∂_x = −u²∂_u`, `div θ = 2[∞]`, `sections of det F = O(div θ)` | true |
| 7.5 toric Check | dual generators `u = x^{n+1}y⁻¹`, `v = x⁻ⁿy`; `dx ∧ dy = uⁿv^{n+1} du ∧ dv` | true |
| 8.1 | `dω(∂_x, ∂_y) = 1` for `ω = x dy`; `ω ∧ dω = dz ∧ dx ∧ dy` | true; agrees with `lieDerivativeOneForm_evaluate` and Cartan |
| 9.1 third item | `Ω ⊗ κ(D)` spanned by `dπ, dy_i` | true |
| 9.3 route | `Σ_l` of column replacements `=` first-order term of `det((1+εC)R)_S`, Cauchy–Binet | true |
| 9.4 | `∂(y/x) = 0` for the radial field; `∂_x(y/x) = −t/x` | true |
| 9.5 (b), (c), (d) | ideal of `Sing F ⊇ ∂(O)·O`; residue derivation of a separable `κ(x)` is zero | true |
| 9.6 | Seidenberg-reduced ⇒ Mattei–Moussu-reduced, by cases `μ_j = 0`, `μ_j ≠ 0` | true |
| 10.1 | `xy·d(dx/y) = (x/y)dx ∧ dy`; `∂h ∈ (h) ⇔ ∂h_i ∈ (h_i)` | true |
| 10.2 | `E(h) = 6h`, `H(h) = 0`, `det = −6h` | true |
| 10 Examples, char 2 | `∂_y h = 0`, `∂_x h = x²`, log derivations `= O·h∂_x ⊕ O·∂_y` | true |
| 11.1 Checks | `∂_x ∧ ∂_y = x⁻¹∂_x ∧ ∂_t`; lifts `x∂_x`, `x∂_x − 2t∂_t`; `a = 1, −1, 0` | true |
| 11.3 | Druel's two clauses from `a(E′, F) = a(E′, G) + ord_{E′}(E)`; radial `Γ = E`, `a = −1` | true |

Dependency check of the README against the merge order:

    depcheck: 50 roadmaps, 255 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Verified sound

- Declarations read: 12 of 12 (3 definitions with real bodies, 9 theorems); single `import Mathlib`
  and one existing `TauCeti` module; no `set_option`, no `lemma`, no sorry'd data, no placeholder.
  No declaration follows by one tactic or restates a definition: no padding.
- Headline theorems: the nine stated are those the Summary and Layers 1–5, 9, 10 name; the four
  named as not statable (birational description, integrability criterion, conormal and twisted-form
  correspondences, discrepancies) lack the carriers the docstring says: neither pin has a de Rham
  differential on exterior powers of Kähler differentials, nor saturation of quasi-coherent
  submodules, nor foliations on schemes (searched by object in both pins).
- Targets read: 42 of 42, every line of the README; Checks recomputed: 86 of 86, and the twelve
  Examples paragraphs; none false, none vacuous.
- Locators verified in the text: about 70 in 14 sources (brownKuan1972 9, seidenberg1966 4,
  martinet1981 5, matteiMoussu1980 1, cano2004 4, canoRocheSpivakovsky2014 1, rebeloReis 1,
  cascSpicer2021 7, cascSpicer2025 5, druel2021 10, araujoDruel2013 6, mcquillan2008 6, saito1980 7,
  stacksDivisors 5); printed pages 402–403, 412–413 (Brown–Kuan), 270 (Saito), 498
  (Mattei–Moussu), 910, 911, 918 (Cano) read from the running heads.
- Sibling citations checked: 15 roadmaps, 24 sections, all present with the cited content:
  JetSchemesAndArcSpaces §0.2, FormalLagrangeInversion §§3.1–3.2 and LogCalabiYauPairs §1.2 at
  their open heads; NashBlowups §§4.2–4.4, DiophantineApproximationAndTranscendence §§5.4, 5.6,
  FormalLaurentPuiseux §§1.4, 1.6, SchemeAndStackFoundations §§0.6, 0.30, 3.4, 4.17,
  PurityForFlatCohomology §7.4, DynamicalDegreesOfRationalMaps §1.1,
  AlgebraicModuliForArithmeticGeometry §9.10, CrystallineCohomology §CR.5.1,
  AlgebraicModuliForArithmeticGeometryPartII §0.7, MultiplierIdealsOfPairsAndPointSeparation §9.10a,
  K3Surfaces §0.2, PCurvature §§0.2–0.3 and VectorBundlesAndIsocrystals on main.
- Pinned declarations: every Mathlib and Tau Ceti name in the README and its supplier contracts
  was found at the pins with the cited meaning (`Submodule.associatedPrimes` is the radical-of-colon notion the contracts
  describe; `TauCeti.fittingIdeal` uses `(n − k)`-minors; `LieDerivation.exists_isNilpotent_isSemisimple`
  needs `IsAlgClosed`, as stated).
- Ownership by object: no roadmap on main, open pull request with files, or board package states
  Saito's criterion, the Poincaré–Dulac form, the formal Jordan decomposition of a derivation,
  Seidenberg's theorem on integral closure, stable primary decompositions, the splitting theorem,
  stability of Fitting ideals, or foliations on schemes; NashBlowups §§4.2–4.3 does not state Fitting
  stability. No name of `Suggested.lean` is declared by another roadmap.
- The pull request changes only the package folder.

## Not verifiable

- seidenberg1967 (Theorems 1, 5), seidenberg1968, zariski1965 (Lemma 4), matsumura1986 (Theorem
  30.1), bogomolovMcQuillan2016: settled as uncertified, text not read.
- mcquillanPanazzolo2013: waived, text not read.
- `Suggested.lean` was not elaborated again in this pass (it runs no Lean); the comparison above used
  the elaborated types recorded for this head.
- Whether the duality of 10.2 holds over a perfect field of positive characteristic (C02).

## Questions for the author

- none

Source independence: 16 passages compared with 11 sources (the routes of 1.4, 2.1, 2.3, 3.1, 4.4,
5.2, the definitions of 7.2, 9.1, 9.5, 9.6, 10.1, 11.1, 11.2 and four docstrings), none shared
beyond formulas and standard names; largest share druel2021, 15 of 126 locators; contents compared
with druel2021 (its §§2–8) and mcquillan2008 (its I–V): independent, only 8.3, 8.4, 9.1 and 11.3
meet Druel's §§3.1, 3.2, 3.4, 4.1, and not in a run.

Research link: Layers 7–11 state the definitions and first lemmas of the foliated minimal model
programme (McQuillan 2008; Cascini–Spicer 2021, 2025; Druel 2021); Layers 1–3 are Seidenberg 1966
and Brown–Kuan 1972; Layers 4–5 the formal part of Martinet 1981; Layer 10 Saito 1980. Rests on the
README's citations and the texts read.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "260211e2d41ec4a79c5a21c096ad4d9e7e6465ab", "job": "RT-AlgebraicFoliations~1b", "model": "fable", "worker": "chris-x30"} -->
