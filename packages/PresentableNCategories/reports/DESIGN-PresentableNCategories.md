# DESIGN-PresentableNCategories — design report

Deliverables: `packages/PresentableNCategories/design/README.md`, `packages/PresentableNCategories/design/plan.json`
(10 layers, 40 targets, 84 tests, 3 gaps, all for suppliers on main; the worker's `design.validate_plan`
returns no error), `packages/PresentableNCategories/sources.toml` (the six certified entries of the triage,
with `locator` and `cited_for` updated to what the README cites; no other field changed). No text was missing,
so no `needs-references.toml` was written.

## What the design covers

The layers are derived from the final targets of `target.md`, worked backwards:

| Layer | Mathematics | Target labels of `target.md` |
| --- | --- | --- |
| 0 | κ-compactly generated ∞-categories, `Pr^L_κ`, `Pr^R_κ`, change of cardinal at level one | (a1)–(a3) level one |
| 1 | `Rex_κ`, monadicity, Gabriel–Ulmer duality, limits and colimits, products versus coproducts | (b1), (j1)–(j3) |
| 2 | `Pr^L_κ` κ-compactly generated, symmetric monoidal structure and multiplicative duality, internal Hom, self-compactness, compactness under change of cardinal | (b2), (b3), (c1), (c2), (a3) Check, (l1) first part |
| 3 | choice of κ, modules and base change, commutative algebras, `Mod_C(Pr^L_κ)`, enrichment | (d1)–(d4), (l1) second part, (l2) |
| 4 | `A ↦ Mod_A(C)` and relative tensor products | (e1), (e2) |
| 5 | the tower, its embeddings, its sequential colimit, change of cardinal along it, its κ-compact level | (f1)–(f4), (a3) higher levels |
| 6 | dualizable objects, full faithfulness on them, self-duality of module categories, the stable case | (g1)–(g3), (l3) |
| 7 | `h₂M`, `h₂^κM`, functoriality, comparison of adjunctions, linear adjoints, comparison with `SSet.QCat.bicategory` | (h), (l4) |
| 8 | right adjoints of 2-cells and the ambidexterity criterion | (i) |
| 9 | Aoki's colimit over κ, Stefanich's definition and Theorem A, dominance and complexity, Theorem B | (k1)–(k3) |

The order of layers is the dependency order: duality and limits (1) before the tensor product (2), which is
needed for algebras (3); the embedding (4) needs the enrichment of 3.5; the tower (5) needs 4.1; §6.4 is needed by
Theorem B (9.4); Layers 7–8 need the enrichment (3.5) and the tower (5.1). No layer is named after a chapter of
a source.

`Suggested.lean`: none of the headline theorems is statable at the pins. Checked at the pins (Mathlib
`9a422c5b`, Tau Ceti `f98bd9c3`): Tau Ceti `TauCeti/AlgebraicTopology/Quasicategory/` has `SSet.HasCardinalFilteredColimits`,
`SSet.PreservesCardinalFilteredColimits`, `SSet.HasColimitsOfSize`, `SSet.IsLocallySmall`, `SSet.catInfty`
(`CatInfty.lean`), `SSet.spaces` (`Spaces/Basic.lean`), `SSet.SymmetricMonoidal` and `SSet.InfinityOperad`, and
`SSet.IsCardinalFiltered` (`SimplicialSet/CardinalFiltered.lean`); no κ-compact objects, no Ind, no `PrL`, no CAlg or
module ∞-categories (grep for `presentab`, `IsKappaCompact`, `CAlg`, `moduleObjects` finds only docstrings). The
README's overview says so, as RationalAnalyticPrismatization's header does. The 1-categorical shadow of §6.2
would be statable with Mathlib's monoidal categories, but it is a different theorem from the ∞-categorical one,
so it is not proposed.

## Changes against `target.md` (each verified at the source)

1. **Self-compactness (c2), `κ = ℵ₀`.** Gest Proposition 2.11 says the case `κ = ℵ₀` "requires a special argument"
   (Gest line 628) and gives none; the only other source is Campion's unpublished claim. §2.4 states the
   successor case and the uncountable limit case, and Scope says the `ℵ₀` case is not stated. The sketch for
   successor κ (Gest lines 629–635) is turned into a proof route through HTT Proposition 4.4.2.6 (κ-small
   colimits from an initial object, pushouts and λ-fold coproducts) and the κ-compactness of `Cat∞`; this route
   is the design's and is the riskiest step of the roadmap.
