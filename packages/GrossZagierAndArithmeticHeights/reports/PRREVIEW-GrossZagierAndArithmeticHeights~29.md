# Review of GrossZagierAndArithmeticHeights (pull request #7284 at 5d4d636)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 76 changed lines since `7bd4391`. All 38 changed lines replace whole-layer citations of AutomorphicLFunctionsAndLocalFactors by named sections; every cited section exists at this head, and each was read against the section of this roadmap that cites it. Four of the narrowed citations no longer reach the section that states the step the text names (the Mellin calculus of §6.2, the convergence half-plane of §6.27, the Eisenstein residue of §5.6, the GL₂ local constants of §3.1), so four prerequisites that the whole-layer citation used to cover are lost; these need changes. There are three small corrections and one format note, none blocking, and nothing is left for a human to decide.

## R01 (P2) — §6.2 cites the K-Bessel section of AnalyticNumberTheoryPartI for Mellin transforms, which that section does not state

The Needs line of §6.2 (line 1606) now reads "AnalyticNumberTheoryPartI §2.1a for Mellin transforms and their differentiation". An implementer who opens §2.1a finds no Mellin transform there, and the prerequisite graph gains an edge to a Bessel section that §6.2 does not use.

AnalyticNumberTheoryPartI §2.1a is "The K-Bessel kernel": the integral for `K_ν(x)`, its evenness and derivatives in `ν`, its differential equation, its decay and `K_(1/2)`. It defines no Mellin transform and has no statement on differentiating one. §6.2 concerns the polynomials `p_(k,r)`, the integral `q_n(t)` and a Mellin finite part; no Bessel function occurs in it. At the merge base the line cited AutomorphicLFunctionsAndLocalFactors AL.0, whose §AL.0.3.7 (domination for Schwartz parameter integrals) is the statement on Mellin parameter derivatives; this roadmap's own supplier table already gives the owner for §6.2 as Mathlib `mellin`.

Smallest change: replace the clause by Mathlib `mellin` and `mellin_hasDerivAt_of_isBigO_rpow` (`Mathlib/Analysis/MellinTransform.lean`), or by AutomorphicLFunctionsAndLocalFactors §AL.0.3.7 if the Schwartz-parameter form is what is meant.

## R02 (P2) — §6.27 imports its absolute-convergence estimate from sections that give only `Re(s) > k+1`, not the stated `Re(s) > k+1/2`

The outline of §6.27 (line 2150) says "Import the §§AL.3.3.8, AL.3.5.3 and AL.4.2.4 arithmetic-to-unitary coefficient comparison and absolute-convergence estimates", and its Needs line (2154) lists the same three sections. None of them states an estimate that reaches the half-plane the target claims, so the route as cited proves a weaker statement.

AL.3.3.8 is the Jacquet–Shalika bound `q^(−1/2) < |α_i| < q^(1/2)`; AL.3.5.3 is the unfolding for `Re(s) ≫ 0`; AL.4.2.4 is the shift of centre. From AL.3.3.8 alone the unitary coefficients satisfy `|λ(n)| ≤ d(n)·n^(1/2)`, so `|a(n)| ≪ n^(k+ε)`, and with `r_A(n) ≪ n^ε` the series `Σ a(n) r_A(n) n^(−s)` converges absolutely only for `Re(s) > k+1`. The stated half-plane `Re(s) > k+1/2` (unitary `Re > 1`) needs the convergence of `L(s, π×π^∨)` for `Re(s) > 1` and Cauchy–Schwarz: `Σ|λ(n)|n^(ε−σ) ≤ (Σ|λ(n)|²n^(−σ′))^(1/2)(Σ n^(2ε−2σ+σ′))^(1/2)`, finite for `σ′ > 1` and `σ > 1`. That convergence is stated in AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 ("the partial Euler product `L^S(s,π×π∨)` converges absolutely for `Re(s)>1`") and, with all finite places, in §AL.3.6.4.

Smallest change: add §AL.3.6.1 (or §AL.3.6.4) to the outline and the Needs line of §6.27.

