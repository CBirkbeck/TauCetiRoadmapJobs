# Review of Straightening (pull request #5273 at f0bcaf7)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/Straightening/`
**Verdict:** needs changes

**Summary.** Changes are needed for one reason: two statements that use the classification of cocartesian fibrations over the nerve of a category by strictly commutative diagrams (§4.2.5 and the rectification theorem §5.6.1) take it at a size the supplier does not state, and §4.2.5 as written places an object in a universe it need not lie in. No other false statement was found: every sampled statement agrees with its source, all 411 Kerodon number–tag pairs are right, every citation of the two sibling Parts lands on a section that carries the cited tag, and `Suggested.lean` elaborates. All findings and corrections of the previous review are repaired. There are five small corrections and one format note; three matters are left for the human reviewers.

## R01 (P2) — §4.2.5 and §5.6.1 use the strict-transport classification over `N(C)` for fibrations whose total space is not in `SSet.{u}`, which Part CartesianFibrations does not state

An implementer who follows the two `*Needs:*` lines finds a supplier statement whose hypotheses do not cover the use, and in §4.2.5 a functor whose values are not in the universe the statement gives.

Part CartesianFibrations fixes one universe in its Layer 4: a diagram is `F : C ⥤ SSet.{u}`, its §4.1.10 defines `sTr_{E/C}(C)` as the cocartesian sections `N(C_{C/}) → E`, and its §4.3.12 (tag 037P) is a bijection onto "equivalence classes of cocartesian fibrations `E → N(C)` with `E` in `SSet.{u}`".

- §4.2.5 (line 1597) assumes only "a cocartesian fibration of ∞-categories with fibers in `SSet.{u}`" and writes `sTr_{E/C} : C ⥤ SSet.{u}`. Take a category `C` whose set of objects is not `u`-small, with an initial object `c`, a nontrivial group `G` in `Type u`, and `E = N(C) × BG`. The fibers are `BG`. The vertices of `sTr_{E/C}(c)` are the functors `C_{c/} → BG`; when the only other morphisms of `C` are identities these are the families in `G^S`, `S` the set of the other objects, which is not `u`-small. So `sTr_{E/C}` does not take values in `SSet.{u}`, and `N^hc(sTr_{E/C})` is not a map to `QC`. The statement needs `E` in `SSet.{u}` (which forces `N(C)` to be), or "isomorphic to a simplicial set in `SSet.{u}`".
- §5.6.1 (line 2416) cites the same section for "the bijection `G ↦ N^G(C)` onto equivalence classes of essentially small cocartesian fibrations over `N(C)`". The supplier's bijection is onto classes with `E` in `SSet.{u}`; the universality theorem §4.3.11 is about essentially small `E` in `SSet.{u+1}`. The two sets agree only once one knows that an essentially small cocartesian fibration over a `u`-small base is equivalent over the base to one with total space in `SSet.{u}`. That is true, and this roadmap proves it in §6.9.1 (second sentence) with the API of §6.1.1 ("a map with small fibers over a `u`-small base has `u`-small total space"), but neither is in the route or the `*Needs:*` line of §5.6.1, and §4.3.11 alone does not give it.

The smallest change: in §4.2.5 replace "with fibers in `SSet.{u}`" by "with `E` in `SSet.{u}`" (and say that `C` is then `u`-small); in §5.6.1 add one sentence to the route, that every essentially small cocartesian fibration over `N(C)` is equivalent to one with total space in `SSet.{u}`, citing §6.9.1 and §6.1.1, and add both to its `*Needs:*` line. No cycle arises: §6.9.1 needs only §3.2, §4.1 and §4.3.

## C01 — §5.1.4 calls a subcategory with all objects and fewer morphisms "full"

"the full subcategory on the morphisms with `u` an isomorphism is the category of pointed categories" (line 1942). A full subcategory is determined by its objects; this one has every object of `Cat_*^lax` and only the morphisms `(G, u)` with `u` invertible. Write "the wide subcategory on the morphisms with `u` an isomorphism".

## C02 — Scope and ownership gives three statements to a Part that exists nowhere

"That planned Part also owns three statements this roadmap mentions" (line 3903). Part YonedaEmbedding is neither on main, nor an open roadmap pull request, nor a package under review. The sentence already says the statements are used by no target; it would be accurate as "These three statements are outside this roadmap and belong to the planned Part YonedaEmbedding, which no roadmap states yet".

## C03 — §6.4.4 points to §10.4 of Part InfinityCategoryFoundations for a statement of its §10.3

The `*Needs:*` line of §6.4.4 (line 2929) ends "§10.4 (the comparison of slices with oriented fiber products)". In that Part the comparison is the slice diagonal, §10.3.6 (tag 02GH), in "Oriented fiber products and the slice diagonal"; §10.4 is pinched morphism spaces and only refers back to it. Since §10.3 is already listed, the repair is to move the parenthesis to it.

## C04 — The Layer 4 example on `E ↦ Eᵒᵖ` quotes the classical formula without the opposite on `F`, and §7.3.5 uses the quoted expression

"so the formula `∫^C F = (∫_{Cᵒᵖ} F)ᵒᵖ` does not hold" (line 1836). The classical formula, as §5.1.1 and Kerodon's Warning 5.6.2.6 have it, is `∫^C F = (∫_{Cᵒᵖ} Fᵒᵖ)ᵒᵖ`, with `Fᵒᵖ` the valuewise opposite; and `F ↦ (∫_{Cᵒᵖ} F)ᵒᵖ` is exactly the construction §7.3.5 uses for `𝒮`-valued `F`. What fails is that `F ↦ Fᵒᵖ` is not composition with a simplicial functor on `QCat`. Suggested text: "so the classical formula `∫^C F = (∫_{Cᵒᵖ} Fᵒᵖ)ᵒᵖ` has no direct analogue: `Fᵒᵖ` is not the composite of `F` with a functor `QC → QC` induced by a simplicial functor; §7.2 supplies `σ` and §7.3.3 the formula `(∫_{Cᵒᵖ} (σ ∘ F))ᵒᵖ`".

