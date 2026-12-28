# FIX-PKG-NeronModelsAndHeightsPartII~2

Repair of the package after the review `REV-PKG-NeronModelsAndHeightsPartII` (one finding, F01, five
small corrections and three format notes). All edits are in `packages/NeronModelsAndHeightsPartII/`:
`README.md`, the module docstring of `Suggested.lean`, `sources.toml` (one locator) and four units
under `additions/` (`hrpo-neron-tate-pairing-by-neron-models.md`, `nm-henselian-torsion-smooth-groups.md`,
`nm-local-polynomial-identity-component.md`, `avff-frobenius-polynomial-smooth-connected-groups.md`).
`additions.json`, `metadata.toml` and `design/plan.json` are unchanged: every addition keeps its slug,
supplier, layer and id, and no `gaps` entry of the plan turned out to be stated already (F01 removes
half of one clause of an addition, not the addition).

## F01 (P2) — applied

Verified: DivisorClassesOnSurfacesOverFiniteFields §4.4 at the head of its open pull request states
(b) the Néron–Tate pairing `A(K) × A^∨(K) → ℝ` through the Poincaré bundle, `log q` times the form of
HeightsRationalPointsAndObstructions §0.21 for the polarized function field of its §0.10, (c)
nondegeneracy modulo torsion with `rank A(K) = rank A^∨(K)`, and (d) `Reg(A/K) ≠ 0`. That is the second
half of clause (d) of the added HeightsRationalPointsAndObstructions §1.20, and DivisorClassesOnSurfacesOverFiniteFields
is earlier in the merge order (entry 549, this roadmap 555), so by the rule on additions it is cited,
not stated again. HeightsRationalPointsAndObstructions is on main and cannot cite it, so the citation
sits in this roadmap, as the review proposes.

Changes. §1.20 (d): "…[k(v):k]; its left and right kernels are the torsion subgroups, and the absolute
value of its determinant … is positive." → "…[k(v):k]." Its route for (d) loses the kernel and
determinant argument (§§1.10, 1.11, the diagonal formula with A1.5) and now derives the identification
"through a polarization, the form of §0.21" from AbelianSchemesAndArithmeticModuli A2.3:
`(id × φ_L)^*P = m^*L − p₁^*L − p₂^*L`, so `⟨x, φ_L(y)⟩ = log q·(ĥ_L(x+y) − ĥ_L(x) − ĥ_L(y))`. Its needs
line drops `1.10`, `1.11` and `A1.5`; the Conrad locators drop Theorem 9.15 and Corollary 9.17 (now
cited nowhere; also removed from `## References` and from the `Conrad06` locator in `sources.toml`).
Checks of §1.20: the first no longer speaks of a determinant; the second computes `⟨x, fx⟩` through the
form of §0.21; the fourth ends "on which a biadditive real pairing vanishes" instead of "as (d) requires"
(it cannot point at DivisorClassesOnSurfacesOverFiniteFields from a roadmap on main).

In this README, step (5) of §3.4: "…whose left and right kernels are the torsion subgroups (§1.20 (d)
there)…" → the pairing is identified by §1.20 (d) with the Néron–Tate pairing of
DivisorClassesOnSurfacesOverFiniteFields §4.4 (b); nondegeneracy and equal ranks are §4.4 (c), and
`r = |det(h(x_i, y_j))| = Reg(A/K)/(log p)^n > 0` by §4.4 (d). The *Needs:* line of §3.4 and the Layer 3
Dependencies paragraph add DivisorClassesOnSurfacesOverFiniteFields §4.4. Same pattern elsewhere: the
supplier contract of HeightsRationalPointsAndObstructions §1.20 ("its kernels are the torsion subgroups
and its regulator is positive" removed, the citation of §4.4 (c)–(d) added; §§1.10 and 1.11 now listed
as on the route of §4.4), and the contract of DivisorClassesOnSurfacesOverFiniteFields (§4.4 (b)–(d)
consumed by step (5) of §3.4, no longer "for comparison" only). The Scope sentence that leaves the
nondegeneracy and `Reg(A/K) ≠ 0` to DivisorClassesOnSurfacesOverFiniteFields §4.4 is now true as
written and is unchanged.

