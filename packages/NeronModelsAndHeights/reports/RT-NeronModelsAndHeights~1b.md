<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48244#issuecomment-8139705243 -->
Red team round 1 pass b (claude) of 7ed615f

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (OAI26lib, five files; OAI26TCD; Stacks), none shared beyond a descriptive phrase of six words; largest share OAI26lib, about 45 of about 62 locators; contents compared with OAI26lib through the folders its file locators name (it is a code repository with no table of contents, and five of its files were read): independent, the three layers each drawing on several folders and Layer 3 depending on neither of the others.

**Research link:** Layers 2 and 3 state the Néron models, Tamagawa counts and Lie Euler characteristic entering the Birch–Swinnerton-Dyer formula over global function fields as OAI26TCD (OpenAI, 2026), §1.2 and formula (1.1), writes it; Néron models are those of Bosch–Lütkebohmert–Raynaud (1990). Rests on the README and on OAI26TCD, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines are the classes `Neron`, `NeronIdentity` and `BaseTools` of the unrefereed OpenAI collection, read at commit 25d68c0. Field: arithmetic geometry. Fit: built on Tau Ceti's `NeronModel` and `projectiveLine`. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every statement of the README, of `Suggested.lean` and of the three units added
to NeronModelsAndSemistableAbelianVarieties was instantiated on its boundary cases and held; every
supplier section cited exists and states what is used; every library declaration named exists at the
pins. Five small corrections and two format notes follow, none blocking, and one question for the author.

Source independence: 14 passages compared with 3 sources (OAI26lib, five files; OAI26TCD; Stacks), none shared beyond a descriptive phrase of six words; largest share OAI26lib, about 45 of about 62 locators; contents compared with OAI26lib through the folders its file locators name (it is a code repository with no table of contents, and five of its files were read): independent, the three layers each drawing on several folders and Layer 3 depending on neither of the others.

Research link: Layers 2 and 3 state the Néron models, Tamagawa counts and Lie Euler characteristic entering the Birch–Swinnerton-Dyer formula over global function fields as OAI26TCD (OpenAI, 2026), §1.2 and formula (1.1), writes it; Néron models are those of Bosch–Lütkebohmert–Raynaud (1990). Rests on the README and on OAI26TCD, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines are the classes `Neron`, `NeronIdentity` and `BaseTools` of the unrefereed OpenAI collection, read at commit 25d68c0. Field: arithmetic geometry. Fit: built on Tau Ceti's `NeronModel` and `projectiveLine`. No cited author matches the pull request's author.

## C01 — The dual-number clause of §3.4(b) asks the ring to be local, and nothing in its route or its supplier uses that

The clause (README line 743) identifies `s^*Lie G` with the kernel of `G(s[ε]) → G(s)` for `s : Spec R → S`
with `R` local, and the Comparisons of §3.4 (lines 790–794) then say that the same identification for
every ring is outside this roadmap. A reader concludes that the comparison of the volume of §3.4(c) with
the sheaf of dual-number points over affine opens of `X` (rings that are not local) still lacks its
pointwise input. It does not: the supplier the route cites, FunctorOfPoints §5.1, states under "LRS
comparison: sheaf of differentials" that for `X` over `Spec R` and any `x : Spec A → X` the tangent space
is `Hom_A(Γ(Spec A, x^*Ω_(X/R)), A)`, with no locality hypothesis; applied to `G ×_S Spec R` over `Spec R`
with base change of `Ω¹` and of the dual of a finite locally free sheaf, it gives the clause for every
ring `R`. The smallest change: drop "with `R` local" in the clause, and let the Comparisons say that what
remains outside this roadmap is the naturality in `R` (the sheaf statement), not the identification over
one ring.

## C02 — "Scope and ownership" lists the Lie bundle of a smooth group both among what this roadmap owns and among what it leaves to NeronModelsAndSemistableAbelianVarieties §1.13

