<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31824#issuecomment-7650223400 -->
Red team round 2 pass b (claude) of 949fced

Verdict: needs_changes

**Source independence:** 17 passages read beside Kerodon at their numbers (list under "Verified sound") and the README and Lean file compared mechanically with 3 cached sources (Kerodon, Higher Topos Theory, Cisinski–Nguyen), none shared (longest common run 23 tokens, single-letter symbols included, a formula of §6.6.1); largest share Kerodon, 579 of about 603 locators; contents compared with Kerodon chapter 7: thirteen layers against seven sections, not one to one; about 29 of 44 sections parallel a subsection in order, an order the *Needs:* chains force; Layer 13 and §10.3 have no counterpart there.

**Research link:** Layers 1–12 state the limit, cofinality, Kan extension and descent theory of Lurie (Higher Topos Theory, 2009, chapters 4–6; Kerodon, chapter 7), which the README's "Downstream consumers" names as prerequisites of the family's planned Yoneda and presentability Parts; Layer 13 is the straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16). Rests on the README and the sources read.

**For the human reviewers:** this review raises 6 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The routes of §6.1.2 (e) and §9.2.4 rest on the base change of a localization along a left or right fibration, which no cited section provides; the sections they do cite give cofinality of the wrong hand

   §6.1.2 (e) says that when `δ : K → C` is a localization and `α` is an isomorphism, `α` exhibits a right Kan
   extension, and its route (README line 1254) is one clause: "the comma `K_{C/}` of a localization has a cofinal map to a
   point-like diagram, by §5.1.3". What the statement needs at an object `C` is that `F(C)` is a limit of
   `(F ∘ δ)|K_{C/}`, so that `δ_{C/} : K_{C/} → C_{C/}` must be left cofinal (§5.2.2 is for left cofinal maps and
   limits). §5.1.3 makes the localization `δ` itself left and right cofinal, not its base change `δ_{C/}`; the base
   change statements of the roadmap (§5.3.4, §5.3.5) pull right cofinal maps back along cocartesian fibrations, and
   `C_{C/} → C` is a left fibration, so from the cited material one obtains only that `δ_{C/}` is right cofinal. Right
   cofinality does not transfer limits: `{1} → Δ[1]` is right cofinal and the limit of a diagram on `Δ[1]` is its value at
   `0` (the first Check of §5.2.4). The source closes the step with a different fact: its proof (Kerodon line 58251–58255)
   says that, `C_{C/} → C` being a left fibration, `δ_{C/}` is again a localization (Cor. 6.3.4.5, tag 038X, Kerodon line
   53989), hence left cofinal, and then concludes by the initial object of `C_{C/}`. That fact is
   AdjointFunctorsAndLocalizations §11.1.3 ("base change of localizations along cocartesian fibrations … when `U`, `U′`
   are left fibrations, at `U⁻¹(W)`", read at the head of its open pull request); this README never cites §11.1.3 (the
   contracts list §11.1.4 only). §9.2.4 has the same hole: its route says "at an object `Y` of `Ē₁` the slice
   `E ×_Ē Ē_{/Y}` is cofinal in the localization (§5.1.3)", which is again the base change of the localization `Rf` along
   the right fibration `(Ē₁)_{/Y} → Ē₁`, together with the identification of `F|E` with `F|Ē₁ ∘ Rf`; the source proves
   this corollary from Prop. 7.3.1.18 and Cor. 7.3.2.14 (Kerodon line 61991), which are §6.1.2 (e) and §6.2.3 here, and
   §9.2.4 lists neither.

   Smallest repair. In §6.1.2, replace the clause for (e) by: "(e) the projection `C_{C/} → C` is a left fibration, so
   `δ_{C/} : K_{C/} → C_{C/}` is a localization (AdjointFunctorsAndLocalizations §11.1.3), hence left cofinal (§5.1.3); by
   §5.2.2 the limit of `(F ∘ δ)|K_{C/}` is that of `F|C_{C/}`, which is `F(C)` since `id_C` is initial (§5.2.4)", add
   AdjointFunctorsAndLocalizations §11.1.3, §5.2.2 and §5.2.4 to its *Needs:* line, and add "§11.1.3: Base change of
   localizations along cocartesian fibrations" under AdjointFunctorsAndLocalizations in the contracts and in the
   Dependencies of Layer 6. In §9.2.4, give the source's route: "by §9.2.3 the refraction diagram `Rf` is a localization;
   `F` inverts the cocartesian edges `X → Rf(X)`, so by §6.1.2 (e) the transformation `F|E → F|Ē₁ ∘ Rf` exhibits `F|Ē₁`
   as a left Kan extension along `Rf`, and §6.2.3 (the form for a cocartesian fibration over `Δ[1]`, here
   `Ē → C▷ → Δ[1]` with transport `Rf`, §9.2.2) concludes", with *Needs:* §6.1.2, §6.2.3, §9.2.2, §9.2.3. Tested on the
   instance that separates the two hands: `K` the cospan `a → c ← b` localized at `a → c`, so `C ≅ {b → c}`; at the
   object `b`, `K_{b/} = K`, `C_{b/} = {b → c}`, `δ_{b/}` collapses `a → c` and is a localization, and the limit of
   `X_c = X_c ← X_b` is `X_b = F(b)`, as (e) says. No supplier addition is needed: the statement is in the supplier.

