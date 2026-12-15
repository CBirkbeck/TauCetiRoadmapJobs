# FIX-PKG-WrappedFukayaCategoriesDictionary~3

This round repairs `REV-PKG-WrappedFukayaCategoriesDictionary~2`, the review of the package at head
5e2ae09. The review has one finding (F01, P2), three small corrections (C01–C03) and three format
notes (N01–N03). I settled each item on the mathematics, against the cited sources and against the
supplier roadmaps on main.

Files changed:
- `packages/WrappedFukayaCategoriesDictionary/README.md`
- `packages/WrappedFukayaCategoriesDictionary/Suggested.lean` (module docstring only)

`metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the two units under
`additions/` are unchanged. No new source was cited, so there is no `needs-references.toml`.

## REV-PKG-WrappedFukayaCategoriesDictionary~2/F01 (P2) — applied

§5.4, third bullet: "a null-homotopy … is a stable real form" → a null-homotopy is a lift to `BO`
over `BU`, and a stable real form gives one through `BO(n + k)`. The converse holds when `X` is
homotopy equivalent to a finite-dimensional CW complex, as `U(m)/O(m) → U/O` is `m`-connected. A
new negative Check takes `X = U/O`.

### Evidence

- **The finding holds.** Take `X = U/O`, `E` trivial of rank `n`, and the identity null-homotopy.
  This is the lift `U/O → BO`, the inclusion of the fibre. Suppose it came from a real form of
  `ℂ^m`. Then the stable tautological bundle would stably have rank `m`, so `w_(m+1) = 0`. Restrict
  along the torus `(U(1)/O(1))^(m+1) → U/O`, `(ℓ_j) ↦ ⊕ ℓ_j`. Each factor gives a Möbius bundle,
  so `w = ∏(1 + a_j)` and `w_(m+1) = a₁ ⋯ a_(m+1) ≠ 0` in `H^(m+1)(T^(m+1); 𝔽₂)`. So no finite `m`
  works.
  - This witness avoids the full ring `H*(U/O; 𝔽₂)`, which the review used but did not read in a
    source of the manifest. It needs only Stiefel–Whitney classes of line bundles on circles.
- **The converse, as now stated.** The map `O(m) → O` is `(m − 1)`-connected, because
  `O(m+1)/O(m) = S^m`. The map `U(m) → U` is `2m`-connected, because `U(m+1)/U(m) = S^(2m+1)`.
  - Comparing the long exact sequences of `O(m) → U(m) → U(m)/O(m)` and `O → U → U/O`, the five
    lemma gives isomorphisms on `π_i` for `i < m`.
  - It is surjective on `π_m`. For `y ∈ π_m(U/O)`, lift its boundary in `π_(m−1) O` to
    `π_(m−1) O(m)`, since that map is onto. The lift dies in `π_(m−1) U(m)`, because
    `π_(m−1) U(m) → π_(m−1) U` is injective, so it is the boundary of some `z ∈ π_m(U(m)/O(m))`.
    Then `y` minus the image of `z` comes from `π_m U`, and `π_m U(m) → π_m U` is onto.
  - So the fibrewise map `LGr(E ⊕ ℂ^k) → (U/O)(E)` is `m`-connected. Over a CW complex of
    dimension `d ≤ m`, every section lifts up to homotopy, since the obstructions lie in
    `H^i(X; π_(i−1)(fibre))` with `i ≤ d` and that fibre is `(m − 1)`-connected.
  - The bound is sharp. On `T^(m+1)` the torus map comes from rank `m + 1`, and not from rank `m`.
    This is recorded in the new Check.
- **Rank one and two.** `U(1)/O(1) → U/O` is an isomorphism on `π₁ = ℤ` (the first Check of §5.4),
  so over `S¹` rank 1 suffices. `U(2)/O(2) → U/O` is onto `π₂ = ℤ/2`. The fibre `SU(2)/SO(2) = S²`
  of `det²` carries the Hopf line bundle, with `w₂ ≠ 0`. So over `S²` rank 2 suffices.
- **The roadmap uses only the true direction.** I searched the README for "real form" and
  "null-homotop":
  - §5.3, first Prove bullet: a stable polarization makes `TX ⊕ ℂ^k` a complexification;
  - §10.2: a stable polarization determines a Maslov datum, by composing with `Bμ_C`;
  - §10.3: the canonical `BSp` null-homotopy.

  None of them uses the converse, so none changed. The smooth-manifold case covers every contact
  manifold of §10.2 that would use the converse.

## REV-PKG-WrappedFukayaCategoriesDictionary~2/C01 (small correction) — applied

§5.4 "(GPS24b §5.3; CKNS Definition 3.1)" → "(CalibratedGeometry §5.2, which states the quotient
and its comparison with the unoriented Lagrangian locus; GPS24b §5.3; CKNS Definition 3.1)". The
§5.4 *Needs* line, the Layer 5 Dependencies and a new `### From TauCetiRoadmap.CalibratedGeometry`
entry name it too. The Scope bullet and paragraph assign the finite-rank `U(n)/O(n)` to it.

