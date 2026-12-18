# Review of TannakaDualityForStacks (pull request #7182 at d9d97ef)
**Verdict:** needs changes

**Summary.** Changes are needed. On the mathematics: §0.1 asks for a projection formula that is false for quasi-compact open immersions. §1.2 claims that HR Lemma 4.2 descends essential surjectivity, which the lemma does not say. The definition of "local for the étale topology" in §2.1 is stricter than Lurie's and refutes its own Check. Two Checks (§§1.3–1.4) forget the structure map to the base field. §4.5's proof route rests on Lurie's derived Tannaka duality, which nothing in the roadmap or its suppliers states, and §2.4 states HR Theorem 10.2 without its hypotheses. On planning: the tensor structure on quasi-coherent sheaves of stacks (§0.1) is something an earlier roadmap already expects from SchemeAndStackFoundations, and Bhatt's adic and product theorems are statable at the pins but missing from `Suggested.lean`. There are also nine small corrections and three format notes, none blocking. Beyond the usual approval, nothing is left for a human to decide.

## R01 (P1) — The projection formula of §0.1 is false for quasi-compact open immersions

An implementer asked to prove the third bullet of §0.1 (line 106), "`f_*(F ⊗ f^*G) ≅ f_*F ⊗ G` holds for `f` a quasi-compact open immersion and for `f` affine", cannot prove it, because the open-immersion case fails when `G` is arbitrary. Counterexample: take `j : U = 𝔸²_k ∖ {0} → 𝔸²_k`, `F = O_U` and `G = k(0) = O/(x, y)`.
- `j^*G = 0`, so the left side is `j_*(0) = 0`.
- `j_*O_U = O` (the section's own Hartogs Check, line 125), so the right side is `O ⊗ k(0) = k(0) ≠ 0`.

The affine case holds for every `G`. The open-immersion case holds for flat `G`: write `G` as a filtered colimit of finite free modules (Lazard); both sides commute with filtered colimits because `j` is qcqs. That flat case covers the vector bundles the Check uses. Smallest repair: "holds for `f` affine, and for `f` a quasi-compact open immersion when `G` is flat (in particular finite locally free)".

## R02 (P2) — The descent lemma of §1.2 claims that essential surjectivity descends, which HR Lemma 4.2 does not say

§1.2 (lines 261–265) asks to prove that "faithfulness, full faithfulness or essential surjectivity of each variant of `ω_X(T)` for all affine `T` … implies it for all algebraic stacks `T`". The final paragraph of HR Lemma 4.2 (HR line 477–480) says "faithful (resp. fully faithful, resp. an equivalence)". Descending objects needs Lemma 4.2(iii), which assumes `ω_{X,≃}(T′′)` fully faithful and `ω_X(T′′′)` faithful. In the proof of Theorem 8.4, HR invoke the reduction to affine `T` for essential surjectivity only after full faithfulness is known for all `T` (HR lines 1237–1240). So the lemma as written is unsupported, and §3.4's route would lean on it. Repair: replace "essential surjectivity" by "being an equivalence". Alternatively, state the essential-surjectivity case with Lemma 4.2(iii)'s hypotheses on `T′ ×_T T′` and `T′ ×_T T′ ×_T T′`.

## R03 (P2) — The definition of a ringed site local for the étale topology (§2.1) is stricter than Lurie's, and the section's first Check is false under it

Lines 338–340 ask for "a `J`-covering of `U` by objects `U_i` with factorizations `O(U) → R_i → O(U_i)`": one covering object for each `i`, each receiving its own `R_i`. Lurie, Definition 4.2 (Lurie lines 161–171) asks for objects `E_i → E` of the topos whose coproduct maps epimorphically onto `E`. An `E_i` may be empty, so only some of the `R_i` need to receive a factorization.

The two readings differ on the README's own example (line 353): the one-object site with a strictly henselian local ring `R`. Take the family `R_1 = R`, `R_2 = 0` (or `R_2 = R[1/f]` with `f` in the maximal ideal). Then `R → R × R_2` is étale and faithfully flat.
- **Lurie's reading:** take `E_2` empty; the site is local, as Lurie's Remark 4.4 predicts for strictly henselian stalks.
- **README's reading:** the only object is the point, so it would need a ring map `R_2 → R` over `R`, which does not exist. The Check is then false.

Repair: "there is a `J`-covering family `{V_α → U}` each member of which admits, for some `i`, a factorization `O(U) → R_i → O(V_α)`".

## R04 (P2) — §4.5's proof route rests on Lurie's derived Tannaka duality, which no target, supplier or pinned declaration states

The route (lines 608–610) treats quotients `Z/GL_N` "by Lurie's theorem (§2.3 in its derived form [BHL, Theorem 1.2])". §2.3 is the abelian theorem for `QCoh`. The derived statement BHL use in Lemma 5.2 (BHL line 726, citing DAG VIII Theorem 3.4.2) is a different theorem: it is about `Fun^L_⊗(D(X), D(S))`, and its essential image is the functors preserving connective and flat objects. No section here states it. Neither does QuasicoherentSheavesOnPrestacks or EnhancedDerivedSheaves: a search of all roadmaps, on main and at the open heads, finds no statement of it. §4.5's Needs line lists only §2.3. This input is not optional: `BGL_N` in positive characteristic does not satisfy §4.3's compact-generation hypothesis. Repair: add a target in Layer 4 stating Lurie's derived theorem for quasi-compact stacks with affine diagonal [BHL, Theorem 1.2], in the classical form of Convention 5, and cite it in §4.5's Needs.

## R05 (P2) — The tensor structure on quasi-coherent sheaves of an algebraic stack (§0.1) belongs to SchemeAndStackFoundations, where an earlier roadmap already asks for it

§0.1 (lines 94–112) makes this roadmap the owner of the symmetric monoidal Grothendieck abelian structure on `QCoh(X)` and of `f^*` as a tensor functor. StackPointsAndResidualGerbes, which is on main and earlier in the merge order, needs the same object:
- its §0.4 builds the infinitesimal neighbourhoods `ℐ^{n+1}` from `ℐ^{⊗(n+1)}` (its README line 326);
- it asks SchemeAndStackFoundations §1.22 for the tensor product and its compatibility with pullback (its README line 2118).

SchemeAndStackFoundations §1.22 on main has `QCoh`, abelian, with pullback and pushforward, but no tensor product. This roadmap cites StackPointsAndResidualGerbes §0.4 in §§0.4, 1.4 and 3.2. As planned, that §0.4 can obtain the tensor product only from this roadmap's §0.1, which is a cycle; or, once SchemeAndStackFoundations supplies it, from a second owner.

Repair: in this pull request, add the statement to SchemeAndStackFoundations as a new section at the end of its Layer 1, and cite that section from §0.1. The statement: for an algebraic stack `X`, `Stacks.QCoh X` is Grothendieck abelian [Stacks, Proposition 96.15.2 (0781)] and symmetric monoidal under `⊗_{O_X}` with unit `O_X`, the tensor product is cocontinuous in each variable, and `QCoh.pullback` is strong symmetric monoidal. *Needs:* SchemeAndStackFoundations §1.22. §0.1 would keep what is Tannakian: closedness, lax monoidal `f_*`, the projection formula of R01, the lisse-étale comparison as tensor categories, and `CommMon` against affine morphisms.

## R06 (P2) — The Checks of §1.3 and §1.4 identify tensor functors with `k`-points, but the functors here are not `k`-linear

Convention 4 and §1.2 work over `ℤ`, so a cocontinuous tensor functor out of `QCoh` of a `k`-scheme also carries a ring map from `k`. BC Proposition 2.2.3 gives `Hom_{c⊗}(Mod(A), C) ≃ Hom_{Alg}(A, End(1_C))`. Both Checks below are false.
- **§1.3 (lines 290–291).** For `k = ℚ` and `R = ℤ`, no functor `QCoh(𝔸²_ℚ ∖ {0}) → Mod_ℤ` exists, since `Γ(O) ⊇ ℚ` admits no ring map to `ℤ`. Yet `(1, 0)` is a unimodular pair in `ℤ`.
- **§1.4 (lines 319–320).** For `k = 𝔽_4`, §1.4 gives one functor `QCoh(ℙ¹) → Mod_k` per morphism `Spec 𝔽_4 → ℙ¹_{𝔽_4}` over `ℤ`. There are 2·5 = 10 such morphisms (Frobenius twists), while `ℙ¹(𝔽_4)` has 5 points.

Repair: say "`k`-linear cocontinuous tensor functors" (BC's `Hom_{c⊗/k}`), with `R` a `k`-algebra in §1.3; or count morphisms over `ℤ`.

## R07 (P2) — Bhatt's adic and product theorems are statable at the pins but are neither in `Suggested.lean` nor named in its docstring

The Summary (lines 32–33) and §4.4 list `X(A) ≃ lim X(A/Iⁿ)` and `X(∏ A_i) ≃ ∏ X(A_i)` for qcqs algebraic spaces (Bhatt, Theorems 1.1 and 1.3) as end theorems. The docstring of `Suggested.lean` says only that the derived statements of Layer 4 are not statable (lines 43–45). These two statements are not derived. Tau Ceti has `TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`, and two short predicates make the theorems statable. The following elaborates at the pins, importing `TauCeti.AlgebraicGeometry.AlgebraicSpace.Basic`:

```lean
def IsQCSpace (F : SchemePresheaf.{u}) : Prop :=
  ∃ (U : Scheme.{u}) (a : yoneda.obj U ⟶ F), IsAffine U ∧ EtaleAtlas a
def IsQSSpace (F : SchemePresheaf.{u}) : Prop := MorphismProperty.presheaf @QuasiCompact (diag F)
theorem bhatt_prod (F : SchemePresheaf.{u}) (_ : IsAlgebraicSpace F) (_ : IsQCSpace F)
    (_ : IsQSSpace F) {ι : Type u} (A : ι → CommRingCat.{u}) :
    Function.Bijective (fun (x : F.obj (op (Spec (CommRingCat.of (∀ i, A i))))) (i : ι) =>
      F.map (Spec.map (CommRingCat.ofHom (Pi.evalRingHom (fun i => A i) i))).op x) := by
  sorry
```

The adic theorem is stated the same way, with Mathlib's `IsAdicComplete I A` and compatible families over `A ⧸ I ^ n`. Repair: state both theorems (quasi-separatedness of an algebraic space is quasi-compactness of its diagonal, which is a monomorphism). If you judge the predicates out of place, name the two theorems in the docstring with that reason.

## R08 (P2) — §2.4 states HR Theorem 10.2 without its hypotheses

Line 405–406 asks to prove that "full faithfulness of the variant with all natural transformations fails at non-affine maps from fields [HR, Theorem 10.2]". HR Theorem 10.2 (HR lines 1451–1456) assumes `X` quasi-compact and quasi-separated with affine stabilizers. It shows that `ω_X(Spec K)` is not full for some field extension `K/k` of the field of the non-affine point. The proof needs those hypotheses: quasi-compact diagonal makes `x` quasi-affine, and quasi-compactness supplies a closed point disjoint from `x`. With quasi-compact diagonal dropped, the case is HR's open Question 1.8. Repair: "for `X` quasi-compact and quasi-separated with affine stabilizers and a non-affine `x : Spec k → X`, `ω_X(Spec K)` is not full for some extension `K/k`".

## C01 — The two sentences of `## Downstream consumers` do not describe what those roadmaps use

- **ArcTopologyAndDescent.** It is earlier in the merge order. Its §7.8 takes the reconstruction `Hom(X, Y) ≃ Fun^⊗_ex(Perf(Y), Perf(X))` from SchemeAndStackFoundations (it asks SchemeAndStackFoundations for it; its README lines 922 and 1604), not from §4.4 here.
- **AnalyticStacks.** Its §1.2 cites BHL Theorem 1.10 directly, and for animated rings, while §4.2 here is the classical case of Convention 5.

Would you say instead that ArcTopologyAndDescent §7.8 asks SchemeAndStackFoundations for the equivalence that §4.4 states (so the two plans need reconciling when ArcTopologyAndDescent is next revised), and that AnalyticStacks §1.2 uses the derived form of the statement §4.2 proves for classical stacks?

## C02 — §§4.2–4.3 drop the quasi-compactness that BHL Theorems 2.3 and 4.1 assume

BHL Theorems 2.3 and 4.1 are stated for fpqc-algebraic stacks: stacks with a faithfully flat qcqs map from an affine (BHL Definition 2.1), hence quasi-compact. §4.2 (line 551) and §4.3 (line 565) cite them "for an algebraic stack `X`". The README's generality matches BHL's introductory Theorems 1.10 and 1.3, which are stated for spectral algebraic stacks. Either add "quasi-compact" (here and in the Summary) or cite Theorems 1.10 and 1.3 for the stated generality.

## C03 — "Quasi-geometric" is used in §4.3 without definition

Line 567–568 attributes full faithfulness "for quasi-geometric `X`", a term of Lurie's that the README never defines. Say "quasi-compact with quasi-affine diagonal", or define the term where it first appears.

## C04 — The pointer to `Suggested.lean` in §1.4 is attached to the wrong statements

Lines 311–312 put "These are `exists_monoidalIso_pullback`, `eq_of_isMonoidal` and `eq_id_of_isMonoidal`" right after the two extensions (BC Remark 3.4.4 and Corollary 3.4.5). The declarations state BC Theorem 3.4.3 and Proposition 3.1.1 for schemes. Move the sentence after the scheme theorem.

## C05 — The docstring of `Suggested.lean` is silent on the two extensions of §1.4

BC Remark 3.4.4 (any locally ringed space `Y`) and Corollary 3.4.5 (right exact functors on finitely presented sheaves) are §1.4 targets, and the first appears in the Summary. Neither is stated or named as not statable in the docstring (lines 33–45). Name them with what each lacks: a strong monoidal pullback to modules on a locally ringed space, and right exact tensor functors on `QCoh^{fp}`.

## C06 — The second Check of §3.5 omits the excellence the principle requires

Lines 514–516 apply the principle to "`T` proper over `Spec A` with `A` complete Noetherian". The principle (lines 505–507, HR §1, "On the applications") needs `T` locally excellent. An `I`-adically complete Noetherian ring such as `R[[x]]`, with `R` not a G-ring, is not excellent. Say "complete local Noetherian", or "excellent and `I`-adically complete" as HR do.

## C07 — The Stacks locator in §4.1 pairs a theorem number with a section tag

Line 537 cites "[Stacks, Theorem 75.15.4 (09IU)]". Tag 09IU is Section 75.15 ("Generating derived categories"). Theorem 75.15.4 has its own tag. Cite the theorem's tag, or "Section 75.15 (09IU)".

## C08 — The Check of §4.3 says that all quotient stacks in characteristic zero satisfy the hypotheses

Line 578–579 cites QuasicoherentSheavesOnPrestacks §8.4. That section covers `[X/G]` with `X` quasi-projective, carrying a `G`-linearized ample line bundle, and `G` affine of finite type over a field of characteristic zero. A quotient stack of a non-quasi-separated scheme by the trivial group does not have quasi-affine diagonal. Name the class §8.4 covers.

## C09 — The pull request's description omits suppliers

The description says the roadmap "rests on SchemeAndStackFoundations Layer 1 and StackPointsAndResidualGerbes" and uses QuasicoherentSheavesOnPrestacks and EnhancedDerivedSheaves for the derived layer. The README also takes AlgebraicModuliForArithmeticGeometry §7.7 (in §4.1), and SchemeAndStackFoundations Layers 0 and 4 (§§0.2, 0.2a, 0.12, 0.15, 0.21, 4.8, 4.10). Would read: "It rests on SchemeAndStackFoundations Layers 0, 1 and 4, StackPointsAndResidualGerbes and AlgebraicModuliForArithmeticGeometry §7.7, …".

## N01 — Three locators would match the sources' own forms

"[HR, Lemma 4.6(1)]" (line 166) is "Lemma 4.6(i)" in HR. The flat Mayer–Vietoris locator (line 457) can be "[HR-MV, Definitions 1.1 and 1.2]". The HR-MV reference can give its venue (J. London Math. Soc., DOI 10.1112/jlms.12575).

## N02 — The first bullet of §0.2 has no locator

Line 133 has no locator. HR's proof of Theorem 4.10 cites Brandenburg's thesis, Proposition 4.7.5, for "dualizable = vector bundle" on algebraic stacks.

## N03 — `U ↦ O_U` in §4.2 is contravariant

Line 551–552: BHL's functor is on `QAff_{/X}^{op}`, with the cocartesian structure. Say "from the opposite of the category of quasi-affine `X`-stacks".

## Verified sound

| statement | instances tried | values computed (README side / source or computed side) | result | change |
|---|---|---|---|---|
| §0.1 projection formula | `j : 𝔸²∖0 → 𝔸²`, `F = O_U`; `G = k(0)` and `G` a vector bundle | `G = k(0)`: LHS 0, RHS `k(0)`; vector bundle: both `G` | false for general `G` | R01 |
| §0.1 Check, `QCoh(BG)` | `G = 𝔾_m` over `ℤ` | comodules = `ℤ`-graded modules; `p_*O = ℤ[t,t⁻¹]`, a commutative monoid | true | none |
| §0.2 dualizable, coherent | `k` over `k[ε]`; Stacks 0GR6/0GR8/0GR9/0GRB/0GRF | `dim_k k = 1`, free `k[ε]`-modules have even dimension: not dualizable; tags match | true | N02 |
| §0.3 diagonal conditions | doubled-origin plane; `BE`; HR Lemma 4.6(i), Corollary 4.9 proof | chart overlap `𝔸²∖0` quasi-affine, not affine; `G_x = E` not affine | true | N01 |
| §0.4 Totaro–Gross, stratification | Gross Theorem A, Definition 4.1, Remark 4.11; HR Proposition 8.2 | (i)⇔(iii) as stated; doubled-origin plane lacks RP (non-affine diagonal) | true | none |
| §1.1 tameness | `Mod_ℤ`, `A = ℚ`; Lurie Lemmas 5.4–5.5 | `ℚ ⊗ ℤ/p = 0`; cokernel `ℚ/ℤ` torsion, not flat: both conditions fail | true | none |
| §1.2 descent lemma | HR Lemma 4.2 final paragraph | source: faithful/fully faithful/equivalence; README adds essential surjectivity | overclaim | R02 |
| §1.2 Check, Fourier–Mukai | abelian variety `A` of dimension `g` | `Φ(O_A) = k(0)[−g] ≠ O_Â`: not monoidal | true | none |
| §1.3 affine, quasi-affine | HR Corollary 3.6, Lemmas 4.3–4.4; BC Corollary 2.2.4; Check with `k = ℚ`, `R = ℤ` | Hom(Spec ℤ, 𝔸²_ℚ∖0) = ∅; unimodular `(1,0)` exists | Check false | R06 |
| §1.4 scheme theorem | doubled-origin line; `ℙ¹` over `𝔽_4`; `X = ∅` | cokernels `k` vs `0`; 10 morphisms over ℤ vs 5 points; `F(O)=O_Y=0` ⇒ `Y=∅` | ℙ¹ Check false | R06, C04 |
| `exists_monoidalIso_pullback` | elaboration; `rfl/simp/infer_instance/aesop` probe | elaborates; probe fails; hypotheses qc+qs = BC Theorem 3.4.3 | true, not padding | none |
| `eq_of_isMonoidal`, `eq_id_of_isMonoidal` | BC Proposition 3.1.1; probe incl. `ext; simp` | source needs only `X` quasi-separated, as Lean; probe fails | true, not padding | none |
| §2.1 étale-local ringed site | one-object site, `R` strictly henselian, `R_2 = 0`; `ℤ`, `ℤ[1/2]×ℤ[1/3]` | Lurie: local (empty `E_2`); README literal: needs `0 → R`, fails; `ℤ`: fails both | definition differs | R03 |
| §2.3 Lurie Theorem 5.11, Remark 5.12 | `BGL_n`, small étale site of `Y` | groupoid of tame functors and isos, as source; bundles ↔ functors | true | none |
| §2.4 HR 4.8, 4.9, 10.1, 10.2 | `BE`, `p : Spec k → BE` | `Aut(p) = E(k) ≠ 1`, `p^*` equivalence; 10.2 needs qcqs + affine stabilizers | hypotheses dropped | R08 |
| §3.1 HR Theorem 4.10 | `B(ℤ/p)` over `𝔽_p`; `BGL_n` vs TannakianCategories §1.3 | not linearly reductive, RP holds; both send torsor to rank-`n` module | true | none |
| §3.2 HR Lemmas 6.1–6.2 | statement text | `Iⁿ = 0`, `X_0` qcqs, affine stabilizers, RP ⇒ `X` tensorial: as source | true | none |
| §3.3 HR-MV Theorems A, B; HR 7.1, 7.3 | `A → Â`, `A` Noetherian | `Â ⊗ A/Iⁿ = A/Iⁿ`: weak MV; flat: flat MV | true | N01 |
| §3.4 HR Theorems 8.4, 1.1 | clause by clause; `BE` | (i)(a)(b), (ii)(a)–(d) match; `BE` Noetherian, non-affine stabilizer | true | none |
| §3.5 HR Corollaries 1.4, 1.5 | `𝔾_m`, `ℤ_p`; `A = R[[x]]`, `R` not a G-ring | `ℤ_p^× = lim (ℤ/pⁿ)^×`; `R[[x]]` complete Noetherian, not excellent | Check imprecise | C06 |
| §4.1 comparison | Stacks 09IU, 09M8; `BΓ` over `𝔽_p` | 09IU is Section 75.15; compact ⇔ perfect on qcqs spaces; `O` dualizable, not compact | true | C07 |
| §4.2 BHL Theorems 2.3, 1.10 | `j : 𝔸²∖0 → 𝔸²` | `H¹(j_*O)` infinite-dimensional, `j_*O` compact algebra (BHL §1.4) | true | C02, N03 |
| §4.3 BHL Theorem 4.1, Corollary 3.14 | `X = ⊔_ℕ Spec ℤ` | `D(X) = ∏ D(ℤ)` compactly generated; `X` not fpqc-algebraic | outside source | C02, C03 |
| §4.4 Bhatt Theorems 1.5, 1.1, 1.3, Corollary 1.6 | `X = ⊔_ℕ Spec ℤ`, `A = ∏ ℤ`; Lean probe | image of `Spec ∏ℤ` in finitely many components, `(i_n)` not hit; 1.3 elaborates | true; statable | R07 |
| §4.5 BHL Theorem 5.1, Lemma 3.13, Corollary 1.5 | `BΓ`, `p | |Γ|`; BHL Lemma 5.2 proof | `BΓ` Noetherian affine diagonal; route needs DAG VIII Theorem 3.4.2 | input unowned | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | SchemeAndStackFoundations §§1.18–1.22 | yes, main | partly | §1.22: `Stacks.QCoh`, abelian, pullback, pushforward; no tensor product (R05) |
| §0.2 | SchemeAndStackFoundations §§1.20, 1.22 | yes | yes | locally Noetherian stacks in §1.20 |
| §0.3 | SchemeAndStackFoundations §§0.2a, 1.9, 1.19–1.21, 0.21 | yes | yes | `RepresentableProperty` §1.19; excellence §0.21 |
| §0.3 | StackPointsAndResidualGerbes §1.3 | yes, main | yes | automorphism group space `G_x` |
| §0.4 | SchemeAndStackFoundations §§0.2a, 1.21 | yes | yes | quotient stacks |
| §0.4, §1.4, §3.2 | StackPointsAndResidualGerbes §0.4 | yes | yes | its `ℐ^{n+1}` rests on the tensor product asked of SchemeAndStackFoundations (R05) |
| §1.1 | EnhancedDerivedSheaves §0.3 | yes, main | yes | derived tensor, Tor amplitude |
| §1.2 | SchemeAndStackFoundations §§1.1, 1.18 | yes | yes | descent; stacks |
| §1.3 | SchemeAndStackFoundations §§0.2, 0.2a | yes | yes | relative spectra; quasi-affine morphisms |
| §1.4 | SchemeAndStackFoundations §§0.2a, 1.22 | yes | yes | |
| §2.1 | SchemeAndStackFoundations §§1.18–1.20 | yes | yes | `Stack.stackification` on any small site |
| §2.3 | SchemeAndStackFoundations §1.20 | yes | yes | |
| §2.4 | StackPointsAndResidualGerbes §1.3 | yes | yes | |
| §3.3 | SchemeAndStackFoundations §§0.12, 0.15, 1.1a, 1.22 | yes | yes | henselization; Néron–Popescu; descent of affine morphisms |
| §3.5 | SchemeAndStackFoundations §§1.1, 4.8, 4.10 | yes | yes | Grothendieck existence |
| §4.1 | QuasicoherentSheavesOnPrestacks §§2.4–2.5, 5.3, 6.2–6.4 | yes, open head | yes | change of test rings; `X^♮` |
| §4.1 | AlgebraicModuliForArithmeticGeometry §7.7 | yes, main | yes | `spaceDQCoh`, `spacePerfect` |
| §4.1 | EnhancedDerivedSheaves §§E5:abstract.1–2, E5:presentability.1–2 | yes | yes | |
| §4.2 | QuasicoherentSheavesOnPrestacks §4.2; EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | affine pushforward, projection formula |
| §4.3 | QuasicoherentSheavesOnPrestacks §§8.1–8.2 | yes | yes | qcqs schemes; perfect stacks |
| §4.3 | SchemeAndStackFoundations §1.23 | yes | yes | tame stacks |
| §4.3 | EnhancedDerivedSheaves §§E3.3, E5:abstract.5, E5:presentability.1 | yes | yes | compact generation; monadicity |
| §4.4 | SchemeAndStackFoundations §§1.3–1.10 | yes | yes | algebraic spaces |
| §4.5 | none | — | no | derived Lurie duality unowned (R04) |
| §0.4 Check | TannakianCategories §1.1 | yes, main | yes | Dedekind base: f.g. comodule a quotient of finite projective |
| §3.1 Check | TannakianCategories §1.3 | yes | yes | its `GL_n` Check |
| §4.1 Check | QuasicoherentSheavesOnPrestacks §8.5 | yes | yes | |
| §4.3 Check | QuasicoherentSheavesOnPrestacks §8.4 | yes | partly | quasi-projective with linearized ample bundle only (C08) |

- **Downstream use: Hall–Rydh's coherent Tannaka duality (§3.4), 10 clauses.** Algebraic stack → SchemeAndStackFoundations §1.19; Noetherian → SchemeAndStackFoundations §1.20; affine stabilizers → §0.3 (StackPointsAndResidualGerbes §1.3); `T` locally excellent → §0.3 (SchemeAndStackFoundations §0.21); `Coh` → §0.2; pullback preserves coherence → §0.2; tensor structure → §0.1 (owner per R05); `Hom_{r⊗,≃}` → §§1.1–1.2, Convention 4; `Hom(T, X)` → Tau Ceti `StackInGroupoids.Hom`; equivalence → §3.4.
- **Downstream use: Brandenburg–Chirvasitu (§1.4), 7 clauses.** Scheme, qc, qs → Mathlib `Scheme`, `CompactSpace`, `QuasiSeparatedSpace`; `QCoh` and `⊗` → Tau Ceti `QuasicoherentSheaf` instances; strong monoidal pullback → `QuasicoherentSheaf.pullback` with `Functor.Braided`; cocontinuity → `PreservesColimitsOfSize`; monoidal transformations → `NatTrans.IsMonoidal`. All three Lean statements elaborate.
- **Downstream use: Bhatt Theorem 1.5 (§4.4), 8 clauses.** Algebraic spaces → SchemeAndStackFoundations §§1.3–1.10 and Tau Ceti `IsAlgebraicSpace`; qcqs → SchemeAndStackFoundations §1.9; `D(X)` → QuasicoherentSheavesOnPrestacks §2.5 with §4.1; `Perf` → QuasicoherentSheavesOnPrestacks §6.3; `Fun^L_⊗`, `Fun^{ex}_⊗` → EnhancedDerivedSheaves E5:abstract.1–2, E3.3; pullback → QuasicoherentSheavesOnPrestacks §§2.2–2.3. Not statable at the pins, as the docstring says; Theorems 1.1 and 1.3 are statable (R07).
- **Source locators.** About 60 checked against the texts: HR (lines 57–1475), Lurie, BC, Bhatt, BHL, Gross, HR-MV and Schäppi (Theorem 1.3.2); Stacks tags 0781, 07B1, 0GR6, 0GR8, 0GR9, 0GRB, 0GRF, 09IU and 09M8 read on the Stacks site.
- **Library declarations opened at the pin.** Tau Ceti:
  - `QuasicoherentSheaf` (Modules/Quasicoherent/Basic.lean:74);
  - pullback braided instance (Modules/Pullback/Monoidal/Basic.lean:59);
  - `QuasicoherentSheaf.isFiniteLocallyFree` (VectorBundle/Quasicoherent.lean:129);
  - `StackInGroupoids` (Stack/StackInGroupoids.lean:66) and its `Hom` (:79);
  - `ofSheaf` (:146) and `ofScheme` (Stack/OfSheaf.lean:142);
  - `yonedaEquiv` (Stack/Yoneda.lean:48);
  - `IsAlgebraicSpace` (AlgebraicSpace/Basic.lean:203), `RepresentableDiagonal` (:76), `EtaleAtlas` (:121).

  Mathlib: `IsAdicComplete` (RingTheory/AdicCompletion/Basic.lean:57), `IsGrothendieckAbelian`, `MonoidalPreadditive`, `ExactPairing`, `HasRightDual`, `CommMon`, `IsStack`, `RingHom.Etale` (RingTheory/RingHom/Etale.lean:31), `Module.FaithfullyFlat` (Flat/FaithfullyFlat/Basic.lean:63), `NatTrans.IsMonoidal`. Tau Ceti has no algebraic-stack predicate and no `QCoh` of stacks, as the docstring says.
- **Cross-roadmap citations.** 29 resolved: on main, and for QuasicoherentSheavesOnPrestacks at its open head. The dependency check printed "depcheck: 42 roadmaps, 138 edges, 0 problem(s)": no UPWARD or CYCLE line.
- **Elaboration.** `Suggested.lean` elaborates with three `sorry` warnings only. `#check @` of all three declarations shows no lost binder. The one-tactic probe closes none.
- **Ownership.** Checked against main, the board index and the open heads. Overlap check: read QuasicoherentSheavesOnPrestacks, TannakianCategories, StackPointsAndResidualGerbes, VirtualFundamentalClassPartII and SchemeAndStackFoundations; shared:
  - tensor structure on `QCoh` of stacks: StackPointsAndResidualGerbes asks SchemeAndStackFoundations for it, stated here (R05);
  - Bhatt's reconstruction for algebraic spaces: ArcTopologyAndDescent asks SchemeAndStackFoundations for it, owned here in §4.4 (C01);
  - `BGL_n` torsor dictionary: owned by TannakianCategories §1.3, only compared here;
  - compact generation and perfect stacks: owned by QuasicoherentSheavesOnPrestacks, cited here;
  - resolution property of stacks and Totaro–Gross: owned here; VirtualFundamentalClass and its Part II cite Gross directly.
- **Scope tests.**
  - *Field:* algebraic geometry.
  - *Venues*, verified from arXiv metadata and Crossref: BC J. Algebra 399 (2014); HR Algebra Number Theory 13 (2019); Bhatt Camb. J. Math. 4 (2016) 403–461; BHL Adv. Math. 316 (2017) 576–612; Gross Algebraic Geometry (2017) 501–522; HR-MV J. London Math. Soc. (DOI 10.1112/jlms.12575). Lurie is an unpublished preprint whose theorem BHL restate as Theorem 1.1.
  - *Personal mathematics:* no source author matches the pull request's author.
  - *Importance and fit:* lowest rung is stated on Tau Ceti's `QuasicoherentSheaf`.

Source independence: 21 passages compared with 8 sources. Method: an 8-word shared-run scan of the whole README against all eight texts, plus side-by-side reading of §§0.4, 1.1, 2.1, 3.3, 3.4 and the Lean docstrings. The longest shared run is 15 words, a theorem clause (HR-MV Theorem B(3)). Largest share: HR, about 34 of 78 locators. Contents compared with HR §§3–8 and 10: independent. Layers 1 and 3 follow HR's order only where the Needs lines of §3.4 force it (5.1, 6.1 and 7.3 before 8.4); Lurie's Layer 2, Proposition 8.2 in §0.4 and Theorem 4.10 in §3.1 break any one-to-one run.

Research link: Layers 1–3 state the Tannaka duality theorems of Brandenburg–Chirvasitu 2014, Lurie 2004 and Hall–Rydh 2019. Hall–Rydh use theirs for algebraicity of Hom-stacks, and Alper–Hall–Rydh for the local structure of stacks (HR §1, read). Layer 4 states Bhatt 2016 and Bhatt–Halpern-Leistner 2017, used for algebraization of adic points. This rests on HR §1 and the README Summary.

Scope: mainstream mathematics — headline targets are stated in J. Algebra 399 (2014) [BC], Algebra Number Theory 13 (2019) [HR], Camb. J. Math. 4 (2016) [Bhatt] and Adv. Math. 316 (2017) [BHL]; Lurie's preprint theorem is restated in BHL Theorem 1.1. Venues verified from arXiv metadata and Crossref.

## Not verifiable

- Lurie, DAG VIII, Proposition 3.3.11 and Theorem 3.4.2 (cited in §4.3 and in R04): checked only through BHL's citations of them, not opened.
- Hall–Rydh, *Algebraic groups and compact generation…*, Proposition 2.6(i) (cited in §0.4): checked only through HR's citation, not opened.
- The published versions' numbering for BC, Bhatt, BHL and HR: the README cites the arXiv versions, which were read.

## Source issues

- **Misprint** in BHL at the proof of Lemma 3.13 (p. 13): the source cites a result of [HP14] with an unresolved locator printed as a question mark; it should name the HP14 statement that the connective `n`-truncated category is the Ind-completion of almost perfect ones; affects the proof.

## For the human reviewers

- none
