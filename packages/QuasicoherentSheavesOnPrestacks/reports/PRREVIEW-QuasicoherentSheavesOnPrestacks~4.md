# Review of QuasicoherentSheavesOnPrestacks (pull request #2450 at 6487559)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: Layer 3, which proves flat hyperdescent, cites five sections of HypercompletenessAndCoherence by numbers that, at that roadmap's head, either do not exist or carry another statement. The mathematics of the roadmap, the new overview and the new citations of SchemeAndStackFoundations §§1.26–1.27 and ReductiveGroups §3A.8 hold up. There are three small corrections (the description, the module docstring and the library locators all describe an earlier state) and no format note; one licence observation is left for the human reviewers.

## R01 (P2) — Sections 3.1–3.4 cite HypercompletenessAndCoherence §§11.5.1–11.5.3, §1.2.1 and §2.4.1 for statements that roadmap has at §§11.4.1–11.4.3, §1.2.5 and §2.4.4

Flat hyperdescent (3.2) takes the hypercomplete sheaf criterion and the hypersheafification from this supplier, so an implementer who follows the `*Needs:*` lines of 3.1–3.4 must find them. At the head of HypercompletenessAndCoherence, Layer 11 ends at §11.4: the hypercoverings by a class of morphisms (SAG Definition A.5.7.1) are §11.4.1, hypercomplete valued sheaves §11.4.2 and the hypercomplete sheaf criterion (SAG Proposition A.5.7.2) §11.4.3; there is no §11.5. Its §1.2.1 is a lemma on reflective subcategories along a Cartesian fibration (HTT Lemmas 6.5.2.3–6.5.2.4); HTT Proposition 6.5.2.8, with the construction of the hypercompletion as a left exact localization that this README describes ("the hypercomplete objects of an ∞-topos form a left exact localization of it"), is §1.2.5. Its §2.4.1 characterizes coskeletal simplicial objects; "the realization of a hypercovering is ∞-connective (HTT Lemma 6.5.3.11)" is §2.4.4. The other 36 section numbers cited from the Parts of InfinityCategoryTheory carry the statements this README gives for them.

The smallest change is the renumbering, 11.5.x → 11.4.x, 1.2.1 → 1.2.5 and 2.4.1 → 2.4.4, wherever HypercompletenessAndCoherence is cited: in 3.1 (lines 306–318 and its `*Needs:*` line 330), in the route and `*Needs:*` line of 3.2 (lines 336 and 355), in the `*Needs:*` lines of 3.3 and 3.4 (lines 369 and 384), in the Dependencies of Layer 3 (line 393), in Scope and ownership (line 846) and in the supplier contract (lines 941–942).

## C01 — The description presents the pull request as one roadmap folder, but it now also adds sections to two roadmaps on main

The description says "Roadmap folder `TauCetiRoadmap/QuasicoherentSheavesOnPrestacks` (README, `Suggested.lean`, `metadata.toml`)" and, in its validation line, that the diff touches no path outside that folder. The head also changes `TauCetiRoadmap/SchemeAndStackFoundations/README.md` (117 lines added: §1.26, effective descent of schemes with a relatively ample invertible module, §1.27, twists of quasi-projective schemes by torsors, and the SGA 1 reference) and `TauCetiRoadmap/ReductiveGroups/README.md` (84 lines added: §3A.8, homogeneous spaces of smooth affine groups as orbits in projective space). A reader of the description alone does not learn that two roadmaps on main are revised, nor that 8.4 depends on these sections.

A sentence that would be right: "The pull request also adds §1.26 and §1.27 to SchemeAndStackFoundations and §3A.8 to ReductiveGroups, at the ends of their Layers 1 and 3A, with no existing section changed; §8.4 cites them for the twist `P ×^G X` and for `GL_n/G`." The validation line then reads "outside these three folders the diff has 0 paths".

## C02 — The module docstring of `Suggested.lean` says the pins lack carriers that the pinned Tau Ceti now has

The docstring says that neither library "has limits or colimits of ∞-categories, stable, presentable or symmetric monoidal ∞-categories", and that `DQCoh` "is not at the pins either". At the Tau Ceti pin of this head, `TauCeti/AlgebraicTopology/Quasicategory/` has limits and colimits in a quasicategory (`SSet.HasLimitsOfSize`), `SSet.catInfty`, `SSet.spaces`, stable quasicategories (`SSet.IsStable`) and symmetric monoidal quasicategories (`SSet.SymmetricMonoidal`), and `TauCeti/AlgebraicGeometry/Modules/Derived/DQCoh/` has `TauCeti.AlgebraicGeometry.Coherent.DQCoh` with `DQCoh.affineEquiv`.

