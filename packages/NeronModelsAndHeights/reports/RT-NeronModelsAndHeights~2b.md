<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48244#issuecomment-8141843258 -->
Red team round 2 pass b (claude) of d60dcf2

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (Stacks, 5; OAI26TCD, 4; OAI26lib, 5 from four files), none shared beyond a descriptive phrase of seven words; largest share OAI26lib, 35 of 45 distinct locators; contents compared with OAI26lib (a code repository with no table of contents, compared through the folders its file locators name: Layer 1 draws on two folders, Layer 2 on three, Layer 3 on four): independent. BLR90 could not be read.

**Research link:** Layers 2 and 3 state the Néron model, the Tamagawa counts and `q^χ(B, Lie 𝒜)` of the Birch–Swinnerton-Dyer formula over global function fields as OAI26TCD §1.2 writes it, which cites Tate (1966), Kato–Trihan and Geisser–Suzuki (2020); Néron models are those of Bosch–Lütkebohmert–Raynaud (1990). Rests on the README Summary and on OAI26TCD, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines are the classes `Neron`, `NeronIdentity` and `BaseTools` and the definition `volume` of the unrefereed OpenAI collection, read at commit 25d68c0. Field: arithmetic geometry. Fit: built on Tau Ceti's `NeronModel` and `projectiveLine`. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Round 1 raised no finding either; its nine small corrections and five
format notes are each repaired at this head (table below), and no repair introduced an error. The full
pass was run again on every statement of the README, of `Suggested.lean` and of the three units added
to NeronModelsAndSemistableAbelianVarieties: every boundary case computed holds, every cited supplier
section was opened again at main or at its open head and states what is used, and every library name
was found at the pins. Three small corrections and two format notes follow; none blocks.

Source independence: 14 passages compared with 3 sources (Stacks, 5; OAI26TCD, 4; OAI26lib, 5 from four files), none shared beyond a descriptive phrase of seven words; largest share OAI26lib, 35 of 45 distinct locators; contents compared with OAI26lib (a code repository with no table of contents, compared through the folders its file locators name: Layer 1 draws on two folders, Layer 2 on three, Layer 3 on four): independent. BLR90 could not be read.

Research link: Layers 2 and 3 state the Néron model, the Tamagawa counts and `q^χ(B, Lie 𝒜)` of the Birch–Swinnerton-Dyer formula over global function fields as OAI26TCD §1.2 writes it, which cites Tate (1966), Kato–Trihan and Geisser–Suzuki (2020); Néron models are those of Bosch–Lütkebohmert–Raynaud (1990). Rests on the README Summary and on OAI26TCD, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines are the classes `Neron`, `NeronIdentity` and `BaseTools` and the definition `volume` of the unrefereed OpenAI collection, read at commit 25d68c0. Field: arithmetic geometry. Fit: built on Tau Ceti's `NeronModel` and `projectiveLine`. No cited author matches the pull request's author.

## Earlier findings (round 1), verified at this head

Round 1 had no finding. Its small corrections and format notes, each checked against the text:

