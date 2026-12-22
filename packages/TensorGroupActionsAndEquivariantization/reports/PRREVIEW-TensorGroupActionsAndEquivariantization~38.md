# Review of TensorGroupActionsAndEquivariantization (pull request #7931 at 43fd425)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 257 changed lines since `19322f3`. The new Layer 5 (semilinear Galois actions and descent) was checked statement by statement. Every theorem and Check in §§5.1–5.6 was recomputed on explicit instances and none fails, and the locators were checked against Etingof–Gelaki. One finding blocks: TannakianCategories §§4.1 and 4.3 on main already own scalar extension along a finite separable extension and the Galois descent 2-equivalence for symmetric rigid categories. Layer 5 plans both again without citing them or comparing the two constructions. There are four small corrections (pinned Tau Ceti results planned again, a Lean docstring that does not mention Layer 5, one locator for the whole layer, a group-cohomology citation with no section) and four format notes. One overlap with another open pull request is left to the human reviewers.

## R01 (P2) — Layer 5 plans again the scalar extension and Galois descent of symmetric tensor categories that TannakianCategories on main already owns, with no citation or comparison

Without a citation the library gets two unrelated scalar extensions of a tensor category along L/K: TannakianCategories' category `C_(L)` of L-modules in C, and §5.1's idempotent completion of `Hom ⊗_K L`. It also gets two independent proofs of the Galois 2-equivalence for Tannakian categories.

How I know: on main, TannakianCategories §4.1 (README line 514 ff.) constructs `C_(k')` with `A ⊗_k Hom(X,Y) ≅ Hom(iX, iY)` (line 520) and proves it is a tensor category for every finite separable `k'/k`. Its §4.3 (line 562 ff.) proves that for `k'/k` finite Galois, `C ↦ (C_(k'), β)` is a 2-equivalence, where β is a family of σ-semilinear tensor autoequivalences with the cocycle condition (line 574). Its Scope and ownership (line 991) claims scalar extension and "finite and Galois descent of Tannakian categories". Here, §5.1 (line 900) constructs D_L with its monoidal and rigid structure, and §5.3(b)–(c) (lines 955–961) give the biequivalence for monoidal and braided categories. Restricted to symmetric rigid abelian categories with End(1)=K, that biequivalence is the Galois form in TannakianCategories §4.3. Neither section, nor Scope and ownership (line 1173), mentions TannakianCategories Layer 4. For abelian D the two constructions agree: since L/K is separable, every L-module in D is a summand of `L ⊗_K X`, and the Hom spaces are `L ⊗_K Hom` on both sides.

Smallest repair, keeping the general statements:
- In 5.1, add the comparison: for abelian D, D_L is equivalent as an L-linear (monoidal) category to the category of L-modules in D of TannakianCategories §4.1. Put TannakianCategories §4.1 on the *Needs:* line.
- In 5.3, add one sentence saying that for Tannakian categories (c) is the Galois form of TannakianCategories §4.3, which is cited for it.
- In Scope and ownership, add one clause saying how the two roadmaps divide the work.

TannakianCategories does not cite this roadmap, so the new edge makes no cycle.

## C01 — Three inputs of Layer 5 are already in the pinned Tau Ceti, but the README plans them again or cites only a directory

- The proof of 5.2 (line 933) proves by hand that `V^Γ ⊗_K L ≅ V` for a semilinear action on an L-vector space. Tau Ceti has both halves, with no dimension hypothesis and no assumption that |Γ| is invertible: `TauCeti.GaloisDescent.liftBaseChange_injective_of_invariant` (`RepresentationTheory/GaloisDescent/Injective.lean`) and `TauCeti.GaloisDescent.span_invariants_eq_top` (`…/Span.lean`).
- In 5.1 (lines 900–909), Tau Ceti already gives the idempotent completion its structures: L-linear (`CategoryTheory/Linear/Karoubi.lean`), monoidal (`CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`, `toKaroubiMonoidal`) and rigid (`Karoubi.instRigidCategory`). Mathlib's `karoubiUniversal₂` is the idempotent-completion half of the universal property.
- In 5.5(a), the algebra B is Tau Ceti's `TauCeti.CrossedSystem.Algebra`. Its laws `action_mul` and `factor_assoc` are exactly `σ_gσ_h = Ad(c_(g,h))σ_(gh)` and the twisted cocycle law. Independence of choices is `CrossedSystem.Algebra.gaugeEquiv`, and right modules come through `opInv` (`Algebra/CrossedProduct/Noncommutative/`). The *Needs:* line (1077) names only the directories `TauCeti/Algebra/CrossedProduct` and `TauCeti/Algebra/CentralSimple/Index`.

