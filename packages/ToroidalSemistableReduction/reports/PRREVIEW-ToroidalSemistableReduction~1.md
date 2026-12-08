# Review of ToroidalSemistableReduction (pull request #4807 at 4040771)

**Verdict:** accepted

**Summary.** I found nothing that needs changing before human approval: the README's statements, the two theorems in `Suggested.lean` and the definition they rest on are correct as stated, every sampled locator in Karu, Abramovich–Karu, Kawamata, T. Saito, Illusie–Temkin, Casalaina-Martin and Kollár–Nicaise–Xu supports the claim made at it, and the supplier citations resolve with no supplier later in the merge order. There are two small corrections, neither blocking: the consumers list says Kollár–Nicaise–Xu use 8.3–8.5, and ConeComplexesAndSubdivisions assigns this roadmap a general combinatorial theorem that the README here says it will not state. There is one question for the author, and nothing beyond the approval itself is left for the human reviewers.

## C01 — The consumers list says Kollár–Nicaise–Xu use 8.3–8.5, but their paper uses only the one-dimensional case

The Downstream consumers list (line 1379) reads "Compactifications of moduli of higher-dimensional varieties (Kollár–Nicaise–Xu) use 6.2 and 8.3–8.5". A reader who follows that citation will not find any use of semistable reduction over higher-dimensional bases. Kollár–Nicaise–Xu work over one-dimensional bases throughout. Their paragraph 16 takes a log resolution and a root cover and then invokes KKMS §IV.3, which is 6.2. They cite neither Abramovich–Karu nor Karu. The smallest fix is to restrict the parenthetical to 6.2. Alternatively, keep 8.3–8.5 and cite a source that does use them; Abramovich–Karu §0.7, which motivates mild reduction by moduli theory, would do.

## C02 — ConeComplexesAndSubdivisions assigns this roadmap the combinatorial semistable reduction in every relative dimension, which this README says it will not state

At the head of its open pull request, ConeComplexesAndSubdivisions' Scope and ownership (its README, lines 1497–1501) assigns this roadmap "semistable reduction of morphisms of schemes and the combinatorial statement over a base of dimension at least two (Abramovich–Karu, Conjecture 8.4; Karu, Conjecture 1.5; Adiprasito–Liu–Temkin, Theorems 2.7 and 3.3)". The Scope and ownership section here (lines 1430–1435) says the opposite: Conjecture 8.4 and Adiprasito–Liu–Temkin are named but are not targets, and the combinatorial statement is proved only in relative dimension at most three (2.3). A reader of either roadmap cannot tell who owns Adiprasito–Liu–Temkin, Theorem 2.7. This README is the self-consistent one. The smallest repair is in the ConeComplexesAndSubdivisions scope line: narrow the attribution to Karu's case of relative dimension at most three and say that the general statement belongs to neither roadmap. If this roadmap is instead meant to own the general theorem, it needs a target for it.

## Questions for the author

- 6.2 is not stated in `Suggested.lean`. The module docstring explains that the blow-up form used for 6.4 does not apply because `X ×_R R′` need not be integral. Yet in the Check of 6.2, `X′` (two copies of `Spec R′`) is exactly the blow-up of `X ×_R R′` along `(y, s)`, and the pinned Tau Ceti defines blow-ups on any scheme. Is a blow-up form of 6.2 in residue characteristic 0, stated like `semistableReduction_curve` with semistable coordinates over the closed point, out of reach on purpose? What stopped me from settling it: the only supplier statement on composites of blow-ups (LocalUniformization §3.2) is for integral schemes.

## Verified sound

