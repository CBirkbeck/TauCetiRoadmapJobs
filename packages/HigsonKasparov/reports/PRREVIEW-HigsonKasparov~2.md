# Review of HigsonKasparov (pull request #10264 at aa2344a)
**Verdict:** needs changes

**Summary.** Changes are needed: the new descent statement uses the wrong representable KK group, the new spectral criterion confuses finite multiplicities with compact resolvent, and the cutoff comparison omits continuity. The six previous findings are repaired; these three findings concern their repairs. There is one small correction and no format notes. Several source texts remain unavailable, and the previous provenance and licence questions remain for human reviewers.

## R01 (P1) — The descent statement of §11.3 uses RKK where its definitions require ℛKK

The claimed identification with K_i(B ⋊ G) is false under the definition immediately preceding it, so §§11.5–11.7 cannot use this interface. In `TauCetiRoadmap/HigsonKasparov/README.md`, line 536, RKK(Z; A, B) adds a C₀(Z) tensor factor to both coefficients; ℛKK instead uses their given C₀(Z)-algebra structures. The descent theorem and the class Λ_Y are then written using RKK with coefficients that already carry those structures.

Take G trivial, Y the discrete two-point space, B = C(Y) = ℂ² and i = 0. The displayed RKK(Y; C(Y), B) is ℛKK(Y; ℂ⁴, ℂ⁴): each of its two base fibres contributes KK(ℂ², ℂ²) = ℤ⁴, giving ℤ⁸. The asserted K₀(B) is ℤ². With ℛKK(Y; C(Y), B), each fibre instead contributes KK(ℂ, ℂ) = ℤ, giving ℤ² as required. Kasparov–Skandalis, Theorem 5.4, printed p. 180, uses the given C₀(Y)-algebra structures, not an additional tensor factor. Change the three groups in the descent clause, including the group containing Λ_Y, to ℛKK; keep RKK for the separately defined constant-coefficient construction and p*.

## R02 (P2) — Finite eigenvalue multiplicities do not imply the growth condition asserted in §3.3

The compact-resolvent theorem now has the necessary injectivity hypothesis, but its new explanation makes a false converse. In `TauCetiRoadmap/HigsonKasparov/README.md`, line 176, the oscillator eigenvalues are said to have finite multiplicities “exactly when the eigenspaces are finite-dimensional, |λ_j| → ∞ and no λ_j is 0”.

Set α = 1/2, choose a transcendental τ in (0, 1), and put h e_j = √(1 + τ^j)e_j on ℓ²(ℕ≥1, ℝ). An occupation vector k has energy Σ_j k_j(1 + τ^j). Equality of two such energies is a polynomial relation in τ, forcing the occupation vectors to coincide. Its multiplicity is 2^r, where r is the finite number of occupied modes; the vacuum has multiplicity 1. Thus every eigenvalue has finite multiplicity, although λ_j → 1. The one-particle energies 1 + τ^j accumulate at 1, preventing compact resolvent. Replace “have finite multiplicities” in the equivalence by “have only finitely many eigenvalues, counted with multiplicity, below each finite bound”.

## R03 (P2) — The pinned IsCutoff predicate does not include continuity

The new comparison in §4.1 identifies continuous cutoff functions with a strictly larger class. `TauCetiRoadmap/HigsonKasparov/README.md`, line 209, says they “are those of `TauCeti.MulAction.IsCutoff`”. At the pin, `TauCeti/Topology/Algebra/GroupAction/Cutoff.lean`, lines 75–83, that structure requires nonnegativity, sum one and finite translates meeting the topological support, but no continuity.

Let ℤ/2 act on ℝ by reflection and set c(x) = 1 for x > 0, c(0) = 1/2, and c(x) = 0 for x < 0. This proper action satisfies c(x) + c(−x) = 1; the finite-translates condition is automatic because the group is finite. Thus IsCutoff holds, but c is discontinuous. Say “the continuous functions satisfying `TauCeti.MulAction.IsCutoff`”. The normalization theorem `isCutoff_div_finsum`, lines 177–180, likewise supplies that predicate; continuity must be retained separately.

## C01 — The Lean docstring incorrectly says that the pin has no C*-algebra K-groups

In `TauCetiRoadmap/HigsonKasparov/Suggested.lean`, lines 29–34, remove K-groups from the list of missing carriers. The pin defines `TauCeti.UnitizationKZero` in `TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.lean`, line 101, and `TauCeti.UnitizationKOne` in `TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.lean`, line 135. Their C*-algebra homotopy invariance is in `TauCeti/Analysis/CStarAlgebra/Homotopy/KTheory.lean`, lines 43–69. The missing equivariant Kasparov and topological assembly carriers still justify not stating the Baum–Connes headline in Lean.

## Questions for the author

