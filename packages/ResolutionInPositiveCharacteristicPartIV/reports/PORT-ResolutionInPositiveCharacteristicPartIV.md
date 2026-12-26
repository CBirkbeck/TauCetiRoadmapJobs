# PORT-ResolutionInPositiveCharacteristicPartIV

## Result

- Branch: `roadmap/resolution-in-positive-characteristic-part-iv`, head `e0c99e3`
  ("ResolutionInPositiveCharacteristicPartIV: roadmap (README, Suggested.lean, metadata)"). It sits
  on `f46b631`, the worker's commit that applies the package's one supplier addition,
  PadicFunctionalAnalysis §1.5 (shear form of orthogonalisation), at the end of that roadmap's
  Layer 1. The port commit changes only `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartIV/`
  (`README.md`, `Suggested.lean`, `metadata.toml`).
- Build (`lake build TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIV.Suggested`, on the
  committed file): `Build completed successfully (6106 jobs).` There are **8 warnings**, all
  `declaration uses 'sorry'`, at lines 103, 138, 201, 256, 277, 303, 364 and 417 (the eight
  theorems). There are no other messages.
- Gate summary line (run on the committed head):
  `gate ResolutionInPositiveCharacteristicPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  with the note
  `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)`.
  The first gate run, before the commit, failed only on `dirty=1` (the folder was untracked).

## Draft pull request body

ResolutionInPositiveCharacteristicPartIV serves the two end goals that
DivisorClassesOnSurfacesOverFiniteFields states given named inputs: line-bundle classes spanning
the Frobenius-fixed part of ℓ-adic `H²(1)` for surfaces over finite fields, and, for abelian
varieties over global function fields, finiteness of Ш with the rank and leading-coefficient
formula. The second takes as named input the log resolution statement of
ResolutionInPositiveCharacteristic. That input is reached from here in two steps. First,
ResolutionInPositiveCharacteristicPartVI and ResolutionInPositiveCharacteristicPartVII prove the
emptiness of defect fields and the potent-arc theorem stated here, and derive from the second the
named input of ResolutionInPositiveCharacteristicPartIII. The chain then runs through Parts III
and II.

This part builds the normed algebra of that route in characteristic `p`:

- a weighted norm and a reduction on Tau Ceti's unitriangular groups, bounded power series and the
  motions of a subfield;
- p-bases and their distortion:
  - in a complete field of finite p-rank, a p-independent family extends to a p-basis whose
    distortion is arbitrarily close to its own;
  - orthonormal p-bases come from residue p-bases;
  - ring maps can be perturbed along a p-basis of small distortion;
- anisotropic additive presentations of the values of a polynomial, and the splitting of
  characters of retract subgroups of `U_n`;
- triangular frame actions, with unipotent descent, a uniform norm gap and integral ratios;
- potent arcs, metric ultrapowers along a nonprincipal ultrafilter, and diagonal data;
- defect fields: their defect clause is shown to be inseparable defect, and the absence of potent
  arcs gives a strict bound on Frobenius-twisted motions;
- the Plücker data, monomial grids and Cartier data of a coordinate basis.

The two theorems that Parts VI and VII prove are stated here as named statements and never
asserted. `Suggested.lean` states the roadmap's eight headline theorems against the pinned
Mathlib and Tau Ceti. The roadmap adds the shear form of orthogonalisation, over complete and
spherically complete fields, to PadicFunctionalAnalysis as its §1.5.

## Dependencies that are still pull requests

- MetricUltraproductsOfNormedRings, a supplier on `*Needs:*` lines of 3.1, 3.2, 5.5, 6.1–6.4.
- ResolutionInPositiveCharacteristicPartV, a supplier on the `*Needs:*` lines of 8.2 and 8.3
  (§2.1, Cartier coefficients).

Both come earlier in the merge order, and the section check read them at their heads. Some other
roadmaps are named only in prose and are not dependencies:

- DivisorClassesOnSurfacesOverFiniteFields: the end goal, an open pull request later in the order.
- ResolutionInPositiveCharacteristic: the chain, an open pull request.
- ResolutionInPositiveCharacteristicPartVI and ResolutionInPositiveCharacteristicPartVII:
  consumers, open pull requests.
- ResolutionInPositiveCharacteristicPartIII and ResolutionInPositiveCharacteristicPartII: the
  chain and the named input that Layer 9 refers to, accepted board packages.

PadicFunctionalAnalysis §1.5 is defined on this branch by its base commit, which is this
roadmap's own supplier addition. The overlap report's line that "only an open revision defines"
§1.5 (ArithmeticTensorProductFormulaPartIII, and ActivationOfProjectedProductsPartIII) was
computed against main without that commit. Those two pull requests add *other* sections under the
same number. This is the review's remaining small correction C01: whichever of the three
additions merges second renumbers its addition and its citations. In this README those citations
are 8.2 (route of (v), `*Needs:*`, Status), Layer 8 Dependencies, Conventions, Scope, and Exact
supplier contracts.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already has the required form:

- It states the headline theorems 3.3, 4.3, 4.4(b), 5.3(a), 5.5(a), 5.6(b), 6.4 and 7.3, and
  defines the named statements 9.1 and 9.2 as propositions with real bodies.
- The definitions it needs (`residue`, `charP_residueField`, `frameNorm`, `HasDistortionLE`, the
  presentation, retract, frame-action, descent, additive-root, potent-arc, ultrapower, diagonal and
  defect-field carriers) are on native carriers and have real bodies.
- Its imports are individual Mathlib and Tau Ceti modules.
- Its docstring names the two headlines that cannot be stated at the pins: 7.2, because neither pin
  has inseparably defectless valued fields (I grepped both pins for "defectless" and found none),
  and 8.3(i), because there is no carrier for the dual tensor-power action of frames on Plücker
  data.

The port copied the file unchanged.

**Binder check.** I put `#check @name` for all 30 declarations into the module, elaborated it once
with the build command, compared every type with its README statement, and then restored the file
(it is byte-identical to the package's). Every hypothesis the README states is present:

- 3.3: completeness, a p-basis of length `n`, p-independence, `b < a`, density;
- 4.3–4.4 and 5.3: `[Infinite k]`;
- 5.5: an infinite residue field, integral residue p-basis lifts, and `Δ` quantified before `L`;
- 5.6: `ClosedUnderAdditiveRoots`, and `ε` before `a`;
- 7.3: `[CompleteSpace Z] [IsAlgClosed Z] [CompleteSpace L]`.

No binder was lost and nothing changed. One extra hypothesis appears in `exists_norm_gap`:
`[CharP L p]`. It is implied, since a ring map from a characteristic-`p` field forces `p = 0` in
`L`.

## Supplier replacements and duplication removals

- **PadicFunctionalAnalysis §1.5 cited by its id.** The package cited the shear section on 8.2's
  `*Needs:*` line by layer and description, as the design stage required. Now that the addition is
  applied, 8.2's `*Needs:*` cites `PadicFunctionalAnalysis §1.5`. The wording "a section this
  roadmap adds" became a timeless reference in four places: the Summary ("PadicFunctionalAnalysis,
  the shear form of orthogonalisation"), Conventions, Layer 8 Dependencies, Scope, and the
  `### From TauCetiRoadmap.PadicFunctionalAnalysis` entry.
- **Supplier declarations checked at the pins** (Mathlib `9a422c5`, Tau Ceti `f98bd9c`, per
  `lake-manifest.json`). I grepped every backticked library name in the README, reading namespaces
  for the dotted ones. All exist:
  - `PowerSeries.HasGaussNorm.subring` in `TauCeti/RingTheory/PowerSeries/Bounded.lean`, in
    namespace `PowerSeries`;
  - `TauCeti.PowerSeries.HasGaussNorm.norm_le_iff` and `.isometry_inclusion_isRestrictedSubring`,
    same file;
  - `TauCeti.UpperUnitriangularGroup.map` and `.map_apply`, and
    `TauCeti.upperUnitriangularGroupEquivFun`, in
    `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Basic.lean`;
  - `TauCeti.IsTOrthogonalFamily.finCons` in `TauCeti/Analysis/Normed/Module/Bases/TOrthogonal.lean`;
  - the rest as listed under Exact supplier contracts.

  The resolver's four "found nowhere" names (`DefectField.exists_strict_bound_of_frobenius_twist`,
  `DiagonalDatum.DiagonalStable`, `FrameAction.WoundReduction`, `FrameAction.WoundStabilizer`) are
  this roadmap's own declarations, and they elaborate.
