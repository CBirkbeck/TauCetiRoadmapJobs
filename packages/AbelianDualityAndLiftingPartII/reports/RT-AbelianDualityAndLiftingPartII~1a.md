<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48255#issuecomment-8167090725 -->
Red team round 1 pass a (claude) of 265e022

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (OAI26lib: the header and five docstrings of UVE.lean, two of Separates.lean, two of ModelProof.lean; Stacks: tags 02HX, 02VL, 0CZU; and the docstrings of `Suggested.lean`), none shared beyond standard names; largest share OAI26lib, 38 of 41 locators; it has an import order and no table of contents, and its folders do not map onto the layers: independent.

**Research link:** Sections 1.1–3.5 state the lifting and model inputs of the conditional function-field Birch–Swinnerton-Dyer route of OpenAI's formal library (2026), read in ModelProof.lean, UVE.lean and Separates.lean; 3.7 rests on the lifting theorem for smooth stacks over henselian pairs of Bouthier–Česnavičius (2022), as SchemeAndStackFoundations §1.31 cites it.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal source for H1, H2 and its central carriers. The field is algebraic geometry and arithmetic. Added general forms use classical vector extensions (Maculan, Épijournal de Géométrie Algébrique 8, 2024) and henselian stack lifting (Bouthier–Česnavičius, Annales scientifiques de l’ENS 55, 2022), with native pinned algebraic-geometry foundations.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; four small corrections and five format notes, none blocking. No statement of the README, of
`Suggested.lean` or of the seven supplier units was found false, vacuous or unowned; every cited
supplier section exists at its current text and states what is used; both mechanical checks are clean.

## C01 — The docstring of the (H1) theorem says the formal library proves it, but the library proves the corresponding statement for its own objects

In `packages/AbelianDualityAndLiftingPartII/Suggested.lean`, the docstring of
`exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing` (the sentence before the theorem at
line 107) ends "Proved in the formal library OAI26lib given four named classes". The theorem is typed for
`TauCeti.AlgebraicGeometry.AbelianScheme` and `LineBundleClass` over rings in `Type u`. The library's
lemma (`of_separates`, OAI26lib line 87 of InfinitesimalLifting/ModelProof.lean) is about its own groups
`AGp (Sp S)` with `G.AbVar` and its own `Pic`, over rings in `Type`, and is not exported. The README's
Conventions say that a route reaches the library's objects only through identifications "which no
statement here asserts", so a reader of the docstring alone is told more than the README claims.

Smallest change: "The formal library OAI26lib proves the corresponding statement for its own groups and
line classes, in universe `0`, given four named classes; for the Tau Ceti objects it follows from README
3.8."

## C02 — Section 2.3 uses AlgebraicModuliForArithmeticGeometry §8.4 and its `*Needs:*` line does not list it

In 2.3(c) (README line 414) the tangent space `H⁰(X_s, N)` of the Hilbert scheme is taken from
AlgebraicModuliForArithmeticGeometry §8.4, and the supplier contracts say "§8.4 … recalled in 2.3(c)"
(line 1010). This is how the roadmap carries clause (a) of the filed Addition 3 (the filed text,
section 3, board issue 45397). Neither the `*Needs:*` line of 2.3 (line 437) nor the Layer 2 Dependencies
(line 571) names §8.4, so the edge exists only in prose. The section is there and states the tangent
space as `Hom(I_C, O_C)` (AlgebraicModuliForArithmeticGeometry README, §8.4).

Smallest change: add `AlgebraicModuliForArithmeticGeometry §8.4` to the `*Needs:*` line of 2.3 and to the
sentence on 2.3 in the Layer 2 Dependencies.

## C03 — The Downstream consumers entry for CrystalsAndSyntomicWindows omits 2.3(a), which that roadmap cites

The entry (README line 827) lists 1.1(a)–(d), 1.2(b), (c), (e), 3.5(d) and 3.5(e). At its open head,
CrystalsAndSyntomicWindows cites "AbelianDualityAndLiftingPartII §2.3(a)" three times (its README lines
93, 674 and 697: henselian surjections) and "§§1.2, 2.3 and 3.5" once (line 821). A maintainer who
changes 2.3(a) would not learn from this list that a consumer depends on it.

Smallest change: add "the henselian surjections of 2.3(a)" to that entry.