## C02 (small correction) — applied differently

The review asks the needs lines to read `AbelianVarietiesOverFiniteFields §1.9`, …,
`NeronModelsAndHeights §§2.2, 2.3 and 3.4`, `AbelianDualityAndLifting §2.4`. I tested that form on a
scratch copy: the section check gives `UNRESOLVED … AbelianVarietiesOverFiniteFields §1.9: mentioned in
the README, never defined` and `UNRESOLVED … NeronModelsAndHeights §2.2: no roadmap has that name` (and
§3.4), because the additions are not on main yet and the two base roadmaps of the family are accepted
board designs, in no roadmap folder. An `UNRESOLVED` line is a defect of the README for the worker, so the
signed form cannot stand at this stage; the review itself conditions it on the additions being in their
suppliers. Applied instead: every such citation now carries its id inside the parenthesis, for example
`AbelianVarietiesOverFiniteFields Layer 1 (its section §1.9, on …)`, `NeronModelsAndHeights (its
sections §§2.2 and 3.4, on …)`, `AbelianDualityAndLifting (its section §2.4, on the dual)`, on the needs
lines of §§1.6, 2.2, 2.7, 2.8, 3.4 and 3.5; the Conventions paragraph on these citations says so. Checked
mechanically: the section check gives 0 findings with this form, and the section edges read by the
content repository's `gen_goals` from the README before and after the change are identical (196 edges,
empty diff), so the parenthetical ids create no edge to this roadmap's own §§2.2 and 3.4. When the
additions reach their suppliers, the signed form becomes possible; the Conventions paragraph keeps its
place until then.

## C03 (small correction) — not actionable in this package: the ids are fixed by the rule for additions, and which pull request keeps them is decided by the merge order

Verified at the heads: SchemeAndStackFoundations §3.9 is also added by roadmap pull requests 8224, 8268
and 8864, and NeronModelsAndSemistableAbelianVarieties §6.16 by 8864. A unit must carry the next free id
of its layer on main (3.9 and 6.16 are), so the package cannot choose another one; the second to merge
renumbers its addition and its citations. The mention in step (2) of §3.4 of the section that
DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds to SchemeAndStackFoundations Layer 3 is by its
subject, with no number, so it cannot come to point at this package's §3.9. No edit.

## Small corrections and format notes applied

- C01: the module docstring of `Suggested.lean` now says that the pins give the action at each finite
  level (Tau Ceti `CategoryTheory.Sheaf.H.pullback` with `AlgebraicGeometry.Scheme.Hom.smallEtalePullback`
  and `AlgebraicGeometry.Scheme.Hom.smallEtalePullbackConstantSheafIso`, checked at
  `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean` and
  `TauCeti/AlgebraicGeometry/Sites/Etale/Pullback.lean`) and that what is missing is the `ℓ`-adic carrier
  (no limit over `n` with a `ℚ_ℓ`-structure; `EllAdicCohomology` a bare group). Conclusion unchanged.
- C04: `5.0a` removed from the needs line of the added NeronModelsAndSemistableAbelianVarieties §5.8 and
  `5.6` from that of §5.9; the statement of §5.9 now takes `P_v(A, T)` from ArithmeticGaloisRepresentations
  §6.3 **Local Euler factors** (already on its line), as the filed addition (3) does, and says that the
  integrality and independence of `ℓ` of 5.6 are not used. NeronModelsAndSemistableAbelianVarieties §5.6
  itself says that the polynomial is defined there.
- C05: the route of §1.20 (e) now proves that `(id, s′)^*𝒫` is rigidified: the restriction of `𝒫` to
  the zero section times `M⁰` has trivial generic fibre (`P` rigidified along `{0} × A^∨`), so it is
  pulled back from `X` by SchemeAndStackFoundations §3.9, and its pullback along the zero section of
  `M⁰` is `𝒫` along the zero section, trivial; so it is trivial and `(0, s′)^*𝒫` is trivial. This is the
  step the filed addition (5) (e) has.