I read CalibratedGeometry §5.2 on main (00a4abf). It states the unoriented quotient `U(n)/O(n)`
separately from `U(n)/SO(n)`, and gives its comparison with the unoriented Lagrangian locus.
CalibratedGeometry is on main and is earlier in the merge order (line 243 of `ORDER.txt`, against
458), so the edge points the right way.

## REV-PKG-WrappedFukayaCategoriesDictionary~2/C02 (small correction) — applied

The Scope bullet "connective `ko`, `ku` with complexification (§5.4)" now reads "connective `ko`
and `ku` (§5.4); the complexification `c : ko → ku` is built in §5.4 above".

GeneralizedCohomology §5.4 on main constructs `ku` and `ko` and compares their zeroth spaces. It
only uses `c` in the formulas `c(a) = 2u²` and `c(b) = u⁴`; it never constructs the map. The
supplier contract for GeneralizedCohomology already said nothing about complexification.

## REV-PKG-WrappedFukayaCategoriesDictionary~2/C03 (small correction) — applied

`Suggested.lean` module docstring: "README §9.1 states the agreement in degree `0`" → "README §9.1
states the agreement for a single sheaf placed in degree `0`". This matches §9.1, whose Prove
bullet gives `Hⁿ RΓ(W, RΓ_Z F) ≅ H_Zⁿ(W, F)` for all `n`.

## REV-PKG-WrappedFukayaCategoriesDictionary~2/N01 (format note) — applied

The co-oriented contact manifold of §10.2 is now `V`, following CKNS Definitions 4.23–4.24, in
place of `U`. This covers `V^σ`, `μsh_(V;σ)`, `μsh_(V,η)`, `V → BU → B(U/O) → B²Pic(C)`,
"contractible `V`", `V = S*M` and `H²(V; ℤ/2)`. Applying the same pattern, the stable normal
polarization of §5.3 now uses `V` as well, so `U` means only the stable unitary group.

The letter `U` for open sets in the §10.1 Check (`U ↦ Sh(U)`) stays, because it never meets the
group there. §10.3 also uses `V`, for complex contact manifolds, as CKNS does.

## REV-PKG-WrappedFukayaCategoriesDictionary~2/N02 (format note) — applied

All eight micro signs (U+00B5) in §10.2 are now Greek mu (U+03BC): `μ_C` twice, `Bμ_C` three
times, `μ_D` and `Bμ_ℤ`. No U+00B5 remains in the README, `Suggested.lean` or the units.

## REV-PKG-WrappedFukayaCategoriesDictionary~2/N03 (format note) — not actionable in this package: a board package carries each supplier addition as the unit alone

`additions.json` records only slug, supplier, layer, id and title. It has no field for lines in the
supplier's References or Downstream consumers. The two units already cite Lyubashenko and
Nadler–Shende by title, with locators this README gives. The two list lines belong to the port,
as the note itself says. Nothing changed.

## Checks run

- **Elaboration.** `lake env lean packages/WrappedFukayaCategoriesDictionary/Suggested.lean`, run
  from the content checkout, gives five warnings, all `declaration uses sorry` (lines 118, 130,
  147, 193, 206). There are no errors and no other messages.
- **Elaborated signatures.** I copied the file to scratch with one `#check @name` for each of the 9
  declarations and elaborated it once.
  - Every type is unchanged from the previous round and agrees with its README statement.
  - `IsWeinstein` carries no `FiniteDimensional` binder, as §2.1 says.
  - The three Weinstein theorems carry `[FiniteDimensional ℝ E]`, `[T2Space M]` and
    `[I.Boundaryless]`.
  - The two inertia theorems carry `[FiniteDimensional ℝ V]`.
  - The "looks dropped" lead in `signatures.md` for `IsWeinstein` is the known false positive.
  - The `about` lead is a word of a docstring.
- **Dependency check** (the command of the brief), output:

      depcheck: 33 roadmaps, 132 edges, 0 problem(s)

  It shows no UPWARD, CYCLE or `moved:` line. The new edge is CalibratedGeometry, which is on main.
- **Scratch package gate.** I ran `gate . WrappedFukayaCategoriesDictionary --base HEAD~1` on a
  scratch copy of README, Suggested.lean and metadata.toml. Result: every counter 0, `OK`.
- **Citation resolver.** The only lead is `EnhancedDerivedSheaves E2.10`, which this package adds.
  There are no Lean-name leads.