| Statement | Instances tried | Values computed (roadmap) | Values computed (source or library) | Result |
|---|---|---|---|---|
| 0.1 integrality criterion | a ray u positive on `t₁`, `t₂` | `b₂ = βt₁ − αt₂ + f ∈ P`; Kato's form forces `u(f) ≥ αβ > 0` against `u(f) = 0` | CR.5:log-algebra.2 *Integral morphisms*, the `(a₃, a₄, b)` form | holds |
| 0.3 saturation of pushouts | `t = x²` along `s²`; `t = xy` along `s²` | `x − s ∉ M`, `2(x − s) = 0 ∈ M`; `⟨x, y, s ∣ x + y = 2s⟩` saturated | 0.2 (ii) fails (value 2), holds (values 1) | holds |
| 1.2 semistable subdivisions | quadrant, `ℓ = a + 2b`, m = 2 | `[ℤ² : N^(4)] = 4`; `⟨(4,0),(0,2)⟩` of index 8; star at `(2,1)`: determinants 4, 4 = covolume | Saito L2.3 (2), L2.5 (2); KKMS III 4.1 as cited by Saito and Abramovich–Rojas | holds |
| 1.3 dilations | running witness, m = 2 | `⟨(2,0),(1,1)⟩`, `⟨(1,1),(0,2)⟩` determinant 2 = index; in basis `(1,1)`, `(1,−1)`: −1 | Saito proof of L2.3 (3) cites KKMS III Ex. 2.3 | holds |
| 2.2 lattice step | quadrant, `ℓ = a + 2b` | `m_ρ = lcm(1,2) = 2`; induced lattice `2ℤ × ℤ`; `(2,0)`, `(0,1)` ↦ 2 | AK proof of P5.1: `m_i = lcm_j m_ij` | holds |
| 2.3 Karu's complex theorem | AK §8.2 cone; Karu Ex. 5.1 | determinants of `⟨w,e₁,e₂,e₂+e₄⟩`, `⟨w,e₁,e₁+e₄,e₂+e₄⟩` = ½; `½Σv ↦ 2u₁ + u₂` | Karu §5 (`Σ_j α_ij ∈ ℤ`), Ex. 5.1, printed p. 120 | holds |
| 3.2 local count | `t = x³` along `s³` over ℚ; `t = x²y` along `s²` | `|T| = 3`, two points (ℚ, ℚ(ζ₃)); `T = 0`, fibre `κ[w]/(w²)`, one point | `(3, −3)` gives ℤ/3; `(2, 1, −2)` primitive | holds |
| 3.3 local Kummer covers | `s^p = x(1+x)`, p ≥ 3; `m = (p,p)` | `(s − a)^p − (x + ½)²` singular at `x = −½`; `(s₂ − y − s₁)^p = 0` | own computation; the route of 3.3 | holds |
| 4.1 weak semistability, base change | `xy = ϖ²` | `1 ↦ (1,1)` meets 0.1 (ii), 0.2 (ii); fs product = ordinary product | AK Def 0.1 (1)–(5); IT Rem 3.6.6 | holds |
| 4.2 dictionary | `x²y` over `A¹` | ray `e₁ ↦ 2`: `ℤ → 2ℤ` not onto; fibre not reduced along `x = 0` | AK L4.1, L5.2 (lattice points onto lattice points) | holds |
| 4.4 coordinates, `HasSemistableCoordinatesAt` | `x²`; `(x, xv)`; `y² − x²(x+1)` | `u·x²`: one factor in `𝔪²` or two associates; two blocks need two associates of x; f prime locally | formal `uv` exists (Karu Conj 1.3, formal sense) | holds; Zariski form stronger, as stated |
| 5.1 semistable pairs | `x² = π`; `y(x^p − t) = π` over `𝔽_p(t)` | regular, `X_K` smooth, `D = V(x)`, `X_s` non-reduced; component `x^p = t` not smooth | Saito Def 1.6 p. 6; characterization p. 7 omits reducedness | README right; source issue below |
| 5.2 strict semistability | `ℤ_(p)[x,y]/(xy − p)` | `p = xy`, components `V(x)`, `V(y)`, product ideal `(p)` | SSF `Formal.DeJong.SemistableConditions` (its Suggested.lean) | holds |
| 6.1 Saito's theorem | `x²y = π` | `c₀ = 2`, `N^(2) = ℤ × 2ℤ`, generators `(1,0)`, `(0,2)` at height 2; `xw = ϖ` | Saito T1.8 (divisible by e), T2.9 (1) index e, (2) further extensions | holds |
| 6.2 residue characteristic 0 | `R[y]/(y² − π)` | e = 2; `y² = s²` two components; `X′` = two copies of `Spec R′` | KNX ¶16 (KKMS §IV.3, further base change) | holds |
| 6.4, `semistableReduction_curve` | π = id; `y² = t`; `t = x²y` | `B′ = B`, `I = ⊤`, l = 1; e′ odd: fibre `u² = 0`; `s² = t(t−1)`: fibre reduced | CM Thm 3.1 p. 78 (blow-up of I trivial off the fibre); Karu Thm 1.1 p. 111 | holds; type matches README |
| 7.1 Kawamata covers | `P¹`, D a point, m = 2, M a point | branch points D and `H₁₁`; Riemann–Hurwitz gives genus 0 | Kawamata Thm 17 p. 262 (`m_i ∣ m_ij`); AK L5.6 (index `m_i`) | holds |
| 7.2 base change along the cover | `t = x²y`, m = 2 | normalization of `x²y = s²` is `xw = s` | AK P5.9 (ii): `N_σ ∩ f⁻¹(N′_τ)` | holds |
| 7.3 Cartier covers | `P(1,1,2) × P²`, one H per component | `N′ = {b ≡ c ≡ d mod 2}`, determinant −8, index 4: mult 2; four covers: index 8, mult 1 | AK P7.1, L7.2 (lattice of primitive vectors) | holds |
| 8.2 saturation by alteration | S a field; DVR with `x²y = π` | h = id; `h = R[s]/(s² − π)` | IT Thm 3.7 (alteration, S′ regular, W′ snc, fs base change saturated) | holds |
| 8.3 weak semistable reduction | f = id, Z snc | `S′ = S`, `X′ = X` | IT Thm 3.10, Rem 3.10.1 (i)–(ii) | holds |
| 8.4 Abramovich–Karu | relative dimension 0 | cell maps isomorphisms ⇒ strict log smooth ⇒ étale ⇒ isomorphism | AK Thm 0.3; CM Thm 9.1 p. 106 (projective alteration and modification) | holds |
| 8.5, `semistableReduction_relDim_le_three` | B a point; relative dimension 0, 1 | m = 0 gives resolution; l = m; at most one block of size 2 | Karu Conj 1.3 p. 112, Thm 1.6 p. 114 (proper; AK Conj 0.2 projective) | holds; type matches README |
| Downstream consumers, KNX | KNX §2 | README: KNX use 6.2 and 8.3–8.5 | KNX ¶16: one-dimensional base, KKMS §IV.3 only | C01 |
| Scope, Adiprasito–Liu–Temkin | CCS scope, lines 1497–1501 | README: ALT 2.7 and AK Conj 8.4 not targets | CCS: "for ToroidalSemistableReduction" | C02 |

