<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48192#issuecomment-8136660037 -->
Review (claude) of 1005ac6

Verdict: needs_changes

**Source independence:** 8 passages compared with 3 sources, none shared; largest share OAI26lib, 8 of 15 locators (one for each section); contents compared with OAI26lib's folder listing: independent (Layer 0 has no counterpart there, and the order of 1.1–3.7 is forced by the needs lines of 1.1, 2.3, 2.4, 3.5, 3.6 and 3.7).

**Research link:** 3.7 is the step the formal proof of the Birch and Swinnerton-Dyer formula over function fields (OpenAI, 2026) uses in place of the syntomic comparison of Kato and Trihan (2003), for the rank and leading-coefficient formulas when one primary part of Ш is finite; README 3.7 and OAI26lib, Comparison.lean, lines 15–17.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (repository read at commit 25d68c0, not refereed). Field: arithmetic geometry. The added general forms 0.8(c), 2.2(h) are proved in the text from Mathlib. Kato–Trihan, Invent. Math. 153 (2003), is background, not read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The Check of 3.5 says the constant presheaf `ℤ/p` on `Spec 𝔽_p` is valid, and it is not.

   The second Check of 3.5 ("The structure presheaf on a point") ends: "the constant presheaf `ℤ/p` on `X = Spec 𝔽_p` is valid with `H¹ = ℤ/p ≠ 0`". A reader takes "the constant presheaf" on charts, in the sense of 3.5(a), to be the presheaf with group `ℤ/p` on every chart and the identity as germ. That presheaf restricts and has stalks, and its sheaf is the constant sheaf `ℤ/p`; but on the chart `Spec(𝔽_p × 𝔽_p)` the sheaf has sections `(ℤ/p)²` while the presheaf has `ℤ/p`, and on the empty chart (the zero ring) the sheaf has `0` while the presheaf has `ℤ/p`. So the map to sections is not bijective and the presheaf is not valid: it is exactly the kind of object the first Check of the same section uses (`Γ(U, ℤ) ⊕ ℤ`) to separate "valid" from "has stalks". An implementer who tests the definition of validity on this Check gets the opposite answer.

   The smallest change: write "the presheaf `U ↦ Γ(U, ℤ/p)` of sections of the constant sheaf `ℤ/p` on `X = Spec 𝔽_p` is valid (by (ii)) with `H¹ = ℤ/p ≠ 0`". On `Spec(𝔽_p × 𝔽_p)` it has `(ℤ/p)²` on both sides, on the empty chart `0`, and `H¹(Spec 𝔽_p, ℤ/p) = Hom(Ẑ, ℤ/p) = ℤ/p`, so the point of the Check (that (iv) is special to quasi-coherent coefficients) stands.

**Summary.** The design needs one change: a Check of 3.5 asserts that the constant presheaf `ℤ/p` on the charts of `Spec 𝔽_p` is valid, which is false for the presheaf as named (it is the standard example of a presheaf that has stalks and is not valid). Everything else I recomputed holds: the homological algebra of Layer 0, the low-degree sequence and its boundary sign, the passage to `pⁿ`, the window and its rule, the constant `a + 2b + 2`, and the statements of every sampled section against the formal library (17 of its files opened). The filed text is carried with no departure. There are five small corrections and three format notes, none blocking; the weightiest is that six family suppliers have no roadmap text yet, so their section ids are expectations.

## C01 — Six suppliers of the family have no roadmap text, so 27 citations on the needs lines do not resolve today and their ids are expectations.

CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIV, AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights are packages on the board at the target stage (a filed text and a triage each); none is on main, in the merge order or in an open roadmap pull request. The section check therefore reports 27 lines `UNRESOLVED … no roadmap has that name` (output below), and the dependency check places this roadmap after DivisorClassesOnSurfacesOverFiniteFieldsPartIII, ahead of suppliers it cannot be stated without. These citations are the filed ones, so they stay; no repair in this design removes the lines.