| item | status | witness at this head |
| --- | --- | --- |
| pass a, C01 (owner of H-projectivity) | repaired | Conventions, "Projectivity": "These notions are StableReduction §2.9, which ResolutionInPositiveCharacteristic §8.1 takes"; the route of §1.1(d)(i) cites §2.9 (c) and (b), the route of §2.2(b)(3) cites (c). §2.9 read at the head that adds ResolutionInPositiveCharacteristic: clauses (a)–(e) as cited. |
| pass a, C02 ((ii) follows from (ii′)) | repaired differently, reason holds | The declaration stays and its docstring says "it follows from `exists_closedPoint_card_residueField_gt`, applied to `π` … and to the generic point". The step needs irreducibility and dimension one, so it is a stated corollary, not a restatement. |
| pass a, C03 (Tau Ceti finiteness theorem) | repaired | Route of (ii′) and "From Tau Ceti" name `AlgebraicGeometry.Scheme.Hom.finite_setOf_natCard_residueField_eq`; at the pin (`TauCeti/AlgebraicGeometry/ArithmeticZeta.lean`) it takes `X : Scheme.{0}` over `Spec ℤ`, quasi-compact and locally of finite type, and `q ≠ 0`, as the README says. |
| pass a, C04 (the word quasi-projective) | repaired | Summary, §2.2(b)(2), §2.3(b)–(c) and two docstrings read "H-quasi-projective"; Conventions cite "Definition 29.41.1 (2) (01VW)" and set part (1) aside. |
| pass a, N01 and pass b, C05 (layer form of three needs lines) | repaired differently, reason holds | The lines now carry the ids ("Layer 1 (its section 1.12 on …, which this roadmap adds at the end of that layer)"). See N01 below. |
| pass a, N02 (two comparison sections missing from the needs of §3.4) | repaired | The needs line of §3.4 lists DivisorClassesOnSurfacesOverFiniteFields §§4.5 and 10.4 and AbelianSchemesAndArithmeticModuli §A1.3; the Layer 3 Dependencies say "for its comparisons only". |
| pass a, N03 (`hv` follows from `hφ`) | no change asked, none made | — |
| pass b, C01 (locality in the dual-number clause) | repaired | §3.4(b): "For `G` smooth, every ring `R` and every point `s : Spec R → S`"; FunctorOfPoints §5.1, "LRS comparison: sheaf of differentials", has no locality hypothesis. |
| pass b, C02 (Lie bundle owned twice) | repaired | Scope: "…the local freeness, rank and base change being taken from NeronModelsAndSemistableAbelianVarieties §1.13". |
| pass b, C03 (JacobianChallenge §E.2) | repaired | In the needs line of §2.2, the Layer 2 Dependencies and the route of (3) ("`A` is projective over `K` (JacobianChallenge §E.2)"). |
| pass b, C04 (`extendHom`) | repaired | §2.2(a) names `TauCeti.AlgebraicGeometry.Neron.Model.extend` and `Model.hom_ext`; both are in `TauCeti/AlgebraicGeometry/Neron/Model.lean`, and `NeronModel.extendHom` there is the case of two Néron models, as now said. |
| pass b, N01 (where (R₀)_k is used) | repaired | Step (i): "This is the only place where the route of (2) uses (R₀)_k". |
| pass b, N02 (process remark in Provenance) | repaired | "machine-written and not refereed", nothing more. |

No repair changed a statement of `Suggested.lean` (docstrings only), and the sentences the repairs added
were each recomputed in the table of the adversarial pass.

## C01 — The first example of Layer 1 removes "the places of degree one" from `ℙ¹_(𝔽_q)`, which under the README's own degree has none when `q ≠ p`

The Examples of Layer 1 give "the window of `ℙ¹_(𝔽_q)` minus the places of degree one" (line 340). The
Conventions define `deg v = log_p q_v`, over the prime field, and DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.1(a) proves that `deg B = log_p q` divides `deg v`; its own Check computes degree 2 for the place
`t = 0` of `ℙ¹_(𝔽_4)`. So for `q = p²` every place has degree at least 2, the set removed is empty, and
the example is the whole curve with no ends, which is not what it means to show. The smallest change:
"minus its `𝔽_q`-rational points (the places with `κ(v) = 𝔽_q`)". The other uses of "degree one"
(§1.1(b), §3.4 Checks) are over `𝔽_p` and are right.

## C02 — The volume of §3.4(c) is written for every commutative group, but its factor `q^χ(G)` is defined only for a smooth one

§3.4(c) opens "Let `B` be a base and `G` a commutative group over `X`", defines `χ(G)` "for `G` smooth"
and the local volume for every `G`, and then gives `volume(G, E) = q^χ(G) · ∏ vol_v(G)` with no
hypothesis (line 782). A reader takes the volume of `μ_p`, whose local volume the Check computes, to be
defined. The filed text (§4(c), board issue 45398) and the formal library (`volume` in
NeronModels/Volume.lean carries the smoothness instance) both ask `G` smooth. Add "for `G` smooth" to
the third bullet.