## C05 — The description's list of sources for Straightening leaves out material the head has

The description gives "(the material of Kerodon, §5.4–§5.6 except §5.6.7, §8.1.1, parts of §8.6.7–§8.6.8, and of Cisinski–Nguyen)". The head also proves, in §1.0, Kerodon's Thm 2.3.4.1, Cor. 2.3.4.5, Thm 2.3.5.6, Ex. 2.4.3.11 and Constr. 2.4.6.16 (the full faithfulness of the Duskin nerve, path bicategories, the homotopy bicategory); in §7.1.1 and §7.1.14 to §7.1.15, §8.1.0, Prop. 8.1.2.1 and Cor. 8.1.2.3; and it leaves Ex. 5.6.1.9 to Part CartesianFibrations (§5.1.3). Text that would be right: "(Kerodon, §5.4–§5.6 except §5.6.7 and Ex. 5.6.1.9; §2.3.4, §2.3.5 and parts of §2.4; §8.1.0, §8.1.1, Prop. 8.1.2.1, Cor. 8.1.2.3; parts of §8.6.7–§8.6.8; Cisinski–Nguyen, §1 to §7)".

## N01 — Ten targets carry neither a source locator nor the note used elsewhere for statements proved here

§2.1.7, §2.2.1, §3.0.1, §4.2.9, §6.9.1, §6.9.2, §6.9.4, §6.9.5, §6.9.6 and §7.3.4 cite no source; §5.1.3, §6.7.7 and §6.9.3 say "no locator; proved here" or "proved here from its *Needs:* items". The same note on the ten would tell a reader that no locator is missing.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.0.2–§1.0.4, §1.0.6, §1.0.7 (sample 1.0) | Kerodon Thm 2.3.4.1, Cor. 2.3.4.5, Constr. 2.3.5.1, Thm 2.3.5.6, Ex. 2.4.3.11, Constr. 2.4.6.16; `x = y` in `Path₂[Q]` | chains from `x` to `x`: only `{x}`; constraint `{x,y,z} ⟶ {x,z}` since `{x,z} ⊆ {x,y,z}`; both nerves read `μ : f ≫ g → h` | agrees; Kerodon lines 9634, 9655, 10090, 10149, 10767, 11617 |
| §1.0.4, API on `SimplicialThickening.Path` | Mathlib `Path i j` at the pin | a `Set J` between `i` and `j`, not required finite; README restricts to linear orders with finite intervals | agrees |
| §1.1.1 and Lean `IsThin`, `IsInfinityBicategory` | `∅`, `Δ[0]`, a product; `n = 3` | `∅`: four axioms vacuous; face `{0,1,n}` in `Λ[n,0]` iff `n ≥ 3`; Lean `k + 1 = i` gives `k < m + 2` | agrees |
| §1.2.3 | lifting of `Λ[n,0]`, `n ≥ 2`, against `C_{/X} → C` | horn `Λ[n+1,0]` with face `{0<1<n+1} = s₀` of an edge, `n + 1 ≥ 3` | agrees with Rem. 5.4.3.3, Kerodon line 44831 |
| §1.3.4 (headline) and Lean `pith`, `quasicategory_pith` | `C` an ∞-category | every 2-simplex thin, so pith `= C`; subcomplex closed under faces by composition | agrees; one-tactic probe does not close it |
| §1.4.1–§1.4.9 (sample 1.4) | three degeneracies of a 2-simplex `(f,g,h)`; 3-simplex on `X,Y,X,Y` | `s₀`: `f,h ⟹ g`; `s₁`: `f,g ⟹ h`; `s₂`: `h,g ⟹ f`; horn `Λ[3,2]` with `{0<2}`, `{1<3}` degenerate, `{0<1} = f` | agrees; Kerodon lines 45411, 45429, 45450, 45484, 45499, 45631, 45697, 45745, 45769 |
| §1.5.1–§1.5.3 (sample 1.5) | `K = Δ[0]` with image `X` | fiber of `Pith(q′)` over `Y` = fiber of `C_{X/} → C` = `Hom^L_C(X,Y)` | agrees; Kerodon lines 45817, 45835, 45852 |
| §2.1.1–§2.1.4, §2.1.6 (headline) and Lean `isInfinityBicategory_simplicialNerve` | hollow cubes; 2-simplex `(0, id, 1, μ)` of `N^hc(𝐐𝐂𝐚𝐭)` | `⊓^I_i`: boundary minus face `x_i = 1`; `⊔^{n−1}_{n−1}` in Prop. 5.4.8.4; `μ` nondegenerate edge of `Δ[1]`, not invertible: not thin | agrees; Kerodon lines 11217, 45895, 45950, 45995 |
| Conventions, orientation of `N^hc` | 2-simplices with `d₂ = 0`, `d₀ = id`, `d₁ = 1`; lifts of the edge `0` from `(Δ[0], pt)` | edges of `Δ[1]` from 0 to 1: one; from 1 to 0: none; lifts `(0, α : 0 → d)`: `d = 0, 1` | agrees |
| §3.1.1–§3.1.9 (sample 3.1) | Kerodon Rem. 5.5.3.5–5.5.3.10, Variants 5.5.3.11, 5.5.3.13, Rem. 5.5.3.14, 5.5.4.5–5.5.4.8 | `φ` a homotopy equivalence, not an isomorphism; `κ` uncountable; `QC_{≤κ} = QC_{<κ⁺}`; `κ ≤ λ` regular with exponential cofinality | agrees; Kerodon lines 46935–47004, 47190–47211 |
| §3.2.1–§3.2.7 (sample 3.2; headline `V`) | Kerodon Prop. 5.5.5.11, 5.5.5.14, Ex. 5.5.5.12, Rem. 5.5.5.16; edge `(id, e)` from `(Δ[1],0)` to `(Δ[1],1)` | four clauses in both; `hTr` inverse to `hQCat ≅ hQC`; `α = e` not invertible, so the edge is not in `QC_*` | agrees; Kerodon lines 47302, 47321, 47346, 47361 |
| §4.1.1–§4.1.13 (sample 4.1) | Kerodon Prop. 5.6.2.2, Ex. 5.6.2.17, 5.6.2.20, Prop. 5.6.2.22, 5.6.4.8 | 2-simplex `ρ` with `ρ|Δ[1]×{0}` degenerate, in the image of `θ_E` iff its triangle `σ` is left-degenerate; three clauses of 5.6.4.8 | agrees; Kerodon lines 47953, 48144–48171, 48187, 48241, 48781 |
| §4.2.1–§4.2.9 (sample 4.2) | Kerodon Rem. 5.6.5.3, Ex. 5.6.5.5–5.6.5.9, Rem. 5.6.5.10; `E = N(C) × BG`, `C` discrete with a class of objects plus an initial `c` | statements agree; fibers `BG` small, vertices of `sTr(c)` are `G^{Ob C}`, not `u`-small | agrees with Kerodon (lines 48842–48922); §4.2.5 needs `E` in `SSet.{u}`: R01 |
| §4.3.1, §4.3.6, §4.3.7, §4.3.11, §4.3.12 (headline) | `C = ∅`, `C = Δ[0]`, `K × C` | `TW = Δ[0]`; `Fun(K, TW(E/C)) = TW(K×E/K×C)`, conditions tested on vertices and edges; over a point both sides are classes of small ∞-categories | agrees with Thm 5.6.0.2, Kerodon line 47486 |
| §5.1.1–§5.1.10 (sample 5.1) | composite of `(f,u)`, `(g,v)`; `c ↦ Under c` | `F(gf)X → F(g)F(f)X → F(g)Y → Z`; Mathlib `mapComp` goes from `map (f ≫ g)`; `∫^C` of `Under` is `Arrow C` over the source | agrees; Kerodon lines 47570, 47736, 47795, 47813, 47842, 47882, 47904; "full" in §5.1.4: C01 |
| §5.2.7–§5.2.10 (headline) | edges of `N^hc(C)_{X/}`, `N^hc(C)_{/X}`; Kerodon Thm 5.5.1.21, Prop. 5.5.1.22 | coslice edge `μ : h∘f → g`; slice edge `μ : g∘h → f`; hypothesis (∗) on precomposition, locally Kan | agrees; Kerodon lines 46574, 46585 |
| §5.4.1, §5.4.2 (sample 5.4) | Kerodon Ex. 5.6.2.8, Ex. 5.6.5.4 | `∫_C F ≅ C ×_{N(hC)} N(∫_{hC} hF)`; `E ≅ ∫_C Tr_{E/C}` for a left covering map | agrees; Kerodon lines 48015, 48865 |
| §5.5.7 (headline) and Lean `isFibered_iff_exists_coGrothendieck` | `E = ∅`; `C = ∅`; fibers of `U : E ⥤ C` with `E : Type u'`, homs in `Type v'` | both sides true in the empty cases; fibers are objects of `Cat.{v', u'}`; Mathlib `IsFibered` = `IsPreFibered` plus closure under composition | agrees with Cor. 5.6.5.21, Kerodon line 49091; probe does not close it |
| §5.6.1 (sample 5.6; headline) | Kerodon Cor. 5.6.5.18; Part CartesianFibrations §4.3.12 against §4.3.11 | supplier: `E` in `SSet.{u}`; universality theorem: essentially small `E` in `SSet.{u+1}`; bridge is §6.9.1 with §6.1.1, not cited | statement agrees with Kerodon line 49018; route: R01 |
| §5.7.9 (headline) | Kerodon Thm 5.6.6.13 | `C` locally small; existence and uniqueness up to isomorphism | agrees; Kerodon line 49248 |
| §5.8.3, §5.8.4 and Examples | `BG`, `G` nontrivial; two parallel arrows | `BG`: Hom discrete, `Iso = G`: 1-truncated, not discrete; arrows: Hom has 2 points, `Iso` trivial: discrete, not locally (−1)-truncated | both converses fail, as claimed |
| §6.1.1, §6.2.1–§6.2.3 (headline) | the two forms of "small fibers"; vertices of `𝒬` | `(Δ[n] ×_A X)_m` is a finite union of fibers of `X_m → A_m`; `X → Δ[0]` cocartesian iff `X` an ∞-category | agrees with Cisinski–Nguyen Prop. 3.5, Thm 3.8 (lines 477, 488) |
| §6.3.1, §6.3.2 (sample 6.3) and its Example | `n = 2`, `X = Δ^{1,2}`, `Y = X ⊔ pt` over 2 | both cocartesian over `Δ[2]`; over `Δ^{0,1}` only degenerate edges; `1 ↦ 1`, `2 ↦ pt` needs an edge `1 → pt`: none | cartesian lifts needed; README has them and says so; see Source issues |
| §6.4.4 | HTT Def. 2.4.7.2 with Rem. 2.4.7.4 | HTT: `T = ∗` gives a left fibration over `S`; README: `B = Δ[0]` gives a right fibration over `A` | factors exchanged, as the README says |
| §6.5.1–§6.5.6 (sample 6.5) | Cisinski–Nguyen 5.1–5.9 | transport from a section of a trivial fibration; `Gr_A` on morphisms is `π₀` of the comparison map | agrees; CisinskiNguyen lines 647–780 |
| §6.6.1–§6.6.4 (sample 6.6; headline) | Cisinski–Nguyen Prop. 6.2, Thm 6.3, Prop. 6.5, Cor. 6.6, 6.7 | `t` a trivial fibration by Thm 2.4; the diagonal is a section of `t` | agrees; CisinskiNguyen lines 788–841 |
| §6.7.1–§6.7.4 (headline) | Cisinski–Nguyen Prop. 7.2, Cor. 7.3, Thm 7.6; `Fun(K, Hom_{Fun(A,𝒬)}(F,G))` | equals `Hom_{Fun(K×A,𝒬)}(F_K, G_K)`, so `π₀ Fun(K, −)` of the comparison is `Gr_{K×A}` | agrees; CisinskiNguyen lines 848, 881, 911 |
| §6.9.1–§6.9.6 (sample 6.9; headline) | `Ψ ∘ Φ`, `Φ ∘ Ψ`; `K = QC`, `K = 𝒬` | `∫_{QC}(ΨΦ) = Φ^*(∫_𝒬 Ψ) ≃ Φ^*𝒬_• ≅ QC_Obj = ∫_{QC} id`; symmetric for `ΦΨ` | both composites ≅ identity; Cisinski–Nguyen Rem. 8.14 (line 1068) gets `𝒬 ≃ QC` from Thm 8.13 |
| §7.1.2, §7.1.3 and Lean `twFun`, `Tw`, `Tw.lamMinus`, `Tw.lamPlus` | `[0] → [1]`, `0 ↦ 0`; `Tw(Δ[1])`; `C = Δ[0] ⊔ Δ[0]`, `D = Δ[1]`; `Tw(BG)` | positions `0,1 ↦ 1,2`: vertex 0 is `X₀ → Y₀`; cospan `(0,0) ≤ (0,1) ≥ (1,1)`: `Λ[2,2]`; 7 maps against 9; stabilizer `G` | agrees |
| §7.1.9, §7.1.12, §7.1.15 (headline; Lean) | `λ₊ : Tw(Δ[1]) → Δ[1]` | fiber over 1 is `Δ[1]`: cocartesian, not a left fibration, not trivial; Kan hypothesis needed | agrees with Cor. 8.1.1.14, 8.1.2.3, Kerodon lines 68335, 68482 |
| §7.2.1–§7.2.10 (sample 7.2; headline) | Kerodon Not. 8.6.7.1, Prop. 8.6.7.2, Rem. 8.6.7.3, Constr. 8.6.7.6, Prop. 8.6.7.7, 8.6.7.9, 8.6.7.11; vertices `0, 1` of `Δ[1]` | Kerodon: `σ̃ ∘ σ̃` equal to the identity; here isomorphic through `(Cᵒᵖ)ᵒᵖ ≅ C` and §7.0.1; `[F] ↦ [Fᵒᵖ]` exchanges `0, 1`: `σ ≇ id` | agrees; Kerodon lines 79543–79664 |
| §7.3.3, §7.3.4 (headline) | `C = Δ[0]`, `E = Λ[2,2]`; fiber of `V^†` over `C` | `σ(Tr_{Eᵒᵖ}) = σ(Λ[2,0]) ≃ Λ[2,2]`; `(fiber of V over σ(C))ᵒᵖ ≃ (Cᵒᵖ)ᵒᵖ` | agrees with Prop. 8.6.8.3, Kerodon line 79806 |
| §7.3.6 | `F : Cᵒᵖ → Cat` | `∫^C F` is the opposite of the elements of `c ↦ F(c)ᵒᵖ`: morphism `(d,y) → (c,x)` is `(f, y → F(f)x)`; transport `N(F(c))ᵒᵖ`, then `σ` | agrees |
| C03 | Part InfinityCategoryFoundations §10.3, §10.4 | slice diagonal is §10.3.6 (tag 02GH); §10.4 is pinched morphism spaces | correction |
| C04 | §5.1.1, §7.3.5, Kerodon Warning 5.6.2.6 | Kerodon line 47993: `(∫_{Cᵒᵖ} Fᵒᵖ)ᵒᵖ`; README example drops the opposite on `F`; §7.3.5 uses `(∫_{Cᵒᵖ} F)ᵒᵖ` | correction |
| C02, C05 | where Part YonedaEmbedding exists; the description against §1.0, §7.1 | not on main, not an open pull request, not under review; five Kerodon statements of §2.3–§2.4 and three of §8.1.0, §8.1.2 are in the head | corrections |