- **Duplication sweep** by object, over main and the 520 open roadmap pull requests at their heads
  (`roadmaps grep`, README text). Queries: potent arc, metric ultrapower, diagonal datum or
  diagonal-stable, defect field, wound stabiliser or wound reduction, anisotropic presentation,
  orthonormal p-basis, distortion, frame norm, monomial grid, Plücker data, retract subgroup, frame
  action, descent diagram, contractive radius, norm gap, shear, bounded series, unitriangular.
  - The only roadmaps that hit with the same objects are ResolutionInPositiveCharacteristicPartVI
    and PartVII, consumers that cite this roadmap by section, and MetricUltraproductsOfNormedRings.
    The latter owns ultraproducts, saturation, specialisation and the distortion of a *finite
    p-basis* (§§5.3–6.5), all of which are cited. It does not define "metric ultrapower" as a
    predicate on an embedding.
  - DefectOfValuedFields hits only on its unrelated "independent defect fields" (§7.1), which 7.1
    already distinguishes.
  - The other hits are different objects with the same words: Hermitian frame norms
    (ArakelovGeometryAndAbelianHeights), "diagonal datum" (SelmerIwasawaCohomologyPartII), group
    actions on frames (Orbifolds, Shimura), descent diagrams of étale or stack descent, shear in
    fluids, unitriangular groups without norms (ReductiveGroups,
    AdditivePolynomialsAndWoundUnipotentGroups), and the norm distortion of metric geometry.

  No restatement was found and nothing was removed. I also checked every id of this roadmap that
  the open heads of PartVI and PartVII cite: §§1.2(b)–(d), 1.3, 2.1(a)–(b), 2.2, 3.1(b), 3.2(a)–(b),
  3.3, 3.4(b), 3.5(a)–(d), 3.6, 5.1(a), 5.2(c), 5.4(a), 5.5(b), 5.6(a)–(b), 6.1, 6.2(c)–(d),
  6.3(a)–(c), 6.4, 7.1(b), 7.2, 7.3, 8.1, 8.3(i)–(ii), 9.1, 9.2, and Layers 1, 2, 3, 5, 7, 8, 9.
  All exist with the subjects they use.
