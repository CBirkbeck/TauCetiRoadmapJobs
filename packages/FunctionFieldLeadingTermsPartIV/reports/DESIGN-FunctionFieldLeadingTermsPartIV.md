# DESIGN-FunctionFieldLeadingTermsPartIV

Design of FunctionFieldLeadingTermsPartIV, the last part of FunctionFieldLeadingTerms. Files written:
`packages/FunctionFieldLeadingTermsPartIV/design/README.md`, `packages/FunctionFieldLeadingTermsPartIV/design/plan.json`,
`packages/FunctionFieldLeadingTermsPartIV/sources.toml` (locators and `cited_for` updated, no key added) and
this report. Summary from the worker's validator: 5 layers, 15 targets (sections), 47 tests, 2 gaps (2 for suppliers).

## What the design covers

- **Layer 1, the internal statement (1.1–1.2).** The twelve predicates of the formal library's
  internal statement on the tree's objects (values at the shift, continuations and the regulator of the
  real pairing `log p·h` recalled from DivisorClassesOnSurfacesOverFiniteFields §10.4; `Leading`,
  `FiniteCoh`, `LocalPolynomials`, `formula`, `Heights`, `Finiteness`, `Claim`, `Covers` (holds by
  AbelianDualityAndLifting §1.1 (a2)), the class of the internal statement) and the one-primary class.
- **Layer 2, Euler products and continuation (2.3–2.5).** Crude point counts; points over a window; the
  incomplete Euler product near `0` given the Frobenius-polynomial hypothesis (and with none, 2.3 (d));
  ghost components, the principal logarithm and positivity (2.4 (a)–(e)); germs, rotation, the
  continuation by `Polynomial.contract` and the leading term `a·(log p)^r` (2.5 (a)–(c)), with the
  general form over any countable index set with degrees divisible by one `e` (2.5 (d)).
- **Layer 3, the sign (3.6–3.9).** Point-count estimates on the torus; the degree-one correction from
  the Picard variety; the class of Weil's theorems and two main terms; compactification and the instance
  of the class of the sign; general forms over every finite field with no class but (R₀) (3.6 (c),
  3.7 (b), 3.8 (c), (d), 3.9 (c)).
- **Layer 4, the deductions (4.10–4.11).** The one-primary class from the six classes, steps (a)–(i)
  (ends restored, the transferred value equal to the formula), and from the transfer class alone (4.10 (j));
  the internal statement from 1.2 and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3.
- **Layer 5, comparison (5.12–5.15).** The clause comparisons (a)–(j) with the statement file; the
  headline cited (5.13); the assembly as provenance (5.14); and 5.15, the one-primary class with no
  hypothesis from DivisorClassesOnSurfacesOverFiniteFields §10.7 (c) (Kato–Trihan) read back through 5.12.

## Inputs and the state of the suppliers

- `filed.md` has an uncommitted worker refresh adding the "Known:" paragraph to §1 (Claim(A) as the form of
  BSD(A) of DivisorClassesOnSurfacesOverFiniteFields §4.5); carried at the end of 1.1.
- On main: DeligneWeightsAndPurity, WeilConjectures, EtaleCohomologyFoundations, SchemeAndStackFoundations,
  SieveMethodsAndPrimePatterns, JacobianChallenge, HeightsRationalPointsAndObstructions,
  InverseGaloisAndArithmeticFundamentalGroups, GL2AutomorphicRepresentationsAndTransfer (each cited
  section read on main at eb05099).
