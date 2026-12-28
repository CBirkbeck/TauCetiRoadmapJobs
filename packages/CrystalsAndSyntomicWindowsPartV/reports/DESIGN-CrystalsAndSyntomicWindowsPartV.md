# Design report: CrystalsAndSyntomicWindowsPartV

Files written: `packages/CrystalsAndSyntomicWindowsPartV/design/README.md`,
`packages/CrystalsAndSyntomicWindowsPartV/design/plan.json`, `packages/CrystalsAndSyntomicWindowsPartV/sources.toml`
(one entry added, two `cited_for` lists updated), this report.

## 1. What the design covers

Part V of the CrystalsAndSyntomicWindows family (parent CrystalsAndSyntomicWindows). The design follows the filed
text as it stands in `packages/CrystalsAndSyntomicWindowsPartV/filed.md`. That text was revised after the triage:
§1(b) is now stated over every field with an equality; addition (2) (height-one finite group schemes,
FiniteFlatGroupsAndIntegralPadicHodgeTheory) is new; and the recovery lemma is a paragraph of §2(b), no longer
clause (ii) of the AbelianSchemesAndArithmeticModuli addition. Where `target.md` differs, the design follows the
filed text.

Layers and sections. The minor ids continue across layers, as the triage recommended: filed §1 → §1.1 and filed
§2 → §2.2, with the clause letters kept; new sections are §0.3 and §0.4.

- **Layer 0, determinants modulo a maximal ideal and recognition by resultant tests.**
  - §0.3: `det M ∈ 𝔪^(N − rank(M mod 𝔪))` for every maximal ideal of every commutative ring. This is the general
    form of filed §1(a), first claim.
  - §0.4: the recovery lemma of filed §2(b), moved into its own section.
- **Layer 1, §1.1, degree against determinant.**
  - (a)–(e) as filed.
  - (f) is new: (d) and (e) over every field of characteristic `p`.
- **Layer 2, §2.2, the resultant criterion and the trace.**
  - (a)–(e) as filed. (a) is cited from Tau Ceti. (e) is the headline that FunctionFieldLeadingTermsPartIII and
    FunctionFieldLeadingTermsPartIV cite as "§2(e)".
  - (f) is new: the criterion recovers the whole characteristic polynomial `ι(b_G)`, at the generality of §0.4.
  - (g) is new: the characteristic polynomial at each Teichmüller point.
  - (d) has a new API item, twisted conjugation.
- **Two supplier additions**, recorded as `gaps` in `plan.json` and written whole in "Exact supplier contracts":
  - AbelianSchemesAndArithmeticModuli §A6.44 (end of Layer A6): one-sided integer resultant tests. This is filed
    addition (1).
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 (end of Layer R07.1): finite group schemes of height
    one. This is filed addition (2).
  - Both ids are the only ones `additions.accepted_ids` accepts on main (`['A6.44']`, `['R07.1.45']`), and
    `roadmaps grep 'A6\.44|R07\.1\.45'` finds neither on main or in any open roadmap pull request.

**The end goal.** The Summary names the end goal the filed "Why it matters" gives: the BSD theorem over global
function fields, stated in DivisorClassesOnSurfacesOverFiniteFields given named inputs. It is reached through
FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV.

**`Suggested.lean`.** None is written at the design stage; the brief does not list one. No proposed name of this
roadmap is backticked in the README: `readme_identifiers_missing(readme, '')` gives `[]`.

## 2. Supplier citations and their form

Four groups of suppliers. The first is cited in the bare form; the others are signed.

