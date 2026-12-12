# DESIGN-StefanichRings — design report

## What the design covers

`packages/StefanichRings/design/README.md` and `design/plan.json` plan **7 layers, 36 targets and 64 Checks**, with 3
gap entries. All three gaps are sections planned in this roadmap (supplier `StefanichRings`). The worker's validator
returns no problem: `design of StefanichRings: 7 layers, 36 targets, 64 tests, 3 gaps (3 for suppliers)`.

- **Layer 0, Stefanich rings, Gestalten and their maps.** `StRing` is named, with existence cited from
  PresentableNCategories §5.3. The layer then defines Gestalten and `O(X)_n`, maps and relative algebras (with
  naturality and transitivity), Stefanich algebras over a base (Gest Prop 6.2), κ-presented algebras, and base change
  with its comparison maps.
- **Layer 1, limits, shifting and lemmas on presentable 2-categories.** The initial ring and Gest(C), levelwise
  limits, constant Gestalten of κ-small anima, and the instance of Gest Lemma 6.3. Shifting (Prop 6.4) comes with its
  effect on the five classes. Two general sections: §1.4 (local systems over κ-small anima in objects of `2Pr`) and §1.7
  (Gest Lemmas 6.11 and 7.6).
- **Layer 2, n-affine maps.** Definition 6.5 with the internal reformulation, affine truncation, and Prop 6.6.
- **Layer 3, n-prim and n-proper maps.** Def 6.9, Prop 6.10, Def 6.12 with iterated diagonals as sphere cotensors,
  Prop 6.13, Lemma 6.15, rigid commutative algebras (compared with EnhancedDerivedSheaves *IsRigid*), and Prop 6.14.
- **Layer 4, n-suave and n-étale maps and ambidexterity.** §4.1 (duals reverse adjunctions), Def 6.16 with the
  coalgebras, Prop 6.18, Def 6.19 with Prop 6.20, Prop 7.5, Lemma 6.22, and Prop 6.21.
- **Layer 5, levels of affineness and Gestalten of anima.** 1-affineness at all levels (Warning 6.8) and
  Prop 8.1 (1). Constant Gestalten of anima are 0-étale and 1-proper, with a Künneth formula and a 0-prim criterion.
  Finite and κ-small sets are 1-affine, and 0-affine under κ-semiadditivity. Classifying anima `B^{n+1}(G)` are
  0-proper and not n-affine, and their disjoint union is n-affine for no n (Gest §§8.2–8.5).
- **Layer 6, bridges.** `1Aff_V` embeds into Gestalten. The six two-level classes of AnalyticStacks §7.3 are compared
  exactly with those here. Descendable maps form a bridge to EnhancedDerivedSheaves §E5:descent.

**Suggested.lean** states nothing (README Conventions, "Formal statements"). I checked the pins: Tau Ceti has
quasicategories, `SSet.SymmetricMonoidal` and `SSet.InfinityOperad`, `SSet.spaces` and `SSet.catInfty`. Neither
library has algebras over an ∞-operad, κ-compact objects of a quasicategory, presentable ∞-categories, or module
∞-categories. A grep for Presentable/CAlg/κ-compact in `TauCeti/AlgebraicTopology/Quasicategory/` finds only the 1-categorical
`CategoryTheory/Presentable` files.

## Inputs read

- **Target and filed issue.** `packages/StefanichRings/target.md` and `reports/TARGET-StefanichRings.md`, plus the
  filed issue #31587 in full (read with `gh issue view`, read-only). The operator's text says:
  - "RationalAnalyticPrismatization is replaced, not consumed";
  - the roadmap is statement-level with no proof routes;
  - "Takes over from RationalAnalyticPrismatization (all at the same generality)".
- **PresentableNCategories** at its pull-request head (`roadmaps show`, which differs from the board copy in §5.3
  and §6.1): all of Layers 0–8, Scope and ownership, and the supplier contracts.