- In §11.6, line 557, is the intended comparison x ↦ μ^(A ⊗ F)(x ⊗ σ_F(η))? The assembly map μ^F defined in §11.2 has target K_*(F ⋊ G), whereas the asserted identification lands in the E′-summand of K_*((A ⊗ F) ⋊ G). Tu, Theorem 5.19, was unavailable, so I could not check its precise comparison map.

## Previous findings

- R01 — repaired: §3.3, lines 176 and 184, adds injectivity of h and both kernel counterexamples. The new multiplicity assertion has the separate defect R02 above.
- R02 — repaired: §5.3, lines 287 and 295, uses the even central subalgebra and explicitly distinguishes it from the whole centre.
- R03 — repaired: OperatorKTheory §7.8 supplies σ_B, its unit and product laws; §§10.1 and 11.7 cite it.
- R04 — repaired: §§11.1–11.2 now treat locally compact groups, §11.5 includes split surjectivity, and §§11.6–11.7 supply the general Baum–Connes route. Its new descent interface has defect R01 above.
- R05 — repaired: §4.1, line 216, uses the right Haar normalization ∫ c(h)Δ(h)⁻¹ dh = 1.
- R06 — repaired: §8.2, line 419, uses the spectral-gap radius √(2α)(1 + αN), with the small-α counterexample retained.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 discrete metric-properness comparison | ℤ translating ℝ, B = [−1,1] | {n : (n+B)∩B ≠ ∅} = {−2,−1,0,1,2}; relatively compact = finite | agrees | none |
| §1.2 amenable consequence; removed Lean corollary | finite S₃ | H = 0 gives proper action; φ = 1 has cofinite limit 0; both predicates true | consequence retained | none |
| §1.3 explicit Reiter action | ℤ; p uniform on M consecutive integers | ‖L₁p−p‖₁ = 2/M = ‖λ₁√p−√p‖₂²; disjoint supports give norm² = 2 | construction unchanged | none |
| §3.3 injective compact-resolvent case | H = ℝ, h = 2; α = 1/2 | energies 4k; multiplicities 1 at k=0, 2 otherwise; finitely many below each bound | repaired | none |
| §3.3 kernel controls | h = 0 on ℝ; diag(0,1,2,…) | zero-mode factor H(ℝ) lies in kernel, dimension ∞; zero resolvent is scalar identity | excluded | none |
| §3.3 multiplicity equivalence | λ_j² = 1+τ^j; τ transcendental; α = 1/2 | energy Σk_j(1+τ^j), multiplicity 2^r; λ_j → 1, not ∞ | converse false | R02 |
| §3.3 bounded-difference estimate | h₁ = 0, h₂ = 2; first oscillator state | ‖(h₁(B)−h₂(B))ξ‖ = 2√(2α) = ‖h₁−h₂‖‖Bξ‖ | lower bound on h_i unnecessary here | none |
| §3.4 use of repaired §3.3 | h = diag(1,2,…) | h_α eigenvalues 1+αj ≥ 1; energies 2α(1+αj)²k_j | injectivity and growth hold | none |
| §4.1 right Haar normalization | G acting on itself | ∫c(g⁻¹x)dg = ∫c(h)Δ(h)⁻¹dh = 1 | repaired | none |
| §4.1 native cutoff comparison | ℤ/2 reflecting ℝ; step c | c(x)+c(−x)=1; at 0 the left limit is 0, value 1/2, right limit 1 | native predicate permits discontinuity | R03 |
| §5.3 even centre | dim V = 1; odd v, grading ε | (v⊗gε)(f⊗m)=vf⊗gεm=(f⊗m)(v⊗gε); even centre is S^ev⊗C₀ | repaired | none |
| §8.2 spectral-support Check | α=.01, N=1000, h_V=N | gap²=2.42, radius≈1.5556; excited spectrum satisfies x²+2.42≥2.42; radius 10 also admits eigenvalue 5 | corrected support kills excited states | none |
| §10.1 tensoring and descent | G trivial, B=ℂ² | σ_B(1)=I₂ in KK(B,B); λ_B=id; both inverse products I₂ | required laws supplied | none |
| §10.2 free-group Check | ranks 0,1,2 | amenability true,true,false; K-amenability true,true,true | restriction to rank≥2 repairs Check | none |
| §11.1 universal space | compact G; G=ℤ | mass of convex mixture remains in (1/2,1]; normalized Haar mass=1; M₁(ℤ)=ℝ | matches KS03 | none |
| §11.2 module normalization | non-unimodular G; involution at g | Δ(g)⁻¹Δ(g⁻¹)⁻¹/²=Δ(g)⁻¹/², giving ⟨h₂,h₁⟩*=⟨h₁,h₂⟩ | modular factor agrees | none |
| §11.2 projection and retraction | C₃; i(a)=(a,0), r(a,b)=a | p²=3(1+u+u²)/9=p; ri=1; for μ′=I₂, rμ′⁻¹i=1 | assembly/retraction consistent | none |
| §11.3 constant-coefficient definition and Check | G trivial; Z={0,1}; A₁=B₁=ℂ | RKK(Z;ℂ,ℂ)=ℤ⊕ℤ=K⁰(Z) | Check correct | none |
| §11.3 descent identification | G trivial; Y={0,1}; B=ℂ² | stated RKK=ℤ⁸; claimed K₀(B)=ℤ²; corrected ℛKK=ℤ² | false with stated notation | R01 |
| §11.4 finite-subgroup induction | F=Γ=S₃, D=ℂ | Ind_Γ^Γℂ=ℂ; C*S₃=ℂ⊕ℂ⊕M₂; K₀=ℤ³=R(S₃), K₁=0 | finite nonabelian control passes | none |
| §11.5 proper coefficients | G=ℝ, D=C₀(ℝ), translations | D⋊G=K(L²ℝ); K₀=ℤ, K₁=0; proper-action side gives (ℤ,0) | consistent after R01 | none |
| §11.6 idempotents and summand | G trivial; A=ℂ²; η=(1,0), D=(1,0)ᵀ | γ=1; E=diag(1,0)=E²; im(E:ℤ²→ℤ²)=ℤ=K^top₀(1;ℂ) | algebraic control passes; locator unavailable | none |
| §11.7 nondiscrete Baum–Connes headline | G=𝕋, B=ℂ; G=ℝ, B=ℂ | 𝕋: both sides (ℤ[t,t⁻¹],0); ℝ: both sides (0,ℤ), via C*(ℝ)=C₀(ℝ) | generality consistent; route needs R01 | none |

