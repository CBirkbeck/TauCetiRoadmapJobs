# FIX-PKG-NeronModelsAndHeightsPartII~3

Repair of the findings of REV-PKG-NeronModelsAndHeightsPartII~2 (one finding, three small corrections,
two format notes). Files changed: `README.md`, `additions.json`, `additions/hrpo-neron-tate-pairing-by-neron-models.md`,
`design/plan.json`; `additions/nm-special-fibre-point-count.md` deleted. `Suggested.lean`, `metadata.toml`
and `sources.toml` are unchanged.

## F01 (P2) — applied differently

The §6.16 unit, its record and its plan entry are dropped. §2.7 (b) now cites RelativeJacobiansAndIntegralCurveModels §4.1 (onto) and NeronModelsAndSemistableAbelianVarieties §2.2 (kernel, Galois-fixed components). Step (e5) of §2.2 cites ReductiveGroupsPartII §RG2.3.7 (c) and NeronModelsAndHeights §2.2 (a), because its `G` is the fibre of the global model over `X`. Needs, Dependencies, Scope, contracts and the label *addition (4)* follow.

## C01 (small correction) — not actionable in this package: the review asks for the plain `§` form once the additions are applied, at the port

A probe copy of the README with `AbelianVarietiesOverFiniteFields §1.9`, `NeronModelsAndSemistableAbelianVarieties §5.8`/`§5.9`, `AbelianSchemesAndArithmeticModuli §A4.15`, `SchemeAndStackFoundations §3.9` and `HeightsRationalPointsAndObstructions §1.20` on the needs lines gives 7 blocking `UNRESOLVED` lines (output under Checks). The package lane's section check applies no unit. The port can sharpen these lines.

## C02 (small correction) — not actionable in this package: a unit carries the next free id of its layer on main; which adder renumbers is decided by the merge order

The rule for additions fixes `SchemeAndStackFoundations §3.9` as the next free id of Layer 3 on main, which still ends at 3.8. The second adder to merge renumbers its addition and its citations. With F01 applied, the `NeronModelsAndSemistableAbelianVarieties §6.16` collision is gone.

## C03 (small correction) — applied

The fourth Check of the unit for HeightsRationalPointsAndObstructions §1.20 said a biadditive pairing vanishes on torsion. It now says: for `A = E₀ ×_k K`, `𝒫` is pulled back from `E₀ × E₀^∨`, so `⟨x, y⟩ = 0` at constant points. The twist by `O(v)`, unrigidified, gives `log q_v` at `(0, 0)`. Needs line adds NeronModelsAndSemistableAbelianVarieties §1.8.

## N01 (format note) — applied

The contract of HeightsRationalPointsAndObstructions now says where each section is used: §§0.10, 0.18–0.21 and 0.34 in step (5) of §3.4, §3.5 and the route of §1.20; §1.6 in the route of §3.6; §§1.10–1.11 on the route of DivisorClassesOnSurfacesOverFiniteFields §4.4; §5.13b in §§3.4 and 3.6.

## N02 (format note) — not actionable in this package: a board package carries the unit alone, and `additions.json` has no field for lines of the supplier's References

The entry for EGA IV₄ in the References of SchemeAndStackFoundations is a list line that the port adds with the unit for §3.9. The unit cites EGA IV₄ at the locators this README gives (Corollaire 21.4.13, p. 361; Proposition 21.4.9, p. 358; Corollaire 21.4.11, p. 360).

## Evidence for the finding and the corrections

### F01

