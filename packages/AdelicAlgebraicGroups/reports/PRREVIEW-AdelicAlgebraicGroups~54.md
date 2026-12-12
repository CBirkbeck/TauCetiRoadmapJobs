# Review of AdelicAlgebraicGroups (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 686 changed lines since `2c00ae5`. The six sections the pull request adds (1.5a, 2.6, 3.4a, 4.1a, 4.2a, 4.5a), the two unimodularity items of 1.5 whose locator changes, and the passages of the layer guides, dependencies, scope and supplier contracts that name them were recomputed statement by statement, their locators read in Oesterlé, Rapinchuk, Borel, Loeffler and Arthur, and every supplier section and library declaration they cite opened. The verdict is accepted: no finding. There is one small correction (the Mathlib declaration named for the lattices of 1.5a is, at the pin, the notion that does not require the lattice to span) and no format note; one line is left for the human reviewers, recording that a decision was applied.

## C01 — `Submodule.IsLattice` at the pinned Mathlib does not require a lattice to span, so it is not the lattice of 1.5a

In the opening paragraph of 1.5a (line 1047) an `𝒪_F`-lattice is "a finitely generated `𝒪_F`-submodule spanning `V` (Mathlib `Submodule.IsLattice`)", and the name is repeated in the *Needs* line of *lattice-stabilizers* (line 1080), in the Dependencies of Layer 1 (line 1324) and in the Mathlib contract (line 6764). At the pin, `Submodule.IsLattice` (`Mathlib/Algebra/Module/Lattice/Basic.lean`) has two fields, finite generation and preservation of linear independence, and its module docstring says that a lattice is not required to be full; over a fraction field every finitely generated submodule satisfies it (`Submodule.IsLattice.of_fg`), the zero submodule included. The spanning notion is `Submodule.IsFullLattice` (`Mathlib/Algebra/Module/Lattice/Full.lean`), which extends it by `span_eq_top`. An implementer who takes the named declaration gets a statement that fails: for `M_v = 𝒪_v e_1 ⊂ F_v²` the stabilizer in `GL₂(F_v)` is `{[[u, b], [0, d]] : u ∈ 𝒪_v^×, b ∈ F_v, d ∈ F_v^×}`, which is not compact, against (a).

The README's own words ("spanning `V`") are right and no stated result changes. Replace `Submodule.IsLattice` by `Submodule.IsFullLattice` in the four places.

## Previous findings

- The previous report (of `61d121e`) raised no finding, no small correction and no format note. The text this pull request adds to the folder is word for word that of the head it read, apart from section ids written `§k.n` where that head wrote `AA.k.n`, one `§§2.4–2.5`, and the last clause of the reading guide, which is `main`'s.

## Verified sound

