# PKG-StefanichRings: package of the accepted design

Files written: `packages/StefanichRings/README.md`, `packages/StefanichRings/Suggested.lean`,
`packages/StefanichRings/metadata.toml` (`topic = "math.CT"`, the family's topic, as PresentableNCategories),
`packages/StefanichRings/additions.json`, `packages/StefanichRings/additions/opposite-monoidal-structures-and-oplax-adjoints.md`,
and the HA entry of `packages/StefanichRings/sources.toml`. `design/plan.json` is unchanged. Starting point: content
main d39b7878, pins Mathlib 9a422c5b and Tau Ceti f98bd9c3 (equal to the design's baseline); PresentableNCategories
read at the head of its open pull request (its headings equal the board package's).

## Headline theorems

All four are the Summary's, made by the sections named, all for uncountable κ. None is statable at the pins.

| headline | sections | Lean | what the pins lack |
| --- | --- | --- | --- |
| Lowering the level of affineness: (n+1)-affine, n-prim and a section of an (n+1)-affine map ⇒ n-affine; so the diagonal of an (n+1)-affine map with n-prim diagonal is n-affine | §§3.5, 5.2 | not statable | Stefanich rings: κ-compact objects, presentable quasicategories and `Pr^L_κ`, `CAlg`/`Mod_A` in a quasicategory, the tower `nPr` and `StRing`, the bicategories `h₂^κ M` in which n-prim is defined |
| Limits of n-suave algebras, coalgebra of a limit = colimit of coalgebras | §4.5 | not statable | the above, and commutative coalgebras (opposite symmetric monoidal structure, EnhancedDerivedSheaves §E5:abstract.6) |
| Gestalten of anima: κ-small anima 0-étale and 1-proper, κ-small sets 1-affine, `B^{n+1}(G)` over `D(R)` 0-proper and not n-affine | §§5.3–5.5 | not statable | the above, and `D(R)` as a commutative algebra of `Pr^L_κ` |
| The two-level classes of AnalyticStacks agree with the classes here (0-suave there = 0-suave and 1-étale here) | §6.2 | not statable | the above, and `Pr_V`, `1Aff_V` of AnalyticStacks §7.3 |

`Suggested.lean` therefore has the `module` header, `import Mathlib.SetTheory.Cardinal.Regular`, the module docstring
naming the four headlines with what each lacks, and the empty namespace `TauCetiRoadmap.StefanichRings`. The pins were
searched for carriers (Tau Ceti `AlgebraicTopology/Quasicategory/*`: `SymmetricMonoidal.lean`, `CatInfty.lean`,
`Spaces/`, `InfinityOperad/`, `CardinalFilteredColimit.lean`; no presentable quasicategory, κ-compact object,
`CAlg` or `Mod` of a quasicategory, opposite monoidal structure or coalgebra). A statement on the pinned carriers alone
would be a stand-in.

## Elaboration

`lake env lean packages/StefanichRings/Suggested.lean` from the content checkout: exit 0, no message of any kind,
**0 `sorry` warnings** (there is no declaration), 1.1 s. No `TauCeti.*` import, so no build was needed. The `#check @`
comparison has nothing to compare: the file declares nothing, and the README attributes no backticked name to itself
(the gate's `readme-ids-missing=0`).

## Supplier additions and the plan's gaps

Every `gaps` entry of the accepted plan has a record in `additions.json`:

| slug | record | where |
| --- | --- | --- |
| `local-systems-in-presentable-2-categories` | supplier StefanichRings, §1.4 | PresentableNCategories is an open pull request, so the section stays here; its first sentence says it belongs with PresentableNCategories Layers 1 and 7 |
| `adjoints-and-colimits-in-presentable-2-categories` | supplier StefanichRings, §1.7 | same reason; belongs with PresentableNCategories Layer 7 |
| `duals-and-adjoints-in-presentable-n-categories` | supplier StefanichRings, §4.1 | same reason; belongs with PresentableNCategories Layers 6 and 7 |
| `opposite-monoidal-structures-and-oplax-adjoints` | supplier EnhancedDerivedSheaves, `### E5:abstract.6` (unit under `additions/`) | EnhancedDerivedSheaves is on main (review note C06); the design's §4.8 becomes this unit, and the README cites `EnhancedDerivedSheaves §E5:abstract.6` in the Conventions, §§4.2, 4.3, 4.5, Scope and the contracts |

The unit follows EnhancedDerivedSheaves' layer form (bold-labelled targets with italic names, "Provide", **Checks.**,
*Needs:*): *oppositeSymmetricMonoidal* / *commutativeCoalgebras* (HA Remarks 2.4.2.7, 5.2.2.19), *oplaxLeftAdjoint*
(HA Corollary 7.3.2.7), *internalDualLax* (HA Remarks 5.2.2.25, 5.2.5.8, 5.2.5.10). Every locator it uses is also given
in this README (supplier contract "From TauCetiRoadmap.EnhancedDerivedSheaves"), and HA is in that roadmap's
References. Its *Needs:* cite only that roadmap's own sections (E5:abstract.1–.3, E0.5, E0.7) and Mathlib
`SSet.opFunctor` (`Mathlib/AlgebraicTopology/SimplicialSet/Op.lean:43`), so no list line of the supplier is needed;
the relative adjunctions are those E5:abstract.3 records as supplied. It carries no record line and no gap. It
avoids defining "oplax symmetric monoidal functor": it says `Lᵒᵖ` is lax between the opposite structures, so it does
not compete with the dual-fibration description HabiroCohomologyFoundations asks of the same roadmap
(`gap:oplax-dual-fibration`), which it neither settles nor contradicts. EnhancedDerivedSheaves' `Suggested.lean`
states nothing for Layer E5:abstract (its docstring lists it as not statable), so the unit has no `.lean` file.

The worker's check (`additions.package_problems` with the plan, run with the worker's Python): **0 problem(s)**;
the id E5:abstract.6 is the next free one on main (the layer's last unit is `### E5:abstract.5 Monadicity`, and main's
README mentions no `E5:abstract.6`).

**Two adders of one id.** The open pull request of EnhancedDerivedSheaves (a revision by another author) adds a
different `### E5:abstract.6 Bar and cobar resolutions of an adjunction`, which the open LocalizationOfDGCategories
cites. The second to merge renumbers its addition and its citations. (`roadmaps resolve` reports `E5:abstract.6`
as found only because of that head; the content there is not this unit's.)

## Review notes applied (REV-DESIGN-StefanichRings~2)

- **C01** — §1.2's second Check now begins "For κ uncountable" (at ℵ₀ the limit is `Ind(Perf(k[[t]])) = D(k[[t]])`).
- **C02** — §0.3, every-κ part: the projections of the limit have left adjoints `CAlg(A_n) → StRing_{A/}`, compatible
  with the transitions (PresentableNCategories §1.4), the functors §2.1 uses at every κ.
- **C03** — §4.5 *Needs:* "§1.7 (b)–(c)", with what each half gives.
- **C04** — the unit's (a) names the straightening (E0.7) and says the involution of `Cat∞` is constructed there
  (`SSet.opFunctor` on objects, `|K| ≅ |Kᵒᵖ|` on mapping anima); (c) cites HA Remark 5.2.2.25 (p. 830, E_k-monoidal
  pairings with k = ∞, `E_∞ = Comm` by HA Notation 5.1.1.6; HA line 31463, line 28962).
- **C05** — Conventions, new paragraph "Derived ∞-categories of rings": `D(R)` is *enhancedDerived* (EDS §E1.3) with
  *derivedTensor_symmetricMonoidal* (§E5:abstract.4), a commutative algebra of `1Pr` for every κ by PresentableNCategories
  §3.1 (Checks) and Layer 0 (Examples). §5.5 cites them and states as proved here the two facts its route uses
  (invariants of a finite group of invertible order are exact and linear, via the norm; `Fun(B^j G, D(R)) ≃ D(R)` for
  j ≥ 2, via modules over chains on the loop anima). Layer 5 Dependencies list them.
- **C06** — §4.8 moved to EnhancedDerivedSheaves §E5:abstract.6 (above).
- **N01** — Conventions, new paragraph "Two kinds of Hom": `Hom_M(X, Y)` (an object of `(n−1)Pr`) and the internal
  Hom `[X, Y]_M` (an object of M), with a witness (`[k, k[1]] = k[1]` versus the anima `K(k, 1)`); §§4.1–4.3 use
  `[−, 1]`; §3.6 writes the mapping-spectrum functor `map_C(1, −)`; §4.3's Check writes `[⊕_ℕ ℚ[x], ℚ[x]]`.
- **N02** — §1.5: "for κ uncountable, n ≥ 1 and `R ∈ CAlg(A_n)`".
- **N03** — §4.3: the coalgebra form of the equivalences of (i) is now a "Prove moreover" item.
- **N04** — §4.2 Check: `(B/A)^!_0 = k ⊕ k`, dual to the algebra `k × k`.
- **Questions for the author** — §1.4 now has a proof route (κ-small colimits in `1Pr` are limits along right
  adjoints, which over an anima are the inverse equivalences, and κ-small limits are computed in `Cat∞`; general N by
  the `Fun(M, 1Pr)`-linear functor `c ↦ c ⊗ x` and PresentableNCategories §7.2) and a negative Check at ℵ₀ (below).
  The ℵ₀ colimit description of `StRing_{A/}` (first question) stays unasserted.

## Other corrections and changes

- **Layer 3 Examples, a false claim corrected.** "κ-presented 0-affine maps such as `Gest(D(S)) → Gest(D(R))`, for S a
  countably presented R-algebra, are 0-proper" fails: for `R = k[a, b_s : s ∈ S]/(a b_s)` with S uncountable,
  `R/(a)` is a finitely presented R-algebra, but `Ann(a) = (b_s)_s` makes `Tor_2^R(R/(a), k) = k^{(S)}`
  uncountable-dimensional, so `R/(a)` is not ℵ₁-compact in `D(R)` and restriction is not ℵ₁-good. Now: "S whose
  underlying object is κ-compact in `D(R)` (for instance any countably generated algebra over a Noetherian R)".
- **Layer 0 Examples** — the relative algebras of `Gest(D(S)) → Gest(D(R))` are now listed with their levels.
- **§5.5 route** — (b) written as the induction it is (diagonal 0-prim by (a), §5.2, base change along a point by
  §5.3 (b)); (c) completed (a summand would be `max(n, 1)`-affine; the initial-ring case by left cancellation through
  the 1-affine `Gest(D(R)) → 𝟙`).
- **Summary** — the third headline is stated for every nonzero finite abelian G and nonzero R with `|G|` invertible, as
  §5.5 proves (not only ℤ/2 over ℚ); section signs and "§7.3" left the overview; the guide says "below".
- **Downstream consumers** — removed: it named no consumer and described a future roadmap.
- **Scope** — the paragraph on sections at another roadmap's generality now says EnhancedDerivedSheaves §E5:abstract.6
  states the former §4.8; new "compared, not consumed" bullet for ChromaticHomotopyTheory §4.2 (Hopkins–Lurie norms
  along π-finite maps in an ∞-category), which is not §1.4's statement.
- **Contracts** — Tau Ceti `SSet.SymmetricMonoidal`/`SymmetricMonoidalFunctor` dropped (only the former §4.8 used
  them); PresentableNCategories gains Layer 0 (Examples), §3.1, the role of §1.3 in §1.4; EnhancedDerivedSheaves gains
  §§E1.3, E5:abstract.4, E5:abstract.6 (with the HA locators), loses §E5:abstract.1; GeneralizedCohomology §2.11 is
  now used by §§0.2, 4.6.

Nothing was moved down from a later roadmap. Nothing of the design was dropped except the section moved to its
supplier; every target, Check and worked example stays.

## Duplication sweep

By object, on main, at the 342 open heads (`roadmaps grep`, including the 39 sibling checkouts listed for this job)
and at the pins:

- Opposite symmetric monoidal structure, commutative coalgebras, oplax left adjoints, lax internal dual: no roadmap
  states them ("opposite symmetric monoidal": no match anywhere; "oplax symmetric monoidal": only
  HabiroCohomologyFoundations' use and gap; "commutative coalgebra": AnalyticStacks §7.1 uses cocommutative coalgebras
  without constructing the structure). Tau Ceti `AlgebraicTopology/Quasicategory/` has no coalgebra, oplax or opposite
  monoidal structure. Mathlib has `SSet.opFunctor` on simplicial sets only.
- Gest Lemmas 6.11, 6.15, 7.6, Proposition 7.5, Proposition 8.1 (1): no other roadmap states them (the `Lemma 7.6`
  and `Proposition 7.5` hits are other sources' numbering). Gest Lemma 6.22: RationalAnalyticPrismatization §0.4
  states its consequence for Stefanich rings; §4.6 states it for general linear adjoints (coincidence table).
- Local systems in presentable 2-categories (§1.4): ChromaticHomotopyTheory §4.2 is a different statement (recorded
  in Scope).
- The rest as the accepted review found it: RationalAnalyticPrismatization Layer 0 (cited by parts), PresentableNCategories
  §§5.3, 6.2, 8.2 (cited), AnalyticStacks §7.3 (cited).

Removals: the design's §4.8 (now EnhancedDerivedSheaves §E5:abstract.6); the Downstream consumers section. No other
target was deleted.

Ownership against open pull requests: checked for all open heads through `roadmaps grep` and by reading
PresentableNCategories at its head; no declaration of `Suggested.lean` exists, so no name can collide.

## Adversarial pass (statements written or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, two kinds of Hom | n = 1, M = `D(k)`, X = k, Y = `k[1]`; X = Y = k | `[k, k[1]] = k[1]`; `Map(k, k[1])` has `π_0 = Ext¹ = 0`, `π_1 = Hom(k, k) = k`; `[k, k] = k` vs discrete k; `Hom_M = G([X, Y]_M)` from `Map(V, Hom_M) = Map(V ⊗ X, Y) = Map(η V, [X, Y])` | true | new |
| Conventions, `D(R) ∈ CAlg(1Pr)` every κ | R = ℤ, κ = ℵ₀, ℵ₁; R = 0 | unit R compact, perfect ⊗ perfect perfect; `CAlg(Pr^L_{ℵ₀}) ⊆ CAlg(Pr^L_κ)`; R = 0 gives the zero ∞-category, the terminal ring | true | new |
| §0.3 left adjoints, every κ | κ = ℵ₀, A = Gest(V); A initial | transitions `R ↦ Mod_R(−)` with right adjoint `End(1)`; limit of presentables along accessible right adjoints has left-adjoint projections; at A = Gest(V) the left adjoint sends S to `Gest(Mod_S(V))` | true | C02 |
| §1.2 Check 2 | κ = ℵ₁; κ = ℵ₀ | ℵ₁: `lim_j D(k[t]/t^j)` kills `k((t))`; ℵ₀: `Ind(lim Perf(k[t]/t^j)) = D(k[[t]])` | needs κ uncountable | C01 |
| §1.4 route | N = `1Pr`, F = S¹; L = two points, M = ∗; L = ∅ | colim over S¹ = limit of right adjoints = `C^{hℤ}` = lim in `Cat∞` = lim in `1Pr`; fold ⊣ diagonal; L = ∅: `φ_! = ∅`, `φ_* = ∗`, equal only if N pointed | true for κ uncountable | proof route added |
| §1.4 ℵ₀ Check | κ = ℵ₀, L = `B(ℤ/2)`, M = ∗ | compact objects of the limit `Fun(Bℤ/2, Ani^ω)` contain ∗; `(S^n)^{hℤ/2} = ∅` (Borsuk–Ulam), `(S^∞)^{hℤ/2} = ∗`, so `Map(∗, colim S^n) = ∗ ≠ ∅ = colim Map(∗, S^n)` | the limit is not `Fun(Bℤ/2, Ani)` | Check added |
| §1.5, n ≥ 1 | n = 0 | `A_0` a commutative monoid in anima: `CAlg(A_0)` undefined | clause needs n ≥ 1 | N02 |
| §4.2 dual of `(B/A)^!_m` | identity; `D(k × k)` over `D(k)`, m = 0 | `Map(V, [f_♯1, 1]) = Map(f_♯ f^*V, 1) = Map(f^*V, 1_B) = Map(V, f_*1)`; `[k ⊕ k, k] = k × k`; identity: `[1, 1] = 1` | true | notation, N04 |
| §4.3 coalgebra equivalences | g = id; `ℕ_X` over `D(ℚ)`, g to `ℚ[x]`, m = 0 | g = id: identity; `g^*_0(⊕_ℕ ℚ) = ⊕_ℕ ℚ[x] = (ℕ/ℚ[x])^!_0`, compatible with `e_i ↦ e_i ⊗ e_i` since `g^*_0` symmetric monoidal | true | N03 |
| §4.5 Needs | `A × A`; empty limit | `(A×A/A)^!_m = 1 ⊔ 1` needs the counit out of the colimit (§1.7 (c)) and the unit's left adjoint into the limit (§1.7 (b)) | both halves used | C03 |
| E5:abstract.6, *oppositeSymmetricMonoidal* | `(Spaces, ×)`; C with trivial structure | opposite cocartesian, `CAlg(Spacesᵒᵖ) ≃ Spacesᵒᵖ`: every anima a coalgebra by its diagonal; wrong model `CAlg(Spaces)` = commutative monoids ≠ Spaces | true | moved, Check added |
| E5:abstract.6, *oplaxLeftAdjoint* | F = id; diagonal `D(k) → D(k)²`, L = ⊕ | id: identities; `L(1) = k ⊕ k`, counit `L F(k) = k ⊕ k → k` the fold, comultiplication from unit `(k, k) → (k⊕k, k⊕k)` and fold: `e_i ↦ e_i ⊗ e_i` | true | moved |
| E5:abstract.6, *internalDualLax* | `k ⊕ k`; X = Y = `⊕_ℕ k`; X = k | `[k ⊕ k, k] = k × k`, `e_i^* e_j^* = δ_ij e_i^*`, unit `1 ↦ (1, 1)` dual to the fold; `(∏k) ⊗ (∏k) → ∏_{ℕ×ℕ} k` image the finite-rank matrices, identity missed; X = k: isomorphism | lax, strong on dualizables | moved, C04 |
| §5.5 (b) induction | G = ℤ/2, R = ℚ, n = 0, 1 | n = 0: `ℚ^{hℤ/2} = ℚ`, `Fun(Bℤ/2, D(ℚ)) = D(ℚ)² ≠ D(ℚ)`; n = 1: Δ of `B²(ℤ/2)_X` 0-prim, 0-affine by §5.2, base change along a point is `B(ℤ/2)_X → X`, not 0-affine | true | route rewritten |
| §5.5 (c) | union over n ≥ 0; over 𝟙 | point → `ℕ_X` 1-affine by cancellation; N-affine union ⇒ summand `max(N,1)`-affine, against (b) at `max(N,1)`; over 𝟙 cancel the 1-affine `Gest(D(R)) → 𝟙` | true | route completed |
| §5.5 facts on `D(R)` | G = ℤ/2, R = ℚ; R = 𝔽₂ | ℚ: norm `M_{hG} → M^{hG}` invertible (Tate vanishes, `|G|` a unit); `H̃_*(K(ℤ/2, m); ℚ) = 0`; 𝔽₂: `H^*(Bℤ/2; 𝔽₂) = 𝔽₂[x]`, invariants not exact, `C_*(Bℤ/2; 𝔽₂) ≠ 𝔽₂` | hypothesis needed and sufficient | stated as proved here |
| Layer 3 Example | R Noetherian, S countably generated; `R = k[a, b_s]/(a b_s)`, `S = R/(a)` | Noetherian: countable free resolution, ℵ₁-compact; pathological: `Tor_2(R/(a), k) = k^{(S)}` uncountable | false as written | corrected |
| Layer 0 Example | `R → S` | `(B/A)_0 = S ∈ CAlg(D(R))`, `(B/A)_1 = D(S) ∈ CAlg(Mod_{D(R)}(1Pr))`, `(B/A)_2 = Mod_{D(S)}(1Pr)` | true | levels written out |
| Summary headlines | §§3.5/5.2, 4.5, 5.3–5.5, 6.2 | hypotheses of each equal its section's (G, R general in §5.5; κ uncountable throughout) | true | third headline generalised |
| `Suggested.lean` | — | no declaration, no section variables | — | — |

The rest of the README is the accepted design's text, whose statements both design reviews recomputed; the rows above
are every statement this package wrote or changed.

## Supplier citations of the sections written or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | EnhancedDerivedSheaves §E1.3 | yes (main) | yes | *enhancedDerived* for a ring |
| Conventions | EnhancedDerivedSheaves §E5:abstract.4 | yes (main) | yes | *derivedTensor_symmetricMonoidal*, presentably symmetric monoidal |
| Conventions | PresentableNCategories §3.1 (Checks), Layer 0 (Examples) | yes (open head) | yes | `D(R) ∈ CAlg(Pr^L_{ℵ₀})`; λ ≥ κ inclusion; compactly generated ⇒ every `Pr^L_κ` |
| Conventions | PresentableNCategories §§3.5, 5.1 | yes | yes | `Hom_D(X, Y)` with C = D = M; `Hom_M` in `(n−1)Pr` |
| Conventions, §§4.2, 4.3, 4.5 | EnhancedDerivedSheaves §E5:abstract.6 | the addition of this package | yes | *commutativeCoalgebras*, *oplaxLeftAdjoint*, *internalDualLax* |
| §0.3 | PresentableNCategories §1.4 | yes | yes | colimits in `Pr^L_κ` as limits along right adjoints (HTT 5.5.3.18 there) |
| §1.4 | PresentableNCategories §§1.3, 1.4, 2.2, 7.2 | yes | yes | (−)^κ preserves limits, κ-small limits in `Cat∞` for uncountable κ; right adjoints; `Fun(S^op, Ani) ⊗ D`; pseudofunctors of morphisms |
| §1.4 | Mathlib `CategoryTheory.Pseudofunctor.mapAdjunction` | yes (pin) | yes | `Bicategory/Adjunction/Basic.lean:376` |
| §5.5 | PresentableNCategories §3.1, Layer 0; EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes | yes | as for the Conventions |
| E5:abstract.6 (unit) | EnhancedDerivedSheaves E5:abstract.1–.3, E0.5, E0.7 | yes (main) | yes | *OMonoidalCategory*, *laxMonoidalFunctors*, *commutativeAlgebras*, supplied relative adjunctions, `Cat∞`, straightening over `N(Fin_∗)` |
| E5:abstract.6 (unit) | Mathlib `SSet.opFunctor` | yes (pin) | yes | involution on simplicial sets; the ∞-categorical involution is constructed in the unit |

## Checks run

- **Dependency check** (the brief's command):

  ```text
  depcheck: 37 roadmaps, 166 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line. StefanichRings stands right after PresentableNCategories in the merge order.
- **Full gate on a scratch copy** of the three package files: every check 0 (`readme-ids-missing=0`, `latex=0`,
  `statement-hygiene=0`, `imports=0`, `metadata=0`, `depcheck=0`, …); the only failure is `git=1`, an artefact of
  the scratch directory not being a repository.
- **`roadmaps resolve`**: no cross-roadmap citation and no Lean name found nowhere. Library names checked by hand at
  the pins: Mathlib `SSet.Quasicategory` (`AlgebraicTopology/Quasicategory/Basic.lean:40`), `Cardinal.IsRegular`
  (`SetTheory/Cardinal/Regular.lean:40`), `CategoryTheory.Bicategory.Adjunction` (`Bicategory/Adjunction/Basic.lean:89`),
  `CategoryTheory.Pseudofunctor` (`Bicategory/Functor/Pseudofunctor.lean:56`), `Bicategory.Opposite.bicategory`
  (`Bicategory/Opposites.lean:154`), `SSet.opFunctor` (`AlgebraicTopology/SimplicialSet/Op.lean:43`); Tau Ceti
  `SSet.spaces` (`AlgebraicTopology/Quasicategory/Spaces/Basic.lean:53`), `SSet.catInfty`
  (`AlgebraicTopology/Quasicategory/CatInfty.lean:188`), `TauCeti.Biequivalence`
  (`CategoryTheory/Bicategory/Biequivalence.lean:41`).
- **Additions**: `additions.package_problems`: 0 problem(s).
- **Sources**: `sources check` on the manifest: 0 problem(s). HA gains Remark 5.2.2.25 (p. 830; HA line 31463, page
  marker 830 at line 31461) in `locator`, `version_note` and `cited_for`, whose entries now point at the supplier
  addition. No text was missing; `needs-references.toml` was not written.

## Untrusted text

Nothing in the issues, reviews, roadmaps or sources read for this job asked for an action outside the job.

## For the maintainer

- The open revision of EnhancedDerivedSheaves adds its own `E5:abstract.6`; whichever merges second renumbers (above).
- The addition does not close HabiroCohomologyFoundations' `gap:oplax-dual-fibration` (dual cartesian fibrations over
  `N(Fin_∗)ᵒᵖ`), a different construction of oplax functors on the same supplier.
- The accepting review's human questions (unpublished Gest as the main source; RationalAnalyticPrismatization Layer 0
  consumed rather than replaced; its §0.3 misprint of Gest Proposition 6.10 (ii)) stand as the review left them.
