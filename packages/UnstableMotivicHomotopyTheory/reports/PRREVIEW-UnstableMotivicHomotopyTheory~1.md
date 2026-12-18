# Review of UnstableMotivicHomotopyTheory (pull request #7211 at 30b2650)
**Verdict:** needs changes

**Summary.** Changes are needed. The statements I checked against Morel–Voevodsky, Haesemeyer–Weibel and Voevodsky's papers hold, but three mathematical findings remain. The cohomology of `ℙ^∞` and of the lens spaces in §5.4 rests on a Milnor-sequence step that no section states. Two Checks are false: the one in §5.2 about `S¹_t`-suspension, and the one in §2.1 over `𝔽₂`. There are also four supply findings: left Bousfield localization is planned again although ModelCategoryTheory assigns it to its Part BousfieldLocalization; ownership of the motivic spaces, spheres, Thom spaces, Grassmannians and rigid schemes is not settled with MotivicHomotopyAndCobordismDictionary; §0.1 asks for a mapping space that Mathlib already declares; and a SchemeAndStackFoundations section is cited for a statement it does not make. There are five small corrections and three format notes, and nothing is left for a human to decide.

## R01 (P2) — The `ℙ^∞` formula of §5.4 target 2, and through it the lens-space cohomology of target 8, needs the Milnor sequence for a sequential colimit, and no section or supplier states it

`ℙ^∞` and `B_gm μ_ℓ` are colimits, so the projective bundle theorem for each `ℙ^m` does not give "Consequently `H^{*,*}(ℙ^∞ × X) = H^{*,*}(X)[[σ]]`" (target 2, line 1331). It also does not give the sequence of target 8 for `O(−ℓ)` on `ℙ^∞` (lines 1365–1368), the third Check (lines 1380–1383), or the Examples line (1388). MotivicSteenrodOperations builds its reduced powers on exactly these groups.

Passing to the colimit needs the exact sequence `0 → lim¹ H̃^{p−1,q}(X_m) → H̃^{p,q}(colim X_m) → lim H̃^{p,q}(X_m) → 0` together with the vanishing of `lim¹`. The README states neither. A search for `lim¹`, Milnor, telescope or Mittag-Leffler finds nothing, and §5.3 target 1 gives only cofibre sequences, Mayer–Vietoris and wedges. A supplier does not provide it either: MotivesAndAlgebraicCycles §4.12 is about projective space of finite dimension.

The smallest repair is a target in §5.3 stating the Milnor sequence for a sequence of monomorphisms of pointed simplicial presheaves (`Map(colim X_m, K)` is the limit of a tower of Kan fibrations). It should add that `lim¹` vanishes when the restriction maps are surjective, which target 2 gives for `ℙ^m ⊂ ℙ^{m+1}`. Then cite it in §5.4 targets 2 and 8.

## R02 (P2) — The third Check of §5.2 says `H^{p,q}` with `p < q` is reached by `S¹_t`-suspension, but `S¹_t`-suspension never changes `p − q`

The Check (lines 1270–1272) reads: "`H^{p,q}` for `p < q` is seen only after `S¹_t`-suspension, as `H̃^{p+n,q+n}(S^n_t ∧ X_+)` with `n ≥ q − p`". By the Conventions (line 61), `S¹_t` shifts `(p, q)` by `(1, 1)`. So `(p + n) − (q + n) = p − q < 0` for every `n`, and the group never enters the range `p ≥ q` of target 1.

`S¹_s` does what is wanted. Write "after `S¹_s`-suspension, as `H̃^{p+n,q}(S^n_s ∧ X_+)` with `n ≥ q − p`", which is §5.3 target 3's first isomorphism.

## R03 (P2) — The second Check of §2.1 argues that `𝔾_m` is not `𝔸¹`-contractible because `O(S)^×` is not a point, which is false over `𝔽₂`

The Check (lines 749–750) reads: "by target 6, `Hom_{H(S)}(S, 𝔾_m) = O(S)^×`, which is not a point". For the non-zero reduced base `S = Spec 𝔽₂`, `O(S)^× = {1}` is a point. The conclusion is true, but the stated reason fails.

Test on `𝔾_m` instead: by target 6, `Hom_{H(S)}(𝔾_m, 𝔾_m) = O(𝔾_{m,S})^×`, which contains the distinct elements `1` and `t`. The first Check of §2.3 (lines 829–831) uses the same test at `Spec k`. It distinguishes `S¹_t` from `S¹_s` only when `k^× ≠ 1`, and the same change repairs it.

