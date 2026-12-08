# FIX-DESIGN-WeightedResolutionCharacteristicZero~3

Repair of the design `packages/WeightedResolutionCharacteristicZero/design/README.md` and `design/plan.json` after
the review REV-DESIGN-WeightedResolutionCharacteristicZero~2 (findings F01–F03, small corrections C01–C04, format
notes N01–N03). Files edited: `design/README.md`, `design/plan.json`. `sources.toml` needed no change (every locator
used below was already recorded). No Lean file exists at the design stage, so no `#check` pass was run.

The review's summary calls its findings R01–R03; they are its F01–F03 and are answered under those ids.

## F01 (P2) — applied

Verified. 2.3 defines the weak transform with exponent `ℓ` by `I·𝒪_{Y′_c} = E_c^{ℓc}·I′` on `Bl_{J̄^{1/c}}Y`. In 2.4
`H′_c = Bl_{J̄_H^{1/(cc′)}}H`, and restricting `K·𝒪 = E_c^m·K′` gives the power `m` of `E_c|_{H′_c}`, so the 2.3
exponent is `m/(cc′)`. Cusp (`c = 1`, `c′ = 2`, `x = v²`): `C(I, 2)|_H·𝒪_{H′} = (v⁶)`, exponent `3`; exponent `6` would
need `(x⁶)` to be `(x³)`-admissible.

Old: "the restriction `K′|_{H′_c}` is the weak transform of `K|_H` with exponent `m`". New: the restriction satisfies
`K|_H·𝒪_{H′_c} = (E_c|_{H′_c})^m·K′|_{H′_c}`, so that, when `m` is a positive multiple of `cc′`, `K′|_{H′_c}` is the
weak transform with exponent `m/(cc′)` in the sense of 2.3. I wrote "positive multiple" rather than the review's
unconditional `m/(cc′)`: for a general admissible centre of 2.4 the quotient need not be an integer
(`J = (x₁², x₂^{5/2})`: `w = (5, 4)`, `c′ = 4`, `a₁!w₁/c′ = 5/2`), and 2.3 takes `ℓ ≥ 1`.

Pattern: the one consumer is the route of 5.1, which now says that the induction hypothesis is the local form on
`H` with `cc′` in place of `c` and exponent `a₁!w₁c/(cc′) = b₂w₂/c′`, an integer because `b₂` is and `c′ | w₂`, with
`J_H^{(a₁−1)!} = J̄_H^{b₂w₂/c′}`. 6.3 uses the same item only for the strict transform (`c′ = 1`, no exponent); 5.2
and the global form of 5.1 use `E^{ℓc}` with `ℓ = a₁w₁`, as in 2.3. New 2.4 Check (the cusp), plan statement of 2.4
and plan test `cusp_hypersurface_exponent`.

## F02 (P2) — applied

Verified both clauses. SchemeAndStackFoundations §1.23 on main states `keel_mori` for algebraic stacks with finite
inertia and gives `π : X → M` with `M` an algebraic space; 6.5 defined the notion only for schemes. The gap contract
is for separated stacks, while the Conventions allow non-separated `Y`; the source states the result for a variety
(abramovich-temkin-wlodarczyk2024 line 146, Remark 1.2.4; lines 1008–1012, §8.2).

Repair, keeping non-separated `Y` rather than adding "separated" (no narrowing is needed):

- The definition now reads: an algebraic space `M` of finite type over `k` (SchemeAndStackFoundations §§1.3–1.8)
  is an abelian quotient singularity at `m ∈ |M|` when some scheme `M′` with a point over `m` has étale morphisms
  `M′ → M` and `M′ → V/G`, with `V` smooth affine and `G` finite abelian. Plan api entry updated.
- Third item: `𝒴_n` has finite inertia because `Y` has trivial inertia, so `I_{𝒴_n}` is the relative inertia of
  the proper `𝒴_n → Y`. That is a base change of the proper diagonal, and quasi-finite because `𝒴_n` is
  Deligne–Mumford. `keel_mori` then gives `M`, an algebraic space over `Y`.
- New route: `keel_mori` states that coarse spaces commute with flat base change, so over an affine open `Y°` the
  coarse space of `𝒴_n ×_Y Y°` is `M ×_Y Y°`. There the stack is proper over `Y°`, hence separated, and the
  unchanged separated contract `gap:ssf-dm-local-structure` gives `[V/G_x]`, so `V/G_x` is the scheme `M′`. The
  same holds for `X_n`.
- New Check: the plane with a doubled origin and `I = (y² − x³)`. Here `𝒴₁` is not separated, and its coarse space
  is two copies of the `(3, 2)` coarse space glued along `𝔸² ∖ {0}`.

