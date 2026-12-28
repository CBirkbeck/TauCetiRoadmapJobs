# PKG-CrystalsAndSyntomicWindowsPartVII

The package expands the accepted design (REV-DESIGN~4, accepted with three small corrections) into
`README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and one supplier
unit, `additions/congruence-filtration-smooth-group.md` (NeronModelsAndSemistableAbelianVarieties
§2.11). `design/plan.json` is unchanged: its one `gaps` entry is realised as that addition.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| Deep tails: for every prime `p`, family over the torus window, universal vector extension `U`, model `m` over `GW` and package `c`, there is `C` with `Tail(c, deep_b(j), n, j)` for all `n > 0`, `j ≥ C·n` | 3.7(e) | not statable: Selmer conditions, the lift torsor `Q̄`, the tail hypothesis, packages and models over the weak completion are absent at the pins |
| Deep tails for every admissible pair of geometric gaps | 3.9 | not statable: same carriers |
| Lang's theorem on congruence levels: `x ↦ x − G(φ^d)(x)` onto `level_j`, `j ≥ 1`, for `G` smooth separated commutative of finite type over `K[[u]]`, `K` finite with `p^e` elements, points over `k[[u]]`, `k ⊇ K` algebraically closed, `d ≥ 1`, `e ∣ d` | 2.8(a) | **stated**: `TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVII.level_lang` |
| Lang's theorem on disks | 2.3(e) | not statable: families over a window, tangent bases and grids are absent |
| Cells and levels (sandwich, completeness, bijectivity on cells) | 2.2(f) | not statable: the tangent module of a group over a base at an arbitrary ring-valued point, with its module structure and transports along ring maps, and the matching relation built on it, are absent |

`Suggested.lean` declares, besides `level_lang`, the three definitions its statement needs, all
with real bodies on Mathlib carriers: `pointOver` (`Spec R` as an object of `Over (Spec O)`),
`transport` (precomposition with `Spec f` for an `O`-algebra map `f`), `congruenceLevel` (points
whose transport to `R ⧸ I` is the unit). The README names all four (Conventions, Acceptance test;
2.8). The design's convention had proposed stating 1.1(b), the pair ring's joint injectivity and the
absorption lemma of 2.2(f) in Lean; those are API lemmas, not headlines, and stay README targets.

## Review notes applied (REV-DESIGN~4)

- **C01** (route of 1.1(b)): the compatible family is now `AdicCompletion 𝔞 R → R/𝔞ⁿ → S/𝔟ⁿ` through
  `AdicCompletion.evalₐ 𝔞 n`, with the restriction to `f` argued; `AdicCompletion.evalₐ` added to the
  Needs line and the Mathlib contract.
- **C02** (route of (extension) in 2.2(a)): the limit is taken of `c_n − c_i`, which lies in `f(X)`,
  and translated back by `c_i`; separatedness written out. Checked on the reviewer's example
  (`ℤ_3`, `c_n = (0, −1/2)`): `c − y_n = (0, −3ⁿ/2) ∈ 3ⁿY` for `n = 1, …, 7`.
- **C03** (Check of 2.8): the `d = 1` half now says "over `O = 𝔽_p[[u]]` (`q = p`, `e = 1`)", and a new
  Check shows `e ∣ d` is needed (`K = 𝔽_4`, `d = 1`: `φ(α) = α² ≠ α`).

## Changes beyond the design, and why

- **Families over a window moved down (new section 1.10).** The filed text and the design cite
  TransferToTheTorus §1(a)/§1.1 for families. TransferToTheTorus is not in the merge order (board
  target only, no design), so it cannot be a supplier. 1.10 states the notion at TransferToTheTorus's
  filed generality (any base, any window): a dual pair over `U`, groups `A_η`, `D_η` over `Spec K`,
  Néron models `N`, `M`, Cartesian arrows `A → G_N`, `D → G_M` along `j`; it proves existence and
  uniqueness of `a_η`, `d_η` and the duality of the generic fibres. It says it belongs with
  TransferToTheTorus's families over windows. Source: OAI26lib `DualAbelianFamily.lean` (`Family`,
  `aη`, `dη`, `aη_comp`, `dη_comp`, `Pη`, `isDual`), which I read at commit 25d68c0 through the sources
  service (worker extraction lines 21–49). The id 1.10 is the next minor id not used by the family's
  filed numbering (2.8 and 3.9 are taken).
- **2.8 generalised to its Lean statement:** `K` any finite field with `p^e` elements and `k` any
  algebraically closed field containing it (the design had `𝔽_q ⊂ k̄`). The graded step is argued
  directly (`y^(p^d) − y = c` has a root in `k`), with CrystalsAndSyntomicWindows §1.1(f)(ii) for
  `k = k̄`.
- **Citations followed to where the board now places the text.** AbelianDualityAndLifting's
  "Addition 8" became SchemeAndStackFoundations §3.15 in that roadmap's package (board PR head
  3cd0646), and its §1.1(g) now carries the identification `Tan_s G = Hom_R(s^*ω_G, R)` with base
  change; the README cites §1.1(g) alone. NeronModelsAndHeights' addition (A3) is the section "The Lie
  bundle of a smooth group scheme", which the NeronModelsAndHeights package (accepted, on the board's
  main) adds to Layer 1 of NeronModelsAndSemistableAbelianVarieties as §1.13; the README cites it by
  layer and title, since that id is not on main. CrystalsAndSyntomicWindowsPartVI's maps are named as
  its package names them (`point̄`, `liftP`).
- **Pointer Needs lines replaced.** The design's Needs lines said "the sections of X that the
  Dependencies list", which carries no edge. Every Needs line and Dependencies paragraph now names
  each family supplier before each id (form below).
- The Downstream consumers list follows the FunctionFieldLeadingTermsPartII design (board PR 48262),
  which uses 1.1, 2.2, 2.3, 3.9 and §2.11. A paragraph claiming that earlier family roadmaps mention
  this one in prose was dropped (the NeronModelsAndHeights package no longer does).

## Citation form for board-only suppliers

CrystalsAndSyntomicWindows, its Parts III, IV, VI, NeronModelsAndHeights, AbelianDualityAndLifting
and AbelianDualityAndLiftingPartII are board packages: none is on content main or in an open roadmap
PR (checked with `roadmaps list` and the board PR list). On Needs lines and in Dependencies
paragraphs they are written bare, `CrystalsAndSyntomicWindows 1.1; CrystalsAndSyntomicWindows 2.3`,
the name repeated before every id and never split from its id across a line. Signed in prose and in
the contracts. DivisorClassesOnSurfacesOverFiniteFieldsPartIII (open PR #8864) is signed and is
read at its head. Evidence:

- Probe on a scratch copy: a signed `CrystalsAndSyntomicWindows §1.1` on a Needs line gives
  `UNRESOLVED: … CrystalsAndSyntomicWindows §1.1: no roadmap has that name`. With signed ids left in
  the Dependencies, a bare id on a Needs line is also refused. With all family ids bare in both places
  the check gives 0 findings. A bogus signed `DivisorClassesOnSurfacesOverFiniteFieldsPartIII §9.99`
  is refused, read against #8864.
- Clone test (scratch clone of content with the seven supplier package READMEs, DCSFF III from
  #8864, and this README; `gen_goals.Closure(...).stated_edges`): bare 108 edges (27 own, 81
  external), signed 108, identical lists. External edges: NeronModelsAndSemistableAbelianVarieties 43
  (layer citations), CrystalsAndSyntomicWindowsPartVI 12, CrystalsAndSyntomicWindows 9,
  AbelianDualityAndLiftingPartII 5, NeronModelsAndHeights 3, CrystalsAndSyntomicWindowsPartIV 3,
  AbelianDualityAndLifting 3, DivisorClassesOnSurfacesOverFiniteFieldsPartIII 2,
  CrystalsAndSyntomicWindowsPartIII 1.

## Supplier addition

- `congruence-filtration-smooth-group` → NeronModelsAndSemistableAbelianVarieties, "Layer 2: special
  fibres and component groups", id **2.11**, "The congruence filtration of a smooth group scheme"
  (realises the plan's only `gaps` entry). `additions.accepted_ids` on main gives
  `['2.10', '2.11', '2.12', '2.13', '2.14']`. 2.10 is claimed by the NeronModelsAndHeights package
  ("Finite index of the sections of the identity component"), which is earlier in the merge order. No
  open PR adds to that layer (#6719, #6810, #8589, #8864 checked at their heads), and `roadmaps grep`
  finds no citation of `NeronModelsAndSemistableAbelianVarieties §2.1[0-4]`.
- The unit is in the supplier's form (`###` heading, inline `*Needs:*`, `**Checks.**`). It states
  (i)–(v) as the plan's entry does. It has no source line: its route derives from SchemeAndStackFoundations
  §3.8 (invariant differentials, on main) and Mathlib (`Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`,
  `Algebra.FormallySmooth.iff_split_injection`, `KaehlerDifferential.exact_kerCotangentToTensor_mapBaseChange`,
  `KaehlerDifferential.tensorKaehlerEquiv`, `AlgebraicGeometry.SpecToEquivOfLocalRing`, `IsAdicComplete`;
  all checked by elaboration). It cites no section that is not on main (the NeronModelsAndHeights Lie
  bundle section is avoided; base change of `ω_G` is argued from Mathlib).