- **RationalAnalyticPrismatization (main).** Summary, Conventions, and all of Layer 0.
- **EnhancedDerivedSheaves (main).** §§E5:abstract.1–.2, E5:presentability.2, E5:presentability.4 and E5:descent.
- **AnalyticStacks (main).** Conventions, §§0.12, 7.1–7.3.
- **GeneralizedCohomology (main).** §2.11, on relative adjunctions.
- **QuasicoherentSheavesOnPrestacks** (open, earlier in the order): headings and searches. It has no Stefanich-ring,
  1-affineness or sheaves-of-categories content.
- **Sources.**
  - Gest: Definition 1.26, Remark 3.14 to Definition 3.13, Theorem 3.4 and Example 3.5, Proposition 4.1 to
    Remark 4.9, Remark 5.6, all of Lecture VI, §7.2 to §7.4, Lecture VIII §§8.1–8.10, and the appendix
    (Corollaries 8.14–8.16).
  - RC26a §2.5.1 (Definition 2.5.1, Remark 2.5.2, Lemma 2.5.3).
  - Gai15: Definition 1.3.7 and Theorems 2.1.1–2.2.6.
  - Ste23: the list of theorems.

## Ownership

- **RationalAnalyticPrismatization (main, earlier in the order).** Its Layer 0 states most of Layers 0–4, at its own
  uncountable κ and over an arbitrary base. The design takes these over, as the operator's filed text decides, and
  lists every coincidence in a table in Scope and ownership. The PresentableNCategories precedent is followed: there,
  RationalAnalyticPrismatization "states the cases for its κ" and does not consume.
  - This leaves two roadmaps stating the same theory until RationalAnalyticPrismatization is revised to cite this
    one. The brief's default rule says an open roadmap cites the one on main; here the operator's explicit decision,
    recorded in the issue and the target, overrides that default. The reviewer should know that this is deliberate.
  - The design adds the following over RationalAnalyticPrismatization:
    - every regular κ where marked;
    - Lemma 6.15, Prop 8.1 (1), Prop 7.5 and Lemma 6.22 as targets;
    - the rigidity definition and its comparison;
    - Gestalten of anima;
    - 1-affineness at all levels;
    - both bridges.
- **PresentableNCategories §5.3** owns the existence of `StRing`, its limit and sequence descriptions, and the
  insertions. §0.1 cites it and does not restate it.
  - Note for PresentableNCategories: at its head, §5.3 still says `StRing` is "of RationalAnalyticPrismatization
    §0.1", and its Scope says Stefanich rings are RationalAnalyticPrismatization Layer 0's. A later revision of that
    roadmap could point here. This is not a dependency: the id §5.3 is unchanged.
- **Open pull requests.** All 39 open roadmap pull requests the brief lists were covered by `roadmaps grep` over their heads and
  main, for:
  - `1-affine`, sheaves of categories (`ShvCat`), and `de Rham stack`;
  - rigid algebras and "preserve dualizable";
  - "duals reverse adjunctions".

  None of them owns Stefanich rings, Gestalten, 1-affineness, rigid commutative algebras of a presentable 2-category,
  Lemma 6.22, or the duality and adjunction lemma. The only hits were RationalAnalyticPrismatization (above), the meta
  pull requests #5417, #4628 and #4629 (which carry roadmaps unchanged), and unrelated uses of "rigid".
- **No `Suggested.lean` declaration** carries the name of another roadmap's declaration; the file states nothing.
- **Nonexistent family Parts.** Gestalten, EnrichedCategoryTheory, HigherCategories and SixFunctorFormalisms exist
  nowhere: not on main, not in a pull request, not on the board, not in the merge order. The README therefore names
  no roadmap for them. It says "outside this roadmap", and "a roadmap on the geometry of Gestalten would use every
  layer". The AdjointFunctorsAndLocalizations review made the same correction.

## Deviations from target.md, and why

