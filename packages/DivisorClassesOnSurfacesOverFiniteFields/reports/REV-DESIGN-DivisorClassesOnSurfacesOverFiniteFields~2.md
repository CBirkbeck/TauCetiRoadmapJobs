<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40568#issuecomment-7896346958 -->
Review (claude) of ae0ab2d

Verdict: needs_changes

**Source independence:** 15 passages compared with 5 sources (OAI26TCD, MOR19, MIL86, KAH23, GS20), none shared; largest share OAI26TCD, 24 of 93 locators; contents compared with OAI26TCD (Parts I–III, Sections 1–14): independent (the published consequences come first, and the planar input precedes the rank tests because §7.3 needs §6.1).

**Research link:** Layers 1–5 state Tate (1966), Milne (1975, 1986, 1988), de Jong–Morrow (2019), Ambrosi (2018), Kahn (2023), Kato–Trihan (2003) and Geisser–Suzuki (2020) on divisor classes, Brauer groups and BSD over function fields; Layers 6–9 state the reduction of the OpenAI manuscript (2026). README summary and references; sources read as listed below.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the fourth headline and Layers 6–10, carried by the unrefereed OAI26TCD and its statement files in github.com/openai/math. Field: arithmetic geometry. The other headlines are in Sém. Bourbaki 1966, Ann. of Math. 102 (1975), Amer. J. Math. 108 (1986), Invent. Math. 153 (2003), read from the texts and their Numdam records.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) §2.4 (a) asserts `H^(d+1)(Y, W_nΩ^d_(Y,log)) ≅ ℤ/pⁿ` for every smooth projective `Y` of pure dimension `d`, and this is false when `Y` is not connected.

   An implementer who states (a) as written states a false isomorphism and a pairing with the wrong target. The section's standing hypothesis (line 358) is "smooth projective over `k = 𝔽_q`, of pure dimension `d`", and the Conventions say that smooth projective does not mean connected. Take `Y = Spec k ⊔ Spec k`, `d = 0`, `n = 1`: `W_1Ω⁰_log` is the constant sheaf `ℤ/p` (CrystallineCohomology §CR.4.8, the case `q = 0`), and `H¹(Y, ℤ/p) = H¹(k, ℤ/p)² = (ℤ/p)²`, not `ℤ/p`. The source has the hypothesis: MIL86 fixes `X` as a complete smooth variety in its Notations (p. 303; MIL86 line 207) and Corollary 1.12 (p. 309) is stated for it. For a connected `Y` that is not geometrically connected the statement is still true, because the étale cohomology of `Y` does not depend on the base field.

   The smallest change: in (a), write "for `Y` connected" before the isomorphism and the pairing (or replace the isomorphism by the trace `H^(d+1)(Y, W_nΩ^d_log) → ℤ/pⁿ`, the sum over the components, and pair into it). Parts (b) and (c) need no change, and (d) already assumes `Y` geometrically connected. Tested on the instance: with "connected", `Spec k ⊔ Spec k` is excluded and `Spec k` gives `H¹(k, ℤ/pⁿ) = ℤ/pⁿ`, as stated. The uses in §§2.2 and 3.1 are made after the reduction to a geometrically connected `Y` and are unaffected.

