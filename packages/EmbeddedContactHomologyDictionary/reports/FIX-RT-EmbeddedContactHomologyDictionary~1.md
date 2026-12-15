# FIX-RT-EmbeddedContactHomologyDictionary~1

Repair of red-team round 1. Pass a has 1 finding, 4 small corrections and 3 format notes; pass b
has 3 small corrections and 1 format note. The two C02 items are the same and are settled once.
F01 is applied differently: one supplier addition replaces part of the in-roadmap repair the
review proposed. Every other item is applied.

Files changed: `packages/EmbeddedContactHomologyDictionary/README.md`, `sources.toml` (two
`cited_for` entries), `additions.json` (one record),
`additions/neat-surface-intersection-numbers.md` (new) and `design/plan.json` (top-level `gaps`
only). `Suggested.lean` and `metadata.toml` are
unchanged.

## RT-EmbeddedContactHomologyDictionary~1a/F01 (P2) — applied differently

2.3 now orients `[a, b] × Y` interval first (SurfacesInFourManifolds §1.1), makes `S_ε` neat
(§1.2) and routes existence through §6.1. 3.1 projects a 2.3 representative. 3.2 takes
`#(Ṡ ∩ Ṡ′)` from a new supplier addition, §5.4 (the unowned neat–neat case), and `c₁(N, τ)` from
§3.2, with §§3.3, 4.1, 6.3. Needs, Dependencies, Scope and contracts follow.

## RT-EmbeddedContactHomologyDictionary~1a/C01 (small correction) — applied

Conventions: "the symplectization carries `ds ∧ λ + ω`" → "`ℝ × Y` carries the nondegenerate
2-form `ds ∧ λ + ω`, used here only pointwise, to tame almost complex structures (1.5)", closed
exactly when `dλ = 0` (`d(ds ∧ λ + ω) = −ds ∧ dλ`); for contact forms it is `e^{−s} d(e^s λ)`.

## RT-EmbeddedContactHomologyDictionary~1a/C02, RT-EmbeddedContactHomologyDictionary~1b/C02 (small correction) — applied

Downstream consumers: "This is CGHS, Theorems 1.10–1.11" → "This is CGHS, Theorem 1.2, proved
through the properties of PFH spectral invariants in its Theorems 1.10–1.11". This checks against
CGHS line 99 for Theorem 1.2 and lines 425–436 for Theorems 1.10–1.11.

## RT-EmbeddedContactHomologyDictionary~1a/C03 (small correction) — applied

1.4: "The fundamental chain … is unique up to boundaries in the circle, because `H₂(S¹) = 0`" →
"It maps onto, because two fundamental cycles of a parametrized circle have the same class in
`H₁(S¹)` and so differ by a boundary in the circle; it is one to one because
`H₂(|α| ∪ |β|) = 0`."

## RT-EmbeddedContactHomologyDictionary~1a/C04 (small correction) — applied

1.2 Finiteness: "A nondegenerate contact form has finitely many orbits of action at most `L`" →
"For a contact form on a closed three-manifold whose orbits of action at most `L`, iterates
included, are nondegenerate, there are finitely many embedded orbits of action at most `L`
(…), and so finitely many orbits of action at most `L`, iterates included."

## RT-EmbeddedContactHomologyDictionary~1a/N01 (format note) — applied

2.3 now orients `[a, b] × Y` by `ds` followed by `Y`, SurfacesInFourManifolds' interval-first
orientation. The boundary of `S_ε`, outward normal first, is the `ζᵢ⁺` oriented like the `αᵢ`
and the `ζⱼ⁻` against the `βⱼ`. The 3.2 ellipsoid Check now reads `Q_τ(γ₁γ₂) = 0 + 0 + 2 · 1`, and
`Y` first would give `−2`.

## RT-EmbeddedContactHomologyDictionary~1a/N02 (format note) — applied

7.2: "it depends only on `[ζ]`." → "it depends only on `[ζ]`: replacing `ζ` by `ζ + ∂D` changes the
integral by `∫_D (ω − h*ω)`, which is `0` because `h` preserves the area form `ω` of `S` (CGH1
§3.3)."

## RT-EmbeddedContactHomologyDictionary~1a/N03 (format note) — applied

Conventions, mapping tori: "Hut09 (Example 2.3), Hut02 and CGHS (Example 3.2) write
`[0, 1] × Σ / …`" → Hut09 and CGHS write that, "and Hut02 (1) writes
`Σ × ℝ / (x, t + 1) ∼ (φ(x), t)`; both are the same identification". In `sources.toml`, Hut02's
`cited_for` gains "mapping-torus identification (Conventions)".

## RT-EmbeddedContactHomologyDictionary~1b/C01 (small correction) — applied