The conclusion of the docstring stands: the pins have no presentable ∞-categories, no algebra or module objects, no derived ∞-category `D∞(R)` or `Mod_A`, no animated rings and no sheaves of spaces, so `QCoh` and every headline about it remain not statable, and the homotopy-category statements on `DQCoh` belong to SchemeAndStackFoundations §2.18. Only the list of what is missing needs to be brought up to the pins.

## C03 — The contracts "From Mathlib" and "From Tau Ceti" locate declarations as they were at earlier pins

A reader who opens the cited places does not find the declarations there. `TauCeti.flatModuleFilteredFree` (the Lazard bullet of 1.3, line 128, and the contract at line 874) is not in the pinned Tau Ceti: `TauCeti/Algebra/Category/ModuleCat/Flat/FilteredFree.lean` now defines only the category `TauCeti.FiniteFreeOver`, and Lazard's theorem is `TauCeti.Module.balancedFlat_lazard_tfae` in `TauCeti/RingTheory/Flat/Balanced/Lazard.lean`. `TauCeti.AlgebraicGeometry.Descent.qcohPseudofunctor` is in `TauCeti/AlgebraicGeometry/Descent/QuasicoherentSheaf/Basic.lean`, not in `…/Descent/QuasicoherentSheaf.lean`. The line numbers after seven further names no longer hold (`CategoryTheory.preadditiveCoyoneda`, `Rep.coind`, `groupCohomologyIsoExt`, `SSet.fullEnhancedSubcategory`, `TauCeti.CommAlgCat.fppfTopology`, `TauCeti.HopfIdeal.exists_fppfHomogeneousQuotient_iso_projectiveOrbitPoints`, `TauCeti.Subcomodule.iUnion_finiteSubcomodules_eq_univ`); the declarations are in the files named. And the sentence "Mathlib has no Kan-complex instance for the nerve of a groupoid; 2.5 states it" (line 857) is out of date on the Tau Ceti side: the pinned Tau Ceti has the instance `CategoryTheory.nerve.kanComplex` in `TauCeti/AlgebraicTopology/SimplicialSet/Nerve/Groupoid.lean`, which 2.5 can cite.

