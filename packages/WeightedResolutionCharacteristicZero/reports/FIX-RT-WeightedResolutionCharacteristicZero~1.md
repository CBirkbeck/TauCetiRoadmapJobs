# FIX-RT-WeightedResolutionCharacteristicZero~1

Both red-team passes (`RT-WeightedResolutionCharacteristicZero~1a`, `~1b`) accepted the package and raised no
finding (no R or F item). They raised six small corrections and five format notes. All are settled below, one
section each; the two that overlap (2.4's `*Needs:*` line) are settled together.

## RT-WeightedResolutionCharacteristicZero~1a/C01 (small correction) — applied

`Suggested.lean`, module docstring, last "Not statable" bullet: "automorphism groups of points of stacks, coarse
moduli spaces and algebraic spaces" → "stacks, automorphism groups of their points and coarse moduli spaces".
Checked at the pin: `TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace` is in
`TauCeti/AlgebraicGeometry/AlgebraicSpace/Basic.lean`, line 195.

## RT-WeightedResolutionCharacteristicZero~1a/C02 (small correction) — applied

Checked at the pin. `TauCeti.exists_surjective_mvPowerSeries_of_span_eq_maximalIdeal`
(`TauCeti/RingTheory/LocalRing/CoefficientField.lean`, line 148) says only that some section `s` exists.
`MvPowerSeries.exists_surjective_ringHom_of_isAdicComplete` (`TauCeti/RingTheory/MvPowerSeries/Evaluation.lean`,
line 336) takes a prescribed `s`. In 1.1's route, its `*Needs:*` line and the Tau Ceti contract, the old name →
the new one, applied to `s = residueFieldSection` and the `x_i`. The contract bullet now says what is assumed.

## RT-WeightedResolutionCharacteristicZero~1a/C03 (small correction) — applied

6.1, Checks, second item. Added before "The step deletes them": "The definition of `F₁` above, made for `X`
nowhere dense, extends to such pairs by taking as centre the zero Rees algebra over those components and the unit
centre elsewhere, as 4.2 does where the maximum is not attained." Checked at the WeightedBlowUps head: §4.1 has
the zero Rees algebra blowing up to the empty stack.

## RT-WeightedResolutionCharacteristicZero~1a/N01, RT-WeightedResolutionCharacteristicZero~1b/C02 (format note / small correction) — applied

`*Needs:*` lines: 2.4 gains 2.2; 3.1 gains 2.1; 4.2 gains 3.2; 6.1 gains 3.1 and 0.2 (b/C02, second half).
After 3.2's and 3.3's forward pointers to 3.4 I added the clause "3.4 enters only that reading, not the statement
or the route". The same pattern reached the Dependencies blocks: Layer 2 now ends "with 2.4 also after 2.2", and
Layer 6 reads "Layers 0 and 2–5" instead of "Layers 3–5". Layer 6 needed this already before this round, since 6.2
uses 0.2 and 6.3 uses 2.4. None of these edges goes upward.

## RT-WeightedResolutionCharacteristicZero~1a/N02 (format note) — applied

6.2, first sentence: "let `F(X, 𝒴)` … be the maximal sequence of steps … whose centres are nowhere dense in `X_i`"
→ "start from `(X₀, 𝒴₀) = (X, 𝒴)` and put `(X_{i+1}, 𝒴_{i+1}) = F₁(X_i, 𝒴_i)` for as long as the support of
`J̄(X_i, 𝒴_i)` is nowhere dense in `X_i`; the resulting tower …, of length `n`, is `F(X, 𝒴)`." The meaning is
unchanged: the cusp gives `n = 1` and `V(x²)` gives `n = 0`, as in 6.2's Checks.

## RT-WeightedResolutionCharacteristicZero~1b/C01 (small correction) — applied

I recomputed the 5.3 Check on `x²yz + yz⁴` and the review is right.
- `z`-chart: the weak transform is `y₃(x₃² + z)`, with invariant `(2, 2)` along `y₃ = x₃² + z = 0`.
- `y`-chart: the weak transform is `z₂(x₂² + yz₂³)`, of order `3` along `x₂ = z₂ = 0`.
- `x`-chart: the weak transform is `y₁z₁(1 + xz₁³)`, of order `≤ 2`.

So the second centre does not meet the `z`-chart. The source's §8.3 says only "the new invariant is (2, 2)" on
that chart (`abramovich-temkin-wlodarczyk2024` lines 1015–1017). New text: it names the chart coordinates and the
weak transform. It says the first centre of the sequence that meets the `z`-chart is `(y₃, x₃² + z)` reduced, by
5.3's functoriality item for the open chart, and that the next step lies over the `y`-axis.

## RT-WeightedResolutionCharacteristicZero~1b/C03 (small correction) — applied differently

The review asked only that the docstring call 3.4's support clause README-only. That clause is statable at the
pins, so I stated it instead, as `exists_maximal_admissible_centre_nhds` (the review offered this). Content:
- there are an open `U ∋ p`, an admissible `CentrePresentation` `c` at `p`, and sections `x` over `U` whose germs
  at `p` are `c.x`;
- at every `q ∈ U`, every admissible presentation has invariant `≤ c.invariant`;
- one with invariant equal to `c.invariant` exists exactly when every `x_i` vanishes at `q`.

Docstring "Stated here", 3.4 *In the local ring* and the guide's list now name it. The last clause (`J_q(I) = J`
near `q`) is the one part not stated in Lean, and the README says so.