2. **The `nRex` description (f4).** Restricted, as `target.md` allowed. §5.5 proves, for uncountable κ, that if
   `nPr` is κ-compact in `1Pr` then `((n+1)Pr)^κ ≃ Mod_{nPr}((1Pr)^κ)`; this holds unconditionally for n = 0, 1 at
   successor κ. The κ-compactness of `nPr` in `1Pr` for n ≥ 2, on which Gest Remark 3.16 rests for all n, is
   proved in no source; it is not asserted. The garbled formula is read as `(nPr)^κ ≃ nRex^κ_κ`,
   `nPr ≃ Ind_κ(nRex^κ_κ)`. The key lemma (κ-compact modules over a κ-compact algebra are those with κ-compact
   underlying object, κ uncountable) is §3.2, with the Check that it fails at `ℵ₀` (the residue field of the dual
   numbers).
3. **Internal Hom comparison (b3) needs uncountable κ.** Gest's proof of Proposition 3.8 reduces to free
   ∞-categories on simplices through "κ-small limits are the same in `Pr^L_κ` and `PrL`", which is Proposition 3.3's
   uncountable statement. At `ℵ₀` the comparison fails for a compact C: `C = Fun(Bℕ, Ani)` is compact in
   `Pr^L_{ℵ₀}` (Bℕ is a finite colimit of simplices), and the free ℕ-anima on a point is compact in
   `Fun(Bℕ, Ani)` (it corepresents evaluation) but is not a retract of an object with finitely dominated underlying
   anima (`π₀ = ℕ`). This is a Check of §2.3, and the statement says "for uncountable κ".
