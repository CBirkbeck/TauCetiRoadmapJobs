# FIX-RT-NeronModelsAndHeightsPartII~1

This round repairs red-team round 1 on pull request 48285: pass a has one finding, three small corrections and one format note; pass b has one finding, one small correction and one format note. Files changed: `README.md`, `additions/nm-local-polynomial-identity-component.md` and `additions/hrpo-neron-tate-pairing-by-neron-models.md`. Files unchanged: `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, `design/plan.json`, and the other four units.

## RT-NeronModelsAndHeightsPartII~1a/F01 (P2) — applied

§3.5 (model): "the projective `A × D`" → `A × D` projective (AbelianSchemesAndArithmeticModuli §A2.8 (1)); `P ⊗ H^m`, `H^m` very ample (AlgebraicModuliForArithmeticGeometry §1.4). §2.8 route and unit §5.9: the polarization over `K` is now owned (§§A2.8 (1), A2.5). Unit §1.20 (d) gets the same repair (pattern). Needs, Dependencies and contracts follow.

## RT-NeronModelsAndHeightsPartII~1b/F01 (P2) — applied

Needs of §2.2: `NeronModelsAndHeights (its sections §§2.2 and 3.4, on …)` → `NeronModelsAndHeights §§2.2 and 3.4`; of §§3.4 and 3.5: `(its sections §§2.2 and 2.3, on …)` → `NeronModelsAndHeights §§2.2 and 2.3`. The Conventions paragraph keeps the parenthetical form for AbelianDualityAndLifting and the six added sections only.

## Evidence

### 1a/F01

- **The finding holds.** Tau Ceti's `AbelianVariety` (`AlgebraicGeometry/AbelianVariety/Basic.lean`, structure at line 78) has only `grpObj`, `isProper` and `geometricallyIntegral`, so nothing cited made an abelian variety projective.
- **AbelianSchemesAndArithmeticModuli on content main** (`ce70b86c1`):
  - §A2.8 (1): "An abelian scheme over a Noetherian normal base is projective." `Spec K` is both.
  - §A2.5 API `Polarization.ofAmple`: a relatively ample `L` gives the polarization `φ_L`.
  - Their needs lines (A1.5, A2.1–A2.6, AlgebraicModuliForArithmeticGeometry Layer 1, JacobianChallenge Layer E) do not reach this roadmap, NeronModelsAndSemistableAbelianVarieties or HeightsRationalPointsAndObstructions. So no cycle arises.
- **Why AlgebraicModuliForArithmeticGeometry §1.4 too.** The review's suggested repair (§A2.8 alone, with (4)) gives very ample *powers of an ample* class on each fibre. It does not write an arbitrary `P` as a difference of very ample classes. §1.4 `amplePowersAndFixedTwists` does: for `Y → S` proper over a Noetherian `S`, an `f`-ample `H` and a fixed invertible `B`, the classes `B ⊗ H^m` and `H^m` are relatively very ample for all large `m` (Stacks 01VT, 01VU). Here `S = Spec K` and `B = P`, so the (model) step needs both citations. AlgebraicModuliForArithmeticGeometry is on main (merge order line 45).
- **Same pattern elsewhere.** The route of the added HeightsRationalPointsAndObstructions §1.20 (d) also chooses "a symmetric ample `L`" on `A` over `K`. It now says why one exists: `A` is projective (AbelianSchemesAndArithmeticModuli §A2.8 (1)), and `L′ ⊗ [−1]^*L′` is symmetric and ample for an ample `L′`. §A2.8 is on its needs line.
- **Places checked and left unchanged:**
  - The library route of §3.4 takes `f` from the polarization clause of AbelianDualityAndLifting §2.4.
  - §2.2 (d) takes the dual and an isogeny from AbelianDualityAndLifting §2.4.
  - The very ample bundle on `G` in the library route comes from NeronModelsAndHeights §2.2 (b) (2).

### 1b/F01

- **Section check before the change.** It read open heads for DivisorClassesOnSurfacesOverFiniteFields and its Parts II and III only, so NeronModelsAndHeights was absent.
- **Section check after the change.** It also reads "NeronModelsAndHeights (#9780 at 9bc9937)" and reports 0 findings, with no cycle (output below).
- **Merge order.** NeronModelsAndHeights is roadmap pull request 9780, which adds a new roadmap folder; it is at merge order line 554, just before this roadmap at 555, so citing it is allowed. Its head has §2.2, §2.3 and §3.4 under those numbers.
- **AbelianDualityAndLifting keeps the parenthetical form.** It has no pull request (absent from `roadmaps list`), so it is still cited by name with the section in parentheses, as are the six added sections.

## Small corrections and format notes

All were applied; no section was needed for them. For the record:

- **1a/C01.** The §2.7 Check now reads "which is not the factor `1 − T` of NeronModelsAndSemistableAbelianVarieties §5.6". On main, §5.6's first Check gives `1 − T` at a split Tate curve and excludes `1 − qT`.
- **1a/C02.** §3.6 now says that for `S = 𝕋_p` and `n` prime to `p`, HeightsRationalPointsAndObstructions §1.6 also gives finiteness for the generic fibre over `𝔽_p(T)`, as a comparison the route does not use. The HeightsRationalPointsAndObstructions contract now reads "for comparison in §3.6".
- **1a/N01 and 1b/C01 (one repair).** Step (1) of §3.4, the library route of §3.4 and the NeronModelsAndHeights contract now say "H-quasi-projective" and "(R₀)_k for the constant field `k`, which (R₀) gives for a base of universe `0`". Step (1) defines the term as NeronModelsAndHeights does in its Conventions: a quasi-compact immersion into some `ℙⁿ_X`, Stacks 01VW. Pass a glosses it as "finite type with a relatively ample invertible sheaf". NeronModelsAndHeights's Conventions explicitly do not use that meaning, so I followed the supplier's definition.
- **1a/C03 and 1b/N01.** Both say that SchemeAndStackFoundations §3.9 is also added by DivisorClassesOnSurfacesOverFiniteFieldsPartIII and two TwistedBundlesAndHermitianPencils packages. This is a remark for the port: the second to merge renumbers its addition and its citations. It asks for no change. §3.9 is still the next free id of Layer 3 on main.

## Checks

**Elaboration.** `lake env lean packages/NeronModelsAndHeightsPartII/Suggested.lean`, run from the content checkout, exits 0. The output is six warnings `declaration uses sorry` (lines 135, 147, 163, 187, 326, 342) and nothing else. The file is unchanged, and no README statement carried by a Lean declaration changed: only routes, needs lines, Checks and contracts did. So no `#check @` comparison was needed.