## RT-WeightedResolutionCharacteristicZero~1b/N01 (format note) — applied

1.2, Checks, first item: the pointer to ResolutionOfSingularitiesCharacteristicZero §2.15, Checks, now follows
`D((x³)) = (x²)` and says that section also has the `𝔽₃` case. Checked on main: its Checks hold exactly these two
values.

## RT-WeightedResolutionCharacteristicZero~1b/N02 (format note) — applied

References: the Kollár entry now gives the three pairs. The book's 3.67, 3.92 and 3.99, as cited by
Abramovich–Temkin–Włodarczyk, are the lecture's Theorem 76, Theorem 92 and Proposition 99. I could not open the
book, so the pairs were matched by content:
- `abramovich-temkin-wlodarczyk2024` line 621 cites 3.92 for its Theorem 4.3.1, the lecture's Theorem 92 ("Uniqueness of
  maximal contact", `kollar2007` line 2589);
- line 655 cites 3.99 for D-balance, Proposition 99 (8) (`kollar2007` line 2752);
- line 896 cites 3.67 for the transform inclusions, Theorem 76 (`kollar2007` line 2160).

## RT-WeightedResolutionCharacteristicZero~1b/N03 (format note) — disputed

No edit. The note itself says none is needed: both places already call `WeightedBlowUpsPartII` "proposed" and
"not in this roadmap". The optional alternative, dropping the name for "a Part II of WeightedBlowUps", would
delete a proposed name, and a repair does not do that unless the content is false. The name is plain prose, not
backticked, so no Lean-name claim is made.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 Cohen surjection with the prescribed `s` | generic point of `V(x) ⊂ 𝔸²`, `r = 1`; closed point of `𝔸²`, `r = 2` | `K₀ = k(y)`, `𝒪̂ = k(y)[[x]]`, `s = residueFieldSection`, `residue ∘ s = id` gives the surjectivity hypothesis; `X ↦ x` onto; both sides regular of dimension 1. At the origin `K₀ = k`, `κ(p)[[X,Y]] → k[x,y]^ = k[[x,y]]`, an isomorphism | holds; the hypotheses of the cited lemma (finite `σ`, `IsAdicComplete 𝔪`, `span x = 𝔪`) hold |
| 5.3 Check, `x²yz + yz⁴` | the three charts of `Bl₀𝔸³` | `ord₀ = 4`, `inv = (4,4,4)` (orders of `D^i(I)\|_{x=0}`: `5,4,2,1` against weights `4,3,2,1`, so `b₂ = 24`, `a₂ = 4`; then `b₃ = 24!`, `a₃ = 24!/(3!·23!) = 4`). `z`: `z⁴·y₃(x₃²+z)`, `D = (y₃, x₃²+z)`, `C\|_{y₃=0} = ((x₃²+z)²)`, `inv = (2,2)`. `y`: `y⁴·z₂(x₂²+yz₂³)`, order 3 on `x₂ = z₂ = 0`. `x`: `x⁴·y₁z₁(1+xz₁³)`, order ≤ 2 | the second centre lies on the `y`-chart; on the `z`-chart the first non-empty step is `(y₃, x₃²+z)`, tangent to `z = 0` |
| 6.1 extension of `F₁` | `𝒴 = 𝔸¹ ⊔ 𝔸²`, `X = 𝔸¹ ⊔ V(y²−x³)` | `I_X = 0` on `𝔸¹` (`inv = ()`), `(y²−x³)` on `𝔸²` (max `(2,3) < ()`). Centre: zero Rees algebra on `𝔸¹` (blow-up `∅`), unit centre on `𝔸²` (identity), so `(X₁, 𝒴₁) = (cusp, 𝔸²)`. Wrong variant: blowing up `(y², x³)` on `𝔸²` at the same step is not 4.2's rule, since the maximum `()` is not attained there | as stated |
| 6.2 definition of `F` | cusp; `V(x²)`; node | cusp: the support `{0}` of `J̄(X₀)` is nowhere dense in `X₀`, then `J̄(X₁)` has support `X₁`, so `n = 1`. `V(x²)`: the support `V(x) = \|X\|` is not nowhere dense, so `n = 0`. Node: the support `{0}`, `X₁` is two disjoint lines, then the support is `X₁`, so `n = 1` | agrees with 6.2, Checks |
| `exists_maximal_admissible_centre_nhds` | cusp at `0`; `(x²)` at `0`; node `(xy)` at `0`; `(x²y)` at the generic point of `V(x)`; `I_p = ⊤`; `I_p = 0`; `m = 0` | Cusp: `c = (y,x; 2,3)`. On the curve minus `0`, `inv = (1) < (2,3)` and `y, x` don't both vanish. At the curve's generic point (a DVR, order 1), `(1)`. Unit stalks have no admissible presentation, and their right side is false. `(x²)`: `inv = (2)` on all of `V(x)`, the generic point included, and that is where `x = 0`. Node: `inv = (1)` on the axes minus `0`, and `(2,2)` exactly at `V(x,y)`. `(x²y)` at `η_{V(x)}`: `inv = (2)`, and `U = 𝔸² ∖ {0}` must avoid the origin, where `ord = 3`. `I_p = ⊤`: no admissible `c`, so false (`hI'` is needed; negative control). `I_p = 0` (`hI` dropped): true with `U` the component of `p`, since `I_η = 0` forces `I_q = 0` in a domain. The README's hypothesis is kept so that README and Lean agree. `m = 0` is excluded, since the empty family is admissible only for `0`. Vacuity: at `q = p` the right side holds, so `c.invariant = inv_I(p)` | true; ties `c` to `J_p(I)` by `exists_maximal_admissible_centre`; the order used is `instLinearOrderInvariant` (checked with `pp.explicit`) |
| References, Kollár pairs | ATW lines 621, 655, 896 against `kollar2007` lines 2589, 2752, 2160 | uniqueness of maximal contact; D-balance; derivatives under blow-up | contents agree |

