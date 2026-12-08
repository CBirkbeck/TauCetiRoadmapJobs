# PKG-NormalizedLinksAndModelFunctions

The accepted design is written out as the package `packages/NormalizedLinksAndModelFunctions/`:
`README.md` (5 layers, every target, Check and worked example of the design kept), `Suggested.lean`
(13 definitions and 9 headline theorems, each with `sorry`), `metadata.toml` (`topic = "math.AG"`, as
SchemeAndStackFoundations on main) and `sources.toml` (14 entries, one locator added). `design/plan.json`
is unchanged: no supplier gap is needed.

## Headline theorems

| Headline | README | Status |
|---|---|---|
| `X^ℶ` is compact for `X` locally Noetherian and quasi-compact | 1.2 | stated: `CentredSeminorm.compactSpace` |
| `X^ℶ` is Hausdorff for every locally Noetherian `X` | 1.2, 1.6 | stated: `CentredSeminorm.t2Space` |
| `NL(X, Z)` is compact for `X` Noetherian, `Z` closed | 2.3 | stated: `NormalizedLink.compactSpace` |
| `NL(X, Z)` is Hausdorff for `X` locally Noetherian, `Z` closed | 2.3 | stated: `NormalizedLink.t2Space` |
| the slice `v(𝔞) = 1` lies in `T(X, V(𝔞))` and maps homeomorphically onto `NL(X, V(𝔞))` | 2.3 | stated: `exists_homeomorph_slice` |
| invariance of `T(X, Z)` under proper morphisms that are isomorphisms over `X ∖ Z` | 2.2 | stated: `exists_homeomorph_puncturedTube_of_isProper` |
| the integral-closure criterion on the punctured tube | 3.3 | stated: `le_idealIntegralClosure_iff_forall_mem_puncturedTube` |
| density of the functions `log\|𝔟\|`, `V(𝔟) ⊆ V(𝔞)`, on the slice `S_𝔞` (X Noetherian) | 4.1 | stated: `exists_approx_log_absIdeal` |
| density of the piecewise linear functions of flag ideals in `C(X^ℶ, ℝ)` (X Noetherian) | 4.2 | stated: `FlagIdeal.exists_approx_eval` |
| comparison of `X^ℶ` with `X^an` over a trivially valued field; links at infinity; the generic fibre of a proper model is `X^an` | 1.7, 2.5, 2.4 | not statable: no Berkovich analytification of a scheme in either pinned library |
| density of model functions `φ_D` of vertical Cartier divisors in `C(X^an, ℝ)`, any residue characteristic | 4.3 | not statable: no `X^an`; Tau Ceti has `CartierDivisor`, but the value of a point of `X^ℶ` on a Cartier divisor is read from local equations, and its independence of them is a theorem (3.2), not a simple definition |
| skeleton and retraction of a strict normal crossings pair; skeleta of models; the limit theorems for a pair and for `Val_X` | 5.2–5.4, 5.6, 5.7 | not statable: no strict normal crossings divisors, log resolutions or monomial valuations of regular local rings at the pins (SchemeAndStackFoundations §4.17 and LocalUniformization §1.2 are roadmaps; existence of monomial valuations is itself a theorem) |

The Lean file states the stated headlines on the native carrier `CentredSeminorm X` (a structure of a point
and a `MulRingSeminorm` on the stalk with the two defining conditions), whose topology is the final
topology (`⨆` of coinduced topologies) of the affine pieces, each with the topology induced by the
evaluations on `Γ(X, U)`; this is the design's definition verbatim, since restriction is injective on a
piece. The support is `Scheme.fromSpecStalk` applied to the prime `kerIdeal p`; `f^ℶ` is
`CentredSeminorm.map` (localness of the stalk map gives the centre condition, proved in the definition);
`|𝔟|(x)` is `CentredSeminorm.absIdeal`, an `sSup` over a nonempty set bounded by `1`; the normalized link
is a `Quot` of the punctured tube by `SameOrbit`, which avoids constructing `p^t` (whose triangle
inequality is a theorem); flag ideals evaluate as `log (⨆ λ, |𝔞_λ| e^λ)`, positive and bounded, so
`Real.log 0` never occurs. `IsIntegralOverIdeal` and `idealIntegralClosure` repeat, with the same bodies,
IntegralClosureOfIdealsAndReductionsPartII's definitions (as that roadmap repeats Part I's), under this
roadmap's namespace; README "Scope and ownership" says so.

## Review notes applied