What I could check, I checked. The layer prefixes agree with the layering each supplier's triage fixes: CrystalsAndSyntomicWindows 1.1, 1.2, 2.3, 3.4; Part II 1.1, 1.2, 2.3, 2.4, 3.5; Part IV 1.1, 2.2, 2.3, 3.4; AbelianDualityAndLifting 1.1, 1.2 in Layer 1; AbelianDualityAndLiftingPartII 1.1, 1.2, 2.3, 2.4, 3.5; NeronModelsAndHeights 1.1 in Layer 1. The clauses used agree with those filed texts where I compared them (AbelianDualityAndLifting §1(a), (b); Part II §4 and §5(e); Part I §4; Part IV §4(d)). The same holds for "Addition 3" in the needs line of 2.4: ReductiveGroupsPartII §RG2.3.7 on main states Lang's theorem over a finite field only, and the statement over a strictly henselian ring is an addition that CrystalsAndSyntomicWindowsPartII's package has yet to write.

Would the author add, in the Filed text table of the design report, that the section check refuses these citations today, and would the package stage resolve each of them again once the suppliers have text (and place the roadmap after them in the merge order)? If the supplier of Addition 3 is late, 2.4(a) has a short route that needs no addition: `x ↦ x − L·x^(p)` is an étale endomorphism of `𝔾_aⁿ` (its differential is the identity), surjective on geometric fibres, so each fibre over a point of `Rⁿ` is étale and surjective over the strictly henselian `R` and has a section.

## C02 — The paragraph on the acceptance test does not say what happens to the Summary's third headline, and lists two statements that are not headlines.

The Conventions paragraph "Acceptance test" says that 2.4(e) and 3.7 are not statable at the pins and why. The Summary has four headlines; the window (3.6(b)) is not mentioned in that paragraph. It is not statable either: `tot` of the dossier `mFile(m, n, j)` needs the Godement cochains of SchemeAndStackFoundations §2.27, coefficient systems and Euler lifts, none at the pins. Say so there, so that the package's module docstring names all three. The same paragraph plans to state "passing to `pⁿ`" (2.4(d)) and "squares and their complexes" (2.3(b)) in the Lean file: the first is a six-line induction and the second a definition, and neither is a headline. The package should keep them in the README and state in Lean only 0.8(c)–(f) and 2.2(h), with WinCmp and squares only if a stated headline needs them.

## C03 — In 2.4(b), (c), (e) and 3.7(c)(iii) the hypotheses "the Cartier, Artin–Schreier and restricted Verschiebung statements hold" do not say for which data.

Each of these is a universally quantified statement of another part, used as a hypothesis. The filed headline of CrystalsAndSyntomicWindows §4 (here §3.4) is stated for an abelian scheme `A` with a universal vector extension, while 2.3 and 2.4 take `A` a commutative group over `Spec G` with a universal vector extension and a model, and (b) assumes no dual pair. An implementer cannot tell from this text whether the hypothesis covers the `A` at hand. Would the author say, in the opening of 2.4, at which data the three statements are used (the group `A` with `U` at `r` and at `Frob∘r`; the dual pair in (c)), or that the statements are assumed in the generality of their homes and that `A` is within it? Both readings give the same theorem when `A` is an abelian scheme, which is the case of 3.7.

## C04 — The reference [KT03] is described as "the main theorem of Chapter I, p. 541", and nothing read supports the words "main theorem of Chapter I".

The article is paywalled and recorded as uncertified. The only text read that locates the citation is the manuscript, which cites page 541 for the rank and leading-coefficient formulas (OAI26TCD line 50, printed page 2) and says nothing of a chapter. Cite it as the manuscript does ("p. 541, as cited in [OAI26TCD], §1.1") in the References and in the manifest's locator.

## C05 — Two open pull requests add sections 2.26 and 2.27 to SchemeAndStackFoundations with different subjects.

