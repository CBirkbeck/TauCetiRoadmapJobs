# PORT-StefanichRings

- Branch: `roadmap/stefanich-rings`
- Head commit: `94d6163af3a21c9cbee8241cc9ecb33f8bcf845b` ("StefanichRings: roadmap (README, Suggested.lean, metadata)"),
  on top of `eb92942` (the supplier addition to EnhancedDerivedSheaves §E5:abstract.6, applied by the worker).
- Files: `TauCetiRoadmap/StefanichRings/README.md` (1305 lines), `TauCetiRoadmap/StefanichRings/Suggested.lean`,
  `TauCetiRoadmap/StefanichRings/metadata.toml` (`topic = "math.CT"`, the form of the folders on main). Nothing
  outside the folder is changed by this commit.

## Build

`lake build TauCetiRoadmap.StefanichRings.Suggested`:

    ✔ [2025/2026] Built TauCetiRoadmap.StefanichRings.Suggested (507ms)
    Build completed successfully (2026 jobs).

Warnings: 0. The file declares nothing, so there is no `sorry` warning either.

## Gate

    gate StefanichRings: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

Dependency check (`gate --depcheck … --movable`), full output:

    depcheck: 37 roadmaps, 166 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Draft pull request body

This roadmap develops the algebra of Scholze and Stefanich's Gestalten over an arbitrary base. A Stefanich ring is a
sequence `(A_0, A_1, A_2, …)` with `A_n` a commutative algebra in the presentable n-categories `nPr`, each term being
the endomorphisms of the unit of the next. Gestalten are the opposites of Stefanich rings. Their maps fall into five
classes: n-affine, n-prim, n-proper, n-suave and n-étale. RationalAnalyticPrismatization states this theory, with its
stability and ambidexterity theorems, for the one uncountable cardinal it fixes and only as far as transmutation
needs it. This roadmap makes the definitions for every regular κ and cites that roadmap's theorems by their parts. It
then adds what a general library needs:
- base change of relative algebras and κ-presented algebras;
- Gestalten of κ-small anima;
- the commutative coalgebras of suave maps, with their internal duals and their behaviour under κ-small limits;
- lowering the level of affineness along a section, hence for diagonals.

Its headline results:
- constant Gestalten of κ-small anima are 0-étale and 1-proper, and those of κ-small sets are 1-affine;
- over `D(R)` with `|G|` invertible, the classifying anima `B^{n+1}(G)` of a finite abelian group are 0-proper and not
  n-affine, so no single level of affineness covers all Stefanich rings;
- the Gestalt-theoretic classes agree with the two-level classes that AnalyticStacks §7.3 states for commutative
  algebras in linear categories.

PresentableNCategories supplies `Pr^L_κ`, the tower `nPr`, the colimit `StRing` and the homotopy bicategories in which
adjoints are taken. EnhancedDerivedSheaves supplies commutative algebras, modules, descendable algebras and, in the
section §E5:abstract.6 added in this pull request, opposite symmetric monoidal structures, commutative coalgebras,
oplax left adjoints and lax internal duals. No headline is statable at the pins: Tau Ceti has quasicategories,
symmetric monoidal quasicategories and limits in them, but no κ-compact objects, presentable quasicategories or algebra
objects. So `Suggested.lean` states nothing, and its docstring says what each headline lacks.

## Dependencies that are still pull requests

- **PresentableNCategories** (adds a new roadmap folder; immediately before StefanichRings in the merge order). Cited
  throughout: §§0.2, 1.3–1.5, 2.1–2.2, 3.1–3.5, 4.1, 5.1–5.3, 5.5, 6.1–6.4, 7.1–7.4, 8.1–8.2 and Layer 0 (Examples).
  Every cited section and Check was read at its head.

All other suppliers are on main: RationalAnalyticPrismatization, EnhancedDerivedSheaves (with the §E5:abstract.6
addition on this branch), AnalyticStacks, GeneralizedCohomology; ChromaticHomotopyTheory is compared, not consumed.
No citation uses a numbering that only an open revision defines (`scratch/overlaps.md`: none, rechecked).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form: it states nothing, because every headline needs
κ-compact objects, presentable quasicategories, `CAlg`/`Mod` in a quasicategory, the tower `nPr` and `h₂^κ`, none of
which the pins have. It has one Mathlib import (`Mathlib.SetTheory.Cardinal.Regular`, for κ) and no `set_option`.
I re-checked the claim at the pinned Tau Ceti (`f98bd9c`). `TauCeti/AlgebraicTopology/Quasicategory/` now has small
limits and colimits (`SSet.HasLimitsOfSize`, `SSet.HasColimitsOfSize`, `HasLimits.lean:101,107`) and κ-filtered
colimits (`SSet.HasCardinalFilteredColimits`, `CardinalFilteredColimit.lean:71`). Their docstrings say these are the
notions "through which κ-compact objects, accessible and presentable quasicategories are defined". No κ-compact,
presentable or algebra-object declaration exists. I added this to the module docstring and to the README's "Formal
statements" convention, so that both describe the pins accurately. Nothing else changed in the Lean file.

