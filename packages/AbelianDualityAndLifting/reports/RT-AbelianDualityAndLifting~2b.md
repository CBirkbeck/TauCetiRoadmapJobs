<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48261#issuecomment-8147947028 -->
Red team round 2 pass b (claude) of b8eddc1

Verdict: accepted

**Source independence:** 9 passages read side by side with 4 sources (OAI26TCD five, EGA4-4 two, Stacks one, OAI26lib one), and a seven-word comparison of the README, the Lean file and the units with the 7577 cached texts of the two OpenAI sources, EGA4-4 and Stacks: nothing shared beyond titles, formulas (the cocycle identities of §3.6 (a)) and the fourteen-word statement of Proposition 13.2 in the Summary, which can be written in one way; largest share OAI26lib, 98 of 107 locators; contents compared with OAI26lib's folders: the sections draw on several folders each and their order 1.1, 1.2, 2.3, 2.4, 3.5, 3.6, 3.7 is forced by the `*Needs:*` lines: independent. SGA7VII could not be read.

**Research link:** The sections are the duality inputs (dual abelian variety, Verschiebung, Poincaré biextension, extension criteria) of the route to the Birch–Swinnerton-Dyer formula over global function fields in OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), Proposition 13.2, Lemma 13.7, §§13.3–13.4, as formalised in the accompanying library; README Summary and OAI26TCD, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed) and OAI26TCD (preprint, not refereed), which carry every headline. Field: arithmetic geometry (abelian schemes), mathematics. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: lowest rung is Tau Ceti's `AbelianScheme`, `AbelianVariety`, `LineBundleClass`.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). One small correction and two format notes, none blocking. Round 1 had
no finding either; its nine remarks (five small corrections and four format notes, two of them shared by
the two passes) were checked one by one at this head: eight are repaired, one format note was disputed
with a reason that holds, and no repair introduced an error. The full pass was then run again on every
line of `packages/AbelianDualityAndLifting/README.md` (1265 lines), on `Suggested.lean` (13 declarations),
on the eight units under `additions/` with the one added Lean declaration, and on the filed text.

## Round 1, remark by remark

| round-1 remark | status at this head | witness |
|---|---|---|
| pass a C01, pass b C02: §3.7 uses AbelianSchemesAndArithmeticModuli §A1.10 without listing it | repaired | `*Needs:*` of §3.7 now ends "AbelianSchemesAndArithmeticModuli Layer A1 (its section §A1.10, on the isomorphism locus of a homomorphism); AbelianSchemesAndArithmeticModuli Layer A2 (its section §A2.11, on the duality locus)"; Layer 3 Dependencies read "§§A1.10 and A2.11"; the contract reads "for §3.7, and through §A2.11 for §2.4 (comparison)", which agrees with the needs of §2.4 (its route applies §A2.11 only) |
| pass a C02: the route of §3.5 (b′) uses `(F_X^n)^*c = pⁿ·c` with no owner | repaired | route: "for every scheme `X` with `p = 0` and every class `c` on `X`, `(F_X^n)^*c = pⁿ·c` … This is (a) of the section of SchemeAndStackFoundations Layer 0 on Frobenius on line bundles, thickenings and fibres"; the section was opened where it stands today, in the supplier addition of the open pull request that adds RankGapsOnThickCrosses (pull request 7685, there `### 0.35`), and its clause (a) is the canonical isomorphism `F^*L ≅ L^{⊗p^e}` for `F = F_X^e` on a scheme of characteristic `p`. The Tau Ceti lemma named as the affine one-fold case, `CommRing.Pic.mapRingHom_frobenius`, exists in `TauCeti/RingTheory/PicardGroup/Frobenius.lean` and says `mapRingHom (frobenius R p) L = L ^ p`. Needs, Dependencies, scope and both contracts carry the citation |
| pass b C01: the field case of the new §5.6 is already GroupSchemesOverABase §4.10 | repaired | unit: "For `S` the spectrum of a field this is `etale_zsmul_id` of 4.10."; route of §2.3: "over a field, for every smooth commutative group, connected or not, it is `etale_zsmul_id` of GroupSchemesOverABase §4.10". Opened on main: §4.10 reads "For `G` smooth over `k`, connected or not, prove `etale_zsmul_id`: `[n]` is étale", and its Lean form takes `(hn : (n : k) ≠ 0)`, which over a field is invertibility in `Γ(S, O_S)` |
| pass b C03: the sentence assembling `exists_dual` omitted (pair) | repaired | §2.4: "Combined with (existence), (pair) for the biadditivity of the class, (dim) and (universal), this is `exists_dual`"; both docstrings of `Suggested.lean` carry the four labels |
| pass a N01, pass b N02: T2 defined and never used | repaired | Conventions: "Every section of this part has status T1; none has status T2."; the seven Status paragraphs were reread, all T1 |
| pass a N02: `P` used for two classes in the last Check of §2.4 | repaired | "For `A = D = E` and `P` the Poincaré class under the positive self-duality, the Poincaré class transported by `[2]`, `(1 × [2])^*P = 2P`, is biadditive but not universal"; recomputed: `(1 × g)^*(2P) = (1 × [2]g)^*P = P` forces `[2] ∘ g = 1`, impossible as `deg [2] = 4` |
| pass b N01: the new supplier sections are cited in two forms | disputed, and the reason holds | the plain id of a section that is not on main is refused by the section check until the units are in their suppliers; the layer form carries the exact id in words and resolves (section check below: 0 findings). Not raised again |
| pass a, question on the locator of SGA 7 I, Exposé VII | unchanged, settled | the manifest records SGA7VII as uncertified; it is cited by its Exposé only |