- N01: the Conventions name Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme` as the carrier of
  AbelianSchemesAndArithmeticModuli Layer A0 (its §A0.1 has the same fields); §3.6 lists it on its needs
  line and in the Dependencies; the Tau Ceti supplier contract lists it.
- N02: `TateModule` → `TauCeti.TateModule` in the statements and needs lines of the added
  AbelianVarietiesOverFiniteFields §1.9 and NeronModelsAndSemistableAbelianVarieties §5.8.
- N03: §1.9 now says it is stated with geometric Frobenius, while `π_A` of the supplier's Conventions
  is arithmetic, and that geometric Frobenius is `π_A⁻¹` on `V_ℓ A` (WeightsInEtaleCohomology §2.1), so
  `P^geom_A` is `q^(−g)` times the reverse of `P_A`. It does not say "the one section": AbelianVarietiesOverFiniteFields
  §1.5 also speaks of geometric Frobenius on `H¹`.

## The question for the author

§3.6 stays out of `Suggested.lean`: it is a corollary of NeronModelsAndSemistableAbelianVarieties §1.8
and HeightsRationalPointsAndObstructions §5.13b, not a headline, and the weak Mordell–Weil hypothesis
of §3.4 (a) is a class of the formal library that §3.6 discharges; the Summary's list of headline
theorems does not include it. No change.

## Checks

- `lake env lean packages/NeronModelsAndHeightsPartII/Suggested.lean` (from the content checkout):
  exit 0; six warnings `declaration uses sorry` (lines 135, 147, 163, 187, 326, 342), nothing else. Only
  the module docstring changed; no declaration changed.
- `#check @name` for all 24 declarations, appended to one scratch copy of the file and elaborated once:
  exit 0, the same six `sorry` warnings. The declarations are unchanged (the diff of the file is the
  module docstring only), and the printed types agree with the worker's list of elaborated signatures
  (all 24 compared by script, after removing the prefixes of the namespaces the file opens): nothing
  changed.