`#check @name` comparison: not applicable, since there is no declaration to elaborate. `#min_imports` would have nothing
to act on; I kept the one import.

## Supplier replacements and duplication removals

None needed. The sweep went by object, using `roadmaps grep` on main and at all open heads, for: Stefanich ring,
Gestalt, suave, 1-affine, affine truncation, (κ-)semiadditivity, commutative coalgebra, rigid, and the Gest locators
Lemma 6.11, Lemma 6.15, Proposition 7.5, Lemma 7.6 and Lemma 6.22. I also read the scope sections of
PresentableNCategories (open head), RationalAnalyticPrismatization, AnalyticStacks and ChromaticHomotopyTheory (main).

- RationalAnalyticPrismatization Layer 0 owns `StRing`, the five classes and Gest Propositions 6.2, 6.6, 6.10, 6.13,
  6.14, 6.18, 6.20 and 6.21 for its fixed uncountable κ. This README cites those propositions by their parts and does
  not prove them again. It states the definitions for every regular κ, and the Scope table records each such row. The
  open revisions of RationalAnalyticPrismatization drop no id cited here.
- PresentableNCategories §5.3 owns the existence of the colimit `StRing`; §0.1 cites it. That roadmap does not state
  the contents of §§1.4, 1.7 and 4.1. I read its Layers 1, 6 and 7 and its Scope at the head. Those three sections stay
  here, each with its sentence saying it belongs with PresentableNCategories, which is still a pull request.
- AnalyticStacks §7.3 owns the two-level classes; this roadmap owns only the comparison (§6.2). Its line 1248 puts
  Gestalten outside its own scope.
- ChromaticHomotopyTheory §4.2 (higher semiadditivity, norm maps) is a different statement, and Scope says so.
- QuasicoherentSheavesOnPrestacks (an open pull request) treats affineness of fpqc sheaves in the classical sense; there is no
  shared object.
- No Mathlib or Tau Ceti declaration states a target (see above). `scratch/library-matches.md` has no rows.

Ownership against the open roadmap pull requests was checked through the roadmap search at all 344 indexed heads and by
reading the PresentableNCategories and EnhancedDerivedSheaves heads among the sibling checkouts.

## Review remarks applied (REV-PKG-StefanichRings)

- C01 (E5:abstract.6 also used by the open revision of EnhancedDerivedSheaves): not actionable in the port. Whichever
  merges second renumbers its addition and its citations. Here those are the Conventions, §§4.2, 4.3 and 4.5, Scope,
  the supplier contracts and the `Suggested.lean` docstring. See "Unresolved".
- C02 (HA Remark 5.2.2.19 is for associative coalgebras): already in the package. The supplier contract says "the
  commutative analogue of the associative coalgebras `Alg(Cᵒᵖ)ᵒᵖ` of HA Remark 5.2.2.19". Kept.
- C03 (Layer 4 Examples locator): already "Gest §§8.1–8.3, p. 66". Kept.
- C04 (Checks using later sections): applied. *Needs:* lines now mark Check-only inputs:
  - §0.1: §5.5 (c) and PresentableNCategories §1.4 (Checks);
  - §4.2: §§0.4, 2.1, 3.4, 4.7 for the third Check;
  - §4.3: §§1.3, 4.5 (ii), 5.3 (a) and PresentableNCategories §§1.5, 6.1.

  The Dependencies of Layer 0 (§5.5 (c)) and Layer 4 (§5.3 (a)) are marked the same way. The same sweep found two more
  cases, now marked: §1.1's Checks use §1.6 and PresentableNCategories §0.2, and §3.1's second Check uses §3.2.
- C05 (third Check of §4.2): already begins "For κ uncountable". Kept.
- N01 (one *Needs:* line for the three units of the addition): not applicable in the port. The addition is already
  applied on main's EnhancedDerivedSheaves text in `eb92942`, and the port edits no other folder.