- No `.lean` unit: the supplier's `Suggested.lean` carries no signature for any Layer 2 section.
- On this README's Needs lines it is cited in layer form ("NeronModelsAndSemistableAbelianVarieties
  Layer 2 (its section on the congruence filtration of a smooth group scheme)"); in prose, Scope and
  contracts as `NeronModelsAndSemistableAbelianVarieties §2.11`.
- `additions.package_problems(...)` → `[]`.

## What the README could not support

- Lang 1956, the manuscript's reference [45], is behind JSTOR. `sources fetch` (without
  `--missing-out`) reported "no legal source found", and the manifest is unchanged. Lang's theorem
  keeps the citation it has (OAI26TCD §13.2.2, proof of Lemma 13.7, p. 67, which cites [45, Theorem
  1]). The bibliographic line of [45] is quoted as the manuscript prints it (OAI26TCD line 3857).
- Bare ids of board-only suppliers are not resolved by the section check (a bogus bare id passes),
  because the tools cannot read those suppliers; the clone test above is the evidence that no edge is
  lost, and the signs go back when the suppliers reach main or an open roadmap PR.

## Duplication sweep and ownership

Checked against main, the 519 open roadmap PRs (`roadmaps grep`) and the pins.

- **Removals: none new in this package.** The design had already cited instead of restating Tau
  Ceti's `TauCeti.IsCompleteFiltration`, `comp_add_right`, `surjOn` (LinearAlgebra/Submodule/CompleteFiltration.lean:104,
  120, 174) and `TauCeti.isCompleteFiltration_pow_smul_top` (RingTheory/AdicCompletion/CompleteFiltration.lean:33),
  and `TauCeti.HopfAlgebra.congruenceQuotientEquiv` (comparison only).