## R04 (P2) — §0.5 plans left Bousfield localization again, although ModelCategoryTheory assigns it to Part BousfieldLocalization, which states it at a generality covering these three model categories

ModelCategories on main says in its scope section (README line 861): "Not in this roadmap: … left Bousfield localization (Part BousfieldLocalization)". Part BousfieldLocalization is a new folder in the open pull request #5440, at `TauCetiRoadmap/ModelCategoryTheory/BousfieldLocalization/README.md`. It states:

- in §2.1.1 (line 135), the localization of a left proper combinatorial simplicial model category at a small set of cofibrations: same cofibrations, local equivalences as weak equivalences, fibrant objects the fibrant local objects, and the result combinatorial, simplicial and left proper. Its proof route is the same as this roadmap's (HTT A.3.7.3 and Smith's theorem);
- in §1.1.1 and §1.1.3, local equivalences between local objects and the lifting criterion;
- in §2.2.1, the universal property;
- in §2.2.3, the homotopy category.

§0.5 targets 1–4 and 7 (lines 366–429 and 447–449) state the same things for `sPSh(C)`, `sPSh•(C)` and `s·rad(C)`. That makes two owners of one theorem.

The repair is to cite Part BousfieldLocalization §§1.1.1, 1.1.3, 2.1.1, 2.2.1 and 2.2.3 for targets 1–4 and 7. Keep here what is special to these categories: the hypotheses are verified in §0.1 targets 3–5 and §0.3 targets 7–8, and targets 5 and 6 stay. The merge-order paragraph should name the dependency on that pull request.

## R05 (P2) — Ownership of the motivic spaces and of their spheres, Thom spaces, Grassmannians, homotopy sheaves and rigid schemes is not settled with MotivicHomotopyAndCobordismDictionary

