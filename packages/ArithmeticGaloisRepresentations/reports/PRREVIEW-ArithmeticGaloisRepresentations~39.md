# Review of ArithmeticGaloisRepresentations (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 226 changed lines since `a0d9a08`. The change adds six units (§§1.15–1.17, 6.7, 7.13, 7.14) with their dependency, downstream and reference lines, and removes nothing. Every statement, route and Check in them was recomputed and the five sources they rest on were read at their locators; no statement is false and the record of the README on `main` is intact, so there is no finding. Six small corrections concern the changed text (§1.15 is narrower than its source and its own route; §6.7's citation is to a special case; two units lack locators; two neighbouring roadmaps on `main` are not recorded; the scope list and supplier contracts were not updated), and three small corrections and one format note in untouched text are carried over. Nothing is left for a human to decide.

## C01 — §1.15 is stated in characteristic 0 only, although the cited theorem and the route given hold for alternating forms over every field and for symmetric forms in characteristic ≠ 2

As written the unit cannot be used for residual representations, which is the case the cited paper is written for. Serre's Theorem 4.2.1 is over an arbitrary field `k`, for alternating forms in every characteristic (case (4.1.2)) and symmetric forms when `char k ≠ 2` (case (4.1.3)), pp. 9–10. The route of §1.15 uses nothing about characteristic 0: `S ∩ S^⊥` is `0` or `S` for a simple `S` over any field, and in characteristic 2 the form `f′(s) + εf(s′)` on `S ⊕ S^∨` is still alternating, since `⟨(s, f), (s, f)⟩ = 2f(s) = 0`.

The repair would let `E` be any field, with the form alternating, or symmetric with `char E ≠ 2`, and write "alternating" where the text has "`ε`-symmetric with `ε = −1`" (the two differ only in characteristic 2). The characteristic-0 case that KloostermanMomentsAndPotentialAutomorphy §9.2 uses is then a special case.

## C02 — §6.7 cites Nekovář's Proposition 6.1.1 for every abelian variety over every number field, but that proposition is stated for the paper's own abelian variety and quotes Bogomolov and Serre

A reader who opens the citation finds the statement only for one `A/H`, and no proof. In Nekovář's §6, `A` is the paper's `GL₂`-type quotient of a Shimura-curve Jacobian and `H = K(α)`; Proposition 6.1.1 states (i) with the attribution "Bogomolov [Bo]" and (ii) with "Serre [Se 3]" for that `A/H` (nekovar lines 1632–1635), and stands wholly on preprint p. 35, not pp. 35–36. The general statement of §6.7 is true; it is Bogomolov's theorem and Serre's.

The repair would cite the two primary references, as Nekovář's bibliography gives them (F. A. Bogomolov, *Sur l'algébricité des représentations l-adiques*, C. R. Acad. Sci. Paris Sér. A–B 290 (1980); J.-P. Serre, letter to M.-F. Vignéras of 10 February 1986, Œuvres IV, pp. 38–55), and keep Nekovář as "Proposition 6.1.1, p. 35, where both are quoted".

## C03 — §7.13's Zariski-closure criteria and §7.14's definition carry no locator, although both come from the texts their consumers cite

Without a locator an implementer cannot match these targets with the forms the consumers ask for. In §7.13, criteria (a) and (c) are BCGP25 Lemma 7.1.2(1) and the first case of Corollary 7.1.4 with its proof (pp. 153–154); (b) is a variant of Lemma 7.1.2(2), with the hypothesis on the closure of `ρ(Γ)` instead of on an index-two subgroup. One parenthesis saying so would do.

§7.14 is the notion of Clozel–Harris–Taylor, Definition 2.5.1 (p. 55, the `GL_n` form), whose fourth condition tests the simple submodules of the trace-zero matrices, not of `M_n(k)`. The two agree under (B2): then `p ∤ n`, `M_n(k) = ad⁰ ⊕ k·1` and `M_n(k)^H = k·1`, so the only simple submodule outside `ad⁰` is `k·1`, and `tr(e_{h,α}·1) = 1`. Adding "(CHT, Def. 2.5.1, p. 55; under (B2) testing `M_n(k)` is equivalent to testing `ad⁰`)" would record both the source and the difference.