- **Board-only family suppliers**, written bare (`Name 1.1; Name 2.3`) on every Needs line and in every
  Dependencies paragraph. None of these has a design on the board or an open roadmap pull request, and none is in
  `merge-order/ORDER.txt`; AbelianDualityAndLifting has only a first design commit on a local branch.
  - CrystalsAndSyntomicWindows 1.1, 2.3, 3.4.
  - CrystalsAndSyntomicWindowsPartIII 1.3.
  - CrystalsAndSyntomicWindowsPartIV 3.4.
  - AbelianDualityAndLifting 1.1, 2.3.
  - AbelianDualityAndLiftingPartII 1.1, 1.2, 3.5.
  - NeronModelsAndHeightsPartII 1.1.
  - TransferToTheTorus 1.3.

  The ids come from the sibling triage files:
  - CSW I: §1 → 1.1, §2 → 1.2, §3 → 2.3, §4 → 3.4.
  - CSW III: §3 → 1.3.
  - CSW IV: §4 → 3.4.
  - ADL: §1 → 1.1, §3 → 2.3. The ADL design branch has the same ids.
  - ADL-II: §1 → 1.1, §2 → 1.2, §5 → 3.5.
  - NMH-II: §1 → 1.1.
  - TTT: §1(c) → 1.3.

  Evidence that the bare form is needed: a scratch copy with `CrystalsAndSyntomicWindowsPartIV §3.4` signed on
  three lines gave `UNRESOLVED: … CrystalsAndSyntomicWindowsPartIV §3.4: no roadmap has that name` (3 findings).
- **Suppliers on main**, signed:
  - AbelianSchemesAndArithmeticModuli §§A3.1, A6.9;
  - SchemeAndStackFoundations §§3.8, 4.1;
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18.

  Each heading was read on main and says what it is used for.
- **The two additions**, on Needs lines in the layer form: "AbelianSchemesAndArithmeticModuli Layer A6 (its section
  on one-sided integer resultant tests, which this roadmap adds)" and "FiniteFlatGroupsAndIntegralPadicHodgeTheory
  Layer R07.1 (its section on finite group schemes of height one, which this roadmap adds)". `§A6.44` and
  `§R07.1.45` appear in prose and in the contracts.
- **Comparisons only**, cited in prose with no Needs edge:
  - AbelianSchemesAndArithmeticModuliPartII §§F1.1, F1.3, F2.3;
  - AbelianVarietiesOverFiniteFields §§1.2, 6.2;
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.19;
  - KloostermanSheavesAndBesselIsocrystals §4.4;
  - PadicDifferentialEquationsAndRigidCohomology §§RD.6.23, RD.7.7 (added; triage C6).

A probe confirmed that the section check reads the Needs lines. A scratch copy with
`AbelianSchemesAndArithmeticModuli §A6.99; §9.9` added gave two UNRESOLVED lines.