- Earlier findings (the review of c5f5a3e). R01, eight stale citations of Part InfinityCategoryFoundations: repaired, each of the eight places now names a section that carries the statement (§6.7.6 "§10.1 … §12.1 (… tag 01JH)"; §6.8.3 "§5.3 (… tag 014L)"; §6.6.3 "§7.2 (tag 02BY), §10.1"; §4.3.2 "§5.2"; §4.3.3 "§7.2, tag 01H4, part (3)"; Scope "its §4.3"; §7.1.10 "§7.1 (… tag 019K)"; §7.1.5 "§5.5 (slices and coslices)"). R02, Grothendieck's theorem absent from the Lean file: repaired (`isFibered_iff_exists_coGrothendieck`, with the cocartesian form explained in the docstring). C01 repaired ("the last item of its API"); C02 repaired (Downstream consumers names the three citing texts); C03 repaired (the docstring names §5.2.9); N01 repaired (named theorems with derived instances, `theorem` with docstrings for the four helpers, all named in §7.1.2 and §7.1.3).
- Source locators checked against the text: 411 distinct Kerodon number–tag pairs (470 occurrences; kind, number and tag adjacent in the PDF text), all right; the 566 distinct tags of the README all occur in Kerodon; about 85 Kerodon statements read for the 15 sampled sections, the headlines and the remarks; 20 Cisinski–Nguyen statements read; HTT Def. 2.4.7.2, Rem. 2.4.7.4, Cor. 2.4.7.11 read in the arXiv text.
- Library declarations opened at the pins: `SSet.horn.primitiveTriangle` (`Mathlib/AlgebraicTopology/SimplicialSet/Horn.lean`), `SSet.stdSimplex.triangle`, `SimplicialThickening.Path` (`Mathlib/AlgebraicTopology/SimplicialNerve.lean`), `Functor.IsFibered` (`Mathlib/CategoryTheory/FiberedCategory/Fibered.lean`), `SSet.catInfty`, `SSet.CatInftyΔ`, `SSet.CoreEnriched` (`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`), `SSet.existsUnique_horn_extension_of_isCoskeletal` (hypothesis `k + 2 ≤ m`), `SSet.Quasicategory.hornFilling_zero`, `hornFilling_last`, `SSet.coCartesianFunctors`, `MarkedSSet.mapSharp`, `SSet.IsLocallySmall`, `EnrichedFunctor.IsDwyerKanEquivalence`. Neither library has twisted arrows of simplicial sets, thin 2-simplices, ∞-bicategories, the Duskin nerve or essentially small simplicial sets.
- Cross-roadmap citations resolved: the table below, 78 cited sections or items of the two sibling Parts, all present, every cited tag found in the cited section; one used beyond its hypotheses (R01), one pointing at the neighbouring section (C03); the Parts KanQuillen and MonoidalModelCategories and EnrichedCategories read at the heads of the open pull requests that add them.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no upward or cyclic edge. Nothing outside `TauCetiRoadmap/InfinityCategoryTheory/` and the paragraph of GeneralizedCohomology §2.11 is changed.
- Elaboration: `Suggested.lean` elaborates at the pins with 10 warnings, all `declaration uses sorry`; no `set_option`, no `lemma`, no definition with a `sorry` body. One-tactic probe of the 10 admitted statements (`infer_instance`, `rfl`, `simp`, `constructor <;> simp`, `decide`, `trivial`): none closes. `#check @name` for 15 declarations compared with the README: no binder lost, generality equal to the README's.
- Description read against the head: the folder is new (4450 lines added); no sentence is contradicted; one list is incomplete (C05); the relation to the other open pull request that adds the same folder is stated.
- Downstream use: the universality theorem §4.3.11, 7 clauses: simplicial set `C` → Mathlib `SSet`; `QC` → §3.1.1 with Part InfinityCategoryFoundations §1.0; `π₀(Fun(C, QC)^≃)` → Tau Ceti `SSet.core`; `∫_C F` → §4.1.1 with §3.2.1, §3.2.2; cocartesian fibration → Tau Ceti `SSet.CoCartesianFibration`; essentially small → Part InfinityCategoryFoundations §14.4 (tag 047C); equivalence over `C` → Part CartesianFibrations §2.3 (tag 0281). In Lean: not statable, named in the docstring (`QC`, `QC_Obj`; the libraries also lack essential smallness).
- Downstream use: the classification of cartesian fibrations §7.3.3, 4 clauses: cartesian fibration → Tau Ceti `SSet.CartesianFibration`; `Cᵒᵖ` → Mathlib `SSet.op`; `σ` → §7.2.6; the bijection → §4.3.11 with §7.2.7, §7.2.8. Downstream use: `𝒬 ≃ QC` §6.9.3, 3 clauses: `𝒬`, `q_univ` → §6.2.1; `QC`, `V` → §3.1.1, §3.2.2; the two equivalences → §6.6.4, §4.3.11 with §6.9.1. In Lean: not statable, named in the docstring. Downstream use: GeneralizedCohomology §2.11 cites §3.0.1, §4.3.11, §4.3.12, §7.3.3: all present with the statements it names.