## R03 (P2) — §5.6 takes the residue of an Eisenstein series at `s = 1`, and no cited section states that residue

The outline of §5.6 unfolds the Petersson pairing against `E(s,g,Φ)` and "take[s] the residue at s=1"; the constant `2L(1,σ,ad)/L(2,1_F)` of the statement comes from that residue. The Needs line (1541) now lists §§AL.3.1.4, AL.3.5.3 and AL.3.6.4 only.

AL.3.1.4 is the local Whittaker pairing, AL.3.5.3 the unfolding to `∏_v Ψ_v(s)` for `Re(s) ≫ 0`, and AL.3.6.4 the positivity of the residue of the finite self-pair function, without its value. The continuation of `E(g,s,Φ,η)` and its residue at `s = 1`, `κ|det g|^(s−1)Φ̂(0)/n` with `κ = vol(K^×\𝔸¹)` and here `n = 2`, are stated in §AL.3.5.2, which AL.3.5.3 does not itself need. The Layer 5 Dependencies paragraph (line 1549) omits §AL.3.5.2 as well.

Smallest change: add §§AL.3.5.1 and AL.3.5.2 to the Needs line of §5.6 and to the Layer 5 Dependencies paragraph.

## R04 (P2) — §3.1 keeps only the GL₁ ε-factors, but the Whittaker bounds it states are derived from GL₂×GL₁ local constants

The Needs line of §3.1 (line 1006) now cites §AL.2.2.5 for the newvector and "§AL.1.3.1 for local factors and their additive-character normalization". AL.1.3.1 defines `ε(s, ω, ψ)` and `γ(s, ω, ψ)` for a character `ω` of `F^×` only.

The bounds of CNS Theorems 3.14–3.15 are obtained from the local Fourier expansion of the newvector, whose coefficients are computed from the identity relating them to `ε(1/2, χπ)` and `L(s, χπ)` for the twists of the GL₂ representation, a consequence of the GL₂ local functional equation (cns line 201, cns line 546, cns lines 701–719); only for `p ≠ 2` do these reduce to GL₁ constants (cns lines 205–206), and §3.1 includes the dyadic Theorem 3.15. The Gauss sums of that identity are AL.1.3.4, also not cited. At the merge base the line cited AL.2 as a whole, which contains the standard GL₂ factor and its functional equation.

Smallest change: add AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4 and AL.2.1.5 (the standard local factor and its functional equation) and §AL.1.3.4 (the local Gauss sum) to the line.

## C01 — The outline of §0.8 attributes an analytic continuation to two sections on local factors

Line 405 ends "Continue from the common absolute-convergence half-plane using AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.1". AL.3.2.3 is the local Rankin–Selberg factor and AL.3.3.1 its behaviour under normalized induction at one finite place; neither continues anything. They are what the preceding sentence, the comparison of the local Satake products, uses. Moving the citation to that sentence, and saying that the identity then extends by the identity theorem wherever both sides are continued, would say what is meant; the statement of §0.8 is unaffected.

## C02 — §4.3 is stated for essentially unitary pairs and cites a regularity statement that is for tempered representations only

The Needs line of §4.3 (line 1319) cites §AL.3.3.11, whose hypotheses say that temperedness of both inputs is required and unitarity alone is not enough, with the complementary series `ν^β×ν^(−β)`, `0<β<1/2`, as its own counterexample (a pole of `L(s,π×π^∨)` at `s = 2β > 0`). §4.3 admits that representation. The finiteness that the normalizing quotient needs there, `L(1,π_v,ad)` finite because `2β < 1`, does not follow from AL.3.3.11. Either say that AL.3.3.11 is used in the tempered case, or cite the section that bounds the exponents of a unitary generic representation (AL.3.3.8 at unramified places, AL.3.3.9 for the block factors).

## C03 — The Layer 6 Dependencies paragraph no longer matches the Needs lines of Layer 6