The repair is the two names and files above, the Tau Ceti instance in the contract, and the declaration's name and file without a line number throughout, since line numbers move with every change of pin.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 2.3 formal properties | `∅`; `Spec ℤ ⊔ Spec ℤ` | limit over ∅ = zero category; `D(ℤ)²`, `π₀End(O) = ℤ²` = `D(ℤ × ℤ)` side | holds; SAG lines 17758, 17905 (pp. 488, 492) | none |
| 3.1 fpqc topology, hypercovers | empty family; `ℤ → ℤ[1/2] × ℤ[1/3]`; `ℤ → ℚ` | covers only 0; `(2,3) = 1` so Spec surjective; `ℚ ⊗ ℤ/p = 0` | holds; SAG lines 79377, 64259, 64326, 65851 | R01 (citations) |
| 3.2 flat hyperdescent | `B = ℤ[1/2] × ℤ[1/3]`; `ℤ → 𝔽_p` | equalizer in `B ⊗ B`: `ℤ[1/2] ∩ ℤ[1/3] = ℤ`; cobar totalization gives `ℤ_p ≠ ℤ` | holds, flatness needed; SAG line 79502 (p. 2177), 79518 | R01 (citations) |
| 4.1 affine morphisms | `∅ → Spec A`; `Spec 0` | `∅(0) = ∅`, `Spec 0 (0)` = 1 point: ∅ not affine | holds; tag 0245 = Descent Lemma 35.37.1 (website) | none |
| 4.2 affine pushforward | `R → R[t]`; classical `ℤ → 𝔽_p` twice | `R′ ⊗_R R[t] = R′[t]`; `π₁(𝔽_p ⊗ᴸ 𝔽_p) = 𝔽_p` vs 0 | holds; SAG lines 18368, 18458; GR-I line 7740 (p. 153) | none |
| 5.1 affine comparison | `ℤ → 𝔽_p` on `ℤ/p` | `Tor₀ = Tor₁ = 𝔽_p`: degrees 0 and −1 | holds; SAG lines 7269, 17859; tag 06Z0 = 36.3.5 | none |
| 5.3 `QCoh(h_X) ≃ Dqc(X)` | `ℙ¹_k`, `O(−2)`; `⨿_ℕ Spec ℤ` | `H⁰ = 0`, `H¹ = k·t⁻¹`; `∏_ℕ D(ℤ)` both sides | holds; SAG lines 17929, 6951, 7461; GR-I line 7572 (p. 149) | none |
| 5.4 schematic pushforward | `ℙ¹_k → Spec k` | `O(−2) ↦ k[−1]`; `O(n) ↦ k^{n+1}`, `n ≥ 0` | holds; SAG lines 18368, 18458 | none |
| 6.2 t-structure | `𝔽_p` on `Spec ℤ`; `BG_m` | pullback to `𝔽_p` has `π₁ = 𝔽_p`: truncation not pointwise; heart ℤ-graded | holds; SAG lines 18017, 18025, 26667, 26690; HA line 6013; tags 023Q, 02JR | none |
| 6.3 perfect = dualizable | `ℤ/p`; ℚ over ℤ | dual `ℤ/p[−1]`; ℚ not compact, `Ext¹(ℚ, ℤ) ≠ 0` and no coevaluation | holds; SAG lines 18072, 18088, 10219; HA line 23655; GR-I lines 8201, 8209 | none |
| 7.1 group prestacks | constant `ℤ/2` at `ℤ × ℤ` | 2 points vs 4 idempotent pairs for `Spec(ℤ × ℤ)` | holds; HTT lines 25224, 24717, 25589, 25890 (PDF pp. 559, 547, 566, 573) | none |
| 7.3 discrete quotients | `ℤ/2` on `Spec 𝔽₂`; ℤ on `Spec C` | `H¹(ℤ/2; 𝔽₂) = 𝔽₂` vs 0 on the coarse quotient; `H¹(ℤ; C) = C` | holds; GR-I line 7463 (p. 147); SAG line 17758 | none |
| 8.1 qcqs schemes | `⨿_ℕ Spec ℤ` | `⊕ O_i = O`, `Hom(O, O) = ∏ ℤ` vs `⊕ Hom(O, O_i) = ⊕ ℤ` | holds; SAG line 29408 (p. 807) | none |
| 8.2 perfect stacks | `BG_m`; `Spec 𝔽₂` | weight-n part exact and cocontinuous; `Map(O, 0 ⊕ 0)` 1 point vs 2 | holds; BZFN lines 834, 970 (pp. 17, 20) | none |
| 8.4 `[X/G]` in characteristic 0 | `B(ℤ/p)` over ℚ; `ℙ¹` twisted by `ℚ(i)`; `GL₂/B`; trivial torsor | `Hⁱ = 0`, `i > 0`; invariants `ℚe₁ ⊕ ℚ·ie₂`, dimension 2; `g·e₁ ∈ A e₁ ⇔ g₂₁ = 0`, orbit `ℙ¹`; `Y = X_R` | holds; BZFN line 1200 (p. 24); SGA1 line 6972 (printed p. 174); §3A.8 and §1.27 resolve | none |
| 8.5, overview example | `ℤ/2` over `𝔽₂`; `S₃` over `𝔽₃`; `ℤ/p` over ℚ | `⊕ 𝔽₂[i] = ∏ 𝔽₂[i]`, `Hom = ∏ Hⁱ = ∏ 𝔽₂ ≠ ⊕`; `H¹ = H² = 0` but `Hⁱ(Coind) = 𝔽₃` all i; `Hⁱ = 0` | holds; HR-perf, HNR as cited | none |
| 8.6 `not_preservesCoproducts_trivial` | `p = 0`; `Γ = 1`; `J = ULift ℕ` | `0 ∤ card ≥ 1`; `p ∤ 1`; body equals `IsCompactForCoproducts` of StableHomotopyKTheory | holds; elaborates; five one-tactic probes fail | none |
| 1.3 Lazard (C03) | discrete A, M | pinned statement is `balancedFlat_lazard_tfae`, filtered colimit of finite free modules | claim true, name stale | C03 |