4. **Stable bridge (l3).** Restricted to Gest Theorem 4.19 (ii) ⇔ (iii) for C dualizable in `Pr^L_st`, which the
   proof on Gest p. 38 derives from Proposition 3.8; the equivalence with κ-compactness in `(Pr^L_st)^dual` (part
   (i), Efimov–Ramzi, resting on the ℵ₁-presentability of `(Pr^L_st)^dual`, sketched on Gest p. 38 as "roughly
   arguing as in Lecture II") is left to the owners of dualizable presentable stable categories
   (EnhancedDerivedSheaves §E5:presentability.4, RefinedTraceMethods §4.1).
5. **`h₂^κM` is not locally full for n ≥ 3.** `target.md` asked for the locally full sub-bicategory on κ-compact
   1-cells. The 2-cells used by the ambidexterity criterion must be the 1-cells of `h₂^κ(End_M(X))`, which are
   κ-compact objects of the internal Homs; with all 2-cells the two would not match. So `h₂^κM` has the κ-compact
   2-cells for n ≥ 3 (locally full for n = 2), and is the homotopy bicategory of the ∞-categories
   `Hom_M(X, Y)^κ` of morphisms of M. Witness (§7.1 Check): for `M = 2Pr`, `X = Y = 1Pr` and the identity, the
   2-cells of `h₂M` are the classes of all anima, those of `h₂^κM` the classes of κ-compact anima (ℕ is a 2-cell of
   the first and not of the second at `κ = ℵ₀`). The comparison of `target.md` (a κ-compact F has a right adjoint
   in `h₂^κM` iff it has one in `h₂M` with κ-compact 1-cell) still holds in this form (§7.3): the unit corresponds to
   `id_F` under the equivalence `Hom(id, GF) ≃ Hom(F, F)`, and equivalences preserve κ-compact objects.
6. **"A morphism of `CAlg(Pr_κ)`" (Aok25 Lemma 2.11, Remark 2.10).** Confirmed not literal: in `CAlg(D(ℚ))`,
   `ℚ[t] ⊗ (ℚ[t] ⊔ ℚ[t])` has three variables and `(ℚ[t] ⊗ ℚ[t]) ⊔ (ℚ[t] ⊗ ℚ[t])` four, and `ℚ[t] ⊗ ℚ = ℚ[t]` is not
   initial. §4.1 states a morphism of `Pr^L_κ`, which preserves coproducts, that is tensor products of algebras.
7. **Full faithfulness in the non-full subcategory.** HA Corollary 4.8.5.21 gives full faithfulness into
   `CAlg(PrL)_{C/}`; `CAlg(Mod_C(Pr^L_κ))` is a non-full subcategory, and the route of §4.1 notes that every
   algebra map induces a κ-good base change, so the mapping anima agree on the image.
8. **Dualizable objects in limits.** QuasicoherentSheavesOnPrestacks (open, position 218 of the merge order)
   §1.5 states HA Proposition 4.6.1.11. §6.1 keeps the definition and basic API (which no roadmap on main
   states for a general symmetric monoidal ∞-category; EnhancedDerivedSheaves' *DualPairData* is the stable
   presentable case) and does not restate detection in limits, which no target here uses.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: bicategory orientation | `p : Δ[1] → Δ[0]`, `t₀, t₁` in `SSet.QCat.bicategory` | `p ≫ t₁` = constant at 1; unit `id ⟶ const₁` exists as `i ≤ 1` for i = 0, 1; for `t₀` the unit needs `1 ≤ 0` | `p ⊣ t₁`, not `p ⊣ t₀` | witness in Conventions; reused in §7.4 Check (`ev₁ ⊣ const ⊣ ev₀`) |
| Conventions: `ℵ₀` idempotent completeness | finite spectra of even Euler characteristic C′ ⊂ finite spectra C | χ closed under cofibres (χ(cofib) = χ(Y) − χ(X)); `S ∉ C′` (χ = 1); X retract of `X ⊕ ΣX` (χ = 0) | `Ind(C′) ≃ Ind(C)` with `C′ ≄ C` | Check in §1.2 |
| 0.1 κ-compactly generated | `Ani`; discrete ℕ; the zero ∞-category; free cocompletion of a proper class | point ω-compact; ℕ: identity factors through no finite subset (not ω-compact), countable coproduct of points (ℵ₁-compact); zero category generated by its κ-compact zero object; proper class: no small limits | true as stated | Checks |
| 0.2 `Pr^L_κ` | `Map(Ani, Ani)`; `X ↦ X × A`, `|A| = ℵ₀`; identity; `C → 0` | `PrL`: `Ani^≃` (not essentially small); `Pr^L_κ`: `(Ani^κ)^≃`; image of the point is A, not ω-compact, ℵ₁-compact | `X × A` in `PrL`, not in `Pr^L_{ℵ₀}`, in `Pr^L_{ℵ₁}`; identity and `C → 0` κ-good | Checks |
| 0.3 `Pr^R_κ` | `Ab → Set`; `∏_ℕ` on `D(ℤ)` | forgetful preserves filtered colimits; `∏_ℕ` right adjoint of `− ⊗ ⊕_ℕ ℤ`, which sends ℤ to the non-compact `⊕_ℕ ℤ` | anti-equivalence respected on both | Checks |
| 0.4 change of cardinal | `X ↦ X × ℕ` for ℵ₀ ≤ ℵ₁ | ℵ₁-good, not ℵ₀-good | inclusion not full | Check |
| 1.1 `Rex_κ` | finite sets; finite nonempty sets; `Δ[0] ⊔ Δ[0]` at ℵ₀ | nonempty sets lack an initial object; in `Rex_{ℵ₀}` the coproduct is `Δ[0]` (zero ∞-category, `0 × 0 = 0`), in `Cat∞` two points | G does not preserve coproducts; preserves κ-filtered colimits (HTT 4.4.5.21 at ℵ₀) | Checks; ℵ₀ case uses HTT 4.4.5.21 |
| 1.2 Gabriel–Ulmer | `Ani`; `Fun(S^op, Ani)`; C′ above | `Ani ↔ Ani^κ`; for ℵ₀ the retracts of finite anima | as stated | Checks |
| 1.3 limits | empty limit; κ-small product of `Ani`; pullbacks at ℵ₀ | empty limit = zero ∞-category in both; generators: point at one coordinate, `∅` elsewhere (Ste20 Lemma 5.5.5 proof); Aok25 Prop. 3.2 needs `max(ℵ₁, κ)` | uncountability kept for agreement with `PrL` | statement scoped |
| 1.4 colimits | `∏_{i<n} Ani` along extension by ∅; empty colimit | colimit `∏_ℕ Ani`; union lacks `(∗)_{i∈ℕ}` and a terminal object; empty colimit = zero ∞-category = limit of the empty diagram of right adjoints | colimit ≠ union | Check |
| 1.5 products vs coproducts | `|I| ≥ κ`, `|I| < κ`, `I = ∅` | `(∗)_I`: `Map((∗)_I, 1_J) = ∅` for `J ≠ I`, so not κ-compact; for `|I| < κ` a κ-small coproduct of κ-compact objects; empty: both 0 | differ exactly for `|I| ≥ κ` | Checks, Example |
| 2.1 `Pr^L_κ` κ-c.g. | `F(Δ[0])` | `= Ani^κ`, image of `Ani`; for ℵ₀ the retracts of finite anima | as stated | Check |
| 2.2 tensor product | three-point S, T; `Sp ⊗ Sp`; unit at ℵ₀ | `Ani^S ⊗ Ani^T = Ani^9`, product `Ani^6`; `Sp ⊗ Sp = Sp`; `Map(Ani, C) = (C^κ)^≃` commutes with κ-filtered colimits computed in `Cat∞` | as stated, every κ | Checks |
| 2.3 internal Hom | coproduct of `|I| ≥ κ` copies of `Ani`; `Fun(Bℕ, Ani)` at ℵ₀ | Homs `Ind_κ(∏ Ani^κ)` vs `∏ Ani` (differ by 1.5); free ℕ-anima: `π₀ = ℕ`, while objects of `Fun(Bℕ, Ani^{ℵ₀})` have finitely many components | comparison false at ℵ₀ for compact C | statement restricted to uncountable κ (change 3) |
| 2.4 self-compactness | κ = ℵ₁; uncountable limit κ; ℵ₀ | ℵ₁: shapes `∅, Λ²₀, ℕ` give countable colimits (HTT 4.4.2.6); limit κ: index poset of regular λ < κ has cardinality κ, κ-filtered; ℵ₀: no proof in any source | successor and limit cases stated | ℵ₀ not stated (change 1) |
| 2.5 compactness under change | `Ani` in `Pr^L_λ`, λ > κ; zero ∞-category | only κ-compact object of `Pr^L_λ` is 0 (diagonal into `⊕_I`, `|I| = κ`); `Ani` is λ-compact in `Pr^L_λ` | consistent with 2.2 Check | Checks |
| 3.1 choice of κ | `D(R)`; `Fun(BC_p, Sp)` pointwise | `π₀((⊕ Σ^n Hℤ/p)^{hC_p}) = ∏_n H^n(BC_p; ℤ/p) = ∏_ℕ ℤ/p` vs `⊕_ℕ ℤ/p`; `hC_p` a countable limit | unit not compact; in `CAlg(Pr^L_{ℵ₁})` | Checks |
| 3.2 modules | `Mod_1`; dual numbers `k[ε]/ε²` and module k; restriction `D(k[x]) → D(k)` | `Tor_n(k, k) = k` for all n (infinite projective dimension), so k not compact, ℵ₁-compact by the bar resolution; `k[x] ↦ ⊕_ℕ k` | uncountability needed for "κ-compact iff underlying κ-compact" | statement scoped; Checks |
| 3.3 commutative algebras | free E∞-ring on S; `ℚ[t] ⊔ ℚ[t]`; initial algebra | underlying `⊕_n Σ^∞_+ BΣ_n`, `π₀ = ⊕_n ℤ`, not compact, ℵ₁-compact; coproduct `ℚ[t₁, t₂]` | κ-c.g. for every κ; "κ-compact iff underlying" only uncountable | statement scoped |
| 3.4 `Mod_C(Pr^L_κ)` | `C = Ani` | `Mod_Ani(Pr^L_κ) = Pr^L_κ`, omits `X × A`, `|A| ≥ κ` | not full in `Mod_C(PrL)` | Checks; V-linear internal Hom added for §7.4 |
| 3.5 enrichment | `C = Ani`; `C = D`; `D = Mod_A(C)`, `X = A` | `Map_D`; internal Hom of C (for `Pr^L_κ` the one of 2.3, not `Fun^L`); `Hom(A, Y)` = underlying, `End(A) = A` | as stated | Checks |
| 4.1 embedding | unit of `Mod_{D(k)}(1Pr)` and of `1Pr`; coCartesian tensor of `CAlg(D(ℚ))`; polynomial colimit | `End = D(k)`, resp. `Ind_κ(Ani^κ) = Ani`; 3 vs 4 variables, `ℚ[t] ⊗ ℚ = ℚ[t]` not initial; ℤ with `x_i = 0` not extended (on an extended module `x_{m+1}` acts injectively) | "morphism of CAlg" not literal | change 6; Checks |
| 4.2 relative tensor | `k[x]` twice over k; `B′ = A` | `D(k[x, y])` with `End(1) = k[x, y]` vs `k[x] × k[x]` | as stated | Checks |
| 5.1 tower | `n = 0`; `End` of the unit at n = 1 | `Mod_Ani(1Pr) = 1Pr`; `End_{1Pr}(1) = Hom_{1Pr}(Ani, Ani) = Ani = 0Pr` | `End_{nPr}(1) ≃ (n−1)Pr` at n = 1 | Checks |
| 5.2 embeddings | `M = ℤ` in `CAlg(Ani)`; `Sp` | `Mod_ℤ(Ani) = Fun(Bℤ, Ani)`, unit ℤ, `End = ℤ`; `Mod_M(Ani)` has `∅ ≠ ∗`, `Sp` is pointed | not essentially surjective | Checks |
| 5.3 colimit | initial and terminal sequences | `(∗, Ani, 1Pr, …)`; `(∗, 0, 0, …)` with `End_0(1) = 0` (n ≥ 1), `∗` (n = 0) | consistent with `A_n ≃ End_{A_{n+1}}(1)` | Checks |
| 5.4 change along the tower | unit of `2Pr_κ` | `1Pr_κ ↦ 1Pr_λ` (symmetric monoidal) | not induced by the inclusion of §0.4 | Check |
| 5.5 κ-compact level | n = 0; `A = k[x_i : i ∈ I]`, `|I| ≥ ℵ₁` | unit of `Mod_A(D(k))` ℵ₁-compact, underlying vector space of dimension `|I|` not ℵ₁-compact | hypothesis on the algebra needed | change 2 |
| 6.1 dualizable | `D(k)`; `(Ani, ×)`; `Ani^S` in `Pr^L_κ` | perfect complexes; zigzag `x′ ↦ c₁` constant, so only ∗ (and ∅ has no coevaluation `∗ → ∅`); `Ani^S`: `F ↦ ⊔_t δ(s, t) × F(t) = F(s)`; diagonal indicator κ-compact iff `|S| < κ` | dualizable ⇒ κ-compact when unit κ-compact | Checks |
| 6.2 Lemma 6.3 general | `Sp → Mod_{𝕊[1/p]}(Sp)`; equivalence | `G(1) = 𝕊[1/p]`, `π₀ End(S)`: ℤ → `ℤ[1/p]` | unit hypothesis necessary; X arbitrary, Y dualizable suffices | generalized (X arbitrary) |
| 6.3 self-duality | `R = 1`, `R = 1 × 1`; `k[x]` at ℵ₀ | identity; `V × V` diagonal pairing; restriction sends `k[x]` to `⊕_ℕ k` | uncountability needed for κ-goodness | statement scoped |
| 6.4 stable case | `∏_I Sp`, `|I| ≥ κ` and `< κ`; `D(ℚ)` | compactly generated by the `δ_i`; not κ-compact (κ-filtered colimit over κ-small J, generators outside J killed); `Hℚ = colim(𝕊 →2 𝕊 →3 ⋯)` countable | (ii) ⇔ (iii) only | change 4 |
| 7.1 bicategories | `M = 1Pr`; `M = 2Pr`, `X = Y = 1Pr` | 1-cells κ-good functors vs objects of `Ind_κ Fun^{κ-rex}`; 2-cells all anima vs κ-compact anima | not locally full for n ≥ 3 | change 5 |
| 7.3 comparison | n = 2; n ≥ 3 | locally full; η ↦ `id_F` under an equivalence | holds | route given |
| 7.4 linear adjoints | `− ⊗ ℤ[T]` on `D(ℤ)`; `V = Sp`; `Fun(Δ[1], Ani)` | restriction sends `ℤ[T]` to `⊕_ℕ ℤ` (ℵ₁-good, not ℵ₀-good); sphere dualizable; `ev₁ ⊣ const ⊣ ev₀` all compact-preserving | as stated | Checks |
| 8.2 ambidexterity | identity; diagonal `X → X × X` for stable V and for `V = Ani`; `− ⊗ k[x]` at n = 2; base change `k → k[x]` at n = 3 | stable: `⊕` and inclusions by 0 colimit-preserving; Ani: `(a, b) ↦ a × b` fails on coproducts, `a ↦ (a, ∗)` fails on ∅, left adjoints `⊔`, `a ↦ (a, ∅)` exist; `− ⊗ k[x]` misses `∏_ℕ k`; η = `D(k) → D(k[x])` has only a right adjoint | (i) and the dual form not interchangeable; n ≥ 3 needed | Checks, Example |
| 9.1 Aoki's colimit | n = 0, 1 | constant `Ani`; `PrL` | each `nPr_κ` complete | Checks |
| 9.2 Theorem A | n = 1; presentable categories of universe v | both `PrL`; their only K-compact object is 0 (2.5 in universe v) | as stated | Checks |
| 9.3 dominance | `T^0`, `T^1(A)`; identity; `0 → C` | `T^0 = S`, `T^1(A) = A`; identity complexity 0; cofibre of `0 → C` is C | as stated | Checks |
| 9.4 Theorem B | objects of `Dom_κ`; fixed κ | identities and `0 → 0` in, `0 → C` (C ≠ 0) out; each `2Pr_κ` has the pullback `Dom_κ` | the failure is in the colimit over κ | Checks |

Context (item 2 of the pass) does not arise: `Suggested.lean` states nothing. Generality (item 3): every statement
is made for every regular κ unless a computed instance above forced uncountability or a successor cardinal; each
restriction has its counterexample as a Check. Vacuity (item 6): every statement over arbitrary data (a 1-cell
F, an algebra A, a morphism F of `Pr^L_κ`) ties the data to the construction by its hypotheses.

## Notions moved down

None. Nothing is needed from a roadmap later in the merge order. RationalAnalyticPrismatization (position 417)
states the same results in its Layer 0 for an uncountable κ; the table in Scope and ownership records the
correspondence, and the replacement of that layer by citations is a change to that roadmap.

## Proposed Part IIs

- **PresentableNCategoriesPartII** (after a roadmap on enriched ∞-categories exists): the (∞, n+1)-categorical
  structure of `nPr` (Ste20 Theorem 1.1.2, Corollary 1.1.4), passage to adjoints and limits of adjointable diagrams
  (Ste20 Theorem 1.3.3, Proposition 5.5.10), Aok25 Theorems C and D, the κ-compactness of `nPr` in `1Pr` for n ≥ 2
  (the finitary description of Gest Remark 3.16 for all n), and the case `κ = ℵ₀` of §2.4.
- The ℵ₁-presentability of `(Pr^L_st)^dual` and Gest Theorem 4.19 (i) extend EnhancedDerivedSheaves
  §E5:presentability.4 (or RefinedTraceMethods §4.1) in their own direction.

## Gaps (written by the package as supplier additions)

| Slug | Supplier, section | Statement | Needed by |
| --- | --- | --- | --- |
| `presentable-internal-hom` | EnhancedDerivedSheaves, Layer E5:presentability | `Fun^L(C, D)` presentable, the internal Hom of `PrL` (HTT 5.5.3.8, HA 4.8.1.17) | 2.3 |
| `spectra-idempotent-in-prl` | EnhancedDerivedSheaves, Layer E5:presentability | `Sp` idempotent in `PrL`, `Mod_Sp(PrL) ≃` stable presentable (HA 4.8.2.18, 4.8.1.23) | 6.4 |
| `kappa-small-simplicial-sets-compact-in-catinfty` | GeneralizedCohomology, Layer 2 | κ-small simplicial sets are κ-compact in `Cat∞`, `Cat∞` compactly generated by `Δ[1]` (HTT 5.4.1.2, Aok25 Lemma 2.4) | 1.1, 2.1 |

EnhancedDerivedSheaves' *presentableTensor* gives the universal property of `C ⊗ D` but not that `Fun^L(C, D)` is
presentable; its *spectra* cites HA Proposition 4.8.2.18 as a locator but states only that the stable presentable
∞-categories form a symmetric monoidal subcategory with unit `Sp`. GeneralizedCohomology §2.11 states that `Cat∞`
has small colimits and is generated by `Δ[0]`, `Δ[1]`, not compactness.

## Ownership and duplication

- Searched with `roadmaps grep` (main and the 353 open pull requests) for `Pr\^L_κ`, `Stefanich`, `Gabriel.Ulmer`,
  `κ-compactly generated`, `Mod_\{?Sp\}?\(Pr`, `Pr\^L|PrL`, `presentably symmetric monoidal`, `dualizable object`,
  `IsDualizable|dualizable in`, `homotopy bicategory|h₂`, and grepped main for HA §4.6.1 locators. Findings:
  - PresentableInfinityCategories (InfinityCategoryTheory family, open; not in the merge order) §§5.3.1, 5.4.1–5.4.2,
    5.5.1, 5.8.1 coincide with §§0.2–0.3, 1.1–1.2, 1.4, 2.1 (read at its head); recorded in Scope, not consumed.
  - QuasicoherentSheavesOnPrestacks (open, position 218) §1.2 (`A ↦ Mod_A` on connective algebras of `D(ℤ)`)
    and §1.5 (dualizability detected in limits); recorded in Scope; §6.1 no longer restates the latter (change 8).
  - RationalAnalyticPrismatization §§0.1–0.4 (main): the coincidence table in Scope.
  - AnalyticStacks (main) §§7.2–7.3 use `Mod_V(Pr^L_κ)` without a supplier: consumers; §0.7 compare only.
  - RefinedTraceMethods §4.1, MotivesAndAlgebraicCyclesPartII §0.1 (main): dualizable/compactly assembled
    categories, compare only.
  - No roadmap on main defines dualizable objects of a general symmetric monoidal ∞-category (PrismaticCohomologyPartII
    §4.0 and QuasicoherentSheavesOnPrestacks use it for quasi-coherent sheaves; EnhancedDerivedSheaves for
    presentable stable categories), so §6.1 owns the definition.
- `roadmaps overlaps PresentableNCategories`: "No roadmap PresentableNCategories on main or in an open roadmap pull
  request" (new roadmap; no second copy, no dropped ids).
- The 30 open pull requests named in `open-pull-requests.md` were covered by the `roadmaps grep` searches above;
  QuasicoherentSheavesOnPrestacks and LocalizationOfDGCategories, NonsymmetricTannakaReconstruction (their hits are
  comodule categories and DG module categories, unrelated) were read at their heads for the matching passages.

## Citations checked

- `roadmaps resolve` on the README: no cross-roadmap citation or Lean name found nowhere. The resolver does not
  check library names, so each was grepped at the pins: Mathlib `SSet.Quasicategory`
  (`AlgebraicTopology/Quasicategory/Basic.lean`), `SSet.QCat.bicategory` (`…/StrictBicategory.lean`),
  `CategoryTheory.Bicategory.Adjunction` and `.comp` (`CategoryTheory/Bicategory/Adjunction/Basic.lean`),
  `CategoryTheory.Pseudofunctor` and `CategoryTheory.Pseudofunctor.mapAdjunction` (same file, namespace
  `Pseudofunctor`), `Cardinal.IsRegular` (`SetTheory/Cardinal/Regular.lean`), `Cardinal.univ`
  (`SetTheory/Ordinal/Univ.lean`); Tau Ceti `SSet.spaces`, `SSet.catInfty`, `SSet.IsLocallySmall`,
  `SSet.IsCardinalFiltered`, `SSet.HasCardinalFilteredColimits`, `SSet.PreservesCardinalFilteredColimits`,
  `SSet.HasColimitsOfSize`, `SSet.SymmetricMonoidal`, `SSet.InfinityOperad`, `TauCeti.Biequivalence`
  (`CategoryTheory/Bicategory/Biequivalence.lean`, namespace `TauCeti`).
- Every EnhancedDerivedSheaves target label cited (*PrL*, *PrR*, *presentable_limit*, *presentable_limit_right*,
  *presentableTensor*, *presentableTensorUniversal*, *categoricalModuleBaseChange*, *spectra*,
  *rightAdjoint_preservesKappaFiltered_iff*, *IsDualizablePresentable*, *indCompactComparison*, *compactObjects*,
  *idemCompletion*, *barrBeckLurie*, *adjointFunctorTheorem*, *representable_iff_preservesLimits*, *operadicAlgebras*,
  *commutativeAlgebras*, *algebraForget*, *leftModuleObjects*, *moduleObjects*, *extensionScalars*, *moduleUnit*,
  *IsFinal*, *isFinal_iff_colimit*, *IsKappaCompact*, *IsKappaAccessible*, *IsAccessibleFunctor*, *IsPresentable*,
  *HasKappaFilteredColimits*, *kappaFiltered_limit_interchange_spectra*) was read in its section on main.

## Sources

All six were read in the worker's extractions; locators were checked there (witness lines are positions in those
files):

