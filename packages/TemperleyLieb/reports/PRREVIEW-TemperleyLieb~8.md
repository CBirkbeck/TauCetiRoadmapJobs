# Review of TemperleyLieb (pull request #3796 at fcc9b2a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 408 changed lines since `2b467e2`. Every statement of the new Layer 8 (§§8.1–8.6) was recomputed: the determinant pairing and its snakes, the sign 3-cocycle with both braidings against EGNO's equations (8.11), the Kauffman braiding at `A = ±1` and `A = i`, the `J_n` conjugation of the B-form, and the determinant grading. Every new library name was resolved at the pins and every new or changed source locator was read; the mathematics holds, and the previous review's finding and corrections are repaired. One finding blocks: §8.2 states the `R`-linear structure of comodule categories only for commutative Hopf algebras, then uses it for every bialgebra. Two small corrections and three format notes do not block. One fact about the most-cited source is left for the human reviewers.

## R01 (P2) — §8.2 proves `Linear R`, `MonoidalPreadditive` and `MonoidalLinear R` only for a commutative Hopf algebra, and then calls the forgetful functor of every bialgebra "`R`-linear for the instances above"

For a noncommutative bialgebra the second paragraph of §8.2 refers to instances that the first paragraph does not provide, so the claimed `R`-linearity of `forget₂ (FGComoduleCat R H) (ModuleCat R)` (line 1454) is not a well-formed target there. The restriction also splits one Lean instance between two roadmaps. NonsymmetricTannakaReconstruction §0.1 (lines 218–231 of its README) reads §8.2 as it stands and takes over "every coalgebra `B` over `k` other than a commutative Hopf algebra", over a field only. A complement of that kind cannot be written as an instance, and over a ring that is not a field nobody owns the noncommutative case.

Nothing in the three instances uses commutativity or an antipode. The reasons §8.2 gives ("the scalar action is that of the underlying linear maps; the tensor product of comodule maps is bilinear") hold for every coalgebra and every bialgebra respectively. The pinned Tau Ceti already has the Hom-module and the additive forgetful functor at that generality: `TauCeti.FGComoduleCat.homModule` in `Comodule/Finite/Basic.lean` and the `HasForget₂` and `Additive` instances in `Comodule/Finite/Preadditive.lean` assume only `[CommRing R] [Coalgebra R C]`, and `TauCeti.FGComoduleCat.instMonoidalCategory` assumes only `[Bialgebra R C]`.

The smallest change is in the first sentence of §8.2 (line 1444): prove `Linear R` on `TauCeti.FGComoduleCat R C` for every coalgebra `C` over a commutative ring `R`, and `MonoidalPreadditive` and `MonoidalLinear R` for every bialgebra `H`; the Scope sentence on §8.2 would say the same. The second paragraph is then true as written.

## C01 — §8.3 transports the twist along "a monoidal functor `F` with `F(z_X) = z_(F X)`", but the route needs `F` additive

The twisted associator is `α ∘ (1 − 2 • (p_X ⊗ p_Y ⊗ p_Z))` with `p = (1 − z)/2` (line 1485). The sign `(−1)^(abc)` is not a product of the characters `(−1)^a`, `(−1)^b`, `(−1)^c`, so it is not a composite of tensor products of `z`'s. Hence `F` preserves it only if `F` preserves sums: `F(p_X) = p_(F X)` needs `F(1 − z_X) = 1 − F(z_X)`. Every functor the layer applies this to (`Γ` in §8.5) is `R`-linear. Writing "an additive (in particular an `R`-linear) monoidal functor `F` between such categories" at line 1488 would state what is used.

## C02 — The description presents the change as Layer 8 only, and omits the edits to Layers 1 and 4–6, to the References and to `Suggested.lean`'s imports

The description says "This PR adds the classical case `δ = ±2` to the TemperleyLieb roadmap as a new Layer 8". The head also changes citations in §§1.2, 5.2, 5.3, 6.1, 6.2 and 6.4 (Westbury and Wenzl replaced by located statements in Ridout–Saint-Aubin and Morrison), drops `StarModule` from §4.1, removes the Kauffman–Lins entry from the References, and adds the import `TauCeti.Algebra.TemperleyLieb.MarkovTrace`. A sentence such as "It also replaces the unlocated citations of Westbury and Wenzl in Layers 1, 5 and 6 by locators in Ridout–Saint-Aubin and Morrison, drops the uncited Kauffman–Lins reference and the `StarModule` name from §4.1, and adds one import to `Suggested.lean`; no declaration changes" would cover it.

