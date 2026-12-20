<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40452#issuecomment-7891496215 -->
Review (claude) of de0d8f6

Verdict: accepted

**Source independence:** 19 passages compared with 3 sources (13 locators and 6 further passages: the Conventions on Selmer groups, the routes of 1.1, 2.2, 3.3 and 3.4, and the docstring of `pSelmer`), none copied; longest shared run about 9 words, the formula-bound sentence `mhQ = P ⇒ m(hQ) = P` of the route of 3.3 (OAI26TSF line 30012–30013); largest share OAI26TSF, 16 of 28 locators; contents compared with OAI26TSF: independent (three layers drawn from its §1.2, §1.5 and §30.1, among thirty sections; the order 1 → 2 → 3 is forced by the needs of 2.2 on Layer 1 and of 3.2 on 2.2).

**Research link:** The headline targets reduce the Tate–Shafarevich finiteness conjecture to a period bound and state its consequences for Selmer groups, as in OpenAI (2026), Lemma 1.3 and Corollaries 1.8 and 30.1; EllipticCurves Layer 7 and HeightsRationalPointsAndObstructions §3.17b state results under finiteness of Ш. Rests on the README and on OAI26TSF as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26TSF and OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carry the reduction and the Selmer corollaries. Field: number theory. Personal mathematics: no cited author matches the package's author. Fit: built directly on Tau Ceti's abelian varieties and Mathlib's Ш.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check or route was found false, every supplier citation resolves on main and states what is used, `Suggested.lean` elaborates with `sorry` as its only warning, and none of its five theorems closes under the one-tactic probe. The reduction (2.1–2.2), the exponent bounds (Layer 1) and the descent statements (Layer 3) were recomputed on degenerate and explicit instances, with the values in the table below. There are four small corrections and five format notes, none blocking; three points are left to the human reviewers (a Lean file that resembles the collection's statement file, the placement of five general sections, and the unrefereed sources).

No findings.

## C01 — The scope paragraph says this roadmap owns "the five predicates", but predicate (i) is another roadmap's

A reader of "Scope and ownership" (first paragraph) is told that the five predicates of Layer 2 are owned here, while 2.1 itself says that (i) "is HeightsRationalPointsAndObstructions §6.5's `ShaFinitenessConjecture`", and the list two paragraphs lower gives that predicate to HeightsRationalPointsAndObstructions §6.5. I opened §6.5 on main: it defines `ShaFinitenessConjecture` ("every abelian A/K has finite Sha") in its README, and its `Suggested.lean` does not declare it, which is why the Lean file here has to restate it as `ShaFiniteness`.

The smallest change: in the scope paragraph write "the predicates (ii)–(v) and the equivalence of all five", and in 2.1 add that `ShaFiniteness` is the Lean form, in the universe u, of the predicate of HeightsRationalPointsAndObstructions §6.5, so that nobody takes the two names for two objects.

## C02 — Section 1.2 does not say that its push-forward is, for an isogeny, the map of the descent sequence it later relies on

Section 1.2 constructs `f_*` on Ш from the coefficient map, for every homomorphism. SelmerIwasawaCohomology §2.12a already has a map Ш(A/K) → Ш(B/K) for an isogeny φ, the one whose kernel ends its descent sequence `0 → B(K)/φA(K) → Sel_φ(A/K) → ker(Ш(A/K) → Ш(B/K)) → 0`, and the route of 3.4 uses "the maps on Ш" of §2.12a together with the bounds of Layer 1. An implementer could build the two maps separately and then be unable to combine 1.2 with §2.12a.

Both are induced by the action of φ on the geometric points, so they agree; one sentence in 1.2 saying so (and listing the agreement in its API) is enough.

## C03 — The title names torsor points and pairing increments, and no section states either

