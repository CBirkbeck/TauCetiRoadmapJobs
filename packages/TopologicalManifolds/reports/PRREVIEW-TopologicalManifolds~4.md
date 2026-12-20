# Review of TopologicalManifolds (pull request #7231 at 4c91697)
**Verdict:** needs changes

**Summary.** Changes are needed for two findings. Kirby's lemma in §3.2 is stated for every homeomorphism of the torus and is false for orientation-reversing ones, and the routes to `Θ₅ = 0` and `Θ₆ = 0` take the stems `π₅ˢ = 0` and `π₆ˢ = ℤ/2` from a Check of StringOrientation §2.3, which proves neither. The four findings of the previous review are repaired. There is one small correction and no format note. Three questions are left for the humans: the groups of homotopy spheres now stated both here and in HomotopySpheres, the inputs of FourManifolds §§3.4 and 3.6 that this later roadmap owns, and the unread Kirby–Siebenmann book.

## R01 (P2) — Kirby's lemma in §3.2 is false as stated: an orientation-reversing homeomorphism of `Tⁿ` is not stable

§3.2 asks for a proof of "every homeomorphism `h` of `Tⁿ`, with the stable structure given by the covering `e : ℝⁿ → Tⁿ`, is stable" (lines 349–351), so an implementer is asked to prove a false statement. Take `r(x₁, …, x_n) = (−x₁, x₂, …, x_n)` on `Tⁿ`. In the charts given by `e` it is the restriction of a linear reflection of `ℝⁿ`, which has local degree `−1` at every point. By the definition of the same section, `r` would have to agree near each point with a stable homeomorphism of `ℝⁿ`, and those have local degree `+1` everywhere: each factor is the identity on an open set. The Check of §4.1 (line 666) says the same of a reflection of `ℝⁿ`. The route shows the gap: it normalises the action on `π₁` by Proposition 4, which gives only matrices in `SL_n(ℤ)`, so it does not reach an `h` whose action has determinant `−1`.

The same paragraph says that "smooth and PL manifolds are stable manifolds" (lines 342–343). The transition maps of a stable atlas preserve orientation, so this holds for oriented manifolds only; the Möbius band has no stable atlas.

The smallest repair is to state the lemma for orientation-preserving homeomorphisms of `Tⁿ` and to write "oriented smooth and PL manifolds". Two uses then need one clause each. In §4.1 (lines 631–633) choose the PL homeomorphism `k : Tⁿ → τ̃` so that `k⁻¹ ∘ f̃` preserves orientation, composing `k` with a coordinate reflection of `Tⁿ` if necessary. In §4.3 (lines 728–730) say how hypothesis (H) is met when `M` is not orientable, or which notion of stable atlas KS use there.

## R02 (P2) — The stems `π₅ˢ = 0` and `π₆ˢ = ℤ/2` are taken from a Check of StringOrientation §2.3, which does not prove them

§3.4 step (2) needs `π₅ˢ = 0` to make a homotopy 5-sphere a framed boundary, and §6.2 needs `π₆ˢ = ℤ/2` to make the Kervaire–Arf invariant a bijection on `Ω₆^fr`. Both cite "StringOrientation §2.3, the value … in its Checks" (lines 414–415 and 979–980). StringOrientation §2.3 on main proves `Ω_n^fr ≅ π_nS` and takes `π₃S ≅ ℤ/24` from EllipticCohomology; its only mention of the other stems is the Check line "`π₄=π₅=0` and `π₆=ℤ/2` on both sides of the unit", a sanity value with no route and no target. So `Θ₅ = 0`, `Θ₆ = 0`, `Γ₅ = Γ₆ = 0`, the five-dimensional case of §4.1 and the smoothing theorem of §6.2 rest on two values that no cited section proves.

