# FIX-RT-WeightedResolutionCharacteristicZero~2

Both second-round red-team passes (`RT-WeightedResolutionCharacteristicZero~2a`, `~2b`) accepted the package and
raised no finding (no R or F item). Between them they raised two small corrections and five format notes. Each one
is settled below in its own section. The two notes on the letter `k` overlap and are settled together. Every
remark was checked against the sources or the pins before it was applied.

## RT-WeightedResolutionCharacteristicZero~2a/C01 (small correction) — applied

The reviewer is right. From the second item and 3.3 you get only `V(J) ∩ U ⊆ {inv_I = inv_I(p)}`. Nothing in the
old route put a point with `inv_I(q) = inv_I(p)` on `V(J)`. The source proves (4) by the same induction
(`abramovich-temkin-wlodarczyk2024` line 826, proof of Theorem 5.3.1 (4)).

Old → new (3.4, route): "The fourth item follows from the second at the points `q`, with 3.3" → both inclusions
proved separately:
- `⊆` uses the successor of `inv_I(p)` in `Γ̄_n` with 3.3, then the second and third items.
- `⊇` is an induction on `k`: `ord_q(I) = a₁` puts `q` on `V(x₁)` (1.3), and 3.2 with the concatenation of 3.1
  does the rest. The base case is `I = (x₁^{a₁})`.

`*Needs:*` gains 1.3 and 0.2, both already in Layer 3's Dependencies. The same reverse inclusion is the "→" half of
the `↔` in `exists_maximal_admissible_centre_nhds`, whose README reading points to this route. Its statement was
already true and is unchanged. 3.3's route and 4.1 were searched for the same gap: 3.3 already places the points of
order `a` on `V(x₁)`, and 4.1 only cites the fourth item.

## RT-WeightedResolutionCharacteristicZero~2a/N01, RT-WeightedResolutionCharacteristicZero~2b/N01 (format note) — applied

- **`k` as field and as length.** In the docstring of `exists_maximal_admissible_centre`, "`Γ_k`, `k` the number of
  parameters" → "`Γ_m`, `m` …". The same repair was made in two other places where both meanings meet: the
  module docstring ("lies in `Γ_m`, `m` its number of parameters") and the docstring of
  `exists_maximal_admissible_centre_nhds` (`x₁, …, x_m`, `a₁ ≤ ⋯ ≤ a_m`, `V(x₁, …, x_m)`). In README 3.4 it became
  "`Γ_m`, `m` its length".
- **`n` as dimension and as tower length.** The Conventions now say that in Layers 5–6 `n` counts the steps and the
  value sets are written `Γ_{dim 𝒴}` / `Γ̄_{dim 𝒴}`. This applies in 5.3 (route), 6.1 (first item) and 6.2 (route).
  The tower letter is kept, because the summary, 6.4 and 6.5 use `X_n`, `𝒴_n`.

## RT-WeightedResolutionCharacteristicZero~2a/N02 (format note) — applied

`TauCeti.eq_residueFieldSection` exists at the pin (`TauCeti/RingTheory/LocalRing/CoefficientField.lean`, line
110). It needs `[Algebra.FormallySmooth k (ResidueField R)]` and `[Algebra.FormallyUnramified k (ResidueField R)]`.
Both hold for `κ(p)`, which is finite separable over `K₀`, hence formally étale.

1.1, route: "gives the unique `K₀`-coefficient field `s`" → "gives a `K₀`-coefficient field `s`, the only one by
`TauCeti.eq_residueFieldSection` (`κ(p)` is formally étale over `K₀`)".

The name was also added in these places:
- the uniqueness clause of 1.5;
- the `*Needs:*` lines of 1.1 and 1.5;
- the Tau Ceti contract, as "the only one when the residue field is moreover formally unramified over the base".

## RT-WeightedResolutionCharacteristicZero~2a/N03 (format note) — applied

The contract of `gap:wbu-stack-strict-transform` now ends "Section: §4.7 (weighted blow-ups over an algebraic
stack)." This matches the plan's `section` (`§4.7`) and the heading "4.7 Over an algebraic stack" at the
WeightedBlowUps head. `design/plan.json` is unchanged.

## RT-WeightedResolutionCharacteristicZero~2a/N04 (format note) — applied

The Conventions witness was `(1, 1, 1) < (1, 1, 2) < (1, 2, 1) < (1, 2) < (2, 2, 1)`, which is the source's own chain.
It is now the roadmap's own chain, `(2, 2) < (2, 3) < (2) < (3, 3)`.

The new chain tests the prefix rule (`(2, 3) < (2)`), which Mathlib's list order reverses. It also tests
lexicographic comparison at both indices. 0.1, Checks, keeps the source's chain, which is cited there.

## RT-WeightedResolutionCharacteristicZero~2b/C01 (small correction) — applied

The reviewer is right. In characteristic zero every residue field is separable over `k` in the general sense. At
the pin, `TauCeti.exists_coordinates` (`TauCeti/RingTheory/LocalRing/Coordinates.lean`, line 222) asks for
`[Algebra.FormallyEtale K (ResidueField Q)]`.

