# FIX-RT-LocalUniformization~1

Two findings (one per review) and the reviews' small corrections and notes, settled against the
sources, the pinned Tau Ceti and Mathlib, the roadmaps on main and the 38 open roadmap heads listed for
this job. The two findings do not overlap.

## RT-LocalUniformization~1a/F01 (P1) — applied

What changed: §3.2 gains a "Prove" paragraph (integral `X`, nonzero quasi-coherent `I`). The blow-up is
integral (Tag 02ND) and, for `I` of finite type, a modification. On Noetherian `X`, two successive
blow-ups compose to one along a nonzero finite-type ideal with zero locus `V(I) ∪ b(V(I′))` (Tag 080B).
Route, *Needs*, two Checks; §§3.3, 6.2, 7.3 cite §3.2.

Verification. The finding is right. At the pinned Tau Ceti, `AlgebraicGeometry/Blowup/` has properness
(`isProper_blowupToBase`), the isomorphism away from the centre for any ideal sheaf
(`isIso_blowupToBase_restrict_of_disjoint_support`, `Restriction.lean:74`; this is global, not only
affine as the review says), the universal property and the extension from an open (`Extension.lean:53`).
It has no integrality statement, no `IsModification` instance for a blow-up and no composite of
blow-ups; `Morphisms/Modification/` never mentions blow-ups. The three facts were cited only inside
routes (§3.2 (c) ⇒ (d); §3.3's opening paragraph and the route of the Remark 2.1.11 (ii) item; §6.2
twice; §7.3 twice).

Ownership. No other roadmap states these facts. On main, SchemeAndStackFoundations §4.11 takes "a
blow-up that is a modification" as given in `strictTransform_eq_blowup`, and its §4.12 cites Tag 080B
only inside the route of `modification_domination`. StableReduction §4.1 has blow-ups as projective
morphisms only. NashBlowups §2.2 is about Nash blow-ups, and ResolutionOfSingularitiesCharacteristicZero
states none of the three. Among the 38 open heads, only SchemeAndStackFoundations (revision) mentions
Tag 080B, in the same route. No board package in this checkout cites either tag. LocalUniformization is
their first user, so it owns them. The scope section says so.

Placement. The paragraph goes in §3.2, not §3.3 as the review proposes. Its first user is (c) ⇒ (d) of
§3.2, and §3.3 already needs §3.2. Putting it in §3.3 would make the two sections cite each other. The
mathematics is the review's.

Pattern repaired at every use:
- §3.2 route, (b) ⇒ (c) (see a/C02) and (c) ⇒ (d) ("above");
- §3.3, opening paragraph and the route of its second item (§3.2 added beside Tags 02ND and 080B);
- §6.2 route: Tag 02ND, Tag 080B and Tag 080B (1), each with §3.2; *Needs* is now §§3.2–3.3;
- §7.3 route: modification, and composites of blow-ups; *Needs* is now §§0.1, 0.3, 3.2–3.3, 7.2;
- Layer 3 *Dependencies*, the Tau Ceti supplier contracts and "Already in the library": the five
  declarations the route uses;
- "Owned here", and the guide to the layers ("proves the facts on blow-ups they rest on").

The `stacks` entry of `sources.toml` already lists §3.2 in `cited_for`, so it is unchanged.

## RT-LocalUniformization~1b/F01 (P2) — applied

What changed: In §6.4 the words "separated if of dimension three" are deleted. The route first passes
to an affine open neighbourhood `U` of the centre point, through which the centre factors; `U` is
separated and `O_{U,x} = O_{X,x}`. The second Check is now a non-separated example. In
`Suggested.lean`, `hsep` and the docstring clause are dropped.

Verification. AdicCoefficientsAndComparisonsPartII §PA.0.12 on main asks for a separated
Noetherian quasi-excellent `S` of dimension at most three, and gives a projective modification when the
alteration is affine. Let `c : Spec V → X` be a centre with centre point `x`, and `U ∋ x` an affine
open.
- `c⁻¹(U)` is an open of the local scheme `Spec V` that contains the closed point, so it is all of
  `Spec V`, and `c` factors through `U`.
- `U` is integral, Noetherian and quasi-excellent (`IsQuasiExcellentScheme` is a condition on affine
  opens). It is separated, `dim U ≤ dim X ≤ 3`, and `O_{U,x} = O_{X,x}`.
- §PA.0.12 for `U` gives (d) of §3.2 on `U`, hence (a) for `O_{U,x}`.
- (a) involves only the stalk and `V`, so it holds on `X`. §3.2, which has no separatedness hypothesis,
  then gives (c) and (d) on `X`.