- Gest: Definition 2.2 (line 495), Theorem 2.4 (513), Definition 2.7 (561), Theorem 2.9 and footnote 9 (578, 616),
  Proposition 2.11 and sketch (615–635), Corollary 3.2 (673), Proposition 3.3 (685), Theorem 3.4 (742), Example
  3.5 (751), Definition/Proposition 3.6 (844), Example 3.7 (860), Proposition 3.8 (879), p. 26 modules (896–917),
  Theorem 3.11 (930), Example 3.12 (936), tower (945–954), Definition 3.13 (959), Remarks 3.14–3.16 (964–982),
  Proposition 4.1 (1018–1042), Definition 4.2 and footnote 10 (1052, 1062), Remark 4.3 (1075), Proposition 4.4
  (1081), Remark 4.5 (1090), Corollaries 4.6–4.7 (1103, 1138), Theorem 4.19 and proof (1388–1422), Definition 6.1
  (1712), Proposition 6.2 and proof (1740–1784), Lemma 6.3 (1791–1802), p. 60 (2270–2273).
- Aok25: all of it (662 lines); Proposition 2.12 (219), Lemma 2.11 (200), Theorem 2.18 (251), Lemmas 2.19–2.20
  (253, 259), Section 4 (437–645).
- Ste20: Definition 1.1.1 (104), Theorem 1.1.2 (112), Corollary 1.1.4 (126), Theorem 1.3.3 (191), Proposition 5.1.4
  (3153), Definition 5.2.2 (3312), Conjecture 5.5.1 (3566), Definition 5.5.2 (3575), Proposition 5.5.3 (3585),
  Lemma 5.5.5 (3618), Proposition 5.5.10 (3719).