## C04 — The Status line of 1.1 records "proved in the formal library" only for (v)

The filed status of section 1 (the filed text, section 1, board issue 45397) says that (c), (d) and the
statements of (a) on weak completions and on dagger-finite rings are proved in the formal library with no
class argument. The Status line of 1.1 (README line 200) gives "complete route" for these and says
"proved in the formal library" for (v) alone, which reads as if the others were not. The fact itself is
carried: the References entry for OAI26lib (line 1023) says the library proves the statements of 1.1–3.5
and names the declarations, so this is no departure from the filed text.

Smallest change: in the Status of 1.1 add "(c), (d), (ii) and (iii) are proved in the formal library with
no class argument (References)".

## N01 — Seven supplier units share an id with another open change; the second to merge renumbers its addition and its citations

AbelianSchemesAndArithmeticModuli §A1.10 is also added, with another subject (the isomorphism locus of a
homomorphism), by the open pull request that adds AbelianDualityAndLifting, which this roadmap needs and
which therefore merges first. AdicSpacesPartIV §F1.19 is also added (Čech cochains over dagger-finite
rings) by the pull request of CrystalsAndSyntomicWindowsPartIII. SchemeAndStackFoundations §§4.27 and
5.14 are also added by three open pull requests (connectedness of zero schemes; Jouanolou's device; Segre
classes; dilatations), and §§1.35, 4.27, 4.28, 5.14 by other board packages. I read each colliding
section: none states what this package's units state, so nothing is to be cited instead.

## N02 — The `*Needs:*` lines cite the seven added sections by layer and description, the prose and Dependencies by id

For example 2.4 needs "SchemeAndStackFoundations Layer 5 (its section on the Euler sequence and
first-order motions)" (line 559) while its route and the Dependencies cite `§5.14`. When the ids are final
the `*Needs:*` lines would cite `SchemeAndStackFoundations §5.14` and so on, so that both agree.

## N03 — Bare section signs for another roadmap in the prose of 1.2 and 1.6

"the bijection of §A4.2", "By §A4.2 (naturality, base change)" (lines 291, 293) and "by §A4.4(1)"
(line 342) stand without `AbelianSchemesAndArithmeticModuli`; the name is some lines above.

## N04 — "Merge order" in the README

"each earlier in the merge order" (line 852) and "before this roadmap in the merge order" (line 927)
describe the process; "the named roadmaps" and "the first part of this pair" say the same without it.

## N05 — Remarks in 3.5 point forward to 3.8 and 3.9

3.5(b) says (H1) "follows from 3.8" and 3.5(e) that (Mod) "also follows from 3.9 and 3.5(d)". No route
uses them and no cycle arises (3.8 needs 2.4 and 3.7; 3.9 needs 1.6 and 3.8). They could be marked as
remarks, or moved to 3.8 and 3.9, which already say it.

## Questions for the author

- none

## Verified sound

Counts: 7 declarations of `Suggested.lean` and 1 of the supplier unit read against the README and the
pinned definitions; 9 sections (36 lettered clauses) and 7 supplier units read whole; 20 source locators
verified (17 declarations of OAI26lib in three files, 3 Stacks tags); 56 Checks recomputed (39 in the
README, 17 in the units); about 50 supplier section ids resolved at their current text; about 30 pinned declarations
opened.

### Declarations of `Suggested.lean`