RankGapsOnThickCrosses adds §2.26 (étale direct images along integral morphisms) and §2.27 (Godement cochains on the small étale site), which this design cites; DivisorClassesOnSurfacesOverFiniteFieldsPartIII adds §2.26 (the split low-degree Leray sequence) and §2.27 (cohomology of henselian local rings). The second to merge renumbers its addition and its citations. The Conventions already name RankGapsOnThickCrosses and give the titles, and the needs lines cite by layer and title, which is the safe form; the Dependencies paragraphs and the prose (Conventions, 1.1(e), 1.1(i), the route of 2.2(e)) cite the bare ids and must follow the numbers main ends up with.

## N01 — One letter names two objects in the same statement.

In 3.7(e) `P` is both the class making `(A, B)` a dual pair and the display matrix; `B` is the dual group, the matrix `P mod ρ` (2.3(d)), a dossier and a tail side; `k` is `𝔽̄_p` in the Conventions and an arbitrary ring in 2.2(a); `a` is the Frobenius and a support bound. A subscript or a different letter for the pairing class in 3.7(e) would be enough.

## N02 — Two terms are used without a definition here.

"The series over `k` returning under `a`" (Conventions, for `ℓ`) and `ε_∞` (first Check of 2.2) come from CrystalsAndSyntomicWindows §1.1; one clause each saying what they are (fixed by a power of `a`; the sign of the Euler derivation at the end `∞`) lets the Check be read alone.

## N03 — The needs line of 2.4 does not name the library notion of a strictly henselian ring.

Tau Ceti has `TauCeti.IsStrictlyHenselianLocalRing`; naming it in 2.4 and 3.5(d) fixes which notion is meant (a local ring).

## Questions for the author

- 1.1 gives the isomorphism with Mathlib's `CochainComplex.mappingCocone` as `(x, y) ↦ (x, −y)`. In the components `K^n ⊕ L^(n−1)` of the shifted cone the cocone's differential is `(dx, −f x − dy′)`, and the map is an isomorphism there. Mathlib's own projection `mappingCocone.fst` is defined with a minus sign; is the formula meant in Mathlib's `fst`/`snd` coordinates? 0.8(a) states the comparison invariantly, which is safe either way. I did not compute Mathlib's coordinates.
- 3.5(a): the sheaf of a presheaf on charts is described as "the sheaf on the affine étale site attached to the presheaf (by `F.pre`'s restriction maps where the presheaf restricts)". A presheaf on charts has no restriction maps, and "restricts" gives existence only. Is the definition the second one given (families of stalk elements that are locally germs)? If so the parenthesis can go.

## Verified sound

**Principles.** No route-specific shortcut (the general forms 0.8, 1.1(k), 2.2(h), 3.7(g) stand beside the filed statements), no re-planned roadmap, no algorithm, no Lean file at this stage, no machine path. The organisation is the roadmap's own: Layer 0 is new, and the order 0.8 → 1.1, 2.2 → 2.3 → 2.4, {1.1, 2.2} → 3.5 → 3.6 → 3.7 is forced by the needs lines.

