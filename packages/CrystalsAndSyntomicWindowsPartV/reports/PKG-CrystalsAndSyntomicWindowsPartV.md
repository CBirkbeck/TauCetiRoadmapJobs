# PKG-CrystalsAndSyntomicWindowsPartV

Package of CrystalsAndSyntomicWindowsPartV from the accepted design (`design/README.md`, `design/plan.json`,
accepted by REV-DESIGN~3 with 0 findings, two small corrections and three notes). Written against content
main c59372d (re-checked at 077d7d3 for the two supplier layers), Mathlib 9a422c5 and Tau Ceti f98bd9c.

Deliverables: `packages/CrystalsAndSyntomicWindowsPartV/README.md`, `Suggested.lean`, `metadata.toml`
(`topic = "math.AG"`, `core = true`, as the family's other packages), `sources.toml`, `additions.json`,
`additions/one-sided-resultant-recognition.md`, `additions/height-one-finite-group-schemes.md` and this
report. `design/plan.json` is unchanged: neither `gaps` entry turned out to be stated already.

## Headline theorems

| Headline | README | Lean |
|---|---|---|
| Degree against determinant: for a local reduction `π : R → k` at `p` onto a field of characteristic `p`, a model over `π` and a comparison at `π`, `deg f ∣ det ρ_m(f)` for every isogeny `f`, given (Isog), (AS) and models over `π` | §1.1 (e), (f) | not statable: neither library has groups given by their points with universal vector extensions with coordinates, their models, the packages and comparisons of the crystal, or the degree of an isogeny of commutative group schemes (Tau Ceti has `IsIsogeny` of abelian varieties and no degree) |
| Traces from matrix realisations: `χ(ρ(v)) = ι(q^(2g) P_G(X/q))`, so `j(trace ρ(v)) = q·tr G`, given (FP), (Det), (Isog) | §2.2 (f), with (b) | not statable: no Frobenius polynomial `P_G` of a commutative group over a finite field (grep of Tau Ceti for a Frobenius or Weil polynomial of abelian varieties: none), no isogeny degree; the three inputs are statements about those objects |
| The crystalline trace identity `p^d·Σ_x tr(A_x) = Σ_a trace O(V_m, d, a)` and `χ(O(V_m, d, a)) = p^(2dg) P_(A_a)(X/p^d)` | §2.2 (e), (g) | not statable: crystal theories, models, universal vector extensions and Frobenius traces are absent; only the ring data (`TauCeti.Dagger.weakCompletion`, Mathlib `WittVector`, `WittVector.teichmuller`) exist |
| Height one: `deg f = p^(dim ker Tan f)` for an isogeny whose kernel is killed by Frobenius | §1.1 (b) | not statable: no degree of an isogeny of commutative group schemes over a field and no coordinate ring of its kernel; the Hopf-algebra structure theorem it rests on belongs to FiniteFlatGroupsAndIntegralPadicHodgeTheory (§R07.1.45, added) |
| The determinant over a maximal ideal: `det M ∈ 𝔪^(N − r)` | §0.3 | stated: `det_mem_maximalIdeal_pow_of_rank` |
| Recognition by integer resultant tests over a ring with a Frobenius-like endomorphism | §0.4 | stated: `eq_map_of_resultant_tests_of_fixed` |

The last two are the algebraic theorems on which the first two headlines rest; the Summary names them in
a paragraph of their own, and the README's Conventions ("Acceptance test") and the module docstring say
which headlines are stated and why the others are not. Nothing is stated in place of a non-statable
headline: no stand-in, no free predicate, no sorry'd data.

## What the README could not support

- Nothing of the design's mathematics was dropped. One citation was taken off the *Needs:* lines:
  TransferToTheTorus §1.3 (the trace sum). TransferToTheTorus is a board target with a triage and no
  design, is not in `merge-order/ORDER.txt`, and is not among the roadmaps this one may consume. §2.2 (e)
  needs only the finite sum over `𝔾(k)`, which it writes out (the sum over the `p^d − 1` maps `ev_a` of the
  rational traces of NeronModelsAndHeightsPartII §1.1 (a)); Scope and ownership names TransferToTheTorus
  as the roadmap whose subject trace sums over the torus are, and takes nothing from it. This answers the
  review's C02 (the id could not be resolved: that roadmap has no design).
- The six family suppliers (CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartIII,
  CrystalsAndSyntomicWindowsPartIV, AbelianDualityAndLifting, AbelianDualityAndLiftingPartII,
  NeronModelsAndHeightsPartII) exist only as board packages (open board pull requests 48300, 48284,
  48322, 48261, 48255, 48285; none is a roadmap pull request). As in the accepted package of
  CrystalsAndSyntomicWindowsPartIV, the *Needs:* lines name them without ids, and the layers'
  `### Dependencies` carry the signed ids clause by clause (a Conventions bullet says so). With signed ids
  on the *Needs:* lines the section check prints one UNRESOLVED line per id until those packages become
  roadmap pull requests; the family's Part I package went through six repair runs on that loop. At the
  port, once the suppliers are on main or in roadmap pull requests, the signed ids can move back onto the
  *Needs:* lines.

## Notions moved down from later roadmaps

None. Every supplier is earlier in the merge order (lines 552–559) or on main.

## Duplication sweep

By object, against main, the open roadmap pull requests (`roadmaps grep`, index of 2026-12-28T07:57:22Z),
the board packages' `additions.json`, Mathlib and Tau Ceti at the pins:

- §0.3: Tau Ceti has the local, principal case (`Matrix.pow_finrank_residueKer_dvd_det`,
  `TauCeti/LinearAlgebra/Matrix/ResidueKernel.lean:151`) and entrywise ideal bounds
  (`Matrix.det_mem_prod_col_ideals`, `det_mem_pow_card`, `Determinant/IdealDivisibility.lean:82, 107`); no
  rank form over a non-local ring or non-principal ideal in Mathlib, Tau Ceti or any roadmap (grep for
  `𝔪^(N − r)`, `det M ∈`, `maximalIdeal_pow`). Kept as owned here, citing the library case.
- §0.4: Tau Ceti `Polynomial.Monic.eq_of_forall_valuation_resultant_eq`
  (`NumberTheory/Padics/ResultantRecognition.lean:46`) and AbelianSchemesAndArithmeticModuliPartII §§F2.2,
  F2.3 (on main) are equality-of-valuations forms over a DVR or `ℤ_p`; AbelianSchemesAndArithmeticModuli
  §A6.9 is the two-sided equality over `ℚ_ℓ`. None states the one-sided form or the Frobenius-ring
  recognition. Kept.
- §1.1 (a), first claim; §2.2 (a): cited to Tau Ceti (`Matrix.pow_finrank_residueKer_dvd_det`,
  `Matrix.det_aeval_eq_resultant`), as the accepted design already had them; no restatement.
- The structure of finite group schemes of height one: no statement in any roadmap (grep for
  `X_1^p, …, X_r^p`, `(X_i^p)`, "height one", "Frobenius height"), Mathlib or Tau Ceti (the "height one" hits
  are unrelated). FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.13 uses it in a sketch without a
  unit. Written as the addition §R07.1.45.
- §1.1 (c)–(f), §2.2 (b)–(g): statements about the crystal's comparisons; no other owner.

Removals in this package: none beyond what the accepted design had already cited (the two Tau Ceti
statements above). No `gaps` entry was found stated already, so `plan.json` is unchanged.

## Supplier additions

| slug | supplier, layer | id | check |
|---|---|---|---|
| one-sided-resultant-recognition | AbelianSchemesAndArithmeticModuli, Layer A6: Arithmetic Hom and exports | A6.44 | applies at its own id (`additions.apply_package`: no remap, 0 problems); Layer A6 ends at §A6.43 on main c59372d and on 077d7d3; no open pull request or board package adds A6.44 |
| height-one-finite-group-schemes | FiniteFlatGroupsAndIntegralPadicHodgeTheory, Layer R07.1: Finite flat group schemes and `p`-divisible groups | R07.1.45 | same; Layer R07.1 ends at §R07.1.44 |

- Both units are prose only, in their supplier's form: ASAM Layer A6 units are a `###` heading with a
  paragraph ending in an inline `*Needs:*` and a **Checks.** list (as §A6.43); FFGIPHT Layer R07.1 units
  have a statement, a *Construction.* paragraph, a `*Needs:*` line and **Checks.** (as §R07.1.44).
- No `.lean` unit: both suppliers' `Suggested.lean` state headline targets only (ASAM's docstring: "Lean
  forms for headline targets"; A6.9 has no signature), so their sections carry no signatures.
- Sources in the units: §R07.1.45 cites Stix 2012, Proposition 48, p. 43, and Demazure 1972, Chapter II,
  §5, the locators this README gives, with the titles written out (the package cannot add entries to the
  supplier's References). §A6.44 has no source line; its statement follows from its route and §A6.9.
- The README cites both by id in routes, Dependencies, Scope and contracts, and on *Needs:* lines in the
  title form `<Supplier> Layer N (its section on …, which this roadmap adds)`, which the section check
  resolves against the layer on main.

## The accepted review's notes

- C01 (the height-one unit cites §R07.1.1 for the Frobenius of a group that need not be commutative):
  applied in the unit: `F_N` is the relative scheme Frobenius of SchemeAndStackFoundations §0.29, the
  homomorphism `F_G` of §R07.1.1 for commutative `N`, and its *Needs:* line lists both. The plan's `gaps`
  entry is not edited (the package may change `plan.json` only to remove an entry stated already). The
  unitriangular Frobenius kernel the review tested is added as a Check.
- C02 (TransferToTheTorus §1.3): answered above; the citation is off the *Needs:* lines.
- N01 (the plan names target 2.2a by the library declaration): `Suggested.lean` declares nothing for
  §2.2 (a), and the README cites `Matrix.det_aeval_eq_resultant` as Tau Ceti's. The plan is not edited.
- N02 (one form for family citations): every citation of another roadmap in the README now carries a
  section sign (`CrystalsAndSyntomicWindows §2.3 (e)`), in prose, routes and Dependencies.
- N03 (files of three input classes): the Provenance names AbelianVarieties/IsogenySpec.lean,
  InfinitesimalLifting/UVSpec.lean and InfinitesimalLifting/ModelSpec.lean (read at commit 25d68c0: `class
  IsogenyTheory`, `class UVExists`, `class ModelExists`, OAI26lib lines 23, 18 and 20 of the three cached
  files); References and the manifest's OAI26lib locator list them.

## Adversarial pass

Every statement written or changed, with computed values. Absolute values are written `abs_p`.

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| §0.3 (and Lean) | `[[2,1],[2,3]]` over `ℤ`, `𝔪 = 2ℤ`; `[1]` over `ℤ`; `N = 0`; `diag(1,p)`, `diag(p,p)` over `ℤ_p`; a field with `𝔪 = 0`; the zero ring | rank mod 2 is 1, det `6 − 2 = 4 ∈ 2ℤ`; `r = N = 1`, `𝔪^0 = ℤ`; empty det `1 ∈ R`; dets `p ∉ (p²)`, `p² ∈ (p²)`; singular det `0 ∈ (0)`; the zero ring has no maximal ideal, so `[𝔪.IsMaximal]` excludes it | true, exponent sharp, non-local case covered | none |
| §0.4 (and Lean) | `P = Q = 1`, `F = 0`; `R = ℤ_2`, `s = id`, `P = X − 1`, `Q = X`, `F = X + 2`; `Q = X − 1/p`, `F = X`; `R = W(κ)²`, `s(x,y) = (F(y), x)`; `R = 𝔽_p`; `R = ℚ_p`, `s = id` | `Res(1,0) = 1` (empty Sylvester matrix), `Res(Q,0) = 0` once `deg Q > 0`; `Res(Q,F) = 2`, `Res(P,F) = 3`, `2 ∤ 3` in `ℤ_2`; `Res = 1/p ∉ ℤ`; fixed points `(x,x)`, `F(x) = x`, `(1,0)` not fixed, `n(x,y) = 0 ⇒ x = y = 0`; in `𝔽_p` the integer `p` is `0`, excluded by the non-zero-divisor hypothesis; `Fix(id) = ℚ_p ⊄ ℤ_p`, excluded by `hs` | every hypothesis used; the `j` clause also holds for the zero ring `S` (both sides `0`) | none |
| §A6.44 (unit) | `P = X + p`, `Q = X`, `F = T + p²` at `p = 2, 3, 5`; `P = X`, `Q = X − 1`, `F = T − 1 + p`; degree 0 | `Res(P,F) = p² − p = 2, 6, 20`, `Res(Q,F) = p² = 4, 9, 25`, abs_p `p⁻¹ > p⁻²`; abs_p of `p − 1` is `1 > p⁻¹` (also `p = 2`: `abs_2(1) = 1 > 1/2`); empty products `1 = 1` | wrong `P` fails the one-sided hypothesis; extension by `F + p^N` excludes at most `deg Q` values of `N` | none |
| §R07.1.45 (unit) | `α_p`; `μ_p` with `u = X − 1`; trivial group; `k[X]/(X^(p²))`; unitriangular Frobenius kernel | `(r, order) = (1, p), (1, p), (0, 1)`; `(1, p²)` with `X^p ≠ 0` (height one fails); `Δ(z) = z⊗1 + 1⊗z + x⊗y` from `[[1,x,z],[0,1,y],[0,0,1]]²`, `(r, order) = (3, p³)`; step (iv) on `g = X^a`, `1 ≤ a < p`: `D(u^a) = a u^(a−1) D(u)` with `a ≠ 0` in `k` | true; height one needed; non-commutative scope real | C01 applied |
| §1.1 (a) | `ℤ_(2) → 𝔽_2`, `ℤ → 𝔽_2`; `n = 3, 8`, `d = 2`; `p = 3`, `n = 2`, `d = 1` | `4 = 3·(4/3)` in `ℤ_(2)`; `3 ∤ 4` in `ℤ`; `v_2(8) = 3 > 2`; `3 = 2·(3/2)` in `ℤ_(3)` | locality and `n ≤ p^d` needed | none |
| §1.1 (b) | `f = id`; `Fr` on an elliptic curve (`p = 2, 3`); `[p]` ordinary and supersingular; `[2]` over `ℚ` | `1 = p^0`; `deg Fr = p = p^1`; `deg [p] = p² ≠ p^1`, idempotent `e^p = e ≠ 0`, `u^p ≠ 0` in `k[u]/(u^(p²))`; `4 ≠ 2^0` | both hypotheses needed | none |
| §1.1 (c) | ordinary `E/𝔽_p`, `K = 𝔽̄_p`, `f = [p]`, `[p²]`; `p = 2` (`y² + xy = x³ + 1`) | `#ker = p ≤ p^1` (`f_vec = p = 0`); `p² > p^1` and the kernel is not killed by `p`; `#E[2](𝔽̄_2) = 2 ≤ 2^1` | bound attained; hypothesis needed | none |
| §1.1 (d) | ordinary `E`, `f = [p]`; `f = Ver` | `q = Fr`, `deg q = p ≤ p^1`, `r = Ver`; `q ≅ Ver` with `p` points killed by `p`, `deg r = 1` | both alternatives occur | none |
| §1.1 (e), (f) | `[n]` in dimension `g`; `g = 0`; Verschiebung; `n = 0` | `det(n·1_(2g)) = n^(2g) = deg [n]`; empty det `1`; `det(P·E) = unit · p^g`, `deg Ver = p^g`; `[0]` is no isogeny for `g > 0` | consistent | second Example reworded (points of models, not identity points) |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `X − 1` | `det = 1 = i·(−i)`; `det(ρ(i) − 1) = 2 = (i − 1)(−i − 1)` | no sign | none |
| Frobenius normalisation; §2.2 (b), (f) | `E : y² = x³ + x + 1` over `𝔽_5`; `g = 0` | points over `x = 0..4`: `2, 0, 2, 2, 2`, `#E = 9`, `a = −3`; `P_E = X² + (3/5)X + 1/5`, `b_E = X² + 3X + 5`, trace `−3 = 5·(−3/5)`, `b_E(0) = 5 = q^g`; `g = 0`: `χ = 1 = b_G`, trace `0` | consistent | none |
| §2.2 (c) | the same curve; rectangular `B = (1,0)^t`, `D = (1,0)` | `π̂π = 5`, `π² = −3π − 5 ≠ 5`; `X^1·χ(BD) = X·X(X − 1) = X²(X − 1) = X^2·χ(DB)` | the condition selects `π̂`; exponents as in Mathlib `Matrix.charpoly_mul_comm'` (`X^(#n)·χ(AB) = X^(#m)·χ(BA)`, checked at the pin) | none |
| §2.2 (d) | `V(t) = [[1,t],[t²,0]]` at `(x,y,z) = (0,−7,1), (6,2,0), (9,2,7), (2,−3,−7)` and 200 random integer triples; `Ψ²` | forward minus reverse trace `−56, −48, 70, −180`, each `(y−x)(z−x)(z−y)`; identity holds on all 200; `Ψ²(y) = e_a(V)·e_(a^p)(V)·σ_W²(y)` | order matters from `d = 3`; recursion, invariance and telescoping recomputed | none |
| §2.2 (d), first matrix and composites | `x = t_a`, `y = t_(a^p)` in (C4); induction step | `σ_W∘e_a = e_(a^p)`, `Frob∘ev_a = ev_(a^p)`, `π_W∘e_a = ev_a∘rGW`; `c(t_(a_(n+1)), t_a)(v∘Ver) = O(n)·e_(a_n)(V_m)` by (C2) | directions agree with CrystalsAndSyntomicWindowsPartIV §3.4 (g) (C4) at the package head | none |
| §2.2 (e), (g) | constant family of the curve, `k = 𝔽_5`, `𝔽_25` | `5·4·(−3/5) = −12 = 4·(−3)`; `#E(𝔽_25) = 27` (direct count), `a_2 = −1`, `25·24·(−1/25) = −24 = 24·(−1)`; dets `5`, `25`; without `p^d`: `−12/5`; with `a` for `tr E`: `−60` | identity and normalisation hold | `𝔽_25` instance added to the Check |
| §2.2 (g), determinant Check | `det P` times `u/σGW(u)` | product over `i < d` telescopes to `e_a(u)/e_(a^(p^d))(u) = 1` | consistent | none |
| Lean context | `#check @` of both declarations | every binder (`[𝔪.IsMaximal]`, `[Nontrivial R]`, the non-zero-divisor hypothesis, `Fact p.Prime`) is in the declaration's own signature; no `variable` block is used | matches the README statements | none |

## Elaboration

`lake env lean packages/CrystalsAndSyntomicWindowsPartV/Suggested.lean`, run from the content checkout:
exit 0, exactly 2 warnings, both `declaration uses 'sorry'` (lines 72 and 88), no other message. The
header (`module`, then three `public import` lines: `Mathlib.LinearAlgebra.Matrix.Rank`,
`Mathlib.NumberTheory.Padics.PadicIntegers`, `Mathlib.RingTheory.Polynomial.Resultant.Basic`) is the
`#min_imports` suggestion of a first run with `import Mathlib`; the file was re-elaborated with it.

`#check @` of every declaration, in one scratch copy, elaborated once:

- `det_mem_maximalIdeal_pow_of_rank : ∀ {R} [CommRing R] {n} [Fintype n] [DecidableEq n] (𝔪 : Ideal R)
  [𝔪.IsMaximal] (M : Matrix n n R), M.det ∈ 𝔪 ^ (Fintype.card n - (M.map ⇑(Ideal.Quotient.mk 𝔪)).rank)`;
- `eq_map_of_resultant_tests_of_fixed`: the hypotheses `[Fact (Nat.Prime p)]`, `[Nontrivial R]`, the
  non-zero-divisor condition, `ι`, `s`, the fixed-point condition, `P.Monic`, `map s P = P`, `Q.Monic`,
  equal natural degrees and the test condition, concluding the existence of `Q₀` and the clause for every
  commutative `ℚ`-algebra `S` and ring map `j`.

Both agree with §0.3 and §0.4 of the README; nothing changed after the check.

## Dependency check

```text
depcheck: 170 roadmaps, 1054 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line (the roadmap is at line 560 of the merge order, after its last
supplier).

## Section check

```text
sections: 0 finding(s) against c59372da15fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks run

- Full gate on a scratch copy of the three files: every count 0 except `git=1` (the copy is not a git
  repository); `readme-ids-missing=0`, `statement-hygiene=0`, `imports=0`, `metadata=0`, `residue=0`.
- Worker functions, with the worker's Python: `additions.apply_package` (both units at their own ids, 0
  problems), `additions.package_problems` (`[]`), `board.file_problems` on README, `Suggested.lean`,
  `metadata.toml`, `sources.toml`, `additions.json` (all `[]`), `depgraph.sign_problems` (0), every
  `gates.scan_*` on the README (only `scan_no_imports`, a Lean-file scan, hits the README).
- `roadmaps resolve` on the README (main 077d7d3, 524 open pull requests): the leads are the six family
  suppliers (board packages, above) and the two added ids §A6.44 and §R07.1.45; no Lean name found
  nowhere.

## Supplier citations

Cross-roadmap citations of the sections and units this package writes, against the supplier texts
(main c59372d for roadmaps on main; the open board package heads for the family).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | AbelianSchemesAndArithmeticModuli Layer A6 (§A6.44, added) | yes (unit of this package) | yes | the one-sided recognition |
| 1.1 | CrystalsAndSyntomicWindows §§1.1 (c), 2.3 (b), (e)–(i), 3.4, 3.4 (a), 3.4 (b) | yes, board package head 09d5a04 | yes | `L_f` is `f_vec`; 3.4 headline (1) is (AS) |
| 1.1 | CrystalsAndSyntomicWindowsPartIII §3.3 (d) | yes, head ec12e3d | yes | `Tan(q′)∘Tan(f̃) = Tan(f)∘Tan(q)`, `Tan(f̃)(i(εv)) = i′(ε L_f v)` |
| 1.1 | CrystalsAndSyntomicWindowsPartIV §3.4 (g) | yes, head f1c8bbf | yes | (C1)–(C3) |
| 1.1 | AbelianDualityAndLifting §§1.1 (g), 2.3 | yes, head 3cd0646 | yes | the six clauses of (Isog) exist |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1 (b), 1.2 (c), 3.5 (e) | yes, head 01471a9 | yes | model fields as in the Conventions |
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes, main | yes | kernel finite locally free of rank the degree |
| 1.1 | SchemeAndStackFoundations §§3.8, 4.1 | yes, main | yes | invariant differentials; étale iff formally étale |
| 1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.1 (§R07.1.45, added) | yes (unit of this package) | yes | the order `p^(dim Lie N)` |
| 2.2 | CrystalsAndSyntomicWindows §§1.1 (c), (e), (f), 2.3 (b) | yes, head 09d5a04 | yes | `ev_u` there is `e_a` here; `a_W` is `σ_W` |
| 2.2 | CrystalsAndSyntomicWindowsPartIV §§3.4 (e), 3.4 (g) | yes, head f1c8bbf | yes | naturality `φ(P_(s,σ)) = P_(φ∘s,σ′)`; (C4) direction `c_(y,x)(V)` |
| 2.2 | AbelianDualityAndLifting §2.3 | yes, head 3cd0646 | yes | (surjectivity criterion), (rank) |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1 (a), 1.2 (e), 3.5 (e) | yes, head 01471a9 | yes | 1.1 (a)(iv) dagger-finiteness; (UV); (Mod) field clause |
| 2.2 | NeronModelsAndHeightsPartII §1.1 (a)–(c) | yes, head e208847 | yes | fitted polynomials, the theorem (i)–(vi), the hypothesis for good groups |
| 2.2 | AbelianSchemesAndArithmeticModuli §A6.9 | yes, main | yes | the second lemma (product form) |
| 2.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | yes, main | yes | `ι_k` injective with image the Frobenius-fixed vectors |
| A6.44 | AbelianSchemesAndArithmeticModuli §A6.9 (own roadmap) | yes, main | yes | comparison with the two-sided lemma |
| R07.1.45 | SchemeAndStackFoundations §0.29 | yes, main | yes | relative scheme Frobenius, with no group or finiteness hypothesis |
| R07.1.45 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 (own roadmap) | yes, main | yes | `F_G` for commutative `N` |

## Ownership against open work

The 180 open roadmap pull requests the brief lists, and all 524 at the refreshed index, were searched with
`roadmaps grep` by object (above). `scratch/overlaps.md` lists no pull request that changes this roadmap,
no dropped id and no closest roadmap by results; the vocabulary neighbours (DivisorClassesOnSurfaces…
Parts I–III, TwistedBundlesAndHermitianPencilsPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheory,
AbelianVarietiesOverFiniteFields, PadicDifferentialEquationsAndRigidCohomology) own nothing this roadmap
owns: FiniteFlatGroupsAndIntegralPadicHodgeTheory and AbelianSchemesAndArithmeticModuli receive the two
additions; the others are cited as comparisons. No declaration of `Suggested.lean` takes the name of a
declaration in another roadmap. No two adders of A6.44 or R07.1.45: no open pull request and no board
package `additions.json` adds either id.

## Sources

`sources.toml` keeps its four entries. OAI26lib's locator now names InfinitesimalLifting (UVSpec,
ModelSpec) and its `version_note` counts 31 further files. Stix12 and Dem72 (uncertified, settled) are
cited for §R07.1.45, used by §1.1 (b). No fetch was needed: every file read is in the cache (OAI26lib
files by their raw-URL header). No `needs-references.toml` request.