| declaration | context | README | compared | result |
|---|---|---|---|---|
| `translationDifference` | `{S} {G : Over S} [GrpObj G] (L) {X} (x z : X ⟶ G)`; no section variable | Conventions, 2.4(c): `δ_x(z) = (x+z)^*L − x^*L` | `pullback (x*z).left L / pullback x.left L`; group law multiplicative; matches `delta` of the library (Separates.lean) in sign | agrees |
| `SeparatesTorsion` | same binders, `p : ℕ` | 2.4(c) | `p = 0`: `z^0 = 1` always, so it says `K(L) = 0`; `p = 1`: `z = 1`, always true; `E`, `L = O(m·0)`: `T = E[m][p]`, `z` the inclusion, `t_z^*L − L` is a pullback from `T` (seesaw), so the premise holds and `z = 1` forces `E[gcd(m,p)] = 0` | agrees; equivalent to `K(L)[p] = 0` in both directions |
| `SeparatesTorsionOnFibres` | `(G : AbelianScheme S) (P) (p)`; `K : Type u` | 3.5(a) | every residue field of `S : Scheme.{u}` lies in `Type u`; fibre is `G.baseChange a` | agrees |
| `exists_lift_…_of_isPrincipalIdealRing` | `[IsNoetherianRing R] [IsDomain S] [IsPrincipalIdealRing S]`, `π` onto, `[HenselianRing R (ker π)]`, `0 < p`, `(p : S) = 0`, `[IsProjective G.toOver.hom]` | 3.5(b) for the Tau Ceti objects | follows from 3.8 through `R/ker π ≅ S` and "projective gives a relatively ample class"; `S` a field of characteristic `ℓ`, `p = ℓ`: an abelian variety with `K(P)[ℓ] = 0` | true; `IsNoetherianRing R` is the filed hypothesis, not needed by 3.8 (see C01 for the docstring) |
| `exists_lift_of_separatesTorsionOnFibres` | `(I) [HenselianRing R I] [IsNoetherianRing (R ⧸ I)]`, `0 < p`, `(p : R ⧸ I) = 0`, `hG`, `hP` | 3.8 | `R = 0`: empty base, `H` the empty abelian scheme; `p = 1`: forces `R = 0`; `E/𝔽_p`, `P = O(0)`: `L = O((1+pn)·0)`, degree `1 + pn`, unit; `P = O(p·0)`: `K(P)[p] = E[p] ≠ 0`, hypothesis fails | agrees |
| `abelianSchemeOver` | `(B : AbelianScheme S) : B.toScheme.Over S` | 3.9 | no instance of this type exists for `AbelianScheme` at the pin; it feeds `cohomologyBaseModule` | needed, real body |
| `exists_model_of_separatesTorsionOnFibres` | `[HenselianRing R (span {p})]`, `[IsNoetherianRing (R ⧸ span {p})]`, `hfree` over `M : Type u`, `hA`, `hD`, `hP` on `A.prod D` | 3.9 | `R = ℤ_p`, `A = D = E`: `H¹(B, O_B) ≅ ℤ_p²`; `k = 𝔽_p × 𝔽_p`: `hfree` fails (`𝔽_p × 0`); `R = ℤ_p[[x, y]]` admitted | agrees |

None is padding: the three definitions and the instance are what the three theorems need, and the (H1)
theorem, a special case of 3.8, is the filed headline and is not one tactic from it. The headlines not
stated (1.6, (Mod), 3.5(c), 3.7) are named in the module docstring with the missing carrier; I confirmed
that the pinned Tau Ceti has no dual abelian scheme, no polarisation and no vector extension of an
abelian scheme (a search of its `AlgebraicGeometry` folder finds only the Mumford family
`TauCeti.GroupScheme.mumfordPicardMap`).