**Adversarial table** (sampled sections, headlines, and the section of R01).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.8(a) sign of `δ` | `f : 0 → ℤ[0]` | fibre `= ℤ` in degree 1; `δ(1) = [(0, −1)] = −1` | holds | none |
| 0.8(a) `fibre(u⫽n) ≅ (fibre u)⫽n` | components | left `d = (dx, nx−dx′, ux−dy, ux′−ny+dy′)`; right `(dx, ux−dy, nx−dx′, ny−ux′+dy″)`; image of left under `(x,x′,y,y′) ↦ (x,y,x′,−y′)` has last entry `ny−ux′−dy′` on both sides | chain isomorphism | none |
| 0.8(b) `hs`, cup sign | `d(res x, 0)` | `(res dx, (id−Φ)res x) = (res dx, 0)`; `∂_W δ = −δ ∂_geo`, `∂_(W⫽n) δ = −δ ∂_W`, product `+1` | no sign | none |
| 0.8(c)–(e) | point frames `(ℤ,ℤ,id,id)`, `(ℚ,ℚ,id,id)`, `(ℚ,ℚ,0,id)`, `(ℤ/ℓ,ℤ/ℓ,id,id)` | `fibre hs = A → B → B` with `r`, `−(id−φ)`; cohomology `(0,0,ℤ)`, `(0,0,ℚ)`, `(ℚ,ℚ,ℚ)`, `(0,0,ℤ/ℓ)` | not good, good, good, not good | none |
| 0.8(d) third case | LES of the fibres of `hs` | `Hⁱ(K)` is an extension of `ker(H^(i+1)F → H^(i+1)G)` by `coker(HⁱF → HⁱG)` | class closed | none |
| 0.8(f)(i) | chain-map check of `(x,y) ↦ (ix,(y,0))` | `d` of image `= (i dx, (l i x − dy, j i x)) = (i dx, (κx − dy, 0))`; cokernel `(q,(y,w)) ↦ (jq, w)` is `fibre(id_Z)` | quasi-isomorphism | none |
| 0.8(f)(ii) | degrees | `H¹,H²,H³(fibre α) = ker H¹α, ker H¹γ / im H¹α, coker H¹γ`; `H⁰,H¹,H²(C)` the same | shift by one | none |
| 1.1(j) exactness | `X = H⁰(S)`, `Q = H⁰(T)`, `left = right = id` | reduces to the LES of the fibre | holds | none |
| 1.1(j) boundary | `d₀ = 0→ℤ`, `d′ = id_ℤ`, `d = ℤ→0` | `∂(1) = [(0,1)]`, `y = z = 1`, `δ(1) = [(0,−1)]` | `−∂b = δz` | none |
| 1.1(j) cospans | `s = (x, e)` | `right H⁰(d)(u,e) = q(res u) − q(inc e) = loc u`; `loc x = right y ⇒ res x − y = inc e` | hypotheses hold | none |
| 1.1(g) | `arᵥ = 0`, `geoᵥ = A(tipᵍᵥ)` | sound iff `ker(id − φ) = 0` | as the Check says | none |
| 2.2(b) `δσ = pσδ` | `T^i`; `δ = d/dT` | `piT^(pi)` both sides; `pT^(p−1)` against `p` | Euler normalisation needed | none |
| 2.2(h) | completion of `T∞` | `p·x = 0`, `x = (x_m)` gives `x̃_m ∈ p^(m−1)T∞`, `x_(m−1) = 0`; `T/pT = colim B_i` | `p` regular, reduction onto `B` | none |
| 2.2(h) Check | strict henselisation of `k[T,T⁻¹]` at `T = 1` | local domain of dimension 1; a Jacobson local ring has dimension 0 | not of finite type, not étale | none |
| 2.3(a) | split `Q = M ⊕ A`; `n = 0` | `liftP_n(a) = (0, pⁿa)`; reduction of `liftP_(n+1)` is `p·liftP_n`; `n = 0`: `Q̄ = A` | holds | none |
| 2.3(c) | laws (L4)–(L7) | `∇ d ins x = ∇(Dx) − Vσ∇(Dx) = θ ins x − Vσ θ ins x` | `right∘top = bot∘left` | none |
| 2.3(d)(2) | `ν v` zero on `I_vec` | `ν(Dv) = 0`, so `d₁(ins v) = −B((νv)^(p))` | consistent with (L4) | none |
| 2.4(d) | `F = 0, G = ℤ, H = ℤ/p`; induction step | `p²z = g(p)` holds and `p²w = p` has no solution; step: `p^(n+1)w = y − f(x₁ + p x₂)` | hypothesis needed; proof right | none |
| 2.4(e) | (d) with `(f, g) = (bot, 0)`, `(0, (d,θ))`, `((d,θ), ∇ − bot)` | each instance gives (i), (iii), (iv); `A = 0`: `0 → 0 → M̄ → M̄² → M̄ → 0` | exact | none |
| 3.5 Check 1 | `Γ(U, ℤ) ⊕ ℤ` | `(0, 1)` maps to the zero section | not valid | none |
| 3.5 Check 2 | constant presheaf `ℤ/p`, chart `Spec(𝔽_p × 𝔽_p)`, empty chart | presheaf `ℤ/p`; sheaf `(ℤ/p)²`, `0` | **not valid** | R01 |
| 3.6(b)(i) | `j ≥ 1`; `j = 0` | `g_k = 0` for `k < j` and for `k > −j`: all `k` when `j ≥ 1`; `j = 0` leaves `g_0` | `H⁰ = 0` iff `j > 0` | none |
| 3.6(b)(iii) | `read_j y = 0` | `g_k = c_k(y_0)` (`k < 0`), `c_(−k)(y_∞)` (`k ≥ 0`); `y_0 − ι_0 g` and `y_∞ − ι_∞ g` vanish below `j` | kernel of `read_j` = kernel of `δ` | none |
| 3.6(b)(v) | `p = 2, n = 1, j = 2, D = 0, P = −T` | rule: `(a_W x(−1), 0, a_W x(0))`; direct: exponents `−1, 1, 3`, same projection; order bound `−j + pj ≥ j` | holds; `a_W`, not `φ_W` | none |
| 3.6(d) | `I = ∅` | `Slot = 0`; WinCmp iff `X` acyclic | not vacuous | none |
| 3.7(e)–(g) | `C = a + 2b + 2`; `a = 0, b = 1`; `C = 1` | `j ≥ 2n ≥ 2`, `an ≤ j`, `2bn ≤ j ⇒ bn ≤ ⌊j/2⌋`; `C = 1`, `j = 1`: `⌊j/2⌋ = 0` | side conditions met | none |
| 3.7(f) steps (2), (3) | `κ = point∘lift` | `= pⁿ`; `d⁰ = H¹((d̄,θ̄)∘ins) = (top, left)`, `d¹ = right − bot` | the square's complex | none |