2. **F02** (P2) Three supplier citations name a section that does not state what the route takes from it, while another section of the same Part does

   Each of these sends an implementer to a section from which the step does not follow.

   (a) §3.2.3 (c) uses that, for a cocartesian fibration `U : C → D`, the restriction
   `Fun(K◁, C) → Fun(K, C) ×_{Fun(K, D)} Fun(K◁, D)` is a cocartesian fibration, and cites "Part CartesianFibrations
   §1.4" for it (README lines 685 and 687). §1.4 of that Part is exponentiation: §1.4.4 states that
   `q^B : Fun(B, X) → Fun(B, S)` is a (co)cartesian fibration, and nothing about the relative restriction along `K ⊆ K◁`.
   The statement used is CartesianFibrations §7.4.4, "restriction from a cone is a cocartesian fibration" (Kerodon,
   Cor. 5.3.7.4, the corollary the source's own proof invokes, Kerodon line 56013), which §11.2.3 of this README already
   cites. The cone matters: for `{0} ⊆ Δ[1]` and `D = Δ[0]` the restriction `ev₀ : Fun(Δ[1], C) → C` is not a
   cocartesian fibration for `C` the poset `{x < y, x < x′}`, the object `x < y` having no lift of `x → x′`. Repair: write
   "(Part CartesianFibrations §7.4.4)" in the route and the *Needs:* line of §3.2.3.

   (b) §8.1.3 and §9.1.2 state that `𝒮_{<λ}` and `QC_{<λ}` admit `κ`-small limits for `κ = ecf(λ)`, "computed in the same
   way", and both give "smallness by Part CartesianFibrations §2.1.10" (README lines 1792 and 2047). §2.1.10 there is
   about the total ∞-category of a locally cartesian isofibration over an essentially `κ`-small base for a regular `κ`;
   it says nothing of sections, of an arbitrary uncountable `λ`, or of exponential cofinality. What the bound needs is
   that `Fun_{/C}(C, E)` is essentially `λ`-small when `C` is `ecf(λ)`-small and `U` is essentially `λ`-small: this is
   CartesianFibrations §7.5.9 (Kerodon, Variant 4.9.8.11, which the source cites at this very step, Kerodon line
   60868), and cocartesian sections are a full subcategory of it. Instance: `λ = ℵ₁`, `ecf(λ) = ℵ₀`, `C = ∂Δ[2]` and the
   constant diagram at a countable Kan complex `X`: the limit `Fun(∂Δ[2], X)` is essentially countable by §7.5.9, while
   §2.1.10 speaks only of the total space `∂Δ[2] × X`. Repair: replace §2.1.10 by §7.5.9 in the routes and *Needs:*
   lines of §8.1.3 and §9.1.2 and add "§7.5.9: The smallness of ∞-categories of sections" to the contracts (§2.1.10
   stays for §13.1.2, which uses the total space).

   (c) §8.1.2 says that the weighted nerve `N^{F₀}(𝒞)` of a functor `F₀ : 𝒞 → Kan` "comes with such an `α` for
   `N^hc(F₀)`", that is, that `N^hc(F₀)` is a covariant transport representation of it in the sense of Part
   Straightening §4.2.1, and its *Needs:* line cites Part CartesianFibrations §4.2.19 for the weighted nerve. §4.2.19
   identifies only the homotopy transport representation `hTr : 𝒞 → hQCat` with `F` up to isomorphism, a statement in
   the homotopy category. The ∞-categorical statement is Part Straightening §4.2.4 ("the comparison map
   `θ : N^F(C) → ∫_{N(C)} N^hc(F)` … exhibits `N^hc(F)` as a covariant transport representation of the weighted nerve"),
   which §10.1.2 of this README cites for the same fact. Repair: add Part Straightening §4.2.4 to the route and the
   *Needs:* line of §8.1.2.

Two findings (S01, S02, both P2), one small correction (C01) and one format note (N01). Both findings are about
proof routes whose inputs are not the sections their *Needs:* lines cite; every statement I tested is true as stated,
and every repair of round 1 is in place. `Suggested.lean` needs no change.

Source independence: 17 passages read beside Kerodon at their numbers (list under "Verified sound") and the README and Lean file compared mechanically with 3 cached sources (Kerodon, Higher Topos Theory, Cisinski–Nguyen), none shared (longest common run 23 tokens, single-letter symbols included, a formula of §6.6.1); largest share Kerodon, 579 of about 603 locators; contents compared with Kerodon chapter 7: thirteen layers against seven sections, not one to one; about 29 of 44 sections parallel a subsection in order, an order the *Needs:* chains force; Layer 13 and §10.3 have no counterpart there.

Research link: Layers 1–12 state the limit, cofinality, Kan extension and descent theory of Lurie (Higher Topos Theory, 2009, chapters 4–6; Kerodon, chapter 7), which the README's "Downstream consumers" names as prerequisites of the family's planned Yoneda and presentability Parts; Layer 13 is the straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16). Rests on the README and the sources read.

## Round 1 repairs, verified at this head

| round 1 remark | state | witness at 949fced |
| --- | --- | --- |
| 1a C01 (the family's name for this Part) | repaired | Scope and ownership: "which the family index and Parts InfinityCategoryFoundations, CartesianFibrations, Straightening and AdjointFunctorsAndLocalizations call Part LimitsAndKanExtensions; the roadmap LimitsAndKanExtensions of the HTT-based family, below, is a different text" |
| 1a C02 (`Cart(𝒞)` not replete) | repaired | §13.3.2: "its objects are the pairs isomorphic in `H_𝒞` to a pair `(X, p)` with `p` a cartesian fibration … so that `Cart(𝒞)` is replete in `H_𝒞`"; *Needs:* has §13.1.1 and CartesianFibrations §6.3.5. Recomputed: for `C = J`, `(Δ[0], {0} → J)` is now an object (isomorphic to `(J, id)`), so the opposite of the `coCart(𝒥ᵒᵖ)` object of §13.1.1 lands in `Cart(𝒥)` |
| 1a C03 (exponential cofinality uncited) | repaired | *Needs:* of §8.1.3, §8.3.5, §9.1.2, §12.3.4 each carry "Part InfinityCategoryFoundations … §14.0.3"; contracts: "§14.0.3: The exponential cofinality `ecf(λ)` of an infinite cardinal"; the section exists and defines it |
| 1a N01 (bare section signs) | repaired | §5.1.1 "by Part InfinityCategoryFoundations §9.3.2 and §11.3.14"; §5.1.2 (e) "by Part InfinityCategoryFoundations §9.3.6 (b)"; §5.3.5 "(§5.1.1; Part InfinityCategoryFoundations §9.5.5)"; §13.3.2 "along Part Straightening §6.9.3"; §13.4.2 "of Part Straightening §3.0.1"; Layer 3 opening "(§3.3, §7.3)" |
| 1a N02 ("now") | repaired | "Tau Ceti library facts, cited by both" |
| 1a N03 (wording of §1.3.4 (2)) | repaired | "(2) every object `X` is a power of itself by every nonempty simplicial set `K`, through the constant map `K → Hom_C(X, X)` at `id_X`"; recomputed on `N(Fin 2)`, `B(ℤ/2)` and `K = ∅` (table below) |
| 1a N04 (§8.2.2 *Needs:*) | repaired | "*Needs:* §8.1.3, §8.2.1; Part Straightening §4.1.1, §4.3.12." |
| 1b C01 (padding `hasColimitsOfSize_ihom`) | repaired | the declaration is gone from the Lean file; §4.1.1: "the existence of colimits in (c) follows from (b) in one step and is not restated there"; the module docstring says the same |
| 1b C02 (HTT locator of §12.4.3) | repaired | "HTT, Thm 6.1.3.9 (4), p. 548, with Lemma 6.1.3.14, p. 550" in §12.4.3 and in the docstring; the manifest's HTT locator has "Thm 6.1.3.9 (p. 548)" |
| 1b C03 (reason for not stating §5.2.2, §5.3.1) | repaired | docstring: "their form for the final maps of InfinityCategoryFoundations §9.3.1 … has no carrier at the pins. Through Kerodon's right cofinal maps … they are statable, and for maps into an ∞-category they coincide with EnhancedDerivedSheaves §E0.4"; §E0.4 on main states Theorem A and the colimit characterization (read) |
| 1b N01 (label of `IsColimitDiagram`) | repaired | docstring opens "12.4.3." |
| 1b N02 ("design" in the manifest) | repaired | the Kerodon `version_note` reads "Statements the roadmap corrects: …"; no "design" in `sources.toml` |
| 1b N03 (neighbours listed as consumers) | repaired | "Downstream consumers" has the two planned Parts only; the sentence on GeneralizedCohomology §2.11 and EnhancedDerivedSheaves stands under "Scope and ownership" |

No repair introduced an error: the changed passages (§1.3.4, §5.2.2, §5.3.1, §12.4.3, §13.3.2, the Scope paragraph, the
four *Needs:* lines, the docstring) were recomputed or reread against their sources and suppliers; rows for them are in
the tables below.

## C01 — The converse of §12.2.2 for an ∞-category with finite products is not reached by the two sections its route names

§12.2.2 says that a weak colimit diagram is a colimit diagram "when `C` admits finite products or `K`-indexed
colimits", and gives the route "§2.2.3 (slice projections create colimits) and §3.2.5". Creation settles the case of
`K`-indexed colimits (§2.2.2). With finite products alone it does not: one needs that the forgetful functor
`C_{/C₀} → C` preserves the colimit, which the source gets from its right adjoint `X ↦ X × C₀` and the preservation of
colimits by left adjoints (proof of Kerodon, Prop. 7.7.2.26, tag 05U4, Kerodon line 66933–66941).
Both inputs are targets here (§11.1.1 for products, §2.2.1 for adjoints, with AdjointFunctorsAndLocalizations §6.1.1
for the adjunction on the slice, as §12.3.1 already uses it). Add to the route "for finite products, the forgetful
functor has the right adjoint `X ↦ X × C₀` (§11.1.1) and preserves colimits (§2.2.1)" and list §2.2.1, §11.1.1 and
AdjointFunctorsAndLocalizations §6.1.1 in the *Needs:* line. The statement itself is true: in a poset with finite
meets and a top element, an object `x` with `id_x` initial in the down-set of `x` is minimal, and then
`x = x ∧ y ≤ y` for every `y`, so `x` is initial; in the discrete poset `{a, b}`, which has neither, `a` is a weak
colimit of the empty diagram and not initial.

## N01 — "point-like diagram" (route of §6.1.2 (e)) is not a term of the literature or of the roadmap; the wording proposed in S01 removes it.

## Questions for the author

- §9.1.1 says "choose `λ` with `QC_{<κ}` locally `λ`-small" for an uncountable `κ`, and cites Part Straightening
  §5.8.1, which is stated for regular `κ ≤ λ`. For a singular `κ` I assume the intended step is
  `QC_{<κ} ⊆ QC_{<κ⁺}`; I did not check how the limit diagram criterion of §8.1.5 is then applied in `QC_{<κ}`
  rather than in `QC_{<κ⁺}`. Is that the intended reading?

## Record of the adversarial pass

### `Suggested.lean` (22 declarations; no `variable` block, so no binder can be lost; elaborated types read)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| `constDiagram` | `K = ∅`; `K = Δ[0]` | `curry (snd K C)`: for `∅`, `C → Fun(∅, C) = Δ[0]`; for `Δ[0]`, the isomorphism `C ≅ Fun(Δ[0], C)` | the diagonal of §1.1.1 | none |
| `ExhibitsLimit` | `C = Δ[1]`, `K = Δ[0]`, `u = 1`, `α = (0 → 1)`; `α = id_1` | `X = 1`: source `Hom(1, 0) = ∅`, target `Hom(1, 1) = pt`, not a weak equivalence; for `id_1`: `Hom(X, 1) → Hom(X, 1)` identity up to homotopy | `0 → 1` does not exhibit, `id_1` does; agrees with the second Check of §1.1.1 | none |
| `exists_exhibitsLimit_iff_exists_isLimit` | `C = Δ[1]`, `K = ∅`, `Y = 1` and `Y = 0` | `Y = 1`: left true (target a point, source `Hom(X, 1) = pt`), right true (`1` terminal); `Y = 0`: left false (`Hom(1, 0) = ∅`), right false | both sides agree | none |
| `preservesColimitsOfSize_of_adjunction`, `preservesLimitsOfSize_of_adjunction` | `⌈−⌉ ⊣ ι` for `ℤ ⊆ ℝ` | `sup ⌈−1/n⌉ = 0 = ⌈0⌉`; `inf ⌈1/n⌉ = 1 ≠ ⌈0⌉`; `ι` preserves infima of sets of integers bounded below | left adjoint keeps colimits, not limits; `Bicategory.Adjunction F G` has `F` on the left | none |
| `IsRelLimitDiagram` | `K = ∅`, `U : D → Δ[0]`; `U = 𝟙` | `∅`: `D_{/X} → D` trivial Kan fibration iff `X` terminal (`SSet.isTerminalVertex_iff_rlp_monomorphisms_π`); `U = 𝟙`: the map is an isomorphism, every cone passes | `slice.restrictionMap (join.inr Δ[0] K) U σ` at the pin is `D_{/σ} → D_{/σ∣K} ×_{E_{/Uσ∣K}} E_{/Uσ}`; the README's notion for inner `U` | none |
| `evalAt` | `B = Δ[0]` | `Fun(Δ[0], C) → C` the isomorphism | evaluation | none |
| `hasLimitsOfSize_ihom` | `B = ∅`; `C = Δ[0]` | `Fun(∅, C) = Δ[0]` and `Fun(B, Δ[0]) = Δ[0]` have all limits | true; universes `C, B : SSet.{max w u}`, class `HasLimitsOfSize.{w, u}` as at the pin | none |
| `isColimit_iff_forall_isColimit_evalAt` | `B = ∅`; `B = Δ[0]`; `K = ∅`, `B = ∂Δ[1]`, `C = Δ[1]` | `B = ∅`: hypothesis vacuous, `Fun(∅, C) = Δ[0]`, unique cocone initial, right side vacuous: true. `B = Δ[0]`: tautology. Last: `Fun(∂Δ[1], Δ[1]) = Δ[1] × Δ[1]`, initial `(0, 0)`, levelwise initial `0, 0` | both conjuncts hold | none |
| `isLeftAdjoint_restriction` | `δ : {0} → Δ[1]`, `D` with final object `∗`; `D = N{y < z₁, y < z₂}`; `D = Δ[0] ⊔ Δ[0]` | `comma δ 1 = ∅`, `comma δ 0 = pt`: hypothesis iff `D` has a final object; right adjoint `X ↦ (X → ∗)`. Second `D`: hypothesis false and no right adjoint (value at `y` would need `B ≥ z₁, z₂`). Third: hypothesis false, adjoint exists | sufficient, not necessary, as the Check of §6.6.3 says | none |
| `relRightKanExtendedFunctors`, `restrictionToPullback`, `relRightKanExtendable` | `P = ⊤`; `P = ⊥` | `⊤`: every `F` passes (`(C_{b/})◁ → D` sends the edge from the cone point to `id_b`'s image, an isomorphism; §5.3.7 (b)); `⊥`: `F` with every `F(b)` `U`-final; `B`: the `G : C → E` each of whose values lifts to a `U`-final object | the README's `Fun′` and `B` in the right form | none |
| `exists_trivialFibration_relRightKanExtendedFunctors` | `P = ⊤`; `P = ⊥`, `E = Δ[0]` | `⊤`: `restrictionToPullback` is an isomorphism and both subcomplexes are everything. `⊥`: `Fun(C, D_fin) → Δ[0]` (if `D` has a final object) or `∅ → ∅`, trivial since `D_fin` is empty or a contractible Kan complex | true | none |
| `hasLimitsOfSize_spaces`, `hasColimitsOfSize_spaces` | `K = ∅`, `∂Δ[1]`, the span `Δ[0] ← ∂Δ[1] → Δ[0]` | final `Δ[0]`, initial `∅`; product `X × Y`; pushout a circle (not the strict pushout `Δ[0]`) | exist; `SSet.spaces.{u} : SSet.{u+1}` and `HasLimitsOfSize.{u, u+1}` match | none |
| `hasLimitsOfSize_catInfty`, `hasColimitsOfSize_catInfty` | cospan `Δ[0] → D ← Δ[0]`; `Δ[0] ← ∂Δ[1] → Δ[1]` | limit: the Kan complex of isomorphisms `x ≅ y`; colimit: `Bℕ` | exist; `SSet.catInfty = SimplicialNerve CatInftyΔ` with cores of function complexes, isomorphic to `QC` (Straightening §3.0.1, §3.1.1, read) | none |
| `IsColimitDiagram` | `K = ∅` | `F : Δ[0] → C` passes iff its vertex is initial | colimit diagram | none |
| `IsCartesianTransformation`, `atVertex` | a degenerate edge `e`; `K = Δ[0]` | degenerate `e`: the square is `γ_x` against identities, a pullback; so only nondegenerate edges constrain. `IsPullbackSquare` at the pin: cone point `σ(0, 0)` over `σ(1, 0) → σ(1, 1) ← σ(0, 1)` | §12.1.1's condition, cone point the source at `x` | none |
| `isColimitDiagram_iff_isCartesianTransformation_spaces` | `K = ∅`, `F = ∅`; `K = B(ℤ/2)`, free action on two points over the trivial action on a point | `∅`: `G → ∅` forces `G = ∅`; both sides true. `B(ℤ/2)`: colimits `Δ[0]` and `B(ℤ/2)`, square `{a, b} → Δ[0]`, `Δ[0] → B(ℤ/2)` a pullback (fiber `ℤ/2`): both sides true; in sets `2 ≠ 1` | true in `𝒮`; transfers to `SSet.spaces` along an isomorphism of simplicial sets | none |

### README targets (148 read; a sample of the rows computed in this pass)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, witnesses | `Δ[1]`, empty diagram; `{1}, {0} → Δ[1]`; `δ : {0} → Δ[1]` | `1` final, `Hom(1, 0) = ∅`; `{1}` final not initial; `K_{/1} = pt`, `K_{1/} = ∅` | as stated | none |
| §1.1.2 Check (orientation) | `C = Δ[1]`, `u = 0` | `C ×⃗_C {0} = {(0, id)}`; `{0} ×⃗_C C` has final `(1, 0 → 1)` over `1`, not a limit | pins the orientation | none |
| §1.3.3 | `K` acyclic with simple `π₁` of size `≥ κ` | `Fun(K, Z) ≃ Z` for `κ`-small `Z` (every homomorphism to a smaller group is trivial) while `K → Δ[0]` is not a weak equivalence | "if" direction fails without smallness of `K`, as stated | none |
| §3.1.1–§3.1.5 | `Δ[1] → Δ[0]`; `{0} → Δ[1]`; `Δ[0] ⊔ Δ[0] → Δ[1]`; poset `{x < y, z < w, x < w, y < w} → [1]` | `1` `U`-final; `0` `U`-final, image not final; `Hom(a, b) = ∅` against a point; transport `x, y ↦ w`, `x` initial in its fiber, no morphism `x → z` | true; the poset map is a cocartesian fibration (least element of the fiber over `1` above `x` is `w`) | none |
| §3.2.3 (c) | `{0} ⊆ Δ[1]` in place of `K ⊆ K◁`, `C = {x < y, x < x′}` | `ev₀` has no lift of `x → x′` at `x < y` | the cone is essential; the cited section does not state it | S02 (a) |
| §6.1.2 (e) | cospan `a → c ← b` localized at `a → c` | at `b`: `K_{b/} = K`, limit of `X_c = X_c ← X_b` is `X_b`; at `c`: `K_{c/} = {a → c}`, limit `X_c` | statement true; the route's inputs do not give it | S01 |
| §7.1.1 (`U`-initial values) | `K = ∅`, `Δ[0]`, `∂Δ[1]` with `U : D → Δ[0]` | initial; `X → Y` with `X` initial is an isomorphism iff `Y` initial; coproduct of two initial objects initial | true | none |
| §8.1.3, §9.1.2 size clauses | `λ = ℵ₁`, `C = ∂Δ[2]`, constant diagram | `ecf(ℵ₁) = ℵ₀`, `C` finite, limit `Fun(∂Δ[2], X)` essentially countable | true; the cited section does not give the bound | S02 (b) |
| §8.3.5 | `C = Δ[0]`, `C′` acyclic with large simple `π₁` | for small `κ` the colimit of the constant diagram in `𝒮_{<κ}` is contractible; for `κ > ∣C′∣` it is `C′` | (3), (4) hold only for weakly contractible `C′` because they quantify over every `κ` | none |
| §12.2.2 | posets with and without finite meets | minimal `x` with meets and top is least; discrete `{a, b}`: `a` weak colimit of `∅`, not initial | statement true; route short of the finite-products case | C01 |

## Dependency check

    depcheck: 35 roadmaps, 148 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The roadmap stands in the merge order directly after
AdjointFunctorsAndLocalizations; the Parts InfinityCategoryFoundations, CartesianFibrations, Straightening and
KanQuillen are new roadmap folders of open pull requests of another author; ModelCategoryTheory, Part ModelCategories
is on main. No roadmap of the list that may not be cited is cited. `additions.json` is `{"additions": []}` and the
README has no gap token and no "must provide" line. The repairs of S01 and S02 add citations of sections that exist
in suppliers already named, so they add no edge.

## Ownership and duplication

Unchanged since round 1, and reread; the two overlaps are put to the human reviewers below. No declaration of `Suggested.lean` has the fully qualified name of a declaration
of a roadmap I can read; the pins prove none of the twelve theorems (the size classes occur in Tau Ceti only in their
defining file).

## Headline theorems and padding

The README names nineteen headline theorems. Ten are stated in whole or in the part the pins can express (§1.1.2 (c),
§2.2.1, §4.1.1, §6.6.3, §6.6.5, §8.1.3, §8.3.1, §9.1.2, §9.2.1, §12.4.3); the module docstring names each of the
others with the missing carrier, and names §5.2.2 and §5.3.1 as owned on main in the form the pins can express.
Nothing is padding: no theorem of the file follows from another or from one library lemma (`hasLimitsOfSize_ihom`
is not a consequence of the levelwise criterion, which is stated for colimits), and each of the ten definitions has a
real body and is used by a stated headline. No `set_option`, no `lemma`, no sorry'd data, no `#` command.

## Supplier citations

The table has one row for each supplier section named in a *Needs:* line (460 rows, 148 labels). "found": the
section exists under that id in the supplier as it is now (on main for Part ModelCategories; at the heads of the open
pull requests for the others). "states what is used?": the section's statement, read at least at its opening
sentences, covers the use made of it in the citing label; the three "no" rows are S02 (a) and (b). S01 and S02 (c)
concern sections that are not cited and so have no row: AdjointFunctorsAndLocalizations §11.1.3 (needed by §6.1.2 and
§9.2.4) and Straightening §4.2.4 (needed by §8.1.2); both exist and state what is needed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1.1 | InfinityCategoryFoundations §7.2 | yes | yes |  |
| §1.1.1 | InfinityCategoryFoundations §7.3 | yes | yes |  |
| §1.1.1 | InfinityCategoryFoundations §10.1 | yes | yes |  |
| §1.1.1 | InfinityCategoryFoundations §10.4.6 | yes | yes |  |
| §1.1.1 | InfinityCategoryFoundations §10.4.8 | yes | yes |  |
| §1.1.1 | InfinityCategoryFoundations §12.1 | yes | yes |  |
| §1.1.2 | InfinityCategoryFoundations §10.2.1 | yes | yes |  |
| §1.1.2 | InfinityCategoryFoundations §10.3.1 | yes | yes |  |
| §1.1.2 | InfinityCategoryFoundations §10.3.6 | yes | yes |  |
| §1.1.2 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §1.1.2 | InfinityCategoryFoundations §11.3.1 | yes | yes |  |
| §1.1.2 | InfinityCategoryFoundations §11.3.6 | yes | yes |  |
| §1.1.3 | InfinityCategoryFoundations §11.3.9 | yes | yes |  |
| §1.1.4 | InfinityCategoryFoundations §5.6.4 | yes | yes |  |
| §1.1.4 | InfinityCategoryFoundations §7.3 | yes | yes |  |
| §1.1.4 | CartesianFibrations §2.2.6 | yes | yes |  |
| §1.1.5 | InfinityCategoryFoundations §7.2 | yes | yes |  |
| §1.1.5 | InfinityCategoryFoundations §10.1 | yes | yes |  |
| §1.1.6 | InfinityCategoryFoundations §11.2.1 | yes | yes |  |
| §1.1.6 | InfinityCategoryFoundations §11.2.3 | yes | yes |  |
| §1.1.6 | InfinityCategoryFoundations §11.2.7 | yes | yes |  |
| §1.1.6 | InfinityCategoryFoundations §11.2.8 | yes | yes |  |
| §1.2.1 | InfinityCategoryFoundations §6.1 | yes | yes |  |
| §1.2.1 | InfinityCategoryFoundations §7.7 | yes | yes |  |
| §1.2.1 | InfinityCategoryFoundations §10.3.3 | yes | yes |  |
| §1.2.1 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §1.2.2 | AdjointFunctorsAndLocalizations §2.1.2 | yes | yes |  |
| §1.2.2 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes |  |
| §1.2.2 | AdjointFunctorsAndLocalizations §6.1.1 | yes | yes |  |
| §1.2.2 | AdjointFunctorsAndLocalizations §6.1.2 | yes | yes |  |
| §1.3.1 | InfinityCategoryFoundations §10.4.1 | yes | yes |  |
| §1.3.1 | InfinityCategoryFoundations §10.4.6 | yes | yes |  |
| §1.3.2 | InfinityCategoryFoundations §1.1 | yes | yes |  |
| §1.3.2 | InfinityCategoryFoundations §7.7 | yes | yes |  |
| §1.3.2 | InfinityCategoryFoundations §10.5.2 | yes | yes |  |
| §1.3.2 | InfinityCategoryFoundations §10.5.6 | yes | yes |  |
| §1.3.2 | InfinityCategoryFoundations §10.5.7 | yes | yes |  |
| §1.3.2 | Straightening §3.1.1 | yes | yes |  |
| §1.3.2 | Straightening §3.1.2 | yes | yes |  |
| §1.3.2 | Straightening §3.1.4 | yes | yes |  |
| §1.3.3 | InfinityCategoryFoundations §14.1 | yes | yes |  |
| §1.3.3 | InfinityCategoryFoundations §14.2 | yes | yes |  |
| §1.3.3 | Straightening §3.1.6 | yes | yes |  |
| §1.3.4 | InfinityCategoryFoundations §11.3.20 | yes | yes |  |
| §1.3.4 | InfinityCategoryFoundations §14.3 | yes | yes |  |
| §1.3.5 | InfinityCategoryFoundations §10.5.8 | yes | yes |  |
| §2.1.2 | InfinityCategoryFoundations §7.3 | yes | yes |  |
| §2.1.2 | InfinityCategoryFoundations §7.7 | yes | yes |  |
| §2.1.2 | InfinityCategoryFoundations §10.1.5 | yes | yes |  |
| §2.1.3 | InfinityCategoryFoundations §12.1 | yes | yes |  |
| §2.1.4 | InfinityCategoryFoundations §3.1 | yes | yes |  |
| §2.1.4 | InfinityCategoryFoundations §5.6.6 | yes | yes |  |
| §2.1.4 | InfinityCategoryFoundations §11.2.8 | yes | yes |  |
| §2.1.4 | InfinityCategoryFoundations §11.2.10 | yes | yes |  |
| §2.1.4 | InfinityCategoryFoundations §11.2.16 | yes | yes |  |
| §2.1.4 | InfinityCategoryFoundations §11.3.6 | yes | yes |  |
| §2.1.4 | InfinityCategoryFoundations §11.3.16 | yes | yes |  |
| §2.1.4 | InfinityCategoryFoundations §11.3.21 | yes | yes |  |
| §2.1.5 | InfinityCategoryFoundations §12.1 | yes | yes |  |
| §2.2.1 | InfinityCategoryFoundations §11.3.1 | yes | yes |  |
| §2.2.1 | AdjointFunctorsAndLocalizations §2.1.2 | yes | yes |  |
| §2.2.1 | AdjointFunctorsAndLocalizations §2.2.1 | yes | yes |  |
| §2.2.1 | AdjointFunctorsAndLocalizations §3.1.1 | yes | yes |  |
| §2.2.1 | AdjointFunctorsAndLocalizations §6.1.4 | yes | yes |  |
| §2.2.3 | InfinityCategoryFoundations §5.6.4 | yes | yes |  |
| §2.2.3 | InfinityCategoryFoundations §5.6.8 | yes | yes |  |
| §2.2.4 | InfinityCategoryFoundations §11.3.9 | yes | yes |  |
| §2.2.4 | AdjointFunctorsAndLocalizations §4.1.2 | yes | yes |  |
| §2.2.4 | AdjointFunctorsAndLocalizations §4.1.4 | yes | yes |  |
| §2.2.4 | AdjointFunctorsAndLocalizations §4.2.4 | yes | yes |  |
| §3.1.1 | InfinityCategoryFoundations §10.1 | yes | yes |  |
| §3.1.1 | InfinityCategoryFoundations §10.1.5 | yes | yes |  |
| §3.1.1 | InfinityCategoryFoundations §12.1 | yes | yes |  |
| §3.1.2 | InfinityCategoryFoundations §10.4.8 | yes | yes |  |
| §3.1.3 | InfinityCategoryFoundations §7.1 | yes | yes |  |
| §3.1.3 | InfinityCategoryFoundations §12.3.1 | yes | yes |  |
| §3.1.3 | AdjointFunctorsAndLocalizations §4.1.2 | yes | yes |  |
| §3.1.3 | AdjointFunctorsAndLocalizations §4.2.4 | yes | yes |  |
| §3.1.3 | AdjointFunctorsAndLocalizations §9.1.2 | yes | yes |  |
| §3.1.4 | InfinityCategoryFoundations §5.6.4 | yes | yes |  |
| §3.1.4 | InfinityCategoryFoundations §7.3 | yes | yes |  |
| §3.1.4 | InfinityCategoryFoundations §10.4.2 | yes | yes |  |
| §3.1.4 | CartesianFibrations §2.2.6 | yes | yes |  |
| §3.1.5 | CartesianFibrations §1.2.1 | yes | yes |  |
| §3.1.5 | CartesianFibrations §1.3.1 | yes | yes |  |
| §3.1.5 | CartesianFibrations §3.1 | yes | yes |  |
| §3.2.1 | InfinityCategoryFoundations §5.5 | yes | yes |  |
| §3.2.1 | InfinityCategoryFoundations §5.6.4 | yes | yes |  |
| §3.2.1 | InfinityCategoryFoundations §7.3 | yes | yes |  |
| §3.2.3 | InfinityCategoryFoundations §10.1.1 | yes | yes |  |
| §3.2.3 | CartesianFibrations §1.4 | yes | no | §1.4 is exponentiation `Fun(B, X) → Fun(B, S)`; the relative restriction from a cone is §7.4.4 (S02) |
| §3.2.4 | InfinityCategoryFoundations §5.2 | yes | yes |  |
| §3.2.5 | InfinityCategoryFoundations §2.1 | yes | yes |  |
| §3.2.5 | InfinityCategoryFoundations §5.6.4 | yes | yes |  |
| §3.2.5 | InfinityCategoryFoundations §10.1.11 | yes | yes |  |
| §3.2.5 | InfinityCategoryFoundations §10.4.3 | yes | yes |  |
| §3.2.5 | CartesianFibrations §2.2.6 | yes | yes |  |
| §3.3.1 | InfinityCategoryFoundations §5.6.8 | yes | yes |  |
| §3.3.1 | CartesianFibrations §1.1.1 | yes | yes |  |
| §3.3.1 | CartesianFibrations §1.1.2 | yes | yes |  |
| §3.3.3 | InfinityCategoryFoundations §8.2 | yes | yes |  |
| §3.3.4 | CartesianFibrations §1.2.12 | yes | yes |  |
| §3.3.4 | CartesianFibrations §2.1.1 | yes | yes |  |
| §3.3.4 | CartesianFibrations §3.1 | yes | yes |  |
| §3.3.5 | CartesianFibrations §1.3.1 | yes | yes |  |
| §3.3.5 | CartesianFibrations §1.3.3 | yes | yes |  |
| §4.1.2 | InfinityCategoryFoundations §5.5.1 | yes | yes |  |
| §4.1.2 | InfinityCategoryFoundations §5.6.2 | yes | yes |  |
| §4.1.2 | InfinityCategoryFoundations §6.1 | yes | yes |  |
| §4.1.4 | InfinityCategoryFoundations §5.5.11 | yes | yes |  |
| §4.2.1 | InfinityCategoryFoundations §10.3.1 | yes | yes |  |
| §4.2.1 | InfinityCategoryFoundations §10.3.2 | yes | yes |  |
| §4.2.2 | InfinityCategoryFoundations §8.2.1 | yes | yes |  |
| §4.2.2 | InfinityCategoryFoundations §8.2.2 | yes | yes |  |
| §4.2.2 | InfinityCategoryFoundations §8.2.4 | yes | yes |  |
| §4.2.2 | InfinityCategoryFoundations §8.3.7 | yes | yes |  |
| §4.3.2 | CartesianFibrations §2.1.1 | yes | yes |  |
| §4.3.2 | CartesianFibrations §3.1 | yes | yes |  |
| §5.1.1 | InfinityCategoryFoundations §9.3.1 | yes | yes |  |
| §5.1.1 | InfinityCategoryFoundations §9.3.2 | yes | yes |  |
| §5.1.1 | InfinityCategoryFoundations §9.3.3 | yes | yes |  |
| §5.1.1 | InfinityCategoryFoundations §9.3.5 | yes | yes |  |
| §5.1.1 | InfinityCategoryFoundations §9.3.6 | yes | yes |  |
| §5.1.1 | InfinityCategoryFoundations §9.5.5 | yes | yes |  |
| §5.1.1 | InfinityCategoryFoundations §11.3.14 | yes | yes |  |
| §5.1.2 | InfinityCategoryFoundations §1.1 | yes | yes |  |
| §5.1.2 | InfinityCategoryFoundations §5.3 | yes | yes |  |
| §5.1.2 | InfinityCategoryFoundations §8.2.23 | yes | yes |  |
| §5.1.2 | InfinityCategoryFoundations §8.2.31 | yes | yes |  |
| §5.1.2 | InfinityCategoryFoundations §9.3.2 | yes | yes |  |
| §5.1.2 | InfinityCategoryFoundations §9.3.6 | yes | yes |  |
| §5.1.2 | InfinityCategoryFoundations §9.5.5 | yes | yes |  |
| §5.1.2 | InfinityCategoryFoundations §7.4 | yes | yes |  |
| §5.1.3 | AdjointFunctorsAndLocalizations §8.1.2 | yes | yes |  |
| §5.1.3 | AdjointFunctorsAndLocalizations §8.1.3 | yes | yes |  |
| §5.1.3 | AdjointFunctorsAndLocalizations §12.1.1 | yes | yes |  |
| §5.1.3 | AdjointFunctorsAndLocalizations §13.2.4 | yes | yes |  |
| §5.2.1 | InfinityCategoryFoundations §8.2.23 | yes | yes |  |
| §5.2.1 | InfinityCategoryFoundations §8.2.24 | yes | yes |  |
| §5.2.1 | InfinityCategoryFoundations §9.3.4 | yes | yes |  |
| §5.2.1 | InfinityCategoryFoundations §9.6 | yes | yes |  |
| §5.2.1 | InfinityCategoryFoundations §10.2.2 | yes | yes |  |
| §5.2.1 | InfinityCategoryFoundations §10.2.4 | yes | yes |  |
| §5.2.2 | InfinityCategoryFoundations §8.2.25 | yes | yes |  |
| §5.2.2 | InfinityCategoryFoundations §10.3.3 | yes | yes |  |
| §5.2.3 | InfinityCategoryFoundations §8.2.31 | yes | yes |  |
| §5.2.4 | CartesianFibrations §1.1.1 | yes | yes |  |
| §5.3.1 | InfinityCategoryFoundations §9.3.4 | yes | yes |  |
| §5.3.1 | InfinityCategoryFoundations §9.6 | yes | yes |  |
| §5.3.1 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §5.3.3 | InfinityCategoryFoundations §11.3.15 | yes | yes |  |
| §5.3.3 | AdjointFunctorsAndLocalizations §4.2.4 | yes | yes |  |
| §5.3.3 | AdjointFunctorsAndLocalizations §6.1.3 | yes | yes |  |
| §5.3.4 | InfinityCategoryFoundations §11.3.14 | yes | yes |  |
| §5.3.4 | CartesianFibrations §1.3.1 | yes | yes |  |
| §5.3.4 | CartesianFibrations §4.3.2 | yes | yes |  |
| §5.3.4 | CartesianFibrations §4.3.9 | yes | yes |  |
| §5.3.4 | CartesianFibrations §6.1.1 | yes | yes |  |
| §5.3.4 | CartesianFibrations §6.1.2 | yes | yes |  |
| §5.3.5 | InfinityCategoryFoundations §9.3.6 | yes | yes |  |
| §5.3.5 | InfinityCategoryFoundations §9.5.5 | yes | yes |  |
| §5.3.6 | CartesianFibrations §1.3.1 | yes | yes |  |
| §6.1.1 | InfinityCategoryFoundations §10.3.6 | yes | yes |  |
| §6.1.1 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §6.1.1 | InfinityCategoryFoundations §12.1 | yes | yes |  |
| §6.1.2 | InfinityCategoryFoundations §10.3.3 | yes | yes |  |
| §6.1.2 | InfinityCategoryFoundations §12.1 | yes | yes |  |
| §6.2.1 | InfinityCategoryFoundations §5.5.12 | yes | yes |  |
| §6.2.1 | InfinityCategoryFoundations §5.5.17 | yes | yes |  |
| §6.2.2 | InfinityCategoryFoundations §7.2 | yes | yes |  |
| §6.2.2 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §6.2.3 | CartesianFibrations §3.1 | yes | yes |  |
| §6.2.3 | CartesianFibrations §3.2 | yes | yes |  |
| §6.3.2 | CartesianFibrations §1.1.1 | yes | yes |  |
| §6.3.2 | AdjointFunctorsAndLocalizations §4.1.2 | yes | yes |  |
| §6.3.2 | AdjointFunctorsAndLocalizations §4.2.4 | yes | yes |  |
| §6.3.2 | AdjointFunctorsAndLocalizations §6.1.3 | yes | yes |  |
| §6.3.3 | InfinityCategoryFoundations §10.3.10 | yes | yes |  |
| §6.4.1 | CartesianFibrations §3.2 | yes | yes |  |
| §6.4.2 | InfinityCategoryFoundations §7.1 | yes | yes |  |
| §6.4.2 | CartesianFibrations §3.2 | yes | yes |  |
| §6.5.1 | InfinityCategoryFoundations §10.3.1 | yes | yes |  |
| §6.5.1 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §6.5.1 | CartesianFibrations §3.2 | yes | yes |  |
| §6.5.1 | CartesianFibrations §7.4 | yes | yes |  |
| §6.5.2 | InfinityCategoryFoundations §7.6 | yes | yes |  |
| §6.5.3 | CartesianFibrations §4.2.1 | yes | yes |  |
| §6.5.3 | CartesianFibrations §6.1.1 | yes | yes |  |
| §6.5.4 | CartesianFibrations §1.3.1 | yes | yes |  |
| §6.6.1 | InfinityCategoryFoundations §2.1 | yes | yes |  |
| §6.6.1 | InfinityCategoryFoundations §10.1.8 | yes | yes |  |
| §6.6.1 | InfinityCategoryFoundations §10.1.9 | yes | yes |  |
| §6.6.2 | InfinityCategoryFoundations §10.1 | yes | yes |  |
| §6.6.2 | InfinityCategoryFoundations §10.4.8 | yes | yes |  |
| §6.6.3 | AdjointFunctorsAndLocalizations §2.1.2 | yes | yes |  |
| §6.6.3 | AdjointFunctorsAndLocalizations §2.2.1 | yes | yes |  |
| §6.6.3 | AdjointFunctorsAndLocalizations §6.1.1 | yes | yes |  |
| §6.6.3 | AdjointFunctorsAndLocalizations §6.1.2 | yes | yes |  |
| §6.6.5 | InfinityCategoryFoundations §7.2 | yes | yes |  |
| §6.6.5 | InfinityCategoryFoundations §7.3 | yes | yes |  |
| §6.6.5 | InfinityCategoryFoundations §8.3.4 | yes | yes |  |
| §7.1.1 | InfinityCategoryFoundations §2.1 | yes | yes |  |
| §7.1.3 | InfinityCategoryFoundations §7.6 | yes | yes |  |
| §7.1.5 | InfinityCategoryFoundations §2.1 | yes | yes |  |
| §7.1.5 | InfinityCategoryFoundations §5.6.4 | yes | yes |  |
| §7.1.5 | InfinityCategoryFoundations §7.6 | yes | yes |  |
| §7.1.5 | InfinityCategoryFoundations §10.4.3 | yes | yes |  |
| §7.1.5 | CartesianFibrations §2.2.6 | yes | yes |  |
| §7.1.7 | CartesianFibrations §3.2 | yes | yes |  |
| §7.2.1 | InfinityCategoryFoundations §8.3.10 | yes | yes |  |
| §7.2.1 | InfinityCategoryFoundations §8.3.11 | yes | yes |  |
| §7.2.1 | InfinityCategoryFoundations §8.3.12 | yes | yes |  |
| §7.2.1 | InfinityCategoryFoundations §8.3.13 | yes | yes |  |
| §7.3.1 | CartesianFibrations §1.3.1 | yes | yes |  |
| §7.3.1 | CartesianFibrations §3.1 | yes | yes |  |
| §7.3.2 | CartesianFibrations §1.2.1 | yes | yes |  |
| §8.1.1 | InfinityCategoryFoundations §1.1 | yes | yes |  |
| §8.1.1 | InfinityCategoryFoundations §10.1.1 | yes | yes |  |
| §8.1.1 | InfinityCategoryFoundations §11.2.5 | yes | yes |  |
| §8.1.1 | InfinityCategoryFoundations §14.2 | yes | yes |  |
| §8.1.1 | Straightening §3.1.4 | yes | yes |  |
| §8.1.1 | Straightening §3.1.6 | yes | yes |  |
| §8.1.2 | InfinityCategoryFoundations §10.3.1 | yes | yes |  |
| §8.1.2 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §8.1.2 | CartesianFibrations §2.2.6 | yes | yes |  |
| §8.1.2 | CartesianFibrations §4.2.11 | yes | yes |  |
| §8.1.2 | CartesianFibrations §4.2.19 | yes | yes |  |
| §8.1.2 | Straightening §4.1.5 | yes | yes |  |
| §8.1.2 | Straightening §4.2.1 | yes | yes |  |
| §8.1.2 | Straightening §4.3.12 | yes | yes |  |
| §8.1.3 | InfinityCategoryFoundations §5.4 | yes | yes |  |
| §8.1.3 | InfinityCategoryFoundations §14.0.3 | yes | yes |  |
| §8.1.3 | InfinityCategoryFoundations §14.2 | yes | yes |  |
| §8.1.3 | InfinityCategoryFoundations §14.4 | yes | yes |  |
| §8.1.3 | CartesianFibrations §2.1.10 | yes | no | §2.1.10 is the total space over a regular cardinal; the section spaces are §7.5.9 (S02) |
| §8.1.3 | Straightening §3.0.1 | yes | yes |  |
| §8.1.3 | Straightening §4.1.5 | yes | yes |  |
| §8.1.4 | Straightening §4.3.12 | yes | yes |  |
| §8.1.5 | InfinityCategoryFoundations §14.3 | yes | yes |  |
| §8.1.5 | Straightening §5.7.1 | yes | yes |  |
| §8.1.5 | Straightening §5.7.9 | yes | yes |  |
| §8.1.5 | AdjointFunctorsAndLocalizations §9.2.1 | yes | yes |  |
| §8.2.1 | InfinityCategoryFoundations §5.4 | yes | yes |  |
| §8.2.2 | Straightening §4.1.1 | yes | yes |  |
| §8.2.2 | Straightening §4.3.12 | yes | yes |  |
| §8.3.1 | InfinityCategoryFoundations §7.7.3 | yes | yes |  |
| §8.3.1 | CartesianFibrations §4.2.11 | yes | yes |  |
| §8.3.1 | CartesianFibrations §6.3.2 | yes | yes |  |
| §8.3.1 | CartesianFibrations §6.3.4 | yes | yes |  |
| §8.3.1 | Straightening §3.0.1 | yes | yes |  |
| §8.3.2 | InfinityCategoryFoundations §14.1 | yes | yes |  |
| §8.3.2 | InfinityCategoryFoundations §14.2 | yes | yes |  |
| §8.3.2 | CartesianFibrations §7.5.8 | yes | yes |  |
| §8.3.3 | InfinityCategoryFoundations §7.3.3 | yes | yes |  |
| §8.3.3 | InfinityCategoryFoundations §8.2.6 | yes | yes |  |
| §8.3.3 | InfinityCategoryFoundations §8.2.14 | yes | yes |  |
| §8.3.3 | InfinityCategoryFoundations §10.3.2 | yes | yes |  |
| §8.3.3 | InfinityCategoryFoundations §14.1 | yes | yes |  |
| §8.3.3 | InfinityCategoryFoundations §14.2 | yes | yes |  |
| §8.3.3 | CartesianFibrations §6.3.1 | yes | yes |  |
| §8.3.3 | CartesianFibrations §6.3.2 | yes | yes |  |
| §8.3.3 | CartesianFibrations §6.3.4 | yes | yes |  |
| §8.3.3 | CartesianFibrations §7.5.8 | yes | yes |  |
| §8.3.4 | Straightening §3.1.4 | yes | yes |  |
| §8.3.4 | AdjointFunctorsAndLocalizations §4.4.1 | yes | yes |  |
| §8.3.5 | InfinityCategoryFoundations §11.3.15 | yes | yes |  |
| §8.3.5 | InfinityCategoryFoundations §14.0.3 | yes | yes |  |
| §8.3.5 | Straightening §5.7.9 | yes | yes |  |
| §9.1.1 | CartesianFibrations §4.1 | yes | yes |  |
| §9.1.1 | Straightening §3.1.6 | yes | yes |  |
| §9.1.1 | Straightening §4.2.6 | yes | yes |  |
| §9.1.1 | Straightening §4.2.7 | yes | yes |  |
| §9.1.1 | Straightening §4.3.8 | yes | yes |  |
| §9.1.1 | Straightening §4.3.13 | yes | yes |  |
| §9.1.1 | Straightening §5.7.5 | yes | yes |  |
| §9.1.1 | Straightening §5.8.1 | yes | yes |  |
| §9.1.2 | InfinityCategoryFoundations §14.0.3 | yes | yes |  |
| §9.1.2 | CartesianFibrations §2.1.10 | yes | no | as for §8.1.3 (S02) |
| §9.1.2 | CartesianFibrations §6.1.4 | yes | yes |  |
| §9.1.2 | CartesianFibrations §6.1.8 | yes | yes |  |
| §9.1.2 | Straightening §3.0.1 | yes | yes |  |
| §9.1.2 | Straightening §3.1.1 | yes | yes |  |
| §9.1.2 | Straightening §3.1.2 | yes | yes |  |
| §9.1.2 | Straightening §3.1.6 | yes | yes |  |
| §9.1.2 | Straightening §4.1.1 | yes | yes |  |
| §9.1.2 | Straightening §4.2.1 | yes | yes |  |
| §9.1.2 | Straightening §4.3.11 | yes | yes |  |
| §9.1.4 | Straightening §7.2.6 | yes | yes |  |
| §9.1.4 | Straightening §7.2.7 | yes | yes |  |
| §9.1.4 | Straightening §7.2.8 | yes | yes |  |
| §9.1.4 | Straightening §7.3.1 | yes | yes |  |
| §9.1.4 | Straightening §7.3.3 | yes | yes |  |
| §9.2.1 | CartesianFibrations §4.2.11 | yes | yes |  |
| §9.2.1 | Straightening §3.0.1 | yes | yes |  |
| §9.2.1 | Straightening §4.1.1 | yes | yes |  |
| §9.2.1 | Straightening §4.2.4 | yes | yes |  |
| §9.2.2 | CartesianFibrations §1.3.1 | yes | yes |  |
| §9.2.2 | CartesianFibrations §1.3.18 | yes | yes |  |
| §9.2.2 | CartesianFibrations §3.2 | yes | yes |  |
| §9.2.3 | InfinityCategoryFoundations §5.2 | yes | yes |  |
| §9.2.3 | InfinityCategoryFoundations §10.4.10 | yes | yes |  |
| §9.2.3 | InfinityCategoryFoundations §11.3.1 | yes | yes |  |
| §9.2.3 | CartesianFibrations §1.2.1 | yes | yes |  |
| §9.2.3 | CartesianFibrations §6.2.6 | yes | yes |  |
| §9.2.3 | CartesianFibrations §6.3.1 | yes | yes |  |
| §9.2.3 | CartesianFibrations §6.3.5 | yes | yes |  |
| §9.2.3 | Straightening §3.1.2 | yes | yes |  |
| §9.2.3 | Straightening §4.3.8 | yes | yes |  |
| §9.2.3 | Straightening §4.3.13 | yes | yes |  |
| §9.2.3 | AdjointFunctorsAndLocalizations §8.1.2 | yes | yes |  |
| §9.2.3 | AdjointFunctorsAndLocalizations §8.1.3 | yes | yes |  |
| §9.2.3 | AdjointFunctorsAndLocalizations §8.1.5 | yes | yes |  |
| §9.2.3 | AdjointFunctorsAndLocalizations §11.1.4 | yes | yes |  |
| §9.2.5 | Straightening §3.1.6 | yes | yes |  |
| §9.2.5 | AdjointFunctorsAndLocalizations §8.2.7 | yes | yes |  |
| §10.1.1 | InfinityCategoryFoundations §5.4 | yes | yes |  |
| §10.1.1 | CartesianFibrations §4.2.11 | yes | yes |  |
| §10.1.1 | CartesianFibrations §4.2.14 | yes | yes |  |
| §10.1.1 | CartesianFibrations §4.2.16 | yes | yes |  |
| §10.1.1 | CartesianFibrations §4.2.17 | yes | yes |  |
| §10.1.2 | CartesianFibrations §4.2.19 | yes | yes |  |
| §10.1.2 | Straightening §4.2.4 | yes | yes |  |
| §10.1.3 | InfinityCategoryFoundations §8.3.1 | yes | yes |  |
| §10.1.3 | InfinityCategoryFoundations §8.3.4 | yes | yes |  |
| §10.1.3 | InfinityCategoryFoundations §8.3.6 | yes | yes |  |
| §10.1.3 | CartesianFibrations §4.1 | yes | yes |  |
| §10.1.3 | CartesianFibrations §4.3.2 | yes | yes |  |
| §10.1.3 | CartesianFibrations §4.3.10 | yes | yes |  |
| §10.1.4 | InfinityCategoryFoundations §8.2.2 | yes | yes |  |
| §10.1.4 | InfinityCategoryFoundations §8.2.4 | yes | yes |  |
| §10.1.4 | Straightening §3.1.2 | yes | yes |  |
| §10.2.1 | CartesianFibrations §4.2.1 | yes | yes |  |
| §10.2.1 | CartesianFibrations §4.2.3 | yes | yes |  |
| §10.2.1 | CartesianFibrations §4.3.10 | yes | yes |  |
| §10.2.2 | CartesianFibrations §4.3.1 | yes | yes |  |
| §10.2.2 | CartesianFibrations §4.3.10 | yes | yes |  |
| §10.2.2 | AdjointFunctorsAndLocalizations §8.1.3 | yes | yes |  |
| §10.2.3 | InfinityCategoryFoundations §7.6.1 | yes | yes |  |
| §10.2.3 | CartesianFibrations §4.2.1 | yes | yes |  |
| §10.2.3 | CartesianFibrations §4.2.3 | yes | yes |  |
| §10.2.3 | CartesianFibrations §4.2.4 | yes | yes |  |
| §10.2.3 | CartesianFibrations §4.2.8 | yes | yes |  |
| §10.2.3 | CartesianFibrations §4.2.9 | yes | yes |  |
| §10.2.3 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes | yes |  |
| §10.2.3 | ModelCategoryTheory, Part ModelCategories §6.1.4 | yes | yes |  |
| §10.2.3 | ModelCategoryTheory, Part KanQuillen §1.2.1 | yes | yes |  |
| §10.2.3 | ModelCategoryTheory, Part KanQuillen §1.2.2 | yes | yes |  |
| §10.3.1 | InfinityCategoryFoundations §7.6.1 | yes | yes |  |
| §10.3.1 | InfinityCategoryFoundations §7.7 | yes | yes |  |
| §10.3.1 | InfinityCategoryFoundations §8.3.2 | yes | yes |  |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §3.1.1 | yes | yes |  |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §3.1.4 | yes | yes |  |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes | yes |  |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §6.1.4 | yes | yes |  |
| §10.3.1 | ModelCategoryTheory, Part KanQuillen §1.2.1 | yes | yes |  |
| §11.1.1 | InfinityCategoryFoundations §10.1.1 | yes | yes |  |
| §11.1.1 | InfinityCategoryFoundations §10.4.7 | yes | yes |  |
| §11.1.1 | InfinityCategoryFoundations §10.5.6 | yes | yes |  |
| §11.1.1 | Straightening §3.1.2 | yes | yes |  |
| §11.2.1 | InfinityCategoryFoundations §2.1 | yes | yes |  |
| §11.2.1 | InfinityCategoryFoundations §2.2 | yes | yes |  |
| §11.2.2 | InfinityCategoryFoundations §6.1 | yes | yes |  |
| §11.2.2 | InfinityCategoryFoundations §8.2.24 | yes | yes |  |
| §11.2.2 | InfinityCategoryFoundations §8.2.31 | yes | yes |  |
| §11.2.2 | InfinityCategoryFoundations §10.3.11 | yes | yes |  |
| §11.2.3 | InfinityCategoryFoundations §5.6.6 | yes | yes |  |
| §11.2.3 | InfinityCategoryFoundations §10.3.1 | yes | yes |  |
| §11.2.3 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §11.2.3 | CartesianFibrations §1.3.3 | yes | yes |  |
| §11.2.3 | CartesianFibrations §2.1.1 | yes | yes |  |
| §11.2.3 | CartesianFibrations §7.4.3 | yes | yes |  |
| §11.2.3 | CartesianFibrations §7.4.4 | yes | yes |  |
| §11.2.3 | CartesianFibrations §7.4.5 | yes | yes |  |
| §11.2.3 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes |  |
| §11.2.3 | AdjointFunctorsAndLocalizations §2.2.3 | yes | yes |  |
| §11.2.3 | AdjointFunctorsAndLocalizations §5.1.2 | yes | yes |  |
| §11.2.3 | AdjointFunctorsAndLocalizations §5.2.1 | yes | yes |  |
| §11.3.1 | InfinityCategoryFoundations §2.1 | yes | yes |  |
| §11.4.1 | InfinityCategoryFoundations §1.1 | yes | yes |  |
| §11.4.1 | InfinityCategoryFoundations §7.6.3 | yes | yes |  |
| §11.4.1 | InfinityCategoryFoundations §7.7.3 | yes | yes |  |
| §11.4.1 | InfinityCategoryFoundations §8.2.1 | yes | yes |  |
| §11.4.1 | InfinityCategoryFoundations §8.3.3 | yes | yes |  |
| §11.4.1 | InfinityCategoryFoundations §8.3.7 | yes | yes |  |
| §11.4.1 | InfinityCategoryFoundations §13.3.7 | yes | yes |  |
| §11.5.1 | InfinityCategoryFoundations §8.2.31 | yes | yes |  |
| §11.5.1 | InfinityCategoryFoundations §14.1 | yes | yes |  |
| §12.2.1 | InfinityCategoryFoundations §10.3.1 | yes | yes |  |
| §12.2.1 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §12.2.1 | CartesianFibrations §1.3.1 | yes | yes |  |
| §12.2.1 | CartesianFibrations §1.3.13 | yes | yes |  |
| §12.2.2 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §12.2.3 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §12.3.1 | AdjointFunctorsAndLocalizations §2.1.2 | yes | yes |  |
| §12.3.1 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes |  |
| §12.3.1 | AdjointFunctorsAndLocalizations §2.2.3 | yes | yes |  |
| §12.3.1 | AdjointFunctorsAndLocalizations §6.1.1 | yes | yes |  |
| §12.3.1 | AdjointFunctorsAndLocalizations §6.1.4 | yes | yes |  |
| §12.3.3 | InfinityCategoryFoundations §11.3.25 | yes | yes |  |
| §12.3.3 | Straightening §5.8.3 | yes | yes |  |
| §12.3.4 | InfinityCategoryFoundations §14.0.3 | yes | yes |  |
| §12.3.4 | Straightening §3.1.6 | yes | yes |  |
| §12.4.1 | InfinityCategoryFoundations §1.1 | yes | yes |  |
| §12.4.1 | InfinityCategoryFoundations §5.3 | yes | yes |  |
| §12.4.1 | InfinityCategoryFoundations §7.1 | yes | yes |  |
| §12.4.1 | ModelCategoryTheory, Part KanQuillen §2.3.1 | yes | yes |  |
| §12.4.1 | ModelCategoryTheory, Part KanQuillen §2.3.3 | yes | yes |  |
| §12.4.2 | InfinityCategoryFoundations §2.1 | yes | yes |  |
| §12.4.2 | InfinityCategoryFoundations §5.4 | yes | yes |  |
| §12.4.4 | InfinityCategoryFoundations §2.2.18 | yes | yes |  |
| §12.4.4 | InfinityCategoryFoundations §2.2.19 | yes | yes |  |
| §12.4.4 | Straightening §4.2.4 | yes | yes |  |
| §12.4.4 | Straightening §5.8.3 | yes | yes |  |
| §13.1.1 | InfinityCategoryFoundations §5.1 | yes | yes |  |
| §13.1.1 | InfinityCategoryFoundations §10.3.9 | yes | yes |  |
| §13.1.1 | CartesianFibrations §6.3.5 | yes | yes |  |
| §13.1.1 | Straightening §6.4.6 | yes | yes |  |
| §13.1.1 | Straightening §6.5.2 | yes | yes |  |
| §13.1.1 | Straightening §6.4.4 | yes | yes |  |
| §13.1.1 | Straightening §6.4.6 | yes | yes |  |
| §13.1.1 | Straightening §6.7.4 | yes | yes |  |
| §13.1.2 | CartesianFibrations §1.2.4 | yes | yes |  |
| §13.1.2 | CartesianFibrations §1.3.1 | yes | yes |  |
| §13.1.2 | Straightening §6.4.6 | yes | yes |  |
| §13.1.2 | Straightening §6.5.2 | yes | yes |  |
| §13.1.2 | Straightening §6.5.6 | yes | yes |  |
| §13.1.2 | Straightening §6.5.3 | yes | yes |  |
| §13.1.3 | InfinityCategoryFoundations §12.1 | yes | yes |  |
| §13.1.3 | InfinityCategoryFoundations §12.3.1 | yes | yes |  |
| §13.1.3 | Straightening §6.2.2 | yes | yes |  |
| §13.1.3 | Straightening §6.7.2 | yes | yes |  |
| §13.1.3 | Straightening §6.7.3 | yes | yes |  |
| §13.2.1 | InfinityCategoryFoundations §8.2.14 | yes | yes |  |
| §13.2.1 | InfinityCategoryFoundations §7.2 | yes | yes |  |
| §13.2.1 | CartesianFibrations §1.3.3 | yes | yes |  |
| §13.2.1 | Straightening §6.7.3 | yes | yes |  |
| §13.2.1 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes |  |
| §13.2.1 | AdjointFunctorsAndLocalizations §2.2.4 | yes | yes |  |
| §13.2.2 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes |  |
| §13.2.2 | AdjointFunctorsAndLocalizations §2.2.3 | yes | yes |  |
| §13.3.1 | Straightening §4.1.1 | yes | yes |  |
| §13.3.1 | Straightening §4.3.11 | yes | yes |  |
| §13.3.1 | Straightening §6.8.1 | yes | yes |  |
| §13.3.1 | Straightening §6.8.4 | yes | yes |  |
| §13.3.1 | Straightening §6.9.3 | yes | yes |  |
| §13.3.1 | Straightening §6.9.4 | yes | yes |  |
| §13.3.2 | CartesianFibrations §6.3.5 | yes | yes |  |
| §13.3.2 | CartesianFibrations §1.3.1 | yes | yes |  |
| §13.3.2 | Straightening §7.3.1 | yes | yes |  |
| §13.3.2 | Straightening §7.2.6 | yes | yes |  |
| §13.3.2 | Straightening §6.9.3 | yes | yes |  |
| §13.3.2 | Straightening §6.9.6 | yes | yes |  |
| §13.3.2 | Straightening §7.2.7 | yes | yes |  |
| §13.3.2 | Straightening §7.2.8 | yes | yes |  |
| §13.3.2 | Straightening §7.3.3 | yes | yes |  |
| §13.4.1 | Straightening §6.9.3 | yes | yes |  |
| §13.4.1 | Straightening §6.9.4 | yes | yes |  |
| §13.4.2 | Straightening §3.0.1 | yes | yes |  |
| §13.4.2 | Straightening §7.2.8 | yes | yes |  |
| §13.4.2 | Straightening §3.0.1 | yes | yes |  |

## Verified sound

- `Suggested.lean`: all 296 lines read; 22 declarations (12 theorems, 10 definitions), each with its elaborated type
  beside its README statement and with the instances of the first table; 12 of 12 theorems true on every instance
  tried. Thirteen carriers opened at the pinned Tau Ceti (among them
  `SSet.slice.restrictionMap`, `SSet.comma.coneMap`, `SSet.mappingSpace.comp`, `SSet.CategoricalFibration`,
  `SSet.catInfty`, `SSet.spaces`); each says what the README and the docstrings say of it.
- README: all 3520 lines read; 148 labelled targets; the Checks and Examples that name a concrete poset, simplex,
  group or space were recomputed (about 65 bullets; the second table samples them); none is false, none vacuous, none contradicts a
  theorem of its section or another Check on the same object.
- Round 1: 13 of 13 remarks repaired, with the passages quoted above.
- Locators: 17 Kerodon statements read in full at their numbers in this pass, each under the tag and kind the README
  gives: Prop. 7.3.1.18 (039N) with its proof, Cor. 6.3.4.5 (038X), Cor. 7.1.5.21 (02WV), Cor. 7.1.5.22 (039A),
  Cor. 7.1.6.14 (06MC), Cor. 7.1.6.15 (06MD), Cor. 7.3.8.3 (030Y), Var. 7.4.1.15 (03UB), Cor. 7.4.3.8 (05RT),
  Warning 7.4.3.9 (05RU), Prop. 7.4.4.1 (05RX), Cor. 7.4.4.2 (02TK), Cor. 7.4.4.3 (02TL), Cor. 7.4.5.17 (039P) with
  its proof, Prop. 7.4.5.18 (02UX), Prop. 7.7.2.26 (05U4) with its proof, Cor. 7.7.2.28 (05U6). The mechanical check
  of the 579 number, kind and tag triples made in round 1 was not repeated; the locators did not change since.
- Supplier citations: 460 citations in *Needs:* lines; the 238 sections of the contracts all exist under their ids
  (checked mechanically against the six supplier texts as they are now); the opening statement of each of the 238
  was read against its title in the contracts and its uses; 20 were read in full (AdjointFunctorsAndLocalizations
  §2.2.1, §2.2.4, §4.1.4, §5.1.2, §5.2.1, §6.1.1, §6.1.4, §11.1.3; CartesianFibrations §1.4.1–§1.4.4, §2.1.10,
  §7.4.3, §7.4.4, §7.5.9; Straightening §3.0.1, §3.1.1; InfinityCategoryFoundations §14.1.10, §14.4.6). Three
  citations fail (S02 (a), (b)); two needed sections are uncited (S01, S02 (c)). Every section cited in the body
  appears in the contracts and conversely.
- EnhancedDerivedSheaves §E0.4 on main read: it states Theorem A as the docstring and §5.2.2, §5.3.1 say.
- Dependencies: the forward references inside layers (§8.2.1 to §8.2.3, §7.1.1 to §7.1.5, §12.2.1 to
  §12.2.2, §13.2.1 to §13.4.1) are listed in the *Needs:* lines and create no cycle (the targets' own *Needs:* lines
  were followed).
- Policy: no pull-request number, date, extraction line number or process narrative in the README or the
  docstrings; every target has a locator or the words "no locator; proved here"; the pull request changes only the
  package folder.

## Not verifiable

- No Lean was run in this pass (read-only): elaboration and the `#check @name` comparison rest on the elaborated
  types the worker recorded for this head, which I read against the README; nothing in the file was changed.
- The 218 supplier sections read only at their opening sentences: a hypothesis stated later in such a section could
  restrict a use made here.
- The routes were checked for their inputs, not for sufficiency, except where a route was set beside the source's
  proof (§3.2.3, §6.1.2, §8.1.3, §9.1.2, §9.2.4, §12.2.2). Other routes may have the defect of S01 and S02; the
  mechanical checks cannot see it.
- The targets with no locator (§13.1.2, §13.2.1, §13.2.2, §13.3.2, §13.4.2 and the morphism-classifier model of
  §13.1.1): tested on the instances of the table only.
- The Checks of §1.3.3 and §8.3.3 rest on Kerodon's Exercise 7.1.2.12, which the source does not prove; checked in
  outline only.
- Ownership against the open pull requests was checked for the suppliers, for LimitsAndKanExtensions and for the
  roadmaps on main closest in vocabulary; the other open roadmaps were searched by name of declaration only.

## Source issues

- **Misprint** in Kerodon at Warning 7.4.3.9 (tag 05RU): the source says a limit in `𝒮_{<λ}` is preserved by the inclusions into `𝒮_{<μ}` for every cardinal `λ ≥ κ`; it should be for every `μ ≥ λ`, no `κ` being in scope; affects nothing.
- **Misprint** in Kerodon at Corollary 7.1.6.15 (tag 06MD): the source says the map is a relative limit diagram "if and only" the Kan complex is contractible; it should be "if and only if"; affects nothing.
- **Misprint** in Kerodon at Proposition 7.7.2.26 (tag 05U4), last line of the proof: the source says the forgetful functor preserves `K`-indexed "colits"; it should be colimits; affects nothing.

## For the human reviewers

- **Scope, arrangement.** Kerodon carries 579 of about 603 locators; about 29 of the README's 44 sections correspond in order to subsections 7.1.5–7.7.6 of its chapter 7, the thirteen layers do not; both round 1 passes reported the same.
- **Scope, source.** The principal source, Kerodon, is an online text of its author, revised continuously (PDF of 25 June 2026); Higher Topos Theory (Princeton, 2009) is cited beside it for 17 targets, Cisinski–Nguyen (arXiv 2210.08945v1) for Layer 13.
- **Scope, second plan.** The open HTT-based family has a roadmap LimitsAndKanExtensions on the same subject; this README ("Scope and ownership", last paragraph) claims the common results; neither is on main.
- **Ownership.** EnhancedDerivedSheaves §E0.4, §E0.7, §E3.1 and GeneralizedCohomology §2.11, on main, plan Theorem A, limits as cocartesian sections and relative Kan extensions; §5.3.1, §9.1.2, §6.6.5 here are kept as declared variants.
- **Names.** Two open pull requests each add roadmaps named InfinityCategoryFoundations, CartesianFibrations and Straightening; this README's citations resolve only in the Kerodon-based one.
- **Licence.** `sources.toml` records Kerodon, Higher Topos Theory and Cisinski's book as author-page copies; no licence statement for Kerodon is recorded.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "949fced728634d455e77701dc7b7feaa6fd1861c", "job": "RT-LimitsColimitsAndKanExtensions~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