- Source locators checked against the text: about 60, in 12 sources (Karu 12, Abramovich–Karu 27, Saito 12, Illusie–Temkin 9, Casalaina-Martin 5, Kawamata, KNX, ALT, Abramovich ICM, Abramovich–Rojas, Abramovich–Denef–Karu, Stacks 00R4).
- Library declarations opened at the pin: Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver`, `TauCeti.AlgebraicGeometry.IsRegular`, `Scheme.IdealSheafData.blowup`, `blowupToBase`, `isPullback_blowupMap_of_flat`, `isIso_blowupToBase_restrict_of_disjoint_support`, `TauCeti.AlgebraicGeometry.IsModification`, `CategoryTheory.CommMon.isProper_relativeProjToBase`, `TauCeti.specialFiberι`; Mathlib `Scheme.IdealSheafData.support`, `Scheme.Hom.normalization`, `IsIntegralClosure.isDedekindDomain`, `IsIntegralClosure.finite`. There is no predicate for projective morphisms over a non-affine base, and no log structure or cone complex carrier, in either library at the pin.
- Cross-roadmap citations resolved: ConeComplexesAndSubdivisions (open head) 25 sections; ToroidalEmbeddings (open head) 22 sections, including the Checks cited; CrystallineCohomology CR.5:log-algebra.1–4 named items; AdicCoefficientsAndComparisonsPartII §§0.2–0.9, 4.1, 4.5, 4.8, 6.1, 6.2; SchemeAndStackFoundations §§0.21, 4.12, 4.13, 4.17, 4.20 and its `Formal.DeJong` declarations; AbhyankarLemma §0.2; ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5, 5.6, 7.7; LocalUniformization §3.2 (open head); StableReduction §§2.5, 4.1; consumers LPV.7a, NeronModels §§3.1, 3.10, TropicalAndBerkovichArithmetic §2.10.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 49 roadmaps, 193 edges, 0 problem(s)`. Nothing is changed outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` reports two `sorry` warnings and nothing else. `#check @` of the three declarations matches README 4.4, 6.4 and 8.5. The file has no section variables. The one-tactic probe was decided by reading: one definition with a real body and two deep theorems, so no padding.
- Declared gaps: both slugs appear in `plan.json` and in the README contracts. Saturated morphisms are absent on main, and ConeComplexesAndSubdivisions Layer 10's standing hypothesis (the intersection property) is confirmed.
- Downstream use: the theorem of Kempf–Knudsen–Mumford–Saint-Donat (`semistableReduction_curve`, README 6.4), 10 clauses: field → Mathlib `IsAlgClosed`, `CharZero`; nonsingular curve → `IsIntegral`, `IsSeparated`, `LocallyOfFiniteType`, `QuasiCompact`, Tau Ceti `IsRegular`, `topologicalKrullDim`; closed point → `IsClosed`; smooth off o → `Smooth`, `morphismRestrict`; cover → `IsFinite`, `Surjective`, preimage; ideal sheaf → `IdealSheafData`, `support`; blow-up → Tau Ceti `blowup`; regularity → `IsRegular`; fibre → 4.4 `HasSemistableCoordinatesAt`; route → 6.3, 6.1, 5.4, RSCZ §§5.1, 5.5, 5.6, LocalUniformization §3.2, `isPullback_blowupMap_of_flat`.
- Downstream use: Karu's theorem (`semistableReduction_relDim_le_three`, README 8.5), 8 clauses: projective over k → Tau Ceti `IsProjectiveOver`; generic fibre → `GeometricallyIntegral`, `fiberToSpecResidueField`, `genericPoint`; relative dimension → `topologicalKrullDim`; alteration → `Surjective` plus `IsFinite` over an open; modification → `IsIso` over an open W plus surjective f′ (the "two forms agree" paragraph of 8.5); semistability → 4.4; route → 2.3, 7.1, 7.2, 8.4.
- Downstream use: T. Saito's theorem (README 6.1, not statable), 7 clauses: toroidal scheme → ToroidalEmbeddings §2.2; toroidal morphism → §7.1; extension and `e(R′/R)` → SSF §4.20; fs base change → CR.5:log-algebra.2; complex of the base change → 3.2 with ConeComplexesAndSubdivisions §2.4; toroidal blow-up → ToroidalEmbeddings §§5.2, 5.4; Zariski semistable pair → 5.1, 5.3.

