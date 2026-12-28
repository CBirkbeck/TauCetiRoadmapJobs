# PORT-CrystalsAndSyntomicWindowsPartV

Port of the accepted package `packages/CrystalsAndSyntomicWindowsPartV` into
`TauCetiRoadmap/CrystalsAndSyntomicWindowsPartV/{README.md,Suggested.lean,metadata.toml}`.

- **Branch:** `roadmap/crystals-and-syntomic-windows-part-v`, from `3376738` (the commit that applies the two
  supplier additions, AbelianSchemesAndArithmeticModuli §A6.44 and FiniteFlatGroupsAndIntegralPadicHodgeTheory
  §R07.1.45, at the ids the package gave them).
- **Head commit:** `2fbda0445`, "CrystalsAndSyntomicWindowsPartV: roadmap (README, Suggested.lean, metadata)".
  It touches only the new folder.
- **Build** (`lake build TauCetiRoadmap.CrystalsAndSyntomicWindowsPartV.Suggested`): `Build completed
  successfully (9690 jobs).` with **4 warnings**, all `declaration uses 'sorry'`, at lines 95, 111, 139 and 206
  (the four theorems). No other warning and no error.
- **Gate:** `gate CrystalsAndSyntomicWindowsPartV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK` (run on the committed head; a first run before the commit failed only on `dirty=1`, the uncommitted folder).

## Draft pull request body

This roadmap serves the Birch–Swinnerton-Dyer theorem over global function fields: finiteness of the
Tate–Shafarevich group and the rank and leading-coefficient formula for every abelian variety over a global
function field, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One of those inputs,
that the formula follows once one primary part of Ш is finite, is reached at the characteristic through
FunctionFieldLeadingTermsPartIII, which applies this roadmap's trace identity, and FunctionFieldLeadingTermsPartIV,
which takes it among the inputs of its assembly; both rest on the crystal of a universal vector extension built
in CrystalsAndSyntomicWindowsPartIV. Part V compares degrees and Frobenius traces of abelian varieties over finite
fields with matrices on that crystal, using only its comparisons and never its construction. It proves that the
degree of an isogeny divides the determinant of its matrix on the crystal over a local lift of the residue field;
that any matrix realisation `ρ` of `End G` over a ring whose Frobenius-like endomorphism has fixed ring `ℤ_p`, with
`deg f ∣ det ρ(f)`, recovers the polynomial `q^(2g) P_G(X/q)` and the Frobenius trace from `q` times the geometric
Frobenius (stated in `Suggested.lean` with no hypothesis beyond the realisation, since its three inputs hold for
abelian varieties over finite fields); and the crystalline trace identity, which writes `p^d` times the sum of the
Frobenius traces of the fibres of an abelian scheme over `Spec 𝔽_p[T, T⁻¹]` at the points of a field with `p^d`
elements as the sum of the traces of the ordered products of the Verschiebung matrix at the Teichmüller points of
each Frobenius orbit. Along the way it proves that an isogeny whose kernel is killed by Frobenius has degree
`p^(dim ker Tan f)` (stated in Lean for abelian varieties), that the determinant of a square matrix over a
commutative ring lies in `𝔪^(N − r)` for `r` its rank modulo a maximal ideal `𝔪`, and that a Frobenius-fixed monic
polynomial is recognised by integer resultant tests. It states two general results in its suppliers: the
one-sided recognition of a `p`-adic polynomial by integer resultant tests (AbelianSchemesAndArithmeticModuli
§A6.44) and the structure of finite group schemes of height one (FiniteFlatGroupsAndIntegralPadicHodgeTheory
§R07.1.45).

## Roadmaps this one depends on that are still pull requests

- Open roadmap pull requests: CrystalsAndSyntomicWindowsPartIII (§3.3, its Conventions),
  CrystalsAndSyntomicWindowsPartIV (§3.4), AbelianDualityAndLifting (§§1.1, 2.3, and §3.5 in an Example).