Name these declarations on the *Needs:* lines of 5.1, 5.2 and 5.5, and reduce the proof of 5.2 to a citation of them. In 5.5(a), the remaining target is that B is central simple over `F^H` with `B ⊗ F ≅ M_|H|(D)`, which the pinned library does not prove.

## C02 — The module docstring of Suggested.lean does not mention Layer 5

The docstring (lines 3–23) says it records which headline interfaces lack carriers. The new layer's main results, the biequivalence of 5.3 and the classification of forms in 5.4(d), cannot be stated at the pins: neither library has a coherent group action on a category with the semilinearity condition, or its category of equivariant objects. The docstring says nothing about them. One sentence naming them and the missing carriers would bring it up to date.

## C03 — Layer 5 has a single locator for six sections

The source line "[EGa] §§3.1–3.9" (line 1118) leaves the reader to find which statement supports 5.4(b)–(c) or 5.3. The locators exist (pages of arXiv v2):
- 5.1: §3.1 and Remark 3.2, pp. 4–5.
- 5.3, semisimple case: Proposition 3.5 and its proof, pp. 7–8.
- 5.4(a)–(c): §§3.2–3.4 and Proposition 3.8(i)–(ii), pp. 5–10. 5.4(d): Proposition 3.8(iii). The braided version: §3.9, p. 13.
- The first and third Checks of 5.4: Examples 3.11 (p. 11) and 3.9 (p. 10).
- The split case 5.5(d): Example 3.10, p. 10.
- The third Check of 5.6: Examples 3.3, 3.4 and 3.6, pp. 6–8.

Placing each locator at its section would do.

## C04 — 5.4 cites CohomologyOfGroups with no section, for something Mathlib provides

The *Needs:* line of 5.4 (line 1032) reads "CohomologyOfGroups (group cohomology in degrees 2 and 3)". CohomologyOfGroups has no section that states H² or H³. Its Scope and ownership says it consumes Mathlib's `groupCohomology` carriers. Cite Mathlib `groupCohomology` of `Rep.ofMulDistribMulAction Γ M` (M is written multiplicatively), or name the section of CohomologyOfGroups that is meant.

## N01 — TeX subscripts `_{…}` stand outside code spans

In Layer 5, lines 928, 945, 999, 1016, 1022–1023, 1039–1040, 1043, 1049, 1061 and 1073 have `_{…}` subscripts outside code spans (`Hom_{C^Γ}`, `η_{σ,τ}`, `Vec_{C₂}`, `c_{g,h}`). Put them in code spans or write `η_(σ,τ)`.

## N02 — The supplier contracts do not list Layer 5's inputs

"From Mathlib and Tau Ceti" lists none of Layer 5's inputs: `Karoubi`, `Functor.Linear`, `Algebra.IsSeparable`, `linearIndependent_monoidHom`, `Algebra.trace_surjective`, or the Tau Ceti crossed-product and index declarations. "From CohomologyOfGroups" names only 1.2.

## N03 — The [EGa] reference gives only its arXiv number

At line 1257, add the published venue: Int. Math. Res. Not. IMRN 2012, no. 13, 3040–3063, doi:10.1093/imrn/rnr119. Also say that page numbers refer to arXiv v2.

## N04 — The Summary names Layer 5 by topic only

The Summary sentence at line 30 names Layer 5 by topic. One clause stating its theorem would place it among the headlines: an idempotent complete K-linear additive D is recovered as `(D_L)^Γ`, and every semilinear action arises this way.

## Verified sound