Line 2891 now lists AnalyticNumberTheoryPartII §§5.3g and 5.3h among "the direct external interfaces used above", but no section of Layer 6 cites either; and it omits AutomorphicLFunctionsAndLocalFactors §AL.3.3.8, which §6.27 cites. The self-dual measures and adelic Schwartz spaces of §§5.3g–5.3h are used in Layer 6 (the Fourier integrals of §6.7, the measures of §§6.22–6.23), so the repair that keeps the paragraph true is to add them to the Needs lines of the sections that use them, and to add §AL.3.3.8 to the paragraph.

## N01 — Six changed citations write a section id without its sign, and two outlines write the sign without the roadmap

`AutomorphicLFunctionsAndLocalFactors AL.2.2.5` (lines 1199, 1247, 1374, 1399, 1407) and `AutomorphicLFunctionsAndLocalFactors AL.2.2.4` (lines 1346, 1407) lack `§`, unlike every other citation the change writes; the outlines of §6.27 (line 2150) and §8.13 (line 4758) write `§§AL.3.3.8, …` and `§AL.3.6.4` with no roadmap named.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.27 absolute convergence for `Re(s) > k+1/2` | cited AL.3.3.8 alone; AL.3.6.1 with Cauchy–Schwarz; `k = 1` | Satake bound gives `Re(s) > k+1`; AL.3.6.1 gives `Re(s) > k+1/2`; `k=1` gives 3/2, as stated | statement true, cited route short by 1/2 | R02 |
| §6.2 Mellin finite part, `p_n`, `q_0` | `p₂(1)`; `q₀′(1)`; ANT PartI §2.1a contents | `1−2+1/2 = −1/2`; `−e^(−1)`; §2.1a has `K_ν` only, no Mellin transform | Checks true; citation wrong | R01 |
| §5.6 Petersson pairing as local product | residue of `E` at `s=1`, `n=2` | AL.3.5.2: `κΦ̂(0)/2`; AL.3.5.3, AL.3.6.4, AL.3.1.4: no residue value | constant needs AL.3.5.2 | R03 |
| §3.1 Whittaker and cusp bounds | `b=0`, `b=a`; `p=2, a=4, b=2, k=2` | `−ka/2`, `0`; `d=2`, `c=k/2=1`, bound `−(2/2)(4−4)+1 = 1` | Checks true; proof uses `ε(1/2,χπ)` (cns lines 701–719) | R04 |
| §5.2 half-weight Waldspurger value (sample) | `d>0`, `d<0`; norm 6 | Γ-arguments real part `1/2−1/4 = 1/4`, `1/2+1/4 = 3/4`; `12/6 = 2`; dit line 717 is the displayed identity | agrees with DIT Theorem 4 and (5.17), pp. 965–966 | none |
| §0.8 genus-character factorization | `D=−7`, `p=2`; `k=2, s=2` | `ε₁(2)+ε_(−7)(2) = 2` (−7 ≡ 1 mod 8); `2s−2k+1 = 1`, `2s−1 = 3` | Checks true | C01 |
| §4.3 normalized toric form | complementary series `0<β<1/2` | `L(1,ad)` has poles at `s = ±2β, 0`; `2β < 1`, finite at 1; AL.3.3.11 excludes this π | statement true, citation tempered only | C02 |
| §8.3 global sign | `E = 11a1`, `K = ℚ(√−11)`; Heegner case | `Σ = {∞, 11}`, even, `ε = +1`; `Σ = {∞}`, `ε = −1`; AL.3.6.2 gives `Λ(s) = εΛ(1−s)` | consistent | none |
| `canonicalHeightRat_exists_unique` (headline, unchanged) | elaborated type against §0.2 | `∃! q : QuadraticMap ℚ (ℚ ⊗[ℤ] W.Point) ℝ`, `q(1 ⊗ P) = P.canonicalHeight`; binders `K`, `W`, `IsElliptic` explicit | elaborates, `sorry` the only warning | none |

