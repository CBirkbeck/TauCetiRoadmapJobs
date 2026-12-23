# Review of UnipotentCharacterSheavesAndModularPackets (pull request #6721 at e8b33d4)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired (the comultiplication has its body, FourierDeligneTransform is cited for the vector-group transform and the Artin–Schreier sheaf, and the tensor supplier is FiniteTensorAndExactModuleCategories §§0.1–0.2), and the changed passages agree with the sources at every locator read. There are three small corrections and one format note, none blocking: one new locator, for noncommutative Serre duality in Boyarchenko's paper, holds only in arXiv's HTML rendering. One fact is left for the human reviewers.

## C01 — "[Bo10] §A.18" is the numbering of arXiv's HTML rendering only; in the PDF of the same version, and in [BD]'s own citation, noncommutative Serre duality is §A.12

Section 1.1 (lines 177–178) says "The noncommutative Serre-dual proof is [Bo10] §A.18, Proposition A.30, in the explicitly linked arXiv v3 (whose §A.12 concerns biextensions)", and the References entry (lines 456–459) and the pull request's description repeat it. In the PDF of arXiv:0712.2614v3 the appendix has subsections A.1–A.15: §A.12 is "Noncommutative Serre duality" and contains Proposition A.30 (Bo10 lines 2786–2799); there is no §A.18; §A.6 is "Bi-extensions", Remark A.12 is a remark on bi-extensions, and Proposition A.18 is a statement about commutative groups. [BD] cites the same place as [Bo10, §A.12] (BD line 1440). The HTML rendering numbers the appendix subsections differently (its A.18 is "Noncommutative Serre duality"), which is where the README's number comes from. A reader holding the PDF or the Selecta article finds nothing at §A.18 and is told that §A.12 is about something else.

The smallest change: cite "Proposition A.30" alone, or "[Bo10] §A.12, Proposition A.30 (§A.18 in arXiv's HTML rendering)", in 1.1, in the References entry and in the description, and drop the clause about §A.12 and biextensions. The other new [Bo10] locators (Proposition 5.11, Theorem 5.12, Corollary 5.13, §§8.1–8.4, Proposition 8.1) are the same in the PDF.

## C02 — 1.1 does not say who passes from the torsion kernel transform to Q̄ℓ for the universal local system

Section 1.1 reuses FourierDeligneTransform §§1.1–1.2 "for the universal local system E on H×H*". Those sections are stated for a torsion ring `Λ` and separated finitely presented schemes, and FourierDeligneTransform §3.7 carries only the transform `FT_ψ` and its isomorphisms to `O_E`, `E` and Q̄ℓ coefficients, not an arbitrary kernel transform. So the Q̄ℓ kernel transform with kernel E, on perfect groups, is built here: levelwise from §§1.1–1.2 (E is of finite order locally on H*, so each level is a rank-one lisse kernel of finite Tor amplitude), then through EtaleCohomologyFoundations §§F.0.4 and F.4.5, which the `*Needs:*` line of 1.1 already lists. The README says this for the vector-group case ("through perfection and the coefficient realization") but not for E; the supplier contract's "§3.7 coefficient realization" can be read as supplying it. One clause in 1.1, or in the `From FourierDeligneTransform` paragraph, saying that the adic realization of the kernel transform for E is constructed here would settle it.

## C03 — `metadata.toml` has no `core = true`

The file holds only `topic = "math.RT"`. The roadmap builds representation theory and algebraic geometry (character sheaves, fusion categories), which are core areas; the other `math.RT` roadmaps on main carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## N01 — One formula in 1.1 uses TeX subscript braces outside a code span

Line 155, `F′(M)=K_H⊗pr_H!(E⊗pr_{H*}^*M)`: put the formula in a code span, or write the second projection as `pr′` as [BD] (3.2) does.

## Previous findings