- **C01 (5.4, BFJ16 bullet).** The bullet now takes `𝒳` a *projective* SNC model, with `X^an = 𝒳̂_η`
  (2.4), and the last clause says "projective SNC models `𝒳 ≥ 𝒴`". The Check is moved to the blow-up of
  `ℙ¹_R` at a `k`-rational point of the special fibre, whose chart at `E₁ ∩ E₂` is `xy = ϖ` (computed:
  `ϖ = x·y`, exceptional divisor `V(x)`, strict transform `V(y)`, both of multiplicity one), and says that
  the annulus model alone is not proper.
- **C02 (5.5).** "BdFFU's good resolutions of `N` on which `I_N·𝒪` is invertible (a cofinal family of
  them)", with the reviewer's example added to the text: `I_N = xy·(x, y)` on `𝔸²`, where the identity is a
  good resolution and `v(I_N) = w₁ + w₂ + min(w₁, w₂)`.
- **C03 (1.2/1.6).** 1.2 says "Hausdorff … (`CentredSeminorm.t2Space`, proved in 1.6)" and its route sends
  the proof to 1.6, which needs only the pieces and topology of 1.2; 1.6's last bullet names the clause.

## Other corrections

- Two code spans wrapped across lines (1.5 Checks, 3.3 Checks) are rewrapped onto one line each; the
  gate's `tex` check counts such spans.
- "the proposed NormalizedLinksAndModelFunctionsPartII" and "the same proposed Part II" read "the Part II"
  (timeless text).
- The Summary's first headline was stated for Noetherian `X`; it now has the layers' hypotheses (Hausdorff
  and slices for locally Noetherian `X`, compact for Noetherian `X`), the second headline (3.3) is stated
  for locally Noetherian `X` as in 3.3, and the density headline includes 4.1 and states 4.2 for every
  Noetherian `X` with no base field, as 4.2 does. The neighbours paragraph names five roadmaps (it named
  six); SchemeAndStackFoundations remains in the supplier contracts.
- 4.3's first Check computes on the blown-up node, which is not proper; it now says the computation is at
  `ξ_E` and valid on any model, 3.2 defining `φ_D` there.
- Conventions say that a coherent ideal is a Mathlib `IdealSheafData` (quasi-coherent, hence coherent on a
  locally Noetherian scheme) with zero locus its `support`, and that Lean records `|𝔟|(x)`.
- `#check @` of every declaration (scratch file, elaborated once) matched the README statements. One
  change followed: `exists_homeomorph_puncturedTube_of_isProper` dropped `[IsLocallyNoetherian X']`, which
  follows from properness over a locally Noetherian `X` and is not a hypothesis of 2.2. No `variable`
  hypothesis was lost: every theorem carries its instance arguments in its own signature.

## What the README could not support; notions moved down

Nothing in the design was unsupported at the package stage. No notion is moved down from a later roadmap:
every supplier is earlier in the merge order or on main.

## Duplication sweep

No removals. By object, against main, the open roadmap heads (via `roadmaps grep`) and the pins:

- `X^ℶ`, centred seminorms, punctured tubes of schemes, normalized links, slices, flag ideals: no other
  owner ("centred seminorm", "normalized link", "flag ideal", "seminorms bounded by one", "normalized
  Berkovich/valuation space": no match outside this roadmap's consumers; "punctured tube" occurs only in
  unrelated senses — four-manifold surgery, rigid residue discs).
- Pins: no Berkovich space of a scheme, no `MulRingSeminorm` in Tau Ceti, no strict normal crossings
  divisor, no integral closure of ideals in Mathlib (hence the repeated ICP2 definitions). Tau Ceti's
  `AdicSpace/Spa/RankLeOne.lean` concerns rank-one points of adic spectra, the comparison the README
  leaves to the Part II.
- Model functions: TropicalAndBerkovichArithmetic §6.4 (on main) proves density of formal model
  functions over every complete nontrivially valued rank-one field; 4.3 here is the algebraic-model class
  over a complete discrete valuation ring. Kept as the design's comparison ("compared, not imported").
- Divisorial valuations and log resolutions: MultiplierIdealsOfPairsAndPointSeparation §9.10a (on main,
  nested under RiemannHypothesisForDirichletLFunctions) takes divisors over a normal variety as discrete
  valuation rings and defines log resolutions of `(X, Δ)` with a `ℚ`-divisor; JetSchemesAndArcSpaces
  consumes it. These are different objects from 3.1's divisorial points of `X^ℶ` and 5.5's log
  resolutions of `(X, 𝔞)`; a comparison sentence was added to "Compared, not imported".