## C01 — §1.1 (e) states `([n], [n])` adjoint for every integer `n` and its Status says the clause is proved in the formal library, which has it for natural `n` only

A reader who takes the Status paragraph of §1.1 at its word ("(a2) and (c)–(g) are proved in the
collection's Lean development with no class argument, except the last clause of (e)") will look for the
integer form in the library and find the natural one: the lemma `adj_n` of
AbelianVarieties/PairAdj.lean takes `(n : ℕ)` (OAI26lib, that file, cached line 52), and the filed text
(§1 (e), board issue 45396) says "`n ∈ ℕ`". The integer statement is true (for `n < 0` compose with
`([−1], [−1])`, which is adjoint by `P(−x, y) = −P(x, y) = P(x, −y)` of (c)), and the filed form is its
case `n ≥ 0`, so nothing stated is wrong. §2.4 already handles the same situation with one sentence ("The
formal library takes `n` natural in (torsion), (split) and (multiplication); those forms are the cases
`n > 0`"). The same half-sentence in (e), for instance "the formal library's form is the case `n ≥ 0`",
would make the Status exact.

## N01 — In Downstream consumers, the entry for TransferToTheTorus reads as if §§2.4 and 3.7 were sections of SchemeAndStackFoundations

"§§1.1 (a), 1.1 (g) with SchemeAndStackFoundations §3.15, 2.4 and 3.7" puts this roadmap's own §§2.4 and
3.7 after another roadmap's name; SchemeAndStackFoundations has sections 2.4 and 3.7 of its own. Would
read "§§1.1 (a) and (g), 2.4 and 3.7, with SchemeAndStackFoundations §3.15". The line is not a `*Needs:*`
line or a Dependencies paragraph, so no supplier edge is concerned.

## N02 — A Check could show why every statement on `IsUniversalPairing` carries the biadditivity of `P`

The README says that universality "for a biadditive class is duality", and all six Lean statements that
use `IsUniversalPairing` do carry `IsBiadditive P` (or derive it for the base-changed class), so nothing
is wrong; but no Check shows the hypothesis at work. An instance: for an abelian variety `A` with dual
`(A^∨, P₀)` and an elliptic curve `E`, on `D = A^∨ × E` the class `P = (1 × pr₁)^*P₀ + pr_E^*O(0)` is
universal and not biadditive. Indeed a biadditive `Q` on `A × B` is `(1 × h)^*P₀` for one `h`, and
`(1 × (g₁, g₂))^*P = (1 × g₁)^*P₀ + pr_B^*g₂^*O(0)` equals `Q` exactly when `g₁ = h` and `g₂^*O(0) = 0`
(restrict to `{0} × B`), that is `g₂ = 0`, a nonzero `g₂` being surjective with `g₂^*O(0)` the class of
the nonzero effective divisor `ker g₂`. So `g = (h, 0)` is the only solution, while `P` restricted to
`{0} × D` is `pr_E^*O(0) ≠ 0` and `dim D = dim A + 1`. Offered as a Check of §2.4 beside "Biadditivity is
needed in (universal)".

## The pass: `Suggested.lean` declarations

No `variable` and no `include` in the file: each hypothesis is a binder of its own declaration. The
elaborated types supplied with the review were compared with the README statements (13 of 13 agree; none
lost a binder). No Lean was run in this pass.

| declaration | section; context | instances tried, values on each side | result |
|---|---|---|---|
| `IsBiadditive` (def) | 1.1 (b); `{S} {G H : Over S} [GrpObj G] [GrpObj H]` | `P = 0`: `1 = 1·1` twice. `E × E`, `P = pr₁^*O(0)`: second identity along `(x, 0, 0)` reads `x^*O(0) = 2·x^*O(0)`, false. Poincaré class: both hold (square). Morphisms: `μ[G] ▷ H`, `fst G G ▷ H`, `snd G G ▷ H` are `m × 1`, `p₁₃`, `p₂₃`; `G ◁ μ[H]`, `G ◁ fst H H`, `G ◁ snd H H` are `1 × m`, `p₁₂`, `p₁₃` | matches 1.1 (b) |
| `pairingBaseChange` (def) | 1.1 (b); `u : T ⟶ S`, `G H : Over S` | `u = 𝟙`: pullback along an isomorphism. Source `(G_T ⊗ H_T).left`, target `(G ⊗ H).left`, components the two counits: the map `G_T ×_T H_T → G ×_S H` | real body, matches |
| `fibreAt` (abbrev) | Conventions | `S = Spec k`, `v = 𝟙`: `A`. `v = S.fromSpecResidueField s`: `A_s` | real body |
| `finrank_cohomology_one_eq_dim` | 1.2 | `Spec k`: `0 = 0`. `E`: `1 = 1`. `E₁ × E₂`: `1 + 1 = 2`. `E × α_p` (not an `AbelianVariety`): `1·p + 1·0 = p ≠ 1`. `𝔾_a`: `0 ≠ 1`. `Module k` on cohomology is the action through `k → Γ(A, ⊤)` (`cohomologyBaseModule`); `A.dim : WithBot ℕ∞` | true |
| `IsUniversalPairing` (def) | 2.4 | `A = D = Spec k`, `P = 0`: `Q = 2Q` gives `Q = 0`, one `g`. `A = D = E`, `2P₀`: `Q = P₀` needs `[2]g = 1`, none. `P₀`: holds. Non-biadditive universal class: N02 above | determines duality for biadditive `P` only, as the docstring and README say |
| `exists_dual` | 2.4 | `Spec k`: `D = Spec k`, `P = 0`, `0 = 0`. `E`: `D = E`, `1 = 1` | true |
| `isUniversalPairing_swap` | 2.4 (swap); `hP` | `A = D = Spec k`: `0`. `E`, `P₀`: `P₀^t` is the Poincaré class of `E^∨` under biduality. `hP` is a hypothesis, as it has to be: universality alone is not duality (N02) | true |
| `exists_polarisation` | 2.4 (polar); `hP` | `E`, `L = O(0)`: `f(a) = O([−a] − [0])`; `−f` gives the equation for `−L` (degree `−1`). `L = 0`: `f = 0`. Base term `π^*e^*L` lies in `Pic(Spec k) = 0` | true |
| `isUniversalPairing_of_baseChange` | 2.4 (descent); `hP`, `[Algebra k K]` | `K = k`: identity. `2P₀` over `k`: not universal over `K` either (`[2]g = 1` has no solution over `K`), hypothesis fails as it must. `P_K` is biadditive from `hP`, so `hK` is duality over `K` | true |
| `exists_verschiebung_adjunction` | 3.5 (b′); `[Fact p.Prime]`, `hS`, two `IsCommMonObj`, `hP` | `n = 0`: `V = F⁻¹`, both sides `P`. `E`, `P₀`, `n = 1`: along `1 × F`, left `(1 × [p])^*P₀ = p·P₀`, right `(F × F)^*P₀′ = F_abs^*P₀ = p·P₀`. `S = ∅`: vacuous. `V` unique as `F` is an fppf epimorphism | true |
| `exists_verschiebung_isogeny` | 3.5 (c′); `[SmoothOfRelativeDimension g _]` | `g = 0`: rank `1`. `n = 0`: `p⁰ = 1`. `E`, `n = 1`: `p²/p = p`. General: `p^(2ng)/p^(ng) = p^(ng)` | true |
| `IsDualPair` (def) | 1.1 (b) | `S = ∅`: every biadditive `P`. `(S, S, 0)`: fibres `Spec K`, universal. `(E, E, 0)` over a field: `Q = P₀` has no `g` (`(1 × g)^*0 = 0 ≠ P₀`) | real body |
| `isClopen_dualityLocus` | 3.7 (b); `hP` | `S = Spec k`: `∅` or `S`. `E/ℤ_(p)`, `P₀` transported by `[p]`: degree `p²` on both fibres, `∅`. Two copies of `Spec ℤ_(p)`: the first copy. `T = ∅`: holds. `x ↦ px` on `𝔾_a/ℤ_(p)`: open, not closed, not an abelian scheme | true |

Padding probe: none of the eight theorems is one tactic or one pinned lemma away (the pins have no dual
abelian variety, no Verschiebung of an abelian scheme and no `h¹` of an abelian variety, searched by
object); each of the five definitions occurs in a stated theorem. Headlines of the Summary: the dual
(five statements), openness of duality, Frobenius and Verschiebung (two statements) are stated; the
extension criteria, (comparison) and the last clause of 1.1 (e) are named in the module docstring with
the carrier each lacks (biextensions and row extensions; the dual abelian scheme), and both carriers are
absent at the pins.

## The pass: README targets, units and Checks

| statement | instances tried, values computed | result |
|---|---|---|
| 1.1 (a1)–(a3) | `Spec k`; `E`; `𝔾_a` (good, not proper); converse of (a1) through smoothness of a geometrically reduced group and JacobianChallenge §E.2 | sound |
| 1.1 (c), (d) | `P(0, y) = 2P(0, y)` gives `0`; `n = −1, 0, 2`; faithful after `(1 × i)^*` for a monomorphism `i`: `iy = iz` gives `y = z` | sound |
| 1.1 (e) | `([2], [2])`: both sides `2P`; kernel: `(f × j)^*Q = (1 × gj)^*P = P(x, 0) = 0`; uniqueness of `f^∨`: an isomorphism of two rigidified bundles rescaled by a unit of `T`; integer `n`: C01 | sound |
| 1.1 (f) | `B = μ_p` (connected, not reduced): `Pic(μ_p) = 0`, `Q` gives a morphism to `Pic⁰`, additive because `g ∘ m` and `g p₁ + g p₂` classify the same class; `(1 × [2])^*P` classifies `[2]`, not injective on `E[2]` | sound |
| 1.1 (g) and Checks | `𝔾_m`: `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε`, `a·(1 + bε) = 1 + abε`; `μ_p`: `(1 + bε)^p = 1`; `[2] + [3]`: `1 + 5bε`; locality: `φ ∈ Hom_R(M, R)` zero in every `R_𝔭` is `0`; no finiteness of `ω_G` needed for the identification | sound |
| 1.2 and Checks | `0 = 0`, `1 = 1`, `2 = 2`; `E × α_p`: `h⁰(α_p) = p`, `h¹ = p > 1`; `𝔾_a`: `0 < 1` | sound |
| 2.3, fourteen clauses | `id`; `[2]` on `E` in characteristic 2 (degree 4, not étale); Frobenius (degree `p`); `E → E × E`, `E × E → E`; `[6]`: `36 = 4·9`; (quasi-inverse): `f g f = [n] f` and `f` epi give `f g = [n]`; count `7 + 1 + 6 = 14` | sound |
| 2.4, sixteen clauses, (characterisation), (comparison) | `Spec k`; `E`, `L = O(0)`: diagonal `[2]^*L − 2L = L + [−1]^*L`, degree `4 − 2 = 2`; cube for `(x, y, −y)` with the base term `0`; `L = O([a])`, `2a ≠ 0`: `[2]^*L = 3L + [−1]^*L ≠ 4L`; (comparison): `P` and `(1 × c_P)^*P₀` differ by a class from `D`, zero because `P(0, y) = 0`; count `2 + 14 = 16` | sound |
| 3.5 (a)–(d), (b′), (c′) and Checks | `n = 0`; `𝔾_m`: `V = 1`; `𝔾_a`: `V = 0 = [p]`; `α_p`: `F = 0 = [p]`; `E`: `p·p = p²`; the cancellation step of (b′): the character lives on `A × ker F_d`, is pulled back from `ker F_d` and is `1` on `{0} × ker F_d` because both sides vanish on the axis | sound |
| 3.6 (a)–(e) and Checks | `n = 1`; `A = D = S` (row extension `𝔾_m`, `𝔽₃^× = {1, 2}`); trivial biextension dual only for `A = D = S`; weight-one functions on the frames of `L` are the linear forms, sections of `L⁻¹`, so the row at `y` is `E_(−y)`; (divide) for `−y` gives `y = n(−z)`; (realize) at `−∂c` | sound |
| 3.7 (a), (b) and Checks | `Spec k`; relative dimension 0 (`P = 0`); `[p]` on `E/ℤ_(p)`: `∅`; two copies: the first; `𝔾_a`: open, not closed | sound |
| §A1.10 (unit) | `id`: `S`; `[n]`, `n ≠ ±1` (`n = 0` included), positive dimension: `∅`; dimension 0: `S`; Nakayama on the augmentation ideal, a finitely generated direct summand; EGA IV 17.9.5 read (both locally of finite presentation, source flat); A1.8 (2) read (connected Dedekind base, smooth source) | sound |
| §A2.11 (unit) | Poincaré: `S`; `P` trivial, positive dimension: `∅`; `λ ∘ [p]`: `∅`; the two rigidifications can be made to agree at `(0, 0)` by a unit of `S` | sound |
| §A2.12 (unit) | trivial biextension; uniqueness by units of `X ×_S X ×_S Y` coming from `S`; `ℤ × ℤ`: `u^(mn)`; `Y = 𝔾_m`: splittings `y ↦ (y^a, y)` | sound |
| §A3.14 (unit) | `id`; `[2]` on `E`: four characters, four bundles; `α_p` over `k[t]/(t²)`: `(1 + th)(1 + th′) = 1 + t(h + h′)`; `M` with `f^*M` trivial has `[n]^*M = 0`, so it is in `Pic⁰` fibrewise | sound |
| §A7.10 (unit) | `n = ±1`; `E[2]`; push-out: `Φ(t, a) = tF(a)` invariant under `(t c(h), a − h)` gives `F(a + h) = c(h)F(a)`; convention of A7.2 read on main ("functions on `G` of weight `χ` … are the sections of `c(χ)`"); `Hom(A, 𝔾_m) = 0` gives `Ext¹_S(A, 𝔾_m) = A^∨(S)` globally | sound |
| §6.19 (unit) | `n = 1`; `V_1 [pⁿ⁻¹] F_1 = [pⁿ]`; `F′ [p] V′ = [pⁿ]`; `𝔾_m`, `𝔾_a`, `α_p`; `pⁿ·pⁿ = p^(2n)` on an elliptic curve | sound |
| §5.6 (unit) | `𝔾_m/ℤ[1/n]`; `𝔾_a/𝔽_p`; `ℤ/2` over `ℤ[1/2]`; `n = 0` invertible only on the empty base; field case against §4.10 | sound |
| §3.15 (unit) | `𝔾_m`; `GL₂`: `(I + εM)(I + εN) = I + ε(M + N)`; `μ_p` | sound |

## Supplier citations

Every id was looked up by its heading in the cited roadmap on main, or at the head of the open pull
request that adds the roadmap (DivisorClassesOnSurfacesOverFiniteFields, pull request 8015, and its
Part II, pull request 8589; both earlier in the merge order). "unit" marks a section this package adds
under `additions/`; its id is the next free one of its layer on main, and no open head read here has it.
Sections whose text was reread in this pass are marked "read"; for the others the heading was matched
and the round-1 reading stands.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1 and 1.2 | yes | yes | §1.2 read: (b) `Represents` on classes in `Pic(X × T)` based at `x`; (c) (i), (ii), (iv), (v) |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.4 | yes | yes | projective morphisms; the statement file's notions |
| 1.1 | AbelianSchemesAndArithmeticModuli §§A0.1, A0.3, A1.2, A2.2 and A2.10 | yes | yes | §A0.3 read: (1) for every `T → S`; (2) rigidified bundles |
| 1.1 | JacobianChallenge §§E.2 and E.4 | yes | yes | |
| 1.1 | FunctorOfPoints §§4.4 and 5.1 | yes | yes | both read: `pointsFunctor_isLocallyRepresentable`; `tangentSpace` with addition through `A[ε₁, ε₂] → A[ε]` |
| 1.1 | SchemeAndStackFoundations Layer 3 (§3.15) | unit | yes | Layer 3 on main; unit read |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3 and 2.4 | yes | yes | §§2.3, 2.4 read: `exists_represents` (smoothness of `D` not asserted, taken from §A2.1); `Lie(D) ≅ H¹(X, O_X)` |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A2.1 and A2.2 | yes | yes | |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A6.1 and A6.3 | yes | yes | |
| 2.3 | GroupSchemesOverABase §4.9 | yes | yes | |
| 2.3 | GroupSchemesOverABase Layer 5 (§5.6) | unit | yes | Layer 5 on main (last unit 5.5); §4.10, named in the route, read |
| 2.3 | ModularCurves §§0.2 and 0.10 | yes | yes | |
| 2.3 | JacobianChallenge §E.7 | yes | yes | |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.2, 2.3, 2.4 and 3.6 | yes | yes | §3.6 read: (b) for finite homomorphisms of proper geometrically connected groups, integer `n ≠ 0` |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A1.1, A1.5, A2.1, A2.2, A2.3, A2.4, A2.5, A2.10, A3.2, A6.5 and A6.16 | yes | yes | |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | unit | yes | unit read |
| 2.4 | JacobianChallenge §§E.1, E.2, E.3 and E.5 | yes | yes | |
| 3.5 | AbelianSchemesAndArithmeticModuli §§A0.3, A2.2, A3.5 and A6.1 | yes | yes | |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A3 (§A3.14) | unit | yes | unit read |
| 3.5 | ShimuraCompactifications §6.18 | yes | yes | read: flat, finitely presented commutative groups; `V` unique for smooth `G` |
| 3.5 | ShimuraCompactifications Layer 6 (§6.19) | unit | yes | unit read |
| 3.5 | HodgeTateAndCanonicalSubgroups §0.27 | yes | yes | read: `V = (F_(A^∨))^∨`, agreement with §6.18, base change; `deg V = p^g` is a Check there |
| 3.5 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | Layer 0 on main; the section only in the supplier addition of pull request 7685 (RankGapsOnThickCrosses, earlier in the merge order), there §0.35 | yes: (a) canonical `F^*L ≅ L^{⊗p^e}` | read at that head; cited by layer and title; that pull request must merge first, as the repair report tells the maintainer |
| 3.6 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2, A2.3, A3.5 and A7.2 | yes | yes | §A7.2 read: sign convention and its Checks |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.12) | unit | yes | unit read |
| 3.6 | AbelianSchemesAndArithmeticModuli Layer A7 (§A7.10) | unit | yes | unit read |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | (c) (v) |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A1 (§A1.10) | unit | yes | unit read |
| 3.7 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.11) | unit | yes | |
| §A1.10 | AbelianSchemesAndArithmeticModuli §§A1.1 and A1.8; SchemeAndStackFoundations §0.9 | yes | yes | §A1.8 read: (2) bijective restriction over a connected Dedekind scheme, extensions of homomorphisms are homomorphisms |
| §A2.11 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.2, A2.2; A1.10 | yes; A1.10 unit | yes | |
| §A2.12 | AbelianSchemesAndArithmeticModuli §§A0.3, A1.1, A1.2, A2.2, A2.3; SchemeAndStackFoundations §1.15 | yes | yes | |
| §A3.14 | AbelianSchemesAndArithmeticModuli §§A0.3, A3.1, A3.5; SchemeAndStackFoundations §§1.1 and 1.15; AlgebraicModuliForArithmeticGeometry §3.1 | yes | yes | |
| §A7.10 | AbelianSchemesAndArithmeticModuli §§A0.3, A3.5, A7.2; SchemeAndStackFoundations §§2.9 and 2.9a | yes | yes | |
| §6.19 | ShimuraCompactifications §6.18 | yes | yes | |
| §5.6 | SchemeAndStackFoundations §§3.8 and 4.1 | yes | yes | |
| §3.15 | SchemeAndStackFoundations §3.8 | yes | yes | |