Previous review: accepted at `069bf24` with no open remarks. Its earlier R01, C01, C02 and N01 stay repaired in text this change does not touch (§1.1 lines 197–211, §1.1a lines 264–319).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Layer 5 opening: L-linear action is not semilinear | ℂ/ℝ, Vec_ℂ, a=i | T(i·id)=i·id; σ(i)T(id)=−i·id ⇒ 2i·id=0 ⇒ C=0 | holds | none |
| 5.1 composites and quasi-inverses | σ,τ; conj∘conj on Vec_ℂ | TS(af)=σ(τ(a))TS(f); conj∘conj is ℂ-linear (στ=1) | holds | none |
| 5.1 semisimplicity; Check Rep_ℝ(C₃) | rotation rep W, End(W)=ℂ | ℂ⊗_ℝℂ≅ℂ×ℂ splits W; simple classes 2 → 3 | holds | none |
| 5.1 inseparable negative control | K=𝔽_p(t), x=t^(1/p) | (x⊗1−1⊗x)^p = t⊗1−1⊗t = 0, with x⊗1−1⊗x ≠ 0 | holds | none |
| 5.2 action on Hom | general (X,u),(Y,v) | σ·(τ·f)=v_στ η T_σT_τ(f) η⁻¹ u_στ⁻¹=(στ)·f, using u_σT_σ(u_τ)=u_στ η | holds | none |
| 5.2 Checks | Vec_ℂ with conj; trivial C₂ action | Hom(ℂ,ℂ)^Γ=ℝ, ℝ⊗ℂ≅ℂ; trivial: ℂ⊗_ℝℂ (ℂ-dim 2) → ℂ (dim 1) | holds | none |
| 5.3 trace-one section | ℂ/ℝ, a=½; 𝔽₄/𝔽₂, a=ω | ½+½=1; ω+ω²=1 while ½ is undefined; both equivariance components equal τσ(a)ηT_τ(u_σ)⁻¹ | holds | none |
| 5.3 idempotent completeness of C^Γ | e=ip, pi=1 | (pu_σT_σi)(T_σp u_σ⁻¹i)=pei=1; reverse=T_σ(pei)=1; i w_σ=u_σT_σ(i) | holds | none |
| 5.3 permutation-module basis | ℂ/ℝ, b=(1,i) | matrix [[1,i],[1,−i]], det −2i≠0 | holds | none |
| 5.3(c) split condition, End(1) | Mod_ℍ over ℝ; End_D(1)=K or K² | ℍ⊗ℂ≅M₂(ℂ): simple ↦ 2 copies; dim_L End(1_L)=dim_K End(1): 1↔1, 2↔2 | holds | none |
| 5.4 Check 1 | Vec_C₂(ℂ), conjugation | A=1 (Aut C₂=1, H²(C₂,ℂ^×)=0); M={±1}; H²(C₂,ℤ/2)=ℤ/2; X_ℂ=2g, X⊗X=4·1 (EGa Ex. 3.11) | holds | none |
| 5.4 Check 2 | Rep(A₅×A₅) | Z=1 so M=1; A₅ characters real: 25 fixed; swap: 5+10=15 orbits; permutations not A-conjugate | holds | none |
| 5.4 Check 3 | Vec_ℂ | monoidal M=1: one form; linear M=ℂ^×, H²=ℝ^×/ℝ_>0=ℤ/2: Vec_ℝ, Mod_ℍ (EGa Ex. 3.9) | holds | none |
| 5.4(c) torsor | two η on fixed T_σ | η′η⁻¹∈Aut_⊗(T_στ)≅M is a 2-cocycle; θ_σ∈M changes it by a coboundary (EGa Prop. 3.8(ii)) | holds | none |
| 5.5(a) B | general (σ_h, c) | σ_gσ_h(d)=cσ_gh(d)c⁻¹; dim_(F^H)B=|H|²dim_F D; centralizer of F is D ⇒ B⊗F≅M_|H|(D) | holds | C01 |
| 5.5(b) right module | f·u_g·u_h vs (fc_(g,h))·u_gh | both solve w_gh T_gh(f′)=f c v_gh | holds | none |
| 5.5(c) m | ℂ/ℝ split, c=1 and c=−1 | c=1: B=M₂(ℝ), r=2, m=1; c=−1: B=ℍ, r=1, ind 2, m=2; r·indΔ=|H|indD=2 | holds | none |
| 5.5 Checks 1, 3 | Rep(C₃): ℚ(√2)/ℚ and ℂ/ℝ | F=ℚ(√2,ζ₃), F^H=ℚ(ζ₃), B≅M₂(ℚ(ζ₃)), m=1; ℂ/ℝ: H=1, B=ℂ, m=1 | holds | none |
| 5.6 ^σC convention | F: ^σC→C L-linear | F(σ⁻¹(a)f)=aF(f) ⇔ F(bf)=σ(b)F(f) | holds | none |
| 5.6 Check 3 | Vec^ω on ℤ/5 over ℚ(ζ₅) | squares {1,4}; over a=4, b²=4 ⇒ b∈{2,3} of order 4, b²≠1 ⇒ no section; Γ^lab=1 | holds (EGa Ex. 3.4, 3.6) | none |
| 5.6 Checks 1–2 | Fib/Yang–Lee; Rep(C₃) over ℚ(ζ₃) | global dims (5±√5)/2 differ ⇒ Γ_C=1; Vec_C₃(ℚ) fixes labels ⇒ Γ^lab=Γ, field ℚ | holds | none |
| 5.1 vs TannakianCategories §4.1 | abelian D, L/K separable | L-modules in D are summands of L⊗X; both Homs L⊗Hom ⇒ C_(L)≃D_L | same object, no comparison | R01 |
| 5.3(c) vs TannakianCategories §4.3 | Rep_ℝ(G), ℂ/ℝ | both give Rep_ℝ(G) ≃ (Rep_ℂ(G), conjugation)^Γ | two owners | R01 |
| Headlines 2.2/3.2 (unchanged) | module docstring | named as not statable at the pins | holds | none |
| Headlines 5.3, 5.4(d) | pinned libraries | no carrier for a coherent semilinear action on a category | not statable; docstring silent | C02 |
| Conventions insertion (line 54); fingerprints | Layers 0–4 | inserted clause adds no hypothesis; no unit's statement changes | 18 editorial entries correct | none |
| Sampled §§0.1, 1.1 (cited by Layer 5) | arbitrary field k | Conventions lines 46–47 put both over any k; §0.1 has restriction along homomorphisms (used for H≤Γ, Gal(L/K′)≤Γ) | supports the use | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | CohomologyOfGroups (no section) | roadmap on main | no section states H², H³; it consumes Mathlib `groupCohomology` | C04 |
| 5.1, 5.3 | TannakianCategories §§4.1, 4.3 (not cited) | main, README lines 514, 562 | yes: module-object scalar extension; Galois 2-equivalence | R01 |