1. **De Rham Check replaced (correction 6, T5).** The notes assert, in the paragraph after Prop 6.10 (Gest line
   1968–1970), that `X^dR` is 0-prim over k and its diagonal is not, but they do not prove it.
   - The diagonal half is easy: it base-changes to a formal completion, which is not 0-prim.
   - 0-primness of `X^dR` at levels m ≥ 2 needs the level-2 and higher rings of `X^dR` as limits of module
     2-categories over the Čech nerve, a descent or 1-affineness statement nothing here provides. Every non-trivial
     term of that Čech nerve is itself not 0-prim, so the statement is not formal.
   - The issue's trap allows "choose another Check that tells n-prim from n-proper". §3.7 uses
     `Gest_X(Fun(Δ[1], D(k)))` over Gest(D(k)), with the pointwise tensor product:
     - it is κ-presented and 1-affine;
     - it is 0-prim: at level 1 the right adjoint of the unit is evaluation at 0, and levels ≥ 2 follow from §3.2 (i);
     - it is not 0-proper: `δ_*` is colimit-preserving and κ-good but not strictly linear, computed at (0, 1).
   - The de Rham stack is listed as not stated in Scope.
2. **Warning 6.7 and "∗ → B²G_m is 1-affine" are not Checks (T4, T7).** Both need the Stefanich ring of the fpqc stack
   B²G_m (Lectures IV–V, outside this roadmap).
   - I looked for a self-contained example and found none. Over a base that is 1-affine over the initial ring, the
     phenomenon cannot occur: if `f^*_0` is an equivalence and `(B/A)_0 = 1`, then C = V and B = A.
   - Scope says why the example is not stated.
3. **Remark 5.6 (`⋃ Aⁿ`) is not stated.** As the triage found, the notes never prove it (Gest line 1700–1702).
   §5.5 (c), the disjoint union of the `B^{n+1}(G)` (Gest §8.5), plays its role. This is the triage's suggested
   replacement, made rigorous as in item 4.
4. **Gest §8.5 rests on a topos result; the design closes the chain.** The notes prove that `B^{n+1}(ℤ/2)` is 0-proper
   using "countable anima are 0-étale and hence 1-proper" (Gest line 2545), which comes from Corollary 7.8 (étale slices,
   outside this roadmap). The triage did not notice this.
   - §5.3 states the needed facts about constant Gestalten of κ-small anima: 0-suave, a Künneth formula over any base,
     0-étale, 1-proper, and a level-one 0-prim criterion.
   - It derives them from Prop 7.5, from Prop 6.18 (i) with the duality of coalgebras (§4.2) and §0.3, and from a
     general lemma §1.4: in an object of `2Pr`, Kan extensions along maps of κ-small anima are ambidextrous, and the
     fold is left adjoint to the diagonal.
   - The key point: every condition of 0-suaveness lives at the levels `A_{m+1}`, m ≥ 1, and these are objects of `2Pr`.
   - §5.5 then follows the notes' induction through Prop 8.1 (1), and states the notes' generalization (G finite
     abelian, `|G|` invertible in R). The hypotheses R ≠ 0 and G ≠ 0 are added and checked.
5. **Lemmas 6.11 and 7.6 are planned (§1.7)**, although target.md (correction 5) calls them proof inputs, not targets.
   Props 6.10 (ii) and 7.5 rest on them, and PresentableNCategories does not state them. The brief requires every chain
   to end at a stated result, and plans in this roadmap any statement whose owner is a roadmap still in a pull request.
   They are numbered results, so "one target per numbered result" holds. §4.1 (duals reverse adjunctions) is planned
   for the same reason: Gest uses it after Definition 6.16 and in the proof of Prop 6.18, and RC26a uses it in
   Remark 2.5.2 (1)–(2).