**Sources, the sample.** All eight sampled sections were checked against the formal library at commit 25d68c0; I opened 17 files. 0.8 and 1.1: FrameSingle (`good_point`: `r` injective, exact with `id − φ`, `n` bijective on the quotient, as 1.1(d); the point frame as 0.8(e)) and Low (the structure `Low` has the five hypotheses of 1.1(j); `boundary` concludes `−∂ b = δ z`). 2.2: EulerLift (the fields of `EulerLift` are those of 2.2(b), in the same generality; `rel`, `map_exists`, `map_ext`, `exists_of_lift` are (b)–(d)) and LiftExist (`etale`; `stalk` with the class EtIntegralBC). 2.3: Qbar (`insBar_injective`, `pointBar_surjective`, `exact_pointBar`, `liftP`, `qdown`) and ProbeMod (`ν`, `B`, `H`, `F`, `ψ`, `ν_botHom`, `d₁_ins`, `fst_H`, `d₁_right`, `θ₁_til`, `nab_d₁`, `H_image`: the eight clauses of (d)). 2.4: ProbeExact (`ψ_surjective` under strict henselianity; `Q_regular` and `exact_left` under the classes Cartier and AS; `exact_cycle` with RestrictedV and a dual pair) and ProbeResolution (`botBar_surjective`, `liftP_injective`, `liftP_of_zero`, `lift_cycle`), with the two class statements in ASSpec and CartierSpec. 3.5: EtPre (`Restricts`, `Stalks`, `Valid`, `valid_ext`, `valid_of_equiv`). 3.6: ModuleWindow (`δ_zero`, `surj_δ`, `concentrated` for `0 < j`, `read`, `existsWindow`, `window`) and DworkTrace/WinCmp (the rule and WinCmp as in 3.6(d), `m/2` for the bottom). 3.7: Tail (`TailSide` has the ten fields of 3.7(a)), Comparison (the instance takes `a + 2*b + 2`; OAI26lib line 248 of that file), ComparisonStatement (lines 27–37) and Assembly/BirchSwinnertonDyer (the closed term, lines 379–386). OAI26TCD: §1.1 p. 2 (line 50), §13.2 p. 63 (line 3135), Definition 13.6 p. 65 (line 3215), §13.3.1 pp. 68–69 (lines 3399, 3433), §13.4 pp. 69–70 (lines 3447, 3467), [39] p. 77 (line 3845): all as cited. Stacks, Definition 13.9.1 (014E), line 1441: the cone, as cited. No locator was flagged as unverified by the author.