- Open roadmap PRs earlier in the merge order, read at their heads: DivisorClassesOnSurfacesOverFiniteFields
  (#8015 at a9f7fc6), its Part II (#8589 at b7db0ce), its Part III (#8864 at f01f9a3),
  ResolutionInPositiveCharacteristic (#7690 at 02752b8).
- Accepted board designs in ORDER.txt (lines 552–555), read on board main: AbelianDualityAndLifting,
  NeronModelsAndHeights, NeronModelsAndHeightsPartII.
- Board designs not in ORDER.txt: FunctionFieldLeadingTerms (design under repair; read at
  its design branch on the board fork at bfb00cee6, ids 1.1–1.5 as cited) and TransferToTheTorus
  (triage only; ids 1.1–1.6 = filed `§1(a)–(f)` fixed by its triage). The FunctionFieldLeadingTerms
  design itself cites TransferToTheTorus §§1.1–1.3 the same way (its FIX-DESIGN~2 F01, not actionable).
- The triage (`target.md`) was verified; where it differed from the filed text the filed text is followed
  (Doubts below: the home of Addition 1, the filed Addition 2).

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (a)–(l), Known, Check | 1.1 (a)–(l), closing paragraph, first Check | reworded; (a), (b) cited: DivisorClassesOnSurfacesOverFiniteFields §10.4 (identical clauses); (f) stated as filed, with its equality to the §10.4 regulator of `log p·h` as an API bullet; (k) stated, and cited: AbelianDualityAndLifting §1.1 (a2) for its proof |
| §2 | 1.2 | reworded; manuscript "l." locators carried as printed pages (Theorem 1.2 and §1, p. 2; §13.2, p. 63; §13.4, p. 70; §13.5, pp. 73–74) |
| §3 (a)–(c) | 2.3 (a)–(c) | reworded; filed Needs carried (DeligneWeightsAndPurity §1.5, SieveMethodsAndPrimePatterns §5.4, NeronModelsAndHeightsPartII §1.1, TransferToTheTorus §1.3, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 for windows) |
| §4 (a)–(e) | 2.4 (a)–(e) | same (the clause (c) adds that it holds over every topological field) |
| §5 Germ, (a)–(c) | 2.5 Germ, (a)–(c) | same (the clause (a) adds the identity over every domain) |
| §6 (a), (b) | 3.6 (a), (b) | same |
| §7 | 3.7 (a) | same |
| §8 (a), (b), Addition 1 | 3.8 (a), (b); Addition 1 planned at the end of DeligneWeightsAndPurity Layer DWP.4 | same; Addition 1 at its filed home (Doubts, item 1) |
| §9 (a), (b) | 3.9 (a), (b) | reworded: "the statement (R₀) of ResolutionInPositiveCharacteristic §3, its consequence §4(g)" is §8.1 and §9.4 (c) at #7690 (renumbered there) |
| §10 (a)–(i) | 4.10 (a)–(i) | same; the six classes named by their homes (NeronModelsAndHeightsPartII §§2.2 (c), 1.1 (c), 3.4 (b); NeronModelsAndHeights §2.2 (b); TransferToTheTorus §1.5; AbelianDualityAndLifting §2.4) |
| §11 | 4.11 | reworded: "the class of one finite primary part (DIV-III §3)" is DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3 (the minimal finiteness statement, at every prime) |
| §12 (a)–(j), Addition 2 | 5.12 (a)–(j); Addition 2 planned at the end of SchemeAndStackFoundations Layer 2 | reworded: "DIV §3" is DivisorClassesOnSurfacesOverFiniteFields §10.4, "DIV §2(a)" §§10.1–10.2, "(1)–(9) of DIV §12" §10.7, "DIV §13" §10.8 (the filed numbering is that of the roadmap's entry, as the filed Known line says); status T2 with outlines (c), (d), (h), (i) as filed; Addition 2 carried as filed (Doubts, item 2) |
| §13 | 5.13 | cited: DivisorClassesOnSurfacesOverFiniteFields §10.8 |
| §14 | 5.14 | reworded: the closed terms grouped by the roadmap that states each class; file line numbers kept for this report (Locators) |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- General forms: 2.3 (d) (no hypothesis), 2.5 (d) (any countable index set, degrees divisible by `e`), 3.6 (c)
  (any base with finitely many `k`-points, no hypothesis), 3.7 (b) (no class), 3.8 (c) (every finite field,
  no class), 3.8 (d) (the class of Weil's theorems holds in the tree's cohomology), 3.9 (c) (the sign from
  (R₀) alone), 4.10 (j) (the one-primary class from the transfer class alone), 5.15 (a) (the one-primary
  class with no hypothesis, from Kato–Trihan) and 5.15 (b) (the internal statement from the minimal
  finiteness statement alone; with DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.2 (c), from Strong(p)).
- API bullets: uniqueness and products for `Leading` (1.1 (c)); the two comparisons of the regulator (1.1 (f)).
- The `ℓ`-adic cohomology convention (tower form) with its identification with EtaleCohomologyFoundations
  §F.4.5 through §§F.3 and F.4.2; the Frobenius and normalisation witnesses of the Conventions.
- Checks (47 in the plan), among them the constant elliptic curve over `𝕋_p` and over `ℙ¹` followed
  through 1.1, 2.3, 3.6, 3.9, 4.10 and 5.15 (`1/p` on the torus, `p/N₀²` after the ends, equal to the
  formula), and negative controls for boundedness (2.4), `G(1) > 0` (2.4 (e)), contraction (2.5), the
  trace normalisation (3.6), `log p` against `log q` (1.1, 2.5) and `c_v` (5.15).
- The comparison with MilneADT III, Corollary 9.7 in 1.2 (a statement about the literature, read at p. 298).

## Doubts about the filed text

1. **Home of Addition 1.** The triage moved Addition 1 to WeilConjectures Layer WC.3, arguing a cycle
   (DeligneWeightsAndPurity would cite WeilConjectures §§1.4, 2.1). The filed route uses no WeilConjectures
   section: EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2, F.10.2b, InverseGaloisAndArithmeticFundamentalGroups
   §IG.0.T3 and DeligneWeightsAndPurity §4.3, all of which DeligneWeightsAndPurity Layer DWP.4 already uses
   (its Dependencies: ECF §§F.0–F.6, F.10.1–F.10.5, IGAFG §§IG.0.T1–IG.0.T4). DeligneWeightsAndPurity does
   not cite WeilConjectures (two mentions, both of a Lean file). So the filed home has no cycle and is kept.
   The next free id at the end of that layer is §4.8 on main and at the three open heads that revise
   DeligneWeightsAndPurity (#6810, #7284, #9167); the README cites the layer by title.
2. **Addition 2 is used by no statement made on the tree's objects.** Tau Ceti's
   `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` is defined as Mathlib's `Sheaf.H` of the
   underlying abelian sheaf (TauCeti/AlgebraicGeometry/Cohomology/Basic.lean), and
   DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 states `Ш` on Mathlib's site, so 5.12 (c) and (h)
   go through for the tree's objects without it; it serves the formal library's passage from its Godement
   cohomology. Carried as filed, as the step of (c) and (h) through which the library's objects reach `Sheaf.H`.
3. **Status of 5.12.** Filed T2 with outlines (c), (d), (h), (i). In the tree each of these is carried by a
   stated section (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (e); NeronModelsAndHeightsPartII
   §§3.4–3.5; AbelianDualityAndLifting §1.1 (g) with Tau Ceti's cohomology; DivisorClassesOnSurfacesOverFiniteFields
   §10.2). The status stays as filed.
4. **Plain slips corrected.** Stale ids of the filed text (ResolutionInPositiveCharacteristic §3, §4(g);
   DIV-III §§1(a)–(c), 2(d), 2(e), 3; DIV-II §8(b); NH I/II and ADL letter numbering) follow the ids their
   homes have now (table above). Manuscript locators "l.n" are the filer's own text lines; printed pages
   are cited, and §13.5 begins on p. 73 with the positivity of `N(1/q)` on p. 74.
5. **Universe.** "For every field `k` (in `Type`)" in `Covers` is read as the universe of the schemes, the
   formal library's universe `0` being its case (Conventions).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (a) shift | `s = 1`, `s = 0`, `q = 4`; zero denominator | `q^0 = 1`; `q^1 = 4`; `den(q^(1−s)) = 0` gives `L = 0` | holds | — |
| 1.1 (b) continuation | `A = 0`, `P_v = 1`: `(1,1)`, `(0,1)` | product `1 = L`; `(0,1)` gives `L = 0`, excluded | holds | — |
| 1.1 (c) Leading | `L = s − 1`; `r′ > r` | `r = 0`: limit `0`, excluded; `r = 1`: limit `1`; `L/(s−1)^(r′)` unbounded | holds; unique | API added |
| 1.1 (d) FiniteCoh | `O`, `O(−2)` on `ℙ¹`; `i = 2` | `h⁰,h¹ = 1,0`; `0,1`; `H² = 0` | holds | — |
| 1.1 (e) local polynomials | `A = 0`; split multiplicative place | `P_v = 1`; `P = 1 − t/q_v`, `P(1) = (q_v−1)/q_v` | holds | — |
| 1.1 (f) regulator | rank 0; `M = ℤ ⊕ ℤ/2`, `h = 2ac`; `deg B = 2` | `r = 1`; bases `(1,0)`, `(1,1)` both `2 log p`; `log q` gives `4 log p` | holds; `log p` fixed | Check |
| 1.1 (g) formula | `A = 0`; constant `E` over `ℙ¹`; infinite `Ш` | `1`; `1·1/N₀²·p·1 = p/N₀²`; `Nat.card = 0` gives `0`, which `Leading` excludes | holds | — |
| 1.1 (h)–(j) | `A = 0`; constant `E`, `p = 2`, `a = 1` | `h = 0`, `r = 1`, ten fields; `formula = 1/2 = L(1)` | holds | Checks |
| 1.1 (k) Covers | elliptic curve; `𝔾_m`; constant `ℤ/2` | proper geometrically integral; `𝔾_m` not proper; `ℤ/2` not geometrically integral (two points) | holds | — |
| 1.2 class | `A = 0`; `ℓ = p`; junk `ℓ = 1` | `Ш = 0`; allowed; `M[1^∞] = 0` would make the class unconditional, excluded by "prime" | prime needed | kept |
| 2.3 (a) | `𝔸¹`; `Spec 𝔽_4/𝔽_2`; `𝔸¹ ⊔ 𝔸¹` with `U` one copy | `p^n ≤ 1·p^n`; `2` or `0 ≤ 2`; `#Y − #U = q`, not `≤ C·q^0` | holds; irreducibility needed | — |
| 2.3 (b) | `T² + T + 1` over `𝔽_2`; generic point | `2` points over `𝔽_4`, `0` over `𝔽_2`, `𝔽_8`; `K` infinite, no map to `k` | holds | — |
| 2.3 (c) | `A = U`; `E × 𝕋_p`; radius | product `1`; `Z(𝕋_p, z/α)Z(𝕋_p, z/β) = (1 − (a/p)z + z²/p)/(1 − az + pz²) = L`; `p·abs(z) < 1` from `C p^n` points, `abs(tr) ≤ 2d` | holds near `0` | Check rewritten (roots `ρ`) |
| 2.4 (a) | `(1, 1−X)`, `(1+X, 1)`, `(1, 1−2X)` | `gh = 1`: `−log(1−z)`; `(−1)^(n−1)`: `log(1+z)`; `2^n`: radius `1/2`, `den·exp = 1` | holds | — |
| 2.4 (b), (d) | `(1−2X, 1)`; `(1+X, 1)`; `(1−X, 1)` | `F(0.9) = −0.8`, lead `(0,−1)`, ghosts unbounded; `≥ 0`, lead `(0,2)`; lead `(1,1)` | holds; boundedness needed | Checks |
| 2.4 (c) | `((1−X)², 1−2X)` | `F/(1−z)² = 1/(1−2z) → −1`, lead `(2, −1)` | holds | — |
| 2.4 (e) | `F = (1−2X,1)`, `G = F⁻¹` | ghost sum `0`, `G(1) = −1`, `a = −1` | `G(1) > 0` needed | Check |
| 2.5 (a) | `d = 2`, `Q = 1+X+X²`; `d = 3`, `Q = X³`; `d = 1` | `2(1+z²)`; `3z³ = 3·(X)(z³)`; `contract_1 = id` | holds | — |
| 2.5 (b) | `deg B = 1`; `deg B = 2`, `F = (1, 1−X²)` | identity contraction; `(1, 1−X)` gives `F`; uncontracted `1/(1−z⁴)` | holds; contraction needed | Check |
| 2.5 (c) | `(1−X, 1)`, `deg B = 1`; `(1−X², 1)`, `deg B = 2`; `r = 0` | `log p`; `log 4 = 2 log 2 = 2·(log 2)^1`; `L′(1) = F(1)` | holds | Check |
| 2.5 (d) | `V` empty | product `1`, `(1,1)` continues | holds | — |
| 3.6 (a) | `E/𝔽_q`; `d = 0`; `{1/2, 1/2}`; trace `a` | `1/q ≤ 9/q`; `0`; `1/4 ≤ 9/4`; `#E/q − (1 − a)` unbounded | holds; `a/q` needed | Checks |
| 3.6 (b), (c) | `E × 𝕋_p`; `d = 0` | `(p^n − 1)/p^n ≤ 1`; error `0` | holds | — |
| 3.7 (a) | `X = E`; point; `ℙ¹`; geometric Frobenius | `L(1) = N₀`, `gh_n = −(α^n+β^n) = −p^n(α^(−n)+β^(−n))`; `L = 1`; `−p^n(α^n+β^n)` of size `p^(3n/2)` | holds | Check corrected (a false claim about the geometric variant removed) |
| 3.8 (a) arith | `ℙ¹`; `E` | `1 + 1/q = (q+1)/q`, `abs(1/q)² = q^(−2)`; `1 − (1/α + 1/β) + 1/p = N₀/p`, `abs(1/α)² = 1/p` | holds | — |
| 3.8 (b), (c) | `ℙ¹×ℙ¹`; a curve; `E × ℙ¹`; `ℙ¹×ℙ¹` over `𝔽_4` | `2 + 1/q ≤ 3`; `1 = dim H²`; `2 + (1 − a_n)/q ≤ 4 ≤ 2+2+1 = 5`; `2 + 4^(−n) ≤ 3` | holds | Checks |
| 3.8 (d) semi | point; `ℙ¹_Ω`, `σ` inverse `p^n`-power | `1 = 1`; `#ℙ¹(𝔽_(p^n)) = p^n + 1 = 1 + p^n` | holds | — |
| 3.9 (a) | `𝔸¹ ⊂ ℙ¹`, `𝔾_m ⊂ ℙ¹` (`d = 0`) | `abs(q − q) = 0`; `abs(q − 1 − q) = 1` | holds | — |
| 3.9 (b) | `E × 𝕋_p`; `A = 𝕋_p` | `gh_n L + gh_n F = −a_n/p^n`, `abs(·) ≤ 2`, lead `1/p`; lead `(0,1)` | holds | Checks |
| 4.10 (c) | `h = 2` on generators, torsion in basis | `d = 2`, `r = 2 log p`; unchanged | holds | — |
| 4.10 (e), (f) | `E × 𝕋_p`; `A = 0` | `u = (N₀/p)²`, `volume = N₀²/p`, `lead(f,1) = 1/p`, `a/u = p/N₀² = formula`; `u = 1`, `1 = 1` | holds | Checks |
| 4.11 | `A = 0` | any `ℓ ≠ p` | holds | — |
| 5.12 | `A = 0`; `O(1)` on `ℙ¹/𝔽_4`; `1 − p^(1−s)` | order `0`, formula `1`; absolute degree `2`, degree `log 4`; `Leading(·,1,log p)`, meromorphic order `1` | holds | Checks |
| 5.12 (f) meromorphy | `D′ ≠ 0` | finitely many roots, `q^(1−s)` meets nonroots, so `D′(q^(1−s)) ≢ 0` | holds | — |
| 5.15 | constant `E` over `ℙ¹`; nonsplit `I₅` | `Ш = 0`, `Leading(L, 0, p/N₀²)`; `c_v = 1`, not `3` | holds | Checks |

## Notions moved down from later roadmaps

None. No statement here belongs to a roadmap later in the order; DivisorClassesOnSurfacesOverFiniteFields
§§10.7 (a) and 10.8 are earlier and are cited (5.12, 5.13, 5.15), not restated.

## Proposed Part IIs

- *The sign for abelian schemes of small relative dimension without (R₀).* For relative dimension `d ≤ 2`
  the total space has dimension at most three, and AdicCoefficientsAndComparisonsPartII §§0.11–0.12 state
  resolution of surfaces and threefolds; whether they give the dense open immersion into a smooth projective
  variety that 3.9 (a) uses (a regular projective modification that is an isomorphism over the smooth locus)
  was not settled here, so no statement is made. A resolution-free route in general (the weight-one part of
  `H¹` of a smooth variety as the Tate module of its Albanese) is not planned.

## Gaps (planned additions)

- `gap:arith-normalised-weil` — supplier DeligneWeightsAndPurity, Layer DWP.4 (Addition 1, filed home):
  the alternating trace and weights of pullback by the arithmetic Frobenius over an algebraically closed
  extension. Needed by 3.8 (c), (d).
- `gap:godement-sheafh-naturality` — supplier SchemeAndStackFoundations, Layer 2 (Addition 2, filed home):
  naturality of the Godement comparison with `Sheaf.H` in the sheaf, with connecting maps and with pullback,
  on the Zariski and small étale sites. Needed by 5.12.

Both are listed under Exact supplier contracts as sections the package adds; the unit texts are in the
plan's `gaps[].detail`.

## Ownership against open work

Searched by object on main and at the open heads (`roadmaps grep`): `Polynomial.contract` (only
RouthHurwitzAndStablePolynomials, unrelated), ghost components and bounded ghosts (CompletedCohomologyPartII
uses the ghost lemma of triangulated categories, unrelated), the degree-one correction (AInfCohomology,
SelmerIwasawaCohomology: derivation corrections, unrelated), "one primary part" (only the
DivisorClassesOnSurfacesOverFiniteFields family), incomplete Euler products (AnalyticNumberTheoryPartI,
number fields). The statement-file notions, joints and headline are DivisorClassesOnSurfacesOverFiniteFields's
(§§10.1–10.8) and are cited; continuations and the real regulator are recalled from its §10.4; coverage is
AbelianDualityAndLifting §1.1 (a2). The board packages of the family were read for the objects they own
(Scope and ownership). No declaration of a future `Suggested.lean` is named here.

## Sources

- Read: OAI26lib (61 files at 25d68c0; 50 from the cache, 11 fetched for this design into scratch
  manifests: KummerCohomology/AdicCoord.lean and StatementComparison/{Projective, TateShafarevich, Height,
  Degrees, LSeries, Neron, Volume, LineBundles, Adic, AdicOne}.lean, same key), OAI26TCD, MilneADT.
- Not read: KT03, settled `uncertified` (paywalled), cited by its locator as DivisorClassesOnSurfacesOverFiniteFields
  §5.3 cites it. `needs-references.toml` is not written.
- Classical citations: the theorem of Kato and Trihan to KT03 (with DivisorClassesOnSurfacesOverFiniteFields
  §5.3); Milne's equivalence for Jacobians of fibred surfaces to MilneADT; Weil's theorems through
  DeligneWeightsAndPurity §4.3 (which cites Weil I/II); the analytic facts to Mathlib.

## Locators checked

File line numbers below are the files' own (cached extraction line minus 4).

- FunctionFieldBSD/BirchSwinnertonDyer.lean: atShift 22, lValue 28, Continuation 32, Leading 41, FiniteCoh 45,
  LocalPolynomials 53, rank 58, Regulator 64, formula 69, Heights 75, Finiteness 82, Claim 88–105, Covers
  108, TheoremA 118–122 (all as filed).
- LFunctions: KatoTrihan.lean 13–16; Count.lean ring 44, affine 79, bound 97, open_bound 125; Closed.lean
  closedEquiv 42; Euler.lean exponential 32, FFPoly.Available 55, roots 57, incomplete 214; Analytic.lean 41,
  63, 85, 95, 113, 126, 135, 142, 147; Continue.lean Germ 30, rotation 38, descend 69, shift 99,
  Germ.continuation 133, unique 149, Germ.leading 169; Sign.lean 37, 59, 89, line_geom 120, instance 131;
  Correction.lean 29, 61, 72, 102; Arith.lean 20; MainTerms.lean 28, 46, 61, 117; NonProper.lean 21, 38
  (resolution at 49); Special.lean GmSign 21; KT.lean 21–45; BirchSwinnertonDyer.lean 38, 45, 51, 69, 83,
  87, 126, 134, 141, 161, 178, 199, 209, 229, 234–239 (all as filed).
- KummerCohomology: Weil.lean semiFixed 25, ArithResults 28, Weil 39–63; AdicCoord.lean expQ 35,
  semilinear_expQ 95; PicTate.lean toPicQ 27, toPicQ_pull 46, toPicQ_bijective 65.
- StatementComparison/BirchSwinnertonDyer.lean formula_eq 31, result 52–80, for_curve 82–89, birch 91–96;
  ArithmeticGeometry/FunctionField/BirchSwinnertonDyerTheorem.lean 13–17; Assembly/BirchSwinnertonDyer.lean
  GmSign.functionBSD 408–415, KatoTrihan.functionBSD 471–479, TheoremA.functionBSD 512–516, range 67–527.
- OAI26TCD (printed page = page marker): Theorem 1.2 and the citation of [39] p. 2 (OAI26TCD line 50, 78);
  §13.2 p. 63 (lines 3134–3154, `R` positive at 3154); §13.4 p. 70 (line 3467, avoiding the formula); §13.5
  from p. 73 (line 3652), positivity of `N(1/q)` p. 74 (line 3667).
- MilneADT: III, Corollary 9.7 p. 298 (MilneADT line 10675), hypotheses p. 297 (line 10659); printed page =
  marker − 8.
- Mathlib at 9a422c5: `Complex.hasSum_taylorSeries_neg_log` (Analysis/SpecialFunctions/Complex/LogBounds.lean:280),
  `Complex.hasSum_taylorSeries_on_ball` (Analysis/Complex/TaylorSeries.lean:48), `HasSum.cexp`
  (Analysis/SpecialFunctions/Exp.lean:541), `Polynomial.contract` (Algebra/Polynomial/Expand.lean:186),
  `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq` (Analysis/Analytic/Uniqueness.lean:224),
  `AnalyticAt.eventually_eq_zero_or_eventually_ne_zero` (Analysis/Analytic/IsolatedZeros.lean:112),
  `exists_finite_inj_algHom_of_fg` (RingTheory/NoetherNormalization.lean:295),
  `linearIndependent_algHom_toLinearMap` (LinearAlgebra/LinearIndependent/Lemmas.lean:481),
  `AlgebraicGeometry.Scheme.SpecToEquivOfField` (AlgebraicGeometry/ResidueField.lean:407),
  `FiniteField.nonempty_algHom_iff_finrank_dvd` and `FiniteField.natCard_algHom_of_finrank_dvd`
  (FieldTheory/Finite/GaloisField.lean:310, 298), `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`
  (AlgebraicGeometry/Group/Abelian.lean:131), `meromorphicOrderAt` (Analysis/Meromorphic/Order.lean).
- Tau Ceti at f98bd9c: `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (AlgebraicGeometry/Cohomology/Basic.lean:73,
  `Sheaf.H` of the underlying abelian sheaf), `TauCeti.AlgebraicGeometry.AbelianVariety` (AbelianVariety/Basic.lean:78)
  with `ofGeometricallyIntegral` (:227), `TauCeti.TateModule` (Algebra/Module/Torsion/TateModule.lean:137),
  `TauCeti.Topology.rightDerivedΓIsoGodement` (Topology/Sheaves/Cohomology/Godement/Basic.lean:48),
  `TauCeti.Topology.moduleCohomologyForgetComparison` (Topology/Sheaves/Cohomology/Forget.lean:176).

## Dependency check

```
candidate: FunctionFieldLeadingTermsPartIV is not in the merge order yet; checked as if placed after NeronModelsAndHeightsPartII (the intake inserts it when its design is accepted)
depcheck: 178 roadmaps, 1071 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. FunctionFieldLeadingTerms and TransferToTheTorus are not in ORDER.txt, so the
check does not see them; the intake must place this part after both (it is the last part of the family).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 54 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 54 findings are `UNRESOLVED: … no roadmap has that name` for the five board-only suppliers:
NeronModelsAndHeightsPartII 22, TransferToTheTorus 11, NeronModelsAndHeights 8, AbelianDualityAndLifting 7,
FunctionFieldLeadingTerms 6. No CYCLE, HELD, NO-NEEDS or UNSECTIONED. The citations are kept on the Needs
lines, signed, as earlier family designs were asked to (hiding them drops the edges).

Proof that the README is sound once the suppliers exist: a scratch clone of content main with the design
READMEs of NeronModelsAndHeights, NeronModelsAndHeightsPartII and AbelianDualityAndLifting (board main), of
FunctionFieldLeadingTerms (bfb00cee6) and the four open-PR heads written in, `check_sections.py --roadmap
FunctionFieldLeadingTermsPartIV`: 0 CYCLE, 11 UNRESOLVED (all TransferToTheTorus, which has no design), 0 HELD,
0 NO-NEEDS, 0 UNSECTIONED. Negative control (`NeronModelsAndHeightsPartII §1.97` on the 4.10 Needs line): 12,
the new line "not in the README". The clone was deleted. The run preceded two Needs additions of on-main and
open-PR sections (DeligneWeightsAndPurity §1.5, SieveMethodsAndPrimePatterns §5.4,
DivisorClassesOnSurfacesOverFiniteFields §§4.2, 4.5, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.2,
DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8), which the final gate run resolves (no new finding).

For a maintainer: this design cannot reach zero section findings until TransferToTheTorus has a design and
the five board-only suppliers are roadmap pull requests; that is sequencing, not a defect of the text.

## Other checks

- `design.validate_plan`: `[]`; summary as at the top.
- `depgraph.sign_problems` (known names: content main, ORDER.txt, FunctionFieldLeadingTerms, TransferToTheTorus): `[]`.
- `gates.scan_*` on the README: only `scan_no_imports` (a Lean-file scan, not applicable).
- `board.file_problems` on the four deliverables: `0` each; `gates.manifest_text_problems`: `[]`;
  `sources check` on the manifest: 0 problems.
- `roadmaps resolve`: only the five board-only suppliers listed; no Lean name found nowhere (names outside
  TauCetiRoadmap checked by hand at the pins, Locators above).
- Overlaps: no open PR drops an id this README cites. Every cited section of DeligneWeightsAndPurity (#6810,
  #7284, #9167), WeilConjectures (#4629, #6810), EtaleCohomologyFoundations (#3027, #6810, #8113, #8224),
  SchemeAndStackFoundations (18 open heads), SieveMethodsAndPrimePatterns (#6810, #8422), JacobianChallenge
  (#6810, #8015), HeightsRationalPointsAndObstructions (#3027, #6810, #7685, #8224),
  InverseGaloisAndArithmeticFundamentalGroups (#6810) and GL2AutomorphicRepresentationsAndTransfer (#6810,
  #7284) is present at those heads; `roadmaps overlaps` on DivisorClassesOnSurfacesOverFiniteFields, its Parts
  II, III and ResolutionInPositiveCharacteristic lists no dropped id. SchemeAndStackFoundations §2.26 is claimed
  by several open PRs, so Addition 2 is cited by layer and title, not by id.
- Body citations not on a Needs line, on purpose: comparisons (1.1: DivisorClassesOnSurfacesOverFiniteFields
  §4.5; 1.2: its §5.3; 2.3: DeligneWeightsAndPurity §1.4; 5.12 (d): HeightsRationalPointsAndObstructions §0.31)
  and provenance (5.13, 5.14).
