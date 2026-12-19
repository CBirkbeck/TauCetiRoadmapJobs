# Review of LocalRigidityOfRepresentations (pull request #7194 at 7a35036)
**Verdict:** accepted

**Summary.** Accepted: this head repairs all five findings of the previous review, and the full re-read found no new one. The mathematics of every layer was recomputed (table below) and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking. One thing is left for a human: none of the four cited texts could be read legally, so no locator, wording or arrangement was compared with a source.

## Earlier findings

- R01 (σ-compactness in §2.2): repaired. §2.2 now reads "equivalent when `G` is locally compact, Hausdorff and σ-compact, in particular when `G` is a Lie group with countably many connected components", the proof uses σ-compactness where it needs it, the counterexample `ℝ ⋊ ℝ_δ` is a Check, and the docstring of `IsLocallyRigid` agrees.
- R02 (Fuchsian Checks): repaired. The Check of §4.5 now gives `dim H¹ = 6g − 6 + 2n`, "which is `0` for the `(2, 3, 7)` triangle group", and the Check of §4.6 uses surface groups of genus `g_i ≥ 2`.
- R03 (Borel density without a supplier): repaired. §§4.1 and 4.7 cite LatticesInLieGroups §4.2 and §4.6 cites its §4.3, in the Needs lines and in the contracts; the description names that pull request as merging first.
- R04 (two statable headlines missing): repaired. `exists_numberField_conj_of_isOpen_orbit` and `subsingleton_H1_ad_of_irreducible` are stated, and the docstring no longer lists §3.4 as not statable and names the density form of Theorem 7.65.
- R05 (§1.1 restating Tau Ceti): repaired. §1.1 cites the seven Tau Ceti declarations and keeps as its own target only "the passage to Mathlib's additive cohomology" and the stabilizer.
- C01–C08 and N01–N03: all applied (the docstring cites Theorem 7.63; the `μ₃ ⋊ ℤ/2` Check; the characteristic-2 Check moved to §3.1; the consumers list; the contract for SurfaceGroupCharacterVarieties §4.2; the `G/K` against `K\G` clause; §4.7 (b) under the hypotheses of §4.6; the Mostow sentence; no pull-request numbers; the five definitions named; the Needs line of §3.3).

## C01 — The sentence on Garland and Raghunathan in §4.8 reads as covering `SL₂(ℂ)`, which the same sentence then contradicts