### The adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, cocycle sign | `X = Spec ℤ`, `t_R = 1` on fields, `φ : ℤ → ℚ` | `c_t = 1 − 0 = 1`; `φ_*(x, 0) = (x, 1) = (x, t_ℚ)`; identity `c_t(x, ψφ) = ψ c_t(x, φ) + c_t(φ_*x, ψ)` expands to equal sides | holds | none |
| 1.1(a) definitions | `p = 0`; `p = 1`; `ℤ` at `2`; `ℤ_(p)` | `⋂ 0ⁿA = 0`, sum `= x₀`, `W = A`; `⋂ 1ⁿA = A`; `0,1,0,1,…` sums to `2/(1−4) = −2/3`; `Σ p^(k²)` irrational | Checks true | none |
| 1.1(a)(iv), (v) | `T ↠` finite ring; `R′ → R′† → R′^` | every `t = s₀ + p t₁ = …` a sum of terms in `s`; composite flat, second map faithfully flat (`AdicCompletion.faithfullyFlat_of_le_jacobson` needs flatness, given by Noetherian `R′†`) | holds | none |
| 1.2(a) torsor `P_c` | fibre over `x ∈ X(R)` | `t ↦ t − c(x, φ)` identifies it with `𝔾_a` over `Spec R` | trivial over affines, as stated | none |
| 1.2(c), Comparison | `A = Spec K`; elliptic curve over `𝔽_p`, zero cocycle | `n = 0`, all `0`; `σ = h` with `ψ = F − a` (`(F − a)` kills the class of `E(C)` since `F e = a e`) is additive, not linear | linearity clause needed, as the Check says; universal ⇔ `Hom(Kⁿ, K) → H¹` bijective | none |
| 1.2(d) (BC) route | `K = [k[t] →t k[t]]`, `i = 0` | `W = k[t]/(t)`, `H⁰(K) = 0`, `H⁰(K ⊗ κ(0)) = k = Tor₁(W, κ(0))`; general: cokernel of `Hⁱ(K) ⊗ M → Hⁱ(K ⊗ M)` is `Tor₁(W, M)` | formula and route correct | none |
| 1.6 iff | `K = 0`; `K = k × k` with dimensions 1, 2; `ℤ_p` | `H¹ = 0` free; `k × k²` not free, no `n`; free | both directions hold | none |
| 2.3(a) iff | `ℤ_(5) → 𝔽_5`, `P = ℤ_(5)[T]/(T²+1)`, `g(T) = 2` | étale (discriminant `−4`), no section (`−1` not a square) | Jacobson condition alone insufficient | none |
| 2.4(a) step (2) | `∧V`, `dim V = 2` | coproduct part of `e₁∧e₂` is `e₁⊗e₂ − e₂⊗e₁ ≠ 0`; in general `e_I ↦ Σ ± e_i ⊗ e_(I∖i)` with disjoint supports | injective in every characteristic | none |
| 2.4(c), (c1), (c2) | `E`, `L = H = O(0)`, `p = char`; `p = 2`, twist by `H` | `K(O((p+1)·0))[p] = E[gcd(p, p+1)] = 0`; `K(O(2·0))[2] = E[2] ≠ 0`; (c1): `δ_x(z) − δ_0(z) = P(a, z₂) + P(z₁, d)` | hold | none |
| 2.4(d1), (d2) | plane cubic, `char ≠ 3`; `p = 0` | `H⁰(i^*T) → H¹(O) → H¹(L)³ = 0`, `β` bijective on lines; `∂¹ ∘ H¹(di)` onto and `∂¹` injective give `H¹(di)` onto | hold | none |
| 3.5(b), (e) | `p = 6`, `S = 𝔽₂[t]`; fields of `Model` | `K[6] = 0 ⇔ K[2] = K[3] = 0`; the twelve fields equal those of the library's `Model` (ModelProof.lean, the anonymous constructor in `model_pair`) | hold | none |
| 3.5(d), §RD.3.56 | `n = 1`, `f = T(T−1) + p b₀ + p b₁T` | `f = p[(b₀+b₁) + (1 + p b₁)U + pU²]`, `u₀ = −c`, `u₁ = dc − c²` of degree `2 ≤ 3`; bound `deg u_(m+1) ≤ 1 + (n+1)m + (n+1)` | linear growth, root in `1 + pA` | none |
| 3.7 | `g = 0`; `y² = x³ + x`, `y² = x³ + x + 5` over `ℤ_5` | `Δ = −64`, `−16·679` (`679 = 7·97`), units at `5`; `j = 1728`, `6912/679` | existence only, lifts not unique | none |
| 3.8 step (3) | `K` of rank `N = ℓᵃm`, `K[ℓ] = 0` | `K = K[m]`, `Lie K = 0`, étale of order `N` killed by `m`, so `ℓ ∤ N` | degree invertible on every fibre | none |
| 3.9 | `M` finite projective over `R`, `M/pM` free | lifted basis `Rⁿ → M` onto (Nakayama, `p` in the radical), split, kernel `Q = pQ = 0` | `H¹(B, O_B)` free | none |
| §A1.10 (I), (1), (2) | `Spec k → Spec k[ε]`; shifted law `u + v + c` | not flat, not an isomorphism; unit `−c`, both associativity composites `u + v + w + 2c`; `ε ∘ pr₁ = ε ∘ pr₂` by (1) over `T = X` along the diagonal | hold | none |
| §4.27, §4.28 | point of `𝔸¹` over `k[ε]`; `U = Y_A`; point of `ℙ¹` | lifts `(x − aε)`, torsor under `k`; `N = 0`; `H¹ = 0`, smooth | hold; §4.28(a) is the Stacks criterion with the residue field fixed | none |
| §5.14 | `ℙ¹`, `[1 : x]`; `ι` a point | `(s₀, s₁) ↦ (s₁ − x s₀) ∂/∂x`, kernel `(1, x)`; `O_X ≅ L` | hold | none |
| §F1.19(a), (c) | kernel of `W → A/pⁿA`; `p = 0` in (c) | `w = pⁿ(a + Σ pʲ x_(j+n))`, shifted sequence of linear growth for `s′ =` products of `≤ n+1` elements of `s`; `0` regular only in the zero ring, vacuous | hold | none |
| §1.35 | `μ_p` in characteristic `p` | `sᵖ − 1 = (s − 1)ᵖ`, not smooth | smoothness of `G` needed | none |

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, open head | yes | points, line classes, cohomology, Lie algebra, the paragraph on the library's objects |
| 1.1 | AdicSpacesPartIV §F1.5 | yes, main | yes | `S†` over a complete discrete valuation ring, presentation, universal property |
| 1.1 | AdicSpacesPartIV Layer F1 (the added §F1.19) | unit of this package | yes | (a) quotients, extension, units; (b) `B† = (B ⊗ ℤ_p)†`, Noetherian; (c) domain and free modules |
| 1.1 | AbelianDualityAndLifting §1.1 | yes, open head | yes | commutative groups over a base and their points |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | `H¹(X, O_X)` |
| 1.2 | JacobianChallenge §C.2 | yes, main | yes | complex of finite projectives, Grauert on a reduced base; proper, locally Noetherian base |
| 1.2 | SchemeAndStackFoundations §§1.15, 2.3, 2.6, 2.9 and 2.10 | yes, main | yes | torsors, `H¹` as torsor classes, vanishing on affines, `𝔾_a`, `quasiCoherent_topology_comparison` |
| 1.2 | SchemeAndStackFoundations Layer 1 (the added §1.35) | unit of this package | yes | torsor under a smooth group is smooth |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.3, A2.1, A4.2 and A4.4 | yes, main | yes | universal functions; `ω_A` of rank `g`; dual of the same dimension; `Hom(ω_(A^∨), F) ≅ Ext¹(A, V(F))`, `Lie(A^∨) ≅ R¹π_*O_A`; local freeness and base change |
| 1.2 | AbelianDualityAndLifting §§1.1 and 1.2 | yes | yes | abelian schemes of the library; the lower bound (b) |
| 1.6 | AbelianSchemesAndArithmeticModuli §§A1.3, A2.1, A4.2 and A4.4 | yes | yes | as above |
| 1.6 | SchemeAndStackFoundations Layer 1 (the added §1.35) | unit | yes | smoothness of `E` |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes, open head | yes | projective morphism defined there |
| 2.3 | SchemeAndStackFoundations §§0.14, 1.31, 4.2 and 4.14 | yes | yes | characterisations and `henselian_smooth_lifting`; `Stacks.henselian_essSurj`; small extensions; Hilbert schemes over a Noetherian base |
| 2.3 | SchemeAndStackFoundations Layer 4 (the added §§4.27, 4.28) | units | yes | obstruction; smoothness at a point and lifting over a Noetherian henselian pair |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes | Cartesian arrows (its Conventions and §1.1) |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.3, A3.6 and A4.4 | yes | yes | `φ_(L⊗M) = φ_L + φ_M`; `K(L) = ker φ_L`; exterior structure with products and pullbacks |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A1 (the added §A1.10) | unit | yes | (J), (2)(a), (2)(b) Artinian and henselian cases |
| 2.4 | SchemeAndStackFoundations Layer 4 (the added §§4.27, 4.28) | units | yes | (a), (b), (c) of §4.27 |
| 2.4 | SchemeAndStackFoundations Layer 5 (the added §5.14) | unit | yes | Euler sequence, first-order motion |
| 2.4 | AbelianDualityAndLifting §§1.1, 1.2 and 2.4 | yes | yes | faithful duality (f); `h¹ = dim`; (existence), (pair), (swap), (polar) among sixteen |
| 3.5 | JacobianChallenge §C.2 | yes | yes | the complex over the Noetherian `S` |
| 3.5 | SchemeAndStackFoundations §§0.14 and 2.6 | yes | yes | permanence under radicals and smaller ideals; `ample_serre_vanishing` |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, main | yes | `amplePowersAndFixedTwists`: proper over a Noetherian base, fixed twist |
| 3.5 | AdicSpacesPartIV Layer F1 (the added §F1.19) | unit | yes | (b), (c) in the route of (Mod) |
| 3.5 | PadicDifferentialEquationsAndRigidCohomology Layer RD.3 (the added §RD.3.56) | unit | yes | `(A, pA)` henselian for every `p ∈ ℕ` |
| 3.5 | AbelianDualityAndLifting §§1.1 and 2.4 | yes | yes | dual pairs (b); (existence), (pair) |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes | yes | projectivity |
| 3.7 | SchemeAndStackFoundations §§0.14 and 1.31 | yes | yes | idempotents lift; arbitrary henselian pair, smooth stack with quasi-affine diagonal |
| 3.7 | AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6 and A3.6 | yes | yes | locally constant dimension and degree, kernel of rank `d²`; representatives étale locally, `M³` very ample, `π_*(M³)` locally free; commutator pairing |
| 3.7 | PELModuli §§M1.5, M2.4, M2.8 and M5.2 | yes, main | yes | `A_(g,D,n)` over `ℤ[1/(n d_g)]` smooth, separated, of finite type; finite diagonal in §M2.8; liftability at `n = 1` is the type of the kernel |
| 3.8 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and A3.6 | yes | yes | additivity; `Polarization.ofAmple`; rank `χ(L_s)²` in §A3.6(3) |
| 3.8 | AlgebraicModuliForArithmeticGeometry §1.4 | yes | yes | as in 3.5 |
| 3.9 | AbelianSchemesAndArithmeticModuli §§A2.2 and A4.4 | yes | yes | dual and Poincaré bundle; `R¹π_*O_B` finite locally free |
| 3.9 | SchemeAndStackFoundations §2.6 | yes | yes | `qcoh_higherDirectImages` on an affine base |
| A1.10 (unit) | SchemeAndStackFoundations §§3.8, 4.1, 4.27 and 4.28 | yes (two are units) | yes | invariant differentials; torsors of lifts |
| A1.10 (unit) | JacobianChallenge §C.2 | yes | yes | semicontinuity of `h⁰` |
| A1.10 (unit) | EllipticSurfacesAndUniruledness §0.4 | yes, main | yes | coherent Künneth over a field |
| RD.3.56 (unit) | AdicSpacesPartIV §F1.19 | unit | yes | units `1 − pa`, sums |
| RD.3.56 (unit) | SchemeAndStackFoundations §0.14 | yes | yes | the root criterion, item (5) |