## N01 — The new import `TauCeti.Algebra.TemperleyLieb.MarkovTrace` is used by no declaration

`TauCeti.TemperleyLieb.IsMarkovTrace` is in `Trace.lean`, which was already imported; `markovTrace` appears only in docstrings. The import could go.

## N02 — The heading of §8.2 says "`K`-linear" while the section works over a commutative ring `R`

## N03 — §8.5 uses the even parts of §8.6, which its *Needs:* line does not list

§8.6 does not need §8.5, so listing it creates no cycle.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §8.1 recognition criterion (seeded) | `K → FGModuleCat K`; `K[ε]/(ε²)`, `ε ↦ 0` | first: Homs are matrices over `K` both sides, equivalence; second: full, `ε ↦ 0` so kernel `≠ 0` | sound; needs `D` idempotent complete, stated | none |
| §8.2 instances | noncommutative bialgebra; pin | pin: `homModule`, `Additive` for `[Coalgebra R C]`; README: commutative Hopf only, then "every bialgebra" | generality mismatch | R01 |
| §8.2 central point `−1` | `Δ(x_ij) = ∑ x_ik ⊗ x_kj`, `g(x_ij) = −δ_ij` | `(g⊗id)Δ(x_ij) = −x_ij = (id⊗g)Δ(x_ij)`; `z_V = −1`, `z` on `V^⊗n` is `(−1)ⁿ` | sound over every ring | none |
| §8.2 point action is a comodule map | `ρ_g(m) = ∑ m₀ g(m₁)` | `coact(ρ_g m) = ∑ m₀⊗m₁g(m₂)`; `(ρ_g⊗1)coact(m) = ∑ m₀g(m₁)⊗m₂`; equal iff central | sound | none |
| §8.2 Check, `diag(t, t⁻¹)` | unipotent `u = [[1,1],[0,1]]` | `d·u = [[t, t],[0, t⁻¹]]`, `u·d = [[t, t⁻¹],[0, t⁻¹]]`; equal iff `t² = 1` | sound | none |
| §8.3 twisted associator | parities in `{0,1}`; unit | `abc` trilinear, so coboundary `0`; `p_𝟙 = 0` gives triangle; twice-twisted sign `1` | sound | none |
| §8.3 functor on twists | `F(1 − 2 p⊗p⊗p)` | `(−1)^(abc)` not a character of `(ℤ/2)³`; needs `F(1 − z) = 1 − F(z)` | needs additivity | C01 |
| §8.3 braidings `β^s`, `β^i` | EGNO (8.11) at `(1,1,1)`, `(1,1,0)`, `(1,0,1)`, `(0,1,1)` | second: `(−1)·1·(−1) = 1 = i·(−1)·i`; third: same; mixed: `c(1,1) = c(1,1)·1`; `(β^i)² = −1` on odd⊗odd | sound | none |
| §8.3 `TL(R, −δ) ≌ TL(R, δ)^z` | snakes, circle, `e_i` | snake sign `(−1)^(1·1·1)·(−1) = 1`; circle `−δ`; `(−e)² = δe = (−δ)(−e)`; `(−e)³`-type relation `−e` | sound | none |
| §8.4 pair `(η, ω)` | `e₀`; circle | `ω(η) = −1 − 1 = −2`; `(1⊗ω)(η⊗1)e₀ = e₀`; `(ω⊗1)(1⊗η)e₀ = e₀`; `−η`: circle `+2`, snake `−1` | sound | none |
| §8.4 braiding at `A = ±1` | `e₀⊗e₁`, `e₀⊗e₀` | `1 + ηω`: `e₀⊗e₁ ↦ e₁⊗e₀`, fixes `e₀⊗e₀`; `(1+e)² = 1 + (2+δ)e = 1`; `A = −1`: minus flip `= β^s` | sound | none |
| Layer 8 intro, spin model at `q = 1` | `spinCup`, `spinCap` at the pin | cup `e₀⊗e₁ − e₁⊗e₀ = −η`; cap `(e₁,e₀) ↦ 1`, `(e₀,e₁) ↦ −1`, so `−ω` | sound | none |
| §8.5 `Γ⁺` and `A = i` | `δ = −A² − A⁻²`; image of `i + i⁻¹e` | `δ = 2`; `e ↦ −ηω`; `i + (−i)(−ηω) = i(1 + ηω) = i·flip = β^i`; `(i − ie)² = −1` | sound | none |
| §8.5 B-form and `J_n` | cup, cap; cup at positions `(1,2)`; through-strand | `J₂η = e₀⊗e₁ + e₁⊗e₀`; `ω(x, Jy) = −(x₀y₁ + x₁y₀)`; shifted cup `−B`-cup; strand ends same parity | sound | none |
| §8.5 Checks | `char ≠ 2`; `(1 − JσJ)²` | invariants of `V⊗V` one-dimensional, circle `cc'·(−2) = −2 ≠ 2`; `(1 − JσJ)² = 2 − 2JσJ` | sound | none |
| §8.5 even parts | `a, b, c` even | twisted associator sign `(−1)⁰ = 1`; `Γ^z = Γ` there | sound | N03 |
| §8.6 graded category | cap, cup, `(0,1)`, `(2,0)→(0,0)` | `2 + 2a = 0 + 2(a+1)`; `0 = 2 + 2(−1)`; `End(0,1) = R`; `2 ≠ 0` gives `0` | sound | none |
| §8.6 `Ψ` | `c` caps, `d` cups; circle | target line `a + c − d = a + (n − m)/2 = b`; `(g⊗g)η = det g·η`; circle `ω(η) = −2` | sound | none |
| Convention "the classical sign" | `δ = q + q⁻¹`; `δ = −[2]_q` | `q = −1` gives `−2`; `q = 1` gives `−2` | sound | none |
| §6.2 citation (changed) | Morrison, Proposition 2.3 | source displays `+[n]/[n+1]` at loop value `−[2]`; README `−` at `+[2]`, as §6.3 says | consistent | none |
| §6.4 (seeded, citation changed) | `n = 1, 2` | `𝔼(f_2) = δ − δ⁻¹ = [3]/[2]`; `tr̂ f_2 = δ² − 1 = [3]` | sound | none |