## C03 — (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6 is said to quantify over "the fields of universe 0"; it quantifies over the perfect fields of positive characteristic there

After §2.2(b) the README says that (R₀) is "a named input there that quantifies over the fields of
universe `0`" (lines 449–451). §10.6 at its open head reads: (R₀) is the statement that (R₀)_k "holds for
every such `k` in `Type`", such `k` being the perfect fields of positive characteristic. The conclusion
drawn is right, since the constant field of a base is finite, hence perfect of characteristic `p`; the
description is wider than the supplier's statement. Write "over the perfect fields of positive
characteristic of universe `0`, of which the constant field `k` is one".

## N01 — The three needs lines that name the added sections keep the layer form

They read "NeronModelsAndSemistableAbelianVarieties Layer 1 (its section 1.12 on …, which this roadmap
adds at the end of that layer)", and likewise for 1.13 and 2.10. I ran the section check on the README
as it stands: no finding. The repair's reason for not writing `§1.12` (the section does not exist in the
supplier until the unit is applied, so the plain citation does not resolve) holds. Once the units stand
in the supplier, the lines should read `NeronModelsAndSemistableAbelianVarieties §§1.12 and 1.13` and
`§2.10`, as the Dependencies paragraphs already do.

## N02 — §2.2 has one needs line for four clauses with different needs

Clauses (1), (3) and (4) are T1 and use neither ResolutionInPositiveCharacteristic §§8.1 and 9.2,
AbelianSchemesAndArithmeticModuli §§A1.5 and A3.2 nor DivisorClassesOnSurfacesOverFiniteFields §10.6;
only the route of (2) does, and §§4.5 and 10.4 serve the comparisons (d). The Layer 2 Dependencies
paragraph says so; the needs line could say it too ("for the route of (2) only", "for (d) only"), as the
needs line of §3.4 now does for its comparisons.

## Adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1(a) end maps | `ι_∞(T + T⁻²)`; `ι_e(T·T⁻¹)`; `2T − T⁻¹` reduced mod 3 | `T⁻¹ + T²`, coefficient of `T²` is `1` = coefficient of `T⁻²` in the source; `T^{±1}·T^{∓1} = 1`; `2T⁻¹ − T ↦ 2T⁻¹ + 2T = ι_∞(2T + 2T⁻¹)` | holds | none |
| §1.1(b) ends against the pin | `infinitySection = Spec(eval 0) ≫ polynomialChartι R 1`; `torusInclusion = Spec(toLaurent) ≫ polynomialChartι R 1`; `p = 2` | chart 1 is `D₊(X₁)` with coordinate `X₀/X₁ = T`; `infinity` is its zero, `[0 : 1]`, the end `0`; places of degree one of `ℙ¹_(𝔽_2)`: `0, 1, ∞` | Check holds | none |
| §1.1(c) over-covers | identity cover, torus minus `T = 1`; Frobenius | pull-back of the torus is the torus, not the smaller open; preimage of the torus is the torus, derivative `pT^{p−1} = 0`, generic fibre `Spec 𝔽_p(T)` over `𝔽_p(T^p)` | both Checks hold | none |
| §1.1(d)(i), first route | `k = 𝔽_4` over `𝔽_2`; `D = ∅`; `E : y² = x³ − x` over `𝔽_3` | `Spec 𝔽_4` is the closed point `t² + t + 1` of `ℙ¹_(𝔽_2)`, so `X` is H-projective over `𝔽_2`; with `D = ∅` the preimage of the torus still lies in `X = U`; `x³ − x = x(x−1)(x+1)`, branch values `1, 2` in the torus | holds | none |
| §1.1(d)(i), Lean | finite flat `f` to the integral `ℙ¹` | image closed and open, nonempty, so `f` is surjective; the generic point lies over the generic point of `ℙ¹`, in the torus | equivalent to the README | none |
| Lemma of §1.1(d) | `x = T`, `n = 1`, `T = a ∈ 𝔽_p`; `α ∈ 𝔽_(p²) ∖ 𝔽_p`; `n = 0`; `Z = ∅` in the second route | `a^p − a = 0`; `α^p − α ≠ 0` with `2 ∤ 1`; `AS_0 = 0`; empty product `n = 1 > 0` | holds | none |
| §1.1(d)(ii), (ii′) | `n = 0`; `Y = Spec 𝔽_q`; `Y = 𝔸¹_(𝔽_2)`, `n = 1`; `Line_2`, `n = 1` | `0! = 1`, no residue field has `≤ 1` elements, any closed point works; one closed point, no non-closed point, conclusion fails for `pⁿ ≥ q`; two points with `#κ ≤ 2`; `T² + T + 1` has `#κ = 4 > 2` | holds | none |
| §2.2(a) mapping property, `c_v` | `𝔾_(m,X)` with `T = X`; nonsplit `I₅`; `(ℤ/2)_X`; `A = Spec K` | units of `Γ(X, O_X) = k` miss a nonconstant `t`; Frobenius `−1` on `ℤ/5` fixes `{0}`, orbits `{1,4}`, `{2,3}`: `c_v = 1`, three components over `κ(v)`; `2`; Néron model `X`, `c_v = 1` | holds | none |
| §2.2(b)(3) | `A = Spec K`; `E₀ × X`; `U = {η}` | `U = X`, a closed immersion into `ℙ⁰_X`; `U = X`; `{η}` is not open (infinitely many places), so the statement is not vacuous | holds | none |
| §2.2(b)(4) and its route | `φ = id`; `R = Ô_v`; `R` the integers of `K_v(√ϖ)`, split `I₁`; `v` generic | regular; regular; `m_v R = m_R²`, `v_R(q) = 2`, `v_R(√ϖ) = 1` odd, no extension (NeronModelsAndSemistableAbelianVarieties §1.1, last Check, read); `0` cannot generate `m_R ≠ 0` | holds; hypothesis needed | none |
| Regularity of `φ` | closed fibre; generic fibre | `R/m_R` a field over perfect `κ(v)`; `[K : K^p] = p` from `dim Ω¹_(K/𝔽_p) = 1` (DerivedDeRhamCohomology §0.23, read), `x^(p^m) − ϖ` Eisenstein over `K` and over `F`, degrees `p^m` on both sides | holds | none |
| Cube clause of §2.2(c) | cube at `(x, y, −y)` | `x^* − (x+y)^* − (x−y)^* − 0^* + x^* + y^* + (−y)^* = 0`, `0^*L` trivial | the displayed identity | none |
| §2.3(b)–(c), `exists_identityModel` | `E₀ × ℙ¹`; split `I_n` at one place; `H ≅ j^*N` good; `T = ∅`; `(N, id)` with a disconnected fibre | `G = N`, cokernel `0`; index divides `n`; `j^*N` has connected fibres, so `j^*ι` is a bijective open immersion and `e′ = e ≫ (j^*ι)⁻¹`; vacuous; `N` not good | holds; `c.hom ≫ η^*ι = N.genericIso.inv` agrees with `genericIso : η^*N ≅ A` at the pin | none |
| §3.4(b) dual numbers, every ring | `𝔾_a` over `ℤ`; `𝔾_m` over `k × k`; `μ_p` over `𝔽_p` | `{bε} ≅ ℤ = Hom(ℤ·dx, ℤ)`; `{1 + bε} ≅ k × k`; kernel `𝔽_p` with `ω` of rank one, relative dimension zero | holds; smoothness needed for the rank only | none |
| §3.4(c) `χ` and volumes | `𝔾_m`; vector group of `O(1)` on `ℙ¹`; `E₀ : y² = x³ − x` over `𝔽_3`; `μ_p`; `(ℤ/2)_X`; trivial group, `E = ∅` | `χ = 1 − g`, `vol_v = (q_v − 1)/q_v`; `χ(O(1)) = 2`, `χ(O(−1)) = 0`, volume `q²`; points `(0,0), (1,0), (2,0), ∞`: `4`, `3·(4/3)² = 16/3`; `1/q_v`; `χ = 0`, `vol_v = 2`; `1` | every Check holds; C02 | C02 |
| `eulerCharBelow` at degree 2 | pin: `Σ_{i<n} (−1)ⁱ dim_k Hⁱ` | `n = 2` gives `h⁰ − h¹` | as the README says | none |
| unit 1.12 | identity; ramification index two; `ϖ ↦ 0` into `κ(s)[[t]]` | regular; `R/m_R²` not reduced, component group `ℤ/n → ℤ/2n`; not flat, excluded by regularity | holds; a Dedekind scheme of the supplier has dimension one, so the step "closed fibre of dimension zero" applies | none |
| unit 1.13 | `𝔾_m`; finite étale; vector group of `L`; `μ_p` over `𝔽_p` | rank one; `Lie = 0`; `ω = L^∨`, `χ(O(1)) = 2 ≠ χ(O(−1)) = 0`; rank one against dimension zero | holds | none |
| unit 2.10 | good reduction everywhere; split Tate curve, `ord(q) = n` | `T = ∅`, index one; `K^×/(R^× q^ℤ) ≅ ℤ/n = Φ(κ)` | holds | none |