- N02 (a Check for §3.5): applied differently. The suggested diagonal of `G_a` satisfies every hypothesis and the
  conclusion, so it tests nothing. The new Check is a negative control. Take X′ = the 1-affine Gestalt of
  `Fun(Δ[1], D(k))` over `Gest(D(k))`, and its two evaluation sections `s_0` and `s_1`, both 1-affine by §2.2 (iii).
  `s_1` is not 0-prim: the constant-diagram right adjoint has lax linear structure `0 → k` at vertex 0 for G
  corepresented by 1. `s_1` is not 0-affine either: its relative algebra is the unit, and `ev_1` is not an equivalence.
  `s_0` is 0-affine, with relative algebra the idempotent `(k → 0)`. So the n-prim hypothesis cannot be dropped.

## Fixes made on the upstream read

- §3.5: the hypothesis "f is (n + 1)-affine" is redundant. By left cancellation (§2.2 (iii)) it follows from g being
  (n + 1)-affine with `f ∘ g = id_B`; I checked this by applying (iii) to the pair (g, f). One sentence now says so,
  and the hypothesis is kept as Gest Lemma 6.15 states it. This is a small correction, not a change of statement.
- The overview was rewritten into the required shape: 627 → 567 words. It no longer narrates what
  RationalAnalyticPrismatization proves, since the neighbours paragraph says that. The fourth headline says
  "κ-presented map", the wording §6.2 uses. The neighbours paragraph names what EnhancedDerivedSheaves supplies for
  suave maps (commutative coalgebras and internal duals). The layer guide is one sentence per layer. Every statement
  in it is one the layers make, with the same hypotheses; no claim was added.
- "Formal statements" convention and module docstring: these now name the pinned limit notions (see above).
- Reflowed a broken paragraph in the Dependencies of Layer 4.

I found nothing false, vacuous or unsourced beyond these. The adversarial pass is below.

## Adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions, two kinds of Hom | n = 1, M = D(k), X = k, Y = k[1] | `[k, k[1]] = k[1]`; `u^R(k[1]) = Map(k, k[1])`, π_1 = k, π_0 = 0; `Map(V, u^R[X,Y]) = Map(V ⊗ X, Y) = Map(V, Hom_M(X,Y))` | true | none |
| Conventions, indexing | X = Gest(D(k)), Y = Gest(D(k[x])) | `O(X)_0 = End_{D(k)}(k)` = k under multiplication; `(Y/X)_0 = f_{0,*}(k[x]) = k[x]`; reading one index lower would put `(B/A)_0` in `CAlg(A_0)` | direction pinned | none |
| Conventions, `Mod_R(nPr) = Mod_R(1Pr)` | n = 1; n = 2 | `1Pr = Mod_Ani(1Pr)`; `Mod_R(Mod_{1Pr}(1Pr)) = Mod_R(1Pr)` (PresentableNCategories §3.4) | true | none |
| §0.3 Check, not essentially surjective | C = `Fun(Δ[1], D(R))` | unit `D(R) → C` constant, right adjoint `ev_0` (0 initial), `(B/A)_0 = R`; `C ≠ D(R)` | true | none |
| §0.4 Checks | κ = ℵ₁, `k[x]`; `|I| = ℵ₁` | `dim k[x] = ℵ₀`, ℵ₁-compact; `dim = ℵ₁`, not ℵ₁-compact (PresentableNCategories §5.5 Check) | true | none |
| §0.5 Check, pushout not levelwise | `k[x] ⊔_k k[y]` in CMon | `x + y = p(x)q(y)` would force deg p = deg q = 1 with an `xy` term ≠ 0 | x + y missed | none |
| §1.1 Check | C = Ani; C = 1Pr | `End_{Ani}(∗) = ∗`; `Map_{1Pr}(Ani, Ani) = (Ani^κ)^≃` ≠ Ani | true | Check-only needs added |
| §1.2 Checks | empty limit; `lim D(k[t]/t^j)` | terminal `(∗, 0, 0, …)`; `k((t)) ⊗ k[t]/t^j = 0` for all j, so `B_1 ≠ D(k[[t]])` | true | none |
| §1.3 Check | K = B(ℤ/2), D(ℚ) | `ℚ[ℤ/2] = ℚ × ℚ`; `ℚ^{hℤ/2} = ℚ` | true | none |
| §1.4 | N = 1Pr, L two points, M = ∗; N = Ani; κ = ℵ₀, L = S¹ | fold ⊣ diagonal, product ⊣ fails; `∗ ⊔ ∗` (2 points) ≠ `∗ × ∗`; ℤ-anima ℤ compact, no equivariant map from a finite set with a permutation (translation has no finite orbit) | both hypotheses needed | none |
| §1.6 Check | C ∈ CAlg(1Pr) | `(Gest(C)/𝟙)_1 = f_{1,*}(Mod_C(1Pr) unit) = C`; `(σB/σA)_0` = the same | true | none |
| §1.7 Checks | (c) two points; (a) `D(k[x_1..x_i])` | `F F^R(a) = a ⊔ a`; `F^R F = − ⊗ k[x_1, x_2, …]`, restriction κ-good for countable dimension and κ uncountable | true | none |
| §2.1 Checks | Gest(Sp) over 𝟙; ∅ over 𝟙; ∅ over Gest(Ani_∗) | in `Mod_M(Ani)`, `∅ ≠ ∗`; `R(0) = ∗` = initial in `CAlg(Ani)`, truncation = 𝟙; `Mod_∗(Ani_∗) = 0` | true | none |
| §2.2 Check, colimits | formal completion | `Mod_{k[[t]]}(D(k)) → lim D(k[t]/t^j)` kills `k((t))` | (i) fails, not 0-affine | none |
| §3.1 Check | κ = ℵ₀, `k → k[x]` | restriction(`k[x]`) = `⊕_ℕ k`, not compact | not 0-prim at ℵ₀ | Check-only need (§3.2) added |
| §3.2 Check, limits | `lim Gest(D(k[t]/t^j))` | `(t^i)_i ∈ lim_j ⊕_ℕ k[t]/t^j` (finitely many nonzero entries at each j), `∉ ⊕_ℕ k[[t]]` | right adjoint misses a coproduct | none |
| §3.3 | k = 0, 1, 2 | `Y^{∅/X} = X`, `Y^{S⁰/X} = Y ×_X Y`, `Y^{S¹/X} = Y ×_{Y ×_X Y} Y` | true | none |
| §3.5 lowering along a section | `s_0`, `s_1 : Gest(D(k)) → Gest_X(Fun(Δ[1], D(k)))`; redundancy | `R_1(M) = (M = M)`, lax map at 0 is `G(0) ⊗ M → G(1) ⊗ M` = `0 → k` for G = h_1, M = k; `R_1(k) = 1_C`; `R_0(M) = (M → 0)`, lax map identity, `Mod_{(k→0)}(C) ≃ D(k)` via `ev_0`; (iii) applied to (g, f) with `f ∘ g = id` | n-prim needed; (n + 1)-affine of f redundant | new Check; sentence added |
| §3.6 Checks | `D(k[x])`; `Fun(Δ[1], D(k))` | `k[x] = k[x,y]/(x − y)` perfect; `δ_*F(a,b) = F(max(a,b))`, lax map at (0,1) for G = h_{(1,1)}, F = 1: `0 → k` | (i) holds, (ii) fails | none |
| §3.6 against *IsRigid* | EnhancedDerivedSheaves §E5:presentability.4 definition | *IsRigid* over Sp is dualizable, with the multiplication an internal left adjoint and a compact unit; rigid in M is a compact unit plus a κ-good strictly linear right adjoint of the multiplication and κ-goodness of `map_C(1, −)` | both "consequently" implications hold | none |
| §4.1 Check | M = 1Pr, Δ : Ani → Ani × Ani | `Δ^∨(a,b) = a ⊔ b` from `(a × x) ⊔ (b × x)`; `⊔^∨ = Δ`; ⊔ ⊣ Δ dualizes to ⊔ ⊣ Δ (`G^* ⊣ F^*`); a left adjoint L of ⊔ gives `Map(L∗, (∗,∗)) = ∗ ≠ ∗ ⊔ ∗`; 1-cell opposite in Mathlib `Opposites.lean` reverses 1-cells and keeps 2-cells | direction pinned | none |
| §4.2 | `k → k[x]`; `k → k × k`; dual formula | `(∏k) ⊗ k[x] ≠ ∏ k[x]`; `(B/A)^!_0 = k ⊕ k`, dual `k × k`; `Map(V ⊗ f_♯1, 1) = Map(f_♯ f^*V, 1) = Map(f^*V, 1) = Map(V, f_*1)` | true | Check-only needs added |
| §4.3 Check | `ℕ_X` over D(ℚ) to D(ℚ[x]) | `(∏ℚ) ⊗ ℚ[x]` = sequences of bounded degree, misses `(x^i)_i ∈ ∏ ℚ[x]`; at m = 1, `⊕_ℕ D(ℚ) = ∏_ℕ D(ℚ)`, self-dual (ℕ < κ) | m = n fails, m = n + 1 holds | Check-only needs added |
| §4.5 Checks | empty limit; A × A | `(∅/X)^!_m` initial; `1 ⊔ 1 = 1 × 1` for m ≥ 1 by §1.4 | true | none |
| §4.6 | `k → k × k`; `k → k[x]` | `Map(f_♯N ⊗ X, Y) = Map(X, f_*(N^∨) ⊗ Y)` by linearity; `f_*N = (f_♯ N^∨)^∨`; restriction(`k[x]`) = `⊕_ℕ k` not dualizable | true; left adjoint needed | none |
| §4.7 Check | `G_a`, m = 1 and m = 0 | m = 1, restriction two-sided adjoint; m = 0, `− ⊗ k[x]` has no left adjoint | range m ≥ n + 1 sharp | none |
| §5.3 (d) and Check | two points over 𝟙; L = ∅ over D(R) | product not colimit-preserving; `lim_∅ : 0 → D(R)` picks 0, initial (over Ani it picks ∗, not initial) | true | none |
| §5.4 Checks | ℕ over D(ℚ); two points over 𝟙 | `e_j(∏ℚ/⊕ℚ) = ℚ/ℚ = 0`, so the comparison is not conservative; `∗ × ∗ = ∗` | true | none |
| §5.5 (a)–(c) | G = ℤ/2, R = ℚ; R = 0; G = 0; induction; N = max(n, 1) | `R^{hG} = R` and `Fun(BG, D(R)) = D(R[G]) ≠ D(R)`; `e = |G|⁻¹Σg` idempotent; for j ≥ 2, `C_*(B^{j−1}G; R) ≃ R`; fibre of the diagonal of `B^{n+1}G` is `B^nG`; summand 1-affine by base change of `{N} → ℕ` | true; both degenerate cases collapse | none |
| §6.2 | `ℤ → ℤ[T]`; `Λ → Λ × Λ`; level-one equivalence in (d) | 0-proper, 1-étale, not 0-suave on both sides; `f_{1♯}D(Y)` dualizable with dual `f_{1,*}D(Y) = D(Y)` by §4.6, since `f_{1,*}` is linear (f′ 1-prim); counit at m = 2 from `(B/A)^!_2` dualizable (§4.7, n = 1) | agrees with AnalyticStacks §7.3 (read at main) | none |
| §6.3 | `ℤ → ℤ/p`; `Fun(Δ[1], D(k))`; (b) | `(B/A)_0 = k`, descendable, map not an iso; composite needs `B_1 = Mod_S(A_1)` stable | true | none |
| Headlines (Summary and docstring) | against §§3.5, 5.2, 4.5, 5.3–5.5, 6.2 | hypotheses clause by clause; "κ-presented" = "κ-compact as an algebra under D(X)" (§§0.4, 6.1) | agree | wording |