- Dependency check (`gate --depcheck … --movable`):

  ```
  depcheck: 178 roadmaps, 1080 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line.
- Section check (`gate --sections`):

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
  sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  The same check on the README before this round gave 0 findings; on a scratch copy with the signed
  ids the review proposes for C02 it gave 3 `UNRESOLVED` lines (quoted under C02).

- Section edges (content repository's `gen_goals`, README before and after, on a scratch tree of main's
  READMEs): 196 edges each, identical.
- Package additions (worker `additions.package_problems`): 0 problems. `additions.apply_package` applies
  all seven units (no problems); supplier section checks on the applied READMEs against main's:
  NeronModelsAndSemistableAbelianVarieties with §§5.8, 5.9 and 6.16 applied, 0 finding(s) against main
  (main itself: 0); HeightsRationalPointsAndObstructions with §1.20 applied, 0 finding(s) against main
  (main itself has three older `UNRESOLVED` lines, `§2d`, `LocalFieldsRamification Layer 4` and `§IG.2.5`,
  none in the unit); AbelianVarietiesOverFiniteFields with §1.9 applied, 0 finding(s) against main (main itself: 0). The
  units whose needs lines changed are these three suppliers' (§§1.9, 5.8, 5.9, 1.20).
- Report checks (worker's `replies.coverage_problems`, `additions.citation_table_problems`,
  `board.file_problems` on every changed file, `depgraph.sign_problems`): none. Text scans of the README
  and the seven units (process residue, LaTeX, pull-request numbers, private paths): none.
  `sources check` on the manifest: 0 problems.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.20 (d), first half (kept) | `A = 0`; elliptic `E`, `L = O(O)`, `k = 𝔽₄`, `ĥ_L(x) = 1`; a place of degree 3 | `A = 0`: both sides `0`. `⟨x, φ_L x⟩ = log 4·b_L(x, x) = log 4·(ĥ_L(2x) − 2ĥ_L(x)) = log 4·(4 − 2) = 2 log 4`; diagonal class `[2]^*L − 2L = 4L − 2L = 2L`, `ĥ_(2L)(x) = 2`, agreeing. Weights: `λ(O(v)) = log 4·3 = log 64 = log q_v`, and §0.10 weight `[k(v):k] = 3`, ratio `log 4 = log q` | true | route now via A2.3 |
| §1.20 (d), second half (removed) | — | stated by DivisorClassesOnSurfacesOverFiniteFields §4.4 (c)–(d) | cited | F01 |
| §1.20 (e), rigidification step | `y = 0`; `n = 1`; wrong model without the step | `y = 0`: `(id, 0)^*𝒫` rigidified with trivial generic fibre, so trivial, `⟨x, 0⟩ = 0`. `n = 1`: `(id, s′)^*𝒫 = 𝒫_y`. Without the step, `(id, s′)^*𝒫` is only `n𝒫_y + π^*E`; for `E = O(v)` the formula would be off by `log q_v/n`. With it, `E = e_M^*(𝒫|_(0 × M⁰)) = (0, 0)^*𝒫 = 0` | true | C05 |
| §3.4 (b), step (5) | rank 0; rank 1 with `D = E`, `y = φ(x)`; `P ↦ −P`; `q = p^f` | rank 0: `n = 0`, `Reg = 1`, `r = 1 = 1/(log p)^0`. Rank 1: `h(x, φx) = ⟨x, φx⟩/log p = (log q/log p)·b(x, x) = f·2ĥ(x) > 0`, `r = |h(x, y_1)|` for a generator `y_1`. `−P`: `h ↦ −h`, `|det|` and `Reg` unchanged. `log q/log p = f ∈ ℤ`, so `h` is `ℚ`-valued as §3.3 (b) asks | true | F01 |
| NeronModelsAndSemistableAbelianVarieties §5.8, needs without 5.0a | `𝔾_m/ℤ_3`, `n = 2`; `𝔾_m/ℤ_2`, `n = 2` | `{±1} → {1, 2}` bijective; `{±1} → {1}` not injective (`n` not invertible), excluded by the hypothesis; route uses only SchemeAndStackFoundations §§0.14, 3.8, 4.1 | true | C04 |
| NeronModelsAndSemistableAbelianVarieties §5.9, `P_v` of ArithmeticGaloisRepresentations §6.3 | split, nonsplit, additive, good | `det(1 − qT·q⁻¹) = 1 − T`; `det(1 − qT·(−q⁻¹)) = 1 + T`; `V_ℓ = 0` gives `1`; `(1 − qα⁻¹T)(1 − qᾱ⁻¹T) = 1 − aT + qT²` (`αᾱ = q`); the four values of NeronModelsAndSemistableAbelianVarieties §5.6 and of Mathlib `WeierstrassCurve.localPolynomial` | true | C04 |
| AbelianVarietiesOverFiniteFields §1.9, geometric-Frobenius clause | elliptic `E`, `P_E = T² − aT + q`; wrong variant "the reverse of `P_A`" | reverse `1 − aX + qX²`, times `q⁻¹`: `X² − (a/q)X + 1/q`, monic, roots `α⁻¹, ᾱ⁻¹` = eigenvalues of `π_E⁻¹`; the reverse alone has leading coefficient `q`, not monic | true | N03 |
| Conventions: abelian scheme = Tau Ceti `AbelianScheme` | `AbelianScheme.identity` over `S`; `𝔾_m` over `S`; AbelianSchemesAndArithmeticModuli §A0.1 | relative dimension `0` abelian scheme `S → S`; `𝔾_m` not proper, excluded; §A0.1 bundles `toOver`, `GrpObj`, `IsProper`, `Smooth`, `GeometricallyConnected`, as the Tau Ceti structure | true | N01 |
| docstring, not statable | finite level versus `ℓ`-adic | `Sheaf.H.pullback` exists (`Pullback.lean`, line 111) with `smallEtalePullback` (line 280) and `smallEtalePullbackConstantSheafIso` (line 437); no `Module` instance on `Sheaf.H` found in Mathlib's `SheafCohomology` or Tau Ceti; `EllAdicCohomology` an additive group | conclusion stands | C01 |

## Supplier citations of the changed sections

The changed sections of the README are §§1.6, 2.2, 2.7, 2.8 (needs lines: ids added in parentheses),
3.4 (step (5) and needs), 3.5 (needs) and 3.6 (needs); the changed units are AbelianVarietiesOverFiniteFields
§1.9, NeronModelsAndSemistableAbelianVarieties §§5.8 and 5.9 and HeightsRationalPointsAndObstructions §1.20.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.6 | AbelianVarietiesOverFiniteFields Layer 1 (§1.9) | this package's addition | yes | (a)–(c) |
| 2.2 | NeronModelsAndHeights (§§2.2, 3.4) | accepted design on the board | yes | Néron models with `c_v`, clause (4); local volume |
| 2.2 | AbelianDualityAndLifting (§2.4) | accepted design on the board | yes | the dual, isogeny, rows, torsion, multiplication |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | representing predicate |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | bases, places, completions |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 | main | yes | identity component, component group |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 5 (§5.8) | this package's addition | yes | (e4) |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 6 (§6.16) | this package's addition | yes | (e5) |
| 2.2 | SchemeAndStackFoundations §§0.14, 2.1, 2.11 | main | yes | henselian lifting, pullback, Kummer sequence |
| 2.2 | EtaleCohomologyFoundations §F.3a | main | yes | inertia of a henselian trait |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 | main | yes | |
| 2.7 | NeronModelsAndSemistableAbelianVarieties Layer 5 (§5.9) | this package's addition | yes | formula through `N⁰_k` |
| 2.7 | NeronModelsAndSemistableAbelianVarieties Layer 6 (§6.16) | this package's addition | yes | `#N_k(k) = #Φ_A(k)·#N⁰_k(k)` |
| 2.7 | ArithmeticGaloisRepresentations §6.3 | main | yes | **Local Euler factors** |
| 2.8 | AbelianDualityAndLifting (§2.4) | accepted design on the board | yes | |
| 2.8 | AbelianSchemesAndArithmeticModuli Layer A4 (§A4.15) | this package's addition | yes | equivariant `H¹ ≅ V_ℓ A(−1)` |
| 2.8 | ArithmeticGaloisRepresentations §6.3 | main | yes | |
| 2.8 | NeronModelsAndSemistableAbelianVarieties §5.6 | main | yes | independence of `ℓ` |
| 2.8 | EtaleCohomologyFoundations §F.3a | main | yes | |
| 3.4 | NeronModelsAndHeights (§§2.2, 2.3) | accepted design on the board | yes | Néron and identity models |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | duality |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §2.1 | main | yes | identity component |
| 3.4 | SchemeAndStackFoundations §3.4 | main | yes | classes and Weil divisors |
| 3.4 | SchemeAndStackFoundations Layer 3 (§3.9) | this package's addition | yes | kernel of restriction to the generic fibre |
| 3.4 | HeightsRationalPointsAndObstructions §5.13b | main | yes | finite generation |
| 3.4 | HeightsRationalPointsAndObstructions Layer 1 (§1.20) | this package's addition | yes | (a), (b), (d) first half |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §4.4 | open head (roadmap pull request 8015) | yes | (b) pairing, (c) nondegeneracy and equal ranks, (d) `Reg(A/K) ≠ 0` |
| 3.5 | NeronModelsAndHeights (§§2.2, 2.3) | accepted design on the board | yes | |
| 3.5 | HeightsRationalPointsAndObstructions §0.34 | main | yes | model and local heights agree |
| 3.5 | HeightsRationalPointsAndObstructions Layer 1 (§1.20) | this package's addition | yes | (c) |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | |
| 3.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | abelian schemes are Néron models |
| 3.6 | HeightsRationalPointsAndObstructions §5.13b | main | yes | |
| AbelianVarietiesOverFiniteFields §1.9 | NeronModelsAndSemistableAbelianVarieties §2.3 | main | yes | Chevalley decomposition |
| AbelianVarietiesOverFiniteFields §1.9 | ReductiveGroupsPartII §RG2.3.7 | main | yes | Lang's theorem |
| AbelianVarietiesOverFiniteFields §1.9 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | main | yes | unipotent groups are affine spaces |
| AbelianVarietiesOverFiniteFields §1.9 | AdelicAlgebraicGroups §2.4 | main | yes | order of a torus |
| AbelianVarietiesOverFiniteFields §1.9 | WeightsInEtaleCohomology §2.1 | main | yes | geometric Frobenius is `π_A⁻¹` on `V_ℓ A` |
| NeronModelsAndSemistableAbelianVarieties §5.8 | SchemeAndStackFoundations §§0.14, 3.8, 4.1 | main | yes | henselian sections, invariant differentials, étale criterion |
| NeronModelsAndSemistableAbelianVarieties §5.9 | ArithmeticGaloisRepresentations §6.3 | main | yes | definition of `P_v(A, T)` |
| NeronModelsAndSemistableAbelianVarieties §5.9 | AbelianSchemesAndArithmeticModuli §A4.1 | main | yes | dual and polarized pairings |
| HeightsRationalPointsAndObstructions §1.20 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3 | main | yes | Poincaré bundle; `(id × φ_L)^*P = m^*L − p₁^*L − p₂^*L` |
| HeightsRationalPointsAndObstructions §1.20 | NeronModelsAndSemistableAbelianVarieties §§1.1, 1.9, 2.1, 2.2 | main | yes | |
| HeightsRationalPointsAndObstructions §1.20 | SchemeAndStackFoundations §3.4 | main | yes | |
| HeightsRationalPointsAndObstructions §1.20 | SchemeAndStackFoundations Layer 3 (§3.9) | this package's addition | yes | |