## 3. Adversarial-pass table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 `det M ∈ 𝔪^(N−r)` | `N = 0`; `R` a field; `diag(1,…,1,p)` over `ℤ_p`; `diag(p,p)`; `[[2,1],[2,3]]` over `ℤ`, `𝔪 = 2ℤ`; a non-maximal prime | `1 ∈ R`; singular ⇒ `det = 0`; `r = N−1`, `det = p ∉ p²ℤ_p` (sharp); `r = 0`, `det = p²`; rank 1 mod 2, `det = 4 ∈ 2ℤ`; for prime `𝔭`, `𝔭^(k)` vs `𝔭^k` can differ | true for every maximal ideal (the route needs only `R/𝔪^(N−r)` local); not claimed for primes | generalised from "local ring" (triage G1) to any maximal ideal; sharpness and non-local Checks added |
| §1.1 (a), first claim | `π : ℤ_(p) → 𝔽_p`, `M = diag(1, p)` | `dim ker = 1`, `p ∣ p` | true; locality unused | route via §0.3; unused hypothesis noted (Doubts about the filed text) |
| §1.1 (a), second claim | `p = 2`, `n = 3`, `d = 2` over `ℤ_(2)` and `ℤ`; `n = 8 > 4` | `3 ∣ 4` in `ℤ_(2)` (unit); `3 ∤ 4` in `ℤ` (`π` not local); `8 ∤ 4` | true; locality and `n ≤ p^d` needed | Checks |
| §1.1 (b) | `f = id`; `Fr : E → E^(p)`; `[p]` on ordinary and on supersingular `E`; `[2]` over `ℚ` | `1 = p^0`; `deg Fr = p`, `Tan Fr = 0`, `p^1`; `[p]`: `Tan = 0`, `p^1 ≠ p² = deg`, kernel has the idempotent `e^p = e ≠ 0` (ordinary) or `k[u]/(u^(p²))` with `u^p ≠ 0` (supersingular), so the hypothesis fails; char 0: the hypothesis is vacuous, `deg [2] = 4`, `Tan` injective | true; the Frobenius and characteristic hypotheses are needed | Checks |
| §1.1 (c) | `[p]` on ordinary `E/𝔽_p`, `K = 𝔽̄_p`; `[p²]`; `Fr` | `#ker = p`, `f_vec = p = 0`, bound `p^1` attained; `#ker = p² > p`, not killed by `p`; `Fr` injective on points over perfect `K` | true; "killed by `p`" needed | Checks; `U, V` renamed `U, U′` (clash with matrices) |
| §1.1 (d) | ordinary `E/𝔽_p`, `f = [p]`; `f = Ver : E^(p) → E` (étale) | kernel of `q` = `ker Fr`, `deg q = p ≤ p^1`, `r = Ver`; `ker q = ker Ver` (as `Fr∘Ver = p`), `p` points killed by `p`, `r` an isomorphism | consistent with both cases | Check |
| §1.1 (e) | `[n]`; `dim A = 0`; `0` | `ρ_m([n]) = n·1`, `det = n^(2g) = deg [n]`; empty index set, `det = 1 = deg`; `0` is not an isogeny | true | Checks |
| §1.1 (f) | the routes of (d), (e) step by step over infinite `k` | finiteness used only in the library's counting proof of (b), which the new route of (b) replaces | true, same routes | added (general form) |
| ρ_m a ring homomorphism (C2) order | `ρ_m(g∘f) = c(o,o)(g)·c(o,o)(f)` | multiplication in `End A` is composition; (C2) puts `g` on the left | consistent with the formal library (CDegree.lean `fieldRep`, `OAI26lib` extraction of CDegree line 138–139) | none |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `F = X − 1` | `det = 1 = Res(X²+1, X) = i·(−i)`; `det(ρ(i) − 1) = 2 = (i−1)(−i−1)` | true, no sign | cited (Tau Ceti `Matrix.det_aeval_eq_resultant`, read at the pin: `det (aeval A f) = A.charpoly.resultant f (card ι) m` for `natDegree f ≤ m`) |
| §2.2 (b) | `E : y² = x³+x+1` over `𝔽_5`; `v = π̂_E` vs `π_E` | `#E(𝔽_5) = 9` (computed), `a = −3`, `tr E = −3/5`, `5·tr E = −3`; `π_E` acts as `φ_*`, not `5·φ_*⁻¹` | consistent | Check |
| §2.2 (f) | same `E`; `g = 0`; ordinary `E/𝔽_p` with `ρ(π) = scalar u` (unit root) | `b_E = X² + 3X + 5`, trace `−3`, det `5`; `I = ∅`, both `1`, traces `0`; scalar `u` gives `det ρ(π) = u²` with `v_p = 0 < 1 = v_p(deg π)`, so the divisibility excludes it, as the conclusion requires | true | added (whole characteristic polynomial, §0.4 generality) |
| §0.4 recovery lemma | degree 0; `R = ℤ_p`, `s = id`, `P = X−1`, `Q = X`, `F = X+p`; `Q = X − 1/p`, `F = X`; `R = W(κ)×W(κ)`, `s(x,y) = (F(y),x)` | `1 = 1`; `Res(Q,F) = p ∤ 1+p = Res(P,F)`; `Res(Q,X) = 1/p` not an integer; fixed ring the diagonal `ℤ_p` (§R07.2.18), `R` not a domain, `s` onto iff `κ` perfect | true; the weakened hypotheses checked in the route (`s` fixes `Res(P,F)` as an integer polynomial in the coefficients; `s∘ι = ι` is not needed) | moved to §0.4; Checks |
| Verschiebung condition (def.) | `E/𝔽_5`, `r = r′`, `v = π̂_E`, `v = π_E`, `v = 0` | `π̂(π x) = 5x` ✓; `π_E` needs `π² = 5`, but `π² = −3π − 5` and `π ∉ ℤ`; `v = 0` needs `5x = 0` for all `x`, false | pins `v` to the dual of the `q`-Frobenius | Check |
| §2.2 (d) recursion, ordered product | `Ψ²` expanded; `O(n+1)` both ways | `Ψ²(y) = e_a(V)e_(a^p)(V)σ²(y)`; `O(n+1) = e_a(V)σ(O(n)) = O(n)e_(a^(p^n))(V)` | true | none |
| §2.2 (d) order of the factors | `V = [[1,T],[T²,0]]`, random integer `x, y, z` (script) | `tr V(x)V(y)V(z) − tr V(z)V(y)V(x) = (y−x)(z−x)(z−y)` (5 random triples, script `checks.py`); nonzero at distinct Teichmüller lifts of `a` of degree 3; for `V = M₀ + T·M₁` (linear) the difference is `0` (proof: `tr([V(x),V(y)]V(z)) = (y−x)·tr([M₀,M₁](M₀+zM₁)) = 0`) | order pinned at `d = 3`; `d ≤ 2` cannot tell | Check |
| §2.2 (d) invariance | `n = 0`; `n = m+1` with `a^(p^n) = a` | `σ(O(m+1)) = σ(O(m))·e_a(V)`, `O(m+1) = e_a(V)·σ(O(m))`, `χ(XY) = χ(YX)` | true; no inverse needed | none |
| §2.2 (d) twisted conjugation | random `2×2` unimodular `U_i`, random `V_i`, `d = 3`, `U_3 = U_0` (script) | `∏ U_i V_i U_(i+1)⁻¹ = U_0 (∏ V_i) U_0⁻¹` | true (telescoping) | added (API) |
| §2.2 (d) first matrix | (C4) at `W` with `σ_W`, `x = t_a`, `y = t_(a^p)` | `σ_W∘e_a = e_(a^p)` and `Frob∘ev_a = ev_(a^p)` match (C4); naturality of `P` along `e_a` gives `e_a(P(id,σGW))`; `E` is integral | true | `Ver` notation for the homomorphism |
| §2.2 (d) composites | `n = 0`; `n → n+1` | `id`, (C1); `(v∘Ver)(Fr y) = v(p y) = p^(n+1) x`; the matrix is `O(n)·e_(a_n)(V_m) = O(n+1)` | true | none |
| §2.2 (c) | `#I = #J = 2 dim A`; `B·D`, `D·B` | `X^(#I)χ(BD) = X^(#J)χ(DB)` (Mathlib `Matrix.charpoly_mul_comm'`, read at the pin); traces equal; VCondition gives `v(x) = q·τ_*x` via `φ∘τ = id` | true | none |
| §2.2 (e) | constant family `E × 𝔾`, `E : y² = x³+x+1`, `k = 𝔽_5`; package change `V ↦ UVσGW(U)⁻¹` | left side `5·4·(−3/5) = −12` = right side `4·(−3)` (script); without `p^d`: `−12/5`; with the arithmetic trace `a`: `−60`; traces invariant by twisted conjugation | consistent | Checks |
| §2.2 (g) | constant family over `𝔽_p`, eigenvalues `α, ᾱ`; determinant | `b = (X − qα^(−d))(X − qᾱ^(−d)) = X² − (α^d+ᾱ^d)X + p^d` (as `αᾱ = p`); `det O = p^(dg)·∏ e_(a^(p^i))(det P)`, so the product of conjugates is `1`; invariant under `det P ↦ det P·u/σGW(u)` (telescopes to `e_a(u)/e_(a^(p^d))(u) = 1`) | consistent, and consistent with Dieudonné theory (`det V^d = q^(2g)/q^g = q^g` from `V^dF^d = q`) | added; Checks |
| Addition §A6.44 | degree 0; `P = X+p`, `Q = X`, `F = X+p²`; `P = X`, `Q = X−1`, `F = X−1+p` | `1 = 1`; `|p²−p| = p⁻¹ > p⁻² = |p²|`; `|p−1| = 1 > p⁻¹` | true (Lean-checked in `OAI26lib`, Recover.lean `recovery`, extraction lines 148–152); the route's extension step was checked (`F + p^N` has `Res(Q,·) ≠ 0` for large `N`, each `F(b_i) = −p^N` for at most one `N`) | Checks |
| Addition §R07.1.45 | `α_p`, `μ_p`, `α_(p²)`, the trivial group; `D_i` a derivation | `r = 1`, order `p`; `X^p − 1 = (X−1)^p`; `dim Lie = 1`, order `p²`, `X^p ≠ 0`; `r = 0`, order 1; `(id⊗d)Δ(xy) = x·D(y) + y·D(x)` by the counit law, `ι∘D_i = d_i` | true; agrees with Stix 2012, Proposition 48, p. 43 (`Stix12` lines 2269–2285) | Stix citation added |
| Convention: `P_G` normalisation | `E/𝔽_q` | roots of `P_G` = `α⁻¹, ᾱ⁻¹`; `P_E = X² − (a/q)X + 1/q`; `P_E(0) = 1/q = q^(−g)`; `∏(1−α^(−n)) = #E(𝔽_(qⁿ))/qⁿ` | matches NMH-II 1.1 (a), (b) as triaged | witness in Conventions |
| Convention: resultant sign | `Res(X+p, X+p²)` | `= F(−p) = p² − p` (Mathlib `resultant_eq_prod_eval`: `lc(f)^n·∏ g(roots f)`, monic ⇒ no sign) | as stated | witness |
| Convention: Teichmüller and Frobenius | `k = 𝔽_4`, `a` a generator | `[a] = ζ_3`, `σ_W([a]) = [a²] = ζ_3²` | `σ_W∘e_a = e_(a^p)` | none |