Overlap check: read the Parts InfinityCategoryFoundations, CartesianFibrations and Straightening of this pull request, the Straightening, CartesianFibrations and LimitsAndKanExtensions of the other open pull request that adds this family, and GeneralizedCohomology, EnhancedDerivedSheaves and Equipments on main. Marked straightening and the equivalence with `Fun(S, Cat∞)` natural in the base: owner GeneralizedCohomology §2.11 (EnhancedDerivedSheaves E0.7 points to it), named in Scope and ownership. The folder `Straightening` is also added by the other open pull request; the description says that one is rebased on this or closed. Thin 2-simplices and the Duskin nerve: owner Part InfinityCategoryFoundations §4.3; the Lean `IsThin` here is the copy the headlines need, and no other roadmap's `Suggested.lean` declares `IsThin`, `IsInfinityBicategory`, `pith`, `Tw` or `twistedJoin`. Nothing else shared.

Source independence: 105 passages compared with 3 sources (Kerodon, Cisinski–Nguyen, HTT), none copied; word runs of 9 or more shared with Kerodon cover 2056 of 52,874 words, the longest 26, all hypothesis lists of statements; largest share Kerodon, 469 of about 590 locators; contents compared with Kerodon §5.4–§5.6, §8.1, §8.6 and Cisinski–Nguyen §1–§8: the seven layers are the roadmap's own (Layer 3 precedes the material of Kerodon §5.5.1–§5.5.2, Layer 4 joins §5.6.2, §5.6.4, §5.6.5, §5.6.8, §5.6.9, Layer 5 joins §5.5.1, §5.5.2, §5.6.1, §5.6.3, §5.6.6); §1.1–§1.5 and §2.1–§2.2 treat Kerodon §5.4.1–§5.4.9 in the same order, six and two sections against nine, an order the `*Needs:*` chain §1.2.1 → §1.2.8 → §1.3.3 → §1.3.8 → §1.4.5 → §1.4.6 → §1.4.8 → §2.1.5 → §2.1.6 → §2.2.2 forces. Cisinski's book and Nguyen's paper were not read.