Sections named outside `*Needs:*` lines (AlgebraicModuliForArithmeticGeometry §7.2,
ResolutionInPositiveCharacteristic §8.1, EllipticSurfacesAndUniruledness §0.4,
DivisorClassesOnSurfacesOverFiniteFields §§10.6 and 10.7, AbelianSchemesAndArithmeticModuli §§A4.4 and
A4.5a, SchemeAndStackFoundations §§1.15, 3.8, 4.1, GroupSchemesOverABase §4.10): each has its heading
where cited.

Ownership against open work, by object, in the sibling checkouts given with the review: the family's
NeronModelsAndHeights is now an open pull request (9780), later in the merge order. It cites this
roadmap in prose only, as planned, and adds to NeronModelsAndSemistableAbelianVarieties a section 1.13
on the Lie bundle `Lie(G/S) = Hom(ω_G, O_S)` of a smooth group scheme, with `ω_G` finite locally free.
The last sentence of the unit §3.15 uses the same bundle and the same local freeness without defining a
new object, and the two additions go to different suppliers with different subjects (cohomology of the
Lie bundle there, dual-number points here), so there is no second owner; when both are on main the later
one can cite the earlier. No open head read here adds any of the eight ids, and none defines
biextensions by `𝔾_m`, the isomorphism or duality locus, or iterated Verschiebung.