6. **T7's characterization of 1-affineness is corrected.** target.md reads "X is 1-affine over Gest(A) iff
   `Mod_{O(X)_1}(A_2) → O(X)_2` is an equivalence and the same holds at every higher level". Read on underlying
   ∞-categories, this is the condition of Prop 6.6 (i), whose converse Gest Warning 6.7 refutes (at level 0; by shifting,
   also at level 1). §§2.1 and 5.1 state the reformulation of Gest p. 51 instead: the counit is an equivalence of
   commutative algebras inside `A_{m+2}`, for every m ≥ 1.
7. **T8 (bridge): the two 0-suave notions differ.** RC26a Remark 2.5.2 (2) calls them "identical", but RC26a's 0-suave
   includes 1-étaleness (Definition 2.5.1 (3), RC26a line 902), which Gest's Definition 6.16 does not ask.
   - Under the κ-presented 1-affine hypotheses the two level-one conditions are equivalent: a left adjoint of `f^*`,
     and a right adjoint of `f_!`. The reason is that `f_{1,♯}D(Y)` is dualizable with dual `D(Y)` (Lemma 6.22 applied
     to `f^*_1`, then §4.1).
   - So §6.2 (d) states: AnalyticStacks-0-suave ⟺ (0-suave and 1-étale) here, and the 0-étale notions agree.
   - The other four classes agree exactly, as §6.2 states.
   - The diagonals `Y → Y^{S^n/X}` are identified with Gest's iterated diagonals (§3.3, by `S^k = ∗ ⊔_{S^{k−1}} ∗`).
     The design reads AnalyticStacks' "every diagonal" as including f itself (`S^{−1} = ∅`).
   - κ-presentation matches through §0.4: a fully faithful κ-good functor preserves and reflects κ-compact objects.
8. **Prop 6.10 (ii) index slip.** The notes print "commutes with `StRing_{A/} → CAlg(A_m)` for m ≥ n" (Gest line
   1955–1956). At n = 0 this would include `CAlg(A_0)`, which is meaningless since `A_0` is a commutative monoid. The
   proof forms `(B/A)_m = colim (B(i)/A)_m ∈ CAlg(A_{m+1})` for m ≥ 0 (Gest line 1986), and §3.2 states that form.
9. **Smaller changes.**
   - T1: "`StRing_{A/}` is κ-compactly generated" is stated for uncountable κ, as part of Prop 6.2.
   - T2: the spectrification of Gest §6.2 is kept as a description. The comparison maps that Props 6.6 (ii), 6.10 (iii)
     and 6.18 (i) assert to be equivalences are constructed (§0.5).
   - T9: "for instance any A under Gest(Sp)" is dropped. It needs "Sp-modules are the stable categories", an
     EnhancedDerivedSheaves addition of PresentableNCategories that is not on main.
   - T9: the permanence statements are the ones EnhancedDerivedSheaves §E5:descent gives: base change through
     exactness of `g^*_0`, composition through `Mod_{(B/A)_0}(A_1)`, and the intermediate-algebra direction.
   - Lemma 6.3 is written with `Mod_{A_n}(nPr) → A_{n+1}`. Gest's `Mod_{A_0}(1Pr)` at n = 0 only makes sense as
     `Mod_{A_0}(Ani)`, the counit of PresentableNCategories §5.2.
10. **Proof routes.** None is written, as the operator asked. There are three short exceptions where the notes' proof
    uses material outside this roadmap, or a construction that is not a target:
    - §4.7 names the kernel functor of Gest's proof of Prop 6.21;
    - §5.3 says how (a)–(c) follow without Corollary 7.8;
    - §5.5 gives the computation behind (a)–(c).

## Notions moved down from later roadmaps

None. No supplier later in the merge order is cited.

## Proposed Part IIs

None. The geometry of Gestalten is a separate Part of the family, not a continuation of this one in its own
direction:
- effective epimorphisms and locality;
- étale slices;
- fpqc Stefanich rings;
- transmutation and Cartier duality;
- Prop 8.1 (2), whose proof needs Cor 8.14 under an unprinted "eventually suave" hypothesis.