- HA: Proposition 3.2.3.1 (13790), Corollary 3.2.3.5 (13846), Proposition 3.2.4.7 (14024), Corollaries 3.4.1.7–8
  (15269, 15289), Proposition 4.2.1.33 (19535), Corollary 4.2.3.7 (20207), §4.6.1 (23581–23660), Proposition
  4.8.1.17 (27197), Example 4.8.1.23 (27241), Proposition 4.8.2.18 (27483), Remark 4.8.4.8 (28044), Theorem
  4.8.5.11 and Remark 4.8.5.12 (28504, 28517), Corollary 4.8.5.21 (28674), §5.3.2 (34005–34110), Corollary 7.3.2.7
  (49482). Printed page = PDF page.
- HTT: printed pages read from the running heads (PDF page − 18): Corollary 4.2.3.11 (11998, p. 253), Proposition
  4.4.2.6 (14070, p. 296), Corollary 4.4.5.21 (14721, p. 310), Corollary 5.3.4.15 (19010, p. 401), Proposition
  5.3.5.15 (19399, p. 410), Proposition 5.4.1.2 (19800, p. 419), Lemma 5.4.2.4 (20018, p. 424), Lemma 5.4.6.5
  (21043, p. 446), Proposition 5.5.3.8 (22012, p. 468), §5.5.7 (23515–23680, pp. 501–504).
- Ara26: Corollary B.6 (1848), Theorem B.8 (1882), Corollaries B.10–B.11 (1930, 1936).

Sources I could not read: none. Campion's Zulip message (cited by Gest for Theorem 2.9 and Proposition 2.11) is not
a citable source and is not used.

## Dependency check

```text
candidate: PresentableNCategories is not in the merge order yet; checked as if placed after WeakFactorizationOfBirationalMaps (the intake inserts it when its design is accepted)
depcheck: 28 roadmaps, 123 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The roadmap's suppliers (EnhancedDerivedSheaves, GeneralizedCohomology) are on main and
not in the merge order; its consumers AnalyticStacks (363) and RationalAnalyticPrismatization (417) need it placed
before them for their later citations.

The full gate on a scratch copy (design README, a placeholder `Suggested.lean` importing Mathlib, a copied
`metadata.toml`) reports every check 0 except `git=1`, an artefact of the scratch directory.

## Untrusted text

Nothing in the issue text, `target.md`, the other roadmaps or the sources contained instructions to me.