Dependency check (output):

    depcheck: 161 roadmaps, 1042 edges, 0 problem(s)

Section check (output):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
    sections: 0 finding(s) against 9ba955ae56d7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 13 of 13 in `Suggested.lean` and the one declaration of
  `additions/isomorphism-locus-open-closed.lean`. No `set_option`, no `lemma` declaration, no sorry'd
  data, no bare `import Mathlib`, six module imports.
- Targets read: 7 sections with all their clauses (14 in §2.3, 16 in §2.4, with (characterisation) and
  (comparison)) and 8 supplier units.
- Checks tested: 71 (README 44, units 27); none false, none vacuous.
- Library declarations: all 68 backticked Mathlib and Tau Ceti names of the README and the units were
  found by a declaration search at the pins, none missing; opened and read in this pass:
  `CommRing.Pic.mapRingHom_frobenius`, `AlgebraicGeometry.Scheme.iterateFrobenius_pullback`,
  `AlgebraicGeometry.Scheme.iterateRelativeFrobeniusCommGrpHom`,
  `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`,
  `AlgebraicGeometry.Scheme.Modules.cohomologyBaseModule`, `TauCeti.AlgebraicGeometry.AbelianVariety.dim`.
  All 13 names of `Suggested.lean` occur in the README.
- Locators verified: 9 of 10. EGA4-4 Corollaire 17.9.5 (EGA4-4 line 3056) and Corollaire 18.12.6
  (line 7398); Stacks Lemma 28.5.10, Tag 054F (Stacks line 269); OAI26TCD Proposition 13.2 (line 3098,
  printed pp. 62–63), §13.2.2 (line 3197, p. 64), Lemma 13.7 (line 3226, p. 65), §13.3.1 (line 3399,
  p. 68), §13.4.1 (line 3501, p. 70), the printed numbers read from the running heads. OAI26lib: the
  file AbelianVarieties/PairAdj.lean opened for C01; the seven specification files were compared in
  round 1 and the text they are compared with is unchanged.