Untouched statements and their adversarial rows stand as in the previous review of `9a14dfe`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CoarseGeometryOfGroupsDictionary §2.2 | yes | yes | finite transporters of bounded sets |
| 1.2 | FactorRigidity §4.1 | yes | yes | Haagerup property and Schoenberg |
| 1.3 | AmenableGroups §5.2 | yes | yes | finite-test Reiter condition |
| 3.3 | UnboundedOperators UO-A01–UO-A03 and UO-E01 | yes | yes | spectral calculus, sum domains and cores |
| 4.1 | HilbertModules §5.1 | yes | yes | nondegenerate central C₀(X)-action |
| 5.3 | HilbertModules §5.1 | yes | yes | same proper-algebra carrier |
| 8.2 | HilbertModules §5.1 | yes | yes | continuous-field carrier |
| 10.1 | OperatorKTheory §§7.1, 7.2, 7.3 and 7.8 | yes | yes | equivariance, both descents, σ_B |
| 10.1 | OperatorAlgebraDynamics D2 | yes | yes | regular representations and weak containment |
| 10.2 | OperatorKTheory §5.1 | yes | yes | gradings and parity conventions |
| 11.2 | OperatorKTheory §§6.2, 7.1 and 7.2 | yes | yes | products, equivariant KK, full descent |
| 11.2 | OperatorAlgebraDynamics D1 and D2 | yes | yes | full and reduced crossed products |
| 11.3 | OperatorKTheory §§7.1, 7.2 and 7.8 | yes | yes | KK and exterior products; R01 is internal |
| 11.4 | OperatorKTheory §7.2 | yes | yes | Green–Julg |
| 11.4 | OperatorAlgebraDynamics D3 | yes | yes | induced algebras and Green imprimitivity |
| 11.4 | HilbertModules §3.5 | yes | yes | imprimitivity bimodules |
| 11.5 | OperatorKTheory §§2.3, 3.2 and 7.2 | yes | yes | continuity, six-term sequence, Green–Julg |
| 11.5 | OperatorAlgebraDynamics D1 | yes | yes | exactness of full crossed products |
| 11.6 | OperatorKTheory §§7.1, 7.2 and 7.8 | yes | yes | equivariant products, descent, σ_F |
| 11.7 | OperatorKTheory §§5.4 and 7.8 | yes | yes | Clifford degree change and exterior tensoring |