## Declarations of `Suggested.lean`

| declaration | context (all binders in the signature) | README | each side |
| --- | --- | --- | --- |
| `genericSpec` | `(X) [IsIntegral X]` | Conventions | body `X.fromSpecStalk (genericPoint X)` |
| `IsHProjective`, `IsHQuasiProjective` | `{X Y : Scheme.{u}} (f)` | Conventions | Stacks 29.44.1 (2), 29.41.1 (2); bodies equal to the owner's at its open head, other namespace |
| `ResolutionByProjectiveModifications` | `(k : Type u) [Field k]` | Conventions | body equal to ResolutionInPositiveCharacteristic §8.1's |
| `exists_cover_etale_over_torus` | `p`, `k` finite of characteristic `p`, base binders, `U`, `hU` | §1.1(d)(i) | same |
| `exists_place_card_residueField_gt` | same, `n` | §1.1(d)(ii) | `p ^ n < Nat.card` is `deg v > n` |
| `exists_closedPoint_card_residueField_gt` | `F` finite, `g` quasi-compact and locally of finite type, `y₀ ∈ V` not closed, `n` | §1.1(d)(ii′) | same |
| `neronModel_isHQuasiProjective` | base binders, `hR`, `A`, `N` | §2.2(b)(2) | same |
| `neronModel_exists_open_abelian` | base binders, `A`, `N` | §2.2(b)(3) | same |
| `neronModel_existsUnique_extend_dvr` | `v` closed, `R`, `F`, `φ`, `hφ`, `g`, `hg` | §2.2(b)(4) | `∃!` is bijectivity of `N(s) → N(t)` |
| `exists_identityModel` | base binders, `A`, `N` | §2.3(c) | clause by clause, as above |