The fourth "owns" bullet (line 909) claims the invariant differentials and the Lie bundle of a smooth
commutative group; the second "leaves" bullet (lines 918–921) gives the Lie bundle of a smooth group
scheme with its rank and base change to §1.13 of the supplier, the unit this package adds there. An
implementer cannot tell where local freeness, rank and base change are to be proved; the route of §3.4
(lines 778–780) already answers "in §1.13". The smallest change: let the "owns" bullet read that §3.4 owns
the dual-number clause, the Euler characteristic `χ(G)` and the volumes over a base, with the Lie bundle
taken from §1.13.

## C03 — The route of §2.2(b)(3) starts from a closed immersion `A ⊆ ℙⁿ_K`, and the `*Needs:*` line of §2.2 does not list the section that gives it

The route (line 470) needs every abelian variety over `K` (a proper geometrically integral group scheme,
Tau Ceti's `AbelianVariety`) to be projective. That is JacobianChallenge §E.2, which the Conventions
(line 86) and the supplier contracts cite, but the `*Needs:*` line of §2.2 (lines 562–579) and the Layer 2
Dependencies paragraph do not, so the edge from the T1 route of clause (3) to its input is missing where
the build order is read. Add `JacobianChallenge §E.2` to both.

## C04 — `NeronModel.extendHom` is cited for extension from an arbitrary smooth group, but it extends between two Néron models

The API bullet "Extension of homomorphisms" of §2.2(a) (lines 388–394) takes a smooth commutative group
`H` over `X` that need not be a Néron model and names Tau Ceti's
`TauCeti.AlgebraicGeometry.Neron.NeronModel.extendHom` for it. At the pin that declaration
(`TauCeti/AlgebraicGeometry/Neron/Model.lean`) has the signature
`(M : NeronModel j A) (N : NeronModel j B) (φ : A ⟶ B) : M.model ⟶ N.model`, the case in which `H` is
itself a Néron model; its body is `N.extend M.model M.smooth _`. The declaration that covers the bullet is
`NeronModel.extend` (any smooth test object), with additivity by `NeronModel.hom_ext` as the bullet's own
sentence says. Name `extend` there, or say that `extendHom` is the case of two Néron models.

## C05 — Three `*Needs:*` lines cite the supplier's new sections by layer and description while the rest of the text cites them as §§1.12, 1.13 and 2.10

The `*Needs:*` lines of §2.2 (line 564), §2.3 (line 676) and §3.4 (line 801) read
"NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on …)" and "… Layer 2 (its section on …)",
whereas the routes, the Dependencies paragraphs, the Numbering convention and the supplier contracts cite
`NeronModelsAndSemistableAbelianVarieties §1.12`, `§1.13` and `§2.10`. A whole layer is thus named where
one section is used, and a reader of the build order sees an edge to eleven sections of Layer 1 instead of
one. Since the package fixes the ids of its units, write the three lines with those ids, as the
Dependencies paragraphs do.

## N01 — The hypothesis `(R₀)_k` of `neronModel_isHQuasiProjective` has no Check showing where it is used

A reader of §2.2(b)(2) cannot tell from the Checks whether the hypothesis bears on the conclusion or only
on the route (the constant-variety Check satisfies (2) without it). One sentence saying that the
hypothesis enters only through the model `X₀` of step (i) would do; see also the question below.

## N02 — The provenance paragraph describes how the library was consulted

"read as text, nothing built" (line 865) is a statement about the making of the roadmap; "machine-written
and not refereed" is a fact about the source and can stay.

## Questions for the author

- Clause (2) of §2.2(b) and `neronModel_isHQuasiProjective` take the resolution statement `(R₀)_k`, an
  open statement, as a hypothesis. The first design review already named Bosch–Lütkebohmert–Raynaud §6.4,
  Theorem 1 (a smooth group scheme of finite type over a Dedekind scheme is quasi-projective) as a route
  without it. The book is paywalled (BLR90 is recorded as uncertified) and I could not open it. If that
  theorem has these hypotheses, the clause holds with no hypothesis and `hR` is unused; would the author
  state the clause unconditionally with that locator and keep the library's route as the T2 comparison?
  The filed text (§2(c), board issue 45398) says only that quasi-projectivity over a general Dedekind base
  "is not asserted here", which does not forbid it.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.1(a) end maps | `ι_∞(T + T⁻²)`; `ι_∞(2T − T⁻¹)` reduced mod 3; `ι_e(T·T⁻¹)` | `T⁻¹ + T²`; `2T⁻¹ + 2T` on both sides; `1 = ι_e(T)ι_e(T⁻¹)` | holds | none |
| §1.1(b) ends against Tau Ceti | `infinitySection = (eval 0) ≫ polynomialChartι 1`; `torusInclusion = Spec(toLaurent) ≫ polynomialChartι 1` | chart `1` is `D₊(X₁)`, coordinate `X₀/X₁ = T`; `infinity = [0 : 1]` is `T = 0` | the Check "Tau Ceti's `infinity` is the end `0`" holds | none |
| §1.1(b) places of `ℙ¹_(𝔽_2)` | degree one: `T = 0, 1, ∞`; `T² + T + 1` | ends are `0, ∞`; the other two lie in the torus | holds | none |
| §1.1(c) over-covers | identity cover with torus minus `T = 1`; Frobenius `T ↦ T^p` | pull-back of the torus is the whole torus, not cartesian; derivative `0`, finite flat of degree `p`, generic square `K ⊗_(K, Frob) K = K` | both Checks hold | none |
| §1.1(d)(i) | `B = Line_p`, `U` torus and `U = X`; `E : y² = x³ − x` over `𝔽_3`; `D = ∅` | identity works; `x³ − x = x(x − 1)(x + 1)`, branch values `0, 1, 2, ∞`, `1, 2` in the torus; Kedlaya with `D = ∅` still gives `f⁻¹(𝔾_m) ⊆ X` | holds; Lean form (finite flat `f`, range of `pullback.fst` in `U` and containing the generic point, `pullback.snd` étale) equivalent, finite flat onto integral `ℙ¹` being surjective | none |
| §1.1(d)(ii), (ii′) | `n = 0` (`0! = 1`, no closed point with `#κ ≤ 1`); `Y = Spec 𝔽_q`; `Line_2`, `n = 1` | conclusion `#κ(y) > 1` true; fails for `pⁿ ≥ q`, excluded by the non-closed point; `T² + T + 1` has `#κ = 4 > 2` | holds; `Nat.card` real since closed points have finite residue fields | none |
| §1.1(d) lemma | `x = T`, `n = 1`, places `T = a`, `a ∈ 𝔽_p`; `α ∈ 𝔽_(p²) ∖ 𝔽_p`; `n = 0` | `a^p − a = 0`; `α^p − α ≠ 0`, `2 ∤ 1`; `AS_0 = 0` | holds, divisibility and `n > 0` needed | none |
| §2.2(a) `c_v` | nonsplit `I₅`; `(ℤ/2)_X`; `𝔾_a`; connected fibre | Frobenius `−1` on `ℤ/5`: fixed `{0}`, orbits `{1,4}`, `{2,3}`: `c_v = 1`, three components over `κ(v)`; `2`; `1`; `1` (connected with the origin is geometrically connected) | holds | none |
| §2.2(a) mapping property | `𝔾_(m,X)`, `T = X`, `t ∈ K^× ∖ k^×` | an extension is a unit of `Γ(X, O_X) = k` | Check holds | none |
| §2.2(b)(3) | `A = Spec K`; constant `E₀ × X` | `U = X`, `X → X` closed in `ℙ⁰_X`; `U = X` | holds; Lean `IsHProjective (pullback.snd N.model.hom U.ι)` and `GeometricallyConnected` match "good and H-projective" | none |
| §2.2(b)(4) | `R = O_v`, identity; `R = Ô_v`; ramified quadratic `R ⊇ Ô_v`, split `I₁`; `v` generic | regular; regular; `m_v R = m_R²`, class of `√ϖ` has odd valuation against `v_R(q) = 2`, no extension; `m = 0` cannot generate `m_R ≠ 0` | holds; route: closed fibre `R/m_R` a field over perfect `κ(v)`; `F ⊗_K K(ϖ^(1/p^m)) = F[x]/(x^(p^m) − ϖ)` Eisenstein | none |
| §2.2(c) cube clause | theorem of the cube at `(x, y, −y)` | `x^* − (x+y)^* − (x−y)^* − 0^* + x^* + y^* + (−y)^* = 0`, `0^*L` trivial | the displayed identity holds | none |
| §2.3(c), `exists_identityModel` | constant `A`; split `I_n` at one place; `T = ∅`; `H ≅ j^*N` with `H` good; `N` with a disconnected fibre | `G = N`, cokernel `0`; index divides `n`; vacuous; `j^*N` has connected fibres so `j^*ι` is an isomorphism and `e′ = e ≫ (j^*ι)⁻¹`; `(N, id)` fails goodness | holds; marking direction `N.genericIso : η^*N ≅ A` at the pin agrees with `c.hom ≫ η^*ι = N.genericIso.inv` and with the extension clause | none |
| §3.4(b) dual numbers | `R` a field; `R` not local | kernel `= Hom(s^*ω, R)` in both | holds; locality unused | C01 |
| §3.4(c) | `𝔾_m`; vector group of `O(1)` on `ℙ¹`; `E₀ × ℙ¹_(𝔽_3)`; `μ_p`; `(ℤ/2)_X`; trivial group, `E = ∅` | `χ = 1 − g`, `vol_v = (q_v − 1)/q_v`; `χ = 2` against `χ(O(−1)) = 0`, volume `q²`; `#E₀(𝔽_3) = 4`, `3·(4/3)² = 16/3`; `vol_v = 1/q_v`, rank of `ω` is `1`; `χ = 0`, `vol_v = 2`; `1` | every Check holds; no zero denominator, `Lie_v(G)` finite and nonempty | none |
| supplier unit 1.12 | identity; ramification index two; index one with an inseparable residue extension over an imperfect `κ(s)` | regular; `R/m_R²` not reduced, component group `ℤ/2n`; closed fibre not geometrically regular, so excluded by the hypothesis | holds; route checked step by step (closed fibre a field, Popescu, two descents to a neighbourhood of `s`, mapping property) | none |
| supplier unit 1.13 | `𝔾_m`; finite étale; vector group of `L`; `μ_p` over `𝔽_p` | rank one; `Lie = 0`; `ω = L^∨`, `χ(O(1)) = 2`; rank one against relative dimension zero | holds | none |
| supplier unit 2.10 | good reduction everywhere; split Tate curve over a complete discrete valuation ring, `ord(q) = n` | `T = ∅`; `K^×/(R^× q^ℤ) ≅ ℤ/n = Φ(κ)` | holds | none |

## Declarations of `Suggested.lean`

| declaration | context | README | compared |
| --- | --- | --- | --- |
| `genericSpec` | `[IsIntegral X]` | Conventions | body `X.fromSpecStalk (genericPoint X)`; source `Spec` of `X.functionField` |
| `IsHProjective`, `IsHQuasiProjective` | `{X Y : Scheme.{u}}` | Conventions | Stacks 29.44.1 (2), 29.41.1 (2), read; bodies equal to those of ResolutionInPositiveCharacteristic's `Suggested.lean` at its head, other namespace |
| `ResolutionByProjectiveModifications` | `(k : Type u) [Field k]` | Conventions | body equal to ResolutionInPositiveCharacteristic §8.1's at its head |
| `exists_cover_etale_over_torus` | base binders, `p`, `[CharP k p]`, `U`, `hU` | §1.1(d)(i) | same generality |
| `exists_place_card_residueField_gt` | same, `n` | §1.1(d)(ii) | `p ^ n < Nat.card` is `deg v > n` |
| `exists_closedPoint_card_residueField_gt` | `F` finite, `g` locally of finite type and quasi-compact, `y₀ ∈ V` not closed | §1.1(d)(ii′) | same |
| `neronModel_isHQuasiProjective` | base binders, `hR`, `A`, `N` | §2.2(b)(2) | same; see the question |
| `neronModel_exists_open_abelian` | base binders, `A`, `N` | §2.2(b)(3) | same |
| `neronModel_existsUnique_extend_dvr` | `v` closed, `R`, `F` in `Type u`, `φ`, `hφ`, `g`, `hg` | §2.2(b)(4) | `∃!` is the bijectivity of `N(s) → N(t)` |
| `exists_identityModel` | base binders, `A`, `N` | §2.3(c) | clause by clause, as the table above |

All binders are carried in the signatures; the elaborated types were compared with the README statements
and no hypothesis is lost.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes, open head | yes: (a) integral, Jacobson, dimension one, finite closed sets; (c) windows, covers, proper surjective is finite flat, finitely many points in a finite local ring | |
| 1.1 | PadicDifferentialEquationsAndRigidCohomology §RD.5.6 | yes, main | yes: any field of characteristic `p`, finite fields allowed, `f(D) ⊆ H`, `f(S) ∩ H = ∅` | |
| 1.1 | SchemeAndStackFoundations §0.8 | yes, main | yes: `etale_coordinates` | |
| 1.1 | AlgebraicCurves §12G | yes, main | yes: (i) extension from a dense open of a regular curve to a proper target | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes, open head | yes: good groups, abelian varieties, Lie algebra by dual numbers | |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§1.1–1.5, 1.8–1.10 and 2.2 | yes, main | yes: 1.1, 1.2, 1.4, 1.5, 1.8, 1.9, 1.10, 2.2 read; 1.9 gives the abelian scheme over a nonempty open and existence over a connected Dedekind scheme | |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 1 (regular base change) | the unit this package adds as 1.12 | yes | C05 |
| 2.2 | SchemeAndStackFoundations §§0.8, 0.9, 0.21 and 4.13 | yes, main | yes: `flat_over_dedekind`, `generic_fibre_spreading`, `spreading_out_models`, `finite_presentation_limits`, regular maps, smooth locus over a perfect field | |
| 2.2 | DerivedDeRhamCohomology §0.23 | yes, main | yes: `[k : k^p] = p^(dim Ω¹)` when finite | |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 10.4 and 10.6 | yes, open head | yes: `c_v`, `Lie 𝒜`; Néron models, `c_v(M)`, volume data; (R₀) over fields in `Type` | |
| 2.2 | ResolutionInPositiveCharacteristic §§8.1 and 9.2 | yes, open head | yes: (R₀)_k; 9.2 (c) models over a curve given (R₀)_k | |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A1.5 and A3.2 | yes, main | yes: relative cube; `[n]` finite locally free over any base | |
| 2.3 | GroupSchemesOverABase §0.2 | yes, main | yes: `exists_identityComponent`, any base, base change | |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §2.1 | yes, main | yes: open identity model over a connected Dedekind scheme | |
| 2.3 | NeronModelsAndSemistableAbelianVarieties Layer 2 (finite index) | the unit this package adds as 2.10 | yes | C05 |
| 2.3 | SchemeAndStackFoundations §0.8 | yes | yes: `rational_point_component` | |
| 2.3 | ResolutionInPositiveCharacteristic §8.1 | yes | yes | |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | |
| 3.4 | StableReduction §0.1 | yes, main | yes: `Ω_(X/S)` over a non-affine base with base change | |
| 3.4 | SchemeAndStackFoundations §§0.8, 2.5, 2.6 and 3.8 | yes | yes: `noetherianSpace_vanishing`; finiteness over a proper Noetherian base; `invariant_differentials` | |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes | yes | |
| 3.4 | NeronModelsAndSemistableAbelianVarieties Layer 1 (Lie bundle) | the unit this package adds as 1.13 | yes | C05 |
| 3.4 | FunctorOfPoints §5.1 | yes, main | yes, and for every ring | C01 |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §4.5 | yes | yes | |
| unit 1.12 | SchemeAndStackFoundations §§0.9, 0.15 and 0.21 | yes | yes: 0.15 `popescu_desingularization` for a regular map of Noetherian rings | |
| unit 1.13 | SchemeAndStackFoundations §§0.8, 2.5, 2.6 and 3.8; StableReduction §0.1 | yes | yes | |
| unit 2.10 | its own roadmap's 1.1, 1.4, 1.8, 1.9, 1.10, 2.1, 2.2 | yes | yes | |

The dependency check printed `depcheck: 179 roadmaps, 1075 edges, 0 problem(s)`. The section check read
the four roadmaps not on main at the heads of the pull requests that add them and printed
`sections: 0 finding(s)`.

## Verified sound

- Declarations read: 11 of 11, each against its README statement. Targets read: 4 sections in 14 lettered
  parts and the 3 supplier units, every line. Checks tested: 35, all recomputed (table above). Sibling and
  supplier citations checked: 28 rows above, each opened. Library declarations opened at the pins: over 30
  (Mathlib 12, the rest Tau Ceti), all present with the stated meaning except the use of `extendHom` (C04).
- Locators verified: Stacks 29.35.12 (02G1), 29.41.1 (01VW), 29.44.1 (01W8), 29.44.7 (01WE) (Stacks lines
  3148, 4233, 4637, 4697); OAI26TCD §1.2 p. 2, §13.2.1 p. 64, Definition 13.6 and Lemma 13.7 p. 65
  (OAI26TCD lines 70, 3170, 3215, 3226); OAI26lib classes `Neron` (OAI26lib line 20), `BaseTools`,
  `IdentityModel` with `NeronIdentity`, the three volume definitions, and the closed terms
  `Neron.functionBSD`, `NeronIdentity.functionBSD` and `BaseTools.functionBSD` at lines 116–120, 153–156
  and 185–187 of Assembly/BirchSwinnertonDyer.lean, with the arguments the README names.
- Headline theorems: Néron models over a base, clauses (1)–(4); identity models; covers étale over the
  torus; places of large degree. All are in `Suggested.lean` except clause (1), which the module docstring
  names as NeronModelsAndSemistableAbelianVarieties §1.9 (that roadmap's `DedekindExistence`); restating
  it would be a one-step specialisation. No declaration is padding: (ii) needs properness, irreducibility
  and dimension one to follow from (ii′), not one lemma.
- Supplier units: each is at the end of its layer in the supplier on main (after 1.11, after 2.9), in the
  form of the last unit there, with ids main does not use or mention; none is stated already. The
  supplier's 1.10 denies ramified base change and 1.12 asks regularity, consistent; 6.4a–6.4b have the
  component map over number-field bases only; ArakelovGeometryAndAbelianHeights lists rank and base change
  of `ω_G` as an imported interface, with no owning section, so 1.13 duplicates nothing. The supplier's
  `Suggested.lean` states only its headline existence theorems, so no declaration is owed.
- Ownership: no declaration of `Suggested.lean` has the fully qualified name of a declaration of a
  readable roadmap; `IsHProjective`, `IsHQuasiProjective` and `ResolutionByProjectiveModifications` are
  restated under this roadmap's namespace with equal bodies. AbelianDualityAndLifting, named as planned, is
  a package on the board.
- Policy: no `set_option`, no `lemma`, no pull-request number, no machine path; the change is the folder
  and the three units.
- Filed text: 4 numbered sections in 17 lettered parts, the three additions and the opening paragraphs compared; departures: none. §2(b)–(c) and §3(c) are carried as `corrected: F01` of the first design review, checked against that finding: the filed form (the class given the class of the dual and (R₀)) is said to follow, for a base of universe `0`.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud §1.2, Definition 1, p. 12: paywalled, recorded as uncertified; the locator is
  the one the supplier's §1.1 gives.
- Stacks, Lemma 39.6.3 (047I): the Groupoids chapter is not in the text I could read; the statement it is
  cited for is also SchemeAndStackFoundations §3.8.
- The remaining files of OAI26lib named in the provenance section (about 40): not read; the routes marked
  as the library's (the second route of §1.1(d)(i), steps (i)–(v) of §2.2(c)) were checked as mathematics
  only.
- The printed page numbers of OAI26TCD were taken to equal the positions in the file; the text shows no
  front matter that would shift them.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib is Apache-2.0 per `sources.toml`; the files read carry no copyright line. `neronModel_existsUnique_extend_dvr` writes its hypothesis as the `dvr` field of the library's class `Neron` (OAI26lib line 35), same binder letters.
- Not tested: OAI26lib, the source with the largest share of locators, is a code repository without a table of contents; wording and arrangement were compared on five of its files and on the folder names only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7ed615f7e3ad90ec11e2c8c5d79fee98b3443e22", "job": "RT-NeronModelsAndHeights~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