The Lean statement without `hsep` is therefore true.

The new Check is the threefold cone `xy = zw` with its vertex doubled. It is integral, Noetherian,
excellent and three-dimensional but not separated, and its centre point is singular. In the chart
`y = x·y′, z = x·z′, w = x·w′` the strict transform is `y′ = z′w′ ≅ A³`, so the vertex blow-up of
either copy is regular. I chose it over the review's doubled plane over `ℤ`: that plane is regular, so
(a) holds there with no blow-up and the example tests nothing.

Pattern: §6.3 keeps "separated", which is part of JM12's standing setting, and its notion
(proper birational `Y` over `X`) is global; no other statement assumes separatedness for a local
conclusion. The supplier contract for §§PA.0.10–PA.0.12 describes the supplier's own statement and is
unchanged.

## RT-LocalUniformization~1a/N01 (note) — not actionable in this package: adding a headline is a scope decision

The note is true: C22 Theorem 1.1 (§5.3) is statable with the carriers the file already uses. But the
README's headline theorems (Summary 1–4) name Knaf–Kuhlmann for the transcendence-defect-free case,
not C22, and the review itself says nothing is missing by the README's own account. Adding a Lean
declaration and a fifth headline would widen the roadmap's scope, which this round may not do.
Whether to add it is the author's decision.

## Small corrections and format notes (applied)

- **a/C01**: the docstring of `isUniformizable_of_charZero` now cites "Remark 2.1.11 (iii)–(iv)".
  T24 Remark 2.1.11 (iii) (T24 lines 213–218) is Zariski's theorem for varieties; (iv) (T24 lines
  219–225) covers quasi-excellent schemes of characteristic zero, together with the dimension ≤ 3
  case of CP19. "Outside this roadmap" cites (iv) for that last case and is right as it stands.
- **a/C02**: the route of §3.2, its *Needs* line, Layer 3 *Dependencies* and the Tau Ceti contracts
  now name `AlgebraicGeometry.Scheme.IdealSheafData.exists_blowup_extension` beside Tag 080M. Its
  hypotheses hold in the route: `X` is Noetherian, the centre `V(c, b₁, …, b_r) ⊆ V(c)` misses
  `D(c)`, and the cartesian square keeps the local ring.
- **a/C03**: the opening sentence of §5.6 and its first Check now say "arXiv v1". Checked at KK09
  lines 231–233 with the definition at lines 66–73.
- **b/C01**: the second Check of §5.2 now names the valuation of `ℚ(x)` with
  `v(Σ aᵢxⁱ) = min(v_p(aᵢ) + i/2)`. Its residue at `x²/p` is transcendental, so `rr = 0` and the
  transcendence degree is `1 = trdeg(F/ℚ)`: no transcendence defect, and `Γ_V/Γ_ℚ = ½ℤ/ℤ ≅ ℤ/2`.
- **b/C02**: §7.2 now says the centre's ideal is nonzero when `X` is integral, so `f` is a blow-up in
  the sense of §3.3. I used a different witness from the review's: `c` lifts the nonzero `bˡ`, so
  `a ∉ (t₁, …, t_n)` and in particular `a ≠ 0`. This also covers `n = 0`, which the review's `t₁ ≠ 0`
  does not.
- **b/N01**: §7.2's route now names `Z = V(t₁, …, t_n, a)`, and `Z = V(t₁, …, t_n, a²)` in the second
  clause.

## The adversarial pass (statements added or changed)