## Beyond the filed text

- The id of each added section and of each section of NeronModelsAndHeights and AbelianDualityAndLifting
  in parentheses on the needs lines (C02), and the Conventions sentence on that form.
- Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme` named in the Conventions, on the needs line of
  §3.6 and in the Tau Ceti supplier contract (N01).
- In AbelianVarietiesOverFiniteFields §1.9, the sentence on geometric versus arithmetic Frobenius (N03).
- DivisorClassesOnSurfacesOverFiniteFields §4.4 (b)–(d) cited in step (5) of §3.4 and on its needs line
  (F01).

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §1, addition (1) | AbelianVarietiesOverFiniteFields §1.9 (unit) | reworded (a sentence on the direction of Frobenius; Tau Ceti name in full) |
| §1, addition (3) | NeronModelsAndSemistableAbelianVarieties §5.9 (unit) | same (`P_v(A, T)` of ArithmeticGaloisRepresentations §6.3, as filed; needs line without 5.6) |
| §1, addition (3c) | NeronModelsAndSemistableAbelianVarieties §5.8 (unit) | same (needs line without 5.0a) |
| §1, addition (5), clauses (a)–(c), (e) | HeightsRationalPointsAndObstructions §1.20 (unit) | same (route of (e) now has the filed step on the zero section times `M⁰`) |
| §1, addition (5), clause (d) | HeightsRationalPointsAndObstructions §1.20 (d) (unit) and §3.4 step (5) | first half same; second half (kernels are the torsion, positive determinant) cited: DivisorClassesOnSurfacesOverFiniteFields §4.4 (c)–(d), which states nondegeneracy modulo torsion with equal ranks and `Reg(A/K) ≠ 0` for the pairing through the Poincaré bundle; it is the same pairing by the first half of (d) |
| §4 (b), the Mordell–Weil package, its route | §3.4 (b), step (5) | reworded (the kernels and the regulator from DivisorClassesOnSurfacesOverFiniteFields §4.4 instead of §1.20 (d)); statement same |