PresentableNCategories could absorb §§1.4, 1.7 and 4.1 in a later revision, after which this roadmap would cite them.

## Gaps

All three are planned here as sections of their own (`supplier: StefanichRings`), each saying where it belongs:

- `local-systems-in-presentable-2-categories` → §1.4 (belongs with PresentableNCategories Layers 1 and 7). Needed by
  1.4, 5.3 and 5.4.
- `adjoints-and-colimits-in-presentable-2-categories` → §1.7 (PresentableNCategories Layer 7). Needed by 1.7, 3.2 and
  4.5.
- `duals-and-adjoints-in-presentable-n-categories` → §4.1 (PresentableNCategories Layers 6 and 7). Needed by 4.1, 4.2
  and 6.2.

No supplier on main is asked for an addition.

## Adversarial pass

Witness lines are positions in the worker's extractions.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: indexing | X = Gest(D(k)), Y = Gest(D(k[x])) | `O(X)_0` = (k, ·); `O(X)_1 = D(k)`; `O(X)_2 = Mod_{D(k)}(1Pr)`; `f^*_0 = − ⊗ k[x]`; `(Y/X)_0 = k[x]` | consistent with Gest line 1715–1736 | witness in Conventions |
| 0.1 `StRing` | initial ring, terminal ring, union | initial `(∗, Ani, 1Pr, …)`; terminal `(∗, 0, 0, …)`; the ring of 5.5 (c) is in no image | holds | Check moved to 5.5 |
| 0.2 relative algebras | R → S; the identity | `(B/A)_0 = f_{0,*}(S) = S`, not R; `(A/A)_n = 1` | holds | index-direction Check |
| 0.3 Prop 6.2 | A initial; A = Gest(D(R)), n = 1; B = Gest(Fun(Δ[1], D(R))); κ = ℵ₀ | initial: PresentableNCategories §5.3; S ↦ `(B/A)_0 = S`; `lim_{Δ[1]} R = R` but `B_1 ≠ D(R)`; at ℵ₀ the proof needs underlying κ-compactness, which fails (free E∞ on the sphere) | embedding needs uncountable κ | split: limit description for every κ, embedding for uncountable κ |
| 0.4 κ-presented | k[x]; `k[x_i]`, `|I| ≥ κ` | `⊕_ℕ k` is ℵ₁-compact; dimension `|I|` is not κ-compact | holds | — |
| 0.5 base change | k[x], k[y] over k | level 0: pushout of monoids has `π_0` = {p(x)q(y)}, which misses x + y; level 1: `D(k[x, y])` | not levelwise | Check |
| 1.1 initial ring, Gest(C) | C = Ani, `1Pr`, `D(k)` | Gest(Ani) = 𝟙; Gest(1Pr) has 0-th term `(Ani^κ)^≃` | holds | Check (a first draft misstated Gest(Ani); corrected) |
| 1.2 levelwise limits | empty diagram; `lim D(k[t]/t^j)` | terminal ring; `(B/A)_0 = k[[t]]` (Mittag-Leffler, no lim¹); `k((t)) ⊗ k[t]/t^j = 0` | holds | — |
| 1.3 constant Gestalten | K = point; K = Bℤ/2 over D(ℚ) | `Fun(Bℤ/2, D(ℚ)) = D(ℚ)²`; `ℚ^{hℤ/2} = ℚ` | holds; κ-small limit computed in `Cat∞` needs uncountable κ (PresentableNCategories §1.3) | — |
| 1.4 local systems in `2Pr` | N = 1Pr with L two points; N = Ani; L = Bℤ/2 | fold ⊣ Δ, both κ-good; product not colimit-preserving; `∗ ⊔ ∗` (2 points) ≠ `∗ × ∗` (1 point) in Ani | fails for N only in `1Pr` | hypothesis N ∈ `2Pr`; componentwise-adjoint bullet added |
| 1.5 Lemma 6.3 | A = Gest(V), n = 1; n = 0 | identity functor; n = 0 reads `Mod_{A_0}(Ani) → A_1` | holds | notation `Mod_{A_n}(nPr)` |
| 1.6 shifting | Gest(C); 𝟙 | σ Gest(C) = Gest(`Mod_C(1Pr)`); `(σB/σ𝟙)_0 = (B/𝟙)_1 = C`; σ𝟙 = Gest(1Pr) | holds; "adjoint in `A_{m+1}`" level-independent (PresentableNCategories §§7.1–7.2) | bullet on the five classes |
| 1.7 Lemmas 6.11, 7.6 | fold over two points; polynomial tower | `F F^R a = a ⊔ a`; `F^R F = − ⊗ k[x_1, x_2, …]` | holds; κ-small colimits of κ-compact 1-cells are κ-compact | — |
| 2.1 n-affine | id; D(S) over D(R); Gest(Sp) over 𝟙; ∅ over 𝟙; ∅ over Gest(Ani_∗) | `(A/A)_n = 1`; `D(S) = Mod_S(D(R))`; Sp stable vs `Mod_M(Ani)` (∅ ≠ ∗); `(∅/𝟙)_0 = ∗` = unit; over Ani_∗: ∗ ≠ S⁰ and `Mod_∗(Ani_∗) = 0` | holds | internal reformulation (deviation 6) |
| 2.2 Prop 6.6 | base change of rings; formal completion | `S ⊗^L_R T`; comparison kills k((t)) | not stable under colimits of Gestalten | Check |
| 3.1 n-prim | id; G_a at κ = ℵ₀ | restriction sends k[x] to `⊕_ℕ k`, not compact | internal ≠ external | Check |
| 3.2 Prop 6.10 | G_a; formal completion; index of (ii) | `f_*` = restriction; `(t^i)_i ∈ lim_j ⊕ k[t]/t^j \ ⊕ k[[t]]`; `CAlg(A_0)` meaningless | index slip corrected (deviation 8) | — |
| 3.3 n-proper, diagonals | k = 0, 1, 2; Y = X; Δf an isomorphism | `Y^{∅/X} = X`; `Y^{S^0} = Y ×_X Y`; `Y^{S^1} = Y ×_{Y×Y} Y` | holds | — |
| 3.4 Prop 6.13 | G_a | diagonal `k[x, y] → k[x]` is κ-presented 0-affine | holds | — |
| 3.5 Lemma 6.15 | candidate Check ∅ → ∗ over 𝟙 | the right adjoint of `Ani → 0` picks ∗ ≠ ∅, so the map is not 0-prim and has no section: two hypotheses fail | the candidate tests nothing | no Check |
| 3.6 rigid | D(k[x]); `Fun(Δ[1], D(k))` | `k[x] = k[x, y]/(x − y)` is perfect; `δ_* F(a, b) = F(max(a, b))`; lax map at (0, 1) for G corepresented by (1, 1): `0 → k` | (i) holds, (ii) fails for Fun(Δ[1]) | Check |
| 3.7 Prop 6.14 | Gest_X(Fun(Δ[1], D(k))); G_a | 0-prim (level 1 is (i); levels ≥ 2 from §3.2 (i)), not 0-proper | n-prim ≠ n-proper | replaces the de Rham Check |
| 4.1 duals and adjoints | Δ : Ani → Ani² in `1Pr` | `Δ^∨(a, b) = a ⊔ b` from `(a × x) ⊔ (b × x) = (a ⊔ b) × x`; ⊔ ⊣ Δ ⇒ fold ⊣ Δ; no left adjoint L of the fold (`Map(L∗, (∗, ∗))` would be two points) | direction reverses | Check |
| 4.2 n-suave | id; G_a; k × k | `(∏_ℕ k) ⊗ k[x] ≠ ∏_ℕ k[x]`; `(B/A)^!_0 = k ⊕ k`; `(B/A)^!_1 ≅ D(k)²` via §4.7 | holds | first draft justified the m = 1 counit by self-duality of `(B/A)_1`, but the bullet needs `(B/A)^!_1` dualizable; fixed through §4.7 |
| 4.3 Prop 6.18 | base change by duals | `(B⊗C/C)_m = Hom(g^*(B/A)^!_m, 1)` | used in 5.3 (b) | — |
| 4.4 n-étale, Prop 6.20 | G_a | 1-étale (0-proper ⇒ 1-étale), not 0-suave, hence not 0-étale | holds | — |
| 4.5 Prop 7.5 | empty limit; A × A | `(∅/X)^!_m` initial; `(A×A/A)^!_m = 1 ⊔ 1`; at m = 0 over 𝟙 the dual of `∗ ⊔ ∗` is `∗ × ∗ = ∗`, matching 5.4 | holds | — |
| 4.6 Lemma 6.22 | D(k) → D(k)²; D(k) → D(k[x]) | ⊕ keeps perfect complexes; `k[x] ↦ ⊕_ℕ k` is not dualizable and there is no left adjoint | left adjoint needed | Check |
| 4.7 Prop 6.21 | G_a at m = 0, 1; id | m = 1: restriction is two-sided adjoint (Gest Cor 4.6); m = 0: no left adjoint | range m ≥ n + 1 sharp | Check |
| 5.1 1-affine | Gest(V) | `O_2 = Mod_C(1Pr)` | underlying-category version insufficient (Warning 6.7) | internal formulation |
| 5.2 Prop 8.1 (1) | diagonal of `B^{n+1}(G)` | fibre `B^n(G)` (by 5.3 (b)) | holds | — |
| 5.3 anima | L = ∅; two points over 𝟙; φ = id | the limit over two points in Ani is the product, not colimit-preserving: 0-étale but not 0-prim | holds | own derivation (deviation 4) |
| 5.4 sets | finite over D(k); ℕ over D(ℚ); two points over 𝟙 | `k^I`; `(∏ℚ)/(⊕ℚ)` killed by every `e_j`; `∗ × ∗ = ∗` = unit | κ-semiadditivity needed (D(ℚ) is semiadditive, not κ-semiadditive) | hypothesis |
| 5.5 `B^{n+1}(G)` | (ℤ/2, ℚ); R = 0; G = 0; n = 0 | `Fun(Bℤ/2, D(ℚ)) = D(ℚ)²`; `R^{hG} = R`; `H_*(B^j G; R) = R` for j ≥ 1; R = 0 gives all maps isomorphisms; G = 0 gives points | R ≠ 0, G ≠ 0 needed | hypotheses added |
| 6.1 `1Aff_V` | X = Spec R | `O_1 = D(R)`, `O_2 = Pr_X` | holds | — |
| 6.2 comparison | ℤ[T] over ℤ; id; Λ × Λ over Λ | both sides: 0-prim, 0-proper, 1-étale, not 0-suave; all six for id; 0-étale and 0-proper | holds; 0-suave differs by 1-étale | (d) (deviation 7) |
| 6.3 descendable | ℤ → ℤ/p; fracture square; Fun(Δ[1]) | `I^{⊗m} → ℤ` is multiplication by `p^m`; ℤ lies in the thick ideal via `0 → ℤ → ℤ[1/p] ⊕ ℤ_p → ℚ_p → 0`; `(B/A)_0 = k` | holds; depends only on level 0 | Check |