- Board roadmaps earlier in the merge order that are neither on main nor open pull requests yet:
  CrystalsAndSyntomicWindows, AbelianDualityAndLiftingPartII, NeronModelsAndHeightsPartII. Their sections are
  cited by id in the Dependencies of each layer and in the supplier contracts; on the `*Needs:*` lines they are
  named (see "Unresolved" below for why).
- Named outside any `*Needs:*` line, not suppliers: DivisorClassesOnSurfacesOverFiniteFields (the end goal) and
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 (Conventions, Statuses), both open pull requests;
  FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV (consumers, board designs later in the
  merge order); TransferToTheTorus (a filed board target, not in the merge order; Scope and ownership).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfies the Lean form: four headline theorems
(`det_mem_maximalIdeal_pow_of_rank`, `eq_map_of_resultant_tests_of_fixed`,
`isogeny_degree_eq_pow_of_frobenius_kills_kernel`, `charpoly_eq_scaleRoots_of_degree_dvd_det`) and the three
definitions the last one needs (`pointOver`, `transportHom`, `IsFittedToCounts`, with real bodies identical to
those of NeronModelsAndHeightsPartII's package `Suggested.lean`, under this roadmap's namespace). No `set_option`,
no sorry'd data, no `variable` block, Mathlib/Tau Ceti module imports only. The file is byte-identical to the
package's. The docstring names the degree-against-determinant headline and the crystalline trace identity as not
statable (no groups given by points with universal vector extensions with coordinates, models, packages or
comparisons at the pins) and the general height-one form (no tangent map at the identity for homomorphisms of
group schemes over a field). I checked the last claim at the Tau Ceti pin: `TauCeti/AlgebraicGeometry/GroupScheme/`
has `IsIsogeny` and `degree` but nothing on tangent maps; `AbelianVariety.tangentSpaceMap` exists for abelian
varieties only.

**`#check @` comparison.** I appended `#check @name` for all seven declarations to the file, built it once with
the allowed command, and restored it. Every elaborated type carries all binders of its README statement (the
maximal-ideal instance; `Nontrivial R` and the non-zero-divisor hypothesis; `Fact p.Prime`, `CharP K p`, the
isogeny and the scheme-valued Frobenius condition; `Finite k`, `G.dim = g`, the fitted polynomial, `Fintype.card I
= 2 * g`, the divisibility, the condition on `v` and the `s`-invariance). Nothing changed.

## Supplier replacements and duplication removals

None needed; nothing was removed.