- Verified on content main (`origin/main` bdc3f50). RelativeJacobiansAndIntegralCurveModels §4.1, second paragraph, says that for a Néron model over a henselian DVR the image of `A(K)` in `Φ(k)` is that of `N_k(k)`, that `H¹(k, N⁰_k) = 0` suffices for equality, and that this holds for finite `k` by Lang, so `A(K)/A₀(K) ≅ Φ(k)`. NeronModelsAndSemistableAbelianVarieties §2.2 has the projection faithfully flat with kernel `G⁰` and `π₀(G/k)(k) = π₀(G_{k^sep})^{Gal}`. The count follows in one line.
- Why (e5) differs from the suggested text: RelativeJacobiansAndIntegralCurveModels §4.1 is stated for the special fibre of a Néron model over a DVR. The `G` of (e5) is the fibre at `v` of the Néron model over `X` of NeronModelsAndHeights §2.2 (a). No cited section states that this is a Néron model over `O_v`: NeronModelsAndSemistableAbelianVarieties §1.10 covers étale base change only, and §1.9 has localization only for its glued model, in a Check. ReductiveGroupsPartII §RG2.3.7 (c) applies directly to the exact sequence `0 → G⁰ → G → π₀(G/k_v) → 0` (smooth terms, connected kernel). It is the general Lang statement that RelativeJacobiansAndIntegralCurveModels §4.1 itself imports, so no statement has two owners. It also matches the filed (e5), "Lang's theorem, addition (4)".
- §2.8's sentence "the library's route to NeronModelsAndSemistableAbelianVarieties §§5.9 and 6.16" now ends "§5.9 and to the count of §2.7 (b)".
- The Summary's clause "with the point count of the special fibre" is dropped.
- The *Rational, not geometric, components* Check moved from the unit to §2.7 (nonsplit `I_3` over `𝔽_2`).
- The plan's `gaps` entry `nm-special-fibre-point-count` is removed with its two `gap:` prerequisites (targets 2.2c and 2.7). What states its statement: RelativeJacobiansAndIntegralCurveModels §4.1 and NeronModelsAndSemistableAbelianVarieties §2.2; the count is stated in §2.7 (b) and §2.2 (e5) here.

### C03

The same pattern elsewhere: the README's §3.4 Check on constant points stays. It tests that the constants are finite: over an algebraically closed constant field, constant points of infinite order lie in the kernel. §3.3's last Check already tests the zero-section normalization.

### N01

DivisorClassesOnSurfacesOverFiniteFields §4.4 at its open head needs HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10 and 1.11; §1.6 is used only in the route of §3.6 here.

## The question for the author

The review asks whether the route of the added NeronModelsAndSemistableAbelianVarieties §5.8 is meant to cite the GroupSchemesOverABase section planned by AbelianDualityAndLifting once that section exists. It is not a finding and nothing changed. The route proves étaleness of `[n]` from SchemeAndStackFoundations §§3.8 and 4.1, which are on main. A citation of the planned section can replace that step once the section is written.

## Checks

- **Elaboration.** `lake env lean packages/NeronModelsAndHeightsPartII/Suggested.lean` from the content checkout: exit 0. Output: six warnings `declaration uses sorry` (lines 135, 147, 163, 187, 326, 342), nothing else. The file is unchanged this round, so no `#check @` comparison was needed. No README statement that a Lean declaration carries was changed.
- **Dependency check.**

```
depcheck: 171 roadmaps, 1062 edges, 0 problem(s)
```

  No UPWARD, CYCLE or `moved:` line. RelativeJacobiansAndIntegralCurveModels (ORDER line 94) and ReductiveGroupsPartII are on main and earlier. The counts differ from the review's run (179 roadmaps, 1081 edges): the board checkout and the open pull requests changed between the runs.
- **Section check** (the README as submitted):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against c59372da15fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Section check, probe for C01** (a copy with the plain `§` ids on the needs lines; not submitted):