**Library declarations at the pins** (all found): Mathlib `CochainComplex.mappingCocone` and `.fst` (`Algebra/Homology/HomotopyCategory/MappingCocone.lean`), `CategoryTheory.ShortComplex.ShortExact.δ`, `.homology_exact₁`–`₃` (`Algebra/Homology/HomologySequence.lean`), `CategoryTheory.Abelian.isIso_of_epi_of_isIso_of_isIso_of_mono` (`CategoryTheory/Abelian/DiagramLemmas/Four.lean`), `QuasiIso`, `AlgebraicGeometry.Scheme.smallEtaleTopology`, `.AffineEtale`, `.AffineEtale.sheafEquiv`, `.pointSmallEtale`, `.isConservative_pointSmallEtale`, `IsAdicComplete`, `AdicCompletion.isAdicComplete`, `WittVector.frobeniusEquiv`; Tau Ceti `TauCeti.Algebra.IndEtale` (`RingTheory/Etale/IndEtale.lean`), `TauCeti.StrictHenselization.algebra` and `.indEtale` (stated for every `R → Ω`, so strict localisations at geometric points are covered), `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` (an instance, `AlgebraicGeometry/Cohomology/Affine.lean`).

**Cross-roadmap citations resolved.** SchemeAndStackFoundations §§2.2, 2.6, 2.10 (`quasiCoherent_topology_comparison`), 2.11 (`finite_pushforward_exact`) on main; §2.26 (`finite_pushforward_stalk`) and §2.27 (`etaleGodement_cohomology`, `etaleGodement_functorial`, `etaleGodement_structureSheaf`) in the units RankGapsOnThickCrosses adds, which state what 1.1(e), 1.1(i) and 2.2(e)(ii) use; HabiroRings §0.2 (no condition on `I`) and §0.4 (`W_L/IⁿW_L ≅ E/IⁿE`, `I` finitely generated) on main; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2(a)–(c) at its open head (base locally noetherian, which `Spec G` is; a commutative group of AbelianDualityAndLifting §1(a) is of finite type, so the stalk formula applies in 3.6(c)); GaloisActionOnEtaleCohomology §2.7(a) in the unit that roadmap adds; ReductiveGroupsPartII Layer RG2.3 and §RG2.3.7; SelmerIwasawaCohomology §2.21; ArithmeticGaloisDuality §D7.7; PurityForFlatCohomology §2.1; DivisorClassesOnSurfacesOverFiniteFields §§5.3 and 10.7 at its open head; NeronModelsAndSemistableAbelianVarietiesPartII §1.9. The plan has no `gaps` entry and the README no `gap:` token and no "must provide" line.

**Dependency check.**

    candidate: CrystalsAndSyntomicWindowsPartVI is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
    depcheck: 170 roadmaps, 1022 edges, 0 problem(s)

No UPWARD or CYCLE line. **Section check:** 27 findings, all of the form `UNRESOLVED: … <family supplier> §<id>: no roadmap has that name` (AbelianDualityAndLifting §1.1 four times; AbelianDualityAndLiftingPartII §1.1, §1.2, §3.5 twice; CrystalsAndSyntomicWindows §1.1 four times, §2.3 twice, §3.4 twice; CrystalsAndSyntomicWindowsPartII §1.1, §1.2, §2.4 three times, §3.5 twice; CrystalsAndSyntomicWindowsPartIV §3.4 three times; NeronModelsAndHeights §1.1), no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; see C01.