- Sibling citations checked: the 38 rows above (49 distinct section ids on main or at the two open
  heads, by heading; 13 sections reread, and the 8 units) and the 11 sections named outside `*Needs:*` lines.
- Policy: the change is the package folder with its `additions/` and reports; no pull-request number,
  process word, machine path, `gap:` token or "must provide" line in the README, the Lean file or the
  units; no record line on a unit; every target has a locator in the Provenance section.

Filed text: 12 sections compared; departures: none

- The twelve are Scope, Statuses, Instance arguments, Conventions, §§1–7 and The manuscript, with
  Additions 1–8 of filed §1 set against the eight units. The repair of round 1 touched §§3, 4, 5 and 7,
  Addition 6 and the Statuses; in each the filed statements and statuses stand, and what was added (the
  field case of §5.6, the citation for Frobenius on line bundles, (pair) in the assembling sentence, the
  sentence on T2) is true and has its owner. The integer form of filed §1 (e) contains the filed natural
  form (C01). The two rows `corrected: F01` of the earlier reports (Checks of filed §§1 and 6, board
  issue 45396) hold as before.

Source independence: 9 passages read side by side with 4 sources (OAI26TCD five, EGA4-4 two, Stacks one, OAI26lib one), and a seven-word comparison of the README, the Lean file and the units with the 7577 cached texts of the two OpenAI sources, EGA4-4 and Stacks: nothing shared beyond titles, formulas (the cocycle identities of §3.6 (a)) and the fourteen-word statement of Proposition 13.2 in the Summary, which can be written in one way; largest share OAI26lib, 98 of 107 locators; contents compared with OAI26lib's folders: the sections draw on several folders each and their order 1.1, 1.2, 2.3, 2.4, 3.5, 3.6, 3.7 is forced by the `*Needs:*` lines: independent. SGA7VII could not be read.

