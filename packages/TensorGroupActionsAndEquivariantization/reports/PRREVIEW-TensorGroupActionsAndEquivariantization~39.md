# Review of TensorGroupActionsAndEquivariantization (pull request #7931 at 5f35275)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 309 changed lines since `19322f3`. The previous review's one finding and its eight minor remarks are all repaired at this head: Layer 5 now compares its scalar extension with the module category of TannakianCategories §4.1, cites §4.3 for the Tannakian case of descent, and names the pinned Tau Ceti and Mathlib declarations it uses. The new comparison and the new sentences of 5.3 were recomputed and hold, every newly named declaration resolves at the pins, and the new Etingof–Gelaki locators match the text. Accepted; one small correction (the description does not name the new supplier), not blocking. One overlap with another open pull request is left to the human reviewers.

## C01 — The description does not say that the pull request makes TannakianCategories a supplier

A reader of the description learns of no cross-roadmap dependency, but the head adds one: §5.1 and §5.3 now carry TannakianCategories §§4.1 and 4.3 on their *Needs:* lines, and the supplier contracts gain a subsection "From TannakianCategories". The sentence "The text cites only sections on main." stays true (both sections are on main), but it does not name the supplier. A sentence such as "Layer 5 takes the category of L-modules in a tensor category and the Galois descent of Tannakian categories from TannakianCategories §§4.1 and 4.3, and compares its own constructions with them" would bring the description up to date.

## Verified sound

Previous review (at `43fd425`), remark by remark:

- R01 (TannakianCategories §§4.1, 4.3 not cited or compared): repaired. §5.1 has the paragraph "Comparison with modules" with the equivalence `D_L ≃ D_(L)` and TannakianCategories §4.1 on its *Needs:* line; §5.3 says the braided form of (c) "restricts, through the comparison of 5.1, to the Galois form of descent of TannakianCategories §4.3, which is cited for this case"; Scope and ownership divides the work.
- C01 (pinned declarations planned again): repaired. The proof of 5.2 is now a citation of the two `TauCeti.GaloisDescent` lemmas; 5.1 names the Karoubi instances; 5.5(a) names `TauCeti.CrossedSystem.Algebra` and `gaugeEquiv` and keeps only the central-simplicity statement as the target.
- C02 (module docstring silent on Layer 5): repaired, by the new paragraph of the docstring.
- C03 (one locator for six sections): repaired, a locator line at each of 5.1, 5.3, 5.4, 5.5, 5.6.
- C04 (CohomologyOfGroups with no section): repaired, 5.4 now cites Mathlib `groupCohomology` of `Rep.ofMulDistribMulAction Γ M`.
- N01–N04: repaired (no `_{…}` outside code spans in Layer 5; supplier contracts list Layer 5's inputs; the [EGa] entry has the IMRN venue and the page convention; the Summary states the theorem of 5.3).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.1 comparison: T_σ on `D_(L)` is (X,α) ↦ (X,ασ⁻¹) | f:(X,α)→(Y,β), a∈L | a·f=β(a)f; in the target, σ(a)·′f=β(σ⁻¹σ(a))f=β(a)f, so T_σ(af)=σ(a)T_σ(f) | holds | none |
| 5.1 comparison: agreement with 1⊗σ on free modules | L⊗X, φ=σ⊗1 | φ(σ⁻¹(a)l⊗x)=aσ(l)⊗x=α(a)φ(l⊗x): φ is an isomorphism (L⊗X,ασ⁻¹)→(L⊗X,α) | holds | none |
| 5.1 comparison: equivalence `D_L ≃ D_(L)` | Rep_ℝ(C₃), ℂ/ℝ; inseparable control | Hom(iX,iY)=L⊗Hom(X,Y) (TannakianCategories §4.1); separable: every module a summand of L⊗X; three simples on both sides; 𝔽_p(t^(1/p)): L⊗L not reduced, splitting fails | holds | none |
| 5.1 comparison: monoidal | TannakianCategories §4.1 tensor product | largest quotient of X⊗Y = image of the separability idempotent; `i` is monoidal: (L⊗X)⊗_L(L⊗Y)=L⊗(X⊗Y) | holds | none |
| 5.2 proof by the two Tau Ceti lemmas | hypotheses at the pin | injective: `[Field k] [IsGaloisGroup G k L] [Finite G] [IsScalarTower k L V]`, f=inclusion of invariants, hsemi holds on invariants; span: `[FaithfulSMul G L] [Finite G]`; neither has an invertibility or dimension hypothesis | holds | none |
| 5.2 Checks (unchanged statement) | Vec_ℂ, conjugation; trivial C₂ action | Hom^Γ=ℝ, ℝ⊗ℂ≅ℂ; trivial: ℂ⊗_ℝℂ (dim 2) → ℂ (dim 1), not injective | holds | none |
| 5.3 new: abelian on both sides | D abelian; C abelian with action | `D_(L)` abelian (kernels computed in D); C^Γ abelian as T_σ are exact equivalences; with D ≃ (D_L)^Γ this is an equivalence of conditions | holds | none |
| 5.3 new: exact functors | F exact, sequence in D_L | X is a natural retract of ij(X); F_L(ij·)=i′F(j·) exact; a retract of an exact sequence is exact; converse: i′F=F_L i and i′ reflects exactness | holds | none |
| 5.3 new: fiber functors | ω on D over R; ω′ on D_L over an L-algebra R | ω_L(L⊗X)=(R⊗_K L)⊗_R ω(X), finite projective, R⊗_K L ≠ 0; ω′∘i is K-linear, exact, symmetric monoidal into Proj_R | holds | none |
| 5.3 new: restriction to Tannakian categories | Rep_ℝ(G), ℂ/ℝ; Vect(L) trivial datum | End(1)=K ⇔ End(1_L)=L, rigid, symmetric, abelian, fiber functor all transfer; both roadmaps give Rep_ℝ(G) ↔ (Rep_ℂ(G), conjugation); Vect(L)^Γ=Vect(K) | holds; matches TannakianCategories §4.3 and its Checks | none |
| 5.5(a) crossed system | general (σ_h, c) against `TauCeti.CrossedSystem` | σ_gσ_h(d)c=cσ_gh(d) is `action_mul`; (u_gu_h)u_j=c(g,h)c(gh,j)u_ghj, u_g(u_hu_j)=σ_g(c(h,j))c(g,hj)u_ghj is `factor_assoc`; product d[g]·e[h]=dσ_g(e)c(g,h)[gh] gives u_h d=σ_h(d)u_h | holds | none |
| 5.5(a) base ring and normalisation | σ_h=v_hT_h(·)v_h⁻¹ | T_h is K-linear (semilinear over L), so σ_h ∈ `D ≃ₐ[K] D`; v_1 the unit comparison gives c(1,h)=1, the field `factor_one_left` | holds | none |
| 5.5 Check 2 (touched lines) | ℂ/ℝ, c=1 and c=−1 | c=1: B=M₂(ℝ), r=2, Δ=ℝ, m=1; c=−1: B=ℍ, r=1, ind 2, m=2; r·ind Δ=|H|·ind D=2 both times | holds | none |
| 5.4 *Needs:* (Mathlib cohomology) | M={±1}, Γ=C₂ | M multiplicative with Γ-action through s; `Rep.ofMulDistribMulAction` takes exactly that; H²(C₂,ℤ/2)=ℤ/2 as the Check says | holds | none |
| Summary sentence (5.3) | Γ=1; ℂ/ℝ on Vec_ℂ | Γ=1: D_L=D, (D_L)^Γ=D; ℂ/ℝ: (Vec_ℂ)^Γ=Vec_ℝ, (Vec_ℝ)_ℂ=Vec_ℂ; same hypotheses as 5.3(a) | holds | none |
| "[EGa] treats semisimple categories over a perfect field K" | EGa §3.1 | EGa line 144–146: K assumed perfect for simplicity, C semisimple abelian with finite-dimensional Hom | holds | none |
| Module docstring: 5.3 and 5.4(d) not statable | pinned Mathlib and Tau Ceti | no carrier for a coherent group action on a category with a semilinearity condition, nor its equivariant objects (unchanged since the previous review; the file's declarations are unchanged) | holds | none |
| Conventions clause; fingerprints | Layers 0–4 | the clause names Layer 5's fields and alters no hypothesis of §§0.1–3.2; 18 units, opening material only | editorial is right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | TannakianCategories §4.1 | main, "4.1 Modules in a tensor category and scalar extension" | yes: `C_(A)`, the functor `i`, `A ⊗ Hom(X,Y) ≅ Hom(iX,iY)`, the tensor product as image of the separability idempotent, the separable case for an arbitrary tensor category | none |
| 5.3 | TannakianCategories §4.3 | main, "4.3 Descent of Tannakian categories" | yes: for k′/k finite Galois, the 2-equivalence C ↦ (C_(k′), β) with σ-semilinear tensor autoequivalences and the cocycle condition | none |

- Sources: EGa (arXiv v2) reread at §3.1 (p. 4), Remark 3.2 (p. 5), §§3.2–3.4 (pp. 5–7), Examples 3.3, 3.4, 3.6 (pp. 6–8), Proposition 3.5 (p. 7), Proposition 3.8 (pp. 9–10, (iii) on p. 10), Examples 3.9, 3.10 (pp. 10–11), 3.11 (p. 11), §3.9 (p. 13): all eleven locators and the printed page numbers the head gives agree. Seeded targets 5.1, 5.2, 5.4, 5.5, 5.6 fall in the change and were checked; §§0.1–3.2 are outside it and untouched.
- Library at the pins, 19 declarations elaborated with `#check` in one probe file, all found: Mathlib `karoubiUniversal`, `Functor.Linear`, `Algebra.IsSeparable`, `linearIndependent_monoidHom`, `Algebra.trace_surjective`, `groupCohomology`, `Rep.ofMulDistribMulAction`; Tau Ceti `instLinearKaroubi`, `instLinearToKaroubi`, `Karoubi.instMonoidalCategory`, `toKaroubiMonoidal`, `Karoubi.instRigidCategory`, the two `GaloisDescent` lemmas, `CrossedSystem`, `CrossedSystem.Algebra`, `Algebra.gaugeEquiv`, `CrossedSystem.opInv`, `Algebra.index`. Statements opened: `RepresentationTheory/GaloisDescent/Injective.lean`, `…/Span.lean`, `Algebra/CrossedProduct/Noncommutative/Basic.lean`.
- Cross-roadmap: TannakianCategories Conventions, §§3.1, 4.1, 4.3 read on main; it does not cite this roadmap. FusionCategoriesOverArbitraryFields read at its open head.
- Dependency check run: `depcheck: 145 roadmaps, 744 edges, 0 problem(s)`. Section check run: `sections: 0 finding(s) against 19322f3f9c5b (CYCLE, UNRESOLVED and HELD block)`. The worker's other checks, the supplier-gap check and the targeted build passed.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with three `sorry` warnings and nothing else; the pull request changes only its module docstring, and the six elaborated signatures keep every binder.
- Record: no layer, section or item of the README at `19322f3` is removed or retitled; the head adds Layer 5 and one supplier subsection. No file outside the folder changes apart from the pull request's own fingerprint record. `core = true` fits (algebra).
- Fingerprints: 18 transitions, all recorded editorial and read so; correct, since before Layer 5 the diff changes only the Summary sentence and inserts the Conventions clause.
- Filed text: none found.

Downstream use: 5.3(a), D ≃ (D_L)^Γ, 5 clauses: idempotent complete K-linear additive D → Mathlib `Linear`, `IsIdempotentComplete`; D_L → §5.1 with Mathlib `Karoubi`, `karoubiUniversal` and Tau Ceti `instLinearKaroubi`; semilinear action on D_L → §§5.1, 0.1; `(D_L)^Γ` → §1.1; trace-one element and Hom descent → Mathlib `Algebra.trace_surjective`, §5.2 (Tau Ceti `GaloisDescent`).

Downstream use: 5.4(d), classification of K-forms, 5 clauses: E, A, M → §5.4; Γ-module M through s → §5.4; H²(Γ,M), H³(Γ,M) → Mathlib `groupCohomology` of `Rep.ofMulDistribMulAction Γ M`; forms D with D_L ≃ C → §§5.1, 5.3; equivalence of forms → §5.3(b).

Overlap check: read ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, BraidedFusionAndModularData (main), BraidedFusionWittAndCores, FiniteTypeAVOARealization (open heads); by object also TannakianCategories (main) and FusionCategoriesOverArbitraryFields (open). Scalar extension and Galois descent of Tannakian categories: owner TannakianCategories §§4.1, 4.3, now cited and compared. Scalar extension of linear tensor categories and the Galois-orbit decomposition of extended simples: also in FusionCategoriesOverArbitraryFields §§2.1–2.3 (open, not on main; left to the human reviewers). The fusion roadmaps share nothing with Layer 5.

Source independence: 8 changed passages compared with 2 sources (EGa §3.1, Remark 3.2, Proposition 3.5, Proposition 3.8, Examples 3.9, 3.10, 3.11; TannakianCategories' cited Deligne–Milne statement only through that roadmap's own wording), changed passages only; nothing shared beyond forced mathematics. Largest share: EGa, 5 of the 5 locator lines of the changed text. Contents compared with EGa §3 because the diff adds a layer: independent (5.4 merges EGa §§3.2–3.5; 5.2, 5.3 and 5.5 have no EGa counterpart; the order is forced by 5.4 and 5.6 needing 5.3).

Research link: Layer 5 is the descent and forms theory of Etingof–Gelaki (IMRN 2012) §3, Propositions 3.5 and 3.8, whose Examples 3.6–3.13 and §4 use it to classify forms and minimal fields of definition of fusion categories; its Tannakian case is the descent of Deligne–Milne 3.13 as TannakianCategories §4.3 states it. Rests on the README's locator lines and the EGa text read.

Scope: mainstream mathematics — the new layer states the Galois descent and forms theory of Etingof–Gelaki, IMRN 2012 no. 13, 3040–3063 (Crossref-verified, DOI 10.1093/imrn/rnr119), with abelian-category descent as in Sosna, Appl. Categ. Structures 22 (2014) (Crossref-verified); no notion is the author's own.

## Not verifiable

- The published IMRN text of EGa was not read; locators and pages were checked against arXiv v2, which the README names as the version its page numbers refer to.
- Refereed sources for the nonsplit generalized crossed product of 5.5 (Karpilovsky, cited by the Tau Ceti file) were not read; 5.5(a) was checked by computation against `TauCeti.CrossedSystem`.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- FusionCategoriesOverArbitraryFields (open pull request #7101), §§2.1–2.3, also constructs the scalar extension of linear tensor categories and the Galois-orbit decomposition of an extended simple; §§5.1 and 5.5(c) here do the same. Neither pull request cites the other.
