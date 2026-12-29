# Review of AbelianDualityAndLiftingPartII (pull request #9941 at e1bce95)
**Verdict:** accepted

**Summary.** Possibly out of scope: the general headlines 1.6, 3.7, 3.8 and 3.9 are in neither covered formal library, and no refereed source states them. On the mathematics the folder is accepted with no finding: every statement, the eight supplier sections it adds and the Lean signatures were recomputed and checked against the formal library, the Stacks project, the suppliers and the pins. The head is the one the previous review read, so its remarks on the README stand; the description has since been corrected on the appended declaration. There are four small corrections and two format notes, none blocking. Whether the general headlines are in scope is left to the maintainers.

## C01 — Five supplier-section ids added here are also added, with other content, by open pull requests, and the description gives the order for only two of them.

The second pull request to merge renumbers its addition and its citations. The description says so for SchemeAndStackFoundations §§4.27 and 5.14 (also added by #7915 and #9840, and by #6898 and #8113). It does not mention AbelianSchemesAndArithmeticModuli §§A1.10 and A2.11, which #9810 adds as the isomorphism locus and the duality locus (with §A2.12 after them), or AdicSpacesPartIV §F1.19, which #9802 adds as Čech cochains over dagger-finite rings.

#9810 carries this roadmap's supplier AbelianDualityAndLifting and merges first, so those two ids change here: the next free ids at its head are §A1.11 and §A2.13, and the citations in 2.4, 3.7, the Dependencies of Layers 2 and 3, Scope and ownership and the supplier contracts follow. One sentence in the description for these three ids, like the one for §§4.27 and 5.14, would be enough until then.

## C02 — The description says SchemeAndStackFoundations gains two Dependencies sentences and a Downstream consumers entry; the head adds neither.

The sentence is "the Dependencies of Layers 4 and 5 also gain a sentence each for what the new §§4.28 and 5.14 use from earlier layers, and its Downstream consumers an entry for this roadmap", followed by the remark that these sentences move the fingerprints of 46 units. At this head the change to that README is 117 inserted lines in three blocks, the new §§1.35, 4.27–4.28 and 5.14; no existing line changes, the README does not name this roadmap anywhere, and no fingerprint of a unit on main moves. The later list of "citations that follow" names the same absent lines.

Either remove those sentences from the description, or add the lines to SchemeAndStackFoundations if they were meant.

## C03 — The Downstream consumers entry for FunctionFieldLeadingTermsPartIII leaves out 3.9.

The entry reads "FunctionFieldLeadingTermsPartIII uses 1.2(e) and 3.5(e)". That roadmap, at its open head, also cites 3.9: its supplier list has "§§1.2, 3.5 and 3.9", and it derives (Mod) for the Tau Ceti objects from 3.9. Add 3.9 to the entry. (Unchanged from the previous review.)

## C04 — 3.9 says (Mod) follows "with no named class", while its dual-pair case rests on 2.4(c1), which is stated "Given the class of the dual".

A reader cannot tell whether the (pair) field of (Mod) is unconditional. In 3.9: "for a dual pair `(A, D, P)` they hold by 2.4(c1). So (Mod) follows, for the Tau Ceti objects, with no named class"; in 2.4: "(c1) Given the class of the dual: if `A`, `D` are in duality by `P`, then `K(P)[p] = 0`". The conclusion is true, because (pair), (swap) and the faithfulness used in (c1) are statements AbelianDualityAndLifting §§1.1(f) and 2.4 prove for these objects. Say that in 3.9 ("for the Tau Ceti objects the statements of AbelianDualityAndLifting §2.4 that (c1) uses are theorems there"), or cite the field case's argument, that the Mumford map of a Poincaré class is an isomorphism on each fibre.

## N01 — "Test ring at `p`" shares its name with Tau Ceti's `TauCeti.IsTestRing`, a different notion.

`TauCeti.IsTestRing` (file `TauCeti/RingTheory/TestRing.lean`) is a reduced absolutely integrally closed ring with an idempotent divisibility condition. A clause in 1.1(a) saying that the two differ would keep a reader from citing the wrong one. (Unchanged from the previous review.)

## N02 — The Needs line of 2.4 omits DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1.

2.4(c) and (d) are stated with `Pic`, `H¹` and `Lie A`, which the Conventions take from that section; 1.1 and 1.2 list it, 2.4 reaches it only through AbelianDualityAndLifting §1.1.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a), (i) weak completeness, test rings | `p = 0`, `p = 1`; `ℤ` at `p = 2`; `ℤ_(p)` | `p = 0`: sum is `x₀`, `W = A`; `p = 1`: `⋂ 1ⁿA = A` forces `A = 0`; `Σ_(n odd) 2ⁿ = 2/(1 − 4) = −2/3`; `Σ p^(k²)` aperiodic | Checks true | none |
| 1.1(iii)–(v) at every `p ∈ ℕ` | formal library, Noetherian file | `noetherian (p : ℕ)`, no primality; header: completion flat over `W`, "does not require p regular"; `flat_unit` present | Status accurate | none |
| 1.1(iv) first case | `a = b₀ + p a₁`, iterate | `a` is the sum of `(bₙ)`, `bₙ ∈ s`; image of `Σ pⁿ X_(bₙ)` | holds | none |
| 1.1(d) | `ℤ[√−5]` | `(2, 1 + √−5)` invertible, not principal | Check true | none |
| Cocycle sign | `c_t(x, ψφ)` expanded | `t(ψφx) − ψφt(x)` on both sides; `Spec ℤ`: `c_t = 1 − 0 = 1`, opposite sign gives `(x, −1)` | holds | none |
| 1.2(c) linearity clause | `ψ(t) = tᵖ − at` | `ψ(rv) − rψ(v) = (rᵖ − r)vᵖ ≠ 0` for `r ∉ 𝔽_p` | Check true | none |
| 1.2(d) (BC) cokernel formula | `K = [R →t R]`, `R = k[t]`, `i = 0` | `W = R/(t)`; `H⁰(K ⊗ κ(0)) = k = Tor₁(W, κ(0))`; `H⁰(K) = 0`; derivation rechecked for general `M` | holds | none |
| 1.2 Comparison | splitting ↔ `(λ, iso)` | unique splitting ⇔ unique `λ` with `[λ_*E] = [c]`; `Θ` injective, ranks `n = n` | holds | none |
| 1.6 | `K = 0`; `K = k × k`, `E ⊔ E²` | empty base: vacuous; `H¹ = k × k²`, ranks `1, 2`, not free | holds | none |
| 2.3(a) | `ℤ_(5) → 𝔽_5`, `T² + 1` | `2² + 1 = 5`; no root in `ℚ`; `5 ∈ Jac` | Check true | none |
| 2.3(c) against §4.28 | unobstructed ⇒ lifting condition | Artinian local `B` over `O_(R,s)`, residue field `κ(s)`; kernels filtered by lines | holds | none |
| 2.4(a) step (2) | `∧V`, `dim V = 2`; `m^*θ = pr₁^*θ + pr₂^*θ` | `Δ₁,₁(e₁∧e₂) = e₁⊗e₂ − e₂⊗e₁ ≠ 0`; basis vectors map to disjoint sums, injective in every characteristic | holds | none |
| 2.4(c) ⇔ `K(L)[p] = 0` | universal point, `y = 0`; `p = 0` | `t_z^*L − L` from `T` ⇔ `z ∈ K(L)(T)`; `p = 0` gives `K(L) = 0` | holds, Lean matches | none |
| 2.4(c2) | `E`, `L = H = O(0)`, `p = 2` | `K(O(3·0))[2] = E[3][2] = 0`; `K(O(2·0))[2] = E[2] ≠ 0` | Check true | none |
| 2.4(d1), (d2) | plane cubic, `p ≠ 3`; `X` over `k[ε]` | `a = ` image of `ε`, `a² = 0`; `K = E[3]`, `E[3][p] = 0`; `β` line to line | holds | none |
| 3.5(b) (H1) | `p = 6`, `S = 𝔽₂[t]` | `6 = 0`; `E[3][6] = E[3] ≠ 0` fails, `O(0)` passes; library: `of_separates` needs four classes, `0 < p` | matches library | none |
| 3.5(d) | `ℤ_(5)`; library `hensel`, `smooth_lift` | not henselian, not weakly complete; kernel in radical of `pR` | consistent | none |
| 3.5(e) (Mod) | library `Model`, `ModelExists` | eleven fields as listed; `model_pair` under five classes; `field` through `exists_dual` | matches | none |
| 3.7 | `g = 0`; `y² = x³ + x (+5)` over `ℤ_5`; non-Noetherian `R` | `Δ = −64`, `−16·679`, `679 = 7·97`; `j = 1728` vs `6912/679`; `R_α = ℤ[1/2]`, `S_α = 𝔽_5` | holds, existence only | none |
| 3.7 degree and type | §A2.5, PELModuli §M5.2 | kernel rank `d²`, `d = d₁⋯d_g`, primes of `d` = primes of `d_g`; stack over `ℤ[1/d_g]` | consistent | none |
| 3.8 | `p = 1`; `E/𝔽_p`, `P = O(0)`; step (3) | `S = 0 ⇒ R = 0`; `d = 1 + pn`; `K[ℓ] = 0 ⇒ K = K[m]` étale, `ℓ ∤ N = d²` | holds | none |
| 3.9 | `𝔽_p × 𝔽_p`; `ℤ_p[[x, y]]`; `R = 0` | `𝔽_p × 0` not free; lifted basis onto, `Q = pQ ⇒ Q = 0`; zero ring: `H¹ = 0` free | holds | none |
| Lean, 7 declarations | elaborated types; one-tactic probe | binders as in README; `Module R` is `cohomologyBaseModule` through `abelianSchemeOver`; `rfl`, `trivial`, `simp`, `infer_instance`, anonymous constructor all fail | matches, no padding | none |
| §A1.10 (added) | `Spec k ⊂ Spec k[ε]`; `m = u + v + c`; axes | non-flat counterexample to (I); unit `−c`, both composites `u + v + w + 2c`; `H¹(X_k²) = pr₁^* ⊕ pr₂^*`, axes injective | holds | none |
| §A2.11 (added) | `k × k → k`, `λ ⊔ (−λ)` | `−λ = φ_M` needs `deg M = −1` | holds | none |
| §F1.19 (added) | `p = 0`, `1`; (c) | `xy = 0 ⇒ x′y′ = 0`, against `k` a domain; `p` regular on the completion recomputed | holds | none |
| §RD.3.56 (added) | `n = 1` | `f = p[(b₀+b₁) + (1+pb₁)U + pU²]`; `u₁ = dc − c²`; degree `(n+1)m + 1 ≤ (n+1)(m+1)` | holds | none |
| §§1.35, 4.27, 4.28, 5.14 (added) | `μ_p`; point of `𝔸¹`; `ℙ¹`, `[1 : x]` | `sᵖ − 1 = (s − 1)ᵖ`; lifts `x − aε`; `(x + εs₁)/(1 + εs₀) = x + ε(s₁ − xs₀)` | holds | none |
| C04 | README 2.4(c1) against 3.9 | "Given the class of the dual" against "with no named class" | unclear, true | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes (#8589 head) | yes | points, good groups, Lie algebra, line classes |
| 1.1 | AdicSpacesPartIV §F1.5 | yes (main) | yes | weak completion over a complete discrete valuation ring, presentation |
| 1.1 | AdicSpacesPartIV §F1.19 | yes (added here) | yes | definitions and (a)–(c) |
| 1.1 | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes | commutative groups over a base, Cartesian arrows |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes (#8589 head) | yes | cohomology and points |
| 1.2 | JacobianChallenge §C.2 | yes (main) | yes | bounded complex of finite projectives; proper, locally Noetherian base |
| 1.2 | SchemeAndStackFoundations §1.15 | yes (main) | yes | torsors, torsor classes |
| 1.2 | SchemeAndStackFoundations §1.35 | yes (added here) | yes | smoothness of torsors |
| 1.2 | SchemeAndStackFoundations §2.3 | yes (main) | yes | H¹ as torsor classes |
| 1.2 | SchemeAndStackFoundations §2.6 | yes (main) | yes | vanishing on affines |
| 1.2 | SchemeAndStackFoundations §2.9 | yes (main) | yes | big-site sheaf of a quasi-coherent module |
| 1.2 | SchemeAndStackFoundations §2.10 | yes (main) | yes | *quasiCoherent_topology_comparison* |
| 1.2 | AbelianSchemesAndArithmeticModuli §A0.3 | yes (main) | yes | (1) universal functions |
| 1.2 | AbelianSchemesAndArithmeticModuli §A1.3 | yes (main) | yes | ω locally free of rank g |
| 1.2 | AbelianSchemesAndArithmeticModuli §A2.1 | yes (main) | yes | (2) dual of the same dimension |
| 1.2 | AbelianSchemesAndArithmeticModuli §A4.2 | yes (main) | yes | E(A), Hom(ω, F) ≅ Ext¹, Lie(A^∨) ≅ R¹π_*O |
| 1.2 | AbelianSchemesAndArithmeticModuli §A4.4 | yes (main) | yes | (1) any base, base change |
| 1.2 | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes |  |
| 1.2 | AbelianDualityAndLifting §1.2 | yes (#9810 head) | yes | (b) lower bound |
| 1.6 | AbelianSchemesAndArithmeticModuli §A1.3 | yes (main) | yes |  |
| 1.6 | AbelianSchemesAndArithmeticModuli §A2.1 | yes (main) | yes |  |
| 1.6 | AbelianSchemesAndArithmeticModuli §A4.2 | yes (main) | yes |  |
| 1.6 | AbelianSchemesAndArithmeticModuli §A4.4 | yes (main) | yes | (1) rank of R¹π_*O |
| 1.6 | SchemeAndStackFoundations §1.35 | yes (added here) | yes |  |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes (#8015 head) | yes | projective morphism, defined inside §10.1 |
| 2.3 | SchemeAndStackFoundations §0.14 | yes (main) | yes | étale-lifting characterisation, *henselian_smooth_lifting* |
| 2.3 | SchemeAndStackFoundations §1.31 | yes (main) | yes | arbitrary pair, quasi-affine diagonal |
| 2.3 | SchemeAndStackFoundations §4.2 | yes (main) | yes | small extensions, Artinian |
| 2.3 | SchemeAndStackFoundations §4.14 | yes (main) | yes | Noetherian base, very ample sheaf |
| 2.3 | SchemeAndStackFoundations §4.27 | yes (added here) | yes | (a) |
| 2.3 | SchemeAndStackFoundations §4.28 | yes (added here) | yes | (a), (b) |
| 2.3 | AlgebraicModuliForArithmeticGeometry §8.4 | yes (main) | yes | tangent space Hom(I_C, O_C) |
| 2.3 | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes |  |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.10 | yes (added here) | yes | (J), (2)(b); id also added by #9810, see C01 |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | yes (main) | yes | φ_(L⊗M) = φ_L + φ_M |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.6 | yes (main) | yes | K(L) = ker φ_L |
| 2.4 | AbelianSchemesAndArithmeticModuli §A4.4 | yes (main) | yes | exterior structure, products, pullbacks |
| 2.4 | SchemeAndStackFoundations §4.27 | yes (added here) | yes | (a)–(c) |
| 2.4 | SchemeAndStackFoundations §4.28 | yes (added here) | yes |  |
| 2.4 | SchemeAndStackFoundations §5.14 | yes (added here) | yes | (a), (b); a² = 0 form covers X over k[ε] |
| 2.4 | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes | (f) |
| 2.4 | AbelianDualityAndLifting §1.2 | yes (#9810 head) | yes |  |
| 2.4 | AbelianDualityAndLifting §2.4 | yes (#9810 head) | yes | (existence), (pair), (swap), (polar) |
| 3.5 | JacobianChallenge §C.2 | yes (main) | yes |  |
| 3.5 | SchemeAndStackFoundations §0.14 | yes (main) | yes | radicals, smaller ideals |
| 3.5 | SchemeAndStackFoundations §2.6 | yes (main) | yes | *ample_serre_vanishing* |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes (main) | yes | proper over Noetherian, fixed twist |
| 3.5 | AdicSpacesPartIV §F1.19 | yes (added here) | yes | (b), (c) |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology §RD.3.56 | yes (added here) | yes | every p ∈ ℕ |
| 3.5 | AbelianDualityAndLifting §1.1 | yes (#9810 head) | yes | dual pairs |
| 3.5 | AbelianDualityAndLifting §2.4 | yes (#9810 head) | yes |  |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes (#8015 head) | yes |  |
| 3.7 | SchemeAndStackFoundations §0.14 | yes (main) | yes | idempotents |
| 3.7 | SchemeAndStackFoundations §1.31 | yes (main) | yes | *Stacks.henselian_essSurj* |
| 3.7 | AbelianSchemesAndArithmeticModuli §A0.1 | yes (main) | yes |  |
| 3.7 | AbelianSchemesAndArithmeticModuli §A1.1 | yes (main) | yes |  |
| 3.7 | AbelianSchemesAndArithmeticModuli §A2.5 | yes (main) | yes | degree d, kernel rank d² |
| 3.7 | AbelianSchemesAndArithmeticModuli §A2.6 | yes (main) | yes | M³ relatively very ample, π_*(M³) locally free |
| 3.7 | AbelianSchemesAndArithmeticModuli §A2.11 | yes (added here) | yes | id also added by #9810, see C01 |
| 3.7 | AbelianSchemesAndArithmeticModuli §A3.6 | yes (main) | yes |  |
| 3.7 | PELModuli §M1.5 | yes (main) | yes |  |
| 3.7 | PELModuli §M1.7 | yes (main) | yes | locally Noetherian test schemes |
| 3.7 | PELModuli §M2.4 | yes (main) | yes | finite unramified Isom |
| 3.7 | PELModuli §M2.8 | yes (main) | yes | smooth, finite diagonal, finite type |
| 3.7 | PELModuli §M5.2 | yes (main) | yes | n = 1 over ℤ[1/d_g], g ≥ 1 and genus 0 |
| 3.8 | AbelianSchemesAndArithmeticModuli §A2.3 | yes (main) | yes |  |
| 3.8 | AbelianSchemesAndArithmeticModuli §A2.5 | yes (main) | yes | Polarization.ofAmple |
| 3.8 | AbelianSchemesAndArithmeticModuli §A3.6 | yes (main) | yes | rank χ(L_s)² |
| 3.8 | AlgebraicModuliForArithmeticGeometry §1.4 | yes (main) | yes |  |
| 3.9 | AbelianSchemesAndArithmeticModuli §A2.2 | yes (main) | yes | dual and Poincaré bundle |
| 3.9 | AbelianSchemesAndArithmeticModuli §A4.4 | yes (main) | yes |  |
| 3.9 | SchemeAndStackFoundations §2.6 | yes (main) | yes | *qcoh_higherDirectImages* |
| §A1.10 (added) | SchemeAndStackFoundations §3.8 | yes (main) | yes | Ω¹ pulled back from the unit section |
| §A1.10 (added) | SchemeAndStackFoundations §4.1 | yes (main) | yes |  |
| §A1.10 (added) | SchemeAndStackFoundations §4.27 | yes (added here) | yes | (c) with N = 0 on the source |
| §A1.10 (added) | SchemeAndStackFoundations §4.28 | yes (added here) | yes | (b) |
| §A1.10 (added) | JacobianChallenge §C.2 | yes (main) | yes | semicontinuity |
| §A1.10 (added) | EllipticSurfacesAndUniruledness §0.4 | yes (main) | yes | coherent Künneth; that roadmap does not cite this supplier |
| §A2.11 (added) | SchemeAndStackFoundations §0.9 | yes (main) | yes | *finite_presentation_limits* |
| §RD.3.56 (added) | AdicSpacesPartIV §F1.19 | yes (added here) | yes | (a) |
| §RD.3.56 (added) | SchemeAndStackFoundations §0.14 | yes (main) | yes | root characterisation |

Downstream use: 3.9 (models), 8 clauses: `(R, pR)` henselian → Mathlib `HenselianRing`; `k` Noetherian → Mathlib; projectives free → Mathlib `Module.Projective`, `Module.Free`; `A`, `D`, `A × D` → Tau Ceti `AbelianScheme`, `AbelianScheme.prod`; relatively ample → `LineBundleClass.IsRelativelyAmple`; separating class → 2.4(c), 3.5(a), declared in the Lean file; `B` projective with `H¹` free → `IsProjective`, `Scheme.Modules.Cohomology`; `i`, `r` → morphisms of `AbelianScheme`, `baseChange`. Stated in Lean, elaborates.
Downstream use: 3.5(e) (Mod), 9 clauses: `p` prime → Mathlib; weakly complete, dagger-finite → 1.1(a), AdicSpacesPartIV §F1.19; `p` regular → Mathlib; reduction → 1.1(b); `k` a principal ideal domain or field → Mathlib; dual pair → AbelianDualityAndLifting §1.1(b); universal vector extension → 1.2(c); `i`, `r` over two bases → 1.1(c); existence → 3.5(c), (d), 1.2(e). Not statable at the pins, as the docstring says.
Downstream use: 1.2(e)/1.6 (universal vector extensions), 5 clauses: ring `K` → Mathlib; abelian scheme → AbelianSchemesAndArithmeticModuli §A0.1; `H¹(A, O_A)` free → Tau Ceti cohomology; cocycle-form universality → 1.2(a)–(c); `E(A)` → AbelianSchemesAndArithmeticModuli §A4.2. Not statable at the pins (no vector extension of an abelian scheme there).

- Earlier review (same head): it had no finding. Its C01 is partly met (the description now gives the order for §§4.27, 5.14; C01 above), its C02 is repaired in the description, its C03 and N01 stand (C03, N01 above).
- Source locators checked: OAI26lib at commit 25d68c0, 15 files read (ModelProof, WeakCompletion Defs, Noetherian and Lift, the Monsky–Washnitzer WeakCompletion, UVE, UVFamily, Cocy, Hilbert, Criterion, Separates, Direction, ModelSpec, Model, Scalar); Stacks, 13 tags read (05F4, 02HX, 02VL, 0CZU, 01ZM, 01Z6, 07RP, 07RR, 09MT, 0B8W, 055F, 055I, 0D2S). Every number and statement agrees.
- Library declarations opened at the pins: 27 Tau Ceti (for example `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add` in `RingTheory/Henselian/RootCriterion.lean`, `TauCeti.Henselization.existsUnique_lift` in `RingTheory/Henselization/Lift.lean`, `cohomologyBaseModule` in `AlgebraicGeometry/Cohomology/Module/Base.lean`) and 5 Mathlib. All exist; the pin has no polarisation or dual of an abelian scheme.
- Cross-roadmap citations resolved: the 81 rows above, 12 roadmaps, on main or at the heads of #8015, #8589 and #9810. All found; all state what is used.
- Automatic checks: all passed. `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`; `sections: 0 finding(s)`; `Suggested.lean` and AbelianSchemesAndArithmeticModuli's `Suggested.lean` elaborate with `sorry` as the only warning.
- Filed text: 5 sections compared (§§1–5 of board issue 45397, with Additions 1–7 and the end goal); departures: none. Additions 1–7 are the supplier sections §A1.10, §§4.27, 4.28, 5.14, F1.19, RD.3.56 and 1.35; the tangent-space clause of Addition 3 is cited from AlgebraicModuliForArithmeticGeometry §8.4. Beyond the filed text: 1.6, 3.7, 3.8, 3.9, §A2.11 and the three Lean theorems, all reviewed above.
- Overlap check: read CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindows, AbelianDualityAndLifting, CrystalsAndSyntomicWindowsPartV, CrystalsAndSyntomicWindowsPartII, TateShafarevichFiniteness, SchemeAndStackFoundations; nothing shared. The CrystalsAndSyntomicWindows parts cite 1.1, 1.2 and 3.5 and own weak universality; AbelianDualityAndLifting supplies §§1.1, 1.2, 2.4 and disclaims this subject; TateShafarevichFiniteness is about number fields.
- `metadata.toml`: `math.AG`, `core = true`, right for what the roadmap builds.

Source independence: 28 passages compared with 2 sources (OAI26lib, 15 files read as Lean code; Stacks, 13 tags), none shared; largest share OAI26lib, 38 of 51 file and tag locators; contents compared with OAI26lib's folder layout: independent (Layer 1 joins its WeakCompletion and vector-extension files, Layer 3 adds 3.7–3.9; the order is forced by the Needs of 3.5 and 2.4).
Research link: the headlines are the lifting and model inputs of the formal function-field Birch–Swinnerton-Dyer route (OAI26lib, OpenAI 2026, files read), reached through DivisorClassesOnSurfacesOverFiniteFields §10.7; 3.7 combines the Siegel moduli of Lan (2013) with the henselian lifting of Bouthier–Česnavičius (2022), as the supplier READMEs cite them. Rests on the README and supplier READMEs.
Scope: POSSIBLY OUT OF SCOPE — published mathematics, for the general headlines. Field: algebraic geometry. (H1), (H2) and the central notions are carried by OAI26lib (unrefereed formal library, files read), which maintainers' decision 1 covers. 1.6, 3.7, 3.8, 3.9 are by the README's References not in it; no refereed source cited or found by web search states them. They derive from Bouthier–Česnavičius (Ann. Sci. ÉNS 55, 2022, venue verified) and Lan (2013, as suppliers cite). No cited author matches the pull request's author.

## Not verifiable

- none in the sample. Lan (2013) and Bouthier–Česnavičius (2022) are cited by the suppliers PELModuli and SchemeAndStackFoundations, not by this README, and were not opened.

## Source issues

- none

## For the human reviewers

- Scope: the headlines 1.6, 3.7, 3.8 and 3.9 are general forms the OpenAI library does not contain (README, References, last line of the OAI26lib entry); the README cites no refereed source that states them, deriving them from supplier sections.