In the third bullet of §4.8 (lines 635–639): "Garland and Raghunathan prove the analogue of §4.6 for non-uniform lattices in groups of real rank one …, while non-uniform lattices in `SL₂(ℂ)` are not locally rigid". `SL₂(ℂ)` has real rank one, and `𝔰𝔩₂(ℂ)` is simple of real dimension six, so the analogue of §4.6 as stated would give `H¹ = 0` for its non-uniform lattices; by §2.3 that would make them locally rigid, against the second clause (and against GeometricTopologyPartII §3.2, `dim X₀ = k`). A reader cannot tell that the theorem excludes this group. Writing "in groups of real rank one not locally isomorphic to `SL₂(ℂ)`" in the first clause would make the sentence consistent. (Raghunathan's Remark 7.68 could not be read to check how it words the exclusion.)

## C02 — The route of §3.3 does not use characteristic zero

§3.3 (line 409) and the Summary (line 29) assume "a complete nontrivially normed field of characteristic zero", while the route says that Weil "states the lemma for analytic manifolds over any complete valued field". Going through the route: the proof of §2.1 uses the implicit and the inverse function theorem for strictly differentiable maps, which hold over every complete nontrivially normed field; the Jacobian criterion makes `G(k)` a submanifold because `G` is smooth, in every characteristic; and the identification of the common kernel of the differentials of the word maps with `Z¹` is algebraic. (The constant-rank theorem, which does need characteristic zero, is not used.) If the hypothesis is kept for another reason, a clause saying which step needs it would help; otherwise it would be dropped in §3.3, in the Summary and in `isLocallyRigid_points_of_subsingleton_H1`.

## N01 — "equivalently" in the Summary's third headline

At line 34, "(equivalently, for an irreducible `Γ`, provided `G` is not locally isomorphic to `SL₂(ℝ)`)" can be read as saying that the density hypothesis and irreducibility are equivalent; they are not (a product lattice in `SL₃(ℝ) × SL₃(ℝ)` satisfies the first vacuously). "in particular" says what §4.6 proves.

## Questions for the author

- §4.7 (b) attributes the rationality of uniform lattices to Raghunathan, Theorem 7.67, under the density hypothesis of §4.6. Does Theorem 7.67 assume that, or the hypotheses of Theorem 7.63? The route given in §4.7 (b) is valid under either; the text was not readable.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 lifts ↔ `Z¹` | `c(γ) = σ(γ)s(ρ(γ))⁻¹`; `ℝ ⋊ ℝ^×`, `ρ(1) = 2` | `c(γγ') = c(γ) + ρ(γ)c(γ')`; conj. by `n`: `n + c − ρn`; `(1,2) ↦ (0,2)`; `H¹ = ℝ/ℝ = 0` | holds | none |
| 1.1 non-split Check | `ℤ/4 → ℤ/2` | preimages of the generator have order 4: no lift; `0 ∈ Z¹` | holds | none |
| 1.2 `exists_dualNumberLifts_equiv_cocycles₁` | `𝔾_a`; `GL_n`, `ρ = 1` on `ℤ` | `𝔾_a`: `Z¹ = Hom(Γ,k)`, `B¹ = 0`; `GL_n`: `Z¹ = H¹ = M_n(k)` | holds | none |
| 1.3 orbit tangent | `(1+εX)ρ(γ)(1−εX)`; `diag(1,−1)` in `GL₂(ℚ)` | cocycle `X − Ad ρ(γ)X`; `B¹` off-diagonal (dim 2), `H⁰` diagonal, `H¹` dim 2 | holds | none |
| 1.4 Zariski tangent | `ℤ/2 → 𝔾_m` over `𝔽₂`; `F_m` | `𝔽₂[t]/(t−1)²`: `dim T = 1 = dim Z¹`; `Z¹(F_m) = 𝔤^m` | holds | none |
| 2.1 `weil_lemma` | `x²`, `x³`; `ι = ∅`; `E = 0`; infinite-dimensional `W_i` | `x²`: image `[0,ε)`; `ι = ∅`: `df` onto, open map; `E = 0`: `Y = {b}`; functionals on `dΦ_i(F)` suffice | holds | none |
| 2.2 rigid ⟺ open orbit | `ℝ ⋊ ℝ_δ`, `ρ(1) = (1,0)`; proof with σ-compact `G` | conj. by `(s,t)`: `(eᵗ,0)`; `U·ρ = {ρ}`; Baire: some `g_nU·ρ` has interior, `u⁻¹` moves it to `ρ` | holds as now stated | repaired |
| 2.3 `isLocallyRigid_of_subsingleton_H1` | finite `Γ`; surface group; discrete uncountable `G` | `H¹ = 0`; `6g−3−3 = 6g−6`; discrete: `𝔤 = 0`, rigid | holds | none |
| 3.1 algebraic form | chain of dimensions; `μ₃ ⋊ ℤ/2` over `𝔽₃`; `ℤ/2 → 𝔾_m` over `𝔽₂` | `dim O ≥ dim B¹ = dim T_ρ ≥ dim_ρ ≥ dim O`; `H¹ = 𝔽₃/(−2) = 0`, ring `𝔽₃[t]/(t−1)³`; `H¹ = 𝔽₂`, orbit open | holds; Checks true | none |
| 3.2 converse | open orbit in reduced scheme, char. 0 | `T_ρO = B¹` (orbit map smooth), `T_ρO = Z¹`, so `H¹ = 0` | holds | none |
| 3.3 `isLocallyRigid_points_of_subsingleton_H1` | `ℚ_p`, `GL₁`, `ℤ/2`; route in char. `p` | `Hom = {±1}`, `H¹ = 0`; no step uses char. 0 | holds; hypothesis unused | C02 |
| 3.4 `exists_numberField_conj_of_isOpen_orbit` | `ρ = 1`; `K = ℝ`, `ℂ` | `ρ = 1`: `g = 1`, `L = k`; algebraic points dense in `R(K)` (ball over ℚ, Tarski–Seidenberg) | holds | none |
| 4.1 reductions | `z ∈ Γ ∩ Z(G)`; coset average | `Ad γ c(z) = c(z)`, so `c(z) ∈ 𝔤^{Ad Γ} = 0`; `c'(δ) = Y − Ad δ Y`; density passes to finite index | holds | none |
| 4.4 Matsushima–Murakami | `(Δξ,ξ)` | `‖Dξ‖² + ‖D*ξ‖² + (H_ρξ,ξ)`, `H_ρ ≥ 0` | holds | none |
| 4.5 Lemma 7.59; Check | simple noncompact `𝔤` with `𝔨` abelian; `(2,3,7)` | centre of `𝔨` has dim ≤ 1: only `𝔰𝔩₂(ℝ)`; `6·0 − 6 + 2·3 = 0` | holds | repaired |
| 4.6 vanishing, density form | constant `S ∈ Sym₀(𝔭_i)` under `SO(2)` | rotation by `φ` turns `Sym₀(ℝ²)` by `2φ`: `S = 0` | holds | none |
| 4.6 `subsingleton_H1_ad_of_irreducible` | `𝔤` simple ≠ `𝔰𝔩₂(ℝ)`; `𝔰𝔩₂ ⊕ 𝔰𝔩₃` | simple: dim ≠ 3, Thm 7.63; else `G''` closed, connected, `≠ 1, G`: dense | holds | none |
| 4.6 `NoCompactOrThreeDimFactors` | `𝔰𝔬(3)`, `𝔰𝔩₂(ℝ)`, `𝔰𝔩₃(ℝ)`, `𝔤 = 0` | `B < 0`: excluded; dim 3: excluded; dim 8, `B > 0` on `𝔭`: allowed; `0`: `H¹ = 0` | right object | none |
| 4.6 reducible Check | `Γ₁ × Γ₂`, genus `g_i ≥ 2` | inflation injective; `dim H¹(Γ₁, 𝔰𝔩₂) = 6g₁ − 6 > 0`; image in a factor discrete | holds | repaired |
| 4.7 (a), (b) | `𝔤^{Ad Γ}`; component of `𝐆(ℝ)` | `0`, orbit dimension `dim 𝔤`; `hg ∈ G` for `h ∈ 𝐆(L₀)` in the component `Gg⁻¹` | holds | none |
| 4.8 Garland–Raghunathan | `SL₂(ℂ)` | real rank 1, `dim_ℝ 𝔤 = 6`, yet `dim_ℂ H¹ = k` cusps | first clause too wide | C01 |
| Conventions `K\G` | `gK ↦ Kg⁻¹` | `hgK ↦ (Kg⁻¹)h⁻¹` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 Check | MappingClassGroupsAndCanonicalRepresentations §1.3 | yes | yes | constant-determinant deformations ↔ `H¹(G, ad ρ_A)` |
| 1.4, 3.1 | SurfaceGroupCharacterVarieties §4.1 | yes | yes | representation scheme, right action, `conjOrbit` |
| 2.2 | SurfaceGroupCharacterVarieties §4.2 | yes | yes | `pointwiseTopology` for any topological group |
| 3.1, 3.2 | SchemeAndStackFoundations §0.7 | yes | yes | local dimension, fibre dimension |
| 4.1, 4.7 | LatticesInLieGroups §4.2 (open head) | yes | yes | fixed vectors, centralizer `Z(G)`, `ΓZ(G)` discrete, image a lattice |
| 4.6 | LatticesInLieGroups §4.3 (open head) | yes | yes | irreducibility for centre-free `G`; the Conventions extend the definition |
| 4.1 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | Selberg's lemma, eigenvalue form |
| 4.2 | RealSemisimpleLieGroups §§5.2, 5.4, 5.6 | yes | yes | `G/K`, maximal compacts, free quotients |
| 4.2 | ArithmeticLocallySymmetricSpaces ALS.F.5 | yes | yes | relative cochains and invariant forms |
| 4.2 | DifferentialGeometry Layers 6 and 8 | yes | yes | Poincaré lemma (6.2), de Rham theorem (8.5) |
| 4.3 | ComplexKahlerGeometry §5.7 | yes | yes | Laplace-type systems, Hodge theorem |
| 4.4, 4.5 | RealSemisimpleLieGroups §§0.1, 0.3 | yes | yes | Cartan decomposition; ideals and compactness |
| 4.6 | RealSemisimpleLieGroups §2.1 | yes | yes | factors and compact factors |
| 4.8 | GeometricTopology §7.2 | yes | yes | Mostow rigidity |
| 4.8, consumers | GeometricTopologyPartII §§3.1–3.3 (open head) | yes | yes | Check of §3.1, `dim X₀ = k` in §3.2, `Z¹` in §3.3 |

- Downstream use: Weil's theorem (§2.3), 8 clauses: real Lie group → Mathlib `LieGroup`; `Γ` finitely generated → `Group.FG`; `𝔤` → `LeftInvariantDerivation`; `Ad` → `TauCeti.Lie.Ad`; `H¹` → `groupCohomology.H1`; topology → `homTopology` (SurfaceGroupCharacterVarieties §4.2); locally rigid → `IsLocallyRigid` (§2.2); submanifold clause → nothing at the pin, named in the docstring.
- Downstream use: vanishing for irreducible `Γ` (§4.6), 8 clauses: connected Lie group → Mathlib; semisimple → `LieAlgebra.IsSemisimple`; no compact factor → `killingForm` on atoms (RealSemisimpleLieGroups §0.3); not locally `SL₂(ℝ)` → `LieEquiv` with `sl (Fin 2) ℝ`; uniform lattice → `DiscreteTopology`, `CompactSpace`; irreducible → Conventions and LatticesInLieGroups §4.3; `Ad` → Tau Ceti; `H¹` → Mathlib. Stated as `subsingleton_H1_ad_of_irreducible`.
- Downstream use: tangent space (§1.2), 6 clauses: Hopf algebra → Mathlib `HopfAlgebra`; points → `WithConv`; dual numbers → `DualNumber`; reduction and kernel → `TauCeti.dualNumberReduction`, `TauCeti.tangentKer`; `Ad` → `Derivation.adRepresentation`; `Z¹`, `B¹` → `cocycles₁`, `coboundaries₁`.
- Overlap check: read LatticesInLieGroups (open head), SurfaceGroupCharacterVarieties (main), BallQuotientsAndComplexHyperbolicLattices (main), RealSemisimpleLieGroups (main) and GeometricTopologyPartII (open head). Shared objects: representation scheme and pointwise topology, owner SurfaceGroupCharacterVarieties, cited; Selberg's lemma, owner BallQuotientsAndComplexHyperbolicLattices §6.3, cited; Cartan data and `G/K`, owner RealSemisimpleLieGroups, cited; Borel density and irreducible lattices, owner LatticesInLieGroups §§4.2–4.3, cited; cusped deformation theory, owner GeometricTopologyPartII, excluded in the scope section. Nothing has two owners.
- Source locators checked against the text: 0 (see Not verifiable).
- Library declarations opened at the pins: Tau Ceti `GroupTheory/CrossedCocycle/Splitting.lean` (`semidirectHomEquiv`, `toSemidirectHom_smul`, `toSemidirectHom_comap`), `GroupTheory/GroupExtension/NonabelianH1.lean` (`cocycleEquiv`, `toCocycle_equiv_iff`, `nonabelianH1Equiv`, with `[DiscreteTopology G]`), `GroupExtension/Pullback.lean`, `RepresentationTheory/Homological/GroupCohomology/Corestriction.lean` (`corestriction`, `map_subtype_id_comp_corestriction`), `Topology/Algebra/Group/Cocompact.lean` (`Subgroup.fg_of_compactSpace_quotient`, connected locally compact `G`), `Geometry/Lie/Adjoint/Derivation.lean`, `RingTheory/Deformation/FirstOrder.lean`, `Analysis/Calculus/ConstantRank.lean` and `Analysis/Analytic/Submanifold/Basic.lean` (submanifolds of `𝕜ⁿ` only, so the docstring's reason for the submanifold clause holds). No declaration at the pins states Weil's lemma or local rigidity.
- Cross-roadmap citations resolved: 21 sections or layers in 12 roadmaps (table above).
- Automatic checks: all passed on this head. The dependency check printed `depcheck: 48 roadmaps, 163 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The pull request changes nothing outside the roadmap's folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives eight `sorry` warnings and nothing else. The elaborated types of the 15 declarations were compared with the README statements: no binder lost, generality equal. Read against the pins, no sorried theorem closes in one tactic or restates a definition.
- The pull request's title and description agree with the head: a new roadmap, the eight stated headlines, the suppliers and the open supplier that merges first.

Source independence: 0 passages compared with 0 sources (no cited text was legally readable); largest share Raghunathan, 35 of 62 source mentions in the README; contents not compared, since Raghunathan's table of contents could not be read. Layers 1–3 draw on four sources; within Layer 4, §4.1 uses 7.64 before 7.1, and the order of §§4.2–4.7 is forced by their Needs lines (each needs the one before).

Research link: §§1.2–1.4 extend the first-order deformation theory that Landesman–Litt use (MappingClassGroupsAndCanonicalRepresentations §1.3) and that GeometricTopologyPartII §3.3 uses for cusped hyperbolic 3-manifolds; Layer 4 is Weil's rigidity (Ann. of Math. 80, 1964), compared in §4.8 with Mostow and Garland–Raghunathan. This rests on the README and the two roadmaps read.

Scope: mainstream mathematics — headline targets are in Weil, Ann. of Math. 80 (1964), and Raghunathan, *Discrete Subgroups of Lie Groups*, Springer Ergebnisse 68 (1972), with Lubotzky–Magid, Mem. AMS 58 no. 336 (1985), and Goldman, Adv. Math. 54 (1984); venues verified from the DOI records (JSTOR, Springer, AMS, Elsevier). No cited author is the pull request's author.

## Not verifiable

- Weil 1964 (Ann. of Math. 80): the DOI lands on JSTOR, a host in no licence class; every locator into it is unchecked.
- Raghunathan 1972 (Springer): paywalled; all 35 locators unchecked, including the sampled targets of §§2.1–2.3, 3.4 and 4.1–4.7.
- Lubotzky–Magid 1985 (Mem. AMS 336): the publisher's page returns HTTP 403; the locators of §§1.2–1.4 and 3.1–3.2 are unchecked.
- Goldman 1984 (Adv. Math. 54): paywalled; the locators of §§1.2–1.3 and 2.3 are unchecked.
- Weil 1962: cited for no statement; not looked for.
- The mathematics of every sampled target was checked independently of the sources (table above); what is unchecked is theorem numbers, pages and each source's exact hypotheses.

## Source issues

- none

## For the human reviewers

- Not tested: none of the four sources could be read legally, including Raghunathan, which has the largest share (35 of 62 mentions). No locator, no wording and no comparison with Raghunathan's table of contents was checked.
- Licence: Goldman 1984 appears on what looks like the author's own university page under his initials; the sources service could not confirm that, so it stayed unread.