Context: every statement is prose with its hypotheses in the sentence; there is no Lean `variable` block, since
Suggested.lean states nothing. Generality: the README's generality equals plan.json's. Statements needing uncountable κ
are the unmarked theorems; definitions, levelwise limits and shifting are marked "every regular κ".

## Sources

All five cited works are in the manifest and certified: Gest, Ste23, RC26a, Mat16 and Gai15. Nothing is missing, and no
`needs-references.toml` was written.

`sources.toml` now lists only what the README cites:
- Gest: added Theorem 3.4, Example 3.5, Corollary 4.6, Remark 4.9, Lemmas 6.11 and 7.6, Remark 9.6, and the boundary
  items;
- dropped Ste23 Definition 2.1.1, RC26a Lemma 2.5.3 and Mat16 Proposition 3.20;
- added RC26a §2.5.1.

Printed pages equal PDF pages for Gest and Gai15 (running heads checked). Witnesses:
- Gest:
  - Definition 6.1, line 1712; Proposition 6.2, line 1740; Lemma 6.3, line 1791; Proposition 6.4, line 1808;
  - Definition 6.5, line 1862, with its reformulation at line 1871; Proposition 6.6, line 1878;
  - Warnings 6.7–6.8, line 1888–1896; Definition 6.9, line 1944; Proposition 6.10, line 1952;
    Lemma 6.11, line 2035; Definition 6.12, line 2057; Propositions 6.13–6.14, lines 2061 and 2081;
  - Lemma 6.15, line 2096; Definition 6.16 and the discussion after it, line 2115–2132; Proposition 6.18, line 2147;
    Definition 6.19 and Proposition 6.20, line 2214–2216; Proposition 6.21, line 2225 (kernel functor, line 2238);
    Lemma 6.22, line 2252;
  - paragraph after Theorem 7.1, line 2270–2273; Proposition 7.5, line 2358; Lemma 7.6, line 2379;
  - §§8.2–8.5, line 2522–2560; Proposition 8.1, line 2566; Corollaries 8.14–8.16, line 2840–2895;
  - Theorem 3.4 and Example 3.5, line 742–790.