Research link: The universality theorem (§4.3.11) is Lurie's straightening equivalence on isomorphism classes (HTT, 2009, Thm 3.2.0.1; Kerodon, Thm 5.6.0.2); Layer 6 is the univalence and directed univalence of the universal cocartesian fibration (Cisinski–Nguyen, 2022), after Cisinski (2019), §5.2–§5.3. Rests on the README's locators and on Kerodon and Cisinski–Nguyen as read.

Supplier citations, one row for each cited section or item (the first column names the citing sections):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.0, §1.0.6, §2.1.1 and 25 more | Part InfinityCategoryFoundations §1.0 | yes | yes | 21 of 21 tags there; “Simplicial categories and the homotopy coher” |
| Layer 3, §3.1.5, §3.1.9 and 1 more | Part InfinityCategoryFoundations §1.0.10 | yes | yes | no tag given; “Prove that the nerve commutes with functor c” |
| §3.1.4, §3.2, §3.2.5 and 8 more | Part InfinityCategoryFoundations §1.1 | yes | yes | 5 of 5 tags there; “Kan fibrations, covering maps and homotopy e” |
| §1.0.7 | Part InfinityCategoryFoundations §1.1.18 | yes | yes | 1 of 1 tags there; “Construct the homotopy 2-category h₂Kan of K” |
| §4.3.5, §5.3.3 | Part InfinityCategoryFoundations §1.2 | yes | yes | 3 of 3 tags there; “Pointed Kan complexes, homotopy groups and W” |
| §7.1.15 | Part InfinityCategoryFoundations §1.3 | yes | yes | 1 of 1 tags there; “Subdivision, Ex^∞ and the fiberwise criteria” |
| §1.0.7 | Part InfinityCategoryFoundations §2.0.2 | yes | yes | 1 of 1 tags there; “Construct, for every Kan complex `X`, the is” |
| §4.3.5, §5.2.8, §5.3.6 | Part InfinityCategoryFoundations §2.1 | yes | yes | 1 of 1 tags there; “Homotopy fiber products and homotopy pullbac” |
| §4.3.6 | Part InfinityCategoryFoundations §3.1 | yes | yes | 1 of 1 tags there; “Connective morphisms and their lifting chara” |
| §5.8.2 | Part InfinityCategoryFoundations §3.3 | yes | yes | no tag given; “Fundamental `n`-groupoids and `n`-truncation” |
| §5.5.3, §5.5.8, §7.1.1 | Part InfinityCategoryFoundations §4.1 | yes | yes | 2 of 2 tags there; “Fibrations in groupoids and covering functor” |
| §5.2.3 | Part InfinityCategoryFoundations §4.2 | yes | yes | 1 of 1 tags there; “Slices and joins of categories” |
| §1.0, §1.0.1, §1.0.2 and 18 more | Part InfinityCategoryFoundations §4.3 | yes | yes | 8 of 8 tags there; “Bicategories and the Duskin nerve” |
| §5.8.2 | Part InfinityCategoryFoundations §5.0 | yes | yes | no tag given; “Prerequisites” |
| §7.1.8, §7.1.10 | Part InfinityCategoryFoundations §5.1 | yes | yes | 1 of 1 tags there; “Inner fibrations and subcategories of ∞-cate” |
| §4.3.2, §5.5.2, §7.1.8 | Part InfinityCategoryFoundations §5.2 | yes | yes | 1 of 1 tags there; “Inner anodyne maps and exponentiation for in” |
| §5.4.1, §5.5.3, §5.5.4 and 5 more | Part InfinityCategoryFoundations §5.3 | yes | yes | 9 of 9 tags there; “Left and right fibrations and covering maps” |
| §5.7.6 | Part InfinityCategoryFoundations §5.4 | yes | yes | 1 of 1 tags there; “Left and right anodyne maps, exponentiation ” |
| §5.2.7, §7.1.5, §7.1.6 | Part InfinityCategoryFoundations §5.5 | yes | yes | 1 of 1 tags there; “Joins and slices of simplicial sets” |
| §1.5.2, §2.2.3, §5.7.6 and 2 more | Part InfinityCategoryFoundations §5.6 | yes | yes | 1 of 1 tags there; “Slices of ∞-categories and of left and right” |
| §5.3.6 | Part InfinityCategoryFoundations §6.2 | yes | yes | 1 of 1 tags there; “Weak homotopy equivalences, Milnor's theorem” |
| §1.1.2, §4.3.3, §5.2.10 and 2 more | Part InfinityCategoryFoundations §7.1 | yes | yes | 3 of 3 tags there; “Isofibrations of ∞-categories and lifting of” |
| §1.2.6, §1.3.7, §2.1.1 and 11 more | Part InfinityCategoryFoundations §7.2 | yes | yes | 8 of 8 tags there; “Cores, natural isomorphisms and exponentiati” |
| §3.1.3, §5.2.9, §6.4.2 and 2 more | Part InfinityCategoryFoundations §7.3 | yes | yes | 5 of 5 tags there; “Equivalences, categorical equivalences and i” |
| §5.8.2, §6.6.1 | Part InfinityCategoryFoundations §7.6 | yes | yes | 1 of 1 tags there; “The Joyal model structure” |
| §4.3.3, §4.3.4 | Part InfinityCategoryFoundations §7.7 | yes | yes | 2 of 2 tags there; “Products, function complexes and opposites” |
| §2.2.1, §3.1.2, §7.2.6 and 1 more | Part InfinityCategoryFoundations §7.9 | yes | yes | 2 of 2 tags there; “Equivalences of ∞-categories and the homotop” |
| §6.8.4 | Part InfinityCategoryFoundations §9.1 | yes | yes | no tag given; “The homotopical structures and the two model” |
| §6.8.4 | Part InfinityCategoryFoundations §9.2 | yes | yes | no tag given; “Weak equivalences” |
| §6.8.4 | Part InfinityCategoryFoundations §9.5 | yes | yes | no tag given; “Invariance under categorical equivalence” |
| §5.7.1, §5.7.2, §5.8.2 and 3 more | Part InfinityCategoryFoundations §10.1 | yes | yes | 1 of 1 tags there; “Morphism spaces and relative morphism spaces” |
| §5.7.8, §6.4.4, §7.1.5 | Part InfinityCategoryFoundations §10.3 | yes | yes | 3 of 3 tags there; “Oriented fiber products and the slice diagon” |
| §1.2.5, §1.2.6, §4.1.4 and 6 more | Part InfinityCategoryFoundations §10.4 | yes | yes | 5 of 5 tags there; “Pinched morphism spaces and the composition  ” |
| §2.2.2, §3.1.2, §3.1.8 and 7 more | Part InfinityCategoryFoundations §10.5 | yes | yes | 6 of 6 tags there; “Morphism spaces of homotopy coherent and dif” |
| §5.8.2, §5.8.4 | Part InfinityCategoryFoundations §11.1 | yes | yes | 1 of 1 tags there; “Truncated morphisms of Kan complexes” |
| §5.8.2, §5.8.3, §5.8.4 | Part InfinityCategoryFoundations §11.2 | yes | yes | 2 of 2 tags there; “Truncated objects and truncated morphisms” |
| §5.7.6, §5.7.7, §5.7.8 and 4 more | Part InfinityCategoryFoundations §11.3 | yes | yes | 8 of 8 tags there; “Final, subterminal and discrete objects and ” |
| §5.8.4 | Part InfinityCategoryFoundations §11.4 | yes | yes | 1 of 1 tags there; “Locally truncated ∞-categories and local tru” |
| §5.2.8, §5.2.9, §5.7.1 and 4 more | Part InfinityCategoryFoundations §12.1 | yes | yes | 2 of 2 tags there; “Essential surjectivity, fullness and faithfu” |
| §5.2.9, §5.2.10, §5.8.3 | Part InfinityCategoryFoundations §12.3 | yes | yes | 1 of 1 tags there; “Recognition of equivalences of ∞-categories” |
| §3.1.6, §5.3.5, §5.3.6 and 1 more | Part InfinityCategoryFoundations §12.4 | yes | yes | 2 of 2 tags there; “Dwyer–Kan equivalences and the Quillen equiv” |
| §5.5.5 | Part InfinityCategoryFoundations §13.2 | yes | yes | 1 of 1 tags there; “Categorically connective functors and `n`-ca” |
| §5.8.1 | Part InfinityCategoryFoundations §14.0 | yes | yes | 1 of 1 tags there; “Prerequisites: ordinals, cardinals and small” |
| §3.1.6, §5.8.1, §7.1.2 | Part InfinityCategoryFoundations §14.1 | yes | yes | 2 of 2 tags there; “κ-small simplicial sets and their closure pr” |
| Layer 3, §3.1.6, §4.2.3 and 1 more | Part InfinityCategoryFoundations §14.2 | yes | yes | 4 of 4 tags there; “Essential smallness of simplicial sets and K” |
| Layer 3, §5.7.9, §5.8.1 | Part InfinityCategoryFoundations §14.3 | yes | yes | no tag given; “Local smallness and the recognition theorem” |
| Layer 4, §4.2.1, §6.1.1 and 2 more | Part InfinityCategoryFoundations §14.4 | yes | yes | 1 of 1 tags there; “Smallness conditions on inner fibrations” |
| §1.1.4, §1.1.5, §1.2.3 and 11 more | Part CartesianFibrations §1.1 | yes | yes | 7 of 7 tags there; “Cartesian edges and their elementary calculu” |
| §1.2.8, §1.2.9, §1.3.3 and 7 more | Part CartesianFibrations §1.2 | yes | yes | 7 of 7 tags there; “The morphism-space criterion, transitivity a” |
| §1.3.8, §1.5.2, §3.2.7 and 23 more | Part CartesianFibrations §1.3 | yes | yes | 8 of 8 tags there; “Cartesian fibrations: stability and relation” |
| §4.1.8, §4.2.7, §4.3.5 | Part CartesianFibrations §1.4 | yes | yes | 2 of 2 tags there; “Exponentiation” |
| Layer 4, §4.1.2, §5.5.5 | Part CartesianFibrations §2.1 | yes | yes | 2 of 2 tags there; “Locally cartesian fibrations and their compo” |
| §4.1.13, §4.2.2, §6.4.4 | Part CartesianFibrations §2.2 | yes | yes | 2 of 2 tags there; “Equivalences detected on fibers” |
| §4.1.8, §4.1.9, §4.2.1 and 8 more | Part CartesianFibrations §2.3 | yes | yes | 6 of 6 tags there; “Equivalences of inner fibrations over a base” |
| §1.4.5, §4.1.11, §4.3.5 and 3 more | Part CartesianFibrations §3.1 | yes | yes | 2 of 2 tags there; “Covariant and contravariant transport” |
| §4.1.11, §4.2.8, §4.3.3 and 2 more | Part CartesianFibrations §3.3 | yes | yes | 3 of 3 tags there; “The homotopy transport representation `hTr`” |
| §4.2.5, §6.5.1 | Part CartesianFibrations §4.1 | yes | partly | tags 035J, 02T1 there; §4.1.10 gives `sTr` in the universe of `E` and `C`, §4.2.5 asks only for small fibers: R01 |
| §4.1, §4.1.12, §4.1.13 and 2 more | Part CartesianFibrations §4.2 | yes | yes | 5 of 5 tags there; “The homotopy colimit `holim→(F)` and the wei” |
| §5.1.3 | Part CartesianFibrations §4.2.17 | yes | yes | 1 of 1 tags there; “Prove the comparison with the Grothendieck c” |
| §4.2.5, §5.6.1 | Part CartesianFibrations §4.3 | yes | partly | tag 037P there (§4.3.12), stated for `E` in `SSet.{u}`; §5.6.1 uses it for essentially small `E`: R01 |
| §6.4.1 | Part CartesianFibrations §5.1.4 | yes | yes | no tag given; “Prove that `sSet⁺` is cartesian closed and l” |
| §6.3.1, §6.3.2, §6.5.2 | Part CartesianFibrations §5.2 | yes | yes | no tag given; “Marked anodyne extensions and marked fibrati” |
| §6.7.1 | Part CartesianFibrations §5.2.4 | yes | yes | no tag given; “Prove that the class `𝒜` of §5.2.3 is the cl” |
| §6.5.5 | Part CartesianFibrations §5.3 | yes | yes | no tag given; “The cocartesian and cartesian model structur” |
| §6.5.5 | Part CartesianFibrations §5.4 | yes | yes | no tag given; “Mapping spaces, equivalences and enrichment” |
| §4.3.4, §5.5.2 | Part CartesianFibrations §6.1 | yes | yes | 2 of 2 tags there; “Exponentiability and relative exponentials” |
| Layer 6 | Part CartesianFibrations §6.2 | yes | yes | no tag given; “Base change” |
| Layer 6, §6.2.6, §6.3.1 and 2 more | Part CartesianFibrations §6.2.2 | yes | yes | no tag given; “Prove that in a pullback square of marked si” |
| Layer 6, §6.2.6, §6.6.1 | Part CartesianFibrations §6.2.6 | yes | yes | no tag given; “Prove the extension of equivalences (Cisinsk” |
| Layer 6, Downstream consumers, Scope and ownership | Part CartesianFibrations §6.3 | yes | yes | no tag given; “Extension properties of cocartesian fibratio” |
| Layer 6, §6.2.3, §6.8.2 and 2 more | Part CartesianFibrations §6.3.1 | yes | yes | no tag given; “Prove the extension of cocartesian fibration” |
| Layer 6, §6.2.4, §7.1.13 and 1 more | Part CartesianFibrations §6.3.3 | yes | yes | 1 of 1 tags there; “Prove that cartesian and cocartesian fibrati” |
| Layer 6, §6.4.2, Scope and ownership | Part CartesianFibrations §6.3.4 | yes | yes | 1 of 1 tags there; “Prove that cartesian and cocartesian fibrati” |
| Layer 6, §6.4.2, Scope and ownership | Part CartesianFibrations §6.3.5 | yes | yes | 1 of 1 tags there; “Prove that equivalences of cocartesian fibra” |
| Layer 6, §6.4.2, Scope and ownership | Part CartesianFibrations §6.3.7 | yes | yes | no tag given; “Prove the extension of morphisms along categ” |
| §5.4.1, §5.5.3 | Part CartesianFibrations §7.1 | yes | yes | 3 of 3 tags there; “Categories of elements as left covering maps” |
| §5.4.2, §5.5.3 | Part CartesianFibrations §7.2 | yes | yes | 2 of 2 tags there; “Classification of left covering maps and cov” |
| §2.2.2, §2.2.3, §3.2.4 and 8 more | Part CartesianFibrations §7.3 | yes | yes | 8 of 8 tags there; “Parametrized transport and the `hKan`-enrich” |
| §6.4.4 | Part InfinityCategoryFoundations §10.4 (comparison of slices with oriented fiber products) | yes | no | that comparison is the slice diagonal of §10.3.6; §10.3 is cited in the same line: C03 |
| Exact supplier contracts, §5.5.2 | ModelCategoryTheory, Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes | yes | on main; the small object argument |
| Exact supplier contracts, §4.3.5, §4.3.7, §4.3.8, §5.2.10 | ModelCategoryTheory, Part KanQuillen §1.2.1, §2.3.2 | yes | yes | at the head of the open pull request that adds the Part; a Kan fibration is trivial exactly when it is a weak homotopy equivalence |
| Exact supplier contracts, §5.2.10 | ModelCategoryTheory, Part MonoidalModelCategories §3.1.1, §5.1.4 | yes | yes | at the head of the open pull request that adds the Part; pullback-power form, fibrant-cofibrant objects locally Kan, weak equivalences are simplicial homotopy equivalences |
| Exact supplier contracts, §7.0, §7.0.1 | EnrichedCategories §1.1.1 | yes | yes | at the head of the open pull request that adds it; `CenterUnitGradedNatTrans V F G` |
| Scope and ownership, Layer 6, Layer 7 | GeneralizedCohomology §2.11 | yes | yes | on main; a boundary, not a supplier; its new paragraph cites §3.0.1, §4.3.11, §4.3.12, §7.3.3 here, all present |

## Not verifiable

- Cisinski, *Higher Categories and Homotopical Algebra*, §5.2–§5.3 and Thm 5.4.5 (28 locators): not read in this review; the statements of §6.1, §6.8 were checked against Cisinski–Nguyen where both are cited, and by computation otherwise.
- Nguyen, arXiv:1908.06879, Thm 4.45: cited through Part CartesianFibrations §6.2.2 only; not read for this folder.
- The printed pages of the HTT and HA locators (author's PDFs of 2017): only the arXiv text of HTT was read, for the statements, not the pages.
- Kerodon Rem. 8.6.8.7 and Prop. 8.6.7.12, on which the attribution of §7.3.3 to Kerodon's Prop. 8.6.8.3 rests: the statements were read; their proofs use cartesian conjugates (Kerodon §8.6.1–§8.6.6), which no roadmap states. The README says so, and §7.3.3 is proved without them.

Automatic checks set aside as false positives: the reported uses of `_{` and `^{` (583 occurrences in all) every one stand inside a code span, some of which run over a line break; the seven Lean names reported as found nowhere (`Tw.lamMinus`, `Tw.lamPlus` and five theorems under `Tw`) are declarations of this roadmap's own `Suggested.lean`, which elaborates.

## Source issues

- **Gap** in Cisinski–Nguyen at Thm 2.9 and Thm 2.11, pp. 10–11: the source says the two restrictions over the edge have the same cartesian and cocartesian edges, while its proof uses them as marked right fibrations; it should be that the restriction is also a cartesian fibration (`X = Δ^{1,2}`, `Y = X ⊔ pt` over `Δ[2]` otherwise contradicts Thm 2.9); affects a stated result.
- **Misprint** in Kerodon at Def. 5.6.6.1 (tag 038A), p. 1284: the source says the comparison map goes from `Fun(F(X), F(Y))` to `Hom_𝒮(X, Y)`; it should be to `Hom_𝒮(F(X), F(Y))`; affects nothing.
- **Misprint** in Kerodon at Def. 8.6.8.1 (tag 019V), p. 2103: the source says "cartesian vibration"; it should be "cartesian fibration"; affects nothing.

## For the human reviewers

- **Licence.** Kerodon (kerodon.net, PDF of 25 June 2026) carries 469 of about 590 locators; it is an online text with stable tags and no printed edition. Its terms of use were not settled here; no passage is copied.
- **Licence.** Layer 6 rests on Cisinski–Nguyen, arXiv:2210.08945, cited as a preprint; the README gives no journal reference.
- **Scope of sections.** README §1.1–§1.5 and §2.1–§2.2 treat the subjects of Kerodon §5.4.1–§5.4.9 in the same order (eight sections against nine); the `*Needs:*` chain forces the order. Whether that parallel is acceptable is a human's call.