The units of §§1.35, 4.27, 4.28, 5.14 and F1.19 cite only sections of their own roadmap (§§0.3, 0.14,
1.15, 1.31, 2.6, 4.1, 4.2, 4.6, 4.14, 5.4; F1.5), all present. No supplier of a unit needs the roadmap
the unit is added to: EllipticSurfacesAndUniruledness and JacobianChallenge have no `*Needs:*` citation
of AbelianSchemesAndArithmeticModuli, and AdicSpacesPartIV none of
PadicDifferentialEquationsAndRigidCohomology.

### Other checks

- Pinned declarations: every Mathlib and Tau Ceti name of the README and of the units exists at the pin
  under the namespace written (for instance `AdicCompletion.faithfullyFlat_of_le_jacobson`,
  `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add`,
  `TauCeti.Dagger.weakCompletion.quotientPowEquiv`, `Module.Flat.projective_of_finitePresentation`,
  `Ideal.iInf_pow_eq_bot_of_isLocalRing`). `TauCeti.Dagger.weakCompletion` is a subalgebra of the
  `π`-adic completion for a finitely generated algebra over any ring, as the Comparison of 1.1 says;
  `TauCeti.AlgebraicGeometry.IsProjective` is a closed immersion into the projective bundle of a
  finite-type module, which over an affine base is a closed immersion into some `ℙ^N`, as the module
  docstring says.
