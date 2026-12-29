# Review of AbelianDualityAndLiftingPartII (pull request #9941 at e1bce95)
**Verdict:** accepted

**Summary.** Possibly out of scope: the general headlines 1.6, 3.7, 3.8 and 3.9 are outside the OpenAI formal library, and no refereed source states them. On the mathematics the folder is accepted with no finding: the statements, the eight supplier sections it adds and the three Lean signatures checked out against the formal library, the Stacks project, the suppliers and the pins, including the Checks I recomputed. There are three small corrections (supplier-section ids that other open pull requests also add, one sentence of the description, one missing consumer entry) and one format note. None of them blocks. The scope question is left to the maintainers.

## C01 — Five of the supplier-section ids added here are also added, with different content, by other open pull requests.

AbelianSchemesAndArithmeticModuli §A1.10 and §A2.11 are also added by #9810, where they are the isomorphism locus and the duality locus, and #9810 adds §A2.12 too. AdicSpacesPartIV §F1.19 is also added by #9802 (Čech cochains over dagger-finite rings). SchemeAndStackFoundations §4.27 is also added by #7915 and #9840, and §5.14 by #6898 and #8113. Whichever pull request merges second has to renumber its addition and every citation of it. The merge order puts #9810 before this roadmap, so on the AbelianSchemesAndArithmeticModuli side the repair falls here. The two sections become the next free ids, §A1.11 and §A2.13 at #9810's head. Their citations follow: 2.4 and its Dependencies, 3.7 and its Dependencies, Scope and ownership, and the supplier contracts.

The merge-order paragraph says the README cites AdicSpacesPartIV and SchemeAndStackFoundations "by the numbering of" #9802 and #9840. That claim comes from this same collision. Both of those pull requests carry consumers of this roadmap, so they do not need to merge first.

## C02 — The description says nothing else changes in the supplier folders, but AbelianSchemesAndArithmeticModuli's `Suggested.lean` gains a declaration.