**Dependency check.**

```
depcheck: 160 roadmaps, 1047 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against ce70b86c106c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations** (`roadmaps resolve`). It returns the same three leads as before:
- AbelianDualityAndLifting §1.1: an accepted board design.
- AbelianSchemesAndArithmeticModuli §A4.15 and HeightsRationalPointsAndObstructions §1.20: this package's units.

No Lean name is found nowhere. The new citations (AbelianSchemesAndArithmeticModuli §§A2.5 and A2.8, AlgebraicModuliForArithmeticGeometry §1.4) resolve.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.2 | NeronModelsAndHeights §§2.2 and 3.4 | open head (new roadmap) | yes | §2.2 (a) `c_v`, (b) (4); §3.4 (c) local volume |
| 2.8 | AbelianSchemesAndArithmeticModuli §§A2.5 and A2.8 | main | yes | (1) projective over a Noetherian normal base; `Polarization.ofAmple` |
| 3.4 | NeronModelsAndHeights §§2.2 and 2.3 | open head | yes | §2.3 (b), (c): every clause but H-quasi-projectivity, and that one given §2.2 (b) (2) |
| 3.5 | NeronModelsAndHeights §§2.2 and 2.3 | open head | yes | identity models for (bound) |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.8 | main | yes | `A × D` projective over `K` |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | `B ⊗ H^m`, `H^m` very ample for large `m`, proper over Noetherian `S` |
| NeronModelsAndSemistableAbelianVarieties §5.9 (unit) | AbelianSchemesAndArithmeticModuli §§A2.5, A2.8 and A4.1 | main | yes | a polarization over `K` exists |
| HeightsRationalPointsAndObstructions §1.20 (unit) | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.8 | main | yes | an ample, hence a symmetric ample, `L` on `A` exists |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.5 (model) route | `A = D = 0`; `A = D = E` an elliptic curve | `A × D = Spec K`, `H = O`, `P ⊗ H^m = O` gives `Spec K → ℙ⁰`, image in `X × ℙ⁰ × ℙ⁰` is `M = X`, `L = 0` (agrees with the §3.5 Check); `E × E`: `H = p₁^*O(0) + p₂^*O(0)` with `H² = 2`, `P ⊗ H^m` has degree `m` on `E × {y}`, so it cannot be very ample at `m = 0` and is at large `m` by §1.4; restriction of `O(1) ⊠ O(−1)` is `(P + mH) − mH = P` | true; both inputs owned | citations added |
| §2.8 route, polarization over `K` | `A = 0`; `E` with `L = O(0)` | `A = 0`: unique polarization of degree `1` (AbelianSchemesAndArithmeticModuli §A2.5 Check); `E`: `φ_(O(0))` of degree `1`, kernel rank `1`; on `V_ℓ E(−1)` geometric Frobenius has eigenvalues `q·α⁻¹ = ᾱ`, `α` (unit §A4.15 Check) | true | citations added |
| unit §5.9, polarization | split, nonsplit, good | factors `1 − T`, `1 + T`, `1 − aT + qT²` unchanged; only the existence of `λ` over `K` is cited | true | needs line |
| unit §1.20 (d), symmetric ample `L` | `E`, `L′ = O(P₀)`, `P₀ ≠ 0`; `L′ = O(0)`; `A = 0` | `L = O(P₀ + (−P₀))`, degree `2`, `[−1]^*L = L`; `L = O(2·0)`; `A = 0`: `L = O`, `f = 0`, `⟨x, f y⟩ = 0` | true | route sentence, needs line |
| §2.7 Check (C01) | split `I_n`, `q = 2` | reverse of `X − 1/2` at `T`: `1 − T/2`; at `2T`: `1 − T`; `1 − T/2 ≠ 1 − T` | the Check now separates the two | reworded |
| §3.6 comparison (C02) | `E₀ × 𝕋_p`, `n = 2`, `p` odd; `n = p` | `A(S) = E₀(𝔽_p)`, quotient finite; §1.6 needs `n` prime to `p`, so `n = p` is covered by §5.13b only | sentence true as scoped | reworded |
| §3.4 step (1), H-quasi-projective (N01/C01) | `N ⊂ ℙⁿ_X` quasi-compact immersion; `G ⊂ N` open, quasi-compact | the composite of quasi-compact immersions `G → N → ℙⁿ_X` is a quasi-compact immersion; (R₀) covers the finite `k` (perfect, positive characteristic, universe `0`) | true | reworded |

## Notes for the maintainer

- **New supplier edges.** These come from §§2.8 and 3.5: AbelianSchemesAndArithmeticModuli §§A2.5 and A2.8 (on main, merge order line 55) and AlgebraicModuliForArithmeticGeometry §1.4 (on main, line 45). The edge from §§2.2, 3.4 and 3.5 to NeronModelsAndHeights now appears in the section graph. NeronModelsAndHeights (pull request 9780) must merge before this roadmap, as the merge order already says. That pull request also defines NeronModelsAndSemistableAbelianVarieties §2.10, which this README names in prose under Scope and in the NeronModelsAndHeights contract (as before).
- **Port.** The unit for NeronModelsAndSemistableAbelianVarieties §5.9 now cites AbelianSchemesAndArithmeticModuli §§A2.5 and A2.8. The unit for HeightsRationalPointsAndObstructions §1.20 cites §A2.8. At the port, each supplier's own list of suppliers may need a line for these sections. AbelianSchemesAndArithmeticModuli cites neither supplier on a needs line, so no cycle arises.
- **Shared id.** SchemeAndStackFoundations §3.9 is still added by several packages. The second to merge renumbers its addition and its citations.
- **No renames.** No name of this roadmap changed, and no section id changed.
- **Ownership against open pull requests.** I did not search the open pull requests for projectivity of abelian varieties or for very ample twists, because the owners cited are roadmaps on main.

## Beyond the filed text

- Citations of AbelianSchemesAndArithmeticModuli §§A2.5 and A2.8 and AlgebraicModuliForArithmeticGeometry §1.4 in §§2.8 and 3.5, in the units for NeronModelsAndSemistableAbelianVarieties §5.9 and HeightsRationalPointsAndObstructions §1.20, and in the supplier contracts (with a new `From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry` subsection).
- The definition of H-quasi-projective in step (1) of §3.4.

## Doubts about the filed text

None.

## Filed text

| filed section (board issue 45399) | where in the roadmap | status |
| --- | --- | --- |
| §1 Needs, addition (3) | NeronModelsAndSemistableAbelianVarieties §5.9 (unit) | statement same; route and needs line reworded: the polarization over `K` is owned by AbelianSchemesAndArithmeticModuli §§A2.5 and A2.8 |
| §1 Needs, addition (5) | HeightsRationalPointsAndObstructions §1.20 (unit) | statement same; route of (d) reworded: the symmetric ample `L` is owned by AbelianSchemesAndArithmeticModuli §A2.8 |
| §2, Comparison with the tree and with the top | §2.8 | statement same; route reworded: polarization owner added |
| §4 (a), home of weak Mordell–Weil | §3.6 | statement same; the comparison with HeightsRationalPointsAndObstructions §1.6 scoped to `S = 𝕋_p` and marked unused |
| §4 Route, step (1) | §3.4 step (1) | reworded: the filed "quasi-projective" carried as NeronModelsAndHeights's "H-quasi-projective", and (R₀) as (R₀)_k, which (R₀) gives in universe `0` |
| §5 Route, (model) | §3.5 route | reworded: "the difference of two very ample classes" kept, with its owners AbelianSchemesAndArithmeticModuli §A2.8 (1) and AlgebraicModuliForArithmeticGeometry §1.4 |
