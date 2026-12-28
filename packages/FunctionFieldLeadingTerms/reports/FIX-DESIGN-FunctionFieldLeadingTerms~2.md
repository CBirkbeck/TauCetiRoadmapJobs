# FIX-DESIGN-FunctionFieldLeadingTerms~2

Repair of the design of FunctionFieldLeadingTerms after REV-DESIGN-FunctionFieldLeadingTerms
(six findings, one small correction). Files changed: `packages/FunctionFieldLeadingTerms/design/README.md`,
`packages/FunctionFieldLeadingTerms/design/plan.json`, `packages/FunctionFieldLeadingTerms/sources.toml`.

## F01 (P1) — not actionable in this package: TransferToTheTorus has only a triage and AbelianDualityOnTori's design is an open board pull request; placing them before this roadmap is the intake's decision

Five of the seven suppliers (NMH, NMH-II, CSW, CSW-VI, ADL) now have accepted designs on board main (ORDER 552–560). I verified every cited clause (Evidence for F01). Drift fixed: ADoT comparison §1.1 → §1.13 (2.7, 4.15, contracts, plan); ADL groups → its Conventions. Ownership stays as filed.

## F02 (P2) — applied

2.6(b): "Let `S` be a scheme … small étale site" → a site with a conservative set of points (Mathlib `GrothendieckTopology.Point`, `IsConservativeFamilyOfPoints`; lisse through Tau Ceti `Sheaf.IsLocallyConstantIn`), with the small étale site as the application. 3.9(b) likewise, with the local-system remark kept for étale sites. Conventions and plan 2.6b/3.9b updated, plus two Checks.

## F03 (P2) — applied

2.7(g)(3): the disks now satisfy the filed chart condition (some `h : P → Y` and open `c : 𝔸¹ → Y` with `h∘d_v` the formal disk at the origin), and come with `t_v : Spec k((X)) → U` compatible with the puncture. The reviewer's ramified-disk computation (orders 4 against 2) is a negative-control Check. Plan 2.7g updated (statement, test).

## F04 (P2) — applied