Context and generality: every statement states its hypotheses in its own sentence. The six inputs are named
hypotheses (FP), (Det), (Isog), (AS), (UV), (Mod), as in the formal library. No `Suggested.lean` exists, so there is
no `variable` block to check. For vacuity: (b), (c), (f) and (g) quantify over an arbitrary `ρ` or comparison, but
each has a hypothesis that ties it to the objects (the divisibility, the Verschiebung condition, `s`-invariance, the
model). The scalar-`u` and `π_E` instances show these hypotheses do the work.

## 4. Notions moved down, proposed Part IIs

- Nothing moved down from a later roadmap.
- No Part II is proposed. The identification of the crystal's matrices with Dieudonné modules is a comparison and
  is not stated.

## 5. Gaps (supplier additions)

- `one-sided-resultant-recognition` → AbelianSchemesAndArithmeticModuli, Layer A6: Arithmetic Hom and exports
  (§A6.44). Needed by §0.4. The filed text puts it "beside its first polynomial lemma" (§A6.9); an addition is a new
  section at the end of the layer, so it is written as §A6.44 and points to §A6.9.
  - Searched by object: ASAM §A6.9 has only the two-sided form over `ℚ_ℓ`; ASAM-II §§F2.2 and F2.3 and Tau Ceti
    `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` and `Polynomial.Monic.eq_of_forall_addVal_resultant_eq`
    have two-sided equalities against monic tests.
  - `roadmaps grep -i 'one-sided.{0,40}resultant'`: no match on main or in any open roadmap pull request.