A section that proves exactly these values exists: the pull request that adds SurgeryTheory, on which this one already depends, adds StableHomotopyKTheory §7.36, "The stable stems in degrees four to six", and SurgeryTheory §3.4 cites it. The smallest repair is to cite StableHomotopyKTheory §7.36 for the two stems in §§3.4 and 6.2, in their `*Needs:*` lines, in the Dependencies of Layers 3 and 6 and under StableHomotopyKTheory in the supplier contracts, keeping StringOrientation §2.3 for `Ω_n^fr ≅ π_nˢ` alone. The description's phrase "StringOrientation (framed Pontryagin–Thom and the low stems)" changes with it. The alternative is to prove the two stems in this roadmap.

## C01 — `metadata.toml` lacks the line `core = true`

The file holds only `topic = "math.GT"`. The roadmap is topology, and FourManifolds and GeometricTopology on main carry `core = true` after the same topic. Without the key, workers that pick core roadmaps pass this one over. Add the line.

## Questions for the author

- In §4.3 (lines 726–727) the conclusion has `σ` "extending `ρ` near any closed subset of `U`" and a concordance "rel `U × ℝˢ`". The second clause already forces `σ = ρ` on all of `U`, which is the form of FNOP Theorem 4.16; the first clause then adds nothing. Which form does KS Essay I Theorem 5.1 state? I could not read the book. The question stands from the previous review.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.2 embeddings, normal microbundles | `Sⁿ ⊆ ℝⁿ⁺¹`; horned sphere; FNOP Definition 6.19 | normal line bundle trivial; no microbundle without local flatness; FNOP line 2780 matches | holds | none |
| 3.2 stable homeomorphisms, Kirby's lemma | translation; `x ↦ 2x`; reflection of `Tⁿ` | `x + tv → x`; `t·2(x/t) = 2x`, still isotopic to id; reflection has local degree −1, stable maps +1 | lemma false for det −1 | R01 |
| 3.3 local contractibility | `[0,∞)`, `h_ε = x + ε`; `S¹` rotation by π | `h_ε⁻¹(∂M) = ∅ ≠ {0}`; homeomorphisms preserve `∂M`; FourManifolds §3.4 keeps boundary collars and parameter forms | holds | none |
| 3.4 `Θ₅ = 0` | `Σ = S⁵`; dimensions; stems | `π₅(BO) = π₄(O) = 0`; `L₆(ℤ) = ℤ/2`; invariant 1 + 1 = 0 after `S³ × S³`; h-cobordism of dimension 6; `π₅ˢ = 0` not proved where cited | route holds; one input unowned | R02 |
| 3.5 engulfing and end inputs | `w = 4`; Whitehead manifold; `S² × S²` | singular set `2(p+1) − w ≤ p − 1` iff `p ≤ w − 3`; `w = 4` gives `p ≤ 1`; isotropic `K₁ ⊕ K₂` gives even form, signature 0 | holds | none |
| 4.1 stable homeomorphism, `π₀ TOP(n)` | reflection; `n = 1`; isotopy into `TOP(n)` | reflection not stable; increasing map of ℝ = two half-line-fixing maps; `h_t − h_t(0)` fixes 0 | holds; uses the lemma of 3.2 | R01 (one clause) |
| 4.3 product structure theorem | `m = 5`, `∂M ⊄ U`; FNOP Theorem 4.16 | FNOP: `n ≥ 5`, `∂M ⊆ U` when `n = 5`; README the same; "rel `U × ℝˢ`" forces `σ = ρ` on `U` | holds; one clause redundant | question |
| 5.1 Checks on `π_i(BPL) → π_i(BTOP)` | exact sequence of `TOP/PL → BPL → BTOP` | `π₃(TOP/PL) = ℤ/2 → π₃(BPL) = 0`; iso for `i ≠ 4`, cokernel ℤ/2 at 4 | holds | none |
| 5.2 Check on `H⁴` | `S⁴ ⊔ D⁴` | `H⁴ = ℤ/2` when disconnected; 0 for connected with boundary | holds (repaired) | none |
| 5.4 fake tori | `n = 5`; odd and even `k` | `2^C(5,3) = 2^10`; `p_k* = k³ ≡ 1` for odd `k`; lift within `C/k` of id | holds | none |
| 6.1 twisted spheres, `Θ_n` | `Σ = Sⁿ`; `n = 5`; `Σ × [0,1]` | `(Sⁿ − Dⁿ) × I = D^(n+1)`; h-cobordism of dimension `n + 1 ≥ 6`; `∂(Σ × I)` has two components | holds | none |
| 6.2 `Θ₆ = 0`, smoothing to dimension 7 | two framed classes; `L₇`; `Γ_i`, `i ≤ 7` | invariant 1 on `S³ × S³`, 0 on `S⁶`, so bijective on `ℤ/2`; `L₇(ℤ) = 0`; first group left `H⁸(M; Γ₇)`; `π₆ˢ = ℤ/2` not proved where cited | route holds; one input unowned | R02 |
| 6.3 `TOP/O`, Novikov | exact sequence at `i = 2, 3, 4`; degree `4j` | `π₃(TOP/O) = ℤ/2`; `π_i ≅ Γ_i` for `i ≠ 3`; `π_4j(G/O) ⊗ ℚ = ℚ = π_4j(G/PL) ⊗ ℚ` | holds | none |
| 6.4 PL surfaces | `r = 0`; cone on a trefoil | identity isotopy; a smooth disc would make the trefoil slice | holds | none |
| 6.5 non-smoothable PL manifolds | `k = 2`; general `k` | `s₂ = 7/45`, `â₂ = −1/1440`, `p₂ = −360/7`, `Â = 1/28`; `Â = 1/(2^(2k−2)(2^(2k−1) − 1))` | holds | none |
| 7.4 Poincaré, `n ≥ 5` (Lean too) | `n = 5`; `ℝⁿ`; relative form | `ks ∈ H⁴(S⁵) = 0`; `ℝⁿ` not homotopy equivalent to `Sⁿ`; `W ∪ Dⁿ` a homotopy sphere | holds | none |
| 7.5 lens spaces (Lean too) | `L(11;1,1,1)`, `L(11;1,1,2)`; `m = 1, 2` | `7³ = 343 ≡ 2 (mod 11)`; `{1,1,2} ≠ a·{±1,±1,±1}`; trivial units make both sides true | holds | none |
| 8.3 bordism, Pontryagin–Thom | `n = 3`, `n = 4`; degree 0 | preimage of dimension `n`, bordism of dimension `n + 1`: onto fails only at 4, injective only at 3; `Ω₀ = ℤ` | holds | none |
| 9.1 normal invariants | exact sequence at `π₄`; `n ∉ {3, 4}` | `π₄(G/PL) → π₄(G/TOP) → ℤ/2 → π₃(G/PL) = 0`: injective, cokernel ℤ/2 | holds | none |
| 9.3 closed non-PL manifolds (Lean too) | `n = 6`; `n = 5` | `L₆ = ℤ/2` hit by `π₆(G/TOP)`; `ks(y) ∈ H⁴(Sⁿ) = 0`; for `n = 5`, `θ(ξ)` odd in `L₄(ℤ) ⊆ L₅(ℤ[ℤ])`, `π₅(G/TOP) = 0` | holds | none |
| 9.2 Check on `Sⁿ` | structure set a point | `π_n(G/TOP) → L_n` injective, `π_(n+1)(G/TOP) → L_(n+1)` onto | holds | none |
| Lean `card_zerothHomotopy_top_eq_two` | `n = 1`; `n ≥ 5` | `TOP(1)` has 2 components; orientation character onto ℤ/2, kernel connected by 4.1 | holds | none |
| Lean `isStableHomeomorph_or_trans_reflection` | `v = 0`; `h` a reflection | `v = 0` gives the identity, so `hv` is needed; `h.trans r = id` | holds | none |
| Lean `exists_closed_simplyConnected_not_pl` | `n = 5` | simply connected closed 5-manifold has `H⁴ ≅ H₁ = 0`, so `6 ≤ n` is sharp | holds | none |