- LogCalabiYauPairs (open, not in the merge order) states dual complexes, monomial valuations and stratum
  blow-ups for divisors on smooth varieties over a field. This roadmap is in the merge order (after
  ConeComplexesAndSubdivisions) and so is the earlier owner of the common range; the later roadmap should
  cite 5.1, 5.2 and 5.5 for strict divisors. The README states the comparison (unchanged from the design).
- Ownership against the 38 open roadmap pull requests with sibling checkouts was checked through
  `roadmaps grep` at their heads; the board's package index lists no package under review.

## Adversarial pass (statements written or changed)

| Statement | Instances | Computed | Result / change |
|---|---|---|---|
| `kerIdeal p` prime | zero ring; `ℤ`, `\|·\|₂`; trivial point at `(p)` | zero ring: `p(1) = p(0)` forces `1 = 0`, no seminorm, instance vacuous; `ker \|·\|₂ = 0`; trivial point: `ker = (p)`; `p(1) = 1 ≠ 0` | holds |
| `CentredSeminorm` conditions | `Spec k`; stalk `k(u)` at the generic point of `𝔸¹`; stalk at `0` | `p(λ)p(λ⁻¹) = 1`, both `≤ 1`: one point; `\|f\| = e^{deg f}` has `\|u\| = e > 1` (fails `le_one`) and `\|1/u\| = e⁻¹ < 1` (fails `lt_one_iff`); `x_r`: `p(u) = r < 1`, units `1` | both conditions exclude a plausible wrong point |
| topology `⨆ coinduced` | order check; `X = ∅`, `Spec k` | `Continuous f ↔ coinduced f t ≤ t'`: the finest topology making all inclusions continuous is `⨆`; `⨅` would be coarser than each piece's image; empty and one-point spaces | holds |
| `support` | `x_r`, `σ(0)` on `𝔸¹` | `ker = 0` ↦ generic point; `ker = 𝔪` ↦ origin | holds |
| `map` | `Spec k → 𝔸¹` at `0`; `u ↦ u²` | `p(φ(u)) = p(0) = 0`: `σ(0)`; `\|u\|(x_r ∘ f^♯) = r²` | holds |
| `absIdeal` | `⊤`, `⊥`, `(u)` at `x_r`, `(u², uw)` at `(1, 2)` | `1`; `0`; `r`; `max(e⁻², e⁻³) = e⁻²` (an `inf` would give `p(0) = 0` always) | holds; set nonempty (`0` is a section) and bounded by `1` |
| `puncturedTube` | `𝔸¹`, `Z = {0}` | contains `x_r`; `σ(0)` excluded (support `0 ∈ Z`); `σ(η)` excluded (centre `η ∉ Z`) | holds |
| `SameOrbit` | `x_r`, `x_s`; `x_r`, `σ(0)` | `s = r^t`, `t = log s/log r > 0`; `0 = r^t` impossible for `t > 0` | holds; symmetric (`1/t`), transitive |
| `slice`, `exists_homeomorph_slice` | `(u)`, `(u²)` on `𝔸¹`; `𝔞 = ⊤`, `⊥`; `𝔞` nilpotent | slices `{x_{1/e}}`, `{x_{e^{−1/2}}}`, NL one point; `\|⊤\| = 1`, `\|⊥\| = 0`: slices empty, `T(X, ∅) = T(X, X) = ∅`; nilpotent: `p(f)^n = 0`, `\|𝔞\| = 0`, slice empty, `V(𝔞) = X` | holds; inclusion in `T(X, V(𝔞))`: `\|𝔞\| < 1` iff centre in `V(𝔞)`, `\|𝔞\| > 0` iff support outside |
| `exists_homeomorph_puncturedTube_of_isProper` | blow-up of `𝔸²` at `0`; `Spec k → 𝔸²` at `0`; open immersion `𝔸² ∖ {(1, 0)} → 𝔸²` | `(1, √2)` ↦ chart values `(1, √2 − 1)`; closed point: `f⁻¹(X ∖ Z) = ∅`, not an isomorphism over `X ∖ Z`, excluded; open immersion: not proper, misses points centred at `(1, 0)` | hypotheses needed; `X′` locally Noetherian dropped (implied) |
| 3.3 Lean form | `(u², w²)`, `J = (uw)`, `(u)`; `k[u, w]/(uw)`, `Z = V(u)`; `Z = ∅`; `I = ⊥` | `\|uw\| = e^{−(a+b)} ≤ e^{−2 min(a,b)}`; at `(1, 1)`: `e⁻¹ ≤ e⁻²` false, `u ∉ Ī`; nowhere density fails, RHS holds (`\|w\| = 0`), LHS fails; `Z = ∅` forces `I = ⊤`, both sides true; `I = ⊥` forces `X = ∅` | holds; nowhere density needed |
| `IsIntegralOverIdeal` | `I = ⊤`; `I = ⊥`; `i > natDegree` | `X − x` works; coefficients `0` below the top: `xⁿ = 0`, closure = nilradical; `I^(deg − i) = I^0 = ⊤`, coefficient `0` | holds (junk subtraction harmless) |
| `exists_approx_log_absIdeal` | `𝔸¹`, `𝔞 = (u)`; empty slice; `𝔞 = 𝔪` on `𝔸²` | one point, `ℚ` dense in `ℝ`; `n = 0`; `log\|(u)\| = −a` on `min(a, b) = 1`, `max(log\|u\|, log\|w\|) = −1` | holds; `\|𝔟\| > 0` on the slice, so `Real.log 0` never occurs |
| `FlagIdeal.eval` | constant flag (`⊤` for `λ ≤ 1`); `𝔟 + (ϖ)`; `\|𝔟\| = 0` | `log e = 1`; `log max(e⁻¹, \|𝔟\|) = max(−1, log\|𝔟\|)`; `log e⁻¹ = −1` (additive form with `Real.log 0 = 0` would give the junk `0 + 0`) | holds; supremum bounded by `e^{m}` and positive |
| 5.4 C01 Check | blow-up of `ℙ¹_R` at `(x, ϖ)` | chart `R[x, y]/(xy − ϖ)`, `div ϖ = E₂ + E₁`, `b = (1, 1)`; `\|x\| = e^{−a}` ↦ `(a, 1 − a)`, `a + (1 − a) = 1` | holds |
| 5.5 C02 | `I_N = (x²y, xy²)` on `𝔸²` at `(w₁, w₂)` | `min(2w₁ + w₂, w₁ + 2w₂) = w₁ + w₂ + min(w₁, w₂)`, not linear | wording repaired |
| 4.3 Check scope | blown-up node | `φ_{𝒳_k}(x_E) = 0 + 0 + 2·(1/2) = 1`, local at `ξ_E` | annotated |
| Summary headlines | `(𝔸¹, 0)`; `Z = X`; `Spec K`; a regular curve over `ℚ` | slices `{x_{1/e}}`; `T = ∅`; `𝒟 = ℚ` dense in `ℝ`; limit one point | agree with 2.3, 3.3, 4.1–4.3, 5.6 |