- Ownership: no roadmap on main or at an open head declares `SeparatesTorsion`,
  `translationDifference`, `abelianSchemeOver`, the three theorems or
  `AbelianScheme.eq_of_restrict_jacobson`; "linear growth over", "dagger-finite" and "henselian surjection"
  occur elsewhere only in the consumers, which cite this roadmap. The algebraic Euler sequence, the
  embedded obstruction, pointwise smoothness of Hilbert schemes and smoothness of torsors are stated in
  no roadmap on main in the generality of the units (the mentions found are worked examples on `ℙ¹` or
  `ℙ^N_ℂ`, and a topological statement).
- Dependency check:

      depcheck: 168 roadmaps, 1155 edges, 0 problem(s)

- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at 323d26a); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
      sections: 0 finding(s) against 92e95fa74505 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Policy: no `set_option`, no `lemma`, no sorry'd data, imports by module, every Lean name in the README
  and every backticked name of the roadmap declared; the pull request changes only the package folder.

Filed text: 5 sections compared (with the two headlines and the seven additions); departures: none

The additions stand as new sections (§§A1.10, 1.35, 4.27, 4.28, 5.14, F1.19, RD.3.56) where the filed text
attaches them to §§A1.2, 1.15, 4.6, 4.14, 5.4, F1.5 and RD.3.38; clause (a) of the filed Addition 3 is
carried as the citation of AlgebraicModuliForArithmeticGeometry §8.4 (C02); in the route of (H1) "very
ample relative to `G → Spec R`" became "relative to `G → Spec S`", both giving the closed immersion
into `ℙ^ι_R` that the library's `of_separates` uses (OAI26lib line 95).