Research link: The sections are the duality inputs (dual abelian variety, Verschiebung, Poincaré biextension, extension criteria) of the route to the Birch–Swinnerton-Dyer formula over global function fields in OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026 preprint), Proposition 13.2, Lemma 13.7, §§13.3–13.4, as formalised in the accompanying library; README Summary and OAI26TCD, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed) and OAI26TCD (preprint, not refereed), which carry every headline. Field: arithmetic geometry (abelian schemes), mathematics. Personal mathematics: the sources' author is OpenAI, no match with the pull request's author. Fit: lowest rung is Tau Ceti's `AbelianScheme`, `AbelianVariety`, `LineBundleClass`.

## Not verifiable

- SGA7VII (SGA 7 I, Exposé VII): uncertified in the manifest and not read; it is cited for the definition
  of a biextension only, and §A2.12 derives its statements from §§A0.3, A2.2 and A2.3.
- OAI26lib beyond the files read in the two rounds: the routes recorded in the Provenance section, the
  closed terms of the assembly file and the dictionary of §3.6 (a) were not checked against the library;
  the statuses "proved in the collection's Lean development" are carried as filed.
- Elaboration: no Lean was run in this pass; the elaborated types supplied with the review were
  compared with the README, and the supplier file with the appended declaration was not elaborated here.
- The sentence of §1.1 (b) that a dual pair of projective abelian schemes is a dual pair in the formal
  library's sense rests on that library's definition, not opened.
- The section of SchemeAndStackFoundations on Frobenius on line bundles is not on main; it was read at
  the head of the pull request that adds it, and its id there may still change.

## Source issues

- none

## For the human reviewers

- Licence: the clause lists of §2.3 and §2.4 keep the order of the fields of `IsogenyTheory` and
  `DualTheory` of OAI26lib (round 1 counted 14 of 14 and 16 of 16); the library is Apache-2.0 with an
  unfilled copyright placeholder (filed text).
- Licence: `exists_dual` in `Suggested.lean` shares its name with a field of `DualTheory`
  (AbelianVarieties/DualSpec.lean of github.com/openai/math); binders and statement differ.
- Not tested: OAI26lib, the source with the largest share of locators, was compared by seven-word runs
  over its cached files and read in eight files; its other files were not read as mathematics.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b8eddc1305925af0b47a990150dc8128473aa813", "job": "RT-AbelianDualityAndLifting~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