- Sources: 7 changed passages compared with KS03, Lemma 4.1 and pp. 174–178, Definition 5.1, Proposition 5.3, Theorem 5.4 and Proposition 5.11; the descent notation must be translated as R01 explains. Other changed locators remain uncertified below.
- Pin checks: `HasHaagerupProperty` (Basic.lean:54), `hasHaagerupProperty_of_amenable` (Amenable.lean:70), `IsCutoff` (Cutoff.lean:75), `isCutoff_div_finsum` (Cutoff.lean:177), `UnitizationKZero` and `UnitizationKOne` (files and lines in C01); no equivariant KK or assembly carrier found.
- Supplier audit: 20 citation rows resolved against main and the same-PR OperatorKTheory §7.8; its σ_B identity, product and parity laws supply the former gap. No change outside the two declared folders against the PR merge base; `core = true` is present.
- Automatic checks: all worker checks passed, including the targeted build and supplier-gap check. Independent dependency output: `depcheck: 169 roadmaps, 1171 edges, 0 problem(s)`. Independent section output: `sections: 0 finding(s) against 9c8f9799ade2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` succeeds with one `sorry` warning. A clean `#check @name` probe covers all three actual declarations; no binder is lost. The one-tactic `simp`, `rfl`, `infer_instance` probe does not prove the retained theorem. The word “to” in its docstring is not a fourth declaration.
- PR text: checked the title, prose and `roadmap-summary` block against the head; generalization, removed Lean corollary and OperatorKTheory addition are described. Previous C01–C04 are addressed; the cutoff comparison's new defect is R03.
- Scope additions: §§11.3 and 11.6 repair the locally compact assembly route using published operator K-theory; no added target rests on FireflySentinel's repository. Native Hilbert spaces, affine isometries, Haagerup property and C*-algebras supply the lowest rung.
- Filed text: none found.

Overlap check: read OperatorKTheory, CStarClassification, FactorRigidity, AssemblyMapsAndNovikovConjecture and CoarseGeometryOfGroupsDictionary; KK products belong to OperatorKTheory, classification to CStarClassification, Haagerup theory to FactorRigidity, discrete metric properness to CoarseGeometryOfGroupsDictionary, and L-theoretic assembly to AssemblyMapsAndNovikovConjecture. The focused open/main search found no other owner of the newly added representable KK and γ-duality targets. The broader overlap conclusions stand as in the previous review.

Source independence: changed passages only; 7 passages compared with 1 source, KS03, with no copied prose found. Higson–Kasparov has the largest share, 78 of 117 source-name locator occurrences in the layers; its text and contents remain unavailable. No layer was added, removed or reordered, so the previous arrangement assessment stands; the new Kasparov and Tu passages could not be compared.
Research link: Kasparov–Skandalis (2003) use A(H), the Dirac extension and Higson–Kasparov's Theorems 6.10 and 7.8 to prove the Novikov conjecture for groups acting on bolic spaces (their §8, read); the README's Summary gives the Baum–Connes conjecture with coefficients for amenable and free groups.
Scope: mainstream mathematics — Higson–Kasparov, Invent. Math. 144 (2001); Kasparov–Skandalis, Ann. Math. 158 (2003); Guentner–Higson–Trout, Mem. AMS 148 (2000), as previously verified. Added Kasparov, Invent. Math. 91 (1988), and Tu, K-Theory 16 (1999), verified through [Kasparov's bibliography](https://as.vanderbilt.edu/math/bio/?who=gennadi-kasparov) and [Numdam's bibliography](https://www.numdam.org/articles/10.24033/asens.2283/).

## Filed text

Filed text: none found.

## Not verifiable

- Higson–Kasparov: the source service resolves only to a paywalled publisher; changed §§1.3, 3.3, 5.3, 8.2 and 11.7 locators, and the new claims about its implicit hypotheses and terminology, remain uncertified.
- Kasparov (1988), Definition 2.19, Propositions 2.20–2.21 and Theorem 2.14: the source service resolves only to a paywalled publisher; exact locators and wording unavailable.
- Tu (1999), Proposition 5.12, Theorem 5.19, Proposition 5.20, Remark 5.21 and Proposition 5.23: the source service found only a Portico landing page it could not classify; the general duality source remains unread.
- Guentner–Higson–Trout: the AMS endpoint returned HTTP 403; Chabert–Echterhoff: the EMS host was not recognized by the source service. The affected induction and proper-coefficient locators remain unread.
- The provenance repository was not opened; comparison with that formalization remains outside this incremental review, as in the previous report.

## Source issues

- **Misprint** in KS03 at the paragraph preceding Proposition 5.3, printed p. 179: the source says the product of x with y ∈ KK^Γ(A,B) retains coefficient A; it should be an element with coefficient B; affects nothing.

## For the human reviewers

- Not tested: Higson–Kasparov carries 78 of 117 locator occurrences and could not be read, so the wording and arrangement of Layers 2, 3, 5–9 were not compared with it.
- Licence: the README's Provenance section names FireflySentinel/bost-conjecture (Apache 2.0, by the pull request's author) as a source; the Lean file was not compared with it. Its headline statements are Higson–Kasparov's.
- Licence: the copyright line of `TauCetiRoadmap/HigsonKasparov/Suggested.lean` (line 2) names a person, not the pull request's account or the project.