## C04 — §1.16 makes this roadmap the owner of kernel fields without saying that ArtinRepresentations §9.1's splitting field is a special case

Two definitions of one field are otherwise planned side by side. ArtinRepresentations §9.1, on `main`, defines `splittingField ρ̄` of a continuous `ρ̄ : G_F → GL_n(𝔽)` as the fixed field in the separable closure of the kernel, and proves it finite Galois of degree the order of the image: this is §1.16's kernel field of `U = 𝔽ⁿ` with its statement (1). ArtinRepresentations consumes this roadmap, so §1.16 is the right owner of the general notion. One clause in §1.16 or in `## Downstream consumers` would say that the splitting field of ArtinRepresentations §9.1 is the kernel field of `𝔽ⁿ` under `ρ̄`.

## C05 — The downstream paragraph does not name GSp4NonregularModularityLifting, whose supplier contract asks this roadmap for exactly §7.13's definition

A reader of the new paragraph learns only of AbelianSurfacesModularity. GSp4NonregularModularityLifting, on `main`, declares under "From TauCetiRoadmap.ArithmeticGaloisRepresentations" that this roadmap must provide BCGP25 Definition 7.1.1 "with its exact adjoint condition, coefficient field and restriction behavior", and its §10.1 restates the definition inline while citing §§7.10–7.11 for it. §7.13 now gives the definition, the adjoint condition (`sp₄`, rank 10) and the behaviour under overgroups and conjugation; it says nothing on the coefficient field.

The repair would add that roadmap's §10.1 to the downstream sentence on §7.13 and, in §7.13, one sentence on coefficients: for a finite extension `E′/E`, integral enormousness over `E′` implies it over `E` (a simple `E[H]`-module `W` has a simple `E′[H]`-submodule `W′ ⊆ W ⊗ E′`, and an eigenvector of `h` in `W′` gives the eigenvalue `1` on `W`), the converse not being claimed.

## C06 — The scope list and the supplier contracts do not record the new units

`## Scope and ownership` lists what each layer owns and names none of the new objects: forms on semisimplifications, kernel fields, reductive identity components (Layer 1), homotheties in `ℓ`-adic images (Layer 6), integral enormousness and big subgroups (Layer 7). `## Exact supplier contracts` names ReductiveGroups layers 0, 2, 3, 6 and 9, not layer 5 (the unipotent radical), which §1.17 and the Layer 1 Dependencies now consume; the Mathlib contract omits `InfiniteGalois.IntermediateFieldEquivClosedSubgroup` and `Polynomial.cyclotomic.irreducible_rat`, both on §1.16's *Needs:* line. One clause in each of the three scope bullets, "layer 5 (the unipotent radical)" in the ReductiveGroups contract and the two Mathlib names would bring them up to date.

## C07 — Untouched text: `AbsoluteValue.toValuation` (`README.md`, §2.1 *Absolute-value places*, line 1255) is in neither pinned library

The sentence presents it as a library declaration; the only `toValuation` in Mathlib at the pin is `AddValuation.toValuation`, and Tau Ceti has none. Saying that the target defines it would fix the sentence. For a separate pull request.

## C08 — Untouched text: four declarations named as library declarations in §2.1 (`README.md`, lines 1289–1290 and 1322–1323) are not at the pins

`NumberField.nonempty_setOf_liesOver_infinitePlace`, `NumberField.exists_smul_eq_of_liesOver_infinitePlace`, `AbsoluteValue.isNonarchimedean_iff_of_liesOver` and `NumberField.isInfinitePlace_iff_of_liesOver` occur nowhere in the pinned Mathlib or Tau Ceti. Say that they are proposed names, or cite them once the pin has them. For a separate pull request.

## C09 — Untouched text: the supplier SubspaceTheorem (`README.md`, §2.1 *Needs:*, line 1314) appears in no supplier contract