Supplier citations of the changed sections, each resolved at this head (a note "untouched" marks a citation the change leaves as it was on a line or in a section it changes):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | local Satake products |
| 0.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.1 | yes | yes | products under induction; not a continuation (C01) |
| 0.8 | AnalyticNumberTheoryPartI §§2.8, 2.10 and 2.25 | yes | yes | partial ideal zeta series, genus-character classification, genus Hecke factorization; citation untouched |
| 3.1 | AutomorphicLFunctionsAndLocalFactors §AL.2.2.5 | yes | yes | normalized newvector |
| 3.1 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1 | yes | in part | GL₁ ε only; GL₂ constants missing (R04) |
| 3.1 | GL2AutomorphicRepresentationsAndTransfer R16.2.1 | yes | yes | explicit nonarchimedean classification; citation untouched |
| 3.1 | ModularCurvesPartII §§4.1–4.8 | yes | yes | cusp charts, formal level structures to Tate parameters |
| 3.1 | ModularCurvesPartII §§2.1–2.3, 5.1–5.3, 7.2, 13.7 and 13.1 | yes | yes | generalized elliptic curves, coarse curve, weight-two forms and dualizing differentials, modular Jacobians; untouched |
| 3.1 | NeronModelsAndSemistableAbelianVarieties R11.1 | yes | yes | the supplier's own alias of its Layer 1, Néron models; untouched |
| 3.1 | SchemeAndStackFoundations §2.20 and §§0.17–0.18 | yes | yes | relative dualizing modules; Cohen–Macaulay modules and schemes; untouched |
| 3.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.4 | yes | yes | Whittaker pairing; not used by the statement |
| 3.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.4 | yes | yes | not used by the statement |
| 3.8 | AutomorphicLFunctionsAndLocalFactors AL.2.2.5 | yes | yes | newvector |
| 3.8 | NeronModelsAndSemistableAbelianVarieties Layer 1 | yes | yes | Néron models; whole layer cited; untouched |
| 3.8 | JacobianChallenge Layers E–F | yes | yes | abelian varieties, Abel–Jacobi and the universal property; untouched |
| 4.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes | local ε of the pair |
| 4.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | local factors |
| 4.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.11 | yes | tempered case only | C02 |
| 4.4 | AutomorphicLFunctionsAndLocalFactors AL.2.2.4 | yes | yes | conductor and newvector line |
| 4.6 | AutomorphicLFunctionsAndLocalFactors AL.2.2.5 | yes | yes | |
| 4.7 | AutomorphicLFunctionsAndLocalFactors AL.2.2.5 | yes | yes | |
| 4.7 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.4 | yes | yes | unramified value of the pairing |
| 4.7 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| 4.7 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.6 | yes | yes | unramified test |
| 5.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.16.1 | yes | yes | finite adjoint value |
| 5.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.16.2 | yes | yes | Petersson norm `2L_f(1,Ad)/cosh(πr)` |
| 5.2 | MetaplecticAutomorphicForms Layer 7 | yes | yes | half-integral weight and Shimura lifting; whole layer cited; untouched |
| 5.2 | AutomorphicFormsOnReductiveGroups §4.5 | yes | yes | Maass cusp forms, `K`-Bessel Fourier expansion, Hecke normalization |
| 5.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| 5.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | pole criterion |
| 5.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.4 | yes | yes | adjoint value finite and nonzero |
| 5.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.4 | yes | yes | |
| 5.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes | yes | unfolding |
| 5.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.4 | yes | in part | positivity, not the residue's value (R03) |
| 5.6 | AutomorphicFormsOnReductiveGroups §4.2 | yes | yes | cuspidal occurrence and tensor factorization; untouched |
| 5.6 | GL2AutomorphicRepresentationsAndTransfer R16.1/iwasawa-cartan | yes | yes | a label of that roadmap's own Needs lines for its §R16.1.4, not a heading id; untouched |
| 6.2 | AnalyticNumberTheoryPartI §2.1a | yes | no | K-Bessel kernel, no Mellin transform (R01) |
| 6.2 | AutomorphicSpectralTheory §§0.39–0.45 | yes | yes | `V_s(t)`, continuation, special values, `K`-Bessel expression; untouched |
| 6.7 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes | yes | unramified `L(s,η_v)` |
| 6.7 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes | rank-one functional equation |
| 6.7 | AutomorphicSpectralTheory §§1.25–1.30 and 2.17–2.18 | yes | yes | Eisenstein series, Fourier expansion, continuation and residues; untouched |
| 6.10 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| 6.10 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes | yes | |
| 6.10 | GL2AutomorphicRepresentationsAndTransfer R17.4 | yes | yes | prime-cyclic base change (R17.4.2–R17.4.3); whole layer cited; untouched |
| 6.10 | GL2AutomorphicRepresentationsAndTransfer R17.5 | yes | yes | automorphic induction; the quadratic case is also R17.4.16; untouched |
| 6.10 | AnalyticNumberTheoryPartI §§2.8, 2.10 and 2.25 | yes | yes | untouched |
| 6.10 | MetaplecticAutomorphicForms Layer 5 | yes | yes | global theta kernels; whole layer cited; untouched |
| 6.22 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes | yes | |
| 6.22 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes | |
| 6.23 | AutomorphicLFunctionsAndLocalFactors §AL.1.2.1 | yes | yes | |
| 6.23 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.2 | yes | yes | |
| 6.26 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| 6.26 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes | yes | |
| 6.27 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | in part | gives `Re(s) > k+1` only (R02) |
| 6.27 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.3 | yes | no estimate | R02 |
| 6.27 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.4 | yes | yes | shift of centre |
| 6.57 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.1 | yes | yes | Eisenstein series from a Schwartz function |
| 6.57 | AutomorphicLFunctionsAndLocalFactors §AL.3.5.2 | yes | yes | continuation |
| 8.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.2 | yes | yes | |
| 8.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | global functional equation |
| 8.8 | ArithmeticStatisticsPartVI, “Heegner logarithm and low rank” | yes | yes | heading without an id, cited by title; untouched |
| 8.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| 8.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | |
| 8.11 | AutomorphicLFunctionsAndLocalFactors AL.4.2.4 | yes | yes | motivic versus unitary centre; untouched |
| 8.11 | AutomorphicLFunctionsAndLocalFactors AL.3.6 | yes | yes | poles and functional equations; whole group cited beside §§AL.3.2.3, AL.3.6.2; untouched |
| 8.13 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.4 | yes | yes | `L(1,π,ad)` finite and nonzero |
| 8.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| 8.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | |
| 8.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | |
| 8.15 | EffectiveClassNumbers §2.8 | yes | yes | classical Heegner construction and height formula |
| 8.15 | AutomorphicLFunctionsAndLocalFactors AL.4.2.4 | yes | yes | untouched |
| 8.15 | AutomorphicLFunctionsAndLocalFactors AL.3.6 | yes | yes | untouched |
| 8.17 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | |
| 8.17 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | |
| 8.17 | HilbertModularVarietiesAndShimuraCurves R18.1.3 and R18.1.4 | yes | yes | canonical quaternionic curve; central kernel and small levels; untouched |
| 8.17 | ArithmeticStatisticsPartVI, “Heegner logarithm and low rank” | yes | yes | untouched |
| 8.20 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | |
| 8.20 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | odd order from sign −1 |
| 8.20 | ModularForms §8.2 | yes | yes | unique Galois-conjugate newform; untouched |
| 8.20 | ModularSymbolsPadicLFunctions Layer 1 | yes | yes | periods and critical values; whole layer cited; untouched |
| 9.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes | yes | Euler factors |
| 9.15 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.6 | yes | yes | |
| 9.15 | PadicMeasuresIwasawaAlgebras §1.6 and Layer 1 | yes | yes | moments and characters of measures; completed group rings; untouched |
| 9.15 | AutomorphicLFunctionsAndLocalFactors AL.4.2 | yes | yes | Weil–Deligne normalization; untouched |
| 9.15 | GL2AutomorphicRepresentationsAndTransfer R17.4/local-compatibility | yes | yes | a label of that roadmap for its §R17.4.3, all-place compatibility; untouched |
| Layer 0 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.1 | yes | yes | |
| Layer 3 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.4, AL.3.6.4; AutomorphicLFunctionsAndLocalFactors AL.2.2.5 | yes | yes | |
| Layer 4 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.4, AL.3.2.3, AL.3.3.2, AL.3.3.6, AL.3.3.11; AutomorphicLFunctionsAndLocalFactors AL.2.2.4; AutomorphicLFunctionsAndLocalFactors AL.2.2.5 | yes | yes | union of the Layer 4 lines |
| Layer 5 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.4, AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.4, AL.3.16.1, AL.3.16.2 | yes | yes | lacks AL.3.5.2 (R03) |
| Layer 6 Dependencies | AnalyticNumberTheoryPartII §§5.3g, 5.3h; AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.3.2, AL.3.2.3, AL.3.5.1, AL.3.5.2, AL.3.5.3, AL.3.6.1, AL.4.2.4 | yes | yes | not the union of the Layer 6 lines (C03) |
| Layer 8 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.2, AL.3.6.1, AL.3.6.2, AL.3.6.4 | yes | yes | |
| Layer 9 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.6 | yes | yes | |
| Exact supplier contracts, AL row | AutomorphicLFunctionsAndLocalFactors §AL.1.3.1, §AL.2.2.5, §§AL.3.2.3, AL.3.5.3 | yes | yes | |

