# Review of ElementarySubgroupsOfChevalleyGroups (pull request #3795 at 9601024)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the four findings of the previous review, and a fresh pass over every statement, Check and Lean signature found nothing false or unsupported. There are three small corrections (two on 2.5, one on the description) and three format notes, none blocking. Two sources of the sample, Vaserstein 1986 and Abe–Suzuki 1976, could not be read this round; the human reviewers have that, and one licence question, to look at.

## C01 — The general-Φ sentence of 2.5 speaks of a Steinberg group over a semilocal ring that no roadmap defines

In 2.5 (line 646): "For general Φ the Steinberg group over a field is ChevalleyGroups §3.6's; over semilocal R its map onto G_sc(R) = E(R) (2.1) is surjective by definition of E." A reader looking for the Steinberg group of Φ over a ring finds no owner. ChevalleyGroups §3.6 presents E(k) over a field only, AlgebraicKTheory 5.1 defines Stₙ(R) in type A only, and a search of the roadmaps on main and at the open heads finds no St(Φ, R) for general Φ over rings.

Either drop the clause after the semicolon, or say that the Steinberg group of a general root system over a ring is outside this roadmap and is defined by no roadmap.

## C02 — The one target of 2.5 follows from AlgebraicKTheory 5.1 by substituting its hypothesis

The bullet (line 652) asks: "The map Stₙ(R) → SLₙ(R) is surjective when Eₙ(R) = SLₙ(R), n ≥ 3." AlgebraicKTheory 5.1 already states that Stₙ(R) maps onto Eₙ(R), so under the hypothesis Eₙ(R) = SLₙ(R) there is nothing left to prove. If 2.5 is meant as a remark that places SLₙ(R) of a local or semilocal ring as Stₙ(R)/K₂(n, R), say that it is a remark; as a target it asks an implementer for nothing.

## C03 — The description says the roadmap "supplies results for" HomologicalStabilityOfGeneralLinearGroups, which does not cite it

The summary block of the description ends: "while local elementary generation supplies results for HomologicalStabilityOfGeneralLinearGroups". That roadmap, on main, does not cite this one, and the README's Downstream consumers says only that it "may cite 2.1 and 2.3 for local rings". Suggested text: "local elementary generation (2.1, 2.3) is available to HomologicalStabilityOfGeneralLinearGroups".

## N01 — Two phrases and three links describe the state of Mathlib rather than the mathematics

"when that proposal lands" (Convention 7, line 128, and the module docstring of `Suggested.lean`) and the three mathlib4 pull-request links in the supplier contracts (line 1332) go stale when those pull requests merge or close. Naming the declarations and saying that the roadmap builds them in that shape would not.

## N02 — The disjunct `t = .C 2` in the B₂/G₂ hypotheses never holds for a valid type

Tau Ceti's `TauCeti.DynkinType.Valid` asks 3 ≤ n for type C, so in `commutator_scElementary_self`, `scSandwich_classification` and `scNormalized_of_le_fullCongruence` the case `t = .C 2` is excluded by `ht`. It is harmless; dropping it, or a word in the docstring, would spare a reader the check.

## N03 — The jet bullet of 5.3 leaves its stability hypothesis implicit

"The same for a subgroup Γ ⊆ G(R[u]/(uᴺ)), with τ acting on the root subgroups by the same formula" (line 946) does not say what Γ is assumed stable under. The SL₂ jet form below it does ("x₀₁(f) ∈ Γ implies x₁₀(λuf) ∈ Γ"); the general bullet could state the analogue, that `x_α(f) ∈ Γ` implies `x_α(c_α u^(ht α) f) ∈ Γ` for the simple roots α.

## Questions for the author

- 6.1 and 3.3 cite Suslin 1977 by "Corollaries 1.2 and 1.4, Lemma 1.3 … Theorem 5.1 (numbering of the Russian original)". Does the English translation keep that numbering? No legal copy of either version was found, so this could not be checked.

## Verified sound

Previous findings, at this head:

- R01 (5.3 surjectivity for non-simply-connected G): repaired. Lines 948–956 now claim only that the image contains E(R[u]/(uᴺ)), ask simple connectedness for surjectivity, and give the PGL₂(𝔽₂) example.
- R02 (summary, isotropic sandwich theorem): repaired. Lines 30–33 carry isotropic rank at least two, irreducibility at every residue field and invertible structure constants, as Stavrova–Stepanov, Theorem 1.1.
- R03 (summary, generators of the Iwahori subgroup): repaired. Lines 20–22 give T(R), x_α(R⟦u⟧) for α > 0 and x_α(uR⟦u⟧) for α < 0.
- R04 (PGL₂ bullet of 5.3 at N = 1): repaired, line 967 has N ≥ 2 and treats N = 1 apart.
- C01–C06 and N01–N03 of the previous review: applied, except the wording of N01 above.

