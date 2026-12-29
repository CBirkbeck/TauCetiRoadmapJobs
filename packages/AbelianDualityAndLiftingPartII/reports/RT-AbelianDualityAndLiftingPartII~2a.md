<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48255#issuecomment-8170485532 -->
Red team round 2 pass a (claude) of 8c2fcf4

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: arithmetic geometry, mathematics. (H1), (H2) and the central notions are carried by OAI26lib (GitHub formal library, not refereed), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers. The Summary's four headlines in general form (1.6, 3.7, 3.8, 3.9) are, by the README's References, not in that library; the README cites no refereed source for them and derives them from supplier sections, whose sources' venues I did not verify. No cited author matches the pull request's author. Three headlines are statable at the pins.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 passages compared with 2 sources (3.5(a), (b), (d), (e), the entry under References and four docstrings of `Suggested.lean` against OAI26lib lines 28–158; the routes of §§1.35, 4.27 and 4.28 against Stacks 02VL, 0CZU and 02HX), none shared beyond standard names; largest share OAI26lib, 38 of 41 locators; contents compared with OAI26lib: independent as far as it could be read (Lean files with an import order and no table of contents; the order of the five filed sections is forced by their `*Needs:*` lines, and 1.6 and 3.7–3.9 are the roadmap's own); one of its 38 cited files could be read.

**Research link:** the finiteness of `Ш` and the Birch and Swinnerton-Dyer formula for abelian varieties over global function fields, stated in DivisorClassesOnSurfacesOverFiniteFields given named inputs; this roadmap supplies universal vector extensions and lifts of `A × A^∨` to the formal route of OpenAI's library (2026). Rests on the README's Summary and on OAI26lib's ModelProof.lean.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: the general headline forms 1.6 and 3.7–3.9 are in neither formal development, and the README cites no refereed source for them. No finding: every statement, Check, route, supplier citation and pinned declaration I computed or opened holds, the round-1 corrections are all in place, and no repair introduced an error. One small correction and two format notes, none blocking.

There is no finding (no S item). The earlier round had none either; its small corrections and notes are checked first.

## The round-1 remarks at this head

Round 1 raised no finding. Its small corrections and notes, each checked against the text at this head:

| round-1 remark | state | witness at this head |
|---|---|---|
| pass a, C01: the (H1) docstring said the library proves the Lean statement | repaired | `Suggested.lean`, docstring of `exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing`: "The formal library OAI26lib proves the corresponding statement for its own groups and line classes, in universe `0`, given four named classes; for the Tau Ceti objects stated here it follows from README 3.8." This agrees with `of_separates` (OAI26lib line 87: `AGp (Sp S)`, rings in `Type`, four class arguments at lines 42 and 85). |
| pass a, C02 and pass b, C04: 2.3 used AlgebraicModuliForArithmeticGeometry §8.4 without listing it | repaired | the `*Needs:*` line of 2.3 now has "AlgebraicModuliForArithmeticGeometry §8.4", and the Layer 2 Dependencies "AlgebraicModuliForArithmeticGeometry §8.4 (tangent spaces of Hilbert spaces)". The section is on main and gives the tangent space of a Hilbert space at a point over a field for a separated finitely presented morphism. |
| pass a, C03: the consumer entry omitted 2.3(a) | repaired | Downstream consumers: "the additive cocycles, vector extensions with coordinates and universality of 1.2(a)–(c) with the Comparison of 1.2, the existence 1.2(e), the henselian surjections of 2.3(a), 3.5(d)". I listed every citation of this roadmap at the open heads: none names a section the entries omit (1.1(a)–(c), 1.2(a)–(e) and its Comparison, 2.3(a), (c), 3.5(d), (e) are all that occur). |
| pass a, C04 and pass b, C02: the Status of 1.1 gave "proved in the formal library" for (v) only | repaired | Status of 1.1: "(c), (d), the statements (ii) on weak completions and the statements (iii) and (iv) on dagger-finite rings, the last three for every `p ∈ ℕ`, are proved in the formal library with no class argument". This is the filed status of section 1 (board issue 45397). |
| pass a, N01 and pass b, C06: ids shared with other open changes | no edit asked | carried below as N01. |
| pass a, N02 and pass b, C03: `*Needs:*` lines cite the added sections by layer and description | settled, not raised again | the repair's reason holds: I checked that the Dependencies paragraphs and routes carry the ids, and the section check reads the `*Needs:*` lines against main, where the seven sections are not yet. |
| pass a, N03: bare section signs for another roadmap | repaired | Comparison of 1.2: "the bijection of AbelianSchemesAndArithmeticModuli §A4.2", "By AbelianSchemesAndArithmeticModuli §A4.2 (naturality, base change)"; 1.6: "finite locally free by AbelianSchemesAndArithmeticModuli §A4.4(1)"; 3.7 step (1): "AbelianSchemesAndArithmeticModuli §A2.6". |
| pass a, N04: "merge order" in the README | repaired | "It leaves to the named roadmaps:" and "The first part of this pair."; the words occur nowhere in the README or the Lean file. |
| pass a, N05: remarks in 3.5 pointing to 3.8 and 3.9 | settled, not raised again | they are remarks, no route uses them, and the section check finds no cycle. |
| pass b, C01: the module docstring called (BC) not statable | repaired | the bullet now reads "README 1.6 and the class (UV) of 1.2". (BC) is not one of the Summary's headlines, so nothing statable is now missing from the file. |
| pass b, C05: the Check of 3.8 gave the isogeny degree | repaired | "the polarisation `φ_L = [1 + pn]` has degree `d = χ(L) = 1 + pn` (its kernel `E[1 + pn]` has rank `(1 + pn)²`)", the convention of AbelianSchemesAndArithmeticModuli §A2.5 (its Check: `O(m·0)` has `d = m`). |
| pass b, N01: `H¹(L³)` | repaired | Check of 2.4: "`H¹(O) → H¹(E, L)³ = 0`". |
| pass b, N02: a 164-character line | repaired | the second paragraph of the Summary is rewrapped. |
| pass b, question on PELModuli §M5.2 at level `1` and at `g = 0` | answered in the text for `g = 0` | 3.7 step (3): "for `g = 0` it is the base `A_(0,∅,1) = Spec ℤ` of PELModuli §M5.2". For level `1`, PELModuli §M5.2 itself puts the type of the kernel in the moduli problem ("a polarization whose kernel is étale locally `(⊕_i ℤ/d_i)²`"), and §M1.5 says that liftability identifies `ker λ` with the discriminant group, so the sentence of 3.7 is supported by the two sections it cites. |

No repair introduced an error: the three reworded Checks were recomputed (rows below), and the two changed docstrings say what the README and the source say.

## C01 — The Check of 2.4 on the plane cubic says `K(L)[p] = 0` for `p = char k ≠ 3`, which fails when `k` has characteristic `0`

In the Check "(d) for a plane cubic" of 2.4 (README line 548), `L = O(3·0)` has `K(L) = E[3]`, and the text says "for `p = char k ≠ 3`, `K(L)[p] = 0`". The Conventions make `p` any natural number, and the Check two lines above it treats `p = 0` on purpose: `0·z = 0` for every `z`, so the `0`-torsion of `K(L)` is `K(L)` itself. For `k` of characteristic `0` the sentence then reads `K(L)[0] = E[3] = 0`, which is false; (d2) does not apply there, although its conclusion happens to hold (the stabiliser of a plane cubic in `PGL₃` has trivial Lie algebra in characteristic `0`). For a prime `p ≠ 3` the Check is right: `E[3][p] = E[gcd(3, p)] = 0`.

Smallest change: "for a prime `p = char k ≠ 3`". The Check of (c2), `E[p + 1][p] = E[gcd(p, p + 1)] = 0`, is correct at `p = 0` as well (`E[1] = 0`) and needs nothing.

## N01 — Six ids of the added supplier sections are also taken by other open changes; the second to merge renumbers its addition and its citations

AbelianSchemesAndArithmeticModuli §A1.10 (also added by AbelianDualityAndLifting, a supplier of this roadmap, with another subject), AdicSpacesPartIV §F1.19, and SchemeAndStackFoundations §§1.35, 4.27, 4.28 and 5.14. The ids are still the next free ones on main (last units A1.9, F1.18, RD.3.55, 1.34, 4.26, 5.13).

## N02 — 3.5(a) defines separation on the fibres for a commutative group over `Spec S`, and the Lean definition of that name takes an abelian scheme over any scheme

`SeparatesTorsionOnFibres` needs the base change of Tau Ceti's `AbelianScheme`, so it is typed for abelian schemes; 3.8 and 3.9 use it only there. A clause in 3.5(a) saying so, as 2.4(c) has for `SeparatesTorsion`, would let a reader match the two.

## Questions for the author

- none

## Verified sound

Counts: 7 declarations of `Suggested.lean` and the 1 declaration of the supplier unit read against the README and the pinned definitions; 9 sections with every clause and the 7 supplier units read whole; 10 source locators verified (7 declarations of OAI26lib, 3 Stacks tags); 39 Checks and 6 Examples of the README and 17 Checks of the units recomputed; 36 `*Needs:*` citations of the sections and 8 of the units resolved at the current text; 27 pinned declarations opened.

### Declarations of `Suggested.lean`

No section `variable` is in scope for any of them; every binder is in the signature. The types compared are the elaborated ones.

| declaration | binders and instances | README | values computed | result |
|---|---|---|---|---|
| `translationDifference` | `{S} {G : Over S} [GrpObj G] (L : LineBundleClass G.left) {X : Over S} (x z : X ⟶ G)` | Conventions, 2.4(c): `δ_x(z) = (x + z)^*L − x^*L` | body `pullback (x * z).left L / pullback x.left L`; `LineBundleClass` is `Skeleton (InvertibleSheaf X)`, a commutative group written multiplicatively; `x = 0`: `δ_0(z) = z^*L − 0^*L` | agrees |
| `SeparatesTorsion` | same, `(p : ℕ)` | 2.4(c) | `p = 0`: `z ^ 0 = 1` always, the condition is `K(L) = 0`; `p = 1`: `z = 1` is the hypothesis, always true; `E`, `L = O(m·0)`: with `X = E_T`, `x` the universal point, `y = 0`, the premise says `t_z^*L − L` comes from `T`, that is `z ∈ E[m](T)`; so the property is `E[gcd(m, p)] = 0` | equivalent to `K(L)[p] = 0`, both directions |
| `SeparatesTorsionOnFibres` | `{S} (G : AbelianScheme S) (P : LineBundleClass G.toScheme) (p : ℕ)`; fields `K : Type u` | 3.5(a) | the residue fields of `S : Scheme.{u}` lie in `Type u`; `(G.baseChange a).toOver.left` is `pullback G.toOver.hom a` by definition | agrees (N02 on the carrier) |
| `exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing` | `[IsNoetherianRing R] [IsDomain S] [IsPrincipalIdealRing S] (π) (hπ : Surjective π) [HenselianRing R (ker π)] (p) (hp : 0 < p) (hpS : (p : S) = 0) (G) [IsProjective G.toOver.hom] (P) (hP)` | 3.5(b) for the Tau Ceti objects | follows from 3.8 through `R/ker π ≅ S`; `S` a field of characteristic `ℓ`, `p = ℓ`, `E` with `P = O(0)`: `K(P)[ℓ] = E[1] = 0`; `IsNoetherianRing R` is the filed hypothesis, which 3.8 does not use | true as typed |
| `exists_lift_of_separatesTorsionOnFibres` | `(I) [HenselianRing R I] [IsNoetherianRing (R ⧸ I)] (p) (hp : 0 < p) (hpI : (p : R ⧸ I) = 0) (G) (hG) (P) (hP)` | 3.8 | `R = 0`: empty base, `H` empty; `p = 1`: `R ⧸ I = 0`, `I = R ≤ Jac(R)`, so `R = 0`; `E/𝔽_p`, `P = H₀ = O(0)`: degree `1 + pn`, prime to `p`; `P = O(p·0)`: `K(P)[p] = E[p] ≠ 0`, hypothesis fails | agrees |
| `abelianSchemeOver` | `{S} (B : AbelianScheme S) : B.toScheme.Over S`, body `⟨B.toOver.hom⟩` | 3.9 | the pinned library has no such instance in its `AbelianScheme` files (for an abelian variety it builds one locally, by `OverClass.fromOver`, inside one proof); it feeds `AlgebraicGeometry.Scheme.Modules.cohomologyBaseModule`, of priority 900, which is the one found because `R` is not the ring of global functions | needed, real body |
| `exists_model_of_separatesTorsionOnFibres` | `(p) (hp : 0 < p) [HenselianRing R (span {p})] [IsNoetherianRing (R ⧸ span {p})] (hfree : ∀ M : Type u, …) (A D) (hA) (hD) (P) (hP)` | 3.9 | `R = ℤ_p`, `A = D = E`: `H¹(B, O_B) ≅ ℤ_p²`; `k = 𝔽_p × 𝔽_p`: `𝔽_p × 0` finite projective, not free, `hfree` fails; morphisms of `AbelianScheme` are morphisms of `Grp (Over S)`, so `i`, `r` are homomorphisms | agrees |

None is padding: the three definitions and the instance are what the three theorems need, and the (H1) theorem is the filed headline. The headlines not stated (1.6 with (UV), (Mod), 3.5(c), 3.7) are named in the module docstring with the missing carrier; the pinned Tau Ceti has no dual abelian scheme, no polarisation of one and no vector extension of an abelian scheme (searched by object: the only hits for "polarization" and "vector extension" are in representation theory and in `Algebra/AlgebraicGroup/VectorExtension`, for affine groups).

### The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, cocycle sign | `X = Spec ℤ`, `t = 1` on fields, `φ : ℤ → ℚ`; a torsor with chosen sections `σ` | `c_t = 1 − 0 = 1`, `φ_*(x, 0) = (x, 1) = (x, t_ℚ)`; `(x, t) ↦ σ(x) + t` is natural exactly for `c = φ_*σ(x) − σ(φ_*x)`, the cocycle of 1.2(a) | sign consistent | none |
| Conventions, separation sign | abelian variety; Part I's sign (i) | `δ_x(z) − δ_0(z) = (x+z)^*L − x^*L − z^*L = P(x, φ_L z)`, the equation of AbelianDualityAndLifting, Conventions (i) | agrees with the supplier | none |
| 1.1(a), Checks | `p = 0`, `p = 1`, `ℤ` at `2` and `3`, `ℤ_(p)` | `⋂ 0ⁿA = 0`, sum `= x₀`; `⋂ 1ⁿA = A`; `1 − 3 = −2`, `1 − 4 = −3` not units; `2 + 8 + 32 + ⋯ = 2/(1 − 4) = −2/3`; `Σ p^(k²)` not eventually periodic | hold | none |
| 1.1(iv), (v) | `p = 0`; general | `p = 0`: `s` meets every class modulo `0`, so `s = T` finite and `ℤ[X_b] → T` is onto; `R′ → R′† → R′^`: composite flat, second map faithfully flat (`AdicCompletion.faithfullyFlat_of_le_jacobson` asks flatness and `J ≤ Jac`) | hold | none |
| 1.2(c), Comparison | `A = Spec K`; `C/𝔽_p` elliptic, zero cocycle | `n = 0`, all `0`; `ψ = F − a` kills the class (`Fe = ae`), so `h` exists (the Check of AbelianSchemesAndArithmeticModuli §A4.2), additive and not linear; universal over `s` ⇔ `λ ↦ Θ_T(λ ∘ u)` bijective ⇔ `u_T^∨` bijective | hold | none |
| 1.2(d) (BC) | `K = [k[t] →(t) k[t]]`, `i = 0`; general `M` | `W = k[t]/(t)`, `H⁰(K) = 0`, `H⁰(K ⊗ κ(0)) = k = Tor₁(W, κ(0))`; in general `Hⁱ(K ⊗ M) / im(Hⁱ(K) ⊗ M) = ker(im d ⊗ M → K^(i+1) ⊗ M) = Tor₁(W, M)` | formula and route correct | none |
| 1.6 | `K = 0`; `K = k × k` with dimensions `1, 2`; `ℤ_p` | every extension universal over the empty base; `k × k²` projective, not free, no `n`; free | both directions hold | none |
| 2.3(a), (b) | `ℤ_(5) → 𝔽_5`, `T² + 1`, `T ↦ 2`; `k[x]/(x³)` | `2² + 1 = 5`, discriminant `−4` a unit, no root in `ℚ`; `ε = x²`, `x·x² = 0`; kernel `(x)` not killed by `x` | hold | none |
| 2.3(c) against §4.28 | `X = Y ⊗ S`, `X = ∅`; residue fields | lifts `Y`, `∅`; the points of the Hilbert scheme met by an `R/I`-point have residue field `κ(s)`, so the test rings of §4.28(a) are among those of "unobstructed" | (Hilb) is a case of §4.28(b) | none |
| 2.4(a) | exact sequence `H¹(T_Z) → H¹(T_Y∣Z) → H¹(N) → H²(T_Z)`; `∧V`, `dim V = 2` | first map onto ⇒ second zero ⇒ third injective, so `∂ ob(U) = o = 0` gives `ob(U) = 0`; coproduct part of `e₁ ∧ e₂` is `e₁ ⊗ e₂ − e₂ ⊗ e₁ ≠ 0` in every characteristic | holds | none |
| 2.4(c1), (c2) | `E × E`; `L = H = O(0)`, `p = char k`, and `p = 0`; `p = 2` with `H` | `P(a, z₂) + P(z₁, d)`; `E[gcd(p, p+1)] = 0`, at `p = 0` `E[1][0] = 0`; `E[2][2] = E[2] ≠ 0` | hold | none |
| 2.4(d1), (d2), Check | plane cubic, `p` prime `≠ 3`; `p = 3`; `char k = 0`, `p = 0` | `z_(pv) = 0`; `h⁰(i^*T_ℙ) = 9`, image of `H⁰(L)³` of dimension `8`, `∂⁰` onto the line; `p = 3`: `E[3][3] ≠ 0`; `p = 0`: `K(L)[0] = E[3] ≠ 0` | (d1), (d2) hold; the Check's sentence fails at `p = 0` | C01 |
| 3.5(b), route | `S` a principal ideal domain; top-degree splitting | very ample over `S` gives `G → ℙ^ι_S → ℙ^ι_R` closed; a bounded complex of projectives exact in positive degrees splits there from the top down | holds; "relative to `G → Spec S`" stands for the filed "relative to `G → Spec R`", both giving the closed immersion of OAI26lib line 98 | none |
| 3.5(d) with §RD.3.56 | `p = 0`; `n = 1`; general `n` | kernel `0`; `f(1 + pU) = p[(b₀ + b₁) + (1 + p b₁)U + pU²]`; in general `c = Σ bᵢ`, `d = Σ i bᵢ`, `deg(d·u_m) = (n+1)m + 2 ≤ (n+1)(m+1) + 1`, products bounded by `1 + (n+1)m + (n+1)` | linear growth, root in `1 + pA` | none |
| 3.5(e), (Mod) | the twelve fields | equal to the anonymous constructor of `model_pair` (OAI26lib line 148): prime, weakly complete, regular, dagger-finite, reduction, domain, principal, `B`, its extension, `i`, `r`, `r ∘ i = id` | as filed and as the source | none |
| 3.7 | `g = 0`; `y² = x³ + x`, `y² = x³ + x + 5` over `ℤ_5` | `A_(0,∅,1) = Spec ℤ`; `Δ = −64`, `−16·679`, `679 = 7·97`; `j = 1728`, `6912/679` | existence only, lifts not unique | none |
| 3.8, step (3) and Check | `K` of rank `N = ℓᵃm`, `K[ℓ] = 0`; `E/𝔽_3`, `n = 1` | `K = K[m]`, `Lie K = 0`, étale of order `N` killed by `m`, so `a = 0`; `L = O(4·0)`, `d = 4`, kernel of rank `16`, `gcd(4, 3) = 1` | holds | none |
| 3.9 | finite projective `M` over `R`, `M/pM` free; `k = 0` | lifted basis onto by Nakayama, split, kernel `Q = pQ = 0`; `k = 0` forces `R = 0` | `H¹(B, O_B)` free | none |
| §A1.10 (1), (2) | `Spec k → Spec k[ε]`; `m = u + v + c`; the graph `Γ′` | not flat, isomorphism modulo `ε` only; unit `−c`, both associativity composites `u + v + w + 2c`; `N = m^*T` trivial, `ob(Γ′) ∈ H¹(X_k², O)^g` restricts to `0` on both axes, Künneth makes that injective | hold; the henselian case lifts a given law over `A` by the inductive step, as the route says | none |
| §4.27, §4.28, §5.14, §1.35, §F1.19 | point of `𝔸¹` over `k[ε]`; point of `ℙ¹`; `[1 : x]`; `μ_p`; `p = 0` in (c) | lifts `(x − aε)`, torsor under `k`; `H¹(N) = 0`, smooth; `(s₀, s₁) ↦ (s₁ − x s₀)∂/∂x`, kernel `(1, x)`; `sᵖ − 1 = (s − 1)ᵖ`; `0` regular only in the zero ring | hold | none |

### Supplier citations of the sections

"Opened" means read at its current text this round: on main, or at the open head for AbelianDualityAndLifting, DivisorClassesOnSurfacesOverFiniteFields and DivisorClassesOnSurfacesOverFiniteFieldsPartII.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, open head | yes | points, line classes, Lie algebra; the paragraph that no statement asserts the identification |
| 1.1 | AdicSpacesPartIV §F1.5 | yes, main | yes | weak completions over a complete discrete valuation ring |
| 1.1 | AdicSpacesPartIV Layer F1 (the added §F1.19) | unit of this package | yes | (a), (b), (c); F1.18 is the last unit on main |
| 1.1 | AbelianDualityAndLifting §1.1 | yes, open head | yes | commutative groups over a base (its Conventions and §1.1 (a)) |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | cohomology of quasi-coherent modules |
| 1.2 | JacobianChallenge §C.2 | yes, main | yes | complex of finite projectives for proper `f`, coherent flat `F`, locally Noetherian base; Grauert on a reduced base with every `φ^q(s)` an isomorphism |
| 1.2 | SchemeAndStackFoundations §§1.15, 2.3, 2.6, 2.9 and 2.10 | yes, main | yes | `IsTorsor`; torsor classes as `H¹`; *qcoh_higherDirectImages*; `𝔾_a`; *quasiCoherent_topology_comparison* |
| 1.2 | SchemeAndStackFoundations Layer 1 (the added §1.35) | unit | yes | 1.34 is the last unit on main |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.3, A2.1, A4.2 and A4.4 | yes, main | yes | `O_T ≅ π_*O_(A_T)` for every `T`; `ω_A` of rank `g`; dual of the same relative dimension; unique `u` and homomorphism of extensions, `Hom(ω_(A^∨), F) ≅ Ext¹(A, V(F))` with base change, `Lie(A^∨) ≅ R¹π_*O_A`; (1) local freeness and base change |
| 1.2 | AbelianDualityAndLifting §§1.1 and 1.2 | yes | yes | (a3) the projective abelian schemes; (b) the lower bound |
| 1.6 | AbelianSchemesAndArithmeticModuli §§A1.3, A2.1, A4.2 and A4.4 | yes | yes | as above |
| 1.6 | SchemeAndStackFoundations Layer 1 (the added §1.35) | unit | yes | smoothness of `E` |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, open head | yes | a projective morphism is defined there by a closed immersion into the base times a `Proj` over `ℤ` |
| 2.3 | SchemeAndStackFoundations §§0.14, 1.31, 4.2 and 4.14 | yes, main | yes | characterisations with the étale lifting property, *henselian_smooth_lifting*; arbitrary henselian pair, smooth stack with quasi-affine diagonal; small extensions (Artinian); *hilbert_quot_schemes* |
| 2.3 | SchemeAndStackFoundations Layer 4 (the added §§4.27, 4.28) | units | yes | 4.26 is the last unit on main |
| 2.3 | AlgebraicModuliForArithmeticGeometry §8.4 | yes, main | yes | tangent space at a point over a field, separated finitely presented morphism |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes | Cartesian arrows |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.3, A3.6 and A4.4 | yes | yes | `φ_(L⊗M) = φ_L + φ_M`; `K(L) = ker φ_L`; exterior structure with products and pullbacks, squares of degree-one classes zero in characteristic `2` |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A1 (the added §A1.10) | unit | yes | (J), (2)(a), (2)(b); A1.9 is the last unit on main |
| 2.4 | SchemeAndStackFoundations Layer 4 (the added §§4.27, 4.28) | units | yes | §4.27(a), (b), (c) in 2.4(a) |
| 2.4 | SchemeAndStackFoundations Layer 5 (the added §5.14) | unit | yes | 5.13 is the last unit on main |
| 2.4 | AbelianDualityAndLifting §§1.1, 1.2 and 2.4 | yes | yes | (f) faithfulness; `h¹ = dim`; (existence), (pair), (swap), (polar) among the sixteen, with the polarisation equation in the sign of 2.4(c2) |
| 3.5 | JacobianChallenge §C.2 | yes | yes | the complex over the Noetherian `S` |
| 3.5 | SchemeAndStackFoundations §§0.14 and 2.6 | yes | yes | radicals and smaller ideals; *ample_serre_vanishing* |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | *amplePowersAndFixedTwists*: proper over a Noetherian base, fixed `B`, into some finite projective space over an affine base |
| 3.5 | AdicSpacesPartIV Layer F1 (the added §F1.19) | unit | yes | (b), (c) in the route of (Mod) |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology Layer RD.3 (the added §RD.3.56) | unit | yes | RD.3.55 is the last unit on main; §RD.3.38 is the finitely generated case |
| 3.5 | AbelianDualityAndLifting §§1.1 and 2.4 | yes | yes | dual pairs (b); (existence), (pair) |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes | yes | projectivity |
| 3.7 | SchemeAndStackFoundations §§0.14 and 1.31 | yes | yes | bijection on idempotents for `S = R`; *Stacks.henselian_essSurj* with no Noetherian hypothesis |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6 and A3.6 | yes | yes | relative dimension locally constant; degree `d(s)` with kernel of rank `d(s)²`; representatives étale locally, `M³` relatively very ample, `π_*(M³)` locally free over any base; the pairing on `K(L)` |
| 3.7 | PELModuli §§M1.5, M2.4, M2.8 and M5.2 | yes, main | yes | §M5.2: `A_(g,D,n)` over `ℤ[1/(n d_g)]`, kernel étale locally `(⊕ ℤ/dᵢ)²`, smooth, separated, of finite type, and `A_(0,∅,1)` the base; §M2.8: finite diagonal by §M2.4; §M1.5: liftability identifies `ker λ` with the discriminant group |
| 3.8 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A3.6 | yes | yes | additivity; `Polarization.ofAmple`; `K(L)` of rank `χ(L_s)²` for relatively ample `L` |
| 3.8 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | as in 3.5 |
| 3.9 | AbelianSchemesAndArithmeticModuli §§A2.2 and A4.4 | yes | yes | dual and Poincaré bundle with base change; `R¹π_*O_B` finite locally free with base change |
| 3.9 | SchemeAndStackFoundations §2.6 | yes | yes | *qcoh_higherDirectImages* on an affine base |
| A1.10 (unit) | SchemeAndStackFoundations §§3.8, 4.1, 4.27 and 4.28 | §§3.8, 4.1 on main; §§4.27, 4.28 units | yes | invariant differentials; torsors of lifts; §4.27(c); §4.28(b) |
| A1.10 (unit) | JacobianChallenge §C.2 | yes | yes | upper semicontinuity of `h⁰` |
| A1.10 (unit) | EllipticSurfacesAndUniruledness §0.4 | yes, main | yes | Künneth and products |
| RD.3.56 (unit) | AdicSpacesPartIV §F1.19 | unit | yes | `p` in the Jacobson radical, sums |
| RD.3.56 (unit) | SchemeAndStackFoundations §0.14 | yes | yes | the root criterion among the characterisations, *henselian_smooth_lifting* |

The units of §§1.35, 4.27, 4.28, 5.14 and F1.19 cite only sections of their own roadmap (§§0.3, 0.14, 1.15, 1.31, 2.6, 4.1, 4.2, 4.6, 4.14, 5.4; F1.5), all on main. No unit carries a record line, a gap or a source locator that the README's References do not give.

### Other checks

- Pinned declarations, each opened under the namespace the README writes: `AdicCompletion.flat_of_isNoetherian`, `Module.free_of_finite_type_torsion_free`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `Ideal.iInf_pow_eq_bot_of_isLocalRing`, `Module.Flat.projective_of_finitePresentation` (Mathlib); `AdicCompletion.faithfullyFlat_of_le_jacobson` (in `TauCeti/RingTheory/AdicCompletion/Flat/Basic.lean`; the declaration of the same last name under `TauCeti.Henselization` is another statement and is not the one cited), `RingHom.henselianRing_of_surjective`, `Ideal.henselianRing_radical`, `Ideal.henselianRing_of_le`, `TauCeti.henselianRing_iff_forall_comp_surjective`, `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add`, `TauCeti.Dagger.weakCompletion` with `quotientPowEquiv`, `isHausdorff`, `algHom_ext`, `map`, `isUnit_one_sub_algebraMap_mul`, `algebraMap_mem_jacobson`, `isNoetherianRing`, `faithfullyFlat_piAdicCompletion`, `TauCeti.Dagger.IsWeaklyCompleteFG`, `TauCeti.GroupScheme.mumfordPicardMap`, `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`, `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection`, `TauCeti.AlgebraicGeometry.AbelianScheme` with `baseChange` and `prod`, `TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`, `AlgebraicGeometry.Scheme.Modules.cohomologyBaseModule`.
- Sources: OAI26lib, InfinitesimalLifting/ModelProof.lean: `FiberSep` (line 47), `of_embedding` (line 51, three class arguments), `of_separates` (line 87, four), `lifts_product` (line 109, public), `hensel` (line 129, no class argument), `model_pair` (line 141, five), the instance of `ModelExists` (line 154, public, its field case through `DualTheory.exists_dual`): each as the README's References and Status lines say. Stacks: Lemma 37.12.1 (02HX), part (4) (Stacks line 1869); Descent, Lemma 35.23.29 (02VL); Quot and Hilbert Spaces, Remark 99.7.9 (0CZU): each states what the unit citing it uses.
- Ownership: no roadmap on main or at an open head declares the seven Lean names or states the objects the roadmap owns; the roadmaps that mention weak completeness over a subring, henselian surjections or vector extensions with coordinates are the consumers, which cite this one.
- Dependency check:

      depcheck: 168 roadmaps, 1155 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at 323d26a); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
      sections: 0 finding(s) against 04979471e136 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Policy: no `set_option`, no `lemma`, no sorry'd data, no `True` placeholder, imports by module; no pull-request number, process word or machine path in the README, the Lean file or the units; the pull request changes only the package folder.