| Statement | Instances tried | Values on each side | Result, change |
|---|---|---|---|
| §3.2 (i), the blow-up of integral `X` along nonzero `I` is integral | `A²`, `I = (x, y)`; `I = O_X`; `I = 0`; DVR, `I = (π)` | `Bl_0 A²`, charts `k[x, y/x]`, `k[x/y, y]` ⊆ `k(x, y)`, integral; `X` itself; empty, so not integral (excluded by `I ≠ 0`); Cartier, `Bl = X` | true |
| §3.2 (ii), for `I` of finite type, a modification | `Bl_0 A²`; `X = Spec k[x,y]/(xy)`, `I = (x)` | isomorphism over `A² ∖ 0`, dense, preimage dense; blow-up `Spec k[x]` onto `V(y)`, points of `V(x) ∖ 0` have empty preimage, so no dense open works | true; the second instance becomes a Check |
| §3.2 (iii), composite of two blow-ups | origin, then `p = {x = y/x = 0}`; origin, then the strict transform `L̃` of `L = V(y)` (Cartier on `X′`); `I′ = O_{X′}` | `(x,y)(x²,y) = (x³, xy, y²)`, `V = {0} = {0} ∪ b(p)`, the chart computation gives `Bl_p`; `J = (y)`, `I·J = y·(x, y)`, blow-up `= Bl_0`, `V(I·J) = L = {0} ∪ b(L̃)`, nonzero; centre `V(I)` | true; the zero locus may contain a divisor, as "as a set" allows. First instance becomes a Check |
| §3.2, nonzero centre of the composite | generic point `η` | `η ∉ V(I)`; `b⁻¹(η) = η′ ∉ V(I′)` since `I′ ≠ 0` on integral `X′` | true |
| §6.4 without separatedness (README and Lean) | doubled-vertex cone `xy = zw`; doubled plane over `ℤ`; cone `z² = xy`; `X = Spec K` | vertex blow-up chart `y′ = z′w′ ≅ A³`, regular; stalk regular, `s = ∅`; vertex blow-up regular; trivial `V`, stalk `K` regular | true; `hsep` dropped |
| §6.4, centre factors through `U` | `Spec V`, `V` of height 2 | opens of `Spec V` containing the closed point: only `Spec V` (the closed point lies in the closure of every point) | true |
| §5.2 second Check | `v(x) = 1/2`, transcendental residue; same with algebraic residue | `Γ_V = ½ℤ`, `0 + 1 = 1 = trdeg`, quotient `ℤ/2`; `0 + 0 < 1`, has defect, excluded otherwise | true; Check names the first |
| §7.2, ideal of `Z` nonzero | A² Check (`a = 1`, `t = y`); cone Check (`a = y`, `t = z`); `n = 0` | `1 ∉ (y)`, unit ideal; `y ∉ (z)` in `k[x,y]/(xy)` localized; `Y = X`, `c` lifts `bˡ ≠ 0`, `a ≠ 0` | true |
| §3.2 (b) ⇒ (c) with `exists_blowup_extension` | `Spec A ⊆ X`, `I = (c, b₁, …, b_r)`, `U = D(c)` | `j⁻¹D(c) ∩ V(I) = ∅`; `J ≠ ⊥` since `D(c) ≠ ∅` misses `V(J)`; `J(U)` f.g. on Noetherian `X` | true |
| `isUniformizable_of_charZero` docstring | T24 lines 213–225 | (iii): varieties; (iv): qe schemes of char 0 | locator corrected |

## Checks run

- Elaboration, `lake env lean` on `packages/LocalUniformization/Suggested.lean` from the content
  checkout: exit 0. Ten warnings "declaration uses `sorry`" (lines 68, 80, 99, 161, 196, 217, 241,
  250, 264, 284), no errors. All five `TauCeti.*` object files were present at the pin.
- Signatures: a scratch copy of the file, with `#check @name` for all 17 declarations, elaborated with
  exit 0. I compared every elaborated type with its README statement. The only change is
  `hasLocalUniformization_of_dim_le_three`, now `[IsIntegral X] [IsNoetherian X]`,
  `IsQuasiExcellentScheme X → topologicalKrullDim X ≤ 3 → ∀ V c, IsCentre V c →
  HasLocalUniformization (stalk at c (closedPoint V)) V`, exactly README §6.4. No other binder or
  instance changed or was lost.
- Dependency check:

      depcheck: 45 roadmaps, 197 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- Full gate on a scratch copy of the three package files: every check 0 (latex, tex,
  readme-ids-missing, statement-hygiene, imports, layer-ids, target-ids, depcheck, metadata, …). The one
  failure, `git=1` ("not a git repository"), comes from running on a scratch copy.

## For the maintainer

- Changed Lean signature: `hasLocalUniformization_of_dim_le_three` loses `hsep`. No roadmap on main,
  no open roadmap head and no package in this checkout cites the name, or §§3.2 or 6.4 of this roadmap.
- §3.2 now owns three general facts on blow-ups: integrality, the modification property and composites.
  NashBlowups, the toroidal and weighted-blow-up packages, and any later revision of
  SchemeAndStackFoundations §4.11 can cite LocalUniformization §3.2 for them. If SchemeAndStackFoundations
  ever states them, ownership should move there and this roadmap should cite it.
- No source was added and none requested; `sources.toml`, `metadata.toml` and `design/plan.json` are
  unchanged. The declared gap `principalization-by-blowups` is untouched.
- Ownership against open work was checked against the 38 open roadmap heads listed for this job.
- Neither review contains instructions addressed to the worker; nothing suspicious to quote.