1.1: "the local rings with separable residue field over `k`, which are the closed points" → "the local rings whose
residue field is formally étale over `k`, as the declaration asks, which on a smooth `k`-scheme are those whose
residue field is finite over `k`, the local rings at the closed points". The Tau Ceti contract already said
"formally étale". No other place used "separable residue field" in this sense.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.4, fourth item, `⊆` | cusp at `0`; `(x²y)` at `0` | Cusp: `inv(0) = (2,3)`. Its successor in `Γ̄₂` is `α⁺ = (2,4)`, since `(2,3) < (2,4) < ⋯ < (2)` and `(2,3,1) < (2,3)` lies outside `Γ₂`. `{inv ≥ (2,4)} = ∅`, so `U = 𝔸²`. `V(y,x) = {0}`, with `inv = (2,3)` there. `(x²y)`: `inv(0) = (3,3)` (`D²I = (x,y)`, `C(I,3)\|_{x=0} = (y⁶)`, `a₂ = 6/2! = 3`) | holds |
| 3.4, fourth item, `⊇` (new route) | cusp; `(x²y)`; `(x²)` (`k = 1`); generic point of `V(x)` for `(x²)` | Cusp: `inv(q) = (2,3)` ⇒ `ord_q = 2` ⇒ `q ∈ V(y, x²) ⊆ V(y)`. Then `I[2] = (x³)` on `V(y)` has `inv(q) = (3)` ⇒ `x(q) = 0`. `(x²y)`: `ord_q = 3` ⇒ `q ∈ V(D²I) = V(x,y)`. `(x²)`: `ord_q(x²) = 2 ≥ 1` ⇒ `x(q) = 0`, the generic point of `V(x)` included. Off `V(x)`: `(0) ≠ (2)` | each `q` with the maximal value lies on `V(J)` |
| 1.1, `exists_coordinates` range | origin of `𝔸²`; generic point of `V(x)`; closed point `x² = 2` of `𝔸¹_ℚ` | `κ = k`: formally étale and finite. `κ = k(y)`: `Ω_{k(y)/k} = k(y)dy ≠ 0`, so not formally unramified, and not finite, though separably generated (the wrong variant accepts it). `κ = ℚ(√2)`: finite separable and formally étale | the new wording matches the declaration; the old wording admitted `k(y)`, against 1.1, Checks |
| 1.1, uniqueness of `s` | generic point of `V(x) ⊂ 𝔸²`; generic point of `V(y − x²)` | `K₀ = k(y) = κ(p)`: one section. `κ = k(x) = K₀(√y)` with `K₀ = k(y)`: degree 2, separable, so formally étale, and the section is unique. Wrong variant, uniqueness over `k`: `k(y)[[x]]` has the `k`-sections `y ↦ y` and `y ↦ y + x` | uniqueness over `K₀`, not over `k`; as stated |
| Conventions witness | `(2,2)`, `(2,3)`, `(2)`, `(3,3)` | `2 < 3` at index 2. `(2)` is a proper prefix of `(2,3)`, so it is larger. `2 < 3` at index 1, twice. Mathlib's list order gives `(2) < (2,3)` and breaks the chain | the chain holds and separates the two orders |
| `Γ_{dim 𝒴}` in 5.3, 6.1, 6.2 | cusp in `𝔸²`; plane and cusp in `𝔸³` | Cusp: `max inv` goes `(2,3) → (1) → (0)` in `Γ̄₂`. Plane and cusp in `𝔸³`: the values `(1)` and `(1,2,3)` lie in `Γ₃`, the latter with `b = (1, 2·0!, 3·0!·1!) = (1, 2, 3)`. Blow-ups and root stacks keep the dimension | same content, notation only |
| Docstrings with `m` | `exists_maximal_admissible_centre`, `_nhds` | `valueSet c.length`, with `m = c.length`. Signatures are unchanged (`#check` below) | agrees |

## Checks

- **Elaboration.** `lake env lean packages/WeightedResolutionCharacteristicZero/Suggested.lean` from the content
  checkout gave six `declaration uses 'sorry'` warnings, at lines 88, 148, 169, 188, 202 and 212, one per theorem.
  There were no errors. No `TauCeti.*` import is used.
- **Signatures.** I put `#check @name` for all 12 declarations into one scratch file and elaborated it. Every theorem
  carries `k`, `[Field k]`, `[CharZero k]`, `f` and `[Smooth f]` in its own signature. `finite_setOf_maximal_admissible_inv`
  also carries `[CompactSpace Y]`. No binder is lost. Only docstrings changed this round, and every elaborated type is
  identical to the one supplied with the job.
- **Dependency check.**
  ```
  depcheck: 47 roadmaps, 176 edges, 0 problem(s)
  ```
  No UPWARD, CYCLE or `moved:` line.
- **Full gate on a scratch copy** (README, `Suggested.lean`, `metadata.toml`):
  ```
  gate WeightedResolutionCharacteristicZero: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  ```
  `git=1` fails only because the scratch copy is not a git repository.
- **Citations.** `roadmaps resolve` on the edited README finds no unresolved cross-roadmap citation and no unresolved
  Lean name. The worker's single lead, `Stacks.points.atlasOpenSurjective`, is a false positive:
  SchemeAndStackFoundations §1.20 on main names it as `.atlasOpenSurjective` of `Stacks.points`. The tool does not
  check library names, so I checked `TauCeti.eq_residueFieldSection` and `TauCeti.exists_coordinates` by hand at the
  pin (lines above).

## For the maintainer

- **Names.** No Lean name, section id, layer id or gap slug changed. Nothing that other roadmaps cite changed.
- **Ownership.** No new construction was added. Ownership against the 40 open pull requests listed for this job is
  unchanged from the previous round.
- **`design/plan.json`.** Unchanged. The `§4.7` section of the wbu gap was already recorded there.
- **Sources.** No new source and no `needs-references.toml`.
- **Suspicious text.** None found in the reviews.