4.1: "The index inequality `ind(C) ≤ I(C) − 2δ(C)` (…) is also cited" → "For simple `C`, the index
inequality … is also cited" (Hut09 line 1091; HutLN line 1675). In `sources.toml`, HutLN's
`cited_for` gains "index inequality for somewhere-injective curves (§4.1)".

## RT-EmbeddedContactHomologyDictionary~1b/C03 (small correction) — applied

Second option: the signature is kept. In the 1.1 route, "`eq_characteristicVectorField_iff` …
gives `R = T`" → `characteristicVectorField_def` (the Reeb vector of `dt` for `σ_v`), then
`Module.Dual.reebVector_spec_of_exists`, then uniqueness by `Module.Dual.isContact_iff_of_isRefl`.
None of these needs finite dimension. The Needs line and the contracts list all three.

## RT-EmbeddedContactHomologyDictionary~1b/N01 (format note) — applied

1.2: `TauCeti.IsNondegenerateUpToPeriod φ d` → `TauCeti.IsNondegenerateUpToPeriod I φ d`. The model
comes first, as at the pin (`TauCeti/Geometry/Manifold/MFDeriv/FixedPoint.lean`).

## Checks run

- **Elaboration.** I ran `lake env lean packages/EmbeddedContactHomologyDictionary/Suggested.lean`
  from the content checkout. It exits 0 with one message, the warning "declaration uses `sorry`" at
  line 70, and no errors. No `TauCeti.*` module had to be built.
- **Signatures.** A scratch file holds `Suggested.lean` plus `#check @…` of
  `TauCetiRoadmap.EmbeddedContactHomologyDictionary.isStableHamiltonian_timeForm_fiberForm` and of
  the 12 Tau Ceti names in the changed text of 1.1 and 1.2. It elaborates with no error. The type of
  the one declaration is unchanged, since `Suggested.lean` is unchanged, and it still has no
  `FiniteDimensional` binder.
  - `characteristicVectorField_def`, `Module.Dual.reebVector_spec_of_exists` and
    `Module.Dual.isContact_iff_of_isRefl` have no `FiniteDimensional` binder.
  - `eq_characteristicVectorField_iff` has one, as pass b says.
  - `IsNondegenerateUpToPeriod` takes the model first.
  - `finite_setOf_closedOrbit_isPrimitive_and_period_le` assumes `CompactSpace M` and
    nondegeneracy of every closed orbit of period at most `T`.
- **Dependency check** (the command in the brief) prints:

      depcheck: 30 roadmaps, 120 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- **Citations resolver** on the new README. Its only lead is "SurfacesInFourManifolds §5.4:
  SurfacesInFourManifolds has no 5.4 (checked main)", which is the supplier addition of this
  package. Under "Lean names found nowhere" it reports None.
- **Supplier additions.** `tauceti_roadmap_worker.additions.package_problems`, run on the package
  with the content checkout, reports 0 problems.
- **Sources.** `sources check sources.toml` reports 0 problems.
- **Scratch gate.** I copied README, `Suggested.lean` and `metadata.toml` into a scratch repository
  and ran the gate after the last edit: `gate EmbeddedContactHomologyDictionary: … depcheck=0
  gaps=0 … source-material=0 OK`, with every counter 0.
- **Lines.** No line of the README or of the addition unit is longer than 100 characters.
- **Plan format.** `design/plan.json` round-trips with `json.dumps(indent=1, ensure_ascii=False)`
  plus a newline, and only `gaps` differs from the previous version.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, `ds ∧ λ + ω` closed iff `dλ = 0` | mapping torus `λ = dt`; contact `ω = dλ` | `d(ds ∧ λ + ω) = −ds ∧ dλ` (as `dω = 0`): `0` for `dt`; `ds ∧ λ + dλ = e^{−s} d(e^s λ)`, whose `d` is `−ds ∧ dλ ≠ 0` | as stated | C01 text |