- R01 — repaired: `noncomputable def comultiplication … := (λ_ e).symm ≪≫ @asIso _ _ _ _ (p.arrow ⊗ₘ 𝟙 e) p.left_isIso`; `comultiplication_hom` closes by `rfl` and is marked a sanity check; one `sorry` remains, on `expansion_eq`.
- R02 — repaired: 1.1 "Reuse FourierDeligneTransform §§1.1–1.2's kernel-transform and composition interfaces … Do not rebuild those vector-group results"; `*Needs:*` of 1.1 and 3.1 and a `From FourierDeligneTransform` contract cite §§1.1–1.2, 2.5, 3.2, 3.4, 3.6–3.7. See C02.
- R03 — repaired: 2.2 `*Needs:*` and the contracts cite FiniteTensorAndExactModuleCategories §§0.1–0.2 (finite algebra models; tensor exactness and duality).
- C01 — repaired: "Define Av by pr₂_* under its inverse".
- C02 — repaired: "the anisotropic subquotient I^⊥/I for a maximal isotropic subgroup I is trivial in even image dimension".
- C03 — repaired: Definitions 1.3, 1.6–1.7, Remark 1.4, Lemma A.10, Example A.11, Remarks A.12; Definitions 1.11, 2.8, 2.17, Corollary 2.16, §A.6; Lemma 1.35, Definitions 1.36, 1.38; Datta's title. Each read in [BD] v3.
- C04 — partly repaired: [Bo10] is in the References and named in 1.1, 1.2 and 2.1 with Propositions 5.11, 8.1(a)–(b), Theorem 5.12, Corollary 5.13; the Serre-duality locator became "§A.18", which is C01 above.
- C05 — repaired: the description says the cited sections were read on main, which contains BraidedFusionAndModularData, and that only `expansion_eq` is admitted.
- N01 — repaired: the namespace is `TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets`; Scope and ownership names the four declarations; the docstring names the three theorems that cannot be stated and the missing carrier.
- N02 — repaired: "The seven sections specify native carriers …"; 0.2 names `CategoryTheory.Reflective`, which the pinned Mathlib has.
- N03 — repaired: the calibrations are `**Checks.**`, with the norm-form values on `F₉` and `F₄` added.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `comultiplication`, `comultiplication_hom` | types `e → 𝟙⊗e → e⊗e`; e = unit, arrow = identity | body elaborates; `.hom` unfolds to `(λ_ e).inv ≫ (π ⊗ₘ 𝟙 e)` by `rfl` | real body; sanity check | none |
| `expansion_eq` ([BD] Lemma 2.10) | e = 𝟙, arrow an automorphism a of 𝟙 | both sides `a ≫ (λ_ 𝟙).inv` by naturality and `λ_𝟙 = ρ_𝟙`; `simp` leaves the goal open | true there; a real target | none |
| 1.1 normalization `F′(M)=K_H⊗pr_!(E⊗pr′*M)`, source `H*`, target `H` | H = perfect `G_a^r` | BD (3.2), BD line 1531: `D(H*)→D(H)`. With `K_H=Q̄ℓ[2r](r)`: `F′=FT[r](r)` | matches | N01 |
| 1.1 rank shift against FourierDeligneTransform §3.6 | `FT(K₁*K₂)≅FT K₁⊗FT K₂[−r]`, inversion `FT FT K≅[−1]*K(−r)` | `FT(M⊗N)=(FT M*FT N)[r](r)`, so `F′(M⊗N)=(FT M*FT N)[2r](2r)=F′M*F′N` | monoidal from ⊗ to *, as BD Remark 3.9 | none |
| 1.1 image subcategory | BD Theorem 3.16(b), BD lines 1630–1632 | `F′` induces a monoidal equivalence `D(H*)→e₀D(H)⊂D(H)`; not onto `D(H)` for noncommutative H | matches | none |
| 1.2 Av by `pr₂_*`; [Bo10] steps | BD Lemmas 5.1–5.2 (BD lines 1912–1925) | cite [Bo10] Prop. 5.11, Cor. 5.13, Thm 5.12; Thm 5.12(b),(c) need `e*−≅id`, `f*−≅id` (Bo10 lines 1154–1165) | matches | none |
| 2.1 Heisenberg arrow | [Bo10] Prop. 8.1(a),(b), Bo10 lines 1947–1950 | (a) arrow becomes an isomorphism after convolving with `e′_L`; (b) geometrically minimal weak | matches | none |
| 3.1 Witt class | dim f(G) even / odd | Datta Theorem 1(b) and remark (Da lines 273–286): hyperbolic / `I^⊥/I ≅ (F_{p²}, i∘Nm)` | matches | none |
| 3.1 Check, norm form on `F₉` | `N(x)=x⁴`, `N: F₉^× → F₃^×` onto, fibres of 4 | values 0,1,2 with multiplicities 1,4,4; `1+4ζ+4ζ²=1−4=−3` | holds, `−p`, m=1 | none |
| 3.1 Check, norm form on `F₄` | `N(x)=x³=1` on `F₄^×`; `q=N/2` | values 0,1 with multiplicities 1,3; `1+3·(−1)=−2` | holds, `−p` for p=2 | none |
| 3.1 Check, `G_a` with Artin–Schreier line | FourierDeligneTransform §2.5 | `ℒ_ψ(f+g)≅ℒ_ψ(f)⊗ℒ_ψ(g)`: multiplicative rank-one; Datta Prop. 5: `εpⁿ`, ε=−1 for dim G odd | supplier states what is used | none |