```
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:267: AbelianVarietiesOverFiniteFields §1.9: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:500: NeronModelsAndSemistableAbelianVarieties §5.8: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:551: NeronModelsAndSemistableAbelianVarieties §5.9: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:598: AbelianSchemesAndArithmeticModuli §A4.15: not in the README
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:783: SchemeAndStackFoundations §3.9: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:784: HeightsRationalPointsAndObstructions §1.20: not in the README
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:832: HeightsRationalPointsAndObstructions §1.20: not in the README
sections: 7 finding(s) against c59372da15fe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Citations** (`roadmaps resolve`): the same four leads as the worker's list, and no Lean name found nowhere. AbelianDualityAndLifting §1.1 and NeronModelsAndHeights §2.2 are sections of accepted designs on the board, earlier in the merge order. AbelianSchemesAndArithmeticModuli §A4.15 and HeightsRationalPointsAndObstructions §1.20 are this package's additions.
- **Ids of the remaining units** on content main: AbelianVarietiesOverFiniteFields Layer 1 ends at 1.8, SchemeAndStackFoundations Layer 3 at 3.8, NeronModelsAndSemistableAbelianVarieties Layer 5 at 5.7, AbelianSchemesAndArithmeticModuli Layer A4 at A4.14, HeightsRationalPointsAndObstructions Layer 1 at 1.19. The six unit ids are still the next free ones.
- **Overlaps.** No open pull request changes this roadmap or drops an id it cites. RelativeJacobiansAndIntegralCurveModels §4.1 and ReductiveGroupsPartII §RG2.3.7 are dropped by no open pull request. The §6.16 entries in the overlap report refer to the deleted unit.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.2 (e5): `#G(k_v) = c_v·#G⁰(k_v)` via RG2.3.7 (c) | split `I_n`; nonsplit `I_5`; additive with `Φ = ℤ/2`; good; `A = 0` | split: `π₀` constant `ℤ/n`, `c_v = n`, `n(q_v − 1) = n·(q_v − 1)`. Nonsplit `I_5`: orbits `{0}`, `{1,4}`, `{2,3}`, `c_v = 1`, `q_v + 1` points on the torus and none on the two non-rational components. Additive: `2·q_v = 2·q_v`. Good: `c_v = 1`. `A = 0`: `G = Spec k_v`, `1 = 1·1` | true | (e5) cites RG2.3.7 (c), NM §2.2, NMH §2.2 (a) |
| the same, negative control on the connected kernel | `𝔾_m → 𝔾_m`, `x ↦ x²`, over `𝔽_q`, `q` odd | kernel `μ₂` not connected; the image is the squares, of index `2` in `q − 1` points, not onto | the hypothesis "`G⁰` connected" is used, and holds | none |
| §2.7 (b) with RelJac §4.1 | split `I_2` over `ℚ_3`; nonsplit `I_3` over `𝔽_2`; good `E` with `a` | `(2/3)·2 = 4/3 = 4/3`; `P_v = 1 + T`, `(3/2)·1 = 3/2 = #N_k(k)/2` with `#N_k(k) = 3`; `1 − a/q + 1/q = (q + 1 − a)/q`, `#Φ = 1` | true; `R` henselian and `k` finite, as RelJac §4.1 asks | route cites RelJac §4.1 and NM §2.2 |
| §2.7 Check added (rational components) | nonsplit `I_3`, `q = 2`; geometric count instead | `#Φ_A(k) = 1` (only `0` fixed by `−1` on `ℤ/3`); `3/2`; with `3`: `9/2 ≠ 3/2` | separates rational from geometric count | added |
| Conventions label *addition (4)* | — | names the count and its two citations; no statement changed | consistent with §2.7 (b) and the contracts | reworded |
| HRPO §1.20 Check 4 (C03) | `A = E₀ ×_k K`, `x = y = 0`; constant `x, y`; twist by `O(v)`, `k = 𝔽_2`, `[k(v):k] = 3` | `s*𝒫 = (x,y)*P₀` pulled back from `Spec k`, degree `0`, `⟨x,y⟩ = 0`; twisted value `log 2·3 = log 8 = log q_v ≠ 0` at `(0,0)`, against biadditivity (`⟨0,0⟩ = 0`) | separates the rigidified extension from the twisted one | replaced |
| §3.4 Check on constant points (pattern search) | `x` constant, `y` nonconstant | `s*𝒫 = s_y*(P₀|_{x}×E₀^∨)`, algebraically trivial on `E₀^∨`, pulled back to degree `0`, so `h(x, ·) = 0`; over finite `k`, `E₀(k)` is finite, hence torsion | true, tests finiteness of constants | none |
| Summary sentence | — | NM §5.9, AVFF §1.9 and HRPO §1.20 are units of this package | true | clause dropped |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | NeronModelsAndHeights (§§2.2, 3.4) | accepted design on board main | yes | (a) "Component counts": `c_v(G) = #π₀(G_v/κ(v))(κ(v)) ≥ 1`; (b) (4); §3.4 (c) volume |
| 2.2 | AbelianDualityAndLifting (§2.4) | accepted design on board main | yes | unchanged citation |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head #8589 | yes | unchanged citation |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head #8864 | yes | unchanged citation |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.2 | main | yes | §2.2: projection faithfully flat, kernel `G⁰`, rational components Galois-fixed |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 5 (§5.8) | this package's unit | yes | unchanged |
| 2.2 | ReductiveGroupsPartII §RG2.3.7 | main | yes | (c): `1 → H′ → H → H″ → 1` exact, smooth terms, `H′` connected ⇒ `H(F_q) ↠ H″(F_q)` |
| 2.2 | SchemeAndStackFoundations §§0.14, 2.1 and 2.11 | main | yes | unchanged citation |
| 2.2 | EtaleCohomologyFoundations §F.3a | main | yes | unchanged citation |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.2 | main | yes | identity component; kernel `N⁰_k`, Galois-fixed components |
| 2.7 | NeronModelsAndSemistableAbelianVarieties Layer 5 (§5.9) | this package's unit | yes | unchanged |
| 2.7 | RelativeJacobiansAndIntegralCurveModels §4.1 | main | yes | henselian DVR, finite `k`: `N_k(k) → Φ(k)` onto, `A(K)/A₀(K) ≅ Φ(k)` |
| 2.7 | ArithmeticGaloisRepresentations §6.3 | main | yes | unchanged citation |
| HeightsRationalPointsAndObstructions §1.20 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | abelian schemes are Néron models (new Check) |