## Checks

- **Elaboration.** `lake env lean packages/WeightedResolutionCharacteristicZero/Suggested.lean` from the content
  checkout gave six `declaration uses 'sorry'` warnings, at lines 87, 147, 168, 187, 201 and 211, one per theorem.
  No errors. No `TauCeti.*` import is used.
- **Signatures.** I put `#check @name` for all 12 declarations into one scratch file and elaborated it. Every
  theorem carries `k`, `[Field k]`, `[CharZero k]`, `f` and `[Smooth f]` in its own signature, and
  `finite_setOf_maximal_admissible_inv` also carries `[CompactSpace Y]`. The new theorem carries `I`, `p`, `hI`
  and `hI'`. No binder is lost; each type matches its README statement. The 11 earlier declarations are unchanged.
- **Dependency check.**
  ```
  depcheck: 47 roadmaps, 176 edges, 0 problem(s)
  ```
  No UPWARD, CYCLE or `moved:` line. The counts differ from the reviews' `46 / 166` because of the index, not the
  README: the edges added this round are all internal.
- **Full gate on a scratch copy** (README, `Suggested.lean`, `metadata.toml`):
  ```
  gate WeightedResolutionCharacteristicZero: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  ```
  `git=1` fails only because the scratch copy is not a git repository.
- **Citations.** `roadmaps resolve` on the edited README reports no cross-roadmap citation and no Lean name found
  nowhere. The worker's single lead, `Stacks.points.atlasOpenSurjective`, is a false positive: SchemeAndStackFoundations
  §1.20 on main defines it as `.atlasOpenSurjective` under `Stacks.points`. The tool does not check library names,
  so I checked by hand at the pin: `MvPowerSeries.exists_surjective_ringHom_of_isAdicComplete` (above) and
  `TauCeti.residueFieldSection` (`CoefficientField.lean`, line 95).

## For the maintainer

- **New Lean name.** `TauCetiRoadmap.WeightedResolutionCharacteristicZero.exists_maximal_admissible_centre_nhds`.
  No roadmap on main or in an open pull request has this name. No other name, section id, layer id or gap changed.
- **Ownership.** The new statement is this roadmap's own 3.4. WeightedBlowUps' scope hands the invariant and its
  centres to this roadmap. Ownership against open pull requests was checked with `roadmaps grep`.
- **`design/plan.json`.** It still lists `TauCeti.exists_surjective_mvPowerSeries_of_span_eq_maximalIdeal` as a
  prerequisite of 1.1. That declaration exists at the pin. Only the top-level `gaps` list may be edited here, and
  it needed no change.
- **Sources.** No new source and no `needs-references.toml`. The Kollár book stays unread; its numbering is cited
  only as Abramovich–Temkin–Włodarczyk use it.
- **Suspicious text.** None found in the reviews.