The rows of the previous review for the untouched statements stand as in that review, of `31eb8d8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | EnhancedDerivedSheaves §§0.1–0.4 and E1.3–E1.4 | yes | yes | enhanced derived sheaf categories, tensor and internal Hom, coherent functors; E1.3–E1.4 the enhanced category with pullback, pushforward and coefficient change |
| 0.1 | EtaleCohomologyFoundations §§F.0.4, F.2.4, F.2.7, F.4.5, F.5–F.6 | yes | yes | étale topological invariance (perfection), lower shriek with base change, projection and Künneth, rational realization, duality, purity |
| 0.1 | EtaleDualityAndPerverseSheaves §§2.1, 2.7–2.8 | yes | yes | perverse heart; smooth pullback `f^*[d]` t-exact; external product t-exact and compatible with Verdier duality |
| 0.1 | GroupSchemesOverABase §§4.1, 4.5–4.6 | yes | yes | quotients, the reduced subgroup and smoothness, the identity component over a field |
| 0.1 | SchemeAndStackFoundations §§0.24, 1.21 | yes | yes | perfect schemes and perfection; `actionQuotient G X = [X/G]` with its atlas `π` and torsor description |
| 0.1 | SheafTheoreticSmithTheory §7.3 | yes | yes | equivariant objects with descent maps `u_γ`, unit and cocycle laws, intertwining morphisms; used as the interface for objects and intertwiners |
| 1.2 | EtaleCohomologyFoundations §§F.2.4, F.2.7, F.4.5, F.5–F.6 | yes | yes | base change, projection and Künneth for the averaging and induction functors; rational coefficients; duality |
| 1.2 | EtaleDualityAndPerverseSheaves §§2.7–2.8 | yes | yes | t-exactness of smooth pullback with shift and of external products, for the shifted perversity statement |
| 1.1 | FourierDeligneTransform §§1.1–1.2 | yes | yes, for torsion `Λ` | kernel transform, composition `c`, units; Q̄ℓ passage for E is this roadmap's (C02) |
| 1.1 | FourierDeligneTransform §2.5 | yes | yes | Artin–Schreier sheaf, additivity |
| 1.1 | FourierDeligneTransform §§3.2, 3.4, 3.6 | yes | yes | transform with shift `r`, inversion, convolution `[−r]` |
| 1.1 | FourierDeligneTransform §3.7 | yes | yes, for `FT_ψ` | `O_E`, `E`, Q̄ℓ realization of the transform |
| 1.1 | GroupSchemesOverABase §§4.1, 4.5–4.6; EtaleCohomologyFoundations §§F.0.2–F.0.4, F.4.5, F.5–F.6 | yes | yes | unchanged since the previous review |
| 2.2 | FiniteTensorAndExactModuleCategories §§0.1–0.2 | yes | yes | finite algebra models; tensor exactness from rigid adjunctions, duality |
| 2.2 | EtaleDualityAndPerverseSheaves §§2.1, 2.10; PivotalSpherical Layer 10; BraidedFusionAndModularData §§0.1, 1.2 | yes | yes | unchanged |
| 3.1 | FourierDeligneTransform §2.5 | yes | yes | the line L of the `G_a` Check |
| 3.1 | BraidedFusionAndModularData §§3.1, 3.3; ConcreteFusionCategories §§2.1–2.2; TensorGroupActionsAndEquivariantization §3.2; EtaleCohomologyFoundations §§F.2.7, F.4.5, F.5–F.6 | yes | yes | unchanged; line moved above the Checks |

Overlap check: read UnipotentCharacterSheavesOverFiniteFields (open; consumer, cites §§0.1–3.1 here, ids unchanged by this head), FourierDeligneTransform, FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization, ConcreteFusionCategories (main); the vector-group Fourier–Deligne transform and Artin–Schreier sheaf are shared, owner FourierDeligneTransform, now cited; nothing else shared.

Dependency check output: `depcheck: 96 roadmaps, 417 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s)`. The check of citation signs reports 0 problems.

- Source locators checked against the text: 24 in Boyarchenko–Drinfeld v3 (PDF), 9 in Boyarchenko v3 (PDF and HTML rendering), 3 in Datta v2, 3 in DGNO v3 (Proposition 4.56; Theorem 6.16 on p. 68; Proposition A.3 on p. 72).
- Library declarations opened: `CategoryTheory.Reflective` (Mathlib `CategoryTheory/Adjunction/Reflective.lean`); no idempotent-arrow declaration in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: the rows above, all on main; all twelve suppliers are on main.
- Elaboration: `Suggested.lean` elaborates with one warning, the `sorry` of `expansion_eq`. Elaborated types compared with 0.2: all four keep the category and monoidal instances; nothing lost.
- One-tactic probe: `expansion_eq` is not closed by `simp`; `comultiplication_hom` is `rfl` and is marked as a sanity check.
- Changes outside the folder: none (the pull request's diff against main is the three files of the folder).
- Filed text: none found.
- Headline theorems (packet theorem, exhaustion, induction equivalence, Gauss-sum theorem): none statable at the pins, and the docstring now says so and names the missing carrier.

## Filed text

Filed text: none found.

Source independence: changed passages only; 9 passages compared with 4 sources (Boyarchenko–Drinfeld, Boyarchenko, Datta, DGNO), none shared beyond formulas and standard names; largest share Boyarchenko–Drinfeld, about 48 of 70 locators; no layer added, removed or reordered, so the arrangement stands as compared in the previous review: independent.

Research link: The headline targets are Theorems 1.15, 1.24, 1.41, 1.49, 1.52 of Boyarchenko–Drinfeld (arXiv 2008, v3 2013), with the Heisenberg case from Deshpande (2009) and Datta (2008); EGNO §8.27.12 names them as a source of modular categories. Rests on the README's sources, read.

Scope: mainstream mathematics — Boyarchenko–Drinfeld, Selecta Math. 20 (2014) 125–235; Boyarchenko, Selecta Math. 16 (2010) 857–933; Deshpande, Math. Res. Lett. 17 (2010) 415–434; Datta, Transform. Groups 15 (2010) 72–91; venues verified in Crossref's records. No cited work is by the pull request's author. Suppliers are all on main.

## Not verifiable

- EGNO §8.27.12 (AMS 2015): not opened in this round; the change does not touch what it is cited for.
- The Selecta print of Boyarchenko's paper: not opened; that its appendix numbering is that of the arXiv PDF is inferred from [BD]'s citation of §A.12.

## Source issues

- none

## For the human reviewers

- The README (last line) and the module docstring of `Suggested.lean` carry an author line with a personal email address and the words "aided by Muse Spark and Codex"; whether such a line belongs in the published files is yours to decide.
