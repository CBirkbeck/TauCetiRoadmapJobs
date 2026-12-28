<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48211#issuecomment-8139756686 -->
Review (claude) of 69e63a3

Verdict: accepted

**Source independence:** 26 passages compared with 5 sources, none shared beyond short technical phrases (the longest, seven words on the degree modulo `m`, in the Provenance comparison with OAI26TCD §13.2.1); largest share OAI26lib, 69 of 89 locators by my count; it is a formal library with no table of contents, and its folders were compared instead: each layer draws on several of them and no run of layers follows one folder, the order being forced by 1.13 → 2.14 → 3.12 and 2.6 → 3.9 → 3.10 → 3.12: independent.

**Research link:** The calibrated pairing on the torus is an input to the formal route to the Birch–Swinnerton-Dyer formula over function fields in OpenAI (2026) (OAI26lib; OAI26TCD §13.2.1, Theorem 1.2). Its classical setting is Milne's arithmetic duality (2006, II §§2–5) and Suzuki's duality for curves (2020, Theorem 3.1.3); rests on the README's Provenance section and the texts read.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OAI26lib statements and their role in new proofs. The subject is arithmetic geometry; the cited formal definitions and closed terms were read. Classical context is Suzuki, Nagoya Mathematical Journal 240 (2020), and Milne, Academic Press (1986)/BookSurge (2006). Native sites, characters and abelian schemes provide the lower interfaces.

**Summary.** The design is accepted: all seven findings of the first review are repaired, and the adversarial pass over the repaired passages, the fourteen sampled sections and the four planned supplier sections found no false statement and no missing hypothesis. The four family suppliers that the first review could not open now have accepted designs on the board's main branch, placed before this roadmap in its merge order, and every clause cited from them is there. There are no findings; five small corrections and two format notes go to the package stage, none blocking.

## C01 — Clause 3.12 (c) names its class hypotheses in a form wider than the formal library's, so as written it assumes more than the filed statement does.

The Status line of 3.12 says the four hypotheses of (c) are "the class arguments of the formal library's exported statement", but the paragraph that restates the extension criteria (line 838) states them "for a scheme `S`", and the isogeny class is "the conjunction of the statements of AbelianDualityAndLifting §2.3", which that roadmap also states over every scheme. The formal library's classes are narrower: OAI26lib AbelianVarieties/ExtensionSpec.lean, `ExtensionCriteria`, has both fields over a commutative ring `k` with `Spec k` locally noetherian, and the filed text (board issue 45408, §12) says "for Spec k locally noetherian". A reader cannot tell which form (c) assumes. Both readings give a true statement, since (d) proves the conclusion with no hypothesis, so nothing is wrong; but only the narrower reading is the filed one.

The smallest change: one clause in (c) or in the paragraph on the criteria, saying that the route uses the criteria and the étale-multiplication statement only for `S = U_p`, which is affine and noetherian, so the formal library's forms of the two classes suffice.

## C02 — The Needs lines of 1.3 and 3.11 omit sections whose definitions their statements use.

Clause 1.3 (a) defines pulling for a coefficient pocket, an object of 1.1 (b), and the Needs line of 1.3 (line 281) lists §1.2 only among this roadmap's sections; §1.2 does not need §1.1. Clauses 3.11 (c)–(e) assert a trace "calibrated for `h`" and that it is "rich"; calibration is defined in 3.9 (b) and richness in 3.10 (d), and the Needs line of 3.11 (line 809) lists §§1.1, 1.4, 1.5, 2.7 and 2.8. Read mechanically, 3.11 can be scheduled beside 3.9, before the predicate its statement is about exists. The plan has the same omission for its targets 3.11c and 3.11e (no `target:3.9b`), while its target 1.3a does list 1.1.