The elaborated types supplied with this pass were compared with the README statements: no binder is
lost, and nothing changed since round 1 but docstrings.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes, open head | yes: (a) integral, Jacobson, dimension one, finite closed sets, `deg B ∣ deg v`; (c) windows, covers, proper surjective maps are covers, finitely many points in a finite local ring | C01 |
| 1.1 | PadicDifferentialEquationsAndRigidCohomology §RD.5.6 | yes, main | yes: any field of characteristic `p`, finite fields allowed, étale off `H`, `f(D) ⊆ H` | |
| 1.1 | SchemeAndStackFoundations §0.8 | yes, main | yes: `etale_coordinates` | |
| 1.1 | AlgebraicCurves §12G | yes, main | yes: (i), extension from a dense open into a proper target | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, open head | yes: good groups, abelian varieties | |
| 2.2 | JacobianChallenge §E.2 | yes, main | yes: every such group scheme is projective | |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§1.1–1.5, 1.8–1.10 and 2.2 | yes, main | yes: 1.1 (and its last Check), 1.2, 1.8, 1.9, 1.10, 2.2 read | |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 (its section 1.12) | the unit this package adds | yes | N01 |
| 2.2 | SchemeAndStackFoundations §§0.8, 0.9, 0.21 and 4.13 | yes | yes: `flat_over_dedekind`, `generic_fibre_spreading`, `spreading_out_models`, `finite_presentation_limits` found by name | |
| 2.2 | DerivedDeRhamCohomology §0.23 | yes, main | yes: `[k : k^p] = p^(dim Ω¹)` when finite | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4 and 10.6 | yes, open head | yes | C03 |
| 2.2 | ResolutionInPositiveCharacteristic §§8.1 and 9.2 | yes, open head | yes: (R₀)_k for every field; 9.2 (c) asks the base smooth, H-projective, geometrically connected of dimension one | |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A1.5 and A3.2 | yes, main | yes | |
| 2.3 | GroupSchemesOverABase §0.2 | yes, main | yes: open, smooth, quasi-compact, connected fibres, base change | |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §2.1 | yes | yes: the open identity model over a connected Dedekind scheme | |
| 2.3 | NeronModelsAndSemistableAbelianVarieties Layer 2 (its section 2.10) | the unit this package adds | yes | N01 |
| 2.3 | SchemeAndStackFoundations §0.8 | yes | yes: `rational_point_component` | |
| 2.3 | ResolutionInPositiveCharacteristic §8.1 | yes | yes | |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | |
| 3.4 | StableReduction §0.1 | yes, main | yes | |
| 3.4 | SchemeAndStackFoundations §§0.8, 2.5, 2.6 and 3.8 | yes | yes: `invariant_differentials` for a group scheme over any `S` | |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes | yes: `affine_colie`, rank | |
| 3.4 | NeronModelsAndSemistableAbelianVarieties Layer 1 (its section 1.13) | the unit this package adds | yes | N01 |
| 3.4 | FunctorOfPoints §5.1 | yes, main | yes, for every `x : Spec A → X` over `R` | |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §§4.5 and 10.4 | yes | yes: dimensions over `𝔽_q`, as here | |
| 3.4 | AbelianSchemesAndArithmeticModuli §A1.3 | yes, main | yes | |
| unit 1.12 | SchemeAndStackFoundations §§0.9, 0.15 and 0.21 | yes | yes: `popescu_desingularization` for Noetherian rings | |
| unit 1.13 | SchemeAndStackFoundations §§0.8, 2.5, 2.6 and 3.8; StableReduction §0.1 | yes | yes | |
| unit 2.10 | its own 1.1, 1.4, 1.8, 1.9, 1.10, 2.1, 2.2 | yes | yes | |

The dependency check printed:

```
depcheck: 178 roadmaps, 1074 edges, 0 problem(s)
```

The section check printed:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Declarations read: 11 of 11 (4 definitions, 7 theorems). Targets read: 4 sections in 14 lettered parts
  and the 3 supplier units, every line. Checks tested: 35 (README 28, units 7), none false, none vacuous.
  Sibling and supplier citations checked: 30 rows above. Library names opened at the pins: 33 Tau Ceti
  and 9 Mathlib, all present with the namespaces written (among them
  `Derivation.cotangentDualBaseChangeEquiv` in `TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/BaseChange.lean`,
  for a bialgebra with finite projective cotangent space, as the README says).