- Families over a window: `roadmaps grep` finds no statement on main or in an open PR. The only
  other planner is TransferToTheTorus (board target, not in the merge order), whose consumers cite it.
- Congruence filtration of a non-affine smooth group: only affine or special neighbours (ReductiveGroupsPartII
  §RG2.0.3, HeightsRationalPointsAndObstructions §1.15b, Tau Ceti `congruenceQuotientEquiv`,
  GeometricSatakeAndFusion §0.11 on loop groups of reductive groups). None states it in this
  generality.
- No `Suggested.lean` declaration reuses the fully qualified name of a readable roadmap's
  declaration.
- Ownership against open PRs was checked through the tools' heads. The overlap report lists no PR
  changing this roadmap and no dropped cited id.

## Elaboration

`lake env lean` on `packages/CrystalsAndSyntomicWindowsPartVII/Suggested.lean` from the content
checkout: exactly one warning, no error.

```text
packages/CrystalsAndSyntomicWindowsPartVII/Suggested.lean:86:8: warning: declaration uses `sorry`
```

Imports are five Mathlib modules (from `#min_imports`, minus a Std module of another package, plus
`Mathlib.FieldTheory.IsAlgClosed.Basic`). No Tau Ceti module is needed. Gate scans: no `set_option`,
no sorried data, no residue; `readme_identifiers_missing` → `[]`; `scan_lean_imports` → `[]`. The
statement-hygiene note `[Fintype K]` was repaired to `[Finite K]` with `Nat.card K = p ^ e`.