The README is not written from OAI26lib alone: its References also hold Stix 2012, Demazure 1972 and
OAI26TCD, and the classical facts the routes use are cited to roadmaps, Mathlib or Tau Ceti. Statements
taken to be new here (not in a source): §0.3 in its non-local form, §0.4 under the weaker hypotheses,
§1.1 (b) as an equality and §1.1 (f), §2.2 (f), (g) and the twisted conjugation of §2.2 (d), and the
one-sided recognition §A6.44 (restated from OAI26lib, Recover.lean, `recovery`).

## For the maintainer

- The family suppliers are cited on *Needs:* lines by name only (see "What the README could not
  support"). When they reach main or roadmap pull requests, the ids of the Dependencies paragraphs can be
  copied onto the *Needs:* lines.
- TransferToTheTorus is not a supplier here; if its design later states the trace sum, §2.2 (e) can cite
  it as a comparison.

## Doubts about the filed text

- §1(a): the first claim does not need `π` local (§0.3 holds over any maximal ideal); carried as filed.
- §1(d)(ii): the filed route cites the formal library's rank lemma; the README gives the standard reason
  (a finite étale algebra over an algebraically closed field is a product of copies of it) with
  AbelianSchemesAndArithmeticModuli §A3.1; status T2 as filed.
- "TransferToTheTorus §1(c)" names a roadmap that is a board target with no design and is not in the merge
  order; the trace sum is written out and the roadmap named in Scope and ownership (row below).
- No filed statement is believed false.

## Beyond the filed text

- §0.3, the determinant bound modulo any maximal ideal (filed §1(a), first claim, follows from it).
- §1.1 (f), (d) and (e) over every field of characteristic `p`.
- §2.2 (f) (the criterion recovers `χ(ρ(v)) = ι(b_G)` and `det = q^g`; filed (b) follows) and §2.2 (g).
- The twisted conjugation of §2.2 (d).
- Labels (FP), (Det), (Isog), (AS), (UV), (Mod) for the six inputs; the Conventions witnesses.
- Checks beyond the filed ones, among them the `𝔽_25` instance of the constant family and the
  unitriangular Frobenius kernel in §R07.1.45.
- Comparisons with PadicDifferentialEquationsAndRigidCohomology §§RD.6.23 and RD.7.7.
- Stix 2012 and Demazure 1972 for the height-one structure.

## Filed text

| Filed section | Where in the roadmap | Row |
|---|---|---|
| Scope; what the statuses mean | Summary; Conventions (Statuses) | reworded |
| Owned elsewhere | Conventions; Scope and ownership; Exact supplier contracts | reworded; "Part I" follows that text to CrystalsAndSyntomicWindows, and the filed §-letters follow to the ids of the family's packages (Part I §1(c) → §1.1 (c), §3(b) → §2.3 (b), §4(b) → §3.4 (b); Part III §3(d) → §3.3 (d); Part IV §4(e), (g) → §3.4 (e), (g); AbelianDualityAndLifting §1(g), §3 → §§1.1 (g), 2.3; AbelianDualityAndLiftingPartII §1(b), §2(e), §5(e) → §§1.1 (b), 1.2 (e), 3.5 (e); NeronModelsAndHeightsPartII §1(a)–(c) → §1.1 (a)–(c)) |
| Owned elsewhere: TransferToTheTorus §1(c) | §2.2 (e) (sum written out); Scope and ownership | reworded: the sum is written out; TransferToTheTorus is named in Scope and ownership and is not a supplier (no design, not in the merge order) |
| Notation; the crystal | Conventions | reworded |
| §1(a) | §1.1 (a) | cited: Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det` for the first claim (the library has the intrinsic residue field of a local ring; the filed case is `R/pR ≅ k`); second claim same |
| §1(b) | §1.1 (b) | same |
| §1(c) | §1.1 (c) | same (`U, V` written `U, U′`) |
| §1(d) | §1.1 (d) | same, T2 as filed |
| §1(e) | §1.1 (e) | same |
| Addition (1) | AbelianSchemesAndArithmeticModuli §A6.44 (`additions/one-sided-resultant-recognition.md`) | moved from "beside the first lemma of §A6.9" to the end of Layer A6; statement same |
| Addition (2) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 (`additions/height-one-finite-group-schemes.md`) | moved from "beside `F_G` in §R07.1.1" to the end of Layer R07.1; statement same; Frobenius cited to SchemeAndStackFoundations §0.29 (review C01) |
| §1 Source | Provenance | reworded |
| §2(a) | §2.2 (a) | cited: Tau Ceti `Matrix.det_aeval_eq_resultant` (same content); no status, as filed |
| §2(b), with "what tr is" | §2.2 (b); Conventions (Frobenius polynomials) | same; the route is carried by (f) |
| Recovery lemma | §0.4 | moved; same hypotheses |
| Class arguments | Conventions (Inputs); Provenance | reworded |
| §2(c) | §2.2 (c) | same |
| §2(d) | §2.2 (d) | same; the twisted conjugation is added |
| §2(e) | §2.2 (e) | same (quantifiers, factor `p^d`, six inputs, status T1, closed term) |
| §2, the comparison | §2.2, paragraph after (g) | reworded |
| §2 Needs and Source | Needs of §2.2, Layer 2 Dependencies, Provenance | reworded; TransferToTheTorus off the Needs line (row above) |
| Why it matters (end goal) | Summary, first two sentences | reworded |