## Elaboration

`lake env lean packages/NormalizedLinksAndModelFunctions/Suggested.lean`, run from the content checkout
at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): exactly 9 warnings `declaration uses 'sorry'` (the
9 theorems), no other message. No `TauCeti.*` import is used. The `#check @` scratch file elaborated with
the same 9 warnings and the 23 types recorded.

## Dependency check

    depcheck: 45 roadmaps, 163 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line (the roadmap stands at line 460 of the merge order, after
ConeComplexesAndSubdivisions). The design review's "47 roadmaps, 209 edges" was computed on another
index; the edited README adds no supplier.

## Gate on a scratch copy

    gate NormalizedLinksAndModelFunctions: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
      git: git status --short: fatal: not a git repository (or any of the parent directories): .git

`git=1` is an artefact of the scratch copy, which is not a repository.

## Citations and sources

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. Library
  names (not checked by the resolver on this host) were checked by hand at the pins, including the two
  new ones: `AlgebraicGeometry.Scheme.IdealSheafData.support` (`Mathlib/AlgebraicGeometry/IdealSheaf/Basic.lean`)
  and `AlgebraicGeometry.Scheme.fromSpecStalk` (`Mathlib/AlgebraicGeometry/Stalk.lean`).
- Supplier sections cited, rechecked by heading: SchemeAndStackFoundations §4.17 on main (`SNCData`,
  `IsTransverse`, `IsStrictNormalCrossings`), TropicalAndBerkovichArithmetic §§6.1, 6.4 on main,
  MultiplierIdealsOfPairsAndPointSeparation §9.10a on main; the remaining sections are as resolved by the
  accepting review, and `overlaps` lists no open pull request that changes this roadmap or drops an id it
  cites.
- `sources.toml`: HS locator gains "Definition 1.1.1" (cited in 3.3 for integral dependence over an
  ideal; HS line 496 of the extraction). `sources check`: 0 problems. No `needs-references.toml` was
  written.

## Untrusted text

No passage in the inputs asked for an action outside the job.