| Statement | Instances tried | Values computed (README side / check side) | Result | Change |
|---|---|---|---|---|
| 0.3 Weyl and torus elements | general unit t | w E₀₁ w⁻¹ = −t⁻²E₁₀; w E₁₀ w⁻¹ = −t²E₀₁; x₀₁(1)x₁₀(−1)x₀₁(1) = [[0,1],[−1,0]]; S² = −1 | holds | none |
| 0.5 LDU | [[2,1],[1,1]] over ℤ, ℚ; S | x₁₀(½)diag(2,½)x₀₁(½) has (1,1) entry ½+½ = 1; S has leading minor 0 | holds | none |
| 0.6 E_P, isotropic rank | GLₙ block flag; SL₁(D) | in-block xᵢⱼ(a) = [xᵢₖ(a), xₖⱼ(1)]; Stavrova–Stepanov §4 gives Levi, opposite parabolic, strictly proper, Thm 4.1 as restated | holds | none |
| 1.1 G(A, I) ⊆ U⁻TU⁺ | a = 1 over ℚ; ℤ, 5ℤ | h(1+a) word gives diag(1+a, 1/(1+a)), lower-left a − a = 0; det [[16,5],[35,11]] = 176 − 175; Stepanov Lemma 4.3 is T·U·U⁻ | holds | none |
| 1.2 lifting | ℤ → 𝔽₅; ℤ₍₅₎ → 𝔽₅ | image of {±1} misses 2; det diag(2,3) = 6 ≡ 1, lift diag(2, ½) | holds | none |
| 2.1 semilocal | ℤ/4; ℤ₍₆₎; A = 0 | 6·8 = 48; 6·24 = 144; Weibel III Lemma 1.4 proof has GLₙ = Eₙ·GLₙ₋₁; Stepanov §3 cites Abe–Suzuki Cor. 2.4 | holds | none |
| 2.3 quotients, `exists_pgl_det_mod_powers` | 𝔽₂[u]/(u²); GL₂(𝔽₂); R = 0 | units {1, 1+u}, quotient of order 2; S₃ abelianizes to ℤ/2 ≠ 𝔽₂ˣ; zero ring gives 1 = 1 | holds | none |
| 2.4 commutators | 𝔽₃, 𝔽₄, ℤ/4 | 𝔽₃: t² = 1 for both units; 𝔽₄: t² − 1 = t; ℤ/4: image in A₃ ⊊ S₃ | holds | none |
| 2.5 Steinberg generators | n ≥ 3, Eₙ = SLₙ | AlgebraicKTheory 5.1 states Stₙ(R) onto Eₙ(R); no St(Φ, R) for general Φ in any roadmap | holds, trivially | C01, C02 |
| 3.1 Euclidean domains | [[3,2],[4,3]]; [[x, x²−1],[1,x]] | x₁₀(1)x₀₁(3)S⁻¹x₀₁(1) = [[3,2],[4,3]]; x₀₁(x)S⁻¹x₀₁(x) = [[x, x²−1],[1,x]]; Cohn Thm 6.1 p. 22, d = 19 matrix p. 23 | holds | none |
| 3.3 polynomial rings (both Lean statements) | m = 0; A₁; type D₂ | Stavrova Thms 1.1–1.3 read; Abe's exclusions B, G₂, C with 2 non-unit; `Valid` asks 4 ≤ n for D, so no A₁ × A₁ | holds | none |
| 4.2 squares, `closure_toPGL_transvection_eq_top_iff` | ℂ, ℝ, 𝔽₂, 𝔽₃ | char 2: (Σaᵢuⁱ)² = Σaᵢ²u²ⁱ misses 1+u; ℝ, 𝔽₃: −1; both sides true for ℂ, false otherwise | holds | none |
| 5.1–5.2 Iwahori, w_λ | general g; R = 0 | w g w⁻¹ = [[d, c/(λu)],[λub, a]]; w² = λu; S·diag(−λu,1) = w; det σ(g) = ad − bc | holds | none |
| 5.3 generation | PGL₂ over 𝔽₂, N = 2; ℤ with λ = 2; SL₂(ℚ⟦u²⟧) | τ γ τ⁻¹ ∈ SL₂ iff u ∣ c; image misses diag(1+u,1); g₀ + 2ug₁ closed under products, misses x₀₁(u) | holds | N03 |
| 6.2 sandwich (both Lean forms) | Sp₄(𝔽₂) ⊇ A₆; e = 1; 𝔽₂[x], ℤ with e = 2 | A₆ between neither pair; z = 1·z + 0; z = sz² fails at z = x, 2 = 4r + 4s fails; Bass 4.2(d),(e) read | holds | none |
| 6.3 local rings | 𝔽ₚ[u]/(u²), I = (u) | p⁸; (p−1)p · p⁹ / p = (p−1)p⁹ | holds | none |
| 7.1 trichotomy (Lean) | dim H° = 0, 1, 2 | finite; torus gives N(T), 𝔾ₐ gives B; Borel gives B; holds in every characteristic | holds | none |
| 7.2 rigidity | N = 2, SL₂; N = 1 | (1+uX)g(1−uX) = g + u[X,g]; R_u(H) = H ∩ K₁ since H/(H ∩ K₁) ≅ G; N = 1 trivial | holds | none |
| 7.3 density (two Lean criteria) | diag(2+2u, ·); char 2, d = 1 | trace 2 + 2u + ½(1 − u) = 5/2 + (3/2)u; det(1+au) = 1, dimension 4 < 6 | holds | none |
| H: Jacobson descent, semilocal, perfectness (`sc…` statements) | A = 0; ℤ; B₂ over 𝔽₂; `.C 2` | zero ring trivial; ℤ not semilocal; `Nat.card` = 2 excluded; `.C 2` not `Valid` | holds | N02 |
| H: normality (`scElementary_normal`, `normal_elementary`) | GL₃; n = 2 | (g⁻¹)ⱼgᵢ = δᵢⱼ; n = 2 excluded by 3 ≤ card n | holds | none |