2. **F02** (P2) The route of §3.5 (a) descends the line bundle "by Néron–Popescu approximation", which SchemeAndStackFoundations §0.15 states, and neither the `*Needs:*` line nor the Dependencies cite it.

   This is the pattern of the first round's first finding in a section its repair added: a route input named in prose with no provider on the needs line, so the section is scheduled without one of its prerequisites. The route (line 551) reads "then descended by Néron–Popescu approximation, an étale neighbourhood of `s` and an alteration of the base (SchemeAndStackFoundations §4.19)"; the needs line (line 558) has SchemeAndStackFoundations §§4.19, 5.1 and 5.7 only. SchemeAndStackFoundations §0.15 on main proves Popescu's theorem (a regular map of Noetherian rings is a filtered colimit of smooth algebras), which is the step MOR19 uses in the proof of Theorem 1.4 (MOR19 line 267).

   The smallest change: add `SchemeAndStackFoundations §0.15` after "Néron–Popescu approximation" in the route, to the `*Needs:*` line of §3.5 and to the §3.5 sentence of the Dependencies of Layer 3 (and to the plan's prerequisites of 3.5).

**Summary.** The three findings of the first round are repaired, and so are its seven small corrections and three format notes; every sampled locator, every supplier section the repairs added and every Check I recomputed holds. Two findings remain, both in the two sections the repair added: §2.4 (a) asserts `H^(d+1)(Y, W_nΩ^d_log) ≅ ℤ/pⁿ` for every smooth projective `Y` of pure dimension `d`, which fails for a disconnected `Y`; and the route of §3.5 (a) uses Néron–Popescu approximation, which SchemeAndStackFoundations §0.15 states, without citing it. There are four small corrections and two format notes, none blocking.

Source independence: 15 passages compared with 5 sources (OAI26TCD, MOR19, MIL86, KAH23, GS20), none shared; largest share OAI26TCD, 24 of 93 locators; contents compared with OAI26TCD (Parts I–III, Sections 1–14): independent (the published consequences come first, and the planar input precedes the rank tests because §7.3 needs §6.1).

Research link: Layers 1–5 state Tate (1966), Milne (1975, 1986, 1988), de Jong–Morrow (2019), Ambrosi (2018), Kahn (2023), Kato–Trihan (2003) and Geisser–Suzuki (2020) on divisor classes, Brauer groups and BSD over function fields; Layers 6–9 state the reduction of the OpenAI manuscript (2026). README summary and references; sources read as listed below.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the fourth headline and Layers 6–10, carried by the unrefereed OAI26TCD and its statement files in github.com/openai/math. Field: arithmetic geometry. The other headlines are in Sém. Bourbaki 1966, Ann. of Math. 102 (1975), Amer. J. Math. 108 (1986), Invent. Math. 153 (2003), read from the texts and their Numdam records.

## C01 — Gabber's theorem is stated "as part of" §2.2 with a second-hand locator only, and its source is in neither the references nor the manifest.

§2.2 (line 284) makes "for all but finitely many primes `ℓ ≠ p` the groups `Hⁱ(Y_k̄, ℤ_ℓ)` are torsion-free" a statement of the section, located by "cited in MIL86, proof of Proposition 6.3, p. 333". That page does cite it (MIL86 line 1111), as its reference [12], O. Gabber, *Sur la torsion dans la cohomologie l-adique d'une variété*, C. R. Acad. Sci. Paris, listed there as to appear. No roadmap on main states the theorem (searched), so owning it here is right; but a target needs its own source. Add the note to the References and to the manifest with its published locator, and say in the statement that `Y` is smooth projective over a finite field (the case used).

## C02 — §1.4 reduces `(C_ℤ)` to the geometrically connected case by §1.3 (a), (b), and §1.3 (b) is stated for `(C_ℚ)` only.

The claim is true (the module `HZ(X/k)` is induced from `HZ(X/k′)` just as `HQ` is), so nothing stated is wrong; but the route of §1.4 as written uses a statement §1.3 does not make. Either add "likewise for `(C_ℤ)`" to §1.3 (b), as (a) has it, or let §1.4 prove `(C_ℚ)` and obtain `(C_ℤ)` from §1.2 (c), which is already on its needs line.

## C03 — In §3.1 the case `d ≥ 4` takes "a smooth member `S` of a high multiple of an ample class" without the finite extension the case `d = 3` allows itself.

Over a finite field a smooth member of a given linear system need not exist over the field itself. The step is harmless, since §1.3 (c) descends `(C_ℚ)` along finite extensions and the hypothesis is over every finite extension of `k`; say "after a finite extension, as for `d = 3`".

## C04 — The route of §9.1 attributes the `q + 1` rows to J7.

"J7 with `d = t^14` gives an odd `ℓ` and data (i)–(iv), with `H_t` of order at most `1/c` and `q + 1` rows" (line 1118): J7 (§8.4) has no rows; the test with `h = q + 1` rows is J8's (§8.5). Move "and `q + 1` rows" to the sentence that applies J8.

## N01 — Three sentences describe the project's process rather than the mathematics: "in an open roadmap pull request" and "precedes this roadmap in the merge order" (Downstream consumers), and "comes later in the merge order than MotivesAndAlgebraicCycles" (Scope and ownership, twice). Say "no roadmap takes … as an input" and "needs the zeta factors of WeilConjectures, which MotivesAndAlgebraicCycles does not use".

## N02 — The manifest entry OAI26CC records the address of TateDivisorsSurface.lean only, although §§10.4 and 10.5 are cited to FunctionFieldBSD.lean. Record the second file's address in the entry (its `version_note` already says where it was read), so that the definitions §10.4 lists can be checked from the manifest.

## Questions for the author

- §3.5 (b): the route puts `Y` in a pencil of `|O(Y)|` whose blow-up along the base locus is smooth near `Y`. Over a finite `k`, is a second member meeting `Y` transversally always available over `k` itself, or is a finite extension (followed by a norm on `Pic ⊗ ℚ`) needed? MOR19 states Corollary 1.5 for a perfect field without comment; I could not settle it from the text.
- §10.5 says "every base is good" and §10.4 "a base is good iff it is a base in the sense of the Conventions". Does the file's structure of curves already carry finiteness of `k`, smoothness, projectivity and geometric connectedness, so that goodness is a consequence? I could read the headline theorem but not the definitions (see Not verifiable).

## Verified sound

**Repair of the first round, finding by finding.**

- F01 (routes with unowned inputs): repaired. §3.1 now cites "Deligne's least common multiple theorem for the pencil (LefschetzPencilsAndVanishingCycles §5.11, whose hypothesis is DeligneWeightsAndPurity §9.12)", "crystalline weak Lefschetz (CrystallineCohomology §CR.3.5)" and "Morrow's lifting criterion (§3.5 (b))"; §2.1 (b) is stated for every dimension in both directions; §2.2 rests on the new §2.4; §2.3 has a route through MIL88, Proposition 6.4; §3.2 cites SchemeAndStackFoundations §4.19, EtaleCohomologyFoundations §F.6 and DeligneWeightsAndPurity §§7.12 and 8.3; §5.3 states the Kato–Trihan theorem in (a) and the bridge to BSD(A) in (b), with its inputs on the needs line. The same pattern in the new §3.5 is R02.
- F02 (wording and reused examples): repaired. I put §§7.1, 7.2, 8.1, 8.2, 8.3, the route of §5.1 (a) and the addition to JacobianChallenge beside OAI26TCD (lines 383–425, 971–1098, 3100–3124): no run of the source's wording remains, the definitions are in the roadmap's own form ("each level has a finite stock `𝒯_t` of tuples …", "A cross on `X` is a pair of smooth connected curves …"), and the Checks use their own instances (`κ^16` with `5/32`; `n = 27`, `H_t = 9ℤ/27ℤ`; `1 + x·E₂₁ + xy·E₁₂`).
- F03 (overlap with MotivesAndAlgebraicCycles §7.2): repaired. The scope paragraph now goes arrow by arrow ("This roadmap proves three arrows of it in other forms: §2.2 … §5.1 (b) … §5.3 …"), leaves "the converse arrows … and the equivalence itself" to §7.2, and no longer says §7.2 cannot hold the Brauer statement.
- C01–C07: repaired (§1.4 Check: "closed points of degrees `2` and `3` has a divisor of degree `3 − 2 = 1`"; §6.1 names the wire `E_xy(2)` and the spectral points of SpectralPointsOfPlacedTensors; "`a` is the scale `δ(S) = H(Δ_S(2))` of `H = a·log₂ F`"; §4.5 defines `Lie 𝒜` as the dual of `e^*Ω¹_(𝒜/B)` and `χ` over `𝔽_q`, with NeronModelsAndSemistableAbelianVarieties §1.11 and SchemeAndStackFoundations §2.6; §§10.4–10.5 carry the setup conditions; §§3.2 and 3.4 pass from `K̄` to `K^s` by EtaleCohomologyFoundations §F.0.4; the sign clause stands in §10.2 (b)).
- N01–N03: repaired (the namespace is stated once under References; §10.2 has its non-example Check; the needs lines of §§5.2 and 10.2 cite §E.3 and §2.1 and name the two planned units by title).

**Sampled sources, read at their locators** (15 targets, and every locator the repairs added).

- 1.1, 1.4, 4.4: no source locator; their supplier sections were read (table below).
- 1.2: CTS09 §2 is the section on integral coefficients (line 66). 2.3: TAT66 Conjecture (C) (line 287), Theorem 5.2 (line 478); MIL75 Theorem 6.1, characteristic `≠ 2` (lines 412–413); MIL88 Proposition 6.4, p. 94, hypothesis "1 is not a multiple root … for all `ℓ`" (line 930), Remark 6.5, p. 94 (`α₁ = χ(O) − 1 + dim PicVar`), Remark 6.7 (c), p. 95; MIL86 Proposition 9.2, p. 350 (line 1595).
- 2.4: MIL86 Theorem 1.11 by induction from 1.4 (line 383), Corollary 1.12, p. 309 (line 385), the notation after it (lines 389–396), Theorem 1.14 (a), p. 310, Proposition 1.15, p. 310, for `k` algebraically closed (lines 420–421); MOR19 Proposition 4.1 (i)–(iv) for geometrically connected `X` over `𝔽_(p^m)` (line 997).
- 3.1: MOR19 Lemma 4.2 (line 1096), Theorem 4.3 (line 1115), Corollary 1.5 (line 325); KAH23 proof of Théorème 2, the step `d + 1 → d ≥ 3` (lines 313–317). 3.2: KAH23 Théorème 1 (line 225), Proposition 3 and step 3 of its proof (lines 237–272); AMB18 Corollaries 1.2.2 and 1.2.3 (lines 44, 54). 3.3: OAI26TCD Main Theorem, p. 1; GEI21 Corollary 5.4, pp. 21–22, with (1) ⇔ (2) and (1) ⇔ (3) in its proof (lines 776–790). 3.4: MIL86 Remark 8.7, p. 348 (line 1535). 3.5: MOR19 Theorem 0.2 = Theorem 1.4 for a perfect field (lines 41, 59, 253), Theorem 2.6 (line 458), Corollary 3.4 (line 795).
- 4.2: OAI26TCD Proposition 13.2 and proof, pp. 62–63 (lines 3098–3133), including "henselizations and completions give the same local conditions". 5.3: GS20 Conjectures 2.1 and 2.2, Propositions 3.2 and 4.3, Proposition 4.4, Corollary 4.5 (lines 228–241, 256, 452–505).
- 6.2: no source locator; ArithmeticTensorPrices §§8.5, 9.2 (b), 9.3 (b)–(c) read. 8.2: OAI26TCD Definitions 3.5 and 3.6, pp. 19–20. 8.3: Definitions 3.7–3.10, pp. 20–21. 8.5: Theorem 5.1, p. 25 (lines 1315–1324). Also Definitions 2.2–2.6 and Theorem 2.7 (pp. 8–9), Definition 2.18 and Theorem 2.20 (p. 15), Theorem 3.11 (p. 21), §3.5.1 (p. 22).
- 10.3, 10.5: the three headline theorems, read clause by clause in TateDivisorsSurface.lean and in the library's Comparator.lean (eleven conjuncts of the function-field headline, the clause on setup conditions included).

**Supplier citations of the changed and added sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | MotivesAndAlgebraicCycles §§2.2, 2.7 | yes | yes | Poincaré pairings and cycle classes compatible with degrees; étale realization with traces |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §§1.2, 2.12 | yes | yes | `Num` free of finite rank for proper schemes over any field; (b) numerically trivial ⇒ finite order over an algebraic extension of a finite field |
| 2.1 | WeilConjectures §§1.4, 3.2 | yes | yes | §3.2 needs no geometric connectedness |
| 2.2 | SchemeAndStackFoundations §§2.11, 2.15, 2.22 | yes | yes | fppf Kummer sequence for every `n ≥ 1`; Hochschild–Serre; Brauer group |
| 2.2 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness |
| 2.3 | MotivesAndAlgebraicCycles §0.4; SchemeAndStackFoundations §§2.11, 5.10; WeilConjectures §3.2 | yes | yes | §5.10 over an algebraically closed field, used on `Y_k̄` |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | smooth connected groups over `𝔽_q`; (b) `H¹(𝔽_q, H) = 1` |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §2.12 | yes | yes | as for 2.1 |
| 2.4 | CrystallineCohomology §§CR.4.7, CR.4.8 | yes | yes | de Rham–Witt comparison with slopes; `W_rΩ^q_log` on the small étale site, `q = 0` constant `ℤ/p^r` |
| 2.4 | SchemeAndStackFoundations §§2.10, 2.11 | yes | yes | smooth commutative groups: étale = fppf cohomology |
| 2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7 | yes | yes | `det(1 − tφ^f)` on `Hⁱ_crys` equals the `ℓ`-adic factor |
| 2.4 | MotivesAndAlgebraicCycles §2.9 | yes | yes | crystalline realization, `Tr_X(Fx) = p^d σ(Tr_X(x))` |
| 3.1 | LefschetzPencilsAndVanishingCycles §§3.4, 3.5, 5.11 | yes | yes | §5.11 gives Weil II 4.5.1 for `H^n`, `dim X = n + 1`, with nondegeneracy of the vanishing part as hypothesis |
| 3.1 | DeligneWeightsAndPurity §9.12 | yes | yes | `H^n(Y) = i^*H^n(X) ⊕ E`, orthogonal |
| 3.1 | EtaleCohomologyFoundations §F.7 | yes | yes | isomorphism below the middle degree, injection at it |
| 3.1 | CrystallineCohomology §CR.3.5 | yes | yes | `L` ample: isomorphism for `j < d − 1`, injective for `j = d − 1`, members of `L^n`, `n ≥ n₀` |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.7.7; MotivesAndAlgebraicCycles §2.9 | yes | yes | |
| 3.2 | SchemeAndStackFoundations §4.19 | yes | yes | alteration with regular projective compactification over a field |
| 3.2 | EtaleCohomologyFoundations §§F.0.4, F.6 | yes | yes | universal homeomorphisms; smooth purity and Gysin |
| 3.2 | DeligneWeightsAndPurity §§7.12, 8.3, 9.6 | yes | yes | (ii) weights `≥ n + i` for smooth `X₀`; §9.6 over an algebraically closed field, equivariant for a model |
| 3.4 | DeligneWeightsAndPurity §9.6; EtaleCohomologyFoundations §F.0.4; MotivesAndAlgebraicCycles §2.7 | yes | yes | |
| 3.5 | MotivesAndAlgebraicCycles §2.9; CrystallineCohomology §§CR.3.3, CR.3.4 | yes | yes | crystalline `c₁`; Frobenius |
| 3.5 | SchemeAndStackFoundations §§4.19, 5.1, 5.7 | yes | yes | the Chow blow-up decomposition stands inside §5.7; §0.15 is used and not cited (R02) |
| 4.5 | NeronModelsAndSemistableAbelianVarieties §§1.9, 1.11, 2.2 | yes | yes | `ω_M = e^*Ω¹`, locally free of rank `g` |
| 4.5 | SchemeAndStackFoundations §2.6 | yes | yes | |
| 5.2 | JacobianChallenge §E.3; AbelianSchemesAndArithmeticModuli §§A6.3, A6.5 | yes | yes | Layer E ends at E.7; no roadmap states the embedding (searched) |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §§1.11, 2.2, 2.3 | yes | yes | Chevalley decomposition over a perfect field |
| 5.3 | ReductiveGroupsPartII §RG2.3.7; SchemeAndStackFoundations §§2.6, 3.3 | yes | yes | Riemann–Roch for vector bundles on curves |
| 6.2 | ArithmeticTensorPrices §§8.5, 9.2, 9.3 | yes | yes | `F(E_ab(q)) = W({a, b})·log₂ q`; `F = W(S)·log₂ Φ_S` |
| 6.1 | AsymptoticSpectra §§1.2, 3.1 | yes | yes | nonnegativity follows from the four laws |
| 10.2 | EtaleCohomologyFoundations §0.9; SchemeAndStackFoundations §2.1 | yes | yes | Layer 2 has no comparison of sheaf cohomology across universes, and neither has the pinned Mathlib (its `ℓ`-adic cohomology composes with the lift and proves no comparison) |
| JacobianChallenge addition | SchemeAndStackFoundations §4.13 | yes | yes | Bertini smoothness |

The sections the repairs did not touch keep the first round's table; I reopened §§1.1–1.4, 4.1–4.4 and 5.1 (EtaleCohomologyFoundations §§0.9, 0.11, F.3, F.4.5; FunctionFieldArithmetic §0.2; PurityForFlatCohomology §7.4; HeightsRationalPointsAndObstructions §§0.10, 0.21, 1.10, 1.11; ArithmeticGaloisRepresentations §6.3, for any nonarchimedean local field of residue characteristic `≠ ℓ`; NeronModelsAndSemistableAbelianVarieties §5.6; InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3; AdicCoefficientsAndComparisonsPartII §0.11; JacobianChallenge §§D.8, E.3) and each states what is used.

**Library declarations opened at the pins.** Mathlib `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean: an infimum of kernels over a family of field extensions, same coefficient module at every `v`; its docstring notes the comparison with `J(K_v^s)` that §4.2 proves), `CategoryTheory.Sheaf.H`, `meromorphicOrderAt`, `MeasureTheory.Measure.addHaarMeasure`, `AlgebraicGeometry.Scheme.smallEtaleTopology` with the Grothendieck-abelian instance for the small étale site (AlgebraicGeometry/Sites/AffineEtale.lean); Tau Ceti `TauCeti.subsingleton_brauerGroup_of_finite` (Algebra/BrauerGroup/Trivial.lean). The other Tau Ceti names are those of the first round's list.

**Adversarial table** (values computed in this review).

| statement | instances | values | result | change |
|---|---|---|---|---|
| 2.4 (a) | `Spec k ⊔ Spec k`, `d = 0`, `n = 1`; `Spec k` | `H¹(Y, ℤ/p) = (ℤ/p)²` against the stated `ℤ/p`; connected: `ℤ/p` | false for disconnected `Y` | R01 |
| 2.4 (b), (c) | `Spec k`, `i = 1`; `ℙ¹` | `k^×/(k^×)^(pⁿ) = 1 = H⁰(W_nΩ¹_log)`; `F h = p h`, multiplicity `1 = ρ` | holds | none |
| 2.1 (b) | `ℙ²/𝔽_(q²)` over `𝔽_q`; `ℙ¹ ⊔ ℙ¹`; `Spec k`; Jordan block | `1 − q²T² = (1 − qT)(1 + qT)`: multiplicity `1 = ρ`; `(1 − qT)²`, `ρ = 2`; `P_2 = 1`, `ρ = 0`; `⟨(F − 1)u, c′⟩ = ⟨Fu, Fc′⟩ − ⟨u, c′⟩ = 0` | holds in both directions | none |
| 2.1 Check | `E × E` ordinary | eigenvalues `q, q, α², q, q, ᾱ²`; `α² ≠ q`; multiplicity `4 = 2 + 2` | holds | none |
| 2.2 | dimension 0; rank at `p` | `Br(𝔽_q) = 0`; `rank H²(Y, ℤ_p(1)) = ρ` ⇒ `T_p H²(Y, 𝔾_m) = 0` | holds | C01 |
| 2.3 | `ℙ²`; `E × E′`, `a ≠ b` | `1 = 1`; `∏(q − α_iβ_j) = q²·∏_i(α_i² − bα_i + q) = q³(a − b)²`, left side `(a − b)²/q`, `α = 0 − 1 + 2 = 1`, `#Br = (a − b)²`; `N = NS(Y_k̄)^Γ = ℤ²` also when `E`, `E′` become isogenous over `k̄` | holds; exponent in the denominator | none |
| 3.1, `d = 3` | multiplicities `r₀` on `X` over `k`, `μ` over `k″` | if every member over `𝔽_(q^k)` had multiplicity `> r₀`, `(1 − qT)^(r₀+1)` would divide `P_2(X)`; so `μ(S/k″) ≤ r₀ ≤ μ(X/k″) ≤ μ(S/k″)` | equality, as the route uses | none |
| 3.1, `d ≥ 4` | §CR.3.5 with `i_L = 0` | `j = 2 < d − 1` iff `d ≥ 4`; `d = 3`: injective only | holds | C03 |
| 3.4 | `e = 2`; `ℙ³` | identity; `η·[plane] = [line]` spans `H⁴(2)` | holds | none |
| 3.5 (b) Check | line in `ℙ²` | `H²_crys(Y) = K₀·c₁(O(1))|_Y` | three conditions hold together | none |
| 1.4 | connected, not geometrically connected curve | `HZ(X/k)` induced, fixed part diagonal `ℤ_ℓ`, `cl` onto | `(C_ℤ)` holds; route cites 1.3 (b) beyond its statement | C02 |
| 4.3 Check, 4.5, 5.3 (b) | constant `E₀` over `𝔽_q(t)` | `(1 − α/q)(1 − ᾱ/q) = N₀/q`, `L(A, 1) = q/N₀²`; `χ(ℙ¹, O) = 1`; `vol = q = 1·q¹·1`; `#Ш = 1`; with `q^(−χ)`: `q²` | holds; GS20 Proposition 4.3 has `c(A)·q^χ·∏P_v(N(v)^(−1))` | none |
| 4.4 | weights | `[κ(v) : 𝔽_q]` in the supplier, `log q_v = deg v·log q` here: factor `log q`; `Reg/(log q)^r` against `(1 − q^(1−s))^r` (GS20 Corollary 4.5) | holds | none |
| 5.2 | kernel of `i_*` | image of `(J/A)(K)`, finitely generated, and torsion | finite | none |
| 6.1, 6.2 | `#S = 2`; flattening rank on three points; unit square | `a = ‖x − y‖`; values `a, a, 0`; `V₁ = 2`, `Φ = √2` on a side, `2^(√2/2) ≈ 1.633 ≤ 2` on a diagonal | holds | none |
| 7.1 Check | `κ^32` | `rk diag(π₅ − π₈, π₆ − π₈) = 3 + 2`, `5/32` | holds | none |
| 7.2 Check | `n = 27`, `H = {0, 9, 18}` | `ξ = 9 ∈ H ∖ {0}`; `27 − 3 = 24` charged values | holds | none |
| 8.2 Check | `1 + xE₂₁ + xyE₁₂` on `Z₂` | `N² = x²y·I = 0`, invertible; `u₁₀ = E₂₁`, `u₁₁ = E₁₂`, `u₀₁ = 0` | holds | none |
| 8.5, 9.1 | `R < q·t^13`, `s < 2t²` | `qAR < q²A·t^13 ≤ t^14` for `t ≥ q²A`; `Cs/R < 2C·t^(−11) ≤ t^(−10)` for `t ≥ 2C`; `log dim W = O(log t) = o(t³)`; `D = d² = t^28` | holds; rows are J8's | C04 |
| 10.5 | clauses of the headline | 11 conjuncts, `∀ v, v.Setup` between degrees and `∀ A` | agrees | none |
| universe addition | small étale site | affine étale schemes dense and essentially small; covers refined from them | hypothesis now covers the route | none |
| Jacobian addition | `g = 1`; Koszul degrees | `Γ = A^∨`; terms `M(−jH)`, `1 ≤ j ≤ g − 1`, contribute to `Hⁱ(M|_Γ)` only from `H^(i+j)` with `i + j ≥ g`: none for `i = 0`, a cokernel only for `i = 1` | bijective on `H⁰`, injective on `H¹` | none |

Downstream use: divisor Tate in characteristic `p` (§3.3, the manuscript's Main Theorem), 5 clauses: `K` finitely generated over `𝔽_p` → Mathlib; `X` smooth projective → Mathlib; `Pic(X) ⊗ ℚ_ℓ` → Tau Ceti `LineBundleClass`, §1.1; `H²(X_(K^s), ℚ_ℓ(1))^(G_K)` → MotivesAndAlgebraicCycles §§2.7, 7.2; hypothesis SurfaceTate(p) → §1.2.

Downstream use: BSD(A) (§5.4), 9 clauses: `K`, places, `K_v` → Tau Ceti `IsFunctionField`, `Place`, `Place.Completion`; `A`, `A^∨` → Tau Ceti `AbelianVariety`, JacobianChallenge §E.3; `Ш` → §4.2, Mathlib `tateShafarevich`; `L(A, s)` and its order → §4.3, ArithmeticGaloisRepresentations §6.3, `meromorphicOrderAt`; rank and torsion → §4.4; `Reg` → §4.4, HeightsRationalPointsAndObstructions §0.21; `c_v` → NeronModelsAndSemistableAbelianVarieties §2.2; `χ(B, Lie 𝒜)` → §4.5, NeronModelsAndSemistableAbelianVarieties §1.11, SchemeAndStackFoundations §2.6; hypothesis → §1.2.

Downstream use: the divisor headline of the statement file (§10.3), 6 clauses: Picard package → §10.1; Kummer package → §10.1; existence → §10.2 (b) with the planned universe comparison; `cycleQ`, `pullQ(Frob)` → §10.1; dimension `≤ 2` → §§1.3 (a), 1.4; hypothesis → §1.2.

**Duplication and ownership.** Searched the roadmaps on main and the open roadmap pull requests by object: the Artin–Tate formula (the matches are Artin–Tate motives and a remark on local statements), Kato–Trihan (one remark in PurityForFlatCohomology), Morrow's variational theorem (none), duality for logarithmic Hodge–Witt cohomology (CrystallineCohomology §CR.4.8 defines the sheaves; nobody states the duality), Gabber's torsion theorem (none), an abelian variety inside a Jacobian (none). SelmerIwasawaCohomology §2.12a, HeightsRationalPointsAndObstructions and the open TateShafarevichFiniteness define and use `Ш` over number fields only; FunctionFieldArithmetic has no `Ш` or L-function of an abelian variety. ArithmeticTensorPricesPartII, at its open head, owns existence of geometric prices in characteristic 0 and lists positive characteristic as not claimed, so `(P′)_p` has no other owner. No id this design cites is dropped by an open pull request, none is defined only by an open revision, and no open pull request changes this roadmap.

Overlap check: read SpectralPointsOfPlacedTensors, ArithmeticTensorPrices, ArithmeticTensorPricesPartII, LefschetzPencilsAndVanishingCycles, MordellLawrenceVenkateshPartII, and TateShafarevichFiniteness beside them; shared: spectral points on a finite party set and the wire `E_ab(q)`, owner SpectralPointsOfPlacedTensors, which §6.1 now names; nothing else shared.

**Supplier order.** Output of the two checks:

    candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 55 roadmaps, 205 edges, 0 problem(s)

    sections: 0 finding(s) against ff0b6189a0e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No upward or cyclic citation. The README has no gap token and no "must provide" line. The two statements planned for suppliers are described as sections the package adds at the end of JacobianChallenge Layer E and SchemeAndStackFoundations Layer 2, both roadmaps on main; each is in its supplier's generality, is stated nowhere else, and its only source locator (OAI26TCD, Proposition 13.2, proof) is one the README gives. No notion was moved down from a later roadmap.

**Principles and completeness.** No Lean file at this stage: no sorry'd data, no `set_option`, nothing to probe for padding. No algorithm, no machine path, no pull-request number. Every statement that uses `(P′)_p`, J6, J7, J8 or SurfaceTate(p) has it as a hypothesis in its own text. Every section has a `*Needs:*` line and every layer its Dependencies; the plan has 38 targets and its prerequisites agree with the needs lines.

## Not verifiable

- KT03 (paywalled, recorded as uncertified): §5.3 (a) was checked only against what OAI26TCD (p. 2 and §13.2) and GS20 (§1, Conjecture 2.2) say of it.
- FunctionFieldBSD.lean: its text is not among the texts I had; the function-field headline was read in the library's Comparator.lean, which states it in full, but the definitions that §10.4 lists (good bases, setup conditions, volume data and the others) were not compared with the file. The library classes named in the provenance paragraph were not read either.
- MIL75 and MIL86 are OCR texts with partly illegible displays: the formulas of MIL75 Theorem 6.1 and MIL86 Theorem 1.14 (a) and Proposition 1.15 were checked by their surrounding text, not symbol by symbol.
- This lane does not elaborate, and the design has no Lean file.
- Automatic checks set aside as false positives: the three statement-file names reported as found nowhere are names of the source's files, not of the pinned libraries; the README says so under References.

## Source issues

- none

## For the human reviewers

- Licence: the statement files carry "Released under Apache 2.0" in their headers; Layer 10 defines its packages after them, so the package's Lean file is likely to adapt them (openai/math, lean/ComparatorChallenges, both files).
- Licence: MIL75 and MIL86 were read from the author's own page and are recorded in the manifest with the class of an open repository.
- MotivesAndAlgebraicCycles §7.2 on main lists "BSD for `J` over the function field" as a proof target without defining its terms; they are defined only here, later in the merge order.
- Not tested: the definitions of FunctionFieldBSD.lean against §10.4 (the manifest records the address of the other statement file only).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ae0ab2d05d14b353138f4d4e7d997fe63c338fe5", "job": "REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