MotivicHomotopyAndCobordismDictionary is an open pull request (#6633) that comes earlier in the merge order. Its `TauCetiRoadmap/MotivicHomotopyAndCobordismDictionary/README.md` defines `H(S)` and `H•(S)` with smash product and base change (§§3.2–3.3), and proves:

- `(ℙ¹, ∞) ≃ T`, `𝔸ⁿ ∖ 0 ≃ S^{2n−1,n}` and `𝔸ⁿ/(𝔸ⁿ ∖ 0) ≃ T^{∧n}` (§4.1, line 685);
- `Th(V ⊞ W) ≃ Th(V) ∧ Th(W)`, `Th(O^n) ≃ T^{∧n} ∧ X₊` and the projective model of `Th` (§4.2, line 716);
- `Gr(n, ∞)` and `ℙ^∞` as colimits (§4.3, line 743);
- the `𝔸¹`-homotopy sheaves (§5.1);
- that `𝔸¹`-rigid schemes are local, with `𝔾_m` rigid (§5.2, line 850).

Its §3.2 Check (line 634) names SchemeKTheoryOperations §6.9 as the owner of the model-categorical `H•(S)`, and this pull request now points that section here.

This roadmap states the same results in §2.1 target 6, §2.2 target 5, §2.3 target 5, §2.4, §3.1 targets 2–3 and §4.3 targets 1–2. Its scope section (lines 1408–1435) does not name that roadmap.

The repair is a scope paragraph with these points:

- MotivicHomotopyAndCobordismDictionary owns the ∞-categorical motivic spaces and its Layers 4–5.
- This roadmap owns the model-categorical construction and the homotopy categories it gives.
- For the statements both make, either cite that roadmap's sections or say that these are the model-categorical forms which its §3.2 Check compares through Robalo's theorem.

## R06 (P2) — SchemeAndStackFoundations §5.13, cited for `𝔸¹`-homotopy invariance of vector bundles and their torsors, states homotopy invariance of Chow groups

SchemeAndStackFoundations §5.13 on main (README line 10017) owns `chow_affine_bundle`, the isomorphism `CH_k(X) ≅ CH_{k+r}(E)`. This roadmap cites it for something else:

- in the *Needs:* of §2.1 (line 743) and of §4.3 (lines 1151–1152);
- in the Layer 2 Dependencies ("homotopy invariance of vector bundle torsors", line 886);
- in the supplier contract (line 1486).

§2.1 target 5 actually uses two things. One is the total space of a vector bundle with its scalar action, which is Tau Ceti `TauCeti.AlgebraicGeometry.totalSpaceScheme`. The other is that a Zariski torsor under a vector bundle is trivial over an affine base. That follows from the vanishing of higher cohomology of quasi-coherent sheaves on affine schemes, which is Tau Ceti `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`, cited by SchemeAndStackFoundations §2.6.

Cite these in place of §5.13, and correct the contract and the Dependencies line to match.

## R07 (P2) — §0.1 target 2 asks for a mapping space of simplicial presheaves that Mathlib already declares

Target 2 (lines 93–98) says to "define … the mapping space `Map(X, Y)` with `Map(X, Y)_n = Hom(X ⊠ Δ[n], Y)`". At the pin, Mathlib has this object twice:

- The Conventions identify simplicial presheaves with simplicial objects of `Cᵒᵖ ⥤ Type`. On those, Mathlib's instance `SimplicialCategory (SimplicialObject D)` (`Mathlib/AlgebraicTopology/SimplicialCategory/SimplicialObject.lean`) has hom objects `n ↦ Hom(X ⊗ Δ[n], Y)`.
- For `Cᵒᵖ ⥤ SSet`, `CategoryTheory.Enriched.FunctorCategory.enrichedHom SSet X Y` (`Mathlib/CategoryTheory/Enriched/FunctorCategory.lean`) is the same end. At the pin, `CategoryTheory.Enriched.FunctorCategory.enrichedHom SSet.{0} F G : SSet.{0}` elaborates for `F G : Cᵒᵖ ⥤ SSet.{0}`, with every instance found; it needs only to be marked `noncomputable`.

An implementer following the target would build a second copy of this object.

Take `Map(X, Y)` to be Mathlib's, list it under From Mathlib, and keep as targets what Mathlib lacks: the tensor `X ⊠ K`, the cotensor, the two-variable adjunction and the enriched Yoneda isomorphism.

## C01 — The module docstring of `Suggested.lean` gives reasons that are not true at the pins

Lines 14–17 say that §0.4 needs simplicial homotopy equivalences, and that the mapping spaces of §0.1 "have no declarations yet". Mathlib at the pin has both: simplicial homotopies of simplicial objects in any category (`CategoryTheory.SimplicialObject.Homotopy`) and the mapping spaces of R07.

The docstring would be accurate if it named what each headline actually lacks:

- for Layers 1–4, a declared class of Nisnevich-local and `𝔸¹`-weak equivalences (and hence `H•(S)`);
- for Layer 5, `DM_eff(k, R)`.

## C02 — `AlgebraicTopology.DoldKan.equivalence` is not a Mathlib name

The name appears on lines 667, 1213, 1262 and 1445. The pinned Mathlib has `CategoryTheory.Abelian.DoldKan.equivalence` (`Mathlib/AlgebraicTopology/DoldKan/Equivalence.lean`), and `CategoryTheory.Idempotents.DoldKan.equivalence` for the pseudoabelian case. `#check @AlgebraicTopology.DoldKan.equivalence` fails at the pin with "Unknown identifier". Use the abelian one.

## C03 — §4.3 target 2 uses the Grassmannians `Gr(n, m)` without citing who provides them

Nothing on §4.3's *Needs:* line (lines 1151–1152) provides them. Tau Ceti has `Module.Grassmannian.scheme` (`TauCeti/AlgebraicGeometry/Grassmannian/Basic.lean`), and SchemeAndStackFoundations §4.14 constructs `Gr(E, d)`. The Layer 4 Dependencies already say "Grassmannians"; adding one of these to the *Needs:* line would complete it.

## C04 — The diagonal lemma for bisimplicial sets, used in §0.2 target 4 and §0.4 target 1, has no cited provider

The lemma is that a levelwise weak equivalence induces a weak equivalence of diagonals. §0.2 target 4 (lines 179–180) uses it, and so does the fact behind §0.4 target 1 that weak equivalences are `Δ̄`-closed. Part KanQuillen §1.4.3, in the same open pull request as R04, states it. Either cite it or make it a target of §0.2 with a locator (Bousfield–Kan XII.3.4, which Morel–Voevodsky cite for it).

## C05 — `Sm/k` and `Sm/Spec k` are different categories

The Conventions (lines 41–44) make `Sm/S` all smooth finite-type `S`-schemes and `Sm/k` only the separated ones. Layer 5 works with `H(k)` and `H•(k)` and takes `Sm k` from MotivesAndAlgebraicCycles, which is separated, but never says which category is meant. The two sites give equivalent homotopy categories, since a smooth scheme is covered by separated opens whose intersections are separated. So one sentence choosing `Sm/k` in Layer 5, and noting the equivalence, would settle it.

## N01 — The Barwick reference gives the published title, but its locator is in arXiv version 2, which has a different title

Lines 370–371 and 1509–1511. Version 2 is titled *On (enriched) left Bousfield localizations of model categories*.

## N02 — The title of §2.4 target 6, "Field extensions and limits", names limits, but the target states nothing about them (lines 863–865)

## N03 — A few targets carry no locator

The descent spectral sequence and Mayer–Vietoris sequence of §1.2 targets 4–5 (with its "usual fringe conventions"), §3.2 targets 3–5, and §5.2 targets 2, 5 and 7 have none. Brown–Gersten and Haesemeyer–Weibel §13.1 (Examples 13.2.1–13.2.2 for target 7) are already in the references.

## Questions for the author

- Could §1.2 target 1, the fibrant objects of the Nisnevich-local structure, be stated in `Suggested.lean` now that Mathlib provides mapping spaces (`CategoryTheory.Enriched.FunctorCategory.enrichedHom`) and pushouts for `K_Q`? I did not attempt to encode a small model of `Sm/S` with its distinguished squares within a short statement.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 t1, t6, Check 2 | `C = BG`, `G ≠ 1` | `pt` not cofibrant (non-free); `∅ → pt` mono, not cofibration; `Map(h, h) = G` discrete | holds | none |
| §0.1 t7, Check 4 | `f : {0} → {0→1}` | `(f^*K)(0) = K`, `(f^*K)(1) = ∅`; unit `K → f_*f^*K` identity; HW L12.3 | holds | none |
| §0.2 t3–t5, Checks | `C = BG`; `h_c`; `pt` | `L_n pt = G^{n+1}` = `|G|^n` copies; `L_0 h_c = ∐_{c₀→c} h_{c₀}`; `(L_*pt)(c)` = nerve of `c/C`; HW 12.7, 12.8.1, 12.9, 12.10, 12.13 | holds | none |
| §0.3 def., Check 2 | `h_a ⨿ h_b` at `c ⨿ c` | `A² + B²` vs `(A + B)²`; difference `2AB`; HW Def 12.14 | holds | none |
| §0.3 t3, t8 | Sch/k, Sm/S Noetherian; additive `C` | finitely many open components; pushout along mono with SES of `π_*`, five lemma; HW Ex 12.14.3, Rem 12.24.2 | holds | none |
| §0.4 t6 proof | `𝓢 = ∅`, `c = ∅` | `Hom(h_∅, F) = F(∅) = pt`, so `h_∅` initial in rad, `f ⨿ id = f`; VOE10 P2.21, Thm 3.21 | holds | none |
| §0.5 t1, Checks | `Σ = ∅`; `{∅→h_c}`; `C = {0→1}` | `L_Σ M = M`; local iff `Z(c) ≃ pt`; local iff `Z(1) ≃ Z(0)`; BAR10 2.11, HTT A.3.7.3 | holds | owner R04 |
| §0.5 Check 3 | `Z(1) = ∅`, `Z(0) = pt` | `Z → pt` projective fibration; `Z` not local, `pt` local | holds | none |
| §1.1 `Σ_Nis` with `e`, Check 2 | constant Kan `K`; `X = U ⨿ V` | `Map(h_X, K) = K` vs `K × K`; inverting `e` forces `K ≃ pt` | holds (source issue in HW) | none |
| §1.1 Check 3 | `t ↦ t²` on `𝔸¹ − {0, −1}` | fibre over 1 = {1}, residue `k`; `W = 𝔸¹ − {0, ±1}`; on `𝔸¹ − 0` fibre `{±1}` | holds | none |
| §1.2 t1–t3, Check 1 | constant Kan `K` | squares are homotopy pullbacks; `F(∅) = K`; MV §3.1 Def 1.13, Rem 1.14–1.15, L1.17–1.18 | holds | none |
| §1.2 Check 3 | `ℙ¹`, `K(𝔾_m, 1)` | `H¹(ℙ¹, 𝔾_m) = ℤ ≠ 0` at `p = dim X = 1` | holds | none |
| §1.3 t1–t4, Checks | constant `A_0`; `𝔾_m` | `H⁰` = locally constant ≠ constant on disconnected `U`; `H¹_Nis(U, 𝔾_m) = Pic U`; HW 12.56, 12.58; MV §2.1 Thm 1.4, P1.26 | holds | none |
| §2.1 t1–t7 | `𝔾_m` over reduced `S` | `O(U×𝔸¹)^× = O(U)^×` for reduced quasi-compact `U`; HW 12.62–12.67; MV §3.2 Def 2.1, Ex 2.2–2.4, §2.3 Thm 3.2 | holds | none |
| §2.1 Check 2 | `S = Spec 𝔽₂` | `O(S)^× = {1}`, a point; `O(𝔾_m)^× ⊇ {1, t}` | false sentence | R03 |
| §2.2 t1–t5, Checks | `𝔾_m`, `𝔸¹`, constant `E` | `Sing_*(𝔾_m)(U) = O(U)^×` constant; `Sing_*E = E`; MV C3.8, P3.4, C3.5, §3.2 L2.6, C3.22 | holds | none |
| §2.3 t5, Checks | `n = 1, 2` | `𝔸¹ − 0 = S^{1,1}`; join = `Σ_s(A ∧ B)` gives `𝔸² − 0 = S^{3,2}`; MV L2.15, C2.18, P2.17(2), Ex 2.20 | holds | none |
| §3.1 t2–t4, Check 2 | `O(1)` on `ℙⁿ`; rank 0 | total space `ℙ^{n+1} − pt`; `Th ≅ ℙ^{n+1}/𝔸^{n+1} ≅ ℙ^{n+1}`; rank 0 gives `X₊`; MV P2.17 | holds | none |
| §3.2 purity (headline) | `Z = X`; rational point; zero section | `X/∅ = X₊ = Th(0)`; `X/(X − x) ≅ T^{∧d}`; `D` open neighbourhood of `Z × 𝔸¹` in `B`; MV Thm 2.23, P2.24 | holds | none |
| §3.3 t1–t3, Checks | `𝔸ⁿ ⊃ 0`; `n = 1`; divisor | `p⁻¹(0) = ℙ^{n−1}`; `n = 1`: `pt, T, pt, T`; for a divisor the blow-up is an iso; MV P2.29, Rem 2.30 | holds | none |
| §4.1 t1–t4, Checks | `μ_ℓ` over `k`; `GL_n`; trivial group | `H¹_ét = k^×/k^{×ℓ}` vs `H¹_Nis = ∗`; Hilbert 90; MV §4.1 P1.15–1.16, L1.18–1.19, P1.20 | holds | none |
| §4.2 t3 (headline `B_gm ≅ B_ét`) | finite étale `G` of order `g` over `𝔽_q` | complement has ≤ `g·q^{(n−1)m}` of `q^{nm}` points; rational point if `q^m > g`, so `2^m > g` suffices | holds | none |
| §4.2 Check 3 | `𝔾_m ⊂ 𝔸¹` constant | `O(𝔸² − 0)^× = k^×`: every map `𝔸² − 0 → 𝔾_m` constant | holds | none |
| §4.3 t3–t4, Checks | `ℓ = 1`; `m = 1` | `𝔸^∞ − 0 ≃ pt`, cofibre of `S⁰ → ℙ^∞₊` is `ℙ^∞`; `𝔾_m/μ_ℓ ≅ 𝔾_m`; RPO L6.3, (6.2) | holds | C03 |
| §5.1 t1–t5, Checks | `S⁰`, `(ℙ¹, ∞)`, finite `BG` | `M̃(S⁰) = R`, `M̃(ℙ¹) = R(1)[2]`, `M(BG) = C_*(G; R) ⊗ M(k)`; HW 12.28, 12.33.1, 12.69, 12.69.3 | holds | none |
| §5.2 t3–t4 (headline) | `q = 0`; weight 1 | `H^{0,0} = R^{π₀}`; `[X₊, 𝔾_m] = O^× = H^{1,1}`; `[X₊, ℙ^∞] = Pic = H^{2,1}`; HW Ex 12.69.1, §13.1, Def 13.1, L13.2 | holds | none |
| §5.2 Check 3 | `p < q`, `n` suspensions by `S¹_t` | `(p+n) − (q+n) = p − q < 0` for all `n`; `S¹_s` gives `(p+n, q)` | false | R02 |
| §5.3 t2–t3, Check 3 | `a, b ∈ H^{1,1}(k)` | sign `(−1)^{1·1} = −1`: `ab = −ba`; RPO Thm 2.2, Thm 2.4 | holds | none |
| §5.4 t4–t6 (Thom, Euler) | rank 1 | image `−σ + c`, restriction to `ℙ(L)` gives `−c₁(L) + c = 0`, so `e(L) = c₁(L)`; RPO L4.2, P4.3, L4.5 | holds | none |
| §5.4 t2 (`ℙ^∞`), t8, Check 3 | `ℤ` coefficients, `i ≥ 1` | `coker(ℓ : ℤσ^{i−1} → ℤσ^i) = ℤ/ℓ`, `H^{2i−1,i−1}(ℙ^∞) = 0`, provided `H(ℙ^∞) = lim H(ℙ^m)` | colimit step unsupported | R01 |
| §0.1 t2 `Map` | Mathlib at the pin | `enrichedHom SSet F G : SSet` elaborates; `SimplicialCategory (SimplicialObject D)` exists | duplicate | R07 |
| `exists_projective_modelCategory` | `C = PUnit` | gives Kan–Quillen with Tau Ceti's weak equivalences (`rfl` probe of `weakEquivalences SSet`) | true, not one tactic | none |
| `exists_radditive_reflection`, `radditive` | `yoneda.obj c` | `radditive C (yoneda.obj c)` by `infer_instance`; reflection is HW P12.17 | true | none |
| `Sm`, `essentiallySmall_sm` | arbitrary `S` | `Smooth ⊓ QuasiCompact` = smooth of finite type; iso classes bounded through affine covers; Homs in `Type u` | true, more general than README | none |

- Source locators checked against the text: about 95, in MV99 (Numdam text of Publ. IHÉS 90), HW19 (authors' version of 27 June 2018), VOE03 (arXiv v1), VOE10 (arXiv v2), BAR10 (arXiv v2) and HTT. All 15 sampled sections resolve; the flags are two source errors that the README already works around (HW L12.50/P12.54, HW Thm 12.30).
- Library declarations opened at the pins:
  - Mathlib: `SSet.modelCategoryQuillen.I` and `.J` (`AlgebraicTopology/SimplicialSet/CategoryWithFibrations.lean`), `CategoryTheory.SimplicialObject.Homotopy`, `CategoryTheory.Enriched.FunctorCategory.enrichedHom`, the `SimplicialCategory (SimplicialObject D)` instance, `AlgebraicGeometry.Smooth` (`Morphisms/Smooth.lean`), the Dold–Kan files.
  - Tau Ceti: `SSet.modelCategoryQuillen.weakEquivalence_iff`, `TauCeti.AlgebraicGeometry.Scheme.ElementaryDistinguishedSquare`, `nisnevichTopology`, `IsNisnevichCovering`, `Module.Grassmannian.scheme`, `totalSpaceScheme`, `subsingleton_cohomology_succ_of_isAffine`.
  - 28 README names were checked with `#check`; one fails (C02).
- Cross-roadmap citations resolved: 31 distinct section citations (ModelCategories 9, AccessibleLimits 1, GeneralizedCohomology 2, SchemeAndStackFoundations 10, MotivesAndAlgebraicCycles 9). All exist; one does not state what is used (R06).
- Automatic checks: every gate check passed. Dependency check output: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only three `sorry` warnings. `#check @` of all seven declarations shows each keeps `[SmallCategory C]` (and `[HasFiniteCoproducts C]` where stated); each type matches its README statement.
- Venues, from Crossref DOI records: 10.1007/bf02698831 (Publ. IHÉS 90, 1999, 45–143), 10.1007/s10240-003-0009-z (Publ. IHÉS 98, 2003, 1–57), 10.1017/is010003026jkt097 (J. K-Theory 5, 2010, 201–244), 10.23943/princeton/9780691191041.001.0001 (Princeton University Press, 2019).

Downstream use:

- Representability of motivic cohomology (§5.2 target 3; consumed by MotivicSteenrodOperations), 8 clauses:
  - `k` perfect → Layer 5 convention;
  - `R` → MotivesAndAlgebraicCycles Layer 4;
  - `X` smooth → `Sm/k` (Conventions; MotivesAndAlgebraicCycles §4.1; the reading is C05);
  - `H•(k)` → §2.3 t1, built on §§0.5, 1.1, 2.1;
  - `X₊` → §0.1 t8;
  - `K(R(q), p) = uΓ(R(q)[p])` → §5.2 t1, MotivesAndAlgebraicCycles §§4.2, 4.4, Mathlib `CategoryTheory.Abelian.DoldKan.equivalence` (C02);
  - `H^{p,q}(X, R)` → MotivesAndAlgebraicCycles §4.6;
  - naturality → §5.1 t1, t4.
- Cohomology of `B_gm μ_ℓ` (§4.3 t3–t4, §5.4 t8; consumed by MotivicSteenrodOperations), 6 clauses:
  - `B_gm μ_ℓ` → §§4.2 t3, 4.3 t3;
  - `O(−ℓ)` on `ℙ^m` → SchemeAndStackFoundations §5.4;
  - `Th` → §3.1;
  - the cofibre sequence → §§3.1 t4, 4.3 t4;
  - `e(O(−ℓ)) = ℓσ` → §5.4 t1, t6;
  - `H(ℙ^∞) = H(k)[[σ]]` → no provider for the colimit step (R01).
- K-representability input (consumed by SchemeKTheoryOperations §6.9), 3 clauses:
  - `H•(S)` → §2.3 t1;
  - comparison with pointed simplicial Nisnevich sheaves → §§1.3 t1, 2.1 t3;
  - `Gr(n, ∞) ≅ BGL_n` → §4.3 t2, with `Gr(n, m)` without a named provider (C03).
- None of the three is statable at the pins: no class of `𝔸¹`-weak equivalences and no `DM_eff` are declared. `Suggested.lean` states none of them, and its docstring lists them, with the reasons corrected in C01.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | ModelCategories §6.1 | yes | yes: 6.1.2–6.1.4, projective structure, generators, properness | needs accessible `M`, from GeneralizedCohomology §2.1 |
| §0.1 | ModelCategories §6.2 | yes | yes: 6.2.1, `f_! ⊣ f^*` Quillen | |
| §0.1 | ModelCategories §§3.2, 3.3, 4.1 | yes | yes | |
| §0.1, §1.2 | GeneralizedCohomology §§2.1, 2.12 | yes | yes: Kan–Quillen and its properness | |
| §0.3 | ModelCategories §§5.1, 2.1 | yes | yes: induced structures, Quillen adjunctions | |
| §0.5 | ModelCategories §§4.1, 4.2, 3.3, 2.1, 2.2 | yes | yes: 4.1.3 accessibility, 4.2.2 Smith, 3.3.3 | owner of the theorem: R04 |
| §0.5 | AccessibleLimits §6.2 | yes | yes: 6.2.1 preimages | |
| §1.1 | SchemeAndStackFoundations §§0.12, 2.12, 2.13, 2.14 | yes | yes | |
| §1.2 | SchemeAndStackFoundations §§2.13, 2.14 | yes | yes: §2.14 includes the `F(∅)` condition | |
| §1.3 | ModelCategories §2.2; SchemeAndStackFoundations §2.14; MotivesAndAlgebraicCycles §§4.2, 4.3 | yes | yes | |
| §2.1 | SchemeAndStackFoundations §5.13 | yes | no: `chow_affine_bundle` only | R06 |
| §2.4 | ModelCategories §2.1 | yes | yes: 2.1.1 Quillen adjunctions, 2.1.2 on `Under` (pointed case), 2.1.3 derived adjunctions `Lf^* ⊣ Rf_*`, `Lf_# ⊣ f^*` | the Quillen property on localized structures is this roadmap's §0.5 target 2 |
| §3.1, §5.4 | SchemeAndStackFoundations §5.4 | yes | yes: projective bundles, lines convention | |
| §3.2, §3.3 | SchemeAndStackFoundations §§5.5, 2.13 | yes | yes: normal bundle, deformation to the normal cone | |
| §4.1 | SchemeAndStackFoundations §§1.15, 2.3, 2.14 | yes | yes: torsors and `H¹` | |
| §4.2 | SchemeAndStackFoundations §§1.17, 1.15 | yes | yes: quotients by free actions | |
| §4.3 | SchemeAndStackFoundations §§5.4, 1.15, 5.13 | yes | §5.13 no; Grassmannians not cited | R06, C03 |
| §5.1 | MotivesAndAlgebraicCycles §§4.1–4.6, 4.12, 4.13 | yes | yes | |
| §5.2, §5.3 | MotivesAndAlgebraicCycles §§4.4, 4.5, 4.6, 4.9, 4.12 | yes | yes: Tate complexes, strict homotopy invariance, cancellation | |
| §5.4 | MotivesAndAlgebraicCycles §§4.12, 4.13 | yes | yes: projective bundle formula, Gysin triangles | |

Overlap check: I read MotivicHomotopyAndCobordismDictionary (open), BousfieldLocalization and KanQuillen (open, parts of ModelCategoryTheory), and ModelCategories, ModelCategoryTheory and GeneralizedCohomology (main). What is shared, and who owns it:

- `H(S)`, `H•(S)`, spheres, Thom spaces, `Gr(n, ∞)`, rigid schemes, homotopy sheaves: owner not settled with MotivicHomotopyAndCobordismDictionary (R05);
- left Bousfield localization: Part BousfieldLocalization (R04);
- the diagonal lemma: Part KanQuillen §1.4.3 (C04);
- projective structures on diagram categories: ModelCategories §6.1, cited;
- the Kan–Quillen structure: GeneralizedCohomology §2.1, cited.

I did not read CylinderModelStructures or PresentableInfinityCategories.

Source independence: 26 passages compared with 6 sources (MV99, HW19, VOE03, VOE10, BAR10, HTT); none shared beyond what the mathematics forces (the four `Δ̄`-closed conditions, the definition of radditive). Largest share HW19, 70 of about 160 locators. Contents compared with HW19 Ch. 12 (§§12.1–12.9): Layers 0 to §2.1 merge and split its sections, in an order the *Needs:* lines force (§0.3 needs §§0.1–0.2, §0.4 needs §0.3, §0.5 needs §0.4, §1.1 needs §0.5, §2.1 needs §1.3), so they are independent. Layer 4 follows MV99 §§4.1–4.3, in an order forced by §4.2 needing §4.1 and §4.3 needing §4.2, and adds material MV99 lacks (lens spaces, `B_gm Σ_n`, products).

Research link: Layers 0–2 and 5 are the model-categorical foundations Haesemeyer–Weibel (2019, Chs. 12–13) set up for Voevodsky's proof of the norm residue theorem. Layers 3–4 are Morel–Voevodsky's (1999) purity and classifying-space theorems, which Voevodsky (2003) uses to build reduced power operations. This rests on the README Summary and on the sources read.

Scope: mainstream mathematics — headline targets in Morel–Voevodsky, Publ. Math. IHÉS 90 (1999); Haesemeyer–Weibel, Princeton University Press (2019); Voevodsky, Publ. Math. IHÉS 98 (2003) and J. K-Theory 5 (2010); venues verified by Crossref DOI records and the Numdam and arXiv texts; no source author matches kim-em.

## Not verifiable

- Blander, *Local projective model structures on simplicial presheaves* (K-Theory 24, 2001, Springer): not read. The publisher is paywalled, and §1.2 target 6 cites it without a theorem number.
- Quillen, *Homotopical Algebra*, Chapter II §4 (Springer LNM 43), cited in §0.3 target 7: not read, for the same reason.
- The numbering of the printed Haesemeyer–Weibel book: I checked only the authors' version of 27 June 2018, whose numbers the README declares it uses.

Automatic checks set aside as false positives: the elaborated-signature scan reported that five declarations had lost `[SmallCategory C]`, but the binder is present in each elaborated type.

## Source issues

- **Error** in HW19 (authors' version of 27 June 2018) at Lemma 12.50 and Proposition 12.54, pp. 190 and 193: the source says the Nisnevich-local presheaves are the projectively fibrant ones sending upper distinguished squares to homotopy pullbacks, and that localizing at those squares alone suffices; it should be a characterization that also requires `F(∅)` contractible (localize at `∅ → h_∅` too), since a constant non-contractible Kan presheaf passes the squares; affects a stated result.
- **Gap** in HW19 at Theorem 12.30, p. 181: the source says preimages of `Δ̄`-closed classes under any functor commuting with filtered colimits are `Δ̄`-closed, but the proof never checks finite coproducts; it should be a statement for functors that also preserve finite coproducts, or one concluding only weak `Δ̄`-closure; affects the proof.
- **Misprint** in BAR10 (arXiv v2) at Theorem 2.11, p. 17: the source says the localization exists for every combinatorial `M`; it should be left proper combinatorial `M`, as its 2.8 states and its proof uses; affects nothing.
- **Misprint** in VOE03 (arXiv v1) at the proof of Lemma 4.5, p. 14: the source says the image of `t_L` is `σ + c` and that `σ` restricts to `−[L]` on `ℙ(L)`; it should be `−σ + c` and `+[L]`, by its `(−σ)^d` normalisation; the two slips cancel; affects nothing.

## For the human reviewers

- none