**Duplication audit.** `Euler lift`, `syntomic window`, dossiers and presheaves on charts occur in no roadmap on main or open. The fibre is compared with Mathlib's mapping cocone, not redefined; the long exact sequence and the five lemma are cited. Selmer complexes of Galois cochains stay with SelmerIwasawaCohomology §2.21. The syntomic complexes `ℤ_p(n)` of PrismaticCohomologyPartIII are another object.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFields, RankGapsOnThickCrosses, DivisorClassesOnSurfacesOverFiniteFieldsPartII, PrismaticCohomologyPartIII, PurityForFlatCohomology, SchemeAndStackFoundations; nothing shared (the étale sheaf `A_s` is DivisorClassesOnSurfacesOverFiniteFieldsPartIII's, Godement cochains are SchemeAndStackFoundations', both cited).

**Downstream use.**

- Downstream use: 3.7(e), (g) (the filed headline; consumers FunctionFieldLeadingTermsPartIII and PartIV), 11 clauses: `G` → NeronModelsAndHeights §1.1(a); `A`, `B`, dual pair → AbelianDualityAndLifting §1.1(a), (b); `U` → AbelianDualityAndLiftingPartII §1.2(c); model over `GW` → AbelianDualityAndLiftingPartII §3.5(e) and CrystalsAndSyntomicWindows §1.1(c); package, `P`, `V` at the identity point with `σGW` → CrystalsAndSyntomicWindowsPartIV §3.4(d), (e); supports `a`, `b` → CrystalsAndSyntomicWindows §1.1(j); condition `d` → 1.1(g); `Tail` → 3.7(a); WinCmp, `Slot` → 3.6(d), 2.3(b), Mathlib `WittVector`, `PadicInt`; `geo ⫽ pⁿ`, `Φ ⫽ pⁿ` → 1.1(h), 0.8(a); `C = a + 2b + 2` → 3.7(g). The six family providers are filed texts (C01).
- Downstream use: 2.4(e) (the local syntomic resolution), 7 clauses: Euler lift → 2.2(b); strictly henselian `S` → Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing` (N03); `A(X.r)` → AbelianDualityAndLifting §1.1(a); `Q̄`, `liftP`, `M̄` → 2.3(a); `d̄`, `θ̄`, `∇̄`, `bot̄` → 2.3(c); the three statements → CrystalsAndSyntomicWindowsPartII §§2.4, 3.5(e), CrystalsAndSyntomicWindows §3.4 (C03); dual pair → AbelianDualityAndLifting §1.1(b).
- Downstream use: 1.1(a)–(c), (h) (frames and the frame of a condition; consumers FunctionFieldLeadingTerms, AbelianDualityOnTori), 5 clauses: complexes → Mathlib `CochainComplex AddCommGrpCat ℤ`; fibre, goodness, cup → 0.8; `A_s` → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; Godement complexes and their functoriality → SchemeAndStackFoundations §2.27; `c`, `φ` with `φ∘c = c` → CrystalsAndSyntomicWindows §1.1(a).

Not in Lean at this stage (a design has no Lean file); this lane does not elaborate.

**Copyright.** Compared: the docstrings of ComparisonStatement, Comparison, Low (`boundary`), WinCmp (the rule), EtPre (`valid_ext`), and OAI26TCD at p. 2 and p. 70, and the Stacks definition of the cone, against the Summary, 2.4(e), 1.1(j), 3.6(d), 3.5(a)(i), the paragraph on Kato and Trihan and 0.8(a). The longest shared runs are four words ("one primary part of", "the identity directly from"), in sentences that report what the manuscript does. No table, figure or list is taken over.

Source independence: 8 passages compared with 3 sources, none shared; largest share OAI26lib, 8 of 15 locators (one for each section); contents compared with OAI26lib's folder listing: independent (Layer 0 has no counterpart there, and the order of 1.1–3.7 is forced by the needs lines of 1.1, 2.3, 2.4, 3.5, 3.6 and 3.7).

Research link: 3.7 is the step the formal proof of the Birch and Swinnerton-Dyer formula over function fields (OpenAI, 2026) uses in place of the syntomic comparison of Kato and Trihan (2003), for the rank and leading-coefficient formulas when one primary part of Ш is finite; README 3.7 and OAI26lib, Comparison.lean, lines 15–17.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (repository read at commit 25d68c0, not refereed). Field: arithmetic geometry. The added general forms 0.8(c), 2.2(h) are proved in the text from Mathlib. Kato–Trihan, Invent. Math. 153 (2003), is background, not read.

Filed text: 7 sections compared, with the Scope, statuses and Conventions paragraphs and the two closing paragraphs of §7; departures: none. Three citations follow their text to where it now stands: "DIV-III §2(a)–(c)" is DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2(a)–(c); "the addition at GaloisActionOnEtaleCohomology §2.5" is §2.7(a) of that roadmap; "SSF §2.11 with the addition of RankGapsOnThickCrosses §2" is SchemeAndStackFoundations §§2.11 and 2.26. The filed "Godement complexes of sections (DIV-III §2(a))" is carried as a citation of SchemeAndStackFoundations §2.27, because DivisorClassesOnSurfacesOverFiniteFieldsPartIII no longer has that construction and SchemeAndStackFoundations states it (see the human reviewers' section). The word "p-frame" of §2(a) is not used, the citation it carried is kept. Statuses T1 and T2 and the status of 3.7(e) are as filed; the closed term named for 3.7(e) was opened and is there.

## Not verifiable

- KT03 (Kato and Trihan): paywalled, recorded as uncertified; not read (C04).
- OAI26lib: 41 of the 58 files of the manifest's locator were not opened in this review (among them Frame, FrameAPI, Cx/Fiber, Cospan, Pocket, Condition, AGp, Selmer, Probe, Square, QSquare, Coeff, Dossier, Modules, PointCoeff, Span, SpanExact, ComplexCalc, LaurentSeries/Window, GodExact, LogAxes); the statements of 0.8(a)–(d), (f), 1.1(e)–(i), 2.3(b), (c), 3.5(b)–(d), 3.6(a), (c) and 3.7(b)–(d) were checked by computation and against the filed text, not against those files.
- The six family suppliers have no roadmap text; their sections were compared with their filed texts and triages only (C01).
- Nothing was elaborated: a design has no Lean file, and this lane does not elaborate.
- The T2 routes of 2.3(d), 2.4(a)–(c) and 3.5(a) are the formal library's and were not recomputed beyond the consistency rows above.
- Automatic checks set aside as false positives: none. The citations of the six family suppliers that resolve nowhere are real and are C01.

## Source issues

- none

## For the human reviewers

- Order: six family suppliers (CrystalsAndSyntomicWindows and Parts II and IV, AbelianDualityAndLifting and Part II, NeronModelsAndHeights) are board targets without roadmap text; the design's 27 citations of them cannot resolve until they exist (C01).
- Filed citation: the filed text takes Godement complexes from "DIV-III §2(a)"; the design cites SchemeAndStackFoundations §2.27 (added by RankGapsOnThickCrosses) and states pockets on Mathlib's small étale site. I treated this as cite-do-not-restate, not as a departure.
- Licence: the plan's proposed Lean names (`Sel.Frame`, `Syn.EulerLift`, `Index.WinCmp`, `Syn.Comparison`, …) follow the declaration names of github.com/openai/math, folder `lean/OAI` (Apache-2.0 by its `lean/LICENSE`); no Lean file exists yet.
- Not tested: the wording and arrangement checks against OAI26lib rest on 17 of its 58 cited files; the other 41 were not opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1005ac65a34f6b624e51cb1822a90c9cfe276829", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