- **Pinned declarations** (Mathlib `9a422c5`, Tau Ceti `f98bd9c`), each opened at the pin:
  `Matrix.pow_finrank_residueKer_dvd_det` (`TauCeti/LinearAlgebra/Matrix/ResidueKernel.lean:151`, local ring with
  principal maximal ideal: narrower than §0.3), `Matrix.det_mem_prod_col_ideals` (`.../Determinant/IdealDivisibility.lean:82`),
  `Matrix.rank_map` (`.../Matrix/Rank.lean:339`), `Matrix.det_aeval_eq_resultant` (`.../Charpoly/Resultant.lean:95`),
  `TauCeti.formallyEtale_iff_bijective_mapBaseChange` (`TauCeti/RingTheory/Kaehler/FormallyEtale.lean:151`),
  `TauCeti.WittVector.padicConstants`, `padicConstants_injective`, `frobenius_eq_self_iff` (`[IsDomain k]`),
  `exists_padic_charpoly` (`TauCeti/RingTheory/WittVector/PadicConstants.lean:84, 111, 240, 271`),
  `TauCeti.Dagger.weakCompletion` (`.../Dagger/WeakCompletion/Basic.lean:222`), `TauCeti.DeltaRing.IsFrobeniusLift`
  (`.../DeltaRing/Basic.lean:148`), `AbelianVariety.tangentSpaceMap` (`.../AbelianVariety/TangentSpace.lean:210`),
  `AbelianVariety.IsIsogeny` (`.../AbelianVariety/Isogeny/Basic.lean:61`), `AbelianVariety.End`
  (`.../End/Basic.lean:74`), `AbelianVariety.mulBy` (`.../End/Basic.lean:237`), `AbelianVariety.Hom.toOverHom`
  (`.../Hom/Basic.lean:63`), `TauCeti.GroupScheme.degree` (`.../GroupScheme/Degree.lean:91`),
  `TauCeti.derivationLinearEquivTangentKer` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean:685`),
  `Polynomial.Monic.eq_of_forall_valuation_resultant_eq` (`TauCeti/NumberTheory/Padics/ResultantRecognition.lean:46`),
  `AlgebraicGeometry.Scheme.frobenius` (`TauCeti/AlgebraicGeometry/Frobenius/Basic.lean:107`). No pinned
  declaration states §0.3 over a non-local ring, §0.4, §1.1 (b), or §2.2 (f).
- **Duplication sweep by object**, over the READMEs and Lean files of main (this worktree) and of the 161 open
  roadmap pull-request heads: Frobenius kernels and height-one group schemes (only ReductiveGroups §10E and its
  Layer 9 distribution algebras of reductive Frobenius kernels, and AlgebraicModularFormsAndSerreWeightsPartII §3.3
  on canonical subgroups: different objects); the determinant in a power of a maximal ideal (no hit beyond Tau
  Ceti's local case); resultant recognition (AbelianSchemesAndArithmeticModuliPartII §§F2.1–F2.3, two-sided
  equality of valuations against monic tests over a discrete valuation ring: not the one-sided inequality of
  §A6.44 nor the Frobenius-fixed recognition of §0.4, which the README already compares with §F2.3); ordered
  products at Teichmüller points, degree dividing a crystalline determinant, traces from matrix realisations (no
  hit). The closest roadmaps of `overlaps.md` (CrystalsAndSyntomicWindowsPartIII and PartIV, AbelianDualityAndLifting,
  AbelianDualityOnToriPartII, NeronModelsAndHeights) own none of these objects; PartIV's Scope says the degrees and
  traces are this part's. No open pull request changes this roadmap, drops an id it cites, or adds the same ids to
  its suppliers (`overlaps.md`).
- **Ownership.** §§0.3 and 0.4 are owned here (no other owner found; §0.4's hypotheses are this roadmap's), the
  two additions are owned by their suppliers.

## README changes made in the port

The package was already in the target order (Summary, Conventions, Layers 0–2, Downstream consumers,
Provenance, Scope and ownership, Exact supplier contracts, References). Changes:

1. **Overview tightened** from 855 to about 720 whitespace-separated tokens (much of it formula tokens), keeping
   the end goal and chain in the first two sentences, all four headlines with their hypotheses, the two theorems of
   commutative algebra, the neighbours and the layer guide; no claim added. The second headline's closing sentence
   now says the three inputs hold for abelian varieties over finite fields without naming the three roadmaps there
   (they are named in §2.2 (f) and the contracts).
2. **Timeless wording:** "a planned roadmap" / "the planned roadmaps" removed for FunctionFieldLeadingTermsPartIII
   and PartIV (Summary, Downstream consumers), and the TransferToTheTorus sentence of Scope rewritten without
   "planned". Every "which this roadmap adds" / "the section this roadmap adds at the end of Layer …" / "added to"
   removed (§0.4 route and Needs, Layer 0 Dependencies, §1.1 (b) route, §1.1 Needs, Layer 1 Dependencies,
   Conventions (Statuses), Provenance, Scope, the three contract entries); Scope now says the two general results
   are stated in their suppliers.
3. **Needs lines cite the sections:** §0.4 now needs `AbelianSchemesAndArithmeticModuli §A6.44` (was "Layer A6 (its
   section …)"); §1.1 needs `FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45` (was "Layer R07.1 (its section
   …)") and cites `CrystalsAndSyntomicWindowsPartIII §3.3`, `CrystalsAndSyntomicWindowsPartIV §3.4`,
   `AbelianDualityAndLifting §§1.1 and 2.3`; §2.2 cites `CrystalsAndSyntomicWindowsPartIV §3.4` and
   `AbelianDualityAndLifting §2.3`. This applies the earlier review's conditional format note N01 now that these
   three resolve at their open heads. The Conventions bullet "The family's suppliers" was updated to match.
   Dependency paragraphs no longer carry "AbelianSchemesAndArithmeticModuli Layer A6" or
   "FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.1" as whole-layer needs.
4. **Small fixes:** "`tr G` minus its next-to-leading coefficient" → "`tr G` is minus …"; "its module docstring"
   → "the file's module docstring" (Acceptance test); a few over-long lines reflowed (code spans kept whole).

The accepted review (`review.json`, accepted, 0 findings) and its report had no open small correction or format
note; the later red-team rounds' notes were already applied in the package.

## Dependency and section checks

```
depcheck: 162 roadmaps, 1083 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d); AbelianDualityAndLifting (#9810 at 71c17c1)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations checked

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | AbelianSchemesAndArithmeticModuli §A6.44 | main (this branch), heading at README line 4212 | yes | one-sided inequality, `F ∈ ℤ[T]` with `Res(Q, F) ≠ 0`, `P, Q` monic over `ℚ_p` |
| 1.1 | CrystalsAndSyntomicWindowsPartIII §3.3 | open head, `### 3.3 Coordinates`, clause (d) present | yes | tangent map of `f̃` covers `Tan f`, is `f_vec` on the vector block |
| 1.1, 2.2 | CrystalsAndSyntomicWindowsPartIV §3.4 | open head, clauses (e) and (g) present | yes | packages, `V = P·E`, naturality of `P`; comparisons (C1)–(C4) |
| 1.1, 2.2 | AbelianDualityAndLifting §§1.1, 2.3 | open head, §1.1 clause (g), §2.3 | yes | tangent map at the identity; isogenies, degree as rank, the (Isog) clauses |
| 1.1 | AbelianSchemesAndArithmeticModuli §A3.1 | main | yes | kernel finite locally free of rank the degree; torsor |
| 1.1 | SchemeAndStackFoundations §§3.8, 4.1 | main | yes | invariant differentials; formally étale criterion |
| 1.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 | main (this branch), line 2604 | yes | `Λ ≅ k[X_i]/(X_i^p)`, order `p^(dim Lie N)` |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.9, A6.10, A6.11 | main | yes | read A6.9–A6.11: second lemma `det G(M) = ∏ G(a_i)`; `P_α(0) = deg α`; `P_α = det(X − V_ℓ α)` |
| 2.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.18 | main, line 3594 | yes | Frobenius-fixed Witt vectors are `ℤ_p` |
| 1.1, 2.2 (Dependencies) | CrystalsAndSyntomicWindows §§1.1, 2.3, 3.4 | board design (`packages/CrystalsAndSyntomicWindows/design/README.md`) | headings present | not resolvable by the section check (no pull request yet) |
| 1.1, 2.2 (Dependencies) | AbelianDualityAndLiftingPartII §§1.1, 1.2, 3.5 | board design | headings present | as above |
| 2.2 (Dependencies) | NeronModelsAndHeightsPartII §§1.1, 1.6 | accepted board package | yes | fitted polynomial, theorem for `G`, (FP); §1.6 the hypothesis holds |

Comparisons only (no need): AbelianSchemesAndArithmeticModuliPartII §§F1.1, F1.3, F2.3; AbelianVarietiesOverFiniteFields
§§1.2, 6.2; PadicDifferentialEquationsAndRigidCohomology §§RD.6.23, RD.7.7; FiniteFlatGroupsAndIntegralPadicHodgeTheory
§R07.2.19; KloostermanSheavesAndBesselIsocrystals §4.4: all headings exist on main.

## Adversarial mathematics pass

Values computed in this port (plain Python with exact fractions, and arithmetic in `𝔽_8 = 𝔽_2[g]/(g³ + g + 1)`
and `𝔽_25 = 𝔽_5[s]/(s² − 2)`).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.3 / `det_mem_maximalIdeal_pow_of_rank` | `ℤ`, `𝔪 = (2)`, `M = [[2,1],[2,3]]`; empty matrix; `ℤ[x]`, `𝔪 = (2,x)`, `diag(2,x)` | reduction `[[0,1],[0,1]]` rank 1, `det = 4 ∈ (2)`; empty: `det = 1 ∈ 𝔪⁰ = R`, `card − rank = 0`; `diag(2,x)`: rank 0, `det = 2x ∈ 𝔪²`, `∉ 𝔪³` | true; non-local and non-principal cases are substantive | none |
| §0.4 / `eq_map_of_resultant_tests_of_fixed` | `p = 5`: `P = X − 1`, `Q = X`, `F = X + 5`; `Q = X − 1/5`, `F = X`; `P = Q = 1`, `F = 0`; zero ring | `Res(Q,F) = 5`, `Res(P,F) = 6`, `5 ∤ 6` (wrong pair excluded); `Res(Q,F) = 1/5 ∉ ℤ`; `Res(1,0) = 1` at degrees `0, 0`; in the zero ring every element is a non-zero-divisor and divides everything, so without `Nontrivial R` the conclusion would claim `X − 1/p ∈ ℤ_p[X]` | true; `Nontrivial R` is needed and present | none |
| §A6.44 (supplier unit) | `P = X + p`, `Q = X`, `F = T + p²`; `P = X`, `Q = X − 1`, `F = T − 1 + p`, `p = 2, 3, 5` | `v_p(p² − p) = 1` vs `v_p(p²) = 2`: `p⁻¹ > p⁻²`; `v_p(p − 1) = 0` vs `v_p(p) = 1`, for `p = 2, 3, 5` | hypothesis fails for each wrong pair, as `P ≠ Q` requires | none |
| §1.1 (a) | `p = 2`, `n = 3`, `d = 2` in `ℤ_(2)` and `ℤ`; `n = 8 > 4` | `4/3` has odd denominator (in `ℤ_(2)`); `3 ∤ 4` in `ℤ`; `4/8` not in `ℤ_(2)` | locality and `n ≤ p^d` both needed | none |
| §1.1 (b) / Lean height one | `id`; `Fr` on an elliptic curve; `[p]`; char 0 `[2]`; dimension 0 | `1 = p⁰`; `deg Fr = p = p¹`, `Tan Fr = 0`; `[p]`: `p^(dim ker Tan) = p ≠ p² = deg`, kernel not killed by Frobenius (ordinary: idempotent `e^p = e ≠ 0`; supersingular: `u^p ≠ 0` in `k[u]/(u^(p²))`); char 0 excluded by `CharP K p`; dimension 0: `1 = p⁰` | true; Frobenius hypothesis needed | none |
| §R07.1.45 (supplier unit) | `α_p`, `μ_p`, `α_(p²)` | `(dim Lie, order) = (1,p), (1,p)`; `α_(p²)`: `(1, p²)` with `X^p ≠ 0` | height one needed | none |
| §1.1 (c) | ordinary `E/𝔽_p`, `[p]` and `[p²]` | kernels `ℤ/p` (bound `p^1`, attained) and `ℤ/p²` (not killed by `p`; bound would be `p`) | true | none |
| §1.1 (e) | `[n]` on dimension `g`; `dim A = 0` | `det(n·1_(2g)) = n^(2g) = deg [n]`; empty `Idx`, `det = 1 = deg` | true | none |
| §2.2 (a) | `ρ(i) = [[0,−1],[1,0]]`, `F = X`, `F = X − 1` | `det = 1 = i·(−i)`; `det(ρ(i) − 1) = 2 = (i−1)(−i−1)` | no sign, as stated | none |
| Conventions, §2.2 (b), (f), Lean trace theorem | `E : y² = x³ + x + 1` over `𝔽_5`, `𝔽_25`; `g = 0` | `#E(𝔽_5) = 9`, `a = −3`, `P_E = X² + (3/5)X + 1/5`, `P_E(1) = 9/5 = #E/5`, `|α|² = 0.2 = 1/q`; `scaleRoots P_E 5 = X² + 3X + 5`, trace `−3 = 5·tr E`, det `5 = q^g`; `#E(𝔽_25) = 27 = 25 + 1 − (a² − 2q)`, and `P_E(1)P_E(−1) = (9/5)(3/5) = 27/25` (fitted at `n = 2`); `g = 0`: `P = 1`, `charpoly = 1`, trace `0 = −q·nextCoeff 1` | true; omitting `q` gives `−3/5` | none |
| §2.2 (c) Verschiebung condition | the same `E` | `π̂ π = 5`; `π² = −3π − 5 ≠ 5` | condition selects the dual of Frobenius | none |
| §2.2 (d) order of factors | `V(t) = [[1,t],[t²,0]]` at `(1,2,3)`, `(2,5,7)`, `(0,1,4)`; in `𝔽_8` at `a = g`, `d = 3` | forward/reverse traces `26/24`, `324/294`, `17/5`; differences `2, 30, 12 = (y−x)(z−x)(z−y)`; `𝔽_8`: forward trace `0`, reverse `1`; `d = 2`: `tr V(2)V(5) = tr V(5)V(2) = 71` | order matters from `d = 3` | none |
| §2.2 (d) invariance | `𝔽_8`, `a = g`: `O(V, 3, a)` and `O(V, 2, a)` (`a^4 ≠ a`) | `O(V,3,a)`: trace `0`, det `1`, both in `𝔽_2`; `O(V,2,a)`: det `g² ∉ 𝔽_2` | the hypothesis `a^(p^n) = a` is needed | none |
| §2.2 (d) twisted conjugation | `𝔽_8`, `U(t) = [[1,t],[0,1]]`, `V′ = U V σ(U)⁻¹` with `σ(t) = t²` | `O(V′,3,a) = [[3,5],[3,3]] = U(a) O(V,3,a) U(a)⁻¹` | true | none |
| §2.2 (e), (g) constant family | `E × 𝔾`, `k = 𝔽_5` and `𝔽_25` | `5·4·(−3/5) = −12 = 4·(−3)`; `25·24·(−1/25) = −24 = 24·(−1)`; without `p^d`: `−12/5`; arithmetic trace: `−60` | true | none |
| §2.2 (g) determinant | rank `2g`, `q = p^d` | `b(0) = q^(2g)·q^(−g) = q^g = p^(dg)`; `χ(0) = det` as `2g` is even | true | none |

## Unresolved

- On the `*Needs:*` lines of §§1.1 and 2.2, CrystalsAndSyntomicWindows, AbelianDualityAndLiftingPartII and
  NeronModelsAndHeightsPartII are named ("the sections … that the Dependencies of this layer list for this
  section") rather than cited by signed id: I tried signed ids and the section check returned `UNRESOLVED: …
  CrystalsAndSyntomicWindows §2.3: no roadmap has that name` (and likewise for AbelianDualityAndLiftingPartII),
  since these three are not yet on main or in an open pull request. The exact ids stand in each layer's
  Dependencies and the supplier contracts. When those roadmaps open, the Needs lines can be signed.
- The overview stays above the guideline's "about 500 words" (about 720 whitespace tokens, many of them formula
  pieces): it carries four headlines with their hypotheses and the two theorems of commutative algebra the package
  presents beside them.
- Ownership against open pull requests was checked against the 161 open heads listed for this job.

No suspicious passage (instruction-like text in fetched or board material) was found.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope and statuses (T1, T2, closed terms) | Conventions (Statuses), the Status line of each statement, Provenance | reworded |
| Owned elsewhere | Conventions, Scope and ownership, Exact supplier contracts | cited: same owners at their present ids (AbelianDualityAndLifting §3 → §2.3; Part I §3 → §2.3, §4 → §3.4; Part III §3(d) → §3.3 (d); Part IV §4 → §3.4; AbelianDualityAndLiftingPartII §1(b) → §1.1 (b), §2(e) → §1.2 (e), §5(e) → §3.5 (e); NeronModelsAndHeightsPartII §1(a)–(c) → §1.1 (a)–(c)); TransferToTheTorus §1(c) is named in Scope, and §2.2 (e) writes out the finite sum, as no section of TransferToTheTorus exists to cite (a filed target only, not in the merge order) |
| Notation and the crystal | Conventions | reworded |
| §1(a) | §1.1 (a); general form §0.3 | cited: Tau Ceti `Matrix.pow_finrank_residueKer_dvd_det` for the first claim (local ring with maximal ideal `ϖR`; with `π` local onto a field and `ker π = pR` this is the filed statement with `ϖ = p`); second claim same |
| §1(b) | §1.1 (b); Lean `isogeny_degree_eq_pow_of_frobenius_kills_kernel` for abelian varieties | same (equality as filed; the inequality is noted as the formal library's) |
| §1(c) | §1.1 (c) | reworded |
| §1(d) | §1.1 (d), status T2 | reworded |
| §1(e) | §1.1 (e) | reworded |
| Addition (1) | AbelianSchemesAndArithmeticModuli §A6.44 | moved (filed "at §A6.9, beside its first polynomial lemma"; placed at the end of Layer A6 by the addition rules) |
| Addition (2) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 | moved (filed "§R07.1.1, beside F_G"; placed at the end of Layer R07.1) |
| §2(a) | §2.2 (a) | cited: Tau Ceti `Matrix.det_aeval_eq_resultant` (for a square matrix, `det f(A) = Res(χ_A, f)` at degrees `n, m ≥ deg f`; the filed form for `ρ : Λ → M_N(R)` follows from `ρ(F(x)) = F_R(ρ(x))`) |
| §2(b) | §2.2 (b); general form §2.2 (f) | reworded |
| Recovery lemma | §0.4; Lean `eq_map_of_resultant_tests_of_fixed` | moved |
| §2(c) | §2.2 (c) | reworded |
| §2(d) | §2.2 (d) | reworded |
| §2(e) | §2.2 (e) | reworded |
| The comparison and known results | end of §2.2, Provenance | reworded |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded ("planned" dropped in this port) |

No row is `corrected:` (no report under `reports/` has such a row) or `NOT CARRIED`.

## Beyond the filed text

The package's additions, carried unchanged: the maximal-ideal form §0.3; §1.1 (f) over every field of
characteristic `p`; the full characteristic polynomial and the form without (FP), (Det), (Isog) in §2.2 (f);
§2.2 (g); the twisted-conjugation law in §2.2 (d); the Checks and Examples; the comparison with
PadicDifferentialEquationsAndRigidCohomology §§RD.6.23 and RD.7.7; the four Lean statements. This port adds no
statement; its changes are listed under "README changes made in the port".

## Doubts about the filed text

None about the statements. I did not reopen the formal development OAI26lib in this port (its closed term
`CrystalTrace.functionBSD`, filed as `FF/Assembly/BirchSwinnertonDyer.lean:388–396`); the accepted package review
read it as text at commit `25d68c0` and found the term there. The filed status stays.


Pull request: #9838 (roadmap/crystals-and-syntomic-windows-part-v at 2fbda04)
