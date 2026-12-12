# GATE-SingularRicciFlows~1: answers to human review

Head `2e2622e`. The only unanswered comment is CBirkbeck's `comment-7555596155`, which makes two points. Both are already met at the head, so this round changes nothing and commits nothing.

## H01 (CBirkbeck) — already satisfied: `TauCetiRoadmap/SingularRicciFlows/Suggested.lean` line 8 (commit 2e2622e)

At the head, line 8 reads `import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Sectional.Basic`. Commit `2e2622e` ("chore: merge main and follow moved imports") changed it from `…Curvature.Sectional`, right after the main merge `16d9743`. At the Tau Ceti pin `f98bd9c`, `Curvature/Sectional.lean` no longer exists and `Curvature/Sectional/Basic.lean` does. The other seven imports (lines 1–7) all exist at the pin. The branch's `lake-manifest.json` and `lean-toolchain` (`v4.37.0-rc1`) match those on `origin/main`.

## H02 (CBirkbeck) — already satisfied: `Suggested.lean` builds at the head and every library name it and the README cite resolves at the pins

No declaration used in the statements was renamed. `lake build TauCetiRoadmap.SingularRicciFlows.Suggested` succeeds. The only warnings are `sorry` on the two headlines, `ricciFlow_tendsto_hyperbolic` (line 133) and `ricciFlow_almostFlat_stable` (line 155), plus the module-system note on `import Mathlib`. A scratch file with `#check @name` for every library declaration named in the README's supplier contracts and in the module docstring elaborates without error at the pins. It covers 21 names, from `Bundle.ContMDiffRiemannianMetric.IsConstantCurvatureTensor` through `TauCeti.riemannianVolume`; `CovariantDerivative.scalarCurvature` now lives in `Curvature/Scalar/Basic.lean`, but the README names only the declaration and no module. The same file also checks all 10 declarations of `Suggested.lean`. The README names no Tau Ceti module path anywhere, so no other moved module needs a repair.

## Elaboration and binder check (`Suggested.lean`, unchanged)

No statement was added or changed, so the adversarial pass covers no new statement. The brief also asks for the `#check @name` binder comparison, so it was run on all 10 declarations. The `signatures.md` leads, "looks dropped" on 7 declarations, are confirmed to be harmless. The dropped binders `[FiniteDimensional ℝ E]` and `[I.Boundaryless]` disappear only from definitions with real bodies, whose bodies do not need them. Both headlines keep every hypothesis.

| Declaration | Elaborated binders (computed) | Needed by its body or statement | Result | Change |
|---|---|---|---|---|
| `SmoothMetric` | no `FiniteDimensional`, no `Boundaryless` | `ContMDiffRiemannianMetric I ∞ E (TangentSpace I)` needs neither | correct | none |
| `metricRicci`, `metricSectional` | `FiniteDimensional` kept, `Boundaryless` dropped | `leviCivitaConnection I M` needs `FiniteDimensional`, not `Boundaryless` | correct | none |
| `IsSmoothMetricFamilyOn` | neither | `ContMDiffOn` of a bundle section needs neither | correct | none |
| `IsRicciFlowOn`, `IsAlmostFlat` | `FiniteDimensional` kept (through `metricRicci` / `metricSectional`), `Boundaryless` dropped | as for the curvature definitions | correct | none |
| `metricDiam` | `InnerProductSpace ℝ E` only | `riemannianEDist` needs neither extra binder | correct | none |
| `ricciFlow_tendsto_hyperbolic` | `InnerProductSpace`, `FiniteDimensional`, `I.Boundaryless`, `T2Space`, `CompactSpace`, `hn : 3 ≤ finrank`, `IsConstantCurvatureTensor gbar (-1)` all present | README §7.1: closed, `n ≥ 3`, hyperbolic `ḡ` | matches README | none |
| `ricciFlow_almostFlat_stable` | explicit `M : Type` with `T2Space`, `CompactSpace`, `ConnectedSpace`, `ChartedSpace (EuclideanSpace ℝ (Fin n))`, `IsManifold (𝓡 n) ∞` | README §7.1: closed `n`-manifold, `δ(ε, n)` | matches README | none |

Witnesses computed on the two unchanged headlines:

- **Hyperbolic stability, `n = 3`, `g₀ = ḡ`.** `Ric(ḡ) = −(n − 1) ḡ = −2 ḡ`, so the flow is `g_t = (1 + 4t) ḡ`. The Lean factor is `(2 · 2 · max t 1)⁻¹ = (4t)⁻¹` for `t ≥ 1`, which gives `((1 + 4t)/(4t)) ḡ → ḡ` with `Φ_t = id`. This is consistent.
- **Almost-flat stability, flat torus, `n = 2`.** Every sectional curvature is `0` and the diameter is finite, so `IsAlmostFlat g 0` holds. The flow is static, so `IsAlmostFlat (g t) ε` holds for every `ε > 0`. This is consistent.

## Ownership, sources, dependencies

No construction was added or changed, so ownership against other roadmaps is unchanged. The 38 open pull requests in `open-pull-requests.md` were not searched again this round, because no statement moved. No source was fetched and nothing was added to `needs-references.toml`. The roadmap's suppliers are RicciFlow, Poincare3D, RiemannianGeometry, GeometricTopology and DifferentialGeometry, and all five are on `origin/main`.

## Build

`lake build TauCetiRoadmap.SingularRicciFlows.Suggested`: Build completed successfully (19076 jobs). Warnings: `declaration uses sorry` at lines 133 and 155, and the module-system note on `import Mathlib`.

## Gate

```
gate SingularRicciFlows: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL
  depcheck: NOT IN ORDER: SingularRicciFlows (insert it after its last supplier)
  note: Suggested.lean line 1, about form: `import Mathlib` imports all of Mathlib; the aim is the Mathlib modules the file needs (`#min_imports` gives a starting list). Never a finding.
```

The gate's only failure is `depcheck=1`. It means SingularRicciFlows, a new roadmap not yet on main, is not yet in the merge order, which the brief says is not a defect at the design stage.

Dependency check (`gate --depcheck … --movable --pr 4719`):

```
NOT IN ORDER: SingularRicciFlows (insert it after its last supplier)
depcheck: 36 roadmaps, 161 edges, 1 problem(s)
```

There is no UPWARD or CYCLE line.

## Commit

None. The working tree is clean at `2e2622e`.