The heading reads "torsor points and pairing increments for Tate–Shafarevich classes". The README is candid that those objects are outside it ("Downstream consumers": the manuscript's last step "is outside this roadmap", and its objects are owned by no roadmap), and what the layers contain is the reduction of finiteness to a period bound, exponent bounds, and descent at prime powers. A reader who arrives by the title looks for a pairing increment and finds none.

The folder name is the family's and need not change. Would the author add a subtitle to the heading, or let the first sentence of the Summary say at once that this part contains the reduction and the descent theory, and neither torsor points nor pairing increments?

## C04 — The abelian `p^∞` Selmer group defined in 3.4 is already used, as the same direct limit, by KatoEulerSystems §7.9, which the scope does not mention

KatoEulerSystems §7.9 on main (the target abelianBlochKatoComparison) speaks of "the classical `Sel_(p^∞)(A/K)`, the direct limit of the `[p^m]`-Selmer groups" of SelmerIwasawaCohomology §2.12a, without defining it in a section of its own. Section 3.4 here defines exactly that limit, along the inclusions of torsion, and proves its structure. The two agree, so there is no second owner; but the scope's list ("The p^∞ Selmer group of an elliptic curve: SelmerIwasawaCohomology §§2.12 and 2.26") leaves a reader unsure whether Kato's group is this one.

Add a clause to that bullet: KatoEulerSystems §7.9 uses the abelian group as this direct limit and compares it with the Bloch–Kato Selmer group; 3.4 is its definition and structure theory.

## N01 — Sections cited only in Checks or Conventions are not marked as such

AbelianSchemesAndArithmeticModuli §A6.31 (Check of 2.3), HeightsRationalPointsAndObstructions §1.4 (Check of 3.1) and §1.3 (Conventions), and SelmerIwasawaCohomology §2.28(iii) (Checks of 3.2 and 3.5) are on no `*Needs:*` line. The supplier contracts say "used only in Checks" for §2.28(iii); the same words for §A6.31, and a line for HeightsRationalPointsAndObstructions §§1.3 and 1.4 under its heading, would make the lists complete.

## N02 — Section 2.3 carries no source locator

Its four statements are derived from SatoTateGroups §§8.2–8.3 and AbelianSchemesAndArithmeticModuli §§A6.3–A6.5, and the derivation is given and correct; a textbook locator for (a)–(d) would still help a reader.

## N03 — "Descent to a finite field of definition" reads as a finite field

In the supplier contracts, under AbelianSchemesAndArithmeticModuli §A3.11. What is meant is a field of definition that is finite over the base field.

## N04 — The Tate-module remark of 3.2 points at 3.4(c) alone

"The Tate module of a cofinitely generated module being free of rank its corank (3.4(c))": (c) gives the shape `(ℚ_p/ℤ_p)^(r+s) ⊕ F`, and the Tate-module statement is (d) and (e). Cite 3.4(c)–(e).

## N05 — `IsGeomSimple` in the Lean file has no characteristic hypothesis

The README defines geometric simplicity over a field of characteristic zero (SatoTateGroups §8.3); the Lean definition is for every field. It is used only over number fields, so no statement changes; the docstring could say so.

## Verified sound

**Elaboration.** `Suggested.lean` was elaborated against the pinned Mathlib and Tau Ceti: five warnings, each "declaration uses `sorry`", for the five theorems; no error, no `set_option`, no sorried data (every `def`, `abbrev` and `instance` has a real body; the four laws of the Galois action are proved). 19 declarations, 255 lines, one line over 100 characters.

**Padding probe, all five theorems.** On a copy of the file each `sorry` was replaced by `first | rfl | simp | infer_instance | unfold …; tauto | exact inferInstance | constructor <;> intro h <;> exact?`. None closed: `finite_sha_iff_exponentExists`, `shaFiniteness_tfae`, `weierstrass_sha_tfae`, `finite_weierstrass_sha_of_periodBound`, `finrank_tateModule_pSelmer_of_periodBound`. No declaration restates a definition, mirrors a Check or treats a boundary case.

**Signatures.** The elaborated types of the 19 declarations were compared with the README: every binder is explicit in each signature (`[Field K] [NumberField K]`, `[W.IsElliptic]`, `[Fact p.Prime]`, the hypothesis `PeriodBound.{u}`); nothing is lost from a `variable` block, and nothing changed.

**Headline theorems.**

| headline (Summary) | in Lean | checked |
| --- | --- | --- |
| Ш(A/k) finite ⇔ finite exponent | `finite_sha_iff_exponentExists` | same generality as 1.4 |
| The reduction, (i)–(iii) | `shaFiniteness_tfae` | `List.TFAE` of the three predicates, universe-polymorphic |
| The reduction, (iv)–(v) | named in the docstring as not statable | reason holds at the pin: Tau Ceti has `TauCeti.GroupScheme` Mumford line bundle (`TauCeti/AlgebraicGeometry/GroupScheme/Mumford/Basic.lean`) and `LineBundleClass.IsAmple`, but no dual abelian variety, no Mumford map, no polarisation (searched `TauCeti/AlgebraicGeometry` for `dual`, `mumfordMap`, `Polarization`: only duals of line and vector bundles) |
| Elliptic curves, (a) and (b) | `weierstrass_sha_tfae`, `finite_weierstrass_sha_of_periodBound` | against `WeierstrassCurve.sha` |
| Selmer at p^∞: corank = rank | `finrank_tateModule_pSelmer_of_periodBound` | through the Tate module, as the README says |
| Selmer at p^∞: Kummer image, T_p/V_p with equivariance, finite descent | named in the docstring as not statable | reason holds at the pin: every Kummer map in Tau Ceti lies under `EllipticCurve/GaloisCohomology`, field theory or class field theory; no file mentioning `AbelianVariety` mentions a Kummer map or continuous cohomology |

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Galois action and its direction | `y² = x³ − x`, point `(i, 1 − i)`, complex conjugation; composition in the Lean instance | `i³ − i = −2i = (1 − i)²`; `(−i)³ + i = 2i = (1 + i)²`; Spec(σ∘τ) = Spec σ ≫ Spec τ, so `(στ)·P = Spec σ ≫ Spec τ ≫ P = σ·(τ·P)` | left action, as stated | none |
| Conventions, upward Selmer maps | E(ℚ) = ℤP, levels 2 → 4; limit of ℤ/p^m | `2Q = P ⇒ 4Q = 2P`: class of P ↦ class of 2P, of order 2 in ℤ/4; colim along ·p is ℚ_p/ℤ_p, lim along reduction is ℤ_p | multiplication by p, not reduction | none |
| `sha` (Lean) against Ш of the README | definition of Mathlib `ContinuousCohomology.tateShafarevich` (`Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`): `⨅ v, ker (map (absoluteGaloisGroup.map (algebraMap K (f v))) (𝟙 _) n)` | fixed coefficients A(K̄) restricted to each local group; not included: the passage to A(K̄_v), which is the local comparison of SelmerIwasawaCohomology §2.12a (read there: henselian descent at finite places, real closure at real places) | carrier is that of §2.12a | none |
| 1.1 | K = k; Reichardt–Lind `2y² = x⁴ − 17` over ℚ(√2) | index 1, kernel 0; `Y = 2y`: `Y² = 2x⁴ − 34`, at infinity `(Y/x²)² = 2`, a ℚ(√2)-point, so the class of period 2 dies in ℚ(√2) and `[ℚ(√2):ℚ] = 2` kills it | holds, bound attained | none |
| 1.2 | φ = ψ = id, n = 1; φ = [n], ψ = id; φ = 0 | kernel 0; kernel = Ш[n]; `ψ ∘ 0 = 0 ≠ [n]` on a positive-dimensional A, kernel all of Ш | holds; hypothesis needed | C02 |
| 1.3 | B = 0; A = B = E; exponents 2 and 3 | Ш(A); `#Ш(E×E)[2] = (#Ш(E)[2])²` against diagonal of size `#Ш(E)`; lcm = 6, and 1, 2, 3 each fail on one factor | holds | none |
| 1.4, `finite_sha_iff_exponentExists` | ℚ_p/ℤ_p; ⊕_ℕ ℤ/2; ℤ; 0 | G[n] finite, no exponent, infinite; exponent 2, G[2] infinite; G[n] = 0, no exponent, infinite; exponent 1, finite | both directions hold under finite torsion; each hypothesis needed | none |
| 2.1 immediate implications | (i)⇒(v) with F′ = F; zero variety | Ш(X/F) finite contradicts "infinite for every F′" at F′ = F; dim 0 fails `A.dim ≠ 0`, so (iii)–(v) are silent | holds | C01 |
| 2.2 (iii)⇒(ii) | A = 0 (r = 0); A = E × E′ over ℚ | empty product, bound `[K:k]·n·1`; K = ℚ, n = 1, bound lcm(e, e′) | holds | none |
| 2.2 (iv)⇒(iii), (v)⇒(i) | a product with all Ш(Y_j/K) finite; chain of kernels | finite product of finite groups is finite, so an infinite image forces one infinite factor; kernels killed by `[K:k]` and by n, finite because Ш[n] is finite | holds | none |
| 2.2 universes, `shaFiniteness_tfae` | fields the route reaches | endomorphism field ⊂ `AlgebraicClosure k : Type u`; finite extensions stay in `Type u`; `PeriodBound.{u}` quantifies over `Type u` | consistent | none |
| 2.3(a)–(d) | E over ℚ(i) not isogenous to E^σ, R its Weil restriction to ℚ | an elliptic B ⊂ R over ℚ would give `B_{ℚ(i)} ~ E` and, B being defined over ℚ, `E^σ ~ E`: contradiction, so R is simple; `R_{ℚ(i)} ≅ E × E^σ` is not; the projector onto E has stabiliser `G_{ℚ(i)}`, so ℚ(i) lies in the endomorphism field | holds; (d) fails with K = k | none |
| 2.3(d) route | idempotent e_j of `End⁰(A_K)` | `e_j End⁰(A_K) e_j = e_j End⁰(A_K̄) e_j`; a division algebra is not `M_n(D)`, n ≥ 2, nor a product, so `B_{j,K̄}` has one simple factor with multiplicity one | holds | none |
| 2.4 symmetrisation | general identity; E with `L₁ = O((P))`; dimension 0 | `t_x∘[−1] = [−1]∘t_{−x}`; `[−1]^*t_x^*L₁ = t_{−x}^*(L₁ ⊗ φ(2x)) = L₁ ⊗ φ(−x) ⊗ φ(2x) = L₁ ⊗ φ(x)`; on E: φ(a) ↔ −a, `[−1]^*L₁ ⊗ L₁⁻¹` ↔ −2P, so 2x = 2P, x = P + T, `t_x^*L₁ = O((−T))` with −T = T; `O((P))` symmetric iff 2P = 0 | holds; translation needed | none |
| 3.1, `weierstrass_sha_tfae` | `y² = x³ − x` over ℚ | `E(ℚ)/2 ≅ (ℤ/2)²`, `#Sel_2 = 4`, so Ш[2] = 0 and Ш[2^∞] = 0; `finite_torsionBy_sha` needs `[W.IsElliptic]` and `[NeZero m]`, both available | holds | none |
| 3.2(a)–(c), `finrank_tateModule_pSelmer_of_periodBound` | A(K) = ℤ ⊕ ℤ/2, p = 2; hypothetical Ш[p^∞] = ℚ_p/ℤ_p | `D = ℚ₂/ℤ₂` (the torsion summand tensors to 0); `T₂D = ℤ₂ = (A(K)/tors) ⊗ ℤ₂`, whereas `A(K) ⊗ ℤ₂ = ℤ₂ ⊕ ℤ/2`; `Module.finrank ℤ (ℤ ⊕ ℤ/2) = 1`; with the divisible Ш the left side would be 2 | holds; the hypothesis is used | N04 |
| `pSelmer` = 3.4(b) | a class of `H¹(K, A[p^∞])` killed in every `H¹(K_v, A)` | it comes from some level m and its local images are those of the level-m class, so it lies in `Sel_(p^m)`: the infinite product causes no loss in the colimit | definition is the direct limit | none |
| 3.2(d), 3.3 | h = 1; m = 1; Ш_ℓ = ℤ/ℓ^e with ℓ ∣ m; ℓ ∣ h, ℓ ∤ m | identity; no prime, zero sum, exponent 1, every h works and `Sel_1 = 0`; `h·Ш[mh] = 0` iff `e ≤ v_ℓ(h)` (if `hz ≠ 0` take `y = h z′` of order ℓ: `mhz′ = 0`); components at ℓ ∤ m lie in `Ш[ℓ^{v_ℓ(h)}]`, killed by h | holds, both directions | none |
| 3.4(c), (e) | E(ℚ) = ℤP; `y² = x³ − x`, p = 2 | `D[p]` = image of `E(ℚ)/p = ℤ/p`, `D ≅ ℚ_p/ℤ_p`, corank 1; `D = 0` although `E(ℚ)[2] ≠ 0`, `Sel_(2^∞) = 0` although `Sel_(2^m) ⊇ E(ℚ)/2^m ≠ 0` | holds | none |
| 3.5 | pair `(g ↦ σ̃⁻¹gσ̃, P ↦ σ̃P)`; composition; Kummer class; K = k | `σ̃(σ̃⁻¹gσ̃·P) = g·σ̃P`, compatible; `(σ̃τ̃)c((σ̃τ̃)⁻¹g σ̃τ̃) = σ_*(τ_*c)`; `g ↦ σ̃(σ̃⁻¹gσ̃Q − Q) = gσ̃Q − σ̃Q` with `n σ̃Q = σP`; σ̃ ∈ G_K is inner, acts trivially | left action, equivariant | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SelmerIwasawaCohomology §2.12a | yes | yes: Ш over all places, finiteness of Ш[n], restriction under finite extension | |
| 1.1 | ProfiniteCohomology §10.7 | yes | yes: a class killed on an open subgroup is killed by the index | realised by `TauCeti.ContinuousCohomology.index_nsmul_eq_zero_of_res_eq_zero` |
| 1.2 | SelmerIwasawaCohomology §2.12a | yes | yes | C02 |
| 1.2 | ProfiniteCohomology §1.7 | yes | yes: `map φ (f + g) = map φ f + map φ g` | |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes | yes: points, integer multiplication, functoriality under homomorphisms | |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A3.3, A3.4 and A6.41 | yes | yes: isogenies, [n], quotients, factorisation through [n], quasi-inverses | |
| 1.3 | SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §1.7; HeightsRationalPointsAndObstructions §1.0a | yes | yes | |
| 1.4 | SelmerIwasawaCohomology §2.12a | yes | yes: "Descent makes Ш(A/K)[n] finite for every n ≥ 1" | |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | yes | yes: `ShaFinitenessConjecture` | C01 |
| 2.1 | SelmerIwasawaCohomology §2.12a; SatoTateGroups §8.3; AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A6.4 | yes | yes: `IsGeomSimple A := IsSimple (A.baseChange k̄)`; Mumford map; principal polarisation; `IsSimple` word for word | |
| 2.2 | SatoTateGroups §§8.2 and 8.3; AbelianSchemesAndArithmeticModuli §§A2.3 and A2.5; HeightsRationalPointsAndObstructions §6.5 | yes | yes: endomorphism field finite Galois; base change of polarisations | |
| 2.3 | SatoTateGroups §§8.2 and 8.3 | yes | yes: K minimal with `End(A_K) = End(A_k̄)`; standing hypothesis characteristic zero | §8.3 also has the test over K, which 2.3 cites and does not restate |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3, A6.4 and A6.5 | yes | yes: images are abelian subvarieties; elliptic curves simple; Poincaré reducibility over the original field | |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A2.8, A2.10, A3.2 and A3.11 | yes | yes: `φ_{t_a^*L} = φ_L`, `φ_{f^*L} = f^∨ φ_L f`; Pic⁰ = kernel of `L ↦ φ_L`; principal quotient over an algebraically closed field and its spreading after a finite, possibly inseparable, extension of the function field | §A2.8(1) is used over a field, as §A6.5 itself uses it |
| 3.1 | SelmerIwasawaCohomology §2.12a; SatoTateGroups §8.3 | yes | yes: comparison of the elliptic Selmer and Sha carriers with EllipticCurves Layer 7 | |
| 3.2 | SelmerIwasawaCohomology §§2.11 and 2.12a; HeightsRationalPointsAndObstructions §1.7 | yes | yes: corank, r for `(ℚ_p/ℤ_p)^r`; A(K) finitely generated | |
| 3.3 | SelmerIwasawaCohomology §2.12a; HeightsRationalPointsAndObstructions §1.0a | yes | yes: descent sequence for [n], inclusion of kernels for n ∣ m | |
| 3.4 | SelmerIwasawaCohomology §§2.11 and 2.12a; ProfiniteCohomology §10.2 | yes | yes: `finiteCotype_primaryDecomposition`; finiteness of `Sel_p`; filtered colimits for a compact group | same convention as its elliptic §2.12 (direct limit, kernel form, finite Mordell–Weil group tensors to zero) |
| 3.5 | SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §2.4 | yes | yes: conjugation action on `Hⁱ(N, M)` for closed normal N, trivial for inner elements | here N = G_K inside the stabiliser of K in G_k |

All of SelmerIwasawaCohomology, AbelianSchemesAndArithmeticModuli, SatoTateGroups, HeightsRationalPointsAndObstructions and ProfiniteCohomology are on main. Also resolved, outside `*Needs:*` lines: SelmerIwasawaCohomology §§2.12, 2.26, 2.28(iii), 4.29; HeightsRationalPointsAndObstructions §§1.3, 1.4, 3.17a–3.17d; AbelianSchemesAndArithmeticModuli §§A6.31, A3.13; SatoTateGroups §8.8; ProfiniteCohomology §§6.2, 10.5; EllipticCurves Layer 7; AbelianVarietiesOverFiniteFields §5.3; RiemannHypothesisStatementsAndConsequences. Each exists and is described correctly.

**Dependency check.** `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. **Section check.** `sections: 0 finding(s) against 18206f1ca23f`.

**Library declarations opened at the pin** (name and file). Mathlib: `ContinuousCohomology.tateShafarevich`, `tateShafarevich_eq_ker_pi`, `mem_tateShafarevich` (`RepresentationTheory/Homological/ContCohomology/Sha.lean`); `ContinuousCohomology.map`, `map_comp` (`…/ContCohomology/Functoriality.lean`); `Field.absoluteGaloisGroup` (automorphisms of `AlgebraicClosure K`), `Field.absoluteGaloisGroup.map` (`FieldTheory/AbsoluteGaloisGroup.lean`); `AlgebraicGeometry.algSpec` (`AlgebraicGeometry/Group/Affine.lean`); `AddMonoid.ExponentExists` (`GroupTheory/Exponent.lean`); `AddSubgroup.torsionBy` (`Algebra/Module/Torsion/Basic.lean`); `AddCommGroup.primaryComponent` (`GroupTheory/Torsion.lean`, no primality needed for the definition). Tau Ceti: `AbelianVariety` (four fields), `baseChange`, `dim` (`AlgebraicGeometry/AbelianVariety/Basic.lean`); `prod`, `trivial`, `mulBy`, `IsIsogeny.baseChange`, `Hom.toSchemeHom`; `baseChangePointMulEquiv`, `baseChangePointMulEquiv_naturality_left` (`AbelianVariety/Hom/BaseChange.lean` and `GroupScheme/BaseChange.lean`); `galoisSubgroup`, `galoisSubgroup_index`, `galoisSubgroupEquiv`, `absoluteGaloisGroupExtend`, `isOpen_range_absoluteGaloisGroupExtend`, `index_range_absoluteGaloisGroupExtend` (`FieldTheory/Galois/AbsoluteGaloisGroup/FiniteExtension.lean`); `AbsoluteGaloisGroup`, `absoluteGaloisGroupRestrictEquiv` (`…/AbsoluteGaloisGroup/Basic.lean`); `GlobalNumberFields.Place.Completion`; `ofDiscreteModule`, `ofDiscreteModuleMap`; `ContinuousCohomology.coeffMap`, `index_nsmul_eq_zero_of_res_eq_zero`, `isAddTorsion_continuousCohomology`, `continuousCohomology_preservesFilteredColimits`; `ContCohomology.explicitConj1_eq_id_of_mem`; `TateModule`, `TateModule.exact_map`; `WeierstrassCurve.sha`, `mem_sha_iff`, `sha_eq_shafarevichTateGroup`, `finite_torsionBy_sha`, `toAbelianVariety`, `dim_toAbelianVariety`, `toAbelianVarietyBaseChangeIso`. All exist under the names the README gives.

**Backticked names of this roadmap.** All 19 (`specClosure`, `specGalois`, `GeometricPoints`, `galoisModule`, `sha`, `RationalPoints`, `IsSimple`, `IsGeomSimple`, `ShaFiniteness`, `ShaExponentBound`, `PeriodBound`, `primaryPoints`, `primaryInclusion`, `pSelmer` and the five theorems) are declared in `Suggested.lean`, and every Lean name appears in the README.

**Duplication audit.** At the pin: no simplicity predicate for abelian varieties, no Galois module of their points, no abelian Selmer group, no dual. On main: no `Suggested.lean` declares `sha`, `GeometricPoints`, `galoisModule`, `pSelmer`, `IsGeomSimple`, `PeriodBound` or `ShaFiniteness`. By object: the push-forward of Ш and its product decomposition are used in the proof of SelmerIwasawaCohomology §2.28 without being stated as targets, so 1.2 and 1.3 are their first statement (C02); SatoTateGroups §8.3 has the predicate and the test over the endomorphism field, not the invariance statements or the splitting of 2.3; AbelianSchemesAndArithmeticModuli §A3.11 has principal quotients, not symmetric ones; the abelian `Sel_(p^∞)` is used by KatoEulerSystems §7.9 and by an open revision of SelmerIwasawaCohomology (its §2.12b) and defined by neither (C04). The open revisions of SelmerIwasawaCohomology add no section after §2.28. No id this README cites is dropped by an open pull request, and no other pull request changes this roadmap.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, SelmerIwasawaCohomology (main and both open revisions), RationalTwoTorsionTwoConverse, NeronModelsAndSemistableAbelianVarieties, AbelianVarietiesOverFiniteFields, CyclicCoverDescent; shared objects: geometric simplicity (owner SatoTateGroups §8.3 in characteristic zero, AbelianVarietiesOverFiniteFields §5.3 over finite fields; cited, not restated), Ш and the finite-level Selmer groups (owner SelmerIwasawaCohomology §2.12a; cited), the elliptic `Sel_(p^∞)` (owner SelmerIwasawaCohomology §2.12; cited); nothing else shared.

**Supplier statements stated here.** The five records of `additions.json` name this roadmap as supplier and match the headings 2.3, 2.4, 3.3, 3.4, 3.5 word for word; each section says where it belongs, is stated at the generality of that layer (2.3 every field of characteristic zero, 2.4 every field, 3.3–3.5 every abelian variety over every number field), carries a `*Needs:*` line, and contains no gap wording.

**Sources, every sampled section (all thirteen).** OAI26TSF: Theorem 1.1 and the paragraph after it, p. 1 (line 21–24); the paragraph on inputs of §1.1, p. 2 (line 86–89); Definition 1.2 and (1.1), p. 2 (line 93–99); Lemma 1.3 and proof, p. 3 (line 102–124); Corollaries 1.8 and 1.10, p. 14 (lines 663, 689); Proposition 2.24, p. 40; Theorem 21.3 and Definition 21.4, p. 517; Definition 23.1, p. 532; Proposition 23.4, p. 534; Theorem 29.1, p. 595; proof of Theorem 1.1, pp. 599–600 (line 29984–30001); Corollary 30.1 with proof, proof of Corollary 1.8 and Corollary 30.2, p. 600 (line 30007–30034); §30.2 and Proposition 30.3, p. 601. Every page is the printed running head. The statements are supported as written; where the README is more general than the source (3.3 without finiteness of Ш, 3.2(c) for all k-automorphisms rather than Galois K/k, 2.2 over the endomorphism field) it says so and gives its own route. OAI26CC: `SAV.AbVar.finite_tateShafarevich` in ShaAV.lean (fields in `Type`, four structure fields, meet of the two kernels) and `WeierstrassCurve.Affine.Rat.finite_tateShafarevich` in ShaFiniteness.lean (over ℚ, coefficients E(ℚ̄)) both read; the Checks of 2.1 and 3.1 describe them correctly. OAI26lib: `SAV.afterBaseChange`, `SAV.main`, `NoSimpleBad`, `NoBad` occur in ShaAV/Finiteness.lean. OAI26ERH: Theorem 1.1, p. 1. OAI26RHE: Theorem 3.5 (arithmetic tensor product formula), p. 114, proved in §§3.2–3.3 as its line 5791 says. All five cited works are in the manifest; the manifest has no local path.

Downstream use: the reduction (2.2, the statement a roadmap carrying the manuscript's last step would consume, from "Downstream consumers"), 8 clauses: number field → Mathlib `NumberField`; abelian variety → Tau Ceti `AbelianVariety`; Ш(A/k) → SelmerIwasawaCohomology §2.12a, `sha`; finite / finite exponent → Mathlib `Finite`, `AddMonoid.ExponentExists`; geometrically simple → SatoTateGroups §8.3, `IsGeomSimple`; symmetric ample L with φ_L an isomorphism → AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 (README only; no carrier at the pin); finite extension F′ and X_(F′) → Mathlib `Algebra`, Tau Ceti `baseChange`; quantification over all number fields of a universe → 2.1. Stated in Lean for (i)–(iii); it elaborates with no instance or hypothesis beyond the README's.

Downstream use: the p^∞ Selmer theorem given the period bound (3.2, from the Summary and OAI26TSF Corollary 1.8), 7 clauses: `Sel_(p^∞)(A/K)` → 3.4, `pSelmer`; Kummer map from A(K) ⊗ ℚ_p/ℤ_p → SelmerIwasawaCohomology §2.12a with 3.3 and 3.4(a) (README only); maximal divisible subgroup and finite quotient → 3.4(e); corank → SelmerIwasawaCohomology §2.11; rank of A(K) → HeightsRationalPointsAndObstructions §1.7, Mathlib `Module.finrank`; T_p, V_p → Tau Ceti `TateModule`; action of the k-automorphisms of K → 3.5. The corank clause is in Lean and elaborates with `[Fact p.Prime]` only.

Source independence: 19 passages compared with 3 sources (13 locators and 6 further passages: the Conventions on Selmer groups, the routes of 1.1, 2.2, 3.3 and 3.4, and the docstring of `pSelmer`), none copied; longest shared run about 9 words, the formula-bound sentence `mhQ = P ⇒ m(hQ) = P` of the route of 3.3 (OAI26TSF line 30012–30013); largest share OAI26TSF, 16 of 28 locators; contents compared with OAI26TSF: independent (three layers drawn from its §1.2, §1.5 and §30.1, among thirty sections; the order 1 → 2 → 3 is forced by the needs of 2.2 on Layer 1 and of 3.2 on 2.2).

Research link: The headline targets reduce the Tate–Shafarevich finiteness conjecture to a period bound and state its consequences for Selmer groups, as in OpenAI (2026), Lemma 1.3 and Corollaries 1.8 and 30.1; EllipticCurves Layer 7 and HeightsRationalPointsAndObstructions §3.17b state results under finiteness of Ш. Rests on the README and on OAI26TSF as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26TSF and OAI26lib (github.com/openai/math, unrefereed, read at commit 25d68c0), which carry the reduction and the Selmer corollaries. Field: number theory. Personal mathematics: no cited author matches the package's author. Fit: built directly on Tau Ceti's abelian varieties and Mathlib's Ш.

## Not verifiable

- The description, under "Not planned here", of the collection's formulation on "ambient" complex abelian varieties (twists by Aut(ℂ/F), law data, a re-embedding class): the files that define `SAV.NoSimpleBad` and `SAV.NoBad` are not among the texts held; only ShaAV/Finiteness.lean, which uses the two classes, was read. No statement of the roadmap rests on it.
- The claim that the group of the collection's elliptic statement equals Tau Ceti's Ш(W/ℚ) (Check of 3.1) rests on the comparisons of SelmerIwasawaCohomology §2.12a, which are targets there, not theorems at the pin; it was checked as a consequence of those statements, not independently.

Automatic checks set aside as false positives: none.

## Source issues

- **Gap** in OAI26TSF at Lemma 1.3, proof, printed p. 3: the source says Poincaré reducibility over the ground field gives simple factors, which then serve as the geometrically simple variety of the lemma; it should be decomposed over a finite extension over which every simple factor is geometrically simple, such as the endomorphism field; affects the proof.

## For the human reviewers

- **Licence.** The carriers of `Suggested.lean` (points as `Additive` over-morphisms, discrete topology by `⊥` and `⟨rfl⟩`, the Galois action proved by `algSpec … map_id`, `map_comp`, `MonObj.comp_one`, `comp_mul`) closely parallel `lean/ComparatorChallenges/ShaAV.lean` of github.com/openai/math, Apache-2.0, headed "The Formal Conjectures Authors"; names differ.
- **Placement.** Sections 2.3, 2.4, 3.3, 3.4 and 3.5 state general facts that the README says belong to SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli Layer A3 and SelmerIwasawaCohomology Layer 2, all on main; they are stated here rather than added to those roadmaps (`additions.json`).
- **Sources.** All five manifest entries are unrefereed OpenAI items (three preprints, two sets of Lean files); no refereed source is cited in the README. The manuscript claims the conjecture; no statement of the roadmap depends on that claim (Conventions, "The period bound").

<!-- tauceti-roadmap-review {"agent": "claude", "head": "de0d8f6f65c8f280746bbd1681c61f697bc279b9", "job": "REV-PKG-TorsorPointsAndPairingIncrementsForTateShafarevichClasses", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