The *Needs:* line consumes SubspaceTheorem §§0.1 and 0.2, and it is the README's only mention of that roadmap. A `### From TauCetiRoadmap.SubspaceTheorem` subsection would say what is assumed of each section. For a separate pull request.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 6120) lists only Ch. VII, §§7–8, while §2.1 cites Ch. I §9 and Ch. II §§3, 6, 8, 9

## Previous findings

- The previous review read this same head and had no finding. Its five small corrections on the changed text are unrepaired, the text being unchanged; each was verified again and stands above as C01–C04 and C06. C05 is new.
- Its three small corrections and one format note on untouched text were verified again at the pins and stand as C07–C09 and N01.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §1.15, `S^∨` is a left module and the quotient map is linear | `(bc·f)(s) = f(c*b*s) = (b·(c·f))(s)`; `⟨bx, s⟩ = ⟨x, b*s⟩ = (b·f_x)(s)` | Holds |
| §1.15, hyperbolic form | Swap: `f(s′) + εf′(s) = ε(f′(s) + εf(s′))`; `⟨(bs, bf), (s′, f′)⟩ = f′(bs) + εf(b*s′) = ⟨(s, f), (b*s′, b*f′)⟩` | Holds |
| §1.15, `g* = μ(g)g⁻¹` | `(gh)* = μ(g)μ(h)h⁻¹g⁻¹ = h*g*`; `g** = μ(g)μ(g)⁻¹g = g`; compatibility is `⟨gx, gy⟩ = μ(g)⟨x, y⟩` | Anti-involution |
| §1.15, Checks 1–3 | Unipotent on `E²`: `S = Ee₁ = S^⊥`, form `f′(s) − f(s′)`; swap: `⟨(1,1),(1,1)⟩ = 2`; rank 1 has no nondegenerate alternating form | True |
| §1.15 against Serre, Thm 4.2.1 | Source: any `k`, alternating, or symmetric with `char ≠ 2`; README: characteristic 0; over `F₂`, `2f(s) = 0` | Narrower (C01) |
| §1.16 (1)–(3) | `𝔽₇(1) ⊕ 𝔽₇(2)`: `ker χ ∩ ker χ² = ker χ`; `ℚ(ζ₇)·ℚ(ζ₇ + ζ₇⁻¹) = ℚ(ζ₇)`, degree 6, not 18 | Holds |
| §1.16 (2) both ways, and Checks | `ker χ² = {±1}`, fixed field real cubic; `E = ℚ(√−7)`: image `{1,2,4} ≠ 1`, `ℚ(ζ₇) ⊄ E`; trivial `U`: `L = F` | Holds |
| §1.17 | BMR §2.4: closed `G`-cr subgroup has reductive `H⁰`; Borel of `SL₂`: `R_u(B) ≠ 1`, Levis are tori | Holds |
| §1.17, Check 3 | Unitriangular `F_p`-points in `GL₂(F̄_p)`: `(x + ay, y) ∝ (x, y)` forces `y = 0`; one Borel, no torus contains a unipotent | True |
| §6.7, bound | Nekovář Prop. 6.1.1, p. 35: (i) open (Bogomolov), (ii) index `≤ c(A/H)` for all `p` (Serre), for the paper's `A/H` | True; locator narrower (C02) |
| §6.7 (1)–(2) and Checks | `ℓ = 7`, `C = 5`: index ≤ 5 in order 6 is nontrivial; `ℓ = 2`: `u − 1` even; `(ℤ₃^×)² = 1 + 3ℤ₃`, index 2 at `ℓ = C + 1`; `g = 0`: `Aut = 1` | Holds; bound sharp |
| §7.13, definition against BCGP25 Def. 7.1.1 | Source: compact `H`, irreducible on `E⁴`, eigenvalue 1 on each simple `W ⊂ E ⊗ ad⁰`, reduction with 4 distinct eigenvalues; README the same for any subgroup | Agrees |
| §7.13, overgroups, conjugation, coefficients | Simple `W′` for `H′ ⊇ H` contains simple `E[H]`-module `W`; its witness serves `W′`. `E′/E`: eigenvalue 1 on `W′ ⊆ W ⊗ E′` gives it on `W` | Holds; descent in `E` not stated (C05) |
| §7.13, regular `h` lies in `G_m·S` | `λμ⟨v, w⟩ = ν⟨v, w⟩`; `λ² = ν` would make the `λ`-line radical; so pairs `{λ, ν/λ}`, `h = c·diag(λᵢ/c, c/λᵢ)`, `c² = ν` | Holds |
| §7.13 (a) | `exp(ad X_{−α})X_α`: third term has weight `−2α`, not a root of `C₂`; zero-weight part `[X_{−α}, X_α] ≠ 0` in `W` | Holds |
| §7.13 (b) | `3 + 3 + 4 = 10`; `Ad(h)(Y + hYh⁻¹) = hYh⁻¹ + h²Yh⁻² = hYh⁻¹ + Y`; `Y = 0` gives `h² = c`, two eigenvalues; `π₁ ∈ Ē[X] = Ē[h]` gives `hV₁ = V₁` | Holds |
| §7.13 (c) | `p` odd: `Gal ⊆ 1 + pℤ_p`; `p = 2`: `Gal ⊆ ℤ₂^×`, pro-2; semisimple element of a finite group in characteristic `p` has order prime to `p` | Holds, all `p` |
| §7.13, Checks 1–3 | Six pairs give `t₁ ≠ t₂`, `t₁t₂ ≠ ν`, `tᵢ² ≠ ν` = roots of ReductiveGroups §9B.5; `f(X²) = (X² + √a X + √b)²` in characteristic 2; `p = 7`, `ā = 3`: `3, 2, 6, 4 ≠ 1` | True |
| §7.14 (1) | `tr(e w) = π∘w∘i` for `e = i∘π`; `P^⊥` a submodule; nonzero `P^⊥` contains a simple `W`, failing (B3) | Holds |
| §7.14 against CHT Def. 2.5.1 | CHT tests `W ⊆ g⁰_n`; README `M_n(k)`. Under (B2): `p ∤ n`, extra simple submodule only `k·1`, `tr(e·1) = 1`; `n = 1`: both hold | Equivalent (C03) |
| §7.14 (2)–(4) | Span over `k′` contains `M_n(k) ⊗ k′`; `p ∣ n`: `tr 1 = 0`, `1 ∈ (ad⁰)^H`; §7.7 gives `H¹(H, M ⊗ k′) ≅ H¹(H, M) ⊗ k′` for finite `H` | Holds |
| §7.14, Check 3 | `tr(cσ) = a − a = 0`; `σδσ⁻¹ = −δ`, `c(xσ)c⁻¹ = xc^{1−p}σ`: no invariants; `tr(δ(β + cσ)) = 0`; over `F_{p²}`: `2 + 2 = 4` dimensions | True: ascends, does not descend |
| §7.14, Checks 1–2 | `n = 1`: `x^{p^r} = 1` forces `x = 1`, `tr(1·w) = w`; trivial group in `GL₂`: `H⁰ = ad⁰ ≠ 0` | True |