Source independence: 14 passages compared with 2 sources (OAI26lib: the header and five docstrings of UVE.lean, two of Separates.lean, two of ModelProof.lean; Stacks: tags 02HX, 02VL, 0CZU; and the docstrings of `Suggested.lean`), none shared beyond standard names; largest share OAI26lib, 38 of 41 locators; it has an import order and no table of contents, and its folders do not map onto the layers: independent.

Research link: Sections 1.1–3.5 state the lifting and model inputs of the conditional function-field Birch–Swinnerton-Dyer route of OpenAI's formal library (2026), read in ModelProof.lean, UVE.lean and Separates.lean; 3.7 rests on the lifting theorem for smooth stacks over henselian pairs of Bouthier–Česnavičius (2022), as SchemeAndStackFoundations §1.31 cites it.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal source for H1, H2 and its central carriers. The field is algebraic geometry and arithmetic. Added general forms use classical vector extensions (Maculan, Épijournal de Géométrie Algébrique 8, 2024) and henselian stack lifting (Bouthier–Česnavičius, Annales scientifiques de l’ENS 55, 2022), with native pinned algebraic-geometry foundations.

## Not verifiable

- The other 35 files of OAI26lib named under References: I read ModelProof.lean, UVE.lean and
  Separates.lean at the recorded commit; the remaining names (weak completion, Hilbert, Criterion,
  Direction, Euler, the assembly file's closed terms) were not opened.
- Elaboration: no Lean was run in this pass. The types compared are the recorded elaborated signatures
  of the seven declarations; that the supplier declaration elaborates at the end of
  AbelianSchemesAndArithmeticModuli's `Suggested.lean` I checked only by reading (its `open` lines at
  file level stay in scope after the namespace closes, and the universe is bound in the name).
- The `Scope:` line is carried from the earlier reviews as it stands; I did not open the two journals.
- FunctionFieldLeadingTermsPartIII is a board package whose README is not in this checkout, so the
  consumer entry for it was not checked; the entries for AbelianDualityOnToriPartII,
  FunctionFieldLeadingTermsPartIV and CrystalsAndSyntomicWindows were (C03).
- The book locators inside the supplier sections (Lan, Faltings–Chai, Bouthier–Česnavičius) were not
  opened; this roadmap cites the sections, not the books.

## Source issues

- none

## For the human reviewers

- Four headline targets (1.6, 3.7, 3.8, 3.9) are in no cited source: README, References, "Sections 1.6 and 3.7–3.9 are not in the library". Each is derived from supplier sections only.
- Licence: sources.toml records OAI26lib and OAI26TCD as `author-page`; the filed licence field says the repository's Apache-2.0 text has its copyright placeholder unfilled.
- `SeparatesTorsion` (Suggested.lean line 84) has the quantifier structure of `Separates` in github.com/openai/math, lean/OAI, InfinitesimalLifting/Separates.lean; names and binders differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "265e0229fd21f5d201c86c9cd589c384325976ed", "job": "RT-AbelianDualityAndLiftingPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