The sentence is "(new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The diff also appends `TauCetiRoadmap.AbelianSchemesAndArithmeticModuli.AbelianScheme.eq_of_restrict_jacobson`, which states the new §A1.10(1), to that roadmap's `Suggested.lean`. It elaborates with only the `sorry` warning. A correct version would be: "(new sections at the end of a layer, and one declaration appended to AbelianSchemesAndArithmeticModuli's `Suggested.lean` for its new section on rigidity along the Jacobson radical, all cited from this roadmap; nothing else in those folders changes)".

## C03 — The Downstream consumers entry for FunctionFieldLeadingTermsPartIII leaves out 3.9.

The entry says that roadmap uses 1.2(e) and 3.5(e). Its README at its open head also cites 3.9: it derives (Mod) for the Tau Ceti objects from 3.9 (its README, line 1094) and lists "§§1.2, 3.5 and 3.9" among its suppliers (line 77). Add 3.9 to that entry. 3.9 is the section named there as giving (Mod) without the named classes.

## N01 — "Test ring at `p`" has the same name as Tau Ceti's `TauCeti.IsTestRing`, which is a different notion.

Tau Ceti's `TauCeti.IsTestRing` (file `RingTheory/TestRing.lean`) means an absolutely integrally closed, reduced ring with an idempotent divisibility condition. A clause in 1.1(a) saying the two notions differ would keep a reader from citing the wrong one. CrystalsAndSyntomicWindowsPartIII already adds such a clause.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a) weak completeness, test rings | `p = 0`, `p = 1`; `ℤ` at `p = 2`; `ℤ_(p)` | `p = 0`: sum `x₀`, `A† = A`; `p = 1`: `⋂ 1ⁿA = A`; `Σ_(n odd) 2ⁿ = −2/3 ∉ ℤ`; `Σ p^(k²)` has non-periodic digits | holds, Checks true | none |
| 1.1(iii), (v) for every `p` | OAI `WeakCompletion/Noetherian.lean` | `p : ℕ`, no primality; route `noetherian_of_faithfullyFlat` of the completion, as the Status says | holds | none |
| 1.1(d) free flat modules | PID; `ℤ[√−5]` | `(2, 1 + √−5)` projective rank one, not principal | Check true | none |
| Cocycle sign (Conventions) | `Spec ℤ`, `t_R = [R a field]`, `ℤ → ℚ` | `c_t = 1 − 0 = 1`, `(x, 0) ↦ (x, 1) = (x, t_ℚ)`; opposite sign `(x, −1)`; cocycle identity verified | holds | none |
| 1.2(c) splitting linearity | elliptic `C/𝔽_p`, `ψ(t) = tᵖ − at` | `ψ(rv) − rψ(v) = (rᵖ − r)vᵖ ≠ 0` for `r ∉ 𝔽_p`; `ψ_*c = Fr(c) − ac = 0` | Check true | none |
| 1.2(d) (BC) | `K = [R →t R]`, `R = k[t]`, `i = 0` | `W = R/(t)`, `Tor₁(W, κ(0)) = k = H⁰(K ⊗ κ(0))`, `H⁰(K) = 0`; `Tor₁(W, κ(y)) = 0` ⇒ both sequences split | holds | none |
| 1.2 Comparison, 1.6 | `K = 0`; `K = k × k` with `E`, `E²` | `K = 0` vacuous; `H¹ = k × k²` projective not free, dims `1, 2` | holds | none |
| 2.3(a) henselian surjection | `ℤ_(5) → 𝔽_5`, `T² + 1`, `g(T) = 2` | `2² + 1 = 5`, discriminant `−4` a unit, no root in `ℚ` ⇒ no section | Check true | none |
| 2.3(c) (Hilb) from SchemeAndStackFoundations §4.28(b) | unobstructedness at `s ∈ V(ker p)` | local Artinian `B` under `R` factors through `R_s`; an `R/I`-point has `κ(h) = κ(s)` | holds | none |
| 2.4(a) primitive classes vanish | `∧V`, `dim V = 2`; any `d ≥ 2` | `Δ₁,₁(e₁∧e₂) = e₁⊗e₂ − e₂⊗e₁ ≠ 0`; `Δ₁,d−1` sends basis vectors to disjoint `±1` sums, injective in every characteristic | holds | none |
| 2.4(c) separation ⇔ `K(L)[p] = 0` | supersingular `E`, `L = O(p·0)` | `K = E[p] ≠ 0` with no nonzero field point; the Lean definition quantifies over all `T` | holds | none |
| 2.4(c2) | `E`, `L = H = O(0)`, `p = 2` | `L + pH`: `K = E[3]`, `E[3][2] = 0`; `L + H`: `K[2] = E[2] ≠ 0` | Check true | none |
| 2.4(d2) | plane cubic, `p ≠ 3` | `K(O(3·0)) = E[3]`, `E[3][p] = 0`; `H¹(E, L) = 0` so `β`: line → line | holds | none |
| 3.5(b) (H1); Lean `…_of_isPrincipalIdealRing` | `p = 6`, `S = 𝔽₂[t]`; `O(3·0)`, `O(0)` | `6 = 0` in `S`; `K[6] = K[2] × K[3]`; `E[3][6] ≠ 0` fails, `O(0)` passes | holds | none |
| 3.5(d) | `ℤ_(5) → 𝔽_5` | `5 ∈ Jac ℤ_(5)`, reduction at `5`, not a henselian surjection (`T² + 1`) | consistent | none |
| 3.5(e) (Mod) against `ModelProof.lean` | classes and `Model` fields | `model_pair` takes RigidTheory, AVLower, DualTheory, Hilbert, UVBC; `of_separates` the first four; fields match 3.5(e) | matches | none |
| 3.7 polarised lifting | `g = 0`; `y² = x³ + x (+5)` over `ℤ_5`; non-Noetherian `R` | `Δ = −64`, `−16·679` (`679 = 7·97`) units; `j = 1728` vs `6912/679` | holds, existence only | none |
| 3.7 degree convention | AbelianSchemesAndArithmeticModuli §A2.5 | degree `d`, kernel rank `d²`; `d_g ∣ d`, so `d` unit ⇒ `d_g` unit | consistent | none |
| 3.8; Lean `exists_lift_of_separatesTorsionOnFibres` | `p = 1`; `E/𝔽_p`, `P = O(0)` | `p = 1` ⇒ `I = R ⊆ Jac` ⇒ `R = 0`; `L = O((1+pn)·0)`, `d = 1 + pn` prime to `p` | holds | none |
| 3.8 step (3) | `K[ℓ] = 0`, rank `N = ℓᵃm` | `K = K[m]`, Lie zero, étale, `ℓ ∤ N` ⇒ `d(s)` unit in `κ(s)` | holds | none |
| 3.9; Lean `exists_model_of_separatesTorsionOnFibres` | `k = 𝔽_p × 𝔽_p`; `ℤ_p[[x,y]]`; `E` over `ℤ_p` | `𝔽_p × 0` not free; local `k` ⇒ projectives free; `H¹(B, O) = ℤ_p²` | holds | none |
| Lean context, all 7 declarations | `#check` of the elaborated types | no section variables; `Module R` is `cohomologyBaseModule` via `abelianSchemeOver`; morphisms of `AbelianScheme` are `IsMonHom` homomorphisms | matches README | none |
| One-tactic probe | `rfl`, `simp`, `infer_instance`, `trivial`, `aesop` | all three theorems fail | no padding | none |
| AbelianSchemesAndArithmeticModuli §A1.10 | `Spec k → Spec k[ε]/(ε²)`; `m = u + v + c` | non-flat iso modulo `ε` not iso; unit `−c`, both associativity composites `u + v + w + 2c` | holds | none |
| AbelianSchemesAndArithmeticModuli §A2.11 | `k × k → k`, `λ₀ = λ ⊔ (−λ)` | `−λ = φ_M` needs `deg M = −1`, not ample; `λ₁ = λ` a polarisation | holds | none |
| AdicSpacesPartIV §F1.19 | `p = 0`, `p = 1`; integral clause | `0` regular only in the zero ring; `xy = 0` ⇒ `x′y′ = 0` contradicts `k` a domain | holds | none |
| PadicDifferentialEquationsAndRigidCohomology §RD.3.56 | `n = 1` | `f = p[(b₀+b₁) + (1+pb₁)U + pU²]`; `u₁ = dc − c²`, degree `2 ≤ 3`; Tau Ceti root criterion needs `I ≤ Jac`, given | holds | none |
| SchemeAndStackFoundations §5.14 | `ℙ¹`, `[1 : x]`; one-element `ι` | `(x + εs₁)/(1 + εs₀) = x + ε(s₁ − xs₀)`, kernel `(1, x)`; `ℙ⁰ = Spec ℤ` | holds | none |
| SchemeAndStackFoundations §§4.27, 4.28, 1.35 | point of `𝔸¹_(k[ε])`; `ℙ¹`; `μ_p` | lifts `x − aε`, torsor under `k`; `Hilb¹ ℙ¹ = ℙ¹`; `sᵖ − 1 = (s − 1)ᵖ` not smooth | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes (#8589 head) | yes | points, line classes, cohomology |
| 1.1 | AdicSpacesPartIV §F1.5 | yes | yes | weak completion over a CDVR |
| 1.1 | AdicSpacesPartIV §F1.19 | yes (added) | yes | (a)–(c) |
| 1.1 | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes | groups over a base, Cartesian arrows |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | `H¹(X, O_X)` |
| 1.2 | JacobianChallenge §C.2 | yes | yes | complex `K`, Grauert on reduced base |
| 1.2 | SchemeAndStackFoundations §1.15 | yes | yes | torsor classes |
| 1.2 | SchemeAndStackFoundations §1.35 | yes (added) | yes | torsors under smooth groups |
| 1.2 | SchemeAndStackFoundations §2.3 | yes | yes | `H¹` as torsor classes |
| 1.2 | SchemeAndStackFoundations §2.6 | yes | yes | vanishing on affines |
| 1.2 | SchemeAndStackFoundations §2.9 | yes | yes | big-site `𝔾_a` |
| 1.2 | SchemeAndStackFoundations §2.10 | yes | yes | *quasiCoherent_topology_comparison* |
| 1.2 | AbelianSchemesAndArithmeticModuli §A0.3 | yes | yes | (1) universal functions |
| 1.2 | AbelianSchemesAndArithmeticModuli §A1.3 | yes | yes | `ω` locally free |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.1 | yes | yes | (2) dual dimension |
| 1.2 | AbelianSchemesAndArithmeticModuli §A4.2 | yes | yes | `E(A)`, `Hom(ω, F) ≅ Ext¹` |
| 1.2 | AbelianSchemesAndArithmeticModuli §A4.4 | yes | yes | (1) any base |
| 1.2 | AbelianDualityAndLifting §1.1 | yes | yes | groups, points |
| 1.2 | AbelianDualityAndLifting §1.2 | yes | yes | (b) lower bound |
| 1.6 | AbelianSchemesAndArithmeticModuli §A1.3 | yes | yes | |
| 1.6 | AbelianSchemesAndArithmeticModuli §A2.1 | yes | yes | |
| 1.6 | AbelianSchemesAndArithmeticModuli §A4.2 | yes | yes | `Lie(A^∨) ≅ R¹π_*O` |
| 1.6 | AbelianSchemesAndArithmeticModuli §A4.4 | yes | yes | (1) |
| 1.6 | SchemeAndStackFoundations §1.35 | yes (added) | yes | |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes (#8015 head) | yes | projective morphisms |
| 2.3 | SchemeAndStackFoundations §0.14 | yes | yes | characterisations, *henselian_smooth_lifting* |
| 2.3 | SchemeAndStackFoundations §1.31 | yes | yes | any henselian pair, quasi-affine diagonal |
| 2.3 | SchemeAndStackFoundations §4.2 | yes | yes | small extensions |
| 2.3 | SchemeAndStackFoundations §4.14 | yes | yes | *hilbert_quot_schemes* |
| 2.3 | SchemeAndStackFoundations §4.27 | yes (added) | yes | (a) |
| 2.3 | SchemeAndStackFoundations §4.28 | yes (added) | yes | (a), (b) |
| 2.3 | AlgebraicModuliForArithmeticGeometry §8.4 | yes | yes | `Hom(I_C, O_C)` |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes | Cartesian arrows |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.10 | yes (added) | yes | (2)(b), remark (J); see C01 |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | `φ_(L⊗M) = φ_L + φ_M` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.6 | yes | yes | `K(L)` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A4.4 | yes | yes | exterior structure |
| 2.4 | SchemeAndStackFoundations §4.27 | yes (added) | yes | (a)–(c) |
| 2.4 | SchemeAndStackFoundations §4.28 | yes (added) | yes | |
| 2.4 | SchemeAndStackFoundations §5.14 | yes (added) | yes | (a), (b) |
| 2.4 | AbelianDualityAndLifting §1.1 | yes | yes | (b), (d), (f) faithfulness |
| 2.4 | AbelianDualityAndLifting §1.2 | yes | yes | dimension |
| 2.4 | AbelianDualityAndLifting §2.4 | yes | yes | (existence), (pair), (swap), (polar) |
| 3.5 | JacobianChallenge §C.2 | yes | yes | proper, Noetherian base, flat `F` |
| 3.5 | SchemeAndStackFoundations §0.14 | yes | yes | permanence |
| 3.5 | SchemeAndStackFoundations §2.6 | yes | yes | *ample_serre_vanishing* |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | *amplePowersAndFixedTwists* |
| 3.5 | AdicSpacesPartIV §F1.19 | yes (added) | yes | (b), (c) |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology §RD.3.56 | yes (added) | yes | |
| 3.5 | AbelianDualityAndLifting §1.1 | yes | yes | dual pairs |
| 3.5 | AbelianDualityAndLifting §2.4 | yes | yes | |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes | yes | |
| 3.7 | SchemeAndStackFoundations §0.14 | yes | yes | lifting idempotents |
| 3.7 | SchemeAndStackFoundations §1.31 | yes | yes | *Stacks.henselian_essSurj* |
| 3.7 | AbelianSchemesAndArithmeticModuli §A0.1 | yes | yes | |
| 3.7 | AbelianSchemesAndArithmeticModuli §A1.1 | yes | yes | relative dimension |
| 3.7 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | degree `d`, kernel rank `d²` |
| 3.7 | AbelianSchemesAndArithmeticModuli §A2.6 | yes | yes | `M³` very ample |
| 3.7 | AbelianSchemesAndArithmeticModuli §A2.11 | yes (added) | yes | see C01 |
| 3.7 | AbelianSchemesAndArithmeticModuli §A3.6 | yes | yes | pairing |
| 3.7 | PELModuli §M1.5 | yes | yes | liftability |
| 3.7 | PELModuli §M1.7 | yes | yes | locally Noetherian schemes |
| 3.7 | PELModuli §M2.4 | yes | yes | finite Isom |
| 3.7 | PELModuli §M2.8 | yes | yes | smoothness |
| 3.7 | PELModuli §M5.2 | yes | yes | `n = 1` over `ℤ[1/d_g]` |
| 3.8 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | |
| 3.8 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | |
| 3.8 | AbelianSchemesAndArithmeticModuli §A3.6 | yes | yes | (3) rank `χ²` |
| 3.8 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | |
| 3.9 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | Poincaré bundle |
| 3.9 | AbelianSchemesAndArithmeticModuli §A4.4 | yes | yes | (1) any base |
| 3.9 | SchemeAndStackFoundations §2.6 | yes | yes | *qcoh_higherDirectImages* |
| §A1.10 (added) | EllipticSurfacesAndUniruledness §0.4 | yes | yes | coherent Künneth; no cycle |
| §A1.10 (added) | JacobianChallenge §C.2 | yes | yes | semicontinuity |
| §A2.11 (added) | SchemeAndStackFoundations §0.9 | yes | yes | limits |
| §RD.3.56 (added) | AdicSpacesPartIV §F1.19 | yes (added) | yes | (a) |

Downstream use: 3.9, 8 clauses: `(R, pR)` henselian → Mathlib `HenselianRing`; `k` Noetherian → `IsNoetherianRing`; projectives free → `Module.Projective`, `Module.Free`; `A`, `D` → `TauCeti.AlgebraicGeometry.AbelianScheme`, `AbelianScheme.prod`; relatively ample → `LineBundleClass.IsRelativelyAmple`; separating class → `SeparatesTorsionOnFibres` (3.5(a)); `B` projective with `H¹` free → `IsProjective`, `Scheme.Modules.Cohomology` with `cohomologyBaseModule` through `abelianSchemeOver`; `i`, `r` → `AbelianScheme` morphisms and `baseChange`.
Downstream use: 3.5(e) (Mod)(pair), 9 clauses: `p` prime → Mathlib; weakly complete → 1.1(a), AdicSpacesPartIV §F1.19; `p` regular → `IsRegular`; dagger-finite → 1.1(a); reduction → 1.1(b); `k` PID → Mathlib; dual pair → AbelianDualityAndLifting §1.1(b); universal vector extensions → 1.2(c); `i`, `r` over two bases → 1.1(c).
Downstream use: 1.2(e)/1.6, 5 clauses: ring `K` → Mathlib; abelian scheme → AbelianSchemesAndArithmeticModuli §A0.1, AbelianDualityAndLifting §1.1; `H¹(A, O_A)` free → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1, Tau Ceti cohomology; cocycle-form universality → 1.2(a)–(c); `E(A)` → AbelianSchemesAndArithmeticModuli §A4.2.

- Source locators checked: OAI26lib at commit 25d68c0, 9 files read (WeakCompletion/Defs, MonskyWashnitzer/WeakCompletion, WeakCompletion/Noetherian, InfinitesimalLifting/UVE, UVFamily, Hilbert, Criterion, Separates, ModelProof). Stacks project, 9 tags read: 02HX, 055F, 055I and 0D2S in the cached chapter; 05F4, 02VL, 0CZU, 09MT and 01ZM on their tag pages. Every number and statement agrees.
- Library declarations opened at the pins: 26 Tau Ceti names (for example `TauCeti.henselianRing_iff_forall_comp_surjective`, `RingTheory/Henselian/Section.lean`; `TauCeti.GroupScheme.mumfordPicardMap`, `PicardFunctor/Mumford.lean`; `Scheme.Modules.cohomologyBaseModule`, `Cohomology/Module/Base.lean`; `AbelianScheme` category, `AbelianScheme/Basic.lean`) and 6 Mathlib names. All exist; no polarisation or dual abelian scheme exists at the pin, so the docstring's reason for 3.7 holds.
- Cross-roadmap citations resolved: 76 rows above, across 11 roadmaps (main, or #8015, #8589 and #9810 at their heads). All found, all state what is used.
- Automatic checks: every check of the worker's gate passed. The dependency check gave `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`. The section check gave `sections: 0 finding(s) against c6225219a4ac`. The elaboration of `Suggested.lean` and of AbelianSchemesAndArithmeticModuli's `Suggested.lean` gave only `sorry` warnings.
- Filed text: 5 sections compared (§§1–5 of board issue 45397, with Additions 1–7 and the end goal); departures: none. Additions 1–7 are now supplier sections §A1.10, §§4.27, 4.28, 5.14, F1.19, RD.3.56 and 1.35; Addition 3(a) is cited from AlgebraicModuliForArithmeticGeometry §8.4.
- Beyond the filed text: 1.6, 3.7, 3.8, 3.9, the supplier section §A2.11, and the three Lean theorems. All were reviewed above.
- Overlap check: read CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindows, AbelianDualityAndLifting, CrystalsAndSyntomicWindowsPartV, CrystalsAndSyntomicWindowsPartII, TateShafarevichFiniteness and SchemeAndStackFoundations; nothing shared. The CrystalsAndSyntomicWindows parts cite this roadmap. AbelianDualityAndLifting supplies its §§1.1, 1.2 and 2.4. SchemeAndStackFoundations receives four additions. TateShafarevichFiniteness treats number fields. No other roadmap or open head states 3.7 or 3.8.
- `core = true` with `math.AG` is right.

Source independence: 14 passages compared with 2 sources (OAI26lib: 9 files, read as Lean code; Stacks: 9 tags), none shared; largest share OAI26lib, 34 of 48 file and tag locators. Contents compared with OAI26lib's folder layout: independent. The layer order is the one the Needs lines force (3.5 needs 1.1, 1.2, 2.3, 2.4; 2.4 needs 2.3), and Layer 3 holds 3.7–3.9, which the library lacks.
Research link: the headlines are the abelian-scheme lifting and model inputs of the formal function-field Birch–Swinnerton-Dyer route (OAI26lib, OpenAI 2026; ModelProof.lean read), reached through DivisorClassesOnSurfacesOverFiniteFields §10.7; their general forms combine the Siegel moduli of Lan (2013) and the henselian lifting of Bouthier–Česnavičius (2022) as the supplier READMEs cite them. Rests on the README and supplier READMEs.
Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the general headlines. Field: algebraic geometry, mathematics. (H1), (H2) and the central notions are carried by OAI26lib (unrefereed formal library, github.com/openai/math, files read), which decision 1 covers. Sections 1.6, 3.7, 3.8 and 3.9, the Summary's headline forms, are by the README's own References not in that library; the README cites no refereed source for them and a web search found none; they are derived from supplier sections citing Lan (2013) and Bouthier–Česnavičius (2022). No cited author matches the pull request's author.

## Not verifiable

- none. The OAI26lib files and Stacks tags left unopened were outside the seeded sample; all of them are legally readable.

## Source issues

- none

## For the human reviewers

- Scope: the Summary's headlines 1.6, 3.7, 3.8 and 3.9 are general forms that the OpenAI library does not contain. The README cites no refereed source that states them; they are derived from refereed results that the suppliers cite. Whether that meets the project's scope is for you to decide.