- Seeded sample: none of the fifteen sampled targets lies in the changed or affected text; §7.7's coefficient statement was read because §7.14 (2) rests on it. They were not re-verified. The README flags no locator as unverified.
- Source locators checked against the text: 5. Serre, §4.1, Thm 4.2.1 and Lemma 4.2.4, pp. 9–10 (arXiv:1708.00046v3, lines 362–421); BMR §2.4, p. 6 (arXiv:math/0408109v2, lines 261–264); Nekovář Prop. 6.1.1, preprint p. 35 (lines 1631–1644); BCGP25 Def. 7.1.1, Lemma 7.1.2, Cor. 7.1.4, pp. 153–154 (boxer-calegari-gee-pilloni-2025 lines 6919–6994); CHT Def. 2.5.1, p. 55 (clozel-harris-taylor-2008 lines 2661–2680).
- Library declarations opened at the pin: 4 present (`InfiniteGalois.IntermediateFieldEquivClosedSubgroup` in `FieldTheory/Galois/Infinite.lean`, `IsCyclotomicExtension.Rat.galEquivZMod` in `NumberTheory/NumberField/Cyclotomic/Galois.lean`, `Polynomial.cyclotomic.irreducible_rat` in `RingTheory/Polynomial/Cyclotomic/Roots.lean`, `modularCyclotomicCharacter` in `NumberTheory/Cyclotomic/CyclotomicCharacter.lean`); the 5 names of C07 and C08 absent from both libraries.
- Cross-roadmap citations resolved: 11. On `main`: ReductiveGroups §9B.5 (torus `diag(tᵢ, c tᵢ⁻¹)` and roots of `GSp₂ₘ`), Layer 5 (unipotent radical), Layer 6 (`G = R(G)·G_der`, so a semisimple group is its derived group); ArtinRepresentations §9.1; GSp4NonregularModularityLifting §10.1 and its contract. At this head: the six consumers of the new downstream paragraph, each citing the section named there (KloostermanMomentsAndPotentialAutomorphy §9.2; SmallRamificationAndAbelianVarietyBaseCasesPartII §§1.5, 2.1, 2.4; HeegnerPointEulerSystems §§7.2–7.3; AutomorphyLiftingBeyondTaylorWiles §§1.6, 5.6; AbelianSurfacesModularity's integral-enormity contract; SurfaceGroupCharacterVarieties §6.4).
- Record: 226 insertions, 0 deletions; no layer, heading, item, Check or Lean declaration removed or retitled; the ids 1.15–1.17, 6.7, 7.13, 7.14 are new; no section tag added or moved.
- Dependency check: `depcheck: 47 roadmaps, 187 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- `Suggested.lean` is unchanged against the merge base and elaborates with 20 `declaration uses sorry` warnings and nothing else. The one declaration reported as having lost a binder (`ResidualImage.isEnormous_symPower`) is indexed by `Fin n` and needs none. The change adds no headline theorem, so the downstream-use check of a full review was not run.
- The pull request's text was read against the head for this folder: its table of new units, its list of statements resting on a source (§1.17, the bound of §6.7, the definition of §7.13) and its account of §7.14 (ascent proved, descent refuted) agree with the head.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form, not a remark.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties. ArtinRepresentations §9.1's splitting field is the case `U = 𝔽ⁿ` of §1.16; it consumes this roadmap, which owns the general notion (C04). Integral enormousness is used by GSp4NonregularModularityLifting §10.1 under a contract naming this roadmap as its supplier, so this roadmap is the owner (C05). Homotheties in the image, forms on semisimplifications, reductive identity components of `G`-cr subgroups and big subgroups have no other owner on `main` or at this head. No open pull request drops an id this README cites and this one drops none; the other open pull requests that change this README merge cleanly with it. Ownership was checked against `main`, this head and the open heads the search tool reads.

Source independence: changed passages only; 8 passages (the six units, the downstream paragraph, the reference entries) compared with 5 sources (Serre, BMR, Nekovář, BCGP25, CHT), none shared beyond what a definition forces ("acts absolutely irreducibly on `E⁴`", "1 is an eigenvalue"); §1.15 argues by a simple submodule where Serre takes a maximal isotropic one, and §7.13 (a)–(b) by fixed vectors where BCGP25 lists eigenvalues. The changed passages carry 4 locators, one per source. The arrangement was not compared: no layer is added, removed or reordered.

Research link: the roadmap is the language in which Serre's conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021, 2025) are stated; the new §§7.13–7.14 are the image conditions of BCGP 2025 §7.1 and CHT 2008 §2.5. Rests on the README's summary and the sources read.

## Not verifiable

- The date "23 May 2007" and the published page range in the new Nekovář reference entry: the preprint text carries no date, and the published volume was not read.

## Source issues

- none

## For the human reviewers

- none