New section 2.25, *Cells of a cut of the torus* (the formal library's BuildSkeleton construction): `C₁ = H¹(ℙ¹∖Z, j_!)`, `C₂ = H²_Z`, proved functors with an operator, good at every `ℓ^k`, free, naturally representing `RΓ_c`. The 2.7(e) route cites 2.25 instead of ECF §F.10.4. Needs, Dependencies, Scope, Numbering and plan (2.25, 2.7e) updated.

## F05 (P2) — applied

EDP contract: "smooth connected affine `X` over a separably closed field" → smooth, separated, connected, affine, dimension `d ≥ 1`, with `O/π^m` coefficients (residue characteristic `ℓ` invertible) or lisse `ℚ_ℓ`. It now notes that `X = Spec k` is excluded (`H⁰_c = ℤ/ℓ`). Plan supplier description updated. The uses in 2.7 and 5.24 are curves, so they are unchanged.

## F06 (P2) — applied

Conventions: "For an abelian group `H`" → "For a group `H`, commutative or not". Short-exact additivity and `len(H) = len(ker f) + len(f(H))` now hold for homomorphisms of finite groups, with the `A₃ → S₃ → C₂` values. The cokernel law and the `ℓ`-primary statement keep "finite abelian". No cohomological use changes.

## C01 (small correction) — applied

5.20, last Check: "the frame of the first Check of 5.16" → "the second Check of 5.16". I recomputed it: `ar = 0`, `geo = ℤ` in degree 0, `Φ = id`, value `m = v_ℓ(−ℓ^m)`.

## Evidence for F01

State on board origin/main (fetched in this round):

- NeronModelsAndHeights: design accepted (`2e6444766`), ORDER line 554.
- NeronModelsAndHeightsPartII: accepted (`407c73972`), line 555.
- CrystalsAndSyntomicWindows: accepted (`53bc0c5a4`), line 556.
- CrystalsAndSyntomicWindowsPartVI: accepted (`ae884db7c`), line 560.
- AbelianDualityAndLifting: accepted (`cf4b5e54d`), line 552.
- AbelianDualityOnTori: design open as board PR #48211 (head `69e63a3`), review needs_changes; not in ORDER.
- TransferToTheTorus: triage only (`9bb74e302`); no design pull request exists.

TransferToTheTorus's triage fixes its ids (filed `§1(a)–(f)` = 1.1–1.6) and places it before this roadmap. Its boundary note gives it the fraction definitions, because its `IsL` needs the ghost components. Moving them here would make TransferToTheTorus cite this roadmap while supplying it: a cycle. CrystalsAndSyntomicWindows was accepted with the same TransferToTheTorus supplier.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.5, 2.25 | NeronModelsAndHeights §1.1 | yes (board main) | yes | (a) `G_p`, `L_p`, end maps `ι_e`; (b) torus = complement of `0`, `∞` in `ℙ¹_(𝔽_p)`, window of the line |
| 1.5, 4.13–4.15, 4.23, 5.20 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes (board main) | yes | 1.1 (a) `P_G`, trace = minus subleading coefficient; (b) six clauses; (c) hypothesis; (d) trace = trace of `σ_*` on `V_ℓ`; 1.6 theorem for good groups |
| Conventions, 2.7, 2.8 | CrystalsAndSyntomicWindows §1.1 | yes (board main) | yes | (a) `k`, `a`, `φ = a⁻¹`, returning field `ℓ` (= `L_p^g`), `k[T, T⁻¹]`, inclusions from `𝔽_p` |
| 2.7, 4.12, 5.16–5.19 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes (board main) | yes | (a) frames, good frames; (c) maps, two goodness cases; (d) point frame; (e) banks, cospans, pockets; (f) pocket of a group; (g) conditions, sound; (h) frame of a condition; (i) compact frame |
| Conventions, 1.5, 4.12, 4.23 | AbelianDualityAndLifting §1.1 | yes (board main) | yes | groups, good groups, abelian schemes in its Conventions; (a3) good projective = projective abelian schemes. Wording fixed |
| 4.13 | AbelianDualityAndLifting §2.3 | yes (board main) | yes | (étale multiplication): `[n]` étale on smooth commutative `G` when `n` is invertible |
| 2.6, 3.9 | AbelianDualityOnTori §1.2 | yes (PR #48211 head) | yes | (a) lisse = underlying sheaf of sets finite locally constant (`Sheaf.IsLocallyConstantIn`) |
| 2.7, 4.12, 4.13, 5.20 | AbelianDualityOnTori §1.3 | yes (head) | yes | (a) pulling; (b) tame for `n`; (c) tame class; (d) proved |
| 2.7, 4.15 | AbelianDualityOnTori §1.13 | yes (head) | yes, over `𝔽_p` | the compact complex of a pulling pocket with torsion global term computes `H^i_c(U_p, ·)`; re-pointed from §1.1. Stated over `𝔽_p`; 2.7 records that its route applies over `k_p` (DefectOfValuedFields §4.1) |
| 4.12, 4.13, 5.19 | AbelianDualityOnTori §2.7 | yes (head) | yes | (b) torsion pockets of a tame group pull; Kummer sequence short exact, arithmetic and geometric |
| 1.1, 1.3, 1.5, 4.14, 4.23, 5.20 | TransferToTheTorus §§1.1–1.3 | triage ids only | not readable | 1.1 families, 1.2 fractions and leads, 1.3 trace sums and `IsL` (triage table, filed `§1(a)–(c)`) |

Depcheck with the branch ORDER: 0 problems, placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII. With a scratch copy of board-main ORDER: 1082 edges, 0 problems, placed after CrystalsAndSyntomicWindowsPartVI (+5 edges, for the five accepted suppliers).

## Evidence for F02, F03, F04

- **F02.** OAI26lib `CompactSupportCohomology/Obs.lean` (`Obs (S : Site)`, `LisseMod`, `LocalFree`, `Good`) and `ShLattice.lean` are stated for the library's abstract `Site`, whose sheaves are given by stalks and germs (`Lisse.lean`: `A.sheets.Lisse`; `EtPre.lean`: `EtSite X` is one instance). On Mathlib carriers that is a site with a conservative family of points. Conservativity is needed: with no points the 3.9(b) step "`D(F_n)` is killed by `ℓ^n`" fails (Check of 2.6). Pinned: Mathlib `CategoryTheory/Sites/Point/{Basic,Conservative}.lean`, `AlgebraicGeometry/Sites/EtalePoint.lean` (`pointSmallEtale`, `isConservativeFamilyOfPoints_pointSmallEtale'`); Tau Ceti `CategoryTheory/Sites/LocallyConstant/Basic.lean` (`IsLocallyConstantIn`, `exists_sheafFiber_iso`). The fibre functors preserve finite limits (Basic.lean) and finite colimits (Skyscraper.lean).
- **F03.** OAI26lib `CompactSupportCohomology/Coast.lean`, structure `Coast`, fields `tip`, `sq`, `chart`. With `t = X²` at `0`, a regular `g` near `0` with `g(X²) = X` would be needed, which cannot exist.
- **F04.** EtaleCohomologyFoundations §F.10.4 (main) fixes one torsor `q`, its group `G` and one level `ℤ/ℓ^ν`, and proves `P_A ∈ D_perf(A[G])`. It gives no functor on all sheaves. OAI26lib `BuildSkeleton.lean` ("Cell 1: H¹ compact on the cut coast. Cell 2: H² of the fiber of compact restriction") and `CellTheory.lean` (the instance) are the construction that 2.25 states natively. Inputs: ECF §0.7 (support localisation), §F.2.5, §F.3 (affine Artin vanishing, finiteness), §F.6 (smooth purity), §F.10.2.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, `len_ℓ` for groups | `A₃ → S₃ → C₂`; trivial group; `ℤ`; endomorphism of `S₃` with image `⟨(12)⟩` | `v₂`: `0 + 1 = 1`; `v₃`: `1 + 0 = 1`; trivial: `0`; `ℤ`: `0` (stipulated); `S₃/⟨(12)⟩` not a group | holds; cokernel law needs abelian | cokernel kept for finite abelian groups |
| 2.6(b) on a site with conservative points | étale site of `Spec k_p` with its point; same site with no points; `A ↦ A[ℓ]` | global sections good at every `n`; with no points `ℤ/ℓ²` is "exponent `ℓ`" but `Γ = ℤ/ℓ²` is not killed by `ℓ`; `A[ℓ]`: `0 → ℤ/ℓ → ℤ/ℓ² → ℤ/ℓ → 0` ↦ second map `0` | conservativity needed | hypothesis added; two Checks |
| 3.9(b) on such a site | towers `ℤ/ℓ^n`; constant `ℤ/ℓ` tower; no-point site | `ℤ/ℓ^n`: limit `ℤ_ℓ`, rank 1; constant: `ℤ/ℓ → ℤ/ℓ → ℤ/ℓ` not short exact; no points: `F_0` may be nonzero, breaking `ℓ^n·D(F_n) = 0` | true with conservative points | as above |
| 2.7(g)(3) bridge | char 3, `ℙ¹`, `𝔾_m`, `R = ℤ/2`; disks `T ↦ X²` and standard | ramified: `H¹_c` order `2·2 = 4`, full disks `H¹` order 2; standard: `T ↦ X` gives `(1,1) ≠ 0`, so the order is `2 = 2`; a constant disk has no `t_v` into `U` | false without the chart condition | condition and `t_v` restored |
| 2.25(b), cut `{1}`, `A = ℤ/ℓ^k` | `p` any | `C₁ = coker(Λ → Λ²) = Λ` (op `1`), `C₂ = Λ(−1)` (op `p`), `d = 0`; `−1 + p^r` | matches 2.7 Check | — |
| 2.25, `p = 2`, `Z = {1, T²+T+1}` | `r = 1, 2` | ranks `(3,3)`; `tr C₂ = 2, 12`; `tr C₁ = 1 + tr C₂ − 2^r = 1, 9`; `−tr C₁ + tr C₂ = 1, 3 = #𝕋₂(𝔽₂), #𝕋₂(𝔽₄)` | alternating trace independent of `Z` | Check |
| 2.25 with a Kummer sheaf `L_χ`, `χ` of order 2, `p` odd, `ℓ = 2` | `Z = {1}` | `H^*_c(𝔾_m, L_χ) = 0`, so `d : C₁ ≅ C₂ = ℤ/2`; trace `0 = Σ_(x ∈ 𝔽_q^×) χ(x)` | consistent | — |
| 2.25 degenerate | `Z = ∅`; `ℓ = p`; `k = 0`; `A = 0` | `H²(ℙ¹, j_!Λ) = Λ(−1) ≠ 0` while `C₂ = 0`; `H¹(𝔸¹, ℤ/p)` infinite; exponent `1` forces `A = 0`, so `C_i = 0`, `ℤ/1`-free | hypotheses needed | Checks for `Z ≠ ∅`, `ℓ ≠ p` |
| 2.25(c) freeness | locally free `A`; `M = ℤ/ℓ² ⊕ ℤ/ℓ` | `M[ℓ]` rank 2 versus `ℓM` rank 1: not free, as the criterion `M[ℓ] = ℓ^(k−1)M` detects | criterion correct | — |
| EDP §0.6 contract | `Spec k`, `𝔾_m` | `H⁰_c(Spec k, ℤ/ℓ) = ℤ/ℓ` (order `ℓ`); `𝔾_m`: `0` | `d ≥ 1` needed | added |
| 2.7 route over `k_p` | `L_p^g` and the henselisation `K^h` | `K^h ⊂ ∪_n 𝔽_(p^n)((T)) = L_p^g ⊊ k_p((T))` (CSW Check series); `L_p^g` henselian, `K^h` dense | Galois groups agree (Krasner) | DefectOfValuedFields §4.1 cited |
| 5.20 Check | frame `ar = 0`, `geo = ℤ` (deg 0), `Φ = id` | `H¹(T) = ℤ/ℓ^(m²)`, twist `−ℓ^m`, kernel length `m` | `m` | C01 |

## Checks

Dependency check (branch ORDER), final run:

```text
candidate: FunctionFieldLeadingTerms is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1077 edges, 0 problem(s)
```

No UPWARD or CYCLE line (1077 edges against 1076 before; the new one is DefectOfValuedFields §4.1).

Section check, final run: exit 1, with 44 findings, all of the form `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name`. They concern the seven board-only family suppliers: TransferToTheTorus, NeronModelsAndHeights, NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori and AbelianDualityAndLifting. By supplier: AbelianDualityOnTori 14, NeronModelsAndHeightsPartII 8, TransferToTheTorus 8, CrystalsAndSyntomicWindowsPartVI 7, AbelianDualityAndLifting 3, CrystalsAndSyntomicWindows 2, NeronModelsAndHeights 2. The review counted 42; the two extra lines are the new `AbelianDualityOnTori §1.13` citations. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The new citations of DefectOfValuedFields §4.1, EtaleCohomologyFoundations §F.6 and §2.25 resolve. These lines are the residue that F01 leaves to the intake, and the citations are filed. The tail of the output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 44 finding(s) against a131bb5f3c34 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan checks: `design.validate_plan` returns `[]`. The design summary reads "5 layers, 24 targets, 52 tests, 0 gaps". A DFS over the `target:` prerequisites finds no cycle (2.7e → 2.25 → 2.6b). `sources check`: 0 problems. `roadmaps resolve`: the same seven board-only leads as before, and no Lean name found nowhere.

Suggested.lean: none at the design stage, so there is no elaboration or `#check` step. Every new backticked library name was checked at the pins:
- Mathlib `CategoryTheory.GrothendieckTopology`, `.Point` and `.Point.sheafFiber`; `CategoryTheory.ObjectProperty.IsConservativeFamilyOfPoints`; `AlgebraicGeometry.Scheme.pointSmallEtale` and `AlgebraicGeometry.Scheme.isConservativeFamilyOfPoints_pointSmallEtale'`.
- Tau Ceti `CategoryTheory.Sheaf.IsLocallyConstantIn` and `CategoryTheory.Sheaf.IsLocallyConstantIn.exists_sheafFiber_iso`.

## Sources and ownership

- No new work was cited. OAI26lib `CompactSupportCohomology/{CellTheory, Skeleton, BuildSkeleton}.lean` were read at commit 25d68c0 through the sources service, under the existing key. `sources.toml` now has Coast, BuildSkeleton and CellTheory in the OAI26lib locator, and `2.25` in `cited_for`.
- Ownership of 2.25 was checked with `roadmaps grep` (main and every open head) and a grep of the board designs for two-term or cut models of `RΓ_c`. No owner was found. The construction is special to the cells interface of 2.7, so it is stated here.

## Maintainer notes

- **Admission order.** The remaining F01 residue is TransferToTheTorus (no design yet) and AbelianDualityOnTori (design under review). This roadmap's admission waits for both; a re-raise goes to a human.
- **AbelianDualityOnTori §1.13.** It is stated over `𝔽_p`, while compact models here live over `k_p`. If its next revision states it over any finite or algebraically closed coefficient field, the parenthesis in 2.7 can go.
- **2.25.** It makes the instance of the class of cells planned, as the filed status "its instance a known theorem" asks. 4.15(a) and 5.20(b) keep their filed hypotheses.

## Beyond the filed text

- Section 2.25 (cells of a cut), with its four Checks.
- The conservative-points reading of the filed "site of the library", with two Checks in 2.6.
- The chart-condition Check in 2.7.
- DefectOfValuedFields §4.1 as a supplier, for the route of 2.7 over `k_p`.

## Doubts about the filed text

- Filed §6(b) cites "a site of the library (DIV-III §2(a))". DivisorClassesOnSurfacesOverFiniteFieldsPartIII at its head (#8864, `f01f9a3`) works on Mathlib's small étale site and has no abstract site. The filed generality is therefore carried as a site with a conservative set of points, the Mathlib form of the library's stalk-determined `Site`.

## Filed text

| filed section | where | status |
|---|---|---|
| Notation (`len_ℓ`) | Conventions | reworded: domain "a group `H`" restored (F06) |
| §6 | 2.6 | reworded: "Let `S` be a site" restored as a site with a conservative set of points (F02) |
| §7 | 2.7 | reworded: bridge clause (3) chart condition restored (F03); corrected: F04 (route: simultaneous cells from 2.25, not from ECF §F.10.4); "DAS I §1" comparison now cited as AbelianDualityOnTori §1.13, where its text is now |
| §9 | 3.9 | reworded: "a site `S`" restored in (b) (F02); remark kept on étale sites as filed |
| §20 | 5.20 | same (only a Check's pointer changed, C01) |