Overlap check: read ToroidalEmbeddings, ConeComplexesAndSubdivisions, NormalizedLinksAndModelFunctions, ToricWeakFactorization, WeightedBlowUps (open), AdicCoefficientsAndComparisonsPartII, LefschetzPencilsAndVanishingCycles, SchemeAndStackFoundations, StableReduction (main). Shared objects and their owners: cone complexes, subdivisions and lattice alterations → ConeComplexesAndSubdivisions; toroidal schemes, Σ_f and toroidal blow-ups → ToroidalEmbeddings; equidimensionality and reduced fibres in characteristic 0 → ToroidalEmbeddings §§7.2–7.3, compared in 4.3; toroidalization → AdicCoefficientsAndComparisonsPartII §6.1; strict semistability → SchemeAndStackFoundations §4.20; curves → StableReduction Layers 7–8. The general combinatorial theorem (ALT 2.7) is assigned here by ConeComplexesAndSubdivisions and declined here (C02).

Source independence: 21 passages compared with 9 sources, the longest shared run 7 tokens, all of it formula (IT Thm 3.10 against 8.3, "modification X′ → (X ×_S S′)^pr of the proper transform"); largest share abramovich-karu2000, 33 of about 136 locators; contents compared with abramovich-karu2000 §§0–8: independent. Its §8 combinatorics comes first here (Layers 1–2), its §2 toroidalization comes last (8.1), and Layers 0, 5 and 6 have no counterpart.

Research link: Layers 6 and 8 state the semistable reduction theorems of Kempf–Knudsen–Mumford–Saint-Donat (1973), T. Saito (2004), Abramovich–Karu (2000), Karu (2000) and Illusie–Temkin (2014). Kollár–Nicaise–Xu (2018, ¶16) use the one-dimensional case for semistable extensions. This rests on the README's references and knx2018 ¶16.

## Not verifiable

- kkms1973 (uncertified): Ch. II theorem p. 53, Ch. II Lemmas 1–2 pp. 102–103, Ch. III Thm 4.1 p. 161, Ch. III Ex. 2.3, Ch. IV §3 checked only against the citations of Casalaina-Martin, T. Saito, Abramovich–Rojas and KNX, which agree.
- tsuji2019 (uncertified): cited only through Illusie–Temkin Rem 3.6.2 and Prop 3.6.4, which I read.
- yoshioka1995 (uncertified, Master's thesis): cited only for T. Saito's attribution, which I read.

## Source issues

- **Error** in saito2004 at the characterization after Definition 1.6, printed p. 7 (UTMS 2001-27): the source says that over a perfect residue field, semi-stability is equivalent to regularity, flatness, a normal-crossings complement of U and smooth generic fibre with relative normal-crossings boundary; it should also require a reduced special fibre, since `O_K[x]/(x² − π)` (char K ≠ 2) meets every listed condition and is not semi-stable; affects nothing.

## For the human reviewers

- none