- RC26a: Definition 2.5.1, line 897; Remark 2.5.2, line 906–925.
- Gai15: Definition 1.3.7, line 527; Theorems 2.1.1–2.2.6, line 623–642.

## Checks of the result

- Dependency check (`gate --candidate … --only StefanichRings`):

      candidate: StefanichRings is not in the merge order yet; checked as if placed after PresentableNCategories (the intake inserts it when its design is accepted)
      depcheck: 37 roadmaps, 164 edges, 0 problem(s)

  There is no UPWARD and no CYCLE line.
- `roadmaps resolve` on the design README: "Cross-roadmap citations found nowhere: None. Lean names found nowhere:
  None." The tool did not check library names. I checked each by grep at the pins:
  - Mathlib: `SSet.Quasicategory`, `CategoryTheory.Bicategory.Adjunction`, `CategoryTheory.Pseudofunctor.mapAdjunction`,
    `Bicategory.Opposite.bicategory` (root namespace) and `Cardinal.IsRegular`;
  - Tau Ceti: `SSet.spaces`, `SSet.catInfty` and `TauCeti.Biequivalence`.
- Full gate on a scratch copy, with a placeholder `Suggested.lean` and `metadata.toml`: every text check is 0. The
  only failures are `depcheck` (NOT IN ORDER, expected at the design stage) and `git` (an artefact of the scratch copy).
- `design.validate_plan`: no problem.

## Risks

- The only source for Layers 0–5 is lecture notes. The locators are tied to the February 2026 copy (sha a993f882…).
- PresentableNCategories is still a pull request. Its section ids were read at its head; §§1.3–1.5, 2.1–2.2, 3.2–3.5,
  4.1, 5.1–5.5, 6.1–6.4, 7.1–7.4 and 8.1–8.2 are cited.
- The derivation in §5.3, needed for §8.5, is the design's own and is not in the notes. The package and its reviewer
  should check it carefully:
  - the Künneth formula over a non-point base, obtained through duals of coalgebras;
  - level independence of the 0-suave conditions.
- RationalAnalyticPrismatization and this roadmap both state the same theory until the former is revised (Ownership).
- No suspicious instructions were found in any input. The filed issue contains the operator's scope decisions, which
  were read as data and checked against the sources.