- `height-one-finite-group-schemes` → FiniteFlatGroupsAndIntegralPadicHodgeTheory, Layer R07.1 (§R07.1.45). Needed
  by §1.1 (b). The filed text puts it "§R07.1.1, beside F_G"; written as §R07.1.45, with §R07.1.1 cited for `F_N`.
  - The sketch of §R07.1.13 on main uses this order count ("from the structure of Frobenius height one, Stix
    Proposition 48"); no section states it.
  - `roadmaps grep` for the height-one structure (`k[X_1, …, X_r]/(X_1^p`, "Frobenius height one", "height one … order")
    found only heights of primes (ArakelovGeometryAndAbelianHeights, IntegralIwasawaTheory). The board packages
    have no match.
  - Tau Ceti has no height-one result (grep of the pin for `heightOne`, "height one", "Frobenius kernel").

## 6. Sources

- `OAI26lib` (certified, author page, the family's key). I read these at commit 25d68c0 in the sources cache:
  CrystalSpec, CrystalInstance, Criterion, Recover, Corank, Height, VecBound, SmallFactor, CDegree, DetSpec,
  CrystallineCohomology/Theory and Assembly/BirchSwinnertonDyer.
  - Witnesses (extraction line = file line + 4):
    - CrystalSpec lines 37–50 (orbitProd, class CrystalTrace);
    - CrystalInstance lines 89–92 (VCondition), 111–117 (fibreTrace), 221–250 (orbit_succ, orbit_shift,
      fixed_orbit), 254–284 (realize), 286–304 (instance);
    - Criterion lines 82–95;
    - Recover lines 148–152 and 179–190;
    - Corank lines 23–24 and 104–105;
    - Height lines 83–88;
    - VecBound lines 102–106;
    - SmallFactor lines 114–119;
    - CDegree lines 95–98 and 133–145;
    - DetSpec lines 18–27;
    - Theory lines 45–90;
    - Assembly/BirchSwinnertonDyer lines 134–155 and 392–400.
  - In the README the library is cited by file and declaration, with no line numbers.
- `OAI26TCD` (certified): cited only in the comparison paragraph, at the printed numbers the triage fixed (C5).
- `Stix12`: added. Jakob Stix, *A course on finite flat group schemes and p-divisible groups*, revision of
  18 September 2012, fetched from the author's page at uni-frankfurt.de (`--licence-class author-page`, authors
  "Jakob Stix"). Proposition 48, printed p. 43 (`Stix12` lines 2269–2285, page marker 43, running head
  "p-divisible groups 43"). It is cited for the addition at FFGIPHT §R07.1.45, the classical home of the structure
  theorem; FFGIPHT's own README cites it there too.
- Sources I could not read: none. No `needs-references.toml` was written.
- Statements new with the formal library, under the classical-citation rule:
  - the one-sided form of the recognition lemma (§A6.44), from Recover.lean;
  - the recovery lemma §0.4, at the filed hypotheses, which are weaker than the Lean's;
  - the degree-against-determinant divisibility on the crystal (§1.1 (e));
  - the criterion (§2.2 (b), (f));
  - the trace identity (§2.2 (e), (g)).

  Their routes are written in the README. The classical facts they use are cited to roadmaps on main, which carry
  their sources (ASAM §§A3.1, A6.9–A6.11, Milne and Faltings–Chai; SSF §§3.8, 4.1, Stacks; FFGIPHT §R07.2.18,
  Lipnowski–Tsimerman), or to Stix 2012.

## Doubts about the filed text

- §1(a): the first claim does not need π to be local. It holds for every reduction onto a field (§0.3, `pR`
  maximal). This is an unused hypothesis, carried as filed and noted in the route.
- §1(d)(ii): the filed route cites the formal library's lemma on ranks of finite flat morphisms. The README gives
  the standard reason (a finite étale algebra over an algebraically closed field is a product of copies of it) with
  ASAM §A3.1 for the rank. The status is T2 as filed.
- Supplier ids follow the sibling triage numbering, since no sibling has an accepted design:
  - "Part I §3(b)" → CrystalsAndSyntomicWindows 2.3 (b), "Part I §4(b)" → CrystalsAndSyntomicWindows 3.4 (b), and so
    on;
  - "Part III §3(d)" → CrystalsAndSyntomicWindowsPartIII 1.3 (d);
  - "Part IV §4(e), (g)" → CrystalsAndSyntomicWindowsPartIV 3.4 (e), (g);
  - "AbelianDualityAndLifting §1(g), §3" → AbelianDualityAndLifting 1.1 (g), 2.3;
  - "AbelianDualityAndLiftingPartII §1(a), §1(b), §2(e), §5(e)" → 1.1 (a), 1.1 (b), 1.2 (e), 3.5 (e);
  - "NeronModelsAndHeightsPartII §1(a)–(c)" → 1.1 (a)–(c);
  - "TransferToTheTorus §1(c)" → 1.3.

  If those designs renumber, the citations must follow them.
- The notation clash was corrected without changing any statement: the filed `V` names both the Verschiebung of
  fibres and matrices, so the homomorphisms are written `Fr`, `Ver`, and the filed `U, V` of §1(c) are written
  `U, U′`.
- No filed statement is believed false.

## 7. Ownership against open work

- I searched `roadmaps grep` over main and every open roadmap pull request head (548 at the 2026-12-28 index) for
  the objects:
  - one-sided resultant recognition, the height-one structure and degree dividing determinant: no match;
  - "ordered product … Teichmüller": KloostermanSheavesAndBesselIsocrystals §4.4 only, kept as a comparison;
  - determinant in a power of an ideal by corank: no owner.
- The board packages' `target.md` and design files hold none of these objects.
- `roadmaps overlaps CrystalsAndSyntomicWindowsPartV` says that no roadmap of that name is on main or in an open
  pull request, as expected for a new roadmap.
- `roadmaps resolve` lists only the two planned addition ids, §A6.44 and §R07.1.45.

## 8. Check outputs

Dependency check, `gate --candidate … --only CrystalsAndSyntomicWindowsPartV`:

    candidate: CrystalsAndSyntomicWindowsPartV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
    depcheck: 170 roadmaps, 1022 edges, 0 problem(s)

No UPWARD or CYCLE line. The board-only family suppliers are invisible to the depcheck in either form. Placing the
roadmap after them is the intake's work: Part V must follow CSW I, III, IV, ADL, ADL-II, NMH-II and TTT, and precede
FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV.

Section check, `gate --sections … --name CrystalsAndSyntomicWindowsPartV`:

    sections: 0 finding(s) against 7614413eb112 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Worker scans of the README, all `[]`:

- `scan_process_residue`;
- `scan_private_paths`;
- `scan_latex`;
- `scan_pr_numbers`;
- `scan_dropped_names` (against `dropped-names.txt`);
- `scan_long_fences`;
- `readme_identifiers_missing`.

`plan.json` parses as JSON and `sources.toml` as TOML. The design lane's `validate_plan` returns `[]`. Plan target
ids are written `1.1a`–`1.1f` and `2.2a`–`2.2g`, since the validator accepts `target:` ids of the form `[\w.]+`;
they are the README's §1.1 (a)–(f) and §2.2 (a)–(g). The design summary reads: "design of
CrystalsAndSyntomicWindowsPartV: 3 layers, 4 targets, 26 tests, 2 gaps (2 for suppliers)". Every backticked Mathlib and Tau Ceti name was elaborated at
the pins with `lake env lean` on a scratch `#check` file, and all exist. `Polynomial.isRegular_X_pow` was checked
but is not cited; Tau Ceti `TauCeti.DeltaRing.IsFrobeniusLift` was read in `TauCeti/RingTheory/DeltaRing/Basic.lean`.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope, statuses, "Owned elsewhere" paragraphs | Summary; Conventions (Statuses); Scope and ownership | reworded |
| Notation; the crystal (Part IV §4(e), (g)) | Conventions (Rings at `p`, Groups, Universal vector extensions and models, The crystal) | reworded; ids follow the triage numbering (Doubts about the filed text); the matrix `E` cited to CrystalsAndSyntomicWindows 1.1 (l) (triage C2) |
| §1(a) | §1.1 (a) | reworded; route through §0.3 (general form added beside it) |
| §1(b) | §1.1 (b) | reworded (equality over every field, with the library's inequality noted, as filed) |
| §1(c) | §1.1 (c) | reworded (`U, V` written `U, U′`) |
| §1(d) | §1.1 (d) | reworded; status T2 as filed |
| §1(e) | §1.1 (e) | reworded, with the induction statement |
| §1 Needs | Needs of §1.1 and Layer 1 Dependencies | reworded (bare form for board-only names) |
| Addition (1) (ASAM §A6.9, beside its first lemma) | AbelianSchemesAndArithmeticModuli §A6.44, Exact supplier contracts; gap `one-sided-resultant-recognition` | moved (new section at the end of Layer A6, pointing to §A6.9); same statement, route and Check |
| Addition (2) (FFGIPHT §R07.1.1, beside F_G) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45, Exact supplier contracts; gap `height-one-finite-group-schemes` | moved (new section at the end of Layer R07.1, citing §R07.1.1); same statement, route and Checks; Stix 2012 added |
| §1 Source line | Provenance | reworded (file and declaration, no line numbers) |
| §2(a) | §2.2 (a) | cited: Tau Ceti `Matrix.det_aeval_eq_resultant` (identical content: `det f(A) = Res(χ_A, f)` at degrees `n`, `m`), with Mathlib `Polynomial.resultant_eq_prod_eval` for the product |
| §2(b) | §2.2 (b) | reworded; the route lives in the added §2.2 (f), of which (b) is the case named |
| §2(b), "What tr is" | Conventions (Frobenius polynomials) | moved |
| §2(b), recovery lemma | §0.4 | moved (own section of Layer 0); statement, hypotheses, route and Check as filed |
| Class-arguments paragraph | Conventions (Inputs); Provenance | reworded |
| §2(c) | §2.2 (c) | reworded |
| §2(d) | §2.2 (d) | reworded; the comparisons with FFGIPHT §R07.2.19, Tau Ceti `TauCeti.WittVector.exists_padic_charpoly` and KloostermanSheavesAndBesselIsocrystals §4.4 are carried in prose, not on the Needs line, since a Needs line holds prerequisites only and the filed text calls them "for comparison in (d) only" |
| §2(e) | §2.2 (e) | same (reworded only in wording); the closed term noted as filed |
| §2, "The comparison" | end of §2.2 (Relation to Dieudonné theory and to the manuscript) | reworded; the filed sentence on what the library lacks is written as what this roadmap does not identify |
| §2 Needs | Needs of §2.2 and Layer 2 Dependencies | reworded (comparisons out of the Needs line, as above) |
| §2 Source line | Provenance | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- §0.3, the determinant bound modulo any maximal ideal. Filed §1(a), first claim, follows from it.
- §1.1 (f), (d) and (e) over every field of characteristic `p`.
- §2.2 (f), the criterion recovers `χ(ρ(v)) = ι(b_G)` (and `det = q^g`) under the hypotheses of §0.4. Filed (b)
  follows from it.
- §2.2 (g), characteristic polynomials of `c(x,x)(v)` and of the ordered products.
- §2.2 (d), the twisted-conjugation API item (independence of the package's gauge).
- Labels (FP), (Det), (Isog), (AS), (UV), (Mod) for the six inputs, and the witnesses in Conventions (the
  elliptic curve over `𝔽_5`, the resultant sign).
- The Checks of §§0.3, 0.4, 1.1, 2.2 and of the two additions beyond the filed ones.
- The comparisons with PadicDifferentialEquationsAndRigidCohomology §§RD.6.23 and RD.7.7 (triage C6).
- The Stix 2012 citation, and the Downstream consumers section.