- Source locators checked against the text: 2 (DIT Theorem 4 and (5.17), dit line 665 and dit line 717, printed pp. 965–966; CNS §3.5 and Theorems 3.14–3.15, cns lines 201–209 and 697–720). Of the seeded sample only §5.2 lies in changed text; the other fourteen targets are untouched and were not re-read.
- Library declarations opened at the pin: `mellin`, `mellin_hasDerivAt_of_isBigO_rpow`, `mellin_differentiableAt_of_isBigO_rpow` in `Mathlib/Analysis/MellinTransform.lean`.
- Cross-roadmap citations resolved: the 25 section ids the change writes (22 of AutomorphicLFunctionsAndLocalFactors, AnalyticNumberTheoryPartI §2.1a, AnalyticNumberTheoryPartII §§5.3g and 5.3h) and the 31 untouched citations of other roadmaps in the changed sections (the table above), all present at this head.
- Record: 0 headings removed, 0 added; no layer or item of the README at the merge base is removed or renumbered; `Suggested.lean` unchanged; `metadata.toml` has `core = true`.
- Dependency check: `depcheck: 52 roadmaps, 214 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/GrossZagierAndArithmeticHeights/Suggested.lean`: one warning, `declaration uses sorry` (line 43). The one-tactic probe was not repeated: the change touches no declaration.
- The pull request's title and description were read against the folder's change; no sentence is contradicted by this folder at the head.
- Overlap check: read HeegnerPointEulerSystems, GrossZagierAndArithmeticHeightsPartII, ModularIwasawaMainConjectures; nothing shared (each cites this roadmap's §§0a.3–0a.4, 7.2, 3.5, 3.7, 3.10, none of which the change touches). The other open pull request that changes files of this pull request conflicts in other folders only.

Source independence: changed passages only: 38 changed lines, all lists of supplier sections with no prose taken from a source, read beside 2 sources (dit, cns) at the locators checked, none shared; largest share gz86, 146 of about 260 locator lines; contents not compared (no layer added, removed or reordered).

Research link: the README's summary and sources: the Gross–Zagier formula (Gross–Zagier 1986), its extension to Shimura curves over totally real fields (Yuan–Zhang–Zhang 2013) with explicit constants (Cai–Shu–Tian 2014), the Waldspurger period formula (Waldspurger 1985) and the anticyclotomic p-adic formula of Bertolini–Darmon–Prasanna (2013).

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Gross–Zagier, Invent. Math. 84 (1986), and Yuan–Zhang, Annals of Math. 187 (2018), venues read on the first pages of the cached texts; Yuan–Zhang–Zhang, Princeton University Press (2013), as the README gives it.

## Not verifiable

- Whether the content repository's tools read `AutomorphicLFunctionsAndLocalFactors AL.2.2.5`, written without `§`, as a supplier edge: not tested (N01).
- Ownership against open pull requests: the change adds no object, so no search was made.

## Source issues

- none

## For the human reviewers

- none