- Sources: EGa (arXiv v2) read at §§3.1–3.9, Propositions 3.5 and 3.8, Examples 3.3–3.4, 3.6, 3.9–3.11 (pp. 4–13). Venue confirmed on Crossref (IMRN 2012, no. 13, 3040–3063). Sosna Lemma 2.7 (Appl. Categ. Structures 22 (2014), Crossref) read for the scope check. Seeded targets 5.1, 5.4 and 5.5 checked against EGa; the seeded §§0.2–3.2 are outside the change.
- Library at the pins, 18 declarations opened: Mathlib `Idempotents.Karoubi`, `karoubiUniversal₂`, `Functor.Linear`, `Algebra.IsSeparable`, `linearIndependent_monoidHom`, `Algebra.trace_surjective`, `groupCohomology`, `Rep.ofMulDistribMulAction`; Tau Ceti `GaloisDescent` (3), `CrossedSystem`, `CrossedSystem.Algebra`, `gaugeEquiv`, `Algebra.index`, `Karoubi` linear, monoidal and rigid instances.
- Cross-roadmap: CohomologyOfGroups, TannakianCategories Layer 4 and SchemeAndStackFoundations §1.24 on main; FusionCategoriesOverArbitraryFields and FusionArithmeticAndLifting at their open heads.
- Dependency check run independently: `depcheck: 81 roadmaps, 302 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 19322f3f9c5b (CYCLE, UNRESOLVED and HELD block)`. The supplier-gap check and the targeted build passed. The TeX-syntax hits are real (N01).
- Elaboration: `lake env lean` on Suggested.lean exits 0 with three `sorry` warnings. The file is unchanged by this pull request, and its elaborated signatures keep every binder.
- Fingerprints: all 18 units are recorded editorial, and that is correct. Before Layer 5 the diff changes only the Summary sentence (line 30) and inserts the Conventions clause (line 54).
- Description and metadata: the title and prose match the head ("cites only sections on main" holds); `core = true` fits algebra.
- Filed text: none found.