- Source locators checked against the text this round: 24, in 6 sources: Stavrova 2014 (6), Stavrova–Stepanov (5), Weibel III (5), Stepanov 2016 (4), Cohn 1966 (3), Bass 1964 (1). The Vaserstein 1986 and Abe–Suzuki 1976 locators were not re-read (see Not verifiable); their passages are unchanged since the previous review except "(and 2 for G₂)", which agrees with the list of structure constants in Stavrova–Stepanov §1.
- Library declarations: every name `Suggested.lean` uses elaborates at the pins; `TauCeti.DynkinType.Valid` and `TauCeti.DynkinType.rank` (`TauCeti/LinearAlgebra/RootSystem/DynkinType.lean`) and the elementary-subgroup lemmas of `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Elementary.lean` were opened. A search of the pinned Tau Ceti for Iwahori subgroups, full congruence subgroups, relative elementary subgroups, Cohn's matrix and local or semilocal generation of SLₙ found no declaration that states a target of this roadmap.
- Cross-roadmap citations resolved: 41, on main (ReductiveGroups, ReductiveGroupsPartII, ChevalleyGroups, AlgebraicKTheory, KTheoryLowDegrees, SchemeKTheoryOperations, ClassicalArithmeticCompletion, McKaySkewGroup, K2SymbolsBrauer, FormalConnectionsOpers, KacMoody, HomologicalStabilityOfGeneralLinearGroups) and at the open heads of JetSchemesAndArcSpaces (5.1, 5.2) and CohomologyOfGroupSchemesAndCurrentAlgebras (Layer 5).
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: 32 `sorry` warnings and nothing else. No change outside the roadmap folder.
- Signatures: the elaborated types of the 43 declarations were compared with their README statements; no binder is lost and the file's statements are unchanged since the previous review (docstrings only).
- Padding probe: `map_toGL_elementary`, `elementary_eq_top_of_isLocalRing`, `commutator_SL_two_eq_top`, `scElementary_eq_top_of_finite_maximalSpectrum`, `exists_pgl_det_mod_powers`, `isClosed_range_jetCoeff` and `normal_elementary` were each tried with one tactic (`simp` with the definitions, `rfl`, `infer_instance`) on a scratch copy; none closes.
- Downstream use, three statements:
  - Downstream use: G_sc(R) = E(R) for semilocal R, 3 clauses: semilocal → Mathlib `Finite (MaximalSpectrum A)`; G_sc(t)(A) → `scPoints` over Tau Ceti `kostantToralPointsSubgroup`; E(A) → `scElementary` (0.1).
  - Downstream use: split sandwich classification, 8 clauses: type and rank → `TauCeti.DynkinType`, `t.rank`; `hnil` → ChevalleyGroups §1.1; points → `scPoints`; E, E(A, I), C(A, I) → `scElementary`, `scRelativeElementary`, `scFullCongruence` (0.1); B₂/G₂ condition → `Nat.card (A ⧸ J)`; e(Φ) → `rootLengthRatio` (Convention 4); Vaserstein's condition → `he`; unique ideal → Mathlib `Ideal`.
  - Downstream use: Eₙ(k[u]/(uᴺ)) = SLₙ for the jet-group consumers, 3 clauses: jet ring → `AdjoinRoot (X ^ N)` (Convention 9); radical surjection → `elementary_eq_top_iff_of_ker_le_jacobson`; local case → `elementary_eq_top_of_isLocalRing`.