`#check @name` for all four declarations in one scratch file. The elaborated types agree with
README 2.8 and the Conventions: `level_lang` carries `[Fact p.Prime] [Field K] [Finite K]
[CharP K p] [Field k] [IsAlgClosed k] [Algebra K k]`, `Nat.card K = p ^ e`, `0 < d`, `e ∣ d`, the
`PowerSeries K`-algebra map `τ` with `coeff n (τ f) ^ p ^ d = coeff n f`, and `[GrpObj G]
[IsCommMonObj G] [Smooth G.hom] [IsSeparated G.hom] [QuasiCompact G.hom]`, `1 ≤ j`. No binder was
dropped (every hypothesis sits in the theorem's own signature).

## Dependency check

```text
depcheck: 160 roadmaps, 1042 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The design README at the same moment gave `depcheck: 161
roadmaps, 1044 edges, 0 problem(s)`; the counts drift with the open-PR index.

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 313d6b98f063 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations of the sections changed here

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NeronModelsAndHeights 1.1 | yes (board main package) | yes | (a) Laurent rings, end maps; (b) the line, torus inclusion `T = X₀/X₁` in the chart of index 1 |
| 1.1 | AbelianDualityAndLifting 1.1 | yes (PR 48261 head 3cd0646) | yes | (a) groups over a base; (g) `Tan(G, s)` as a module, `Hom_R(s^*ω_G, R)`, semilinear maps |
| 1.1 | CrystalsAndSyntomicWindows 1.1 / 2.3 | yes (PR 48300 head 09d5a04) | yes | 1.1(a) `ℓ`; 2.3(g) tangent bases, natural in `R` |
| 1.1 | CrystalsAndSyntomicWindowsPartVI 1.1 | yes (PR 48297 head 2634539) | yes | 1.1(g) conditions: `ar_v`, `geo_v`, base change, `φ`-stable |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (#8864) | yes | (b) `Ô_v` complete DVR |
| 1.1 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes (main) | yes | `ω_M` finite projective |
| 1.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes (#8864) | yes | (a) bases, (c) windows `U → B` through which `η` factors |
| 1.10 | AbelianDualityAndLifting 1.1 | yes | yes | (b) dual pairs, condition on field fibres |
| 1.10 | NeronModelsAndHeights 1.1 / 2.2 | yes | yes | 1.1(b) torus window; 2.2(a) Néron model of a group over `Spec K` with Cartesian arrow along `η` |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 2 (§2.11) | added here | yes | clause (ii) |
| 2.2, 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle section) | in the NeronModelsAndHeights package (§1.13 there) | yes | finite locally free, every base change |
| 2.2 | CrystalsAndSyntomicWindowsPartIII 2.2 | yes (PR 48284 head 8d7c958) | yes | (c) congruence subgroups over `Spec K` |
| 2.2 | AbelianDualityAndLifting 1.1 | yes | yes | (g) |
| 2.3, 2.8 | CrystalsAndSyntomicWindows 1.1 | yes | yes | (a), (f)(ii) "for every `d ≥ 1`" onto `k`, `W_n` |
| 2.8 | NeronModelsAndSemistableAbelianVarieties Layer 2 (§2.11) | added here | yes | (ii), (iii), (v) |
| 3.4 | CrystalsAndSyntomicWindows 1.1 / 1.2 | yes | yes | (c), (h), (j), (l); 1.2(a) finite projective algebras, dual numbers |
| 3.4, 3.6, 3.7 | CrystalsAndSyntomicWindowsPartIV 3.4 | yes (PR 48322 head 12da7f1) | yes | (e) packages, (L4), (L5), (N) |
| 3.4, 3.7 | CrystalsAndSyntomicWindowsPartVI 2.2 / 2.3 | yes | yes | 2.2(a) probes, 2.2(f) local lifts `L_c`; 2.3(a) `Q̄`, `liftP`, 2.3(c) `bot̄` |
| 3.4, 3.7 | AbelianDualityAndLiftingPartII 1.1 / 1.2 / 3.5 | yes (PR 48255 head 01471a9) | yes | 1.1(a) weak completeness; 1.2(c) universal vector extensions; 3.5(e) models |
| 3.7, 3.9 | CrystalsAndSyntomicWindowsPartVI 1.1 / 3.6 / 3.7 | yes | yes | 3.6 opening `tail(n, j)`; 3.7 opening tail vectors; 3.7(a) tail sides, `Tail`, "only the geometric half" |

## Adversarial pass

`α` in `𝔽_4 ∖ 𝔽_2` (`α² = α + 1`). The rows cover the statements written or changed in this package;
the computations were run in plain Python where numeric.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions: `φ = a⁻¹` | `𝔽_8`, `α³ = α + 1` | `α² = 0b100`, `α⁴ = 0b110 = α² + α`, `a(α² + α) = 0b010 = α` | as stated | none |
| 1.1(b) route (C01) | `R = ℤ`, `𝔞 = (p)`, `S = ℤ_p`; `𝔞 = 0` | glued `g` is the identity of `ℤ_p` and restricts to the inclusion; for `𝔞 = 0`, `0⁰ = R` and `0ⁿ = 0` (`n ≥ 1`), completion `R`, `g = f` | route now produces a map out of the completion | rewritten (C01) |
| 1.10 existence/uniqueness of `a_η` | zero family; `a_U = 0` with `A_η ≠ 0`; `U = B` | zero family: `a_η = id_(Spec K)`; `a_U = 0`: every composite `A_η → G_N` is `0`, the Néron arrow is not, so no `a_η`; `U = B`: `A ≅ G_N`, `a_η` the Néron arrow | Cartesian hypothesis needed and used | new section, Checks added |
| 1.10 duality of generic fibres | dual pair `(U, U, 0)` | fibre `Spec K` dual to itself with trivial class (AbelianDualityAndLifting §1.1 Check) | as stated | none |
| 2.2(a) (extension) route (C02) | `X = Z = ℤ_3`, `Y = ℤ_3²`, `f(x) = (x, 0)`, `g = pr₂`, `y_n = (0, Σ_(r<n) 3ʳ)` | `a = −1/2`, `c_n = (0, −1/2) ∉ f(X)`, `c − y_n = (0, −3ⁿ/2) ∈ 3ⁿY` (n = 1…7) | route valid | rewritten (C02) |
| 2.8(a) | `𝔾_m`, `j ≥ 1`; `𝔾_a`, `d = 0`; `ℤ/2`, `j = 0`; `K = 𝔽_4`, `d = 1`; `K = 𝔽_4`, `d = 2` | `(1 + u^j z)/(1 + u^j φ^d z) ≡ 1 + u^j(z − φ^d z)`; `x − φ⁰x = 0` misses `u`; `level_0 = ℤ/2` (transport to the zero ring is always the unit), image `0`; `φ(α) = α + 1 ≠ α`; `φ²` fixes `𝔽_4` (all 4 elements), graded map `z ↦ z − z^(1/4)` onto `k` (`y⁴ − y = c` solvable) | true exactly with `j ≥ 1`, `d ≥ 1`, `e ∣ d` | generalised to any finite `K` and algebraically closed `k`; Check for `e ∣ d` added; C03 |
| 2.8 twisted identification | multiplication by `α` | `α·φ(α⁻¹) = α² = 0b11 ≠ 1` | naturality (v) needed | none |
| `level_lang` (Lean) | `#check @level_lang` | binders as listed under Elaboration; `Ideal.span {X ^ j}` in `PowerSeries k`; at `j = 0` the ideal is `⊤` and the level is every point | generality equals README 2.8(a) | `Fintype` → `Finite`/`Nat.card` |
| `transport`, `congruenceLevel` | defining property | `transport f x = Over.homMk (Spec.map f) _ ≫ x`; `congruenceLevel G I = {x | transport (mkₐ O I) x = 1}`; for `I = ⊤` every point, for `G = 𝔾_m` and `I = (u^j)` the units `≡ 1 mod u^j` | determine their objects | new |
| §2.11 (i)–(ii) | `𝔾_m/ℤ_p`; separated non-smooth (`μ_p/ℤ_p`) for (ii) | lifting of `1 + pa` modulo `p^j`; (ii) uses only gluing on one affine open and Hausdorffness | as stated, (ii) without smoothness | none |
| §2.11 (iii) | `𝔾_m/ℤ_p`, `w = p`; route with `i > j` | `G_j/G_(j+1) ≅ 𝔽_p` via `1 + p^j a ↦ a`; `p = 3`: `(1+3)(1+3) − 1 = 15 ≢ 6 (mod 27)` | route needs `i ≤ j` | Check added |
| §2.11 (iv) | `𝔾_m/ℤ_2`, `n = 2` | `−1 ∈ G_1`, `(−1)² = 1` | invertibility needed | none |
| §2.11 constant group | `ℤ/2` | `Lie = 0`, `G_j` trivial, `G(R) = ℤ/2` | (iii) silent on `G(R)/G_1` | none |
| 1.1(d) pair-ring Check (unchanged, recomputed) | `ℤ/4`, `w = 2` | `start(2ω) = 0`, `stop(2ω) = 4 ≡ 0` | not joint | none |
| 3.5(b) threshold (recomputed) | `j = 16, 17, 18, 19, 5` | `2⌊3j/4⌋ = 24, 24, 26, 28, 6` vs `j + 1 + ⌊j/4⌋ = 21, 22, 23, 24, 7` | needs `j ≥ 16`-type bound | none |
| Layer 3 opening (names) | CSW VI 2.3 | `pt ∘ lift = pⁿ` (`point̄∘liftP = pⁿ` there) | consistent | names aligned |

## Filed text

| Filed section (board issue 45407) | In the roadmap | Status |
| --- | --- | --- |
| Owned elsewhere (citations) | Conventions, 1.10, Scope, contracts | reworded; TransferToTheTorus §1(a) (families over a window) moved down to 1.10 (TransferToTheTorus is not in the merge order). NeronModelsAndHeights (A3) followed to the NeronModelsAndSemistableAbelianVarieties Layer 1 section "The Lie bundle of a smooth group scheme" that its package adds. AbelianDualityAndLifting Addition 8 followed to §1.1(g) of its package, which takes it from SchemeAndStackFoundations §3.15 |
| §1(a)–(h), with the addition | 1.1(a)–(h); NeronModelsAndSemistableAbelianVarieties §2.11 (`additions/congruence-filtration-smooth-group.md`) | reworded; route of (b) corrected (C01 of REV-DESIGN~4); the addition written as the supplier unit, clauses (i)–(iv) as filed, (v) added |
| §2(a)–(f) | 2.2(a)–(f) | reworded; (extension) corrected: F01 (as FIX-DESIGN~4 records: filed "if f : X → Y is injective, g : Y → Z", now `f` injective and additive, `g` additive); its route reworded for C02 of REV-DESIGN~4 |
| §3(a)–(e) | 2.3(a)–(e) | reworded; remark on Lang's theorem kept |
| §4(a)–(f) | 3.4(a)–(f) | reworded |
| §5(a)–(b) | 3.5(a)–(b) | reworded; route of (b) corrected: F04 (as FIX-DESIGN~2 records: "lower bounds for orders add under products") |
| §6(a)–(e) | 3.6(a)–(e) | reworded |
| §7(a)–(e) | 3.7(a)–(e) | reworded; route of (d) (Lang) corrected: F06 (as FIX-DESIGN~2 records); headline with its status as filed |

The end goal of the filed "Why it matters" opens the Summary in the README's own words.

## Beyond the filed text

1.10 as a section with uniqueness of `a_η`, `d_η` (the filed text cites TransferToTheTorus); the
uniqueness clause of 1.1(c); 2.8 (at the generality of any finite `K` and algebraically closed `k`);
3.9; clause (v) of §2.11; `level_lang` and its three definitions in `Suggested.lean`; the Checks
and library comparisons.

## Doubts about the filed text

- Statuses "a declaration with a closed term in the collection's Lean development": I read OAI26lib
  as text at commit 25d68c0 (DualAbelianFamily.lean in this round, Package.lean from the cache; the
  other files in earlier rounds); nothing was built, so the closed terms are not compiled. Statuses
  carried as filed.
- Filed slip carried in corrected form: the filed (A3) and Addition 8 labels no longer exist under
  those names on the board (see the Filed text table).