| Statement | Instances tried | Values on each side | Result; change |
|---|---|---|---|
| 1.5 *Local unimodularity* and *Adelic groups of reductive groups are unimodular* (locator changed) | `GL₂` (reductive); upper Borel `B ⊂ SL₂` (not reductive) | `det Ad = 1` on `GL₂`: modulus 1; on `B`, `det Ad(a(t)) = t²`, modulus `|t|^{∓2} ≠ 1` | Oesterlé I 5.3 gives the modulus `‖det Ad‖^{−1}`, 5.4 unimodularity for reductive `G`, printed p. 23; its proof quotes the local modulus; none |
| 1.5a *lattice-stabilizers* (a)–(c) and Check | `GL₂/ℚ`, `g = diag(p,1)`, `U = g GL₂(ℤ̂) g^{−1}`; `M_v = 𝒪_v e_1` (not spanning) | `g[[a,b],[c,d]]g^{−1} = [[a,pb],[c/p,d]]` fixes `pℤ_p ⊕ ℤ_p`, not `ℤ_p²`; non-spanning `M_v`: stabilizer contains `b ∈ F_v`, noncompact | true for spanning lattices as the prose defines them; the Mathlib name is the non-full notion: C01 |
| 2.6 *top-form-measure* | `G_m`, `ω = dT/T` over `ℚ_p`; `ω ↦ 2ω` over `ℝ`, `ℂ`, `ℚ_2` | `∫_{ℤ_p^×}|dT/T| = 1 − p^{−1}`; `|2|_ℝ = 2`, `|2|_ℂ = 4`, `|2|_2 = 1/2` | Checks true; Oesterlé I 2.3–2.4 on printed p. 18; none |
| 2.6 *tamagawa-measure-unipotent-radical* | `B = G_m ⋉ G_a ⊂ SL₂`, coordinates `n(u)a(t)` and `mn` | `a(s)n(u)a(t) = n(s²u)a(st)`: left Haar `du dt/t³`; right translation by `a(s)` gives Mathlib's `Δ(a(s)) = s² = |χ(a(s))|`; Bourbaki's modulus is `s^{−2}` | sign convention agrees with Oesterlé I 5.3 inverted, as the text says; `n′·mn = m(m^{−1}n′m)n` gives left invariance of `dm dn`; none |
| 2.6 *homogeneous-gauge-measure* (i)–(iii) and five Checks | `N\B ≅ G_m`; `SL₂ × G_m` on `𝔸²`; affine group on `𝔸¹`; `GL₂ → PGL₂` | forms `du∧dt/t³` (left), `du∧dt/t` (right), base `|t|^{−3}|dt|` vs `|dt/t|`; `(1,s)^*(dy_1∧dy_2) = s^{−2}`; `a·dy`; `(1−q^{−1})(1−q^{−2})/(1−q^{−1}) = 1−q^{−2} = #PGL₂(k_v)q^{−3}` | Checks true; `H` acts on `det(T_xΞ)^∨` by `det Ad_H/det Ad_G`, as stated; Oesterlé III 3.1–3.3, pp. 36–37, and A.1.4, p. 81, read; none |
| 3.4a *tamagawa-multiplicative-group* | `F = ℚ`; `F = ℚ(i)` | `ℚ`: `∏_p ν_{T,p}(ℤ_p^×) = 1 = κ_ℚ`; `ℚ(i)`: `κ = 2π/(4·2) = π/4`, `μ^1 = 2π·(1/2)/4 = π/4`; `2 dx dy/|z|² = dθ ⊗ d|z|_ℂ/|z|_ℂ`; with `dt/t`: `π/2` | `∏λ_v|dx/x|_v = |d_F|^{1/2}ν_T`, so `τ_{G_m} = κ_F^{−1}ν_T` and `τ(G_m) = 1`; compactness is §3.4 for a group with trivial derived group; none |
| 3.4a *tamagawa-number-unipotent-radical* | `B = G_m ⋉ G_a`; Heisenberg; affine group over `ℝ`, `(a,b)(a′,b′) = (aa′, ab′+b)` | `τ(B) = τ(G_m)·1 = 1`; `τ(N_3) = 1·1`; `da db/a² = (da/a)db′` in `(a,0)(1,b′)` and `(da/a)(db/a)` in `(1,b)(a,0)` | fibre over `m` is `m^{−1}N(F)m\N(𝔸)`, of volume `τ(N)` since `|χ(m)| = 1` on `M(𝔸)^1`; Oesterlé I 5.9, 5.12, 5.14, II 1.3, III 5.3 read; none |
| 4.1a *tamagawa-torus-ono* | `T = G_m` | `H¹(F, ℤ) = 0`, `Ш¹` a point: `τ = 1/1`, as 3.4a | Oesterlé IV 3.3 (Ono), printed p. 56: `τ = #H¹(K, X*)/#Ш¹`; none |
| 4.1a *tamagawa-quadratic-norm-torus* | `ℚ(i)/ℚ` | `H¹(ℤ/2, ℤ_{−}) = ℤ/2`; `vol R¹(ℝ) = ∫dφ/2 = π`; `vol R¹(ℚ_2) = 2·[(1/2)/(1/2)]`, `z = iz̄ ⇒ z = a(1+i)`, not a unit; odd `p`: `(1−η(p)/p)^{−1}(1−η(p)/p) = 1`; `(4/π)·π·2/4 = 2` | both computations give 2; none |
| 4.2a *strong-approximation-any-places* | definite `D¹/ℚ`, `S = {p}` split, `S = {∞}`, `S = ∅` | `D¹(ℚ_p) ≅ SL₂(ℚ_p)` noncompact: dense; `D¹(ℝ)` compact: Hurwitz units, 24, not dense; `G_∅ = 1` | Rapinchuk Theorem 2.3, printed p. 12, is for any finite `S`, with conditions (1), (2); agrees with *strong-approximation-sufficiency* when `S ⊇` archimedean places; none |
| 4.5a *class-set-integration* and the mass | `GL₁/ℚ`, `U = ℤ̂^×`; `U′ ⊂ U` of index 2 with `Γ = {±1}` transitive on `U/U′` | `h = 1`, `Γ = {±1}`, `mass = 1/2`, `vol = 1·2/2 = 1`; `Γ\U/U′` one point, `Γ ∩ U′ = 1`, `mass(U′) = 1 = 2·(1/2)` | follows from *Component decomposition of a level quotient* and *Volume of a level quotient* as they stand; Loeffler 3.1.2, 3.1.6, p. 15 and Arthur (2.1), p. 13 read; none |
| 2.5 *tamagawa-restriction-scalars* (pointer to 3.4a added) | `M = 1`, `N = G_a` over `E` | `Res_{E/F}G_a ≅ G_a^{[E:F]}`, both sides 1 | pointer true; 3.4a needs §2.5, §2.5 does not need 3.4a: no cycle; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 *Local unimodularity of reductive groups* | ReductiveGroupsPartII, RG2.4 | yes | yes | `Decomposition.modularCharacter_eq_one`; unchanged need |
| 1.5 *Local unimodularity of reductive groups* | RepresentationTheory/LieGroups, layer 9 | yes | yes | Cartan, Iwasawa and KAK decompositions; unchanged need |
| 2.5 *tamagawa-restriction-scalars* | AnalyticNumberTheoryPartI §2.18a | yes | yes | induction at every finite place, `L_F(s,Ind σ) = L_M(s,σ)` for finite separable `M/F`, and the finite nonzero limit of `(s−1)^r L(s,ρ)` at `s = 1`; the changed sentence adds only the pointer to §3.4a |
| 2.6 *top-form-measure* | ReductiveGroupsPartII RG2.0 | yes | yes | *smooth-group-analytic-charts*: charts on `G(K)` and `μ_d(f(B)) = ∫_B |det Df|_K dμ_d` |
| 2.6 *top-form-measure* | ReductiveGroups 3A.5d | yes | yes | complex charts on `X(ℂ)` for smooth `ℂ`-schemes |
| 2.6 *top-form-measure* | AnalyticNumberTheoryPartII §5.3f | yes | yes | `dx_v(𝒪_v) = 1` through `addHaarMeasure` |
| 2.6 *tamagawa-measure-unipotent-radical* | ReductiveGroups Layer 6A | yes | yes | Levi complement `U ⋊ L ≅ G` in characteristic zero; item 1, the filtration with vector-group quotients |
| 2.6 *homogeneous-gauge-measure* | ReductiveGroups Layer 3A and 3A.5f | yes | yes | locally closed orbits, orbit scheme smooth for reduced `G`, orbit map smooth in characteristic zero; complex orbit maps are submersions |
| 2.6 *homogeneous-gauge-measure* | ReductiveGroupsPartII, RG2.3 | yes | yes | Lang's theorem and lifting on smooth models |
| 3.4a *tamagawa-multiplicative-group* | AnalyticNumberTheoryPartII §§5.3h, 5.3j | yes | yes | Poisson summation and `vol(𝔸_F/F) = 1`; `d^×x` with `𝒪_v^×` of mass `N(𝔇_v)^{−1/2}`, local zeta integrals holomorphic on `Re s > 0`, `z(1_{𝒪_v},1,s) = (1−q_v^{−s})^{−1}` |
| 3.4a *tamagawa-number-unipotent-radical* | AnalyticNumberTheoryPartII §§5.3h, 5.3k | yes | yes | quotient measures compose in stages; unfolding |
| 3.4a *tamagawa-number-unipotent-radical* | ReductiveGroups Layer 6A | yes | yes | item 1 proves `U(k) → (U/U₁)(k)` surjective |
| 4.1a *tamagawa-torus-ono* | ClassFieldTheory, layers 0 and 11 | yes | yes | Layer 0 lists the Tate–Nakayama theorem; Layer 11 is the global class formation |
| 4.1a *tamagawa-quadratic-norm-torus* | ClassFieldTheory, layer 13 | yes | yes | `cyclicHasseNorm` |
| 4.5a *class-set-integration* | AnalyticNumberTheoryPartII §5.3k | yes | yes | unfolding over a discrete subgroup |