The remaining seeded targets (§§2.1, 2.4, 3.1, 3.2, 3.5, 4.6, 6.3, 6.5, 6.6, 6.8, 7.1, 7.2, 7.3) are untouched; §§3.1, 3.1a, 3.2, 3.5, 3.6 and 7.1 were read for what Layer 8 takes from them (the binders of TLCat.lift, the parity automorphism, `δ = −A² − A⁻²`, the cap and cup matrices at `A = 1` and `q = 1`, the envelope instances), and agree with its use.

- Previous review's remarks at this head: the finding (two owners of the monoidal forgetful functor and corestriction) is repaired: §8.2 now states "make `TauCeti.FGComoduleCat.corestrict f` strong monoidal with identity structure maps", Scope records both, and NonsymmetricTannakaReconstruction §0.1 cites §8.2 as owner. Corrections: the characteristic-two Check and the old §§8.8–8.11 are gone with their statements (now QuantumGroupsAtRootsOfUnity Layer 10); the web attribution reads "the `SL_n` spider … whose case `n = 2` is the Temperley–Lieb category (§1.1)"; the evaluation functor is `Γ`; §8.4 cites §3.5 for the symmetry; §8.3 carries EGNO locators; the description was rewritten (remaining omissions: C02). Format notes: all four repaired.
- Source locators read (9): egno-tensor-categories Example 2.3.8, printed p. 28 (line 1795), Exercise 8.4.3 with (8.11), p. 204 (lines 10115–10127), §8.27.5, p. 266 (lines 13397–13409); morrison-jw-formula Lemmas 2.1, 2.2 and Proposition 2.3, p. 3 (lines 93–108); ridout-saint-aubin §1, p. 2 (lines 66–73, 118–119) and Theorem 4.7, p. 20 (line 1120); cautis-kamnitzer-morrison-webs §1.1 (lines 71–76) and Theorem 3.3.1 (line 849); chen-tl-categories title page (lines 5–11).
- Library declarations opened at the pins: Tau Ceti `CategoryTheory/Monoidal/Envelope/Mat/Basic.lean`, `Envelope/Karoubi/Basic.lean`, `Algebra/Coalgebra/Comodule/Finite/{Basic,Preadditive,Monoidal,Symmetric,Rigid,Abelian,Corestrict}.lean`, `Comodule/PointsAction.lean`, `Comodule/GroupLike.lean`, `AlgebraicGroup/SpecialLinear/{Basic,StandardComodule}.lean`, `AlgebraicGroup/GeneralLinear/{Determinant,StandardComodule}.lean`, `Algebra/TemperleyLieb/{Trace,MarkovTrace}.lean`; Mathlib `CategoryTheory/Preadditive/Mat.lean`, `Idempotents/FunctorExtension.lean`, `Monoidal/Transport.lean`, `Algebra/Category/ModuleCat/Basic.lean`. Every name Layer 8 cites exists; the pin has no `Linear` instance on comodule categories and no linear Temperley–Lieb category, as the docstring says.
- Cross-roadmap citations resolved: TemperleyLiebOperatorAlgebras §2.1 (main); QuantumGroupsAtRootsOfUnity Layer 10 (§§10.2–10.7 cite §§8.1–8.6 in the present numbering, and its `Suggested.lean` states the spin-model theorems), AnnularKhovanovHomology §4.3, KhovanovArcAlgebras, NonsymmetricTannakaReconstruction §0.1, SpidersAndWebs §§2.4, 4 (open heads).
- Record: all 8 layers of the merge base keep their ids and titles; no item is removed; Layer 8 is new. No file outside the folder changes.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; no declaration added, removed or restated; the five elaborated types carry every binder of their README statements; no `set_option`.
- Description read against the head: Layer 8's contents, the hypotheses on `2` and the ownership by QuantumGroupsAtRootsOfUnity agree; omissions in C02.