- **Ownership against open work.** No declaration in `Suggested.lean` takes the fully qualified name
  of a declaration in another roadmap I could read. This roadmap owns the objects listed under
  "Scope and ownership". Its 3.1 and 3.5 belong with MetricUltraproductsOfNormedRings Layer 6, which
  is still a pull request, so they are stated here, as the design's gap records say.

## Other README fixes

- 4.3, third Check: "with `b ∈ k`" became "with `b ∈ k` nonzero". For `b = 0`, step 1 gives
  only `(X^p)`, which is anisotropic, so the Check's claim that the grouping is `(X^p, b^p X^p)`
  with a nonzero zero `(−b, 1)` needs `b ≠ 0`. (For `p = 2` the zero is still a zero:
  `b² + b² = 2b² = 0`.)
- No other statement changed. The README was already in the upstream order, so nothing was
  reordered: Summary, How to read the build, Conventions, Layers 1–9, Downstream consumers, Scope
  and ownership, Exact supplier contracts, References.

## Checks requested by the brief

Dependency check (after the edits):

```text
depcheck: 149 roadmaps, 769 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

Sections check (after the edits):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`metadata.toml`: `topic = "math.AG"`, `core = true`. The roadmap builds algebra and algebraic
geometry over valued fields, a core area, as for DefectOfValuedFields and LocalUniformization on
main.

## Adversarial mathematics pass

Notation: `‖t‖ = 1/2` on Laurent series, max norm on pairs, `e_ij(a)` an elementary frame.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, `‖1‖ ≤ 1` | nonzero normed ring; zero ring | `‖1‖ = ‖1·1‖ ≤ ‖1‖²` and `‖1‖ > 0` give `‖1‖ ≥ 1`; zero ring `‖1‖ = 0` | the condition is `‖1‖ = 1` or `R = 0`, as stated | none |
| Conventions, `dist(f, g) ≤ 1` for ultrametric `S` | contractive `f, g` | `‖f(x) − g(x)‖ ≤ max(‖f(x)‖, ‖g(x)‖) ≤ ‖x‖` | holds | none |
| 1.1 frames | `U_3`: `e01(a)e12(b)` and its reverse; `U_2` | corners `ab` and `0`; ratio `(I + aE01 + bE12 + abE02)(I − aE01 − bE12 + abE02) = I + abE02`; `e01(a)e01(b) = e01(a + b)` | Check true; `U_2 ≅ (R, +)` | none |
| 1.2 frame norm | `g01 = p⁻¹, g12 = 1, g02 = p⁻³`; `e01(p⁻¹)e12(p⁻¹)`; `ℝ`; `n = 0, 1` | `max(1, p, 1, p^(3/2)) = p^(3/2)`; corner `p⁻²` gives `max(1, p, p, (p²)^(1/2)) = p` against entry-max `p²`; `‖e01(1)²‖ = 2 > 1`; Lean: empty `⨆` in `ℝ` is `0`, so `frameNorm = max 1 0 = 1` | Checks true; ultrametricity needed; the Lean junk value agrees | none |
| 1.3 reduction | `g = e01(p⁻¹)`, `h = e01(1 − p⁻¹)` (`‖1 − p⁻¹‖ = p`); `e01(p)` | `ḡ = h̄ = 1`, `(gh)‾ = e01(1) ≠ 1`; `e01(p) ↦ 1` | multiplicative only on integral frames | none |
| 2.1 bounded series | `Σ T^m`; `‖a_m‖ = 1 − 1/(m+2)`; `C(p⁻¹)·C(p)` | norm 1, not Tate; `sup = 1`, `red = 0`; `red(C(p)) = 0` since `‖p‖ < 1`, product `0 ≠ red(1) = 1` | Checks true | none |
| 2.2 motions | `f ↦ f(t + tT)` on `𝔽_p((t))`; `f ↦ f(s + T, t)` on `𝔽_p(s)((t))` | coefficients of `t^i(1+T)^i` have norm `≤ ‖t‖^i`; `‖σ(t) − t‖/‖t‖ = 1`; integral `x = a + y` gives `red σ(x) = ā`; `red σ(s) = s + T`, `‖σ(s) − s‖/‖s‖ = 1` | both consistent with "dist < 1 ⇒ trivial reduction" | none |
| 3.1 distortion | `(0)`; `(t)`; `(1 + t)`; empty family | `(0)`: only `e = 0` counts, so 1, and the p-sum with `c_1 = 1` is `0`; `(t)`: term norms in cosets `2^(pℤ − e)`, so 1; `(1+t)`: `1 − (1+t) = −t`, `1 ≤ a·½`, so `a ≥ 2`; empty: `‖c^p‖ ≤ a‖c^p‖`, so `a ≥ 1` | holds | none |
| 3.2 residue p-bases | `𝔽_p((t))`; Hahn `𝔽_p(s)((t^ℝ))` | p-rank 1 against residue p-rank 0 (no all radii); Hahn: `K^p = k^p((t^ℝ))`, `[K : K^p] = [k : k^p] = p`, `s ∉ K^p` | all radii needed; instance true | none |
| 3.3 small distortion (Lean) | `m = n`; `n = 0`; `b < 1`; trivial norm; `m > n` | `Fin 0` appends nothing; `c_0 = 1` forces `b ≥ 1`; trivial norm gives `S = F` and distortion 1; p-independence gives `p^m ≤ [F:F^p] = p^n`, so `m ≤ n` and `n − m` is not truncated | holds | none |
| 3.3 Check, completeness | `𝔽_p(t, s)`, `s ∈ 𝔽_p[[t]]` transcendental | p-rank 2 (transcendence degree 2); completion `𝔽_p((t))` has p-rank 1, contradicting 3.1(b) | true | none |
| 3.4 | orthonormal `b`, relation with a unit coefficient; `n = 0` | sum norm `< 1` against a term of norm 1; empty p-basis of a perfect `F` | holds | none |
| 3.5(a) route | `δ ≤ a·max(δ^p, r)`, `aδ < 1`, `δ ≤ 1`, `p = 2, 3` | `aδ^p = (aδ^(p−1))δ ≤ (aδ)δ < δ` for `δ > 0`, so `δ ≤ ar`; `‖(g−f)(c)^p‖ ≤ ‖(g−f)(c)‖^p` (inequality only) | holds | none |
| 3.5 Checks | `Y = 0, r = 1`; `Y = t + T`; `r = −1`, empty basis | `a²r = 1` and `g(t) = 0` is impossible; `t⁻¹ ↦ Σ(−1)^m t^(−1−m)T^m` has norms `2^(m+1)`; `dist ≤ −1` is impossible | all three hypotheses needed | none |
| 3.5(e) | `a ≥ 1`, `a²r < 1` | `ar ≤ a²r < 1` | "within `a·r < 1`" is justified | none |
| 3.6 | `σ(y) = y + T`; constant map | `1·r ≤ ‖y‖`; constant map contractive at every `r` | holds | none |
| 4.1 | `(X^p, −X^p)` at `(X, X)`; `(X^p, aX^p)` over `k(a^(1/p))`, `p = 2, 3`; empty | `X^p − X^p = 0`; a zero in `k²` gives `a = (∓y_1/y_2)^p ∈ k^p`; at `(a^(1/p), −1)`, `a − a = 0` (p odd), `2a = 0` (p = 2) | anisotropy and preserved p-independence needed | none |
| 4.2 | `x^p y − xy^p` over `𝔽_p`; `X^p − X`, `F = 1` over `𝔽_p(t)` | lines: `T^(p+1)(a^p b − ab^p) = 0`; `(T, T²)`: `T^(p+2) − T^(2p+1) ≠ 0` as `p + 2 ≠ 2p + 1`; `1^p − 1 = 0` | curved paths and `F_k(0) = 0` needed | none |
| 4.3 | `f = 0`; `f = xy`; `f = x^p + b^p y^p` with `b ≠ 0` and `b = 0` | empty family; values `= A`; zero `(−b, 1)`: `(−b)^p + b^p = 0` (p odd), `2b² = 0` (p = 2); for `b = 0` step 1 gives `(X^p)` only | Check needs `b ≠ 0` | "nonzero" added |
| 4.4 | `U_2`, `χ = g01`, `g01^p`, zero character | `c(gh) = g01 + h01`; `(g01 + h01)^p = g01^p + h01^p`; `c(πg·s(cπg)⁻¹) = 0`; naturality of `π` carries `H(A)` into `H(B)` | holds | none |
| 5.1 | standard action with `ρ(i) = n−1−i` and with `ρ(i) = i`; trivial action | increment `Σ_(j>i) g_ij x_j` uses lower ranks; with `ρ = i`, `g01x_1` uses rank 1 > 0; weights `(j − i) + 1 ≤ n` | holds | none |
| 5.2 | trivial action, `n = 2`; standard `U_2` on a field; `(0, p)` over `ℚ_p` | `e01(X)` is based and fixes everything; `a·x_1 = 0` in a domain gives `a = 0`; residue `(0, 0)` | holds | none |
| 5.3 | trivial action, `g = e01(r)`; `B = R` | `g·w = w ∈ B^ι`; `g` is over `B` iff `r ∈ B` | wound stabiliser needed | none |
| 5.4(c) | contractive `f` between fields | `‖f(x)‖ ≤ ‖x‖` and `‖f(x⁻¹)‖ ≤ ‖x⁻¹‖` give equality | isometric, as the route says | none |
| 5.5 | trivial action, `1 < ‖c‖ ≤ Δ`; `K = 𝔽_p(s)((t))`, `L = 𝔽_p(u)((t))`, `v = (u/t, 1/t)`, `p = 2, 3` | `frameNorm e01(c) = ‖c‖ ≤ Δ`, not integral; `v_1^p − s v_2^p = (u^p − s)/t^p = 0`, `‖v_i‖ = 2` | wound reduction and preserved residue p-independence needed | none |
| 5.6 | `K = M`, `a = g`; `g = e01(c)`, `‖c‖ = 1`, `a = 1` | ratio norm 1; `a/g = e01(−c)` reduces to `e01(−c̄) ≠ 1` | integral is not congruent to one | none |
| 6.1 | constant map at `c = ½`; `t⁻¹` under `t ↦ t(1+T)`; (a) | `½‖f‖ < 0` is false; coefficient norms all 2; `dist(a, C) = sup_(f, m≥1) ‖a_m(f)‖/‖f‖`, and the last clause holds iff `sup ≥ 1` | holds | none |
| 6.2 (Lean form) | constant sequence `x`; null sequence | `‖g(x)‖ = lim_U ‖x‖ = ‖x‖ = ‖j(x)‖`; null sequence goes to 0 | `j` is isometric; kernel is the null sequences | none |
| 6.2 Check | `ℚ_p → ℂ_p` | ultrapowers spherically complete (MetricUltraproductsOfNormedRings §5.5); `ℂ_p` is not | not a metric ultrapower | none |
| 6.3 | `ℚ`; cofinite filter on `ℕ^ℕ` | `ℚ` diagonal-stable would make it spherically complete, false; countably many cofinite sets of an uncountable set meet in a cocountable, not cofinite, set | no datum on `ℚ`; countable completeness needed | none |
| 6.4 Check | `F = 𝔽_p((t))` | locally compact, so the diagonal onto (MetricUltraproductsOfNormedRings §3.7); `Z` value group `ℝ_(>0)` (§6.3(a)) | consistent | none |
| 7.1 | `n = 0`; `F` against `Ω` | empty family p-independent (`c ↦ c^p` injective), so (defect) fails; `F` with all radii, rank `n`, residue rank `< n` is not spherically complete (3.2(b)), so `F ⊊ Ω` | holds | none |
| 7.1(c) route | — | `D̂^p[t]` is a field (algebraic over `D̂^p`), finite over complete `D̂^p`, so closed; it contains `k = k^p ⊆ D̂^p`, `X_i = t^(p^a)` and `t`, hence `D̂` | holds | none |
| 7.2 | Hahn field; `𝔽_p((t))`; general | Hahn: `p = 1·p`, `m = n = 1`; `𝔽_p((t))`: `p = p·1`, `m = 0 < 1`; (defect) ⇔ `m < n` ⇔ `m ≠ n` (as `m ≤ n`) ⇔ `p^n ≠ 1·p^m` | equivalence needs all radii | none |
| 7.3 | constant twisted motion; `e = 0`; `w^(p^m)` | coefficients of positive degree are `0 ≤ c‖x‖^(p^e)`; `τ(w^(p^m)) = Σ τ_j(w)^(p^m) T^(jp^m)` | hypotheses consistent; Check true | none |
| 8.1 | `n = d = r = 1`; `n = 2`, `g·Y = (Y_1 + cY_2, Y_2)` | `w = (−Y_1, 1)`: `w_∗ + w_1Y_1 = 0`; spanning `ℓ_a = ℓ_1 w_a`; `w_1(Y_1 + cY_2) + (w_2 − cw_1)Y_2 = w_1Y_1 + w_2Y_2` | holds | none |
| 8.2 | `𝔽_p(t^p) ⊆ 𝔽_p(t)`; `𝔽_p(s) ⊆ 𝔽_p(s, t)` | basis `1, …, t^(p−1)` of size `p = [L:D]`; `t^(pf+e) = (t^f)^p t^e` with `pf + e ≤ pN ⇒ f ≤ N`; `d = Σ d_j^p s^j` moves `s`-exponents only | holds | none |
| 8.3 | `Y_1 = (1, 1)`, `Y_2 = (1, 1 + t)` | `‖Y_2 − Y_1‖ = ½`; `(0, 1) = t⁻¹(Y_2 − Y_1)` with coordinates of norm 2 | orthonormality needed | none |
| 9.1, 9.2 | `n = 0`; spherically complete `F` with all radii | (defect) fails; residue rank `= n` (3.2(b)), so the hypothesis fails | consistent | none |
| PadicFunctionalAnalysis §1.5 | `((1,1), (1,1+p))` in `ℚ_p²` | `‖x_2 − x_1‖ = 1/p`; shear `y_2 = (0, p)`: `max(‖a_1‖, ‖a_1 + a_2p‖) ≥ max(‖a_1‖, ‖a_2p‖) = max_i ‖a_i y_i‖` (case `‖a_2p‖ > ‖a_1‖`: `‖a_1 + a_2p‖ = ‖a_2p‖`) | 1-orthogonal | none |

## Unresolved

- C01 (small correction of the accepted review, carried forward): three additions use the id
  PadicFunctionalAnalysis §1.5. They are this roadmap's (applied on this branch), the one in
  ArithmeticTensorProductFormulaPartIII's pull request, and the one in
  ActivationOfProjectedProductsPartIII's. The second to merge renumbers its addition and its
  citations. If this roadmap's addition becomes §1.6, its citations are the lines listed above.
- The opening overview runs to about 550 words, a little above the "about 500" guide for a long
  roadmap. I kept the accepted text rather than cut accepted content.
- Licence (raised by the review for the human reviewers): `Suggested.lean` adapts names, fields and
  signatures from OAI26lib (Apache-2.0). Attribution needs human review.
- No suspicious instruction-like passage was found in the package, the reports or the roadmaps
  read.

## Filed text

| filed section | where in the roadmap | carried |
|---|---|---|
| Preamble (scope, statuses, conventions, notation) | Summary; Conventions | reworded; statuses (T1, T2, source form, named statements) carried |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | moved. MetricUltraproductsOfNormedRings's filed numbers follow its text to its ids: §3 → Layer 3 and §§2.4, 3.1, 3.6; §6(b) → §5.1; §7 → §5.3; §8(a), (d) → §§5.5, 5.4; §9(a) → §6.1; §10 → §§6.4, 6.5. "Part II's addition to DerivedDeRhamCohomology §0.23" follows the text to where the board placed it: DerivedDeRhamCohomology §0.23 (fields), and the Layer 0 section on p-bases of local rings that ResolutionInPositiveCharacteristicPartV adds (prose) |
| §1 Frames | 1.1–1.3; the bounded-series clause as 2.1(c) | reworded; `U_n` cited: Tau Ceti `TauCeti.upperUnitriangularGroup`, `TauCeti.UpperUnitriangularGroup.map` |
| §2 Bounded series and motions | 2.1, 2.2 | reworded; `B(R)` cited: Tau Ceti `PowerSeries.HasGaussNorm.subring` |
| §3(a)–(c) | 3.1; Conventions | reworded. (a) cited: Tau Ceti `TauCeti.IsPIndependent`, `TauCeti.IsPBasis`. (c) cited: `TauCeti.SphericallyCompleteSpace` with MetricUltraproductsOfNormedRings §5.4 for the centre-nested form (an equivalent, not a different definition) |
| §3(i) | 3.2 | reworded. The route's norm estimate for perturbation (3.5(a)) is corrected: REV-PKG-ResolutionInPositiveCharacteristicPartIV/F01 (`=` → `≤` for `‖g(c)^p − f(c)^p‖`) |
| §3(ii) | 3.3 | same; Lean `exists_isPBasis_hasDistortionLE_append` |
| §3(iii) | 3.4(a) | same |
| §3 Needs, addition to PadicFunctionalAnalysis §1.3 | PadicFunctionalAnalysis §1.5, used in 8.2(v) | moved: a new section at the end of the same layer, after §§1.3–1.4, as the accepted design planned; statement as filed, with clause (c) (basis, unitriangular change) added |
| §3 Needs, addition to PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | 3.1(b), (c); 3.3 | moved per the accepted design. MetricUltraproductsOfNormedRings §6.5 owns the distortion of finite p-bases, and "distortion 1 ⇔ valuation p-basis" is cited there (§6.5(a)). The family form is stated in 3.1, with a sentence saying it belongs with MetricUltraproductsOfNormedRings Layer 6 |
| §4(a) | 6.1 | reworded; clause (c) (self-extension, ultrametric `E`) added |
| §4(b), (iii) | 6.2 | reworded; the Lean definition is in an equivalent form |
| §4(c), (i) | 6.3 | same |
| §4(ii) | 6.4 | same; stated in `Suggested.lean` |
| §5 Defect fields | 7.1 (definition, derived notions, (i)); 7.2 ((ii)) | reworded. Characteristic `p` is forced by the Tau Ceti carriers; the filed "the Lean's definition does not ask it" is kept as a statement about the source |
| §6 Absence of potent arcs | 7.3 | reworded; same statement and status. Route step 2 argues directly for the perfect ground field instead of through "(d) of Part II's addition to DerivedDeRhamCohomology §0.23" |
| §7 Additive presentations | 4.1 ((i), (iv)), 4.2(b) ((ii)), 4.3 ((iii)) | reworded; (ii) stays as 4.2(b) beside the added 4.2(a); (iv) gets a route that needs no separability |
| §8 Retract subgroups and characters | 4.4 | same; Lean `RetractSubgroup.Character.exists_splitting` for (ii) |
| §9 Frame actions, unipotent descent | 5.1, 5.2, 5.3, 5.6 (definition (d)) | reworded; Lean for (v): `exists_frameOver_mul_inv_of_woundStabilizer` |
| §10 Norm gap and integral ratios | 5.4, 5.5, 5.6(b) | same statements. The route of (ii) is corrected: REV-PKG-ResolutionInPositiveCharacteristicPartIV~2/F01 (anisotropy taken over each `κ_(L_m)`, as the filed route takes it from §7(iv)). Lean `exists_norm_gap`, `exists_integral_ratio` |
| §11 Plücker data | 8.1 | same |
| §12 Monomial grids | 8.2 | same statements; (v) cites PadicFunctionalAnalysis §1.5, now by id |
| §13 Cartier frames | 8.3 | reworded, as "Cartier data of a coordinate basis". The filed "Cartier frames of an algebra, Part II §3 and Part III §5" follows that text to ResolutionInPositiveCharacteristicPartV §2.1, where the board placed it |
| §14(a) | 9.1 | same; status "proved in the collection's Lean development" carried |
| §14(b) | 9.2 | same; status carried |
| §14(c) | Layer 9 opening; Scope | cited: ResolutionInPositiveCharacteristicPartIII's named statement, in prose. In its accepted board package this is §4.2, (AC)_k. Its hypotheses agree with the filed wording; PartIII adds that the statement does not depend on the choice of complement used for the scales |
| Not in this entry | Scope and ownership (routes of 9.1 and 9.2 left to Parts VI and VII) | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded; both end goals and the chain carried |

## Beyond the filed text

- Carriers in `Suggested.lean` for every headline statement, plus the statement 6.4 (filed
  §4(ii)).
- Clause (c) of PadicFunctionalAnalysis §1.5.
- 4.2(a), over every field, by curved paths.
- 6.1(c).
- The Checks that tell definitions apart. Among them, the 5.5 Check on extending anisotropy is
  computed in the table above.
- Supplier contracts with the pinned declaration names and files.
- In this port, only the "nonzero" qualifier in the 4.3 Check.

No statement about the literature was added.

## Doubts about the filed text

- Statuses of 9.1 and 9.2 ("proved in the collection's Lean development"). I opened OAI26lib at
  commit `25d68c0`:
  - `AlgebraicGeometry/Resolution/Arcs/BasisDescent.lean` has
    `public theorem isEmpty [IsAlgClosed Z] : IsEmpty (DefectField p n Z)` in namespace
    `DefectField`, with a tactic proof.
  - `AlgebraicGeometry/Resolution/Arcs/RationalPotency.lean` has
    `exists_potent_arc_of_residue_rank_lt`, with hypotheses matching 9.2: perfect `k`, all radii,
    a p-basis `x`, the field generated by `k` and `x` dense, and no `n` p-independent residues.

  Neither file contains `sorry`. I did not rebuild the library or check its import closure, so
  the status rests on reading the source, and it stays as filed.
- No filed statement is believed false.


Pull request: #9179 (roadmap/resolution-in-positive-characteristic-part-iv at e0c99e3)