Downstream use: 5.3(a), D ≃ (D_L)^Γ, 5 clauses: idempotent complete K-linear additive D → Mathlib `Linear`, `IsIdempotentComplete`; D_L → §5.1 with Mathlib `Karoubi` and Tau Ceti `Karoubi` linear instance; semilinear action on D_L → §§5.1, 0.1; `(D_L)^Γ` → §1.1 (SheafTheoreticSmithTheory §7.3); trace-one element and Hom descent → Mathlib `Algebra.trace_surjective`, §5.2 (Tau Ceti `GaloisDescent`).

Downstream use: 5.4(d), classification of K-forms, 5 clauses: E, A, M → §5.4; Γ-module M through s → §5.4; H²(Γ,M), H³(Γ,M) → Mathlib `groupCohomology` (README cites CohomologyOfGroups, C04); forms D with D_L ≃ C → §§5.1, 5.3; equivalence of forms → §5.3(b).

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, BraidedFusionAndModularData (main), BraidedFusionWittAndCores, FiniteTypeAVOARealization (open heads). By object, also read TannakianCategories, SchemeAndStackFoundations §1.24 (main), FusionCategoriesOverArbitraryFields and FusionArithmeticAndLifting (open). What they share with Layer 5:
- Scalar extension and Galois descent of symmetric tensor categories: owner TannakianCategories §§4.1, 4.3 (R01).
- Scalar extension and the Galois-orbit decomposition of extended simples: also in FusionCategoriesOverArbitraryFields §§2.1–2.3 (open). Whichever of the two pull requests merges second should cite the other.
- The fusion roadmaps and FusionArithmeticAndLifting §0.3 (fields of definition generated by coefficients, not Galois descent) share nothing with Layer 5.

Source independence: 7 changed passages compared with 2 sources (EGa §3.1, §3.4, Proposition 3.5 and its proof, Examples 3.4, 3.9 and 3.11; Sosna Lemma 2.7), changed passages only. Nothing is shared beyond forced mathematics; the longest overlap is about 6 words, in the X⊗X=4·1 description of EGa Example 3.11. Largest share: EGa, 1 of the 1 locator in the changed text. Contents compared with EGa §3, because the diff adds a layer: independent. 5.4 merges EGa §§3.2–3.5, and 5.2, 5.3 and 5.5 have no EGa counterpart. The order is forced by 5.4 and 5.6 needing 5.3.

Research link: Layer 5 is the descent and forms theory of Etingof–Gelaki (IMRN 2012) §3, Propositions 3.5 and 3.8. Their Examples 3.6–3.13 and §4 use it to classify forms and minimal fields of definition of fusion categories. This rests on the README's source line and the EGa text read.

Scope: mainstream mathematics — the new layer states the Galois descent and forms theory of Etingof–Gelaki, IMRN 2012 no. 13, 3040–3063 (Crossref-verified, DOI 10.1093/imrn/rnr119), with abelian-category descent as in Sosna, Appl. Categ. Structures 22 (2014) (Crossref-verified); no notion is the author's own.

## Not verifiable

- The published IMRN text of EGa was not read; locators and pages were checked against arXiv v2, whose pages C03 quotes.
- Refereed sources for the nonsplit generalized crossed product of 5.5 (Teichmüller; Karpilovsky) were not read. 5.5 was checked by computation and against Tau Ceti's `TauCeti.CrossedSystem`.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- FusionCategoriesOverArbitraryFields (open pull request #7101), §§2.1–2.3, also constructs the scalar extension of linear tensor categories with its universal property, and the Galois-orbit decomposition of an extended simple. §§5.1 and 5.5(c) here do the same. Neither pull request cites the other.
