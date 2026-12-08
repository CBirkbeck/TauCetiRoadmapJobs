# FIX-PKG-WeightedResolutionCharacteristicZero~2

Findings of `REV-PKG-WeightedResolutionCharacteristicZero` (review of 85b0f68). Only
`packages/WeightedResolutionCharacteristicZero/README.md` changed; `Suggested.lean`, `metadata.toml`,
`sources.toml` and `design/plan.json` are untouched (no finding concerns them, and no supplier gap was added).

## F01 (P2) — applied

Verified. WeightedBlowUps §6.5 (open roadmap, at its head) opens "Let `Y` be a regular Noetherian scheme", and
its §5.1 works on integral Noetherian schemes; its fourth item of §6.5 defines centres on a regular locally
Noetherian Deligne–Mumford stack as compatible families on the Noetherian schemes étale over it. A smooth
`k`-scheme is locally of finite presentation over a field, hence locally Noetherian, and Noetherian only when
quasi-compact; the README allows non-quasi-compact `Y` (Conventions; 4.1).

Changes: Layer 2 opener "regular and Noetherian" → "regular and locally Noetherian, … read on a `Y` that is not
quasi-compact as in the Conventions"; Conventions, ideals: "on a Noetherian scheme" → "on a locally Noetherian
scheme, on which every quasi-coherent ideal is of finite type and so coherent" (Mathlib's `IdealSheafData` is a
quasi-coherent ideal, `AlgebraicGeometry/IdealSheaf/Basic.lean` line 64); Conventions, centres: new clause
(non-quasi-compact `Y`: centre of `Y` as a DM stack, equivalently a compatible family on quasi-compact opens,
since every Noetherian scheme étale over `Y` maps into one; blow-up from §6.5's stack item) with the
line-with-infinitely-many-origins witness. Pattern: the WeightedBlowUps §6.5 supplier contract now says the stack
item is also used for such `Y`. No other "Noetherian" claim about `Y` remains (the other occurrences are about
Noetherian local rings, and 3.4 already said "locally Noetherian").

## F02 (P2) — applied

Verified on the cusp `I = (y² − x³)`, `α = (2, −1)`: `inv_I` is `(2, 3)` at the origin, `(1)` on the rest of the
curve, `(0)` off it, so `{inv ≥ α}` is the origin; the old route gave every point of `V(y)` near the origin, since
for `x ≠ 0` the ideal `I[2] = (x³)` is the unit ideal, of invariant `(0) ≥ (−1)`. The `α₁ ∉ ℤ` case wrote a
negative exponent for `α₁ < 0`.

Change (3.3 route): new case `α₁ ≤ 0`: `{inv ≥ α} = Y`; `α₁ ∉ ℤ` → `α₁ > 0` not an integer; "the closed subset
of a hypersurface of maximal contact `V(x₁)`" → "the closed subset of `V(D^{a−1}(I)) ⊆ V(x₁)`", with one sentence
saying why the points of order below `a` must be left out. New 3.3 Check (negative control) with the cusp values.
Pattern: no other route describes `{inv ≥ α}` or restricts to `V(x₁)` without the order condition (3.4 fourth
item, 4.1, 6.2 use the locus `inv = max`, where the order is the first entry). The Lean statement
`isClosed_setOf_exists_admissible_le` was already correct for such `α` (README 3.4: for `α > (0)` it is
`{inv ≥ α}`; `(2, −1) > (0)`, and the set it defines is the origin).

## C01 — applied

ATW Lemma 5.2.10 (`abramovich-temkin-wlodarczyk2024` line 787) states the hypothesis as
`J ≤ v(x′₁^{a₁})`. Exchange item: "`J` is `(x′₁^{a₁})`-admissible" → "`J ≤ a₁·v(x′₁)`, that is, `J^{1/a₁}` is
`(x′₁)`-admissible (for an integer `a₁`: `J` is `(x′₁^{a₁})`-admissible)". Consumer: the 3.4 route now derives
that hypothesis (`J′^{1/a₁}` is `D^{a₁−1}(I)`-admissible by 2.2, derivatives, and `x₁ ∈ D^{a₁−1}(I)`).

## C02 — applied

Settled on the mathematics. ATW Theorem 1.2.2 (1) (`abramovich-temkin-wlodarczyk2024` line 111) puts the centre
on the locus of maximal invariant, and `()`, the invariant of a zero stalk (ATW after Definition 5.1.1, line 669),
is the largest value; so the centre lives on the components of `𝒴` inside `X`, is the zero Rees algebra there (empty
blow-up, WeightedBlowUps §4.1) and the unit centre elsewhere. The step therefore deletes those components and
changes nothing else. The Check now says so, and that the following steps are those of 6.1 for the remaining pair
(`X₁` contains no component of `𝒴₁`, so it is nowhere dense when nonempty).

## N01 — applied

2.1 local reading: "the centre `J^q = J̄^{qℓ}`" now adds "written `qJ` in the additive notation of WeightedBlowUps
§§5.1, 6.5", which is the notation of `I_{qJ}` (WeightedBlowUps §6.5: `J̄^ℓ` denotes `ℓ·J̄`). The docstring of
`CentrePresentation.ideal` already cites WeightedBlowUps §5.1 for `I_{qJ}`; unchanged.

## Adversarial pass on the changed text

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 3.3 route, `α₁ ≤ 0` | cusp, `α = (−1/2)`; `α = (0)`; `α = (0, 5)` | values `()`, `(2,3)`, `(1)`, `(0)` all `≥ (−1/2)`; `(0) = (0)`; `(0) > (0, 5)` (proper prefix) and `(1) > (0, 5)` | `{inv ≥ α} = 𝔸²` in each case |
| 3.3 route, `α₁ > 0` not integral | cusp, `α = (1/2)`; `α = (3/2, 7)` | `⌈1/2⌉ − 1 = 0`: `V(I)`, the curve, where `inv ≥ (1) > (1/2)`; `⌈3/2⌉ − 1 = 1`: `V(D(I)) = V(y, x²)` = origin, `(2,3) > (3/2, 7)`, `(1) < (3/2, 7)` | holds |
| 3.3 route, `α₁ = a` | cusp, `α = (2, −1)`; cusp, `α = (2, 3)`; Whitney umbrella `x² − y²z`, `α = (2, 2)` | `V(D(I)) = {0}`, `inv_{I[2]}(0) = (3) ≥ (−1)` → origin; `(3) ≥ (3)` → origin; `V(D(I)) = V(x, yz, y²)` = `z`-axis, `I[2] = (y²z, y⁴)` on `V(x)`: order `3` at the origin, so `inv_{I[2]} > (2)`; `(2)` at `z ≠ 0` → `z`-axis | agrees with 3.3 Checks |
| 3.3 route, `α` of length one, `α = (a)` | `I = (x²)` on `𝔸²`, `α = (2)` | `V(D(I)) = V(x)`, `I[2] = 0` on `V(x)`, `inv_{I[2]} = () ≥ ()` → `V(x)`; true values `(2)` on `V(x)` | holds |
| Conventions: centres on non-quasi-compact `Y` | line with infinitely many origins `L`; disjoint union of countably many points | `L` integral, smooth, not qc; qc opens lie in lines with finitely many origins (Noetherian, regular); a Noetherian `U` étale over `L` has quasi-compact image, inside a finite union of charts | equivalence of the two families holds by pullback along open immersions (WeightedBlowUps §5.2 functoriality) |
| Conventions: `IdealSheafData` coherent | `Y = 𝔸¹_k`, `I = (x²)`; the line with infinitely many origins | on each affine open the ideal is one of a Noetherian ring, hence finitely generated, so `I` is of finite type | holds on every locally Noetherian `Y` |
| 2.2 exchange hypothesis | `J = (x², y³)`, `x′₁ = x + y²`; `a₁ = 1/2`, `J = (x^{1/2})`, `x′₁ = x` | `J^{1/2} = (x, y^{3/2})`, `x + y²` has `1 + 2/(3/2) ≥ 1` → admissible; `J ≤ (1/2)v(x)` with equality, and `J^{2} = (x)` is `(x)`-admissible | the two readings agree; for `a₁` non-integral only the valuative one is defined |
| 3.4 route, exchange hypothesis | cusp, `J′ = ((y + x²)², x³)` | `D(I) = (y, x²)`, `J′^{1/2} = (y + x², x^{3/2})`; `y = (y + x²) − x²` with `x²` of value `2/(3/2) = 4/3 ≥ 1` → `y`-admissible | holds |
| 6.1 Check (components inside `X`) | `𝒴 = 𝔸² ⊔ 𝔸²`, `X = (first copy) ⊔ V(y² − x³)` | `inv = ()` on the first copy, `(2,3)` max on the second; step 1: `𝒴₁ = 𝔸²` (second copy), `X₁ = V(y² − x³)` nowhere dense; step 2 the cusp step | `max inv` drops `() > (2, 3) > (1)` as Theorem 1.2.2 (2) asks |

## Checks run

- `lake env lean packages/WeightedResolutionCharacteristicZero/Suggested.lean` (from the content checkout): exit 0;
  five warnings "declaration uses `sorry`" (lines 86, 146, 162, 176, 186), no error.
- `#check @name` for all 11 declarations in a scratch copy, elaborated once: every elaborated type carries the
  binders of its README statement (`[CharZero k]`, `[Smooth f]`, `[Smooth g]`, `[CompactSpace Y]`, `hI`, `hI'`);
  nothing lost, nothing changed (the file is unchanged).
- Dependency check: `depcheck: 46 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Full gate on a scratch copy of the three package files: every check 0 except `git=1`
  ("not a git repository"), an artefact of the scratch copy.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

## For the maintainer

- No Lean name changed and no section id changed; no other roadmap is affected.
- WeightedBlowUps is still an open roadmap pull request; the citations of its §§4.1, 5.1, 5.2, 6.5 were read at its
  head and are unchanged by this round. The new Conventions clause relies on its §6.5 item on centres on
  Deligne–Mumford stacks (families over Noetherian schemes étale over the stack) and its blow-up item.
- Ownership against open pull requests: the listed open roadmaps were not re-searched this round, as no new
  construction was added; the clause on non-quasi-compact schemes uses WeightedBlowUps §6.5's own notion.
