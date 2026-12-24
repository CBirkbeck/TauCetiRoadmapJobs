<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44478#issuecomment-8026766959 -->
Review (claude) of dc5355a

Verdict: accepted

**Source independence:** 17 passages compared with 6 sources, none shared (the longest common run is a five-word formula); largest share POO04, 9 of 33 key citations, then KLE05 with 8; contents compared with POO04 and KLE05 §5: independent (Kleiman's order 5.4, 5.9, 5.10, 5.11 is not the order of §§1.2, 2.3, 2.4, and the sections follow the filed text).

**Research link:** the Jacobian retract and the Picard functor of a pointed variety are the inputs of the finiteness of `Ш` for abelian varieties over global function fields (OpenAI 2026, Proposition 13.2, and its formal library); they rest on Kleiman 2005, Brion 2015, Milne 1986 and Poonen 2004. From the README's provenance section and the sources read.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI collection) meets the published-mathematics test for the point-level forms, which only that library states; §3.9 extends them to finite fields by Poonen, Ann. of Math. 160 (2004). Field: algebraic geometry. Other refereed background read: Kleiman, AMS 2005; Milne, Springer 1986; Brion, arXiv copy only. No author matches the pull request's.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: no statement was refuted, every sampled locator but one holds at its place, every supplier citation resolves, and the filed text is carried without a departure. The four planned supplier sections are general, sit in roadmaps on main and are stated nowhere else. There are six small corrections (one wrong corollary number for an unread source, one dependency of a planned unit on a section that only an open pull request defines, two slips in the record of the formal library, two sentences that carry a hypothesis more or less than their source) and six format notes, none blocking.

There are no findings.

## C01 — The corollary number given for Gabber's embedding theorem is not the one Poonen gives for it

A reader who follows the citation lands on a different statement. In Scope and ownership (line 642) the closed immersion of an abelian variety into a Jacobian over every field is cited as "GAB01, Corollary 1.6, as POO04 cites it after Theorem 3.7, p. 11"; the References entry (line 919) and the manifest's `locator` for GAB01 say the same. POO04 cites Corollary 1.6 once, on its first page, for the existence of good hypersurfaces of every large degree divisible by the characteristic (POO04 line 26). After Theorem 3.7 (POO04 lines 571–575, p. 11) the first remark cites Proposition 2.4 for Theorem 3.7 over an arbitrary field, and the second, which is the embedding into a Jacobian, cites the paper with no number.

GAB01 is unread here (paywalled), so the smallest true form is: "Gabber's theorem (GAB01, as reported in POO04, Remark 2 after Theorem 3.7, p. 11)", with the same change in the References entry and in the manifest's locator. No stated result uses it.

## C02 — The unit planned for NeronModelsAndSemistableAbelianVarieties lists a prerequisite that no roadmap on main has

The unit goes into a roadmap on main, whose citations must resolve there. Its route (line 853) takes geometric connectedness of the section `Y` from SchemeAndStackFoundations §4.27 (b), and its list of prerequisites (line 868) names §4.27; main's Layer 4 of SchemeAndStackFoundations ends at §4.25, and §4.27 exists only at the head of the open pull request that adds TwistedBundlesAndHermitianPencilsPartII (read there: connected proper `X`, ample `L`, a nonzerodivisor section; (b) for `X` projective, geometrically normal, geometrically connected of dimension at least 2).

The same sentence already gives a complete argument without it: `H¹(X, L^(−n)) = 0` makes `H⁰(O_X) → H⁰(O_Y)` onto, so `H⁰(Y, O_Y) = k`, and the vanishing persists after base change to `k̄`. Make that the route, name §4.27 (b) as a comparison, and take `4.27` out of the unit's prerequisites and out of the SchemeAndStackFoundations contract (lines 793–794), or keep it there as a comparison only. The unit then depends on nothing outside main and the other planned units.

## C03 — The record of the formal library gives the closed term for the torsion statement two class arguments it does not take

The provenance paragraph for §3.8 (lines 594–596) says the classes JacobianRetract and PicVar have "closed terms in Assembly/BirchSwinnertonDyer.lean given the classes Picard, DualTheory and IsogenyTheory". In that file the term for PicVar is applied to the term for Picard alone (OAI26lib, BirchSwinnertonDyer.lean, extraction lines 407–410), and only the term for JacobianRetract takes all three (lines 494–499). The filed text, §8 (board issue 41544), says the same: (a) and (c) take the classes on duals and isogenies, (b) takes the representability class only.

Write: "the first with a closed term given the classes Picard, DualTheory and IsogenyTheory, the second with one given the class Picard".

## C04 — The dimension sentence of §2.4 carries a hypothesis the isomorphism does not need

§2.4 (line 296) says "For `X` smooth and proper the dimension of `Lie(D)` is therefore `h¹(X, O_X)`". The isomorphism of the same section holds for every variety with a representing group, so the dimensions agree for every such `X`; the filed text, §4 (board issue 41544), records the library's class as that equality with no hypothesis, and the class reads so (OAI26lib, TanSpec.lean, extraction lines 21–25: the finite rank of the Lie algebra equals `h¹` for every `X`, point and representing pair). The filed §1 (c) convention that `h¹` is `0` when the space is infinite-dimensional, which makes the equality meaningful there, is not in Conventions.

Say that the two dimensions agree for every `X` (both read as `0` when infinite, the library's convention), and keep the citation of KLE05, Theorem 5.11, as the classical case in which the Picard scheme exists.

## C05 — The record of the formal library has no entry for §1.1

Conventions (line 74) promises that the section on provenance records where the library proves each statement; its list starts at §1.2. The filed text, §1 (a)–(c) (board issue 41544), gives three statuses for the objects of §1.1: the identification of derivations at the origin with the `k[ε]`-points reducing to `0`, additively and with the scalar action, is proved in the library (its file MixedTate/AV/Lie.lean); the comparisons of the library's line classes with the Picard and Kummer packages are proved there and are DivisorClassesOnSurfacesOverFiniteFields §§10.1–10.2; and the comparison of its cohomology with Mathlib's `CategoryTheory.Sheaf.H` has no class argument. §1.1 states the third in its text and none of them in the record.

Add a first bullet for §1.1 to the provenance list with these three, and `1.1` to the manifest's `cited_for` of OAI26lib.

## C06 — The closing remark of §3.8 drops the hypothesis of Milne's theorem

The route of §3.8 ends (line 485): "That every abelian variety is a quotient of the Jacobian of a curve section is the theorem of MILJV, Theorem 10.1, p. 198." Milne's theorem is for an abelian variety over an infinite field (MILJV line 1232), and clause (b) of the same section is over every field, so the sentence reads as covering finite fields. Add "over an infinite field".

## N01 — Library names without their namespace

`isCommMonObj_of_isProper_of_geometricallyIntegral`, `IsFinite.of_isProper_of_locallyQuasiFinite`, `GeometricallyConnected.connectedSpace` and `UniversallyClosed.of_comp_surjective` are in the namespace `AlgebraicGeometry` at the pin, and `CommGrpObj` in `CategoryTheory`. The third takes an open map over a connected base; the product statement the README describes is the instance next to it.

## N02 — "after §3.10" and "following §4.13" read as positions

The two contract entries say the new unit stands "at the end of Layer 3 …, after the Bertini quotient `JacobianIsogenyFactor` of §3.10" and "at the end of Layer 4 …, following `bertini_smoothness` of §4.13" (lines 797–798 and 837–839). The units go after §3.14 and §4.25; "building on" would not be misread.

## N03 — "the statement file" is used before it is said what it is

The heading of §1.2 (d), the Examples of Layer 1 and Scope use "the statement file" and "the duals of the statement file"; at first use, say "the statement-file forms of DivisorClassesOnSurfacesOverFiniteFields Layer 10".

## N04 — Two letters carry two meanings

In the Check of §3.8 for an elliptic curve (lines 499–501), `E` is both the curve and the representing group of §3.7. In the unit for GroupSchemesOverABase, `A^(pⁿ)` is the set of `pⁿ`-th powers while `G^(pⁿ)` is the Frobenius twist.

## N05 — The plan lists §3.7 under a planned unit that its prerequisites do not name

The entry for the Bertini unit has §3.7 in `neededBy`; the prerequisites of §3.7 and its `*Needs:*` line reach it only through the unit for NeronModelsAndSemistableAbelianVarieties. Either is fine; they should agree.

## N06 — Ids the planned units will meet

The next free id of GroupSchemesOverABase Layer 4 on main, 4.10, is taken at the open head that adds TwistedBundlesAndHermitianPencils (read: "4.10 Multiplication by an invertible integer on a connected commutative group scheme"), and 4.26 and 4.27 of SchemeAndStackFoundations at the head that adds TwistedBundlesAndHermitianPencilsPartII. The design names layers only, so nothing changes now: the second to merge renumbers its addition and its citations.

## Questions for the author

- §3.6 (b) takes `m·1_G = e ∘ h` from ModularCurves §0.10, which constructs the fppf quotient "for a group scheme `G` as in §0.2" and proves representability for `G` affine. Here `G = D` is proper and not affine, and `H` is given, so only the exactness of `0 → ker h → G → H → 0` as fppf sheaves is used. Is that the reading of §0.10 intended, with fppf surjectivity of the faithfully flat `h` taken from descent? I could not find in §0.2 one sentence fixing the class of `G`.

## Adversarial table

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `Lie(G)`, scalar action through `ε ↦ aε` | `𝔾_m`; `μ_p` in char. `p`; `Spec k` | `(1+bε)(1+b′ε) = 1+(b+b′)ε`; `a` sends `b` to `ab`; `(1+bε)^p = 1+pbε = 1`, so `Lie(μ_p) = k` while `μ_p(k̄) = 1`; `0` | holds; the Check separates it from a definition through points | none |
| 1.1 transport against pullback | elliptic `E`, `P = (x₀, y₀)`, `σ` | `P ∘ Spec σ` is `x ↦ σx₀`; `id × Spec σ` pulls `(x−x₀, y−y₀)` back to `(x−σx₀, y−σy₀)` | same direction on both sides | none |
| 1.2 based, neutral | `ℙ¹ × ℙ¹` with `pr₂^*O(1)`, `pr₁^*O(1)` | first: fibres trivial, restriction to `{x}×T` is `O(1) ≠ 0`; second: restriction to `{x}×T` trivial, fibre degree `1 ≠ 0` | each condition is needed | none |
| 1.2 primitive | `E`, `P = O(Δ − {O}×E − E×{O})`, law with origin `O′ ≠ O` | on `{O}×E`: `[O] − 0 − [O] = 0`, based; at `(O′,O′)` primitivity gives `P|_{X×{O′}} = 2·P|_{X×{O′}}`, but that class is `[O′] − [O] ≠ 0` | fails for the moved law | none |
| 1.2 (c)(v) | `K/k` and `T′` over `K` | morphisms `T′ → D_K` over `K` = morphisms `T′ → D` over `k`; `D_K ×_K D_K = (D×D)_K`; geometric points of `T′` over `k` are over `K` | holds | none |
| 1.2 (c)(vi), (vii) | `T = Spec K`, `K` closed; product of two families | `t = id` gives one direction; a connecting `T` over `K` has a rational point, so `T_F` is connected for `F/K`; `(s,s′) ↦ L+L′`, `(t,t′) ↦ 0` | holds in both directions | none |
| 2.3 | `Spec k`; `ℙ¹`; elliptic; Enriques, char. 2, `Pic^τ = μ₂` | `Spec k`; `∐_ℤ Spec k` with `D = Spec k`; `D ≅ X`; `D = μ₂`, connected, finite, not reduced | holds; smoothness rightly not claimed | none |
| 2.3 route, `H⁰ = k` | smooth, proper, geometrically connected | `B ⊗ k̄` finite, reduced, connected spectrum, so `k̄`; `B = k` | holds | none |
| 2.4 | `Spec k`; `E`; `E₁×E₂`; `μ₂` case; nodal cubic with a smooth point | `0 = 0`; `1 = 1`; `2 = 2`; `Lie(μ₂) = k = H¹`; `D = 𝔾_m`, `Lie = k`, arithmetic genus `1` | holds without properness or smoothness of `D`, and for singular `X` | C04 |
| 2.4 kernel | `X[ε] → X` | units of `X[ε]` map onto units of `X` (split), so `H¹(O_X) → Pic X[ε]` is injective; a class trivial on `X` is based (`Pic k[ε] = 0`) and neutral | kernel is `Lie(D)` | none |
| 2.5 (a), (b) | `ℙ¹`; `E`, `L = O([z])` | image `{0} ⊂ ℤ`; `L − 1·[x′] = O([z]−[x])`, so `g(L) = z` and `g(ev(z)) = z` | holds | none |
| 2.5 (c), (c′) | supersingular `E`, `n = p` | `[p]` finite surjective, onto on `k̄`-points although `E[p](k̄) = 0` | (c′) true; (c) its case | none |
| 3.6 (a) | `μ_p`; `α_p × E`; char. 0 | `μ_p → Spec 𝔽_p`; projection to `E`, `D(k̄) = E(k̄)`; `q = id` | holds | none |
| 3.6 (b) | `D = μ_p`, `A = Spec k`; `D = A = Spec k`; `E×E → E` | `r = 0`, `r∘f = 0 = p·1_{μ_p}`, and `n = 1` fails; route gives `m = p`, `n′ = 1`, `n = p`; `n = 1`; `r∘pr₁` kills `{0}×E` | holds; `n` cannot be `1` in general; finiteness needed | none |
| 3.6 (b) arithmetic | `r = e∘s∘q_A∘(m·1_A)` | `q_A∘f∘m = q_A∘f∘e∘q_D = φ∘q_D`; `r∘f = e∘s∘φ∘q_D = e∘n′∘q_D = n′m·1_D` | holds | none |
| 3.7 | `dim X = 0`, `1`; `ℙ²`; `E₁×{0} ⊂ E₁×E₂` | `C = ℙ¹`, `0 → 0` injective, `g = id`; `g` iso; `D = Spec k → E` closed immersion; `u^*: k² → k`, `g` the projection, not finite | holds; injectivity on `H¹` is what is used | none |
| 3.8 (a) | `A = 0`; `A` elliptic | `C = ℙ¹`, `n = 1`; `C = A^∨`, `g₀` iso, `n = 1`; `g∘f = s∘ret∘ev∘g₀ = s∘g₀ = n` | holds | none |
| 3.8 (b) | `Spec k`; Enriques, char. ≠ 2 | `A = 0`; `Pic⁰ = 0`, `Pic^τ = ℤ/2`, `K_Y ∉ im f = 0`, `2K_Y = 0` | `n = 2` works, `n = 1` does not | none |
| 3.8 (c) | torsion `L`, `mL = ev(d)` | `u′^*(mL) = ev_Q(g₀d)`; `f(u′^*L) = ev_P(r(g₀d)) = ev_P(n₁d) = n₁m·L` | holds | none |
| 3.9 | `A = 0` over `𝔽_q`; POO04 Theorem 3.1 | `C = ℙ¹`, `n = 1`; for each `d` a smooth hypersurface with no smooth section of degree `≤ d` | degrees must depend on `X`; statement does not fix one | none |
| Unit for AlgebraicModuliForArithmeticGeometryPartII (i) | nodal cubic; valuative step | `G⁰ = 𝔾_m`, not proper; `X_V` regular, special fibre an integral Cartier divisor, `Pic X_V → Pic X_K` onto, extension lies in the open and closed `G⁰` | smoothness needed; route sound | none |
| same, (ii) | `E`, `O(Δ − {O}×E)`; finite type against variety | at `t`: `[t]−[O]`, at `O`: `O_E`; the converse takes `T = G⁰`, separated, so both forms agree | holds | none |
| Unit for GroupSchemesOverABase (i) | `μ_p`, `𝔾_a`, `α_p×E`; `A = k[x]/(x^(p²) − a)`, `a ∉ k^p` | `1`; `𝔾_a^(p)`; `E^(p)`; nilradical index over `k^perf` is `p²`: `n = 1` gives `k[y]/(y^p − a)`, not geometrically reduced, `n = 2` gives `k` | the bound must be taken over `k^perf`, as the route does | none |
| same, (ii) | `G → Q` | corestriction of a universal homeomorphism, finite; `Q` proper by descent along a surjection; pullback of an ample class along an affine map is ample | holds | none |
| Unit for SchemeAndStackFoundations (p) | `ℙ¹`, `n = 2` | `V` = quadrics through `x`, dimension 2; general member `x + y`, `y ≠ x` | smooth of dimension 0 through `x` | none |
| same, (q) and (p′) | `Z = ∅`, `T = {0}`; `X = ℙ¹ ⊂ ℙ¹`, `Z` the first-order point | `ζ_U(m+1)⁻¹`; `#H⁰(Z) = q²`, `#T = q − 1`, `ζ_{𝔸¹}(2)⁻¹ = 1 − 1/q`, density `(q−1)²/q³`, equal to the direct count `q⁻¹(1−q⁻¹)·(1−q⁻¹)`; in general `#T = q^N − q^(N−dim X) > 0` | positive density, sections in every large degree | none |
| Unit for NeronModelsAndSemistableAbelianVarieties (a), (b′) | `d = 0, 1, 2`; `E₁×{0}` | `H¹(L^(−n)) = 0` gives `H⁰` onto and `H¹` injective; `Hⁱ(Y, L^(−a))` sits between `Hⁱ(X, L^(−a))` and `H^(i+1)(X, L^(−a−n))`, zero for `i+1 < d`; projection not finite | holds, `n₀ = max(2, m₀)` | C02 |

## Verified sound

- **Principles.** No route-specific shortcut (the every-field forms are §3.9; the units are stated for every field, every proper `X` with `H⁰ = k`, every group scheme of finite type); no roadmap is planned again; supply runs one way (both checks below); no algorithm; no Lean file at this stage.
- **Sources, all nine targets sampled.** KLE05: Theorem 5.4 (line 1788, p. 37), Remark 5.6 and Exercise 5.7 (lines 1853, 1873, p. 39), Definition 5.9 (line 1977, p. 41), Proposition 5.10 (lines 1983–2001, pp. 41–42), Theorem 5.11 with (5.11.1) (lines 2002–2018, p. 42); the agreement of addition with the group law is on p. 43 (lines 2034–2049), inside the cited proof. BRI16: Lemma 2.9.1 and Proposition 2.9.2 (lines 1227, 1240, p. 26), Theorem 5.2.2 with the proper case of its proof (lines 2069–2086, p. 44). POO04: Theorems 1.1 and 1.2 (lines 56, 90, p. 2), Lemma 2.2 (line 154, p. 4), Lemmas 2.4 and 2.6 (lines 199, 232, p. 5), Theorem 3.1 (line 474, p. 9). MILJV: Theorem 10.1 (line 1232, printed p. 198 by the running heads) and its proof to p. 200. OAI26TCD: Lemma 13.1 and Proposition 13.2 (lines 3084, 3098, p. 62; proof to p. 63). OAI26lib: the classes Picard, Tangent, DegreeDivisible, PicVar, JacobianRetract and PicProjector read in their specification files, and the closed terms in the assembly file; each statement of §§2.3, 2.4, 2.5 (c), 3.8 matches its class, hypothesis by hypothesis. 23 locators checked, 22 hold, one corrected (C01).
- **Supplier citations.** All 50 cited sections were found under their ids on main, or at the open head that defines them for DivisorClassesOnSurfacesOverFiniteFields, ResolutionInPositiveCharacteristic and SchemeAndStackFoundations §4.27; for 28 the statement was read and covers the use, for the rest the heading and the named declaration (`smooth_of_charZero`, `surjectiveHom_flat`, `amplePowersAndFixedTwists`, `picard_infinitesimal_lifting`, `sectionPicardSplit`, `unramified_criteria`, `field_extension_descent`, `ample_serre_vanishing`, `hilbert90`, `picard_excision_sequence`, `generic_flatness`, `bertini_smoothness`, `cm_serre_duality`, `JacobianIsogenyFactor`). The Enriques Checks agree with AlgebraicModuliForArithmeticGeometryPartII §2.5, the nodal curve with its §2.1.
- **Planned additions (four).** Each supplier is on main; the named layers exist and end at §2.12, §4.9, §3.14 and §4.25; each statement is in its supplier's generality; none is stated already. Nearest existing statements: JacobianChallengePartII §1.1 (properness of `Pic⁰` for families of curves only), JacobianChallenge §E.3 (abelian varieties only), JacobianChallengePartII §4.1 (chains of families, projective `X`), GeometricSatakeAndFusion §4.9 (algebraically closed field only); Poonen's theorem is cited as a tool in three roadmaps and stated as a section in none. The README lists each under its supplier as a section the package adds.
- **Pins.** Opened: Mathlib `isCommMonObj_of_isProper_of_geometricallyIntegral` (AlgebraicGeometry/Group/Abelian.lean), `IsFinite.of_isProper_of_locallyQuasiFinite` (ZariskisMainTheorem.lean), `smooth_of_grpObj` (Group/Smooth.lean, needs `GeometricallyReduced`), `UniversallyClosed.of_comp_surjective`, `GeometricallyConnected.connectedSpace`, `CategoryTheory.CommGrpObj`; Tau Ceti `LineBundleClass`, `LineBundleClass.eulerDegree`, `Scheme.Modules.Cohomology` (Zariski `Sheaf.H` of the underlying abelian sheaf), `rigidifiedPicardFunctor`, `picardScheme` (under `HasPicardScheme`), `AbelianVariety` (proper, geometrically integral), `AbelianVariety.TangentSpace` (the Zariski tangent space at the origin), `finrank_tangentSpace_eq_dim`, `TauCeti.geometricallyConnected_of_section`, `Smooth.geometricallyIntegral_of_section`, `IsRegular.of_smooth`. All exist.
- **Dependency check.** `candidate: DivisorClassesOnSurfacesOverFiniteFieldsPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFields (the intake inserts it when its design is accepted)` and `depcheck: 111 roadmaps, 512 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check.** `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFields` and `sections: 0 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. The plan's prerequisites agree with the `*Needs:*` lines target by target.
- **Completeness.** Every theorem has its hypotheses and a locator or a route from cited sections; every section a `*Needs:*` line; every Check was recomputed and is true, and each tells the stated object from a named wrong one. The layers are the roadmap's own.
- Downstream use: §3.8 (a), the Jacobian retract that DivisorClassesOnSurfacesOverFiniteFieldsPartIII uses (the filed scope and the Downstream consumers), 9 clauses: infinite field → Mathlib; abelian variety → §1.1 and Tau Ceti's `AbelianVariety`; projective smooth geometrically connected curve with a rational point → Conventions and Mathlib; `K`-point and base change → Conventions; `A(i)` and its transport → §1.1; `Pic C′` and the action of `σ` → §1.1 and `LineBundleClass`; additive `f`, `g` → §§1.2 (c)(vi), 2.5 (b); `g∘f = n` → §§3.6 (b), 3.7 with the planned units; independence of `C`, `n` from `K` → the order of quantifiers in the statement.
- Downstream use: §2.3, representability, 6 clauses: projective, smooth, geometrically connected `X` with `x` → Conventions; commutative group scheme → Conventions (`CommGrpObj` over `Spec k`); projective and geometrically connected `D` → KLE05 Theorem 5.4 and the planned unit of AlgebraicModuliForArithmeticGeometryPartII; neutral, based, primitive → §1.2 (a); the universal property → §1.2 (b); the group → AlgebraicModuliForArithmeticGeometryPartII §2.1 and GroupSchemesOverABase §4.6.
- Downstream use: duality of §1.2 (b) against DivisorClassesOnSurfacesOverFiniteFields §10.4, 3 clauses: `0`-families → neutral and based at `0`; algebraic triviality over a connected, separated, quasi-compact scheme locally of finite type → a connected variety; `Dual(D, L)` → "dual with Poincaré class".
- Overlap check: read DivisorClassesOnSurfacesOverFiniteFields (open), JacobianChallenge (main and the open head with §E.8), JacobianChallengePartII, RelativeJacobiansAndIntegralCurveModels, TwistedBundlesAndHermitianPencils, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencilsPartIII; closed immersions of abelian varieties into Jacobians: JacobianChallenge §E.8 and NeronModelsAndSemistableAbelianVarieties §3.10 (not owned here, and §3.8 (a) uses neither); Frobenius images: GeometricSatakeAndFusion §4.9 over an algebraically closed field, the planned unit of GroupSchemesOverABase over every field; nothing else shared.
- Filed text: 9 sections and 3 additions compared; departures: none. Filed Addition 3 (c) is carried as §3.8 (a), in this roadmap and not in NeronModelsAndSemistableAbelianVarieties: its form (maps on points over every field, equivariant) is special to this roadmap, and the filed §8 (a) says the two are one statement. Part I's filed numbers are followed to §§10.1, 10.2, 10.4, 10.6 at its open head, and the filed section of ResolutionInPositiveCharacteristic to its §9.4 (c), both read there. Additions beyond the filed text (§2.5 (c′), §3.9, clauses (a′), (b′), (q), (p′), the classical sources) are true and sourced; the filed statements stay beside them.

Source independence: 17 passages compared with 6 sources, none shared (the longest common run is a five-word formula); largest share POO04, 9 of 33 key citations, then KLE05 with 8; contents compared with POO04 and KLE05 §5: independent (Kleiman's order 5.4, 5.9, 5.10, 5.11 is not the order of §§1.2, 2.3, 2.4, and the sections follow the filed text).

Research link: the Jacobian retract and the Picard functor of a pointed variety are the inputs of the finiteness of `Ш` for abelian varieties over global function fields (OpenAI 2026, Proposition 13.2, and its formal library); they rest on Kleiman 2005, Brion 2015, Milne 1986 and Poonen 2004. From the README's provenance section and the sources read.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI collection) meets the published-mathematics test for the point-level forms, which only that library states; §3.9 extends them to finite fields by Poonen, Ann. of Math. 160 (2004). Field: algebraic geometry. Other refereed background read: Kleiman, AMS 2005; Milne, Springer 1986; Brion, arXiv copy only. No author matches the pull request's.

## Not verifiable

- GAB01 (paywalled, recorded as uncertified): not read; see C01.
- The files of OAI26lib other than the specification files and the assembly file (Rep.lean, Tangent.lean, Degree.lean, Projective.lean, ReducedImage.lean, Project.lean and the files of §1.2) are not in the cache: the statuses "no class argument" and the recorded routes for them are carried from the filed text, unchecked.
- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Licence: the manifest records the two OpenAI sources (a public code repository under Apache 2.0, unrefereed) with licence class `author-page`, and MILJV, read from its author's own page, with `open-repository`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "dc5355a868b0c13bdeaecfd0d2ce7b9d202f0eea", "job": "REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFieldsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