## Notes for the maintainer

- The unit `additions/nm-special-fibre-point-count.md` (NeronModelsAndSemistableAbelianVarieties §6.16) is withdrawn. No roadmap on main, in an open pull request or in a board package cites this package's §6.16 or the label *addition (4)* (searched with `roadmaps grep` and over `packages/*`). The overlap report's §6.16 collision with DivisorClassesOnSurfacesOverFiniteFieldsPartIII is about that roadmap's own §6.16 (a localization description); it is gone for this package.
- New supplier edges: RelativeJacobiansAndIntegralCurveModels §4.1 (from §2.7) and ReductiveGroupsPartII §RG2.3.7 (from §2.2; it was already a contract for the route of AbelianVarietiesOverFiniteFields §1.9). Both are on main. RelativeJacobiansAndIntegralCurveModels consumes neither this roadmap nor its family.
- At the port, once the six units are applied, the parenthesis forms on the needs lines can become plain `§` citations (C01). The References of SchemeAndStackFoundations need the EGA IV₄ entry (N02).
- Ownership against open work: the count is stated here, and its two inputs are cited from roadmaps on main. Open pull requests were searched for the label and the count (`roadmaps grep`).

## Beyond the filed text

- §2.7 Checks: the nonsplit `I_3` check, which the withdrawn unit had carried.
- The Check of HeightsRationalPointsAndObstructions §1.20 on constant points (C03), and NeronModelsAndSemistableAbelianVarieties §1.8 on that unit's needs line.

## Doubts about the filed text

None new. The filed addition (4) asks for a section of NeronModelsAndSemistableAbelianVarieties. Its statement is stated on main (surjectivity in RelativeJacobiansAndIntegralCurveModels §4.1, the Galois-fixed description in NeronModelsAndSemistableAbelianVarieties §2.2), so it is carried as those citations. The cited surjectivity is stated for henselian `R`, which covers the filed "`R` complete".

## Filed text

| filed section (board issue 45399) | where in the roadmap | status |
| --- | --- | --- |
| §1 Needs, addition (4) | Conventions label *addition (4)*; §2.7 (b) route; contract of RelativeJacobiansAndIntegralCurveModels | cited: RelativeJacobiansAndIntegralCurveModels §4.1 (`N_k(k) → Φ_A(k)` onto for finite `k`, henselian `R`) and NeronModelsAndSemistableAbelianVarieties §2.2 (kernel `N⁰_k`, `Φ_A(k)` = Galois-fixed components); the count `#N_k(k) = #Φ_A(k)·#N⁰_k(k)` is stated in §2.7 (b)'s route. Its "read with (1), (3)" sentence stays §2.7 (b), statement unchanged |
| §2 (e), step (e5) | §2.2 (e5) | reworded: "Lang's theorem, addition (4)" carried as ReductiveGroupsPartII §RG2.3.7 (c) with NeronModelsAndSemistableAbelianVarieties §2.2 and NeronModelsAndHeights §2.2 (a); T2 kept |
| §1 Needs, addition (5) | HeightsRationalPointsAndObstructions §1.20 (unit) | statement same; one Check replaced (C03) and §1.8 added to the needs line |