Add §1.1 to the Needs line and Dependencies sentence of 1.3, and §§3.9 and 3.10 to those of 3.11 (and `target:3.9b` to the plan's 3.11c). Neither edge closes a cycle: 3.9 needs §§1.1, 1.5, 2.6, 2.8 and 3.10 needs §§2.6, 2.7, 2.8, 3.9.

## C03 — The planned trace section of ArithmeticGaloisDuality is named as needed by 3.11 in the plan, but no route and no Needs line uses it.

The plan's entry for the trace on `H³_c` of `𝔾_m` lists 3.11c and 3.11e under `neededBy`, yet neither target carries the matching `gap:` prerequisite, the entry's own detail says "the route of 3.11 does not pass through it", and the Needs line of 3.11 does not cite ArithmeticGaloisDuality. So 3.11 (e) and the planned section prove the same existence statement twice, by the same route, once on the compact frame of `GM_p` and once on an open curve. The filed text asks for the general section, so it stays; the design should say which of the two the roadmap rests on.

Either derive 3.11 (e) from the planned section (cite it on the Needs line by its layer and description, add the prerequisite to the plan, and reduce the route of (e) to the dictionary already written in the paragraph "The general statement"), or keep the direct route and empty the entry's `neededBy`, saying in 3.11 that the general section is added for the supplier's readers and not used here.

## C04 — The planned route for the trace section applies Hochschild–Serre "for the complex `𝔾_m/n`", while the cited section states it for a sheaf.

In the entry for §R02.4.10 (lines 1148–1154) the quasi-isomorphism `h/n` is derived from "the Hochschild–Serre spectral sequence of the profinite Galois covering … for the complex `𝔾_m/n`". SchemeAndStackFoundations §2.15 (`hochschildSerre_galois_covering`) is stated "for a Galois covering `Y → X` with group `G` … and an abelian sheaf `F` on `X_ét`", with the continuous version for profinite coverings. The step is sound, and the entry for §R02.4.9 already handles the same point for `Ra_!F` by naming the hypercohomology spectral sequence; here the passage from the sheaf statement to the two-term complex is left unsaid, and the writer of the unit will have to supply it.

Add the half sentence: the statement for the complex follows from the sheaf statement by the hypercohomology spectral sequence, or by applying it to the two torsion cohomology sheaves of `n : 𝔾_m → 𝔾_m` (its kernel `μ_n` and its cokernel) and the five lemma. As a model of the indexing I computed the constant sheaf `ℤ` on `Spec 𝔽_q`: `H^i(Ẑ, ℤ) = ℤ, 0, ℚ/ℤ`, so the fibre of `n` has `H¹ = H² = ℤ/n` and `H³ = 0`; the fibre of `1 − φ` on `ℤ` has `H⁰ = H¹ = ℤ`, and its fibre of `n` has `H¹ = H² = ℤ/n`: the two sides agree degree by degree.

## C05 — The module clause of the planned specialization criterion drops the hypotheses of the lemma it cites.

The entry for §F.0.A3 (line 1081) says "the same holds for sheaves of `Λ`-modules with finite stalks (Lemma 59.75.6, Tag 0GKC)". The lemma (Stacks line 6249) takes `Λ` a Noetherian ring and stalks that are finite `Λ`-modules, and concludes "finite type, locally constant". "Finite stalks" can be read as finite sets (then the clause follows from the criterion for sheaves of sets and needs no lemma) or as finite modules (then Noetherian is needed: the proof maps the constant sheaf on a stalk, which must be finitely presented). State the clause as the lemma has it, or say that finite sets are meant and drop the second citation.

## N01 — Three sentences inside the entries for the planned sections are about this roadmap, not part of the units.

"The locally noetherian case is the form 1.2 (b) uses", "this answers the half of EtaleHomotopyTypes' request" (in §F.0.A3) and "The route below builds no invariant map" belong to the contract list or to 1.2 and 3.11; a unit written into a supplier cannot refer to its consumer. A word marking them as commentary would keep them out of the units.

## N02 — Two Checks carry wording that describes something other than what they compute.

The Check of 3.9 headed "Calibration sees the two ends with opposite signs" tests a formula that adds the two orders (the opposite signs are those of `ι_0` and `ι_∞`); and the last Check of 1.5 ends "an instance that a form of (c) over fields `K` only does not reach", which reads as a remark on an earlier wording. "Calibration adds the orders at the two ends" and "the base need not be a field" say what is computed.

## Verified sound

### The first review, finding by finding

| Earlier finding | State | The repaired passage, and how I checked it |
| --- | --- | --- |
| F01, four family suppliers had no sections to resolve | repaired | CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindows, NeronModelsAndHeights and AbelianDualityAndLifting each have a design on the board's main branch with an accepted verdict, at lines 552–560 of its merge order, before the place this roadmap takes. I read each cited clause there (table below). |
| F02, additivity of `f` and `g` in 2.6 (b) | repaired | "an additive `f : K → X` onto the elements of `X` killed by `n`" and "an additive `g : X → L` is onto with kernel `nX`", with the two negative-control Checks; OAI26lib Splits.lean, `tors` and `coker` (lines 43–45, 62–64), has `f : K →+ X`, `g : X →+ L`. |
| F03, base of 1.5 (c) | repaired | "every commutative ring `K` with `Spec K` locally noetherian and every morphism `Spec R → Spec K`"; OAI26lib Trace.lean, `gm_vanish` (line 36), has `[CommRing k] [IsLocallyNoetherian (Sp k)]`. |
| F04, overview dropped "if it is onto" | repaired | "the pairing satisfies the lock at `ℓ`, and if it is onto, no nonzero element of `HC^i(A)`, `i ≥ 3`, is killed by `ℓ`"; OAI26lib Away.lean, `step` (lines 179–184), has the same implication. |
| F05, vanishing of `Ẑ`-cohomology above degree one | repaired | "`H^a = 0` for `a ≥ 2`, because the coefficients are discrete and killed by `ℓ` … and `Ẑ` has cohomological dimension one"; the three Tau Ceti declarations exist at the pin (below). |
| F06, unsigned family citations | repaired | Every Needs line and Dependencies paragraph writes the full name and `§` or `§§` (for example "AbelianDualityAndLifting §§1.1, 2.3 and 3.6"); I found no list after a bare opener and no shorthand. |
| F07, planned supplier route referred to 3.11 (a) | repaired | The entry for §R02.4.10 now carries its own fibre convention and cocycle computation and names no section of this roadmap as an input. |
| C01 (two additions expect `F.9`) | settled last round | One remark stands: TwistedBundlesAndHermitianPencilsPartIV also adds an `F.9` to EtaleCohomologyFoundations, on another subject; the second to merge renumbers its addition and its citations. |
| C02 (provenance pointer) | repaired | "its §2.1 (a), the trace isomorphism on curves". |

The repaired patterns were looked for elsewhere: every map in 2.6, 3.10 (d) and 3.11 (a) that must be additive is said to be; the four overview headlines carry the hypotheses of 1.13, 2.14, 3.9, 3.11 (d), (e) and 3.12 (d); no other planned unit refers to a section of this roadmap as an input (N01 lists the commentary). C01 above is the one further place where a statement's range differs from the filed one.

### Family suppliers, read on the board's main branch

| Cited | States what is used |
| --- | --- |
| CrystalsAndSyntomicWindowsPartVI §1.1, opening, (a)–(c), (e), (f), (i) | Fibre `d(x, y) = (dx, f x − dy)`, connecting map `y ↦ (0, −y)`; frames with `Φ∘res = res`, `W`, `hs`, goodness for every `n > 0`; cup as `H(res)`, two connecting maps, the inverse of `H(hs ⫽ n)` and the projection; pockets and short exact sequences of `C`; the pocket of a group with `U = A_id`, `L_v = A_(tip_v)`; the compact frame and the end classes `∏ A(tip_v) → H¹(C)`. |
| CrystalsAndSyntomicWindows §1.1 (a), (b) | `k`, `k[T, T⁻¹]`, the field of series returning under the Frobenius, `φ = a⁻¹` (with the same `𝔽_8` Check); `K[T, T⁻¹]` principal for every field `K`. |
| NeronModelsAndHeights §1.1 (a), (b) | `G_p`, `L_p`, `sgn`, `ι_e : T^i ↦ T^(sgn(e)·i)`; the torus as the complement of the two closed points `0`, `∞` of degree one in `ℙ¹` over `𝔽_p`. |
| AbelianDualityAndLifting, Conventions, §§1.1 (a3), (b), 2.3, 3.6 (a)–(e) | Commutative groups over `S` (separated, finite type); (Rig) over every base; projective abelian schemes as the formal library's abelian varieties; dual pairs; étale multiplication for `n` invertible; biextensions, flips, bends over `(f, g)` in the direction 3.10 uses; row extensions, their existence, maps along bends and the Baer sum; (divide) and (realize) over every scheme. |

Suppliers on the content repository's main branch, opened again this round: EtaleCohomologyFoundations §§F.0.1, F.0.2, 0.7, F.2.5, F.3.0, F.3, 0.11 (curve duality for constructible finite-Tor-amplitude coefficients over a base where `n` is invertible, which covers the use in the entry for §R02.4.9); ArithmeticGaloisDuality §§R02.2.1, R02.2.3a (`H¹` only), R02.4.5, D7.5, with §R02.4.8 the last unit of Layer R02.4; SchemeAndStackFoundations §§2.1, 2.11 (`hilbert90`, `finite_pushforward_exact`), 2.15 (the four named statements), 2.16 (`curve_Gm_cohomology`: `H^q = 0` for `q ≥ 2` on a smooth curve over an algebraically closed field); DefectOfValuedFields §4.1; AbelianSchemesAndArithmeticModuli §§A0.3, A3.2; GaloisActionOnEtaleCohomology §2.5. DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (a)–(c) was read at the head of its open pull request, with the two sections it plans for SchemeAndStackFoundations and GaloisActionOnEtaleCohomology; (RE) is the case of the first that the Conventions describe.

Pinned declarations opened (file at the pin): `TauCeti.zHat.cohomologicalDimension_eq_one` and `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` (Topology/Algebra/Group/Profinite/ZHat/CohomologicalDimension.lean; the second takes a discrete torsion module with continuous action); `TauCeti.FiniteField.galoisGroupEquivZHat` (FieldTheory/Finite/GaloisZHat.lean, `Gal(L/k) ≃ₜ* zHat`, arithmetic Frobenius to the generator); `LaurentPolynomial.instIsPrincipalIdealRing`; `TauCeti.AlgebraicGeometry.LineBundleClass.specEquivPic` and `subsingleton_spec`; `TauCeti.AlgebraicGeometry.AbelianScheme`; `CategoryTheory.Sheaf.IsLocallyConstantIn`; `TauCeti.IsStrictlyHenselianLocalRing`; `AlgebraicGeometry.Scheme.GmEtale`; Mathlib `AlgebraicGeometry.Scheme.smallEtaleTopology`, `isConservative_pointSmallEtale`, `CharacterModule.dual_surjective_of_injective`, `exists_character_apply_ne_zero_of_ne_zero`, `eq_zero_of_character_apply`, `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`, the two `to_additive` forms in Algebra/FiveLemma.lean, and the instance `Subsingleton (Pic R)` for a GCD domain in RingTheory/PicardGroup.lean. No name is missing.

### The four planned supplier sections

Each is declared in the plan, listed under its supplier as a section the package adds, and cited on Needs lines by layer and description. EtaleCohomologyFoundations and ArithmeticGaloisDuality are on main and have the layers named (EC.2, EC.5, R02.4). Each statement is in the supplier's generality: any scheme with finitely many irreducible components on quasi-compact opens; any field `k` and proper `X` with discrete valuation rings at the removed points; any smooth geometrically connected affine curve over `𝔽_q` and any `ℓ` prime to `q`; any such curve with `Pic(U_k̄) = 0` and points of any degree. Searches of the roadmaps on main and at the open heads for the Stacks tags 0GJ7 and 0GKC, for `H³_c(U, 𝔾_m)`, and for the splitting and trace vocabulary found no other statement of them. C03, C04, C05 and N01 are the remarks on them.

### Adversarial pass (values computed this round)

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Overview, step away from `p` | `X = 0`, `Y = ℤ/3`, `ℓ = 2` | Lock holds (`χ∘2 = 0` forces `χ = 0`); image of `d` has 1 element, `Hom(ℤ/3, ℚ/ℤ)` has 3 | One lock does not give onto-ness; the conditional wording is needed and present | none |
| 1.5 (c) | `R = K = ℤ`; `R = 𝔽_p[T, T⁻¹] → Spec ℤ`; `R = ℤ[√−5]` | `Pic ℤ = 0`; sections on étale `V` are `O(V)^×` and `Pic(G_p) = 0`; class group of order 2 | True on the filed range; the principal ideal hypothesis is needed | none |
| 2.6 (b), torsion clause | `K = X = Y = ℤ/3`, `f = id`; `f` exchanging 0 and 1; `n = 1` | `q(c)(y) = cy`; required `frac_3(q(0)(1)) = 1/3` against `q(0) = 0`; `n = 1`: `f = 0 = q` | False without additivity, true with it | none (repaired) |
| 2.6 (b), cokernel clause | `X = Y = ℤ/4`, `n = 4`, `g = id`; `g` a bijection to `(ℤ/2)²`; `d = id` on `Hom(ℤ/4, ℚ/ℤ)`, `n = 2` | `ℤ/4` on both sides; exponents 2 and 4; `X/2X ≅ ℤ/2 ≅ Hom(2ℤ/4ℤ, ℚ/ℤ)` | As stated | none (repaired) |
| 2.6 (d), assembly | `Y = 0`; `X = ℚ → ℚ/ℤ = Hom(ℤ, ℚ/ℤ)`; `X = 0`, `Y = ℚ` | Locks say `X` is `ℓ`-divisible, Splits says divisible; lock at `x′ = 0`, `χ = 1/ℓ` fails (`ℓx = 0` forces `d(x) = 0`) and the kernel `ℤ` is not divisible; all locks hold (`ℓ` bijective on `ℚ`) but `Hom(ℚ, ℚ/ℤ) ≠ 0` | Finite generation of `Y` is needed and stated | none |
| 1.2 (c) | strictly henselian `S`, `X = S ⊔ S`, `T` a geometric point into one copy; generic point of a strictly henselian trait | 2 lifts, exactly 1 with `a∘u = v`; 0 lifts | Properness and the marked lift have separate roles | none |
| 1.3, tameness | `𝔾_m`, `n = p`; `n = 1`; `n = 0`; abelian scheme of dimension 0 | `T` has no `p`-th root in a separable closure of `𝔽_p(T)`; kernel 0; image of `0` is `{1}`; rank `n⁰ = 1` | As stated | none |
| 1.4 (iv), (v) and 2.14 | `(p, ℓ) = (3, 2), (5, 3), (7, 3)`, `F_U = ℤ/ℓ` | `#(ℤ/ℓ)/(p − 1) = gcd(ℓ, p − 1) = 2, 1, 3` and `#μ_ℓ(𝔽_p) = 2, 1, 3`; for `μ_ℓ`: `ℓ` | Both sides of (v) agree; the twist in (iv) matters | none |
| 1.13 | `F_U = ℤ/ℓ`, degree 0 | kernel of `ℤ/ℓ → (ℤ/ℓ)²` is 0; `H⁰_c` of the affine curve is 0 | Agree | none |
| 3.9 (b), calibration | `u` from the global unit `T`, `n = 4`; `u = (T, T)`, `n = 6` | orders `1 + (−1) = 0`, `tr(0) = 0`; with `ord_0 − ord_∞`: `2/4 ≠ 0`; `2/6 = 1/3` | Sign convention pinned | none (N02 on the heading) |
| 3.11 (a), cocycle | fibre convention | `d(a₁, u₁) = (da₁, hs a₁ − du₁) = 0`; `d(a₂, −u₂) = (n a₁, hs a₂ + du₂) = (n a₁, n u₁ − z) = (0, −z) + n(a₁, u₁)`; so `δ_hs(z) = −n t`, `n·w(t) = deg z`; `n = 3`, `deg z = 1` gives `1/3` | Correct | none |
| 3.11 (e), torsion of `H²` | `U_p` | `H²(U_p, 𝔾_m) = H²(Ẑ, k^× × ℤ) = 0 ⊕ ℚ/ℤ`: torsion and nonzero | "Torsion" is what holds; `H²(ar)` injects into it since `H¹(Spec L_p, 𝔾_m) = 0` | none |
| 3.12 (c) | the two forms of the extension criteria | hypothesis over every scheme against over locally noetherian `Spec k`; conclusion true under both by (d) | Statement true; wording wider than filed | C01 |
| Planned §F.9 | `r = 0`; one rational point removed from `ℙ¹`, `F = ℤ/ℓ`, degree 0 | fibre of `RΓ(X, F) → 0` is `RΓ(X, F) = RΓ_c`; kernel of `ℤ/ℓ → ℤ/ℓ` is 0 `= H⁰_c(𝔸¹)` | Holds in the degenerate case | none |
| Planned §R02.4.9 | trivial module `ℤ/2`; `ℓ = 1`; `ℓ = 4`, `F = ℤ/2`, `q = 3` (stalks not free) | `H⁰ = H¹ = ℤ/2`, `H² = 0`; all groups 0; `#Hom(ℤ/2, μ_4) = 2 = #Hom(H³_c, ℤ/4)` | Two columns need the cited vanishing; freeness is a hypothesis of the route, not of the truth | none |
| Planned §R02.4.10 | points of degree 2 and 3 with orders `−1`, `1`; constant `ℤ` on `Spec 𝔽_q` as a model of `h/n` | total degree `−2 + 3 = 1`, value `1/n`; `ℤ/n` in degrees 1, 2 on both sides | gcd one suffices; indexing of the fibre of `n` consistent | C04 |
| Conventions | `ι_∞(T + T⁻²)`; `β³ = β + 1` in `𝔽_8`; `f = 0 : ℤ → ℤ` | `T⁻¹ + T²`; `β⁴ = β² + β` and `(β² + β)² = β`; connecting map `1 ↦ [(0, −1)]` | As stated | none |

### Sources

All fourteen sampled sections were set against the text. OAI26lib, read in the cached files at commit 25d68c0: Spec.lean (trace, calibration, compatibility, duality, the class with `h` as its only hypothesis), Splits.lean, Lock.lean (`Lock`, `trans`, `surj_of_surj`, `of_ker`, `ker_of_detect`, `assemble`, each with finite generation where the README has it), Top.lean (the three fields of tameness, the class for `p.Coprime n`, the five fields of Top), Coinv.lean (six fields, matching (1)–(5)), Pulling.lean, Lisse.lean, Strict.lean (`properLift`, `finiteLifts`, `liftEtale`), Tame.lean (`kernel_et_lisse` over a locally noetherian base, `of_etale`), Frame.lean, Pocket.lean, End.lean (`exact_endPair`, `surjective_endPair`), High.lean, Torsion.lean, PullingAPI.lean, Extension.lean, Rich.lean, Watch.lean, Realizes.lean, Trace.lean (`WildBr`, `trace_exists` with its three class arguments, `Calibrated.rich`), Away.lean (`step`), ExtensionSpec.lean, Cx/Fiber.lean (the differential) and the assembly file (tame class with no argument; coinvariants, top, extension criteria and the duality class with the arguments the Provenance section lists, fourteen for the last). The line numbers in the Provenance section agree with the files wherever I compared them (Splits 18 and 58, Trace 32, 49, 142, 153, Away 175–180, the five assembly ranges).

Stacks: Remark 59.75.3 (0GJ5), Lemma 59.75.5 (0GJ7), Lemma 59.75.6 (0GKC, see C05), Lemma 59.57.6 (0DV3) say what is claimed. MilneADT: the definition of compact support (pp. 165–166), Proposition 2.3 (p. 166), Lemma 2.4 (p. 167), Proposition 2.6 (p. 169), Theorem 3.1 and Corollary 3.3 (p. 177), Theorem 5.2 (p. 199), III Lemma 8.1 (p. 289), printed pages read from the running heads. OAI26TCD: Theorem 1.2 (p. 2), §13.2.1 (p. 64). Suz20 (arXiv v4): Theorem 3.1.3, Proposition 3.2.1. Every cited work is in the manifest; nothing was fetched and the manifest is unchanged.

### Ownership and overlap

Nothing else on main or at the open heads states the duality class, the calibrated trace, Splits and Lock, or the four planned sections. The lead that an open revision defines EtaleCohomologyFoundations §F.9 is a collision of ids for two subjects (see the table above), not a dependency.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFields, EtaleCohomologyFoundations, DeligneWeightsAndPurityPartII, TateShafarevichFiniteness (scope and summary), and relied on the first review's reading of DivisorClassesOnSurfacesOverFiniteFieldsPartII and the two TwistedBundlesAndHermitianPencils parts; the sheaf of points of a group belongs to DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2, the end statement and the theorem of Kato and Trihan to DivisorClassesOnSurfacesOverFiniteFields, local constancy, compact support and curve duality to EtaleCohomologyFoundations; nothing else shared.

### Mechanical checks

Dependency check, with the merge order of this branch and then with the board's main merge order:

```text
candidate: AbelianDualityOnTori is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1071 edges, 0 problem(s)
candidate: AbelianDualityOnTori is not in the merge order yet; checked as if placed after CrystalsAndSyntomicWindowsPartVI (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1075 edges, 0 problem(s)
```

No UPWARD and no CYCLE line. The section check prints fourteen lines of one shape and nothing else that blocks:

```text
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:164: CrystalsAndSyntomicWindows §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:164: CrystalsAndSyntomicWindowsPartVI §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:164: NeronModelsAndHeights §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/AbelianDualityOnTori/README.md:281: AbelianDualityAndLifting §1.1: no roadmap has that name
(ten more of the same shape, at lines 373, 420, 420, 563, 697, 697, 743, 886, 886, 886, for the same four roadmaps)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 14 finding(s) against 743980a2856c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Downstream use

The statements were taken from the overview's headlines and the Downstream consumers list.

Downstream use: the duality class (3.9 (e), used by AbelianDualityOnToriPartII and FunctionFieldLeadingTermsPartII), 8 clauses: prime and torus → Conventions, NeronModelsAndHeights §1.1; compact frame of `GM_p` and goodness `h` → 1.1 (c), (d), CrystalsAndSyntomicWindowsPartVI §1.1 (a), (i); `cup_n` → its §1.1 (b); `endPair` and orders → 1.1 (e), 1.5 (a); trace and calibration → 3.9 (b); dual pair, biextension, flip → AbelianDualityAndLifting §§1.1 (b), 3.6; extension at a point and `δ_E` → 3.9 (a), 2.8 (a), (b); Splits and vanishing above degree two → 2.6 (b), 3.9 (d).

Downstream use: the calibrated trace (3.11 (e), (d)), 5 clauses: `h` → hypothesis; `H²(Spec G_k, 𝔾_m) = 0` → SchemeAndStackFoundations §2.16; `H¹` of fields and of `G_k` → 1.5 (c), SchemeAndStackFoundations §2.11; torsion of `H²(ar)` → SchemeAndStackFoundations §2.15 and Stacks 0DV3; the algebra of the trace → 3.11 (a); richness → 3.11 (d) (definition in 3.10 (d), see C02).

Downstream use: the step at `ℓ ≠ p` (3.12 (d)), 6 clauses: rich trace → 3.10 (d); dual pair with `D(U_p)` finitely generated → 3.9 (d); `cap` → 3.10 (c); torsion pockets, pulling, lisse → 1.2, 1.3, 2.7; top-degree statements → 2.14 with 1.13 and the planned sections §F.9 and §R02.4.9; realization and the two criteria → 3.12 (a), (b), AbelianDualityAndLifting §3.6 (e); lock and conditional test → 2.6 (c), 3.10 (e).

There is no Lean file at the design stage, so the padding probe and the headline check have nothing to run on; the headlines for the package stage are the four of the overview and the assembly lemma 2.6 (d), of which the last is statable on Mathlib's `CharacterModule` with simple definitions of Splits and Lock.

### Filed text, wording, arrangement, scope

The twelve numbered sections of the filed text (board issue 45408) were compared with §§1.1–1.5, 2.6–2.8 and 3.9–3.12, statement by statement, with their statuses, the paragraph on deep terms and the comparison with the manuscript (both in the Provenance section), and the end goal (the first sentences of the Summary). §5 (c) is back on the filed range; §6 (b) is carried as corrected by F02 of the first review (corrected: F02); the family citations follow the suppliers' texts to the ids their designs carry; §§1.13 and 2.14 and the clauses 1.3 (e), 3.11 (e), 3.12 (d) are additions beside the filed statements, which stay. C01 records the one place where a hypothesis is worded more widely than filed.

Filed text: 12 sections compared; departures: none.

Source independence: 26 passages compared with 5 sources, none shared beyond short technical phrases (the longest, seven words on the degree modulo `m`, in the Provenance comparison with OAI26TCD §13.2.1); largest share OAI26lib, 69 of 89 locators by my count; it is a formal library with no table of contents, and its folders were compared instead: each layer draws on several of them and no run of layers follows one folder, the order being forced by 1.13 → 2.14 → 3.12 and 2.6 → 3.9 → 3.10 → 3.12: independent.

Research link: The calibrated pairing on the torus is an input to the formal route to the Birch–Swinnerton-Dyer formula over function fields in OpenAI (2026) (OAI26lib; OAI26TCD §13.2.1, Theorem 1.2). Its classical setting is Milne's arithmetic duality (2006, II §§2–5) and Suzuki's duality for curves (2020, Theorem 3.1.3); rests on the README's Provenance section and the texts read.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OAI26lib statements and their role in new proofs. The subject is arithmetic geometry; the cited formal definitions and closed terms were read. Classical context is Suzuki, Nagoya Mathematical Journal 240 (2020), and Milne, Academic Press (1986)/BookSurge (2006). Native sites, characters and abelian schemes provide the lower interfaces.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). The design has no Lean file; the closed terms of the formal library were read as text, not checked by a kernel.
- The four family suppliers were read as accepted designs on the board, not as roadmaps on the content repository; their packages and ports may still move section ids, and the citations must follow.
- The numbering of the published version of Suz20 was not compared with arXiv v4, which the README cites.

Automatic checks set aside as false positives: the fourteen UNRESOLVED lines above (the four roadmaps exist as accepted designs on the board's main branch, before this roadmap in its merge order; the check reads the content repository only, and no edit of this README would clear them short of deleting true citations); the citation leads for EtaleCohomologyFoundations §F.0.A3 and ArithmeticGaloisDuality §§R02.4.9 and R02.4.10 (planned additions); the lead that an open revision defines EtaleCohomologyFoundations §F.9 (another subject under the same id).

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "69e63a31a69866408ad1ece12b6897714bcc0ba6", "job": "REV-DESIGN-AbelianDualityOnTori~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