Filed text: 17 sections compared (four opening paragraphs, §§1–5, Additions 1–7, the paragraph on the manuscript); departures: none

Each filed statement, status and citation is carried. The additions stand as new sections at the end of the layers of their filed homes; clause (a) of the filed Addition 3 is carried as the citation of AlgebraicModuliForArithmeticGeometry §8.4; the filed citations of the top roadmap's §1(a) and §5(b) and of the second part's §1 follow those texts to §§10.1, 10.6 and §1.1. Beyond the filed text the roadmap states 1.6, 3.7, 3.8 and 3.9, the Tor computation in the route of (BC), and the Lean forms of (H1), 3.8 and 3.9 for the Tau Ceti objects; each was checked above.

Source independence: 9 passages compared with 2 sources (3.5(a), (b), (d), (e), the entry under References and four docstrings of `Suggested.lean` against OAI26lib lines 28–158; the routes of §§1.35, 4.27 and 4.28 against Stacks 02VL, 0CZU and 02HX), none shared beyond standard names; largest share OAI26lib, 38 of 41 locators; contents compared with OAI26lib: independent as far as it could be read (Lean files with an import order and no table of contents; the order of the five filed sections is forced by their `*Needs:*` lines, and 1.6 and 3.7–3.9 are the roadmap's own); one of its 38 cited files could be read.

Research link: the finiteness of `Ш` and the Birch and Swinnerton-Dyer formula for abelian varieties over global function fields, stated in DivisorClassesOnSurfacesOverFiniteFields given named inputs; this roadmap supplies universal vector extensions and lifts of `A × A^∨` to the formal route of OpenAI's library (2026). Rests on the README's Summary and on OAI26lib's ModelProof.lean.

Scope: POSSIBLY OUT OF SCOPE — field: arithmetic geometry, mathematics. (H1), (H2) and the central notions are carried by OAI26lib (GitHub formal library, not refereed), which the maintainers' decision 1 ("Roadmaps whose headline targets…") covers. The Summary's four headlines in general form (1.6, 3.7, 3.8, 3.9) are, by the README's References, not in that library; the README cites no refereed source for them and derives them from supplier sections, whose sources' venues I did not verify. No cited author matches the pull request's author. Three headlines are statable at the pins.

## Not verifiable

- The 37 files of OAI26lib other than InfinitesimalLifting/ModelProof.lean: only that file is in the sources cache. The declaration names and statuses that the References give for 1.1, 1.2, 2.3 and 2.4 agree with the filed text and were not opened.
- Elaboration: no Lean was run in this pass. The types compared are the recorded elaborated signatures of the seven declarations, none of which lost a binder; the supplier unit's declaration was read against the pinned definitions and not elaborated.
- The books and articles behind the supplier sections (Lan, Faltings–Chai, Olsson, Bouthier–Česnavičius, Maculan): not opened; this roadmap cites the sections.
- FunctionFieldLeadingTermsPartIII is not among the checkouts given, so its consumer entry was not checked; the entries for the other consumers were.
- Ownership against open pull requests was checked for those whose files were given; no other was looked for.

## Source issues

- none

## For the human reviewers

- Scope: 1.6, 3.7, 3.8 and 3.9, the Summary's headlines in general form, are not in OAI26lib (README, end of its entry under References) and have no refereed source in the README; their routes rest on AbelianSchemesAndArithmeticModuli §A4.2, PELModuli §M5.2 and SchemeAndStackFoundations §1.31.
- Licence: `sources.toml` records OAI26lib and OAI26TCD as `author-page`; the filed licence field says the repository's Apache-2.0 text has its copyright placeholder unfilled.
- Licence: `SeparatesTorsionOnFibres` and the (H1) theorem of `Suggested.lean` have the statement shape of `FiberSep` and `of_separates` in github.com/openai/math, lean/OAI, InfinitesimalLifting/ModelProof.lean, with other names, binders and carriers.
- Not tested: OAI26lib has the largest share of the locators and one of its 38 cited files could be read; wording and arrangement were compared with that file alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8c2fcf4ef9497ee0844f5c5891ac39d385d1ea34", "job": "RT-AbelianDualityAndLiftingPartII~2a", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x29"} -->