- **Line lengths.** No added line exceeds 100 characters.

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.4: a stable real form gives a null-homotopy | `B ⊗ ℂ ≅ E ⊕ ℂ^k` | lift `X → BO(n+k) → BO` of `X → BU(n) → BU`, homotopy from the isomorphism | true for every paracompact Hausdorff `X` | restated |
| §5.4 converse, `X` of finite dimension `d`, rank `m ≥ d` | `S¹`, `m = 1`; `S²`, `m = 2`; `T^(m+1)`, ranks `m` and `m+1` | `π₁`: `ℤ → ℤ` iso; `π₂(U(2)/O(2)) = ℤ → ℤ/2` onto (Hopf bundle `w₂ ≠ 0`); torus: `w_(m+1) = a₁⋯a_(m+1) ≠ 0` rules out rank `m`, rank `m+1` via the map | holds, bound sharp | new sentence |
| §5.4 converse over an infinite-dimensional base | `X = U/O`, `E` trivial, identity | restriction to `T^(m+1)` has `w_(m+1) ≠ 0` for every `m` | fails, as the new Check says | new Check |
| `U(m)/O(m) → U/O` is `m`-connected | `m = 1`; `m = 2` | `U(1)/O(1) = S¹`: iso on `π₁ = ℤ`, `π₂ = 0 → ℤ/2` not onto (so not `2`-connected); `m = 2`: onto `π₂` | exactly `m`-connected in these cases | none |
| new Check, Möbius witness | `θ ↦ e^(iθ)ℝ`, `θ ∈ [0, π]` | frame `e^(iθ)` returns as `−1`, orientation reversed, `w₁ = a ≠ 0` | true | none |
| new Check, degenerate `m = 0` | rank `0` real form; circle `U(1)/O(1)` | a rank-0 form is a constant map; `w₁ = a₁ ≠ 0` | identity of `U/O` is not null-homotopic, true | none |
| §5.4 `U(n)/O(n)` cited to CalibratedGeometry §5.2 | `n = 1` | `U(1)/O(1) = U(1)/{±1}`, circle; CalibratedGeometry's `n = 1` Check: `U(1)/SO(1)` circle, reversal adds `π` to the phase, quotient by it is `U(1)/O(1)` | consistent with the first Check of §5.4 | citation |
| Scope: complexification built here | GeneralizedCohomology §5.4 on main | only `c(a) = 2u²`, `c(b) = u⁴` | no construction there; §5.4 here builds `c` | bullet reworded |
| `Suggested.lean` docstring on §9.1 | `W = ℝ`, `Z = {0}`, `F = k_ℝ` | `H_Z⁰ = 0`, `H_Z¹ = k`, both sides in all degrees | "single sheaf in degree 0" is right; "agreement in degree 0" undersold it | reworded |
| §10.2 renaming `U → V` | every line of §§5.3, 10.2 | 19 occurrences of the manifold renamed (5 in §5.3, 14 in §10.2); `U` in `BU`, `U/O`, `U(n)` untouched | no formula mixes the two meanings | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | CalibratedGeometry §5.2 | yes (main 00a4abf) | yes | the unoriented `U(n)/O(n)` and its comparison with the unoriented Lagrangian locus of `ℂⁿ` |
| §5.4 | TopologicalKTheory T1.6a | yes | yes | unchanged; `BO`, `BU` as colimits of fixed-rank classifying spaces |
| §5.4 | GeneralizedCohomology §§2.4, 2.8, 4.0, 4.5, 5.4 | yes | yes; §5.4 for `ko`, `ku` only | complexification is built here (C02) |
| §5.4 | AlgebraicTopology §8.8c | yes | yes | unchanged |
| §5.4 | CharacteristicClasses §3.2 | yes | yes | Stiefel–Whitney classes, for the new Check; already a Layer 5 dependency |
| §10.2 | ContactGeometry Layers 4–5 | yes | yes | text changed only by the letter |
| §10.2 | GeneralizedCohomology §§2.8, 2.11 | yes | yes | unchanged |

## Ownership

I searched the READMEs on main and at the open heads (`roadmaps grep`) for `U/O`, "stable Lagrangian
Grassmannian" and "real form". The stable `U/O` occurs only in HomotopySpheres, which is on the
never-cite list and only lists it among the Bott spaces. The finite-rank `U(n)/O(n)` is owned by
CalibratedGeometry §5.2 (C01). So this roadmap stays the owner of the stable objects and the Maslov
map. The overlap report lists no open pull request that changes this roadmap or drops an id it cites.

## Maintainer notes

- **Review questions** (not findings; no edit).
  - *Functoriality of the Γ-space machine.* GeneralizedCohomology §2.8 builds the K-theory
    multifunctor (Elmendorf–Mandell, Theorem 1.1). A multifunctor is functorial in strict maps of
    its (bi)permutative inputs, and §2.8 also asks for natural comparisons. So `c` is read off
    §2.8 as it stands.
  - *Smallness of `Pic(C)`.* No universe change is needed. `C` is presentable, so its unit is
    `κ`-compact for some regular `κ`. Then every invertible `L` is `κ`-compact too, since
    `Map(L, −) ≃ Map(1, L⁻¹ ⊗ −)` and `L⁻¹ ⊗ −` preserves colimits. The `κ`-compact objects of a
    presentable category are essentially small, so `Pic(C)` is an essentially small space. §10.2
    could say so in one clause; I left it unchanged as out of scope for this round.
- No name that another roadmap cites changed. The new §5.4 sentence and Check are this roadmap's own
  text.
- CalibratedGeometry becomes a supplier (new edge). It is on main, so it does not affect the merge
  order.