Pattern: the Summary sentence, the *Needs* of 6.5 and the Layer 6 *Dependencies* (now SchemeAndStackFoundations
§§1.3–1.8, 1.20, 1.23; WeightedBlowUps §4.7). Also updated: the scope list, the SchemeAndStackFoundations contract
(algebraic spaces; `inertia`, `relativeInertia`, `IsSeparatedStack` of §1.20; flat base change in `keel_mori`), and
the plan's 6.5 statement, prerequisites and test `doubled_origin`.

## F03 (P2) — applied

Verified. With `U = ∅` or `U = 𝒴 ∖ X`, `X_U = ∅` satisfies both conditions for every `X` and `c`, so "for one étale
`U`" makes `V(x²)` generically reduced, against the 6.2 negative control. Old: "for one, equivalently every, étale
`U → 𝒴` from a scheme". New: "for one étale surjective `U → 𝒴` from a scheme (an étale atlas), equivalently for
every étale `U → 𝒴` from a scheme", for both definitions. A sentence names the `U = ∅` instance.

The "every" direction holds without surjectivity. Étale pullback keeps generic points over generic points, and a
local Artinian ring étale over a field is a field. Local codimensions are preserved by étale maps. This matches
StackPointsAndResidualGerbes §0.1 ("some surjective, equivalently every smooth"). Pattern: the other quantifications
over étale `U` (1.2 stacks; 4.2) already say "every". Plan hypothesis of 6.2 updated.

## Small corrections and format notes — applied

- **C01:** the route of the smooth-morphisms item of 6.4 now uses Kollár's Lemma 41 as printed (kollar2007 lines
  1296–1318). `A′` is a smooth hypersurface of an open subset of `𝔸^{m+d+1}`, smooth over `𝔸^m`. 6.2 is applied to
  `A′ → 𝔸^m`, then 6.3 and 6.2 (open immersions) pass to an affine embedding of a smaller neighbourhood.
- **C02:** `F_ner(X′) = F_ner(X) ×_X X′` is now stated for `X′` a pure-dimensional Deligne–Mumford stack of finite type
  over `k`. Abramovich–Temkin–Włodarczyk, Theorem 8.1.1 (abramovich-temkin-wlodarczyk2024 lines 985–988), has the
  same unrestricted wording. Check `Spec k ⊔ 𝔸¹ → Spec k` added;
  Summary "functorial for smooth morphisms between such stacks"; plan updated with test `non_pure_source`.
- **C03:** 6.1 now says `X′` is nowhere dense and is empty exactly when `f(𝒴′)` misses `|X|`, so the first case holds.
  6.2 sets `F(∅, 𝒴′)` to the empty sequence, with `(X_n, 𝒴_n) ×_𝒴 𝒴′ = (∅, 𝒴′)`. Plan statements updated.
- **C04:** the independence and smooth-morphism items of 6.4 are now for nonempty reduced pure-dimensional affine
  `X`, so every embedding is generically reduced and of constant codimension and 6.2 applies.
- **N01:** the route of 1.5 notes that `G(I, a)` is generated in degrees at most `a` (1.4), so finitely many `G_j`
  suffice.
- **N02:** the plan's `abelianQuotientSingularity` and the `needs` of `gap:ssf-dm-local-structure` now say that the
  coarse space is an algebraic space and that the coarse space `V/G_x` of a chart is étale over it. The README
  contract adds the same and says the gap is used over affine opens, where the stacks are separated.