## Supplier citations of changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 (Check) | PresentableNCategories §1.4, Checks | yes (open head) | yes | sequential colimit along fully faithful morphisms is not the union |
| §1.1 (Checks) | PresentableNCategories §0.2 | yes (open head) | yes | `Map_{Pr^L_κ}(Ani, C) ≃ (C^κ)^≃` |
| §3.5 (Check) | PresentableNCategories §7.4 | yes (open head) | yes | 1-cell of `h₂^κ(Mod_V(1Pr))` has a right adjoint iff the right adjoint preserves colimits and κ-compacts and its lax V-linear structure is strict |
| §4.3 (Check) | PresentableNCategories §§1.5, 6.1 | yes (open head) | yes | coproduct in `Pr^L_κ` is the naive product; `Ani^S` self-dual for `|S| < κ` |
| Summary | RationalAnalyticPrismatization, PresentableNCategories, EnhancedDerivedSheaves, AnalyticStacks | yes | yes | prose only, no section cited |

## Unresolved

- **Id `E5:abstract.6` in EnhancedDerivedSheaves.** This branch carries the supplier addition under that id. The open
  revision of EnhancedDerivedSheaves (its head among the sibling checkouts) adds "Bar and cobar resolutions of an
  adjunction" under the same id. Whichever merges second renumbers its addition and its citations. On this side those
  are the Conventions, §§4.2, 4.3 and 4.5, Scope and ownership, the EnhancedDerivedSheaves supplier contract, and the
  `Suggested.lean` docstring. This was left as it is, since the port edits no other folder and the id is the next free
  one on main.
- **Overview length.** The overview is 567 words. That is a little over the guideline of about 500 for a long roadmap
  (the README has 1305 lines). The four headlines carry their full hypotheses, so I did not shorten further.
- The human-review questions of REV-PKG stand as they were and are not port matters: Gest is unpublished lecture notes;
  the every-regular-κ variants of definitions RationalAnalyticPrismatization owns for uncountable κ; Ste23 and Gai15
  were not opened.
- No suspicious instructions were found in any text read.


Pull request: #5481 (roadmap/stefanich-rings at 94d6163)