Overlap check: read AlgebraicKTheory, ChevalleyGroups and K2SymbolsBrauer (on main; no open roadmap is close in results or headings), with ReductiveGroups, ReductiveGroupsPartII and JetSchemesAndArcSpaces; Eₙ ⊆ GLₙ and Stₙ: AlgebraicKTheory, cited; E_G, GE_G and the local case: ReductiveGroups §9B, cited; E(k) over fields and its presentation: ChevalleyGroups, cited; finite-rank Steinberg calculus: K2SymbolsBrauer, cited; Iwahori–Bruhat over henselian fields: ReductiveGroupsPartII RG2.4, cited; jet group schemes: JetSchemesAndArcSpaces, cited. No other roadmap states the sandwich classification, Cohn's matrix, full congruence subgroups or isotropic elementary subgroups.

Source independence: 12 passages compared with 6 sources (Stavrova 2014 §1, Stavrova–Stepanov §§1 and 4, Stepanov 2016 §4, Weibel III Lemmas 1.4 and 2.4, Cohn §6, Bass 4.2), the longest shared run 5 words of a statement that can be written in few ways; largest share Vaserstein 1986, 10 of 69 locators, whose text and contents could not be read this round (the previous review read them and found only Layer 6 drawing on it); contents compared with Stavrova–Stepanov (§§1–9) and Stavrova 2014: independent.

Research link: Layers 1, 2 and 6 state the normal-subgroup theory of Chevalley groups over rings of Abe–Suzuki (1976) and Vaserstein (1986); 0.6, 3.3, 6.1 and 6.2 state its extension to isotropic reductive groups by Petrov–Stavrova (2009), Stavrova (2014) and Stavrova–Stepanov (arXiv 2018). Rests on the README's references and the sources read.

## Not verifiable

- Vaserstein 1986 (2.4, 6.1, 6.2) and Abe–Suzuki 1976 (1.1, 2.1, 6.2, 6.3): Project Euclid's pages gave no PDF to the sources service and returned an empty page when fetched directly. The previous review read both at these locators.
- Taddei 1986, Suslin 1977, Vaserstein 1981, Wilson 1972, Klingenberg 1961, Mostow 1956: paywalled or landing pages only, as in the previous review.
- SGA 3 Exp. XXVI, Petrov–Stavrova, Kulikova–Stavrova, Luzgarev–Stavrova, Abe 1983, Gille 2007, Soulé 1979, Margaux 2009: read only as restated in Stavrova–Stepanov §4 and Stavrova 2014 §1, where the restatements match the README.

Automatic checks set aside as false positives: the two "dropped binder" leads of the signature listing. `scPoints` keeps the nilpotency hypothesis as an unnamed argument, and `exists_pgl_det_mod_powers` binds its own natural number n, so it needs none of the section's index-type binders.

## Source issues

- none

## For the human reviewers

- Licence: `elementary` and `elementary_eq_top_of_isLocalRing` in `TauCetiRoadmap/ElementarySubgroupsOfChevalleyGroups/Suggested.lean` carry the names of declarations in the open pull request 44314 of leanprover-community/mathlib4, which README Convention 7 says it follows. The pull request's files were not compared.
- Not tested: Vaserstein 1986 has the largest share of the README's locators (10 of 69). Its text could not be read this round, so wording and arrangement were not compared with it again; the previous review did compare them.