- **N03:** Summary "when the ambient space is a scheme".

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.4 hypersurface identity | cusp, `c = 1`, `K = C(I,2)` | `m = 6`, `c′ = 2`, `K|_H·𝒪 = (v⁶)`, exponent `3`; `J̄_H^6 = (x⁶)` is not `(x³)`-admissible: `x³` has `3/6 < 1` | holds as reworded | F01 |
| 2.4, divisibility | `J = (x₁², x₂^{5/2})`, `K = C(I,2)`, `c = 1` | `w = (5, 4)`, `ℓ = 10`, `c′ = 4`, `m = 10`, `m/(cc′) = 5/2` | "positive multiple" needed | wording |
| 2.4, `K = 𝒪` | `m = 0` | exponent `0`, outside 2.3's `ℓ ≥ 1` | excluded by "positive" | wording |
| 5.1 exponent on `H` | cusp; `x⁵+x³y³+y⁸`; `x⁵+x³y³+y⁷` | `3·2/2 = 3`; `w = (3,2)`, `180·2/2 = 180 = 360/2`, `J_H^{24} = (y¹⁸⁰)`; `w = (7,5)`, `168·5/5 = 168 = 840/5`, `(y¹⁶⁸)` | integer, matches `ℓ` of `J_H^{(a₁−1)!}` | route clause |
| 6.2 definitions | `U = ∅`; `U = 𝔸² ∖ V(x)`; `U = 𝔸²` for `X = V(x²)` | `X_U = ∅`, `∅`, `V(x²)` (nonreduced at its generic point) | atlas detects; "every" detects | F03 |
| 6.2, codimension | plane ∪ cuspidal curve in `𝔸³`, `U = 𝔸³` | codimensions `1` and `2` | not constant, as the Check says | none |
| 6.1, empty `X′` | open immersion of `𝒴 ∖ X` | `X′ = ∅`, `f⁻¹J = 0` (support in `|X|`) | first case | C03 |
| 6.2, empty `X′` | same | every centre pulls back to `0`; `(X_n, 𝒴_n) ×_𝒴 𝒴′ = (∅, 𝒴′)` = output of the empty sequence | agrees | C03 |
| 6.4 independence | `X` = cusp in `𝔸²` and in `𝔸³` | codimensions `1` and `2`, each constant; same `X₁` (6.3, Checks) | holds | C04 |
| 6.4 smooth morphisms, Lemma 41 | `X ⊆ 𝔸^m`, relative dimension `d` | `A_Y = (ΣΦ_I z^I = 0) ⊂ 𝔸^m × 𝔸^{d+1}`, a hypersurface, not an affine space; `D(g) ≅ {gt = 1} ⊂ 𝔸^{N+1}` | route fixed | C01 |
| 6.4 functoriality | `X = Spec k`, `X′ = Spec k ⊔ 𝔸¹`; `X′ = 𝔸¹` | relative dimensions `0, 1`, not pure; `𝔸¹` pure of dimension `0 + 1` | restricted to pure `X′` | C02 |
| 6.5 definition | weights `(1,2)`; `(3,2)` over `ℚ`; cusp | `k[u²,uv,v²]`, `A₁`; `μ₃` non-constant, `V_{ℚ(ζ₃)}` smooth affine over `ℚ` with `ℤ/3`, `M ⊗ ℚ(ζ₃) → M` étale; cusp not normal | definition handles residue extensions; cusp excluded | F02 |
| 6.5 finite inertia | `Y` with doubled origin, `I = (y²−x³)` | `𝒴₁ → Y` proper, `I_{𝒴₁} = I_{𝒴₁/Y}`, stabilisers `μ₃`, `μ₂`, trivial | finite, not separated | F02 |
| 6.5 coarse space | same | over each plane: one `1/3(1,1)`, one `A₁`; glued along `𝔸²∖{0}`: two of each; curve `x = y = t` has two limits | algebraic space (here a scheme), non-separated, abelian quotient singularities | F02 Check |
| 1.5 all `j` | cusp, `a = 2` | weight `≥ 3` products: `G₃ = I·D(I) + D(I)³ = G₁·G₂` with `G₁ = (y, x²)`, `G₂ = I + D(I)²`, so `φ*G₃ = φ′*G₃` follows from `j ≤ 2` | holds | N01 |

## Checks run

- Dependency check (command of the brief), output:

      candidate: WeightedResolutionCharacteristicZero is not in the merge order yet; checked as if placed after WeightedBlowUps (the intake inserts it when its design is accepted)
      depcheck: 45 roadmaps, 157 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- Plan validation with the worker's validator: no errors. Its summary line is "7 layers, 27 targets, 86 tests, 3 gaps
  (3 for suppliers)", up from 83 tests: the three new tests are `cusp_hypersurface_exponent`, `non_pure_source` and
  `doubled_origin`.
- Full gate on a scratch copy (README, placeholder `Suggested.lean`, copied metadata): every check `0`, except
  `depcheck=1`, which reports NOT IN ORDER because a design is not in the merge order yet, and `git=1`, which fails
  because the scratch copy is not a git repository. Both failures come from the scratch setup.
- `roadmaps resolve`: no Lean names found nowhere. One lead, "WeightedBlowUps §6.5: no roadmap WeightedBlowUps on main
  or in an open pull request", is a false positive: WeightedBlowUps is an accepted design in the merge order, as the
  review also noted.

## For the maintainer

- No section, layer or target id changed, and no name other roadmaps cite was renamed. The three gap slugs are
  unchanged. Only the wording of `gap:ssf-dm-local-structure` was refined: it still asks SchemeAndStackFoundations
  §1.23 for the separated case only.
- The README now consumes SchemeAndStackFoundations §§1.3–1.8 and §1.20 (`inertia`, `relativeInertia`,
  `IsSeparatedStack`), cited as on main. SchemeAndStackFoundations also has an open revision; it is not a supplier.
- Ownership: the notion of an abelian quotient singularity of an algebraic space stays with this roadmap. A search
  of main and the open heads for "quotient singularit" found only specific quotients (Hilbert modular surfaces,
  McKaySkewGroup's Kleinian singularities, AlgebraicModuliForArithmeticGeometry §9.4). None of them states this
  étale-local notion.