- Source locators read at the text: 24 (Oesterlé: I 2.3, 2.4, 3.6, 4.7, 5.3, 5.4, 5.9, 5.12, 5.14 (1) and (2), Introduction p. 13, II 1.3, III 3.1–3.2, 3.3, 5.3, IV 2.5, 2.7, 3.1, 3.2, 3.3, A.1.4; Rapinchuk Theorem 2.3; Borel §2.1 and §8.7; Loeffler 3.1.2 and 3.1.6; Arthur (2.1)); every printed page agrees with the README. Seeded sample: 1.5, 4.1a, 4.2a and 4.5a fall in changed passages and are in the table; 2.1, 2.2, 2.4, 4.1 and 4.5 are cited by the new sections and the cited items were opened; 1.4, 1.7, 2.3, 3.6, 5.2 and 5.5 are untouched and unaffected.
- Library declarations opened at the pins: 12 (`Submodule.IsLattice`, `Submodule.IsFullLattice`, `ImplicitFunctionData.implicitFunction`, `MeasureTheory.Measure.addHaarMeasure`, `groupCohomology.coindIso`, `groupCohomology.H1ofAutOnUnitsUnique`, `NumberField.dedekindZeta_residue`, `NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT`, `TauCeti.dedekindZeta_eulerProduct_hasProd`, `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective`, `TauCeti.CommHopfAlgCat.geometricCharacterGroup`, `TauCeti.CommHopfAlgCat.instGeometricCharacterGroupGaloisAction`); all exist, the first with the meaning of C01.
- Cross-roadmap citations resolved: the 15 rows above, and GeometryOfNumbersAndQuadraticArithmetic §3.3.4 named in the consumer paragraph (it is the totally positive `SO(q)` case). Internal items named by the new sections resolved: 26, all present under the cited section.
- Record: against the merge base no layer, heading or item is removed or retitled; six headings are added; `Suggested.lean` is unchanged and identical to `main`'s, so no declaration was probed again. The summary's headline theorems are unchanged; the new sections are README targets, and those on Tamagawa measures rest on a carrier the module docstring already names as absent at the pins.
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed. Elaboration of `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 warnings, all ``declaration uses `sorry` ``.
- Title and description against this head: the description lists the six sections with their subjects ("stabilizers of lattices, §1.5a; … class-set integration and the mass, §4.5a"), which is what the head adds; no file outside the roadmap folders the pull request owns is changed.
- Downstream use: the mass of a lattice stabilizer on a group compact at infinity (HermitianFormsAndLattices, its corollaries of §4.5a), 5 clauses: `G` connected reductive with `G(F_∞)/A_G(ℝ)^0` compact → hypothesis of 4.5a; `U` a lattice stabilizer, compact open → 1.5a (b); finite class set → §3.4 *class-number-finite*; finite `Γ_i` → §4.4 *rational-stabilizer-finite*; `mass(U′) = [U : U′]·mass(U)` → 4.5a.

Overlap check: read OrbitMeasuresOnAdelicGroups, ReductiveGroupsPartII and GlobalFields. OrbitMeasuresOnAdelicGroups keeps its targets 2.6 and 3.4a and marks them corollaries of AdelicAlgebraicGroups §2.6 and §3.4a, which own the general statements (top-form measures, the Tamagawa measure and number of `M ⋉ N`, `τ(G_m) = 1`); HermitianFormsAndLattices does the same for §1.5a, §4.2a and §4.5a; analytic charts are ReductiveGroupsPartII RG2.0, cited; nothing shared with GlobalFields. Other open pull requests change this README and conflict with this head; none drops an id it cites, and this pull request drops none.

Source independence: changed passages only: 9 passages compared with 5 sources (Oesterlé, Rapinchuk, Borel, Loeffler, Arthur), none shared; largest share of the source citations in the added lines Oesterlé, 17 of 32; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: 2.6, 3.4a and 4.1a are the Tamagawa measures and numbers of Weil (1961), Ono (1963) and Oesterlé (1984), with `τ(G_m) = 1` from Tate (1950); 4.2a is the Kneser–Platonov strong approximation theorem as in Rapinchuk (2014); 4.5a is the mass of Gross (1999). Rests on the README's citations and on Oesterlé and Rapinchuk as read.

## Not verifiable

- [Weil], Chapter II, §2.2 and §2.4 (2.6): no text held; the statements were checked against Oesterlé instead.
- [Tate], §§4.3–4.4 (3.4a): no text held; the volume `κ_F` was recomputed for `ℚ` and `ℚ(i)`.
- [Ono] and [Kneser] (4.1a, 4.2a): no text held; Oesterlé IV 3.3 and Rapinchuk Theorem 2.3 state the results with these attributions.
- [Platonov–Rapinchuk], §7.4, and [Platonov–Rapinchuk–Rapinchuk], Theorem 3.71, p. 196 (4.2a, 2.6): no text held.
- [Gross], Proposition 1.4 (4.5a): cited by its locator only; Loeffler's Proposition 3.1.2 quotes it for the statement used.
- The counts the description gives for the whole pull request were not recounted.

## Source issues

- none

## For the human reviewers

- The decision that published theorems live in the general roadmaps was applied: OrbitMeasuresOnAdelicGroups and HermitianFormsAndLattices keep their targets as corollaries of §§1.5a, 2.6, 3.4a, 4.2a, 4.5a here, which state them.