Overlap check: read QuantumGroupsAtRootsOfUnity, SpidersAndWebs, NonsymmetricTannakaReconstruction (open), TemperleyLiebOperatorAlgebras, PivotalSpherical, QuantumGroups (main). Shared: the `R`-linear instances on `FGComoduleCat`, split with NonsymmetricTannakaReconstruction §0.1 by a case distinction, owner this roadmap at full generality (R01). The monoidal forgetful functor and corestriction are this roadmap's §8.2 and cited there. The sign isomorphism is TemperleyLiebOperatorAlgebras §2.1's and cited. The envelope comparisons with `Rep(SL₂)`, `Rep(GL₂)`, `Rep(PGL₂)` and tilting modules are QuantumGroupsAtRootsOfUnity Layer 10's; SpidersAndWebs cites them and TemperleyLieb §3.1a. PivotalSpherical's `Vec_G^ω` is the group case, not §8.3's twist of a linear category by an involution. Nothing else shared.

Source independence: changed passages only: 8 passages compared with 5 sources (§8.3 against egno-tensor-categories Example 2.3.8, Exercise 8.4.3 and §8.27.5; §§6.1, 6.2 against morrison-jw-formula §2; §5.3 and the Westbury reference against ridout-saint-aubin §1; the Webs bullet against cautis-kamnitzer-morrison-webs §1.1; the Chen reference against its title page), none shared. Largest share chen-tl-categories, 12 of 24 theorem-style locators. A layer was added; Layer 8 has no counterpart among Chen's chapters. Contents compared with chen-tl-categories: independent.

Research link: Layers 6–7 state Goodman–Wenzl's tensor-ideal theorem (2002). Layer 8 supplies the `n = 2` case of the `SL_n` spider comparison of Cautis–Kamnitzer–Morrison (2014, §1.1, Theorem 3.3.1) and the sign-twisted `Rep(SL₂)` of Etingof–Gelaki–Nikshych–Ostrik (2015, §8.27.5, after Kazhdan–Wenzl). Rests on the README's references and those sources as read.

## Not verifiable

- Graham–Lehrer, Westbury, Wenzl: no legal copy in the cache; the changed citations locate their statements in Ridout–Saint-Aubin and Morrison, which were read.

## Source issues

- none

## For the human reviewers

- chen-tl-categories, the source with the largest share of locators (12 of 24), is a 2014 Australian National University honours thesis posted on arXiv (arXiv:1502.06845), as the References now say; the tensor-ideal headline is located in Goodman–Wenzl, Comm. Math. Phys.