- Source locators checked against FNOP (arXiv v3): Definitions 2.19 (2), 4.2, 6.3, 6.19, 6.22; Theorems 2.20, 3.5 (2), 3.6, 4.1, 4.3, 4.16, 4.18, 6.20; Remark 4.17. All match the README, including the repaired Hirsch–Mazur locator.
- Library declarations opened at the pins: Mathlib `Mathlib/Geometry/Manifold/PoincareConjecture.lean` (`NonemptyDiffeomorphSphere`), `Wanted/Geometry/Manifold/PoincareConjecture.lean` (the `proof_wanted`); Tau Ceti `Topology/Homeomorph/CompactOpen.lean`, `Topology/CWComplex/Classical/CWType.lean`, `…/FiniteCWType.lean`, `Geometry/Manifold/LocallyFlat/Annulus/Basic.lean`, `…/Annulus/LowDimension.lean`, `…/LocallyFlat/Brown.lean`, `…/LocallyFlat/Basic.lean`, `Geometry/Manifold/PLGroupoid/Basic.lean`, `…/PLGroupoid/Map.lean`, `Geometry/Manifold/Morse/CWModel.lean`, `Geometry/Manifold/PoincareConjecture.lean`, `AlgebraicTopology/UniversalCover/LensSpace/Basic.lean`, `Topology/Homotopy/Isotopy/Basic.lean`. No Whitehead group, microbundle, Pontryagin class of topological bundles, Thom spectrum or handle decomposition exists at the pins, as the module docstring says. No pinned declaration states any of the ten theorems.
- Cross-roadmap citations resolved: 81 citation groups on the `*Needs:*` lines (table below), every cited id found at the supplier's head (SurgeryTheory, WhiteheadTorsionAndSCobordism, PseudoIsotopy, DiffeomorphismGroupsOfThreeManifolds and GeometricTopologyPartII at their open heads, the rest on main); one does not state what is used (R02). No citation of HomotopySpheres remains.
- Dependency check, run as given: `depcheck: 52 roadmaps, 187 edges, 0 problem(s)`; no UPWARD or CYCLE line. It does not see the four suppliers that are open pull requests outside the merge order, so those were checked by hand: SurgeryTheory and WhiteheadTorsionAndSCobordism name this roadmap only in their scope paragraphs, PseudoIsotopy and GeometricTopologyPartII not at all.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TopologicalManifolds/Suggested.lean` gives ten `sorry` warnings and nothing else. No `set_option`, no sorried data. The 14 elaborated types were compared with their README statements; no binder is lost. None of the ten theorems is padding: each is a headline of §§2.1, 4.1, 5.4, 7.2, 7.4, 7.5 or 9.3.
- Previous findings: R01 (boundary condition in §3.3) repaired, with a negative-control Check; R02 (two owners with FourManifolds) repaired by citing FourManifolds §§3.4 and 3.6; R03 repaired (`π₀ TOP(n)` stated, local contractibility named in the docstring); R04 repaired; C01–C07 and N01–N02 applied; the question on §1.3 answered in the text, the one on §4.3 not.
- Downstream use: the classification of PL structures (§5.3), 8 clauses: manifold → Mathlib `ChartedSpace`, `T2Space`, `SecondCountableTopology`; `m ≥ 6` or `m = 5` with `∂M ⊆ C` → Mathlib `ModelWithCorners.boundary`; PL structure near `C` → Conventions, `TauCeti.PLGroupoid`; `ks(M, C)` → §5.2; existence iff `ks = 0` → §5.1, AlgebraicTopology §8.9; isotopy rel `C` → `TauCeti.AmbientIsotopy`, §4.2; lifts → §5.1; torsor → §5.1, AlgebraicTopology §8.9. Not statable in Lean (no `BTOP`); the docstring says so.
- Downstream use: `TauCeti.AnnulusConjecture n` for `n ≥ 4`, 5 clauses: `4 ≤ n` → ℕ; locally flat `f, g` → `TauCeti.IsLocallyFlat`; nesting → `TauCeti.filledHull`; conclusion → `TauCeti.CoboundAnnulus`; route → §4.1, GeometricTopology §2.2. In Lean: `annulusConjecture_of_four_le`. Downstream use: Mathlib's `proof_wanted` Poincaré conjecture for `n ≥ 5`, 4 clauses, all Mathlib's; route §7.4 through §§3.4 and 5.3 and SurgeryTheory §1.5. In Lean: `nonempty_homeomorph_sphere_of_five_le`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SurgeryTheory §2.1 | yes | yes | microbundle carrier, `BPL(n)`, Kuiper–Lashof |
| 1.1 | GeometricTopology §1.1 | yes | yes | smooth collars |
| 1.2 | AlgebraicTopology §8.8 | yes | yes | nonabelian classifying spaces |
| 1.3 | SurgeryTheory §2.1 | yes | yes | as above |
| 1.3 | TopologicalKTheory T1.5–T1.6 | yes | yes | items of its T1: `BO(n)`, `BO` |
| 1.3 | GeneralizedCohomology §§2.9 and 2.10 | yes | yes | classifiers of topological groups; homotopy fibres |
| 1.4 | SurgeryTheory §§3.1 and 3.2 | yes | yes | `BG`, spherical fibrations; `G/O`, `G/PL`, `PL/O` |
| 1.4 | FourManifolds §3.6 | yes | yes | `BTOP → BG` by one-point compactification, `G/TOP`, `G/PL → G/TOP`; takes `BTOP` from its own gap |
| 1.4 | TangentialBordism §4.3 | yes | yes | Thom and Wu classes |
| 1.4 | AlgebraicTopology §6.4 | yes | yes | Poincaré–Lefschetz duality |
| 2.1 | DiffeomorphismGroupsOfThreeManifolds §1.1 | yes | yes | Dugundji, Hanner, CW type without boundary |
| 2.1 | AlgebraicTopology §8.11 | yes | yes | block 8.11a, ANR and CW type |
| 2.2 | SurgeryTheory §2.2 | yes | yes | stable normal PL bundles |
| 2.2 | GeometricTopology §1.1 | yes | yes | smooth collars |
| 3.1 | GeometricTopology §11.3 | yes | yes | Whitehead triangulations |
| 3.2 | GeometricTopology §§1.1 and 2.2 | yes | yes | collars; generalized Schoenflies |
| 3.3 | FourManifolds §3.4 | yes | yes | approximation-implies-isotopy with boundary collars and parameter forms; takes the torus immersion from its own gap |
| 3.4 | TopologicalKTheory T7.1 | yes | yes | item 1 of its T7: stable `O`, `π_i(O)` |
| 3.4 | StringOrientation §2.3 | yes | partly | `Ω^fr ≅ πˢ` proved; `π₅ˢ = 0` only a Check (R02) |
| 3.4 | SurgeryTheory §§3.3, 5.1, 6.2, 8.4, 8.5 and 11.1 | yes | yes | §11.1 proves invariant one for the Lie framing of `S³ × S³` |
| 3.4 | WhiteheadTorsionAndSCobordism §§1.2 and 5.4 | yes | yes | `Wh(1) = 0`; smooth s-cobordism, dimension ≥ 6 |
| 3.4 | GeometricTopology §11.3 | yes | yes | Whitehead triangulations |
| 3.5 | SurgeryTheory §§1.1, 1.2, 2.3, 3.3 and 6.1 | yes | yes | general position, regular neighbourhoods, transversality, `Γ_i`, surgery |
| 3.5 | TangentialBordism §8.4 | yes | yes | low bordism groups |
| 3.5 | WhiteheadTorsionAndSCobordism §§1.2 and 5.4 | yes | yes | as above |
| 4.1 | SurgeryTheory §§1.5, 2.3 and 13.3 | yes | yes | PL Poincaré, transversality, `2ⁿ`-fold cover |
| 4.1 | GeometricTopology §§2.2, 2.3 and 11.3 | yes | yes | Schoenflies, annulus form, triangulations |
| 4.2 | SurgeryTheory §1.4 | yes | yes | PL h- and s-cobordism |
| 4.2 | WhiteheadTorsionAndSCobordism §§1.3 and 5.4 | yes | yes | `Wh(ℤʳ) = 0`; smooth s-cobordism |
| 4.2 | GeneralAlgebraicKTheory §10.12a | yes | yes | Laurent invariance of `K₀` |
| 4.2 | GeometricTopology §2.2 | yes | yes | Schoenflies |
| 4.4 | SurgeryTheory §3.3 | yes | yes | Hirsch–Mazur |
| 4.4 | GeometricTopology §11.3 | yes | yes | Whitehead triangulations |
| 5.1 | SurgeryTheory §§1.4, 3.2, 13.2 and 13.3 | yes | yes | s-cobordism, delooping, `S_PL(Tⁿ × Dᵏ, ∂)`, coverings |
| 5.1 | WhiteheadTorsionAndSCobordism §1.3 | yes | yes | `Wh(ℤʳ) = 0` |
| 5.1 | GeneralizedCohomology §2.8 | yes | yes | infinite loop machine |
| 5.1 | AlgebraicTopology §8.8c | yes | yes | functorial Eilenberg–MacLane models |
| 5.2 | AlgebraicTopology §8.9 | yes | yes | relative obstruction theory |
| 5.2 | GeometricTopology §§11.2 and 11.3 | yes | yes | Moise; Whitehead triangulations |
| 5.3 | AlgebraicTopology §8.9 | yes | yes | relative obstruction theory |
| 5.4 | SurgeryTheory §§13.1–13.3 | yes | yes | PL tori and coverings |
| 6.1 | SurgeryTheory §3.3 | yes | yes | `Γ_n` |
| 6.1 | GeometricTopology §§1.4 and 3.3 | yes | yes | connected sum; disc theorem for arbitrary centres |
| 6.1 | WhiteheadTorsionAndSCobordism §§1.2 and 5.4 | yes | yes | as above |
| 6.1 | PseudoIsotopy §3.4 | yes | yes | `π₀ Diff⁺(Sⁿ⁻¹) ≅ Γₙ` |
| 6.2 | TopologicalKTheory T7.1 | yes | yes | `π₅(O) = π₆(O) = 0` |
| 6.2 | StringOrientation §2.3 | yes | partly | `π₆ˢ = ℤ/2` only a Check (R02) |
| 6.2 | SurgeryTheory §§3.3, 5.1, 7.6, 8.4 and 11.1 | yes | yes | §7.6 gives `L₆ = ℤ/2`, `L₇ = 0` |
| 6.2 | WhiteheadTorsionAndSCobordism §§1.2 and 5.4 | yes | yes | as above |
| 6.2 | AlgebraicTopology §8.9 | yes | yes | obstruction theory |
| 6.3 | SurgeryTheory §§3.2, 3.3, 3.4, 8.5 and 11.1 | yes | yes | fibre sequences, `π_i(G/PL)` |
| 6.3 | TopologicalKTheory T7.1 | yes | yes | `π_i(O)` |
| 6.3 | GeneralizedCohomology §5.6 | yes | yes | stable stems are torsion |
| 6.3 | AlgebraicTopology §8.8d | yes | yes | Hurewicz modulo a Serre class |
| 6.3 | IndexTheory §7.2 | yes | yes | signature theorem |
| 6.4 | GeometricTopology §§6.4 and 11.3 | yes | yes | PL discs; triangulations |
| 6.5 | SurgeryTheory §§1.5 and 3.3 | yes | yes | PL Poincaré; `PL/O` |
| 6.5 | GeometricTopologyPartII §12.1 | yes | yes | plumbing |
| 6.5 | IndexTheory §§7.2 and 7.5 | yes | yes | signature; Â-integrality |
| 7.1 | SurgeryTheory §1.3 | yes | yes | PL handles |
| 7.2 | WhiteheadTorsionAndSCobordism §4.3 | yes | yes | Chapman |
| 7.2 | SurgeryTheory §§4.1 and 4.2 | yes | yes | Poincaré complexes |
| 7.2 | AlgebraicTopology §6.4 | yes | yes | duality |
| 7.3 | SurgeryTheory §§1.3 and 1.4 | yes | yes | PL handle moves, s-cobordism |
| 7.3 | WhiteheadTorsionAndSCobordism §§1.1, 5.4 and 5.5 | yes | yes | `Wh(π)`, s-cobordism, realization |
| 7.4 | SurgeryTheory §1.5 | yes | yes | PL Poincaré, `n ≥ 6` |
| 7.4 | GeometricTopology §2.2 | yes | yes | Schoenflies |
| 7.5 | GeometricTopologyPartII Layer 10 | yes | yes | smooth classification of lens spaces |
| 7.6 | WhiteheadTorsionAndSCobordism §1.1 | yes | yes | `Wh(π)` |
| 7.6 | GeneralAlgebraicKTheory §§7.4, 10.3, 10.10, 10.11, 10.13 and 13.7 | yes | yes | pairing, Bass groups and spectrum |
| 7.6 | StableHomotopyKTheory §7.27 | yes | yes | Atiyah–Hirzebruch spectral sequence |
| 8.3 | SurgeryTheory §2.3 | yes | yes | PL transversality |
| 8.3 | TangentialBordism §§3.1–3.4 and 5.1 | yes | yes | bordism homology theory; collapse |
| 8.3 | GeneralizedCohomology §2.7 | yes | yes | represented theories |
| 8.3 | GeometricTopology §1.1 | yes | yes | collars |
| 8.4 | SurgeryTheory §1.1 | yes | yes | PL general position |
| 8.4 | AlgebraicKTheory §§4.3 and 4.4 | yes | yes | covering dimension; sphere extension |
| 9.1 | SurgeryTheory §§3.4, 4.1, 4.3, 5.1 and 5.2 | yes | yes | `π_i(G/PL)`, Spivak fibration, normal invariants |
| 9.2 | SurgeryTheory §§2.5, 6.1, 6.2, 8.1–8.5, 9.1, 9.2 and 10.1–10.4 | yes | yes | surgery obstruction, realization, exact sequence |
| 9.3 | SurgeryTheory §§8.5 and 11.1 | yes | yes | additivity; `π_n(G/PL) ≅ L_n(ℤ)` |
| 9.3 | WhiteheadTorsionAndSCobordism §1.2 | yes | yes | `Wh(1) = 0` |

Overlap check: read SurgeryTheory (open), FourManifolds (main and its open revision), WhiteheadTorsionAndSCobordism (open), GeometricTopology (main), HomotopySpheres (main, through the previous round's reading). Shared objects: the Černavskii–Edwards–Kirby theorem and `BTOP → BG`, `G/TOP`: FourManifolds, cited here. `Θ_n` and `Θ₆ = 0`: stated here and by HomotopySpheres on main, which may not be cited (to the humans). `BTOP`, `TOP/PL`, `ks`, the punctured-torus immersion and the bounded-lift comparison: owned here; FourManifolds on main and at its open revision addresses them to GeometricTopology as gaps (to the humans). SurgeryTheory's scope at its open head still lists `G/TOP` as this roadmap's.

Source independence: 7 passages compared with 1 source (FNOP: Definitions 2.19, 4.2 and 6.19, Theorems 2.20, 3.6, 4.16 and 6.20), none shared beyond hypothesis lists that admit one wording; largest share KS, about 52 of about 150 locator mentions; contents not compared with KS, whose text could not be read: by the essay and page numbers FNOP quotes, Layers 4, 5 and 7–8 draw on Essays I, IV and III in another order and Layers 1–3, 6 and 9 have no counterpart run.

Research link: the headline targets are the foundational theorems of Kirby–Siebenmann (1977), Kirby (1969) and Edwards–Kirby (1971) that four-manifold topology builds on (Freedman–Quinn 1990; Friedl–Nagel–Orson–Powell use them throughout). Rests on the README and on FNOP.

Scope: mainstream mathematics — geometric topology; headline targets in Kirby–Siebenmann, *Foundational Essays*, Annals of Mathematics Studies 88, Princeton University Press 1977, Kirby, Ann. of Math. 89 (1969), and Edwards–Kirby, Ann. of Math. 93 (1971); the two journal records seen through their DOIs this round, the publisher's page in the previous round. No cited author matches the pull request's author.

## Not verifiable

- Kirby–Siebenmann, *Foundational Essays* (Princeton University Press, 1977): no legal open copy. Every KS locator that FNOP does not quote is unchecked, among them Essay I Theorem 3.1 and Lemmas 3.1.1–3.1.4, Essay III Appendix C, Essay IV §§9–10 and Essay V §5.
- Kirby, Ann. of Math. 89 (1969) (§§3.2 and 4.1): the DOI leads to JSTOR, paywalled; the sources service found no legal copy. R01 rests on a computation, not on the paper's wording.
- Edwards–Kirby, Ann. of Math. 93 (1971) (§3.3): the same result from the sources service.
- Not looked for again, unreadable in the previous round or marked "not consulted" by the README: Kister (1964), Novikov (1965), Stern (1975), Wall (1962, 1964, 1967), Stallings (1962, 1965), Browder–Levine–Livesay (1965), Siebenmann (1965, 1970), Connell (1963), Černavskii (1969), Štan'ko (1970), Edwards (1975), Eilenberg–Wilder (1942), Engelking (1978), Hurewicz–Wallman (1941), Quinn (1979), Hirsch (1961), Freedman–Quinn (1990).

Automatic checks set aside as false positives: the 85 lines of the section check that say no roadmap is named SurgeryTheory, WhiteheadTorsionAndSCobordism, PseudoIsotopy, DiffeomorphismGroupsOfThreeManifolds or GeometricTopologyPartII. The check reads only this branch's tree, and those five suppliers are open pull requests that the description lists as merging first. With their READMEs added to a copy of the tree the same check reports 0 lines of every kind.

## Source issues

- none

## For the human reviewers

- **Homotopy spheres stated twice.** The project's never-cite list names HomotopySpheres, so this head states `Θ_n`, `Θ₅ = 0` and `Θ₆ = 0` itself (README §§3.4, 6.1, 6.2). HomotopySpheres on main states `Θ_n` and `Θ₆ = 0` too. A human decides which stands.
- **Inputs of FourManifolds owned by a later roadmap.** FourManifolds §§3.4 and 3.6 take the punctured-torus immersion, `BTOP`, `TOP/PL` and `ks` from gaps addressed to GeometricTopology. This roadmap, later in the merge order, states them (§§1.3, 3.1, 3.2, 5.1, 5.2) and cites FourManifolds §§3.4 and 3.6.
- **Not tested against KS.** Kirby–Siebenmann's book, the source with the largest share of locators, could not be read; wording and arrangement were checked through FNOP's quotations only.