- Locators verified: Stacks, Morphisms 29.35.12 (02G1), 29.41.1 (01VW), 29.44.1 (01W8), 29.44.7 (01WE)
  (Stacks lines 3148, 4233, 4637, 4697) and Groupoids 39.6.3 (047I) (line 326 of the Groupoids text);
  OAI26TCD §1.2 on p. 2, §13.2.1 on p. 64, Definition 13.6 and Lemma 13.7 on p. 65 (OAI26TCD lines 52,
  3170, 3215, 3226; the quasi-projective product at line 3247); OAI26lib, the class `Neron` (OAI26lib
  line 20), `IdentityModel` and `NeronIdentity`, `BaseTools`, and `lieEuler`, `localVolume`, `volume`,
  each agreeing with the README section that cites its file.
- Headline theorems: covers étale over the torus; places and closed points of large degree; Néron models
  over a base, clauses (1)–(4); identity models. All are stated except clause (1), which the module
  docstring names as NeronModelsAndSemistableAbelianVarieties §1.9, stated in that roadmap; Layer 3 has
  definitions only, and the docstring says so. No padding, no stand-in, no `True`, no sorry'd data, no
  `set_option`, `theorem` throughout.
- Supplier units: Layer 1 of the supplier on main ends at 1.11 and Layer 2 at 2.9; 1.12, 1.13 and 2.10
  are used nowhere in it and cited nowhere after a bare section sign. Each unit is in the supplier's
  generality, has a needs line, no record line and no gap wording, and its statement follows from the
  sections it cites by the route written. ArakelovGeometryAndAbelianHeights lists the rank and base
  change of `ω_G` for a smooth commutative group as an interface it imports "from abelian schemes and
  Néron models", under its supplier contracts and with no section id: 1.13 gives that interface an owner
  and duplicates no section. StableReduction and the supplier already cite each other on main; unit 1.13
  cites StableReduction §0.1, which needs nothing of the supplier, so no cycle of sections arises.
- Ownership: no declaration of `Suggested.lean` has the fully qualified name of a declaration of a
  readable roadmap. None of the four roadmaps this one cites at an open head cites it back.
  AbelianDualityAndLifting, named as planned, is a package on the board.
- Policy: the change is the package folder alone (README, `Suggested.lean`, three units,
  `additions.json`, `metadata.toml`, two reports). No pull-request number, process word, machine path or
  source line number in the README, the Lean file or the units.
- Filed text: 4 sections compared (§§1–4 of board issue 45398, with the additions (A1)–(A3), the conventions and the end goal); departures: none. The rows `corrected: F01` for §2(b), §2(c) and §3(c) were checked against that finding of the first design review (clause (2) had no route without (R₀); the multiplication and cube clauses are AbelianSchemesAndArithmeticModuli §§A3.2 and A1.5) and are no departure; C02 above restores a filed hypothesis.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud §1.2, Definition 1, p. 12: paywalled, recorded as uncertified; the locator
  is the one the supplier's §1.1 and the pinned Tau Ceti docstring give.
- Whether clause (2) of §2.2(b) needs (R₀)_k for its truth (both round-1 passes asked, recalling
  Bosch–Lütkebohmert–Raynaud §6.4): the book cannot be opened, the repair's answer stands, and the
  design's report already names the unconditional statement as work outside this roadmap.
- Steps (ii)–(iv) of the formal library's construction of the model `Y` (status T2): the files were not
  followed proof by proof.
- `Suggested.lean` was not elaborated again; no Lean command is given for this pass.

## Source issues

- none

## For the human reviewers

- **Licence.** `neronModel_existsUnique_extend_dvr` writes `R`, `F`, `φ` and the ideal hypothesis as the field `dvr` of the class `Neron` does (OAI26lib line 31–35), and §2.3(b) lists the fields of its `IdentityModel` in order; the manifest records Apache-2.0.
- **Not tested.** OAI26lib, the source with the largest share of locators, is a code repository with no table of contents; wording was compared on four of its files, arrangement on folder names only. BLR90 was not read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d60dcf2f135bc45dc8a8a1ff8fec7c7709c90254", "job": "RT-NeronModelsAndHeights~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