| 3.2 ellipsoid Check, orientation | `∂E(a, b)`, `a/b` irrational, `γ₁γ₂` | Hopf discs meet once with sign `+1` (SurfacesInFourManifolds §3.3); `Q_τ(γ₁γ₂) = 0 + 0 + 2 · 1 = 2`, which is HutLN's `2mn` at `m = n = 1`; `Y` first changes the ambient orientation by `(−1)^{1·3}`, giving `−2` | interval first is needed | N01 clause and Check |
| §5.4 Check, crossing boundaries | `D⁴`, unknot `U`, push-off `U′`, `lk = n` | `D · D′ = n`; `H₂(D⁴, U′; ℤ) ≅ ℤ` has one class with boundary `[U′]`; one crossing change of `U′` through `U` gives `n ± 1` with the classes unchanged | disjointness along the isotopy is needed | kept in the addition |
| §5.4 Check, product orientation | `S³ × [r, 1]` interval first, positive Hopf link | `+1` (the `D⁴` count of 3.3 after capping); `S³` first gives `−1` | consistent with the 3.2 Check | none |
| 7.2 flux depends only on `[ζ]` | `ζ ↦ ζ + ∂D`, `∂B = ζ − h(ζ)` | `B′ = B + D − h(D)`; `∫_{B′} ω − ∫_B ω = ∫_D ω − ∫_D h*ω = 0` when `h*ω = ω` | as stated | N02 clause |
| 1.1 `R = T` with no finite dimension | `R`, `T` with `dt = 1` and `σ_v(·, Ker dt) = 0` | `v = R − T` has `dt(v) = 0` and `σ_v(v, w) = 0` for `w ∈ Ker dt`; since `σ_v` is alternating it is reflexive, so `v = 0` by `isContact_iff_of_isRefl`; the three lemmas' `#check` types have no `FiniteDimensional` | true in every dimension | route replaced (b/C03) |
| 1.4 bijection | two chains with boundary `Σ mᵢ αᵢ − Σ nⱼ βⱼ` and the same relative class | they differ by a boundary plus a 2-cycle of the 1-complex `|α| ∪ |β|`, and `H₂` of that is `0` (injective); fundamental cycles of `S¹` are homologous (onto) | reasons exchanged correctly | C03 text |
| 1.2 finiteness, embedded and iterated | `E(1, √2)`, `L = 3` | `γ₁^k` has action `k ≤ 3` for 3 values of `k`; `γ₂^k` has action `k√2 ≤ 3` for 2 values; so 2 embedded orbits and 5 with iterates | both finite, as stated | C04 text |

## Supplier citations of the changed sections

SurfacesInFourManifolds is on main and is not in `ORDER.txt`, so it is a legal supplier.
CharacteristicClasses and AlgebraicTopology are on main. I checked ownership of the neat–neat
statement of §5.4 on main, in the open roadmap pull requests (`roadmaps grep`) and in the board
packages, and found no owner. SurfacesInFourManifolds §3.3 covers closed–closed and neat–closed
pairs, and neat pairs only in `D⁴`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.3 | SurfacesInFourManifolds §1.1, §1.2, §6.1 | yes (main) | yes | §1.1 gives the products with interval-first orientation (Convention 5), collars and stacking; §1.2 gives neat embeddings; §6.1 gives the representability of a relative class whose boundary is the fundamental class of the link |
| 3.1 | this roadmap 2.3 | yes | yes | the projection of an admissible representative represents `Z` |
| 3.2 | SurfacesInFourManifolds §§3.1–3.2, 3.3, 4.1, 6.3, 1.1 | yes (main) | yes | the relative normal Euler number for a boundary section; Hopf discs `+1`; push-offs meeting at the zeros; gluing of pairs with Euler numbers adding; stacking |
| 3.2 | SurfacesInFourManifolds §5.4 | supplier addition of this package | yes | symmetry, dependence on relative classes only, and invariance under a boundary-moving isotopy keeping the boundaries disjoint |
| addition §5.4 | SurfacesInFourManifolds §§1.1, 1.3, 2.2, 3.3, 5.1, 5.2 | yes (main) | yes | collars, neat tubes, the signs of Convention 8 and the Thom-class route of 3.3, boundary-moving isotopy and its extension (5.2, "Moving boundary") |
| addition §5.4 | CharacteristicClasses 2.4; AlgebraicTopology 6.4 | yes (main) | yes | embedding Gysin maps through the Thom class and a tube; compact-triad Poincaré–Lefschetz duality |
| Overview, Scope, contracts | SurfacesInFourManifolds, as above | yes | yes | prose and contract entries only |

## For the maintainer

- **New supplier addition.** It is SurfacesInFourManifolds §5.4, "Intersection numbers of neat
  surfaces with disjoint boundaries", placed at the end of Layer 5 (isotopy), with slug
  `neat-surface-intersection-numbers`. It has a record in `additions.json` and a `gaps` entry in
  `design/plan.json` (neededBy 3.2).
  - It sits in Layer 5, not beside §3.3, because it needs §§5.1–5.2. That roadmap's Layer 5
    depends on Layers 1–3, so placing it in Layer 3 would make a layer cycle.
  - It has no `.lean` file, because that roadmap's intersection numbers have no Lean signature.
- SurfacesInFourManifolds' Downstream consumers could list this roadmap once both have landed.
- **Not adopted from F01.** I did not cite FourManifolds §3.2 (generic immersions) or
  CharacteristicClasses §2.4a (embedded representatives in closed manifolds), which F01 mentions.
  The relative case comes from SurfacesInFourManifolds §6.1. Representing `Z` by a map (3.1)
  follows from 2.3.
- **Pass b C03.** I took the second option. `Suggested.lean` keeps its signature with no
  `FiniteDimensional`, and only the README route changed.
- The `#check` comparison of the one declaration was done; its type is unchanged.
- The "For the human reviewers" items of both passes (scope, licences, coverage) change nothing
  here.