- Previous review: it listed no finding, so none was to be re-checked. Since the head it read, the body of the README is unchanged apart from the opening overview, the order of the sections (a pure move, confirmed by comparing the sets of lines) and the 8.4 citations; all three were read in full.
- Source locators checked against the texts for the sampled sections: SAG 27, HA 4, HTT 7, GR-I 8, BZFN 7, SGA1 1, Stacks 7 (6 in cached chapters, tag 0245 on the Stacks website); number and printed page agree in every case. No locator is flagged as unverified in the README.
- Library declarations opened at the pins: the 41 `file:line` locators of the README (9 stale, C03), the 11 `TauCeti.*` names, and the quasicategory and `DQCoh` files named in C02.
- Cross-roadmap citations resolved: 41 section labels of the nine Parts of InfinityCategoryTheory, each read against its statement (5 wrong, R01); SchemeAndStackFoundations §§1.1, 1.13, 1.15, 1.16, 1.18, 1.21, 1.22, 1.26, 1.27, 2.18 and ReductiveGroups Layer 1, §3A.8 at this head; HabiroCohomologyFoundations §§1.27–1.28, LanglandsParameterStacks §§1.7–1.8, PrismaticCohomologyPartII §4.0, StableHomotopyKTheory §5.17, EnhancedDerivedSheaves E1.8.DMA.1, E5:abstract.4, E5:presentability.1 on main. No other open pull request defines a §1.26, §1.27 or §3A.8 of those two roadmaps.
- The two supplier gaps of the design are now sections of the suppliers in this pull request (§1.27 with §1.26, and §3A.8); the README states no gap, and 8.4's hypotheses (G affine of finite type, X quasi-projective with a G-linearized ample module, `GL_n` smooth, H any closed subgroup) match those sections.
- Automatic checks: all passed. Dependency check: `depcheck: 32 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line. Outside the three folders of the pull request the diff is empty.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuasicoherentSheavesOnPrestacks/Suggested.lean` gives `sorry` at line 79 as the only warning; `#check @not_preservesCoproducts_trivial` shows every binder of README 8.6 (`Field k`, `Group Γ`, `Finite Γ`, `CharP k p`, `p ∣ Nat.card Γ`, `HasDerivedCategory`); `simp`, `rfl`, `infer_instance`, `aesop` and an `absurd`/`simp` attempt do not close it. Headlines: 8.6 is stated; 3.2, 2.4, 3.3, 4.2, 5.3, 6.2, 6.3, 7.2–7.4, 8.1–8.5 are named in the docstring as not statable, which remains right at the pins (C02).
- Downstream use: `QCoh(X)` for a prestack, 5 clauses: test rings → 1.1; `A ↦ Mod_A` → 1.2; points of X → 2.1; limit in `Ĉat∞` → EnhancedDerivedSheaves E0.5, E3; symmetric monoidal structure → 1.2, E5:abstract.
- Downstream use: flat hyperdescent (3.2), 5 clauses: `A ∈ CAlg^cn` → 1.1; flat hypercover → 3.1 with HypercompletenessAndCoherence §11.4.1 (cited as §11.5.1, R01); `Mod_A^cn`, `Mod_A` → 1.2, 1.3; limit over `Δ_s` → EnhancedDerivedSheaves E3; symmetric monoidal equivalence → 1.2.
- Downstream use: non-compactness of the trivial representation (8.6), 4 clauses: `Rep k Γ` and `Rep.trivial` → Mathlib; `DerivedCategory.singleFunctor` → Mathlib; `preadditiveCoyoneda` and `PreservesColimitsOfShape (Discrete J)` → Mathlib; `CharP k p`, `p ∣ Nat.card Γ` → Mathlib. Written in `Suggested.lean` and elaborated.

Overlap check: read EnhancedDerivedSheaves, AnalyticStacks and FunctorOfPoints (main); nothing shared — FunctorOfPoints Layer 2 owns the ordinary module families on set-valued functors and names this roadmap for the derived complexes on space-valued and animated prestacks, AnalyticStacks consumes the animated `QCoh`, and `D∞`, `QuasicoherentDerived` and descendable descent stay with EnhancedDerivedSheaves, cited.

Source independence: 11 passages compared with 6 sources (SAG, HA, GR-I, BZFN, SGA1, Stacks), none shared beyond statements the mathematics forces (longest common run 10 words, BZFN line 972); largest share SAG, 68 of about 213 locators; contents compared with SAG (§§6.2.1–6.2.6, 6.3, 9.1, 9.6, D.6): independent — Layer 3 takes D.6 before 6.2.4, Layer 6 merges 6.2.5, 6.2.6 and 9.1, and Layers 1, 7 and 8 have no run of SAG sections.

Research link: Layers 2–6 are the quasi-coherent sheaf theory of Lurie (SAG, 2018) and Gaitsgory–Rozenblyum (2017); Layer 8 states the perfect stacks of Ben-Zvi–Francis–Nadler (2010) and the non-compactness phenomena of Hall–Rydh and Hall–Neeman–Rydh; AnalyticStacks consumes the animated theory. It rests on the README's sources, which were read.

## Not verifiable

- None.

## Source issues

- **Gap** in BZFN at Corollary 3.22, p. 24: the source says, without argument, that the map from the quotient to the classifying stack is quasi-projective; it should cite effective descent of schemes with a relatively ample linearized module, torsors not being Zariski-locally trivial; affects the proof.

## For the human reviewers

- Licence: SAG (68 of about 213 locators) and HA (37) are author-posted PDFs of unpublished books; the title page of SAG (SAG line 5) reads "Under Construction". GR-I, BZFN, HR-perf and HTT are published.
