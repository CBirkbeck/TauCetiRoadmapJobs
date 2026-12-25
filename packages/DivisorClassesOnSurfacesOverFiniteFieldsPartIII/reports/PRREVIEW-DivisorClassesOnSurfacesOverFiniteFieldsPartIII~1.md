# Review of DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request #8864 at 7eb372a)
**Verdict:** accepted

**Summary.** Accepted with no findings. The three headlines (4.2, 5.1 and 5.2), every sampled section and the seven supplier additions check out against their sources, their suppliers and the pinned libraries. `Suggested.lean` is right to state nothing: Ш needs the étale sheaf of a group scheme, and the strong property needs a units comparison, and the pins have neither. There is one small correction (the description's account of the Lean files) and three format notes, none blocking; one fact about the conditional status of 5.1 and 5.2 is left to the human reviewers.

## C01 — The description's account of the Lean files, and its opening claim, do not match this head

A reader who trusts the description expects headline statements in this roadmap's `Suggested.lean` and no Lean change in the supplier folders. At this head the roadmap's `Suggested.lean` declares nothing (its docstring explains why none of 4.2, 5.1 and 5.2 is statable) and elaborates with no warning at all. The description says instead that "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and that the build has "`sorry` as the only warning". It also says the supplier folders change by "new sections at the end of a layer … nothing else in those folders changes". But `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` gains three imports and, for §3.9, the theorem `TauCetiRoadmap.SchemeAndStackFoundations.Picard.lineBundleClass_pullback_surjective_of_flat_mono`. Finally, the opening sentence of the summary says the roadmap "proves finiteness of one primary part of Ш". It leaves out the two named hypotheses under which 5.2(c) proves it.

Text that would be right: "`Suggested.lean` states no declaration: none of the three headlines is statable at the pins (its docstring says why)"; "the targeted build succeeds with no warning"; add "and, for §3.9, one theorem with its imports in SchemeAndStackFoundations' `Suggested.lean`" to the sentence on supplier additions; and "it proves, given the strong property and Jacobian retracts, finiteness of one primary part of Ш".

## N01 — SchemeAndStackFoundations §§2.26–2.28 and 3.9 are also added, with other content, by other open pull requests; the second to merge renumbers its addition and its citations

§2.26 is also added by #7673, #7685, #7710, #8015, #8224 and #8268 (TwistedBundlesAndHermitianPencils §1.3 cites its own §2.26). §2.27 is also added by #7685 and #8268, §2.28 by #7685, and §3.9 by #8224 and #8268. Here the citations affected are those in 2.1, 2.3, 3.2, 3.4 and 4.1 and in NeronModelsAndSemistableAbelianVarieties §6.16.

## N02 — The theorem added to SchemeAndStackFoundations' `Suggested.lean` for §3.9 is named nowhere in that README

Every other declaration of that file is named in its README section, so a reader of §3.9 cannot find its formal form. Naming `lineBundleClass_pullback_surjective_of_flat_mono` in the sentence of §3.9 (not on a record line) would match the rest of that README.

## N03 — The new GaloisActionOnEtaleCohomology §2.7 lists SchemeAndStackFoundations §3.6 on its *Needs* line but uses it only in a comparison

The route of (b) does not use §3.6, which appears only in "this extends SchemeAndStackFoundations §3.6". A *Needs* line is read as a list of prerequisites, so dropping §3.6 from it (and keeping the remark) removes an edge that nothing uses.

## Verified sound

**Adversarial table.**

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Conventions, `M[ℓ^∞]` | `ℤ/12`, `ℓ = 6, 1, 0` | Mathlib's definition at the pin is "killed by some power `ℓ^k`": `36 ≡ 0`, so `M[6^∞] = M = ℤ/4 ⊕ ℤ/3`; `M[1^∞] = 0`; `M[0^∞] = M` (k = 1) | holds | none |
| Conventions, direction check | `η : Spec K → ℙ¹_k` | `Γ(ℙ¹, 𝔾_m) = k^×` against `Γ(η_*𝔾_m) = K^× ∋ t`: not onto; stalks at `K^s` both `(K^s)^×` | holds | none |
| 1.1 | `ℙ¹/𝔽_4`; a place of degree 3 | `deg B = log₂ 4 = 2`; `t = 0`: `q_v = 4`, `deg v = 2`; degree-3 place: `q_v = 64`, `deg v = 6`, `2 ∣ 6` | holds | none |
| 1.2 | `A = 𝔾_m`, `A = 0`, `S = Spec k` | stalk over `v` is `(O^sh_v)^×`, not `κ(v)^{s×}` (misses `1 + 𝔪`); `Ш(𝔾_m) ⊆ H¹(K, 𝔾_m) = Pic K = 0` | holds | none |
| 1.3 | `A = Spec K` (proper, geometrically integral) | `Ш = 0`, so every `ℓ ≠ p` works; same value as the Check of DivisorClassesOnSurfacesOverFiniteFields §10.7 | holds | none |
| 2.1 | `F = 𝔾_(m,B)`; `F = η_*𝔾_m`; `B = ℙ¹` | `nis(𝔾_m) = Pic B ≠ 0` against `Ш(𝔾_m) = 0`, so (d) needs the identification; `H¹(B, η_*𝔾_m) ↪ 0`, matching `Pic B = coker(K^× → ⊕ℤ)` | holds | none |
| 2.1(a) | Mathlib `Algebra.FormallySmooth.exists_kerProj_comp_eq_id` | needs `κ(v)` formally smooth over `𝔽_p` and `O_v ↠ κ(v)`; `Ô_v` is the completion at the kernel, so a section exists | holds | none |
| 2.2 | `F = (i_v)_*ℤ/n` over `𝔽_q`; `F = 0` | `H¹(X, F) = H¹(𝔽_(q_v), ℤ/n) = ℤ/n`, and pullback is the identity; a section's support is finite because étale maps are quasi-finite | holds | none |
| 2.3(b), (c) | `U = B`, `G = E₀ × ℙ¹`; `K′ = K^{1/p}` | `H¹(B, G) ≅ Ш = 0`, the Check of DivisorClassesOnSurfacesOverFiniteFields §4.2; `K′ ⊗ K_w` is reduced, since `O_w → Ô_w` is regular and `K_w/K` separable | holds | none |
| 3.1(a), (b) | `Spec κ(v) → B`; absolute Frobenius; nodal cubic | `O^sh`: `κ(v)^s` against a DVR; `p`-th powers miss `ϖ`; at the node, two minimal primes `y = ±x√(x+1)`, so the pullback is two fields | holds | none |
| 3.1(c), Check | `ℙ¹ × B → B`, `i` a closed point | `Pic ℙ¹_(O^sh) = ℤ` on both sides; stalks of `j⁻¹𝔾_(m,X)` are units of 2-dimensional local rings, against 1-dimensional ones on `X′` | holds | none |
| 3.2 | `f = id`; `ℙ¹_k`; real conic | `R(id) = 0`; edge `ℤ → ℤ` bijective, `H¹(k, R) = Hom(G_k, ℤ) = 0`; conic: `Pic X = ℤ·O(1)` (degree 2), `H⁰ = ℤ` (degree 1), image `2ℤ` | holds | none |
| 3.3 | `f = id`; `f` with a strictly local target | the test is the stalk map `G_x̄ → F_x̄`; `H⁰` over a strictly local scheme is the closed stalk | holds | none |
| 3.4 | `C₀ ×_k B` with a rational point | `f_*O = O_B` by normality; `Pic(X′) → Pic(Y′)` onto because `X′` is regular (restriction of divisors) | holds | none |
| 3.5 | `(C, 0, n)`; `(C, Jac C, 1)`; `σ : t ↦ t²` | `b∘a = 0 = n·x`; `b(L) = L − deg L·[c]`, so `b∘a = 1`; `deg` and `[c]` are fixed by `σ^*` | holds | none |
| 4.1 | `n = 0`; `n = 1` with `P = A_K`, `F = η_*A_K` | `gcd(0, ℓ) = ℓ`, so `ℓ = 1` and `Ш[1^∞] = 0`; `H¹(B, η_*A_K)[ℓ^∞] ⊇ Ш[ℓ^∞]` by 2.1(d) | holds | none |
| 4.1, route | finite-order `z`, its `ℓ`-component `z′` | `d(z − z′)` is `ℓ`-primary and of order prime to `ℓ`, so it is 0; `x ↦ z′` is injective because `n(x₁ − x₂) = 0` and `(n, ℓ) = 1` | holds | none |
| 4.2 (headline) | `E₀ × ℙ¹`, `A = E₀ ⊗ K`, `n = 1`; `ℓ = p` | `br X = Br E₀ = 0`, so `H¹(B, R(f)) = 0` and `Ш[ℓ^∞] = 0`, matching `Ш = 0`; for `ℓ = p` the route inverts nothing | holds | none |
| 5.1 (headline) | `∅`, `Spec k`, `ℙ²_k`; non-split quadric; `ℓ`-adic `H¹` | `br = 0` and `T_ℓ = 0`, so strong (TwistedBundlesAndHermitianPencils §4.2); quadric invariants `ℚ_ℓ(a+b)`, the hyperplane class; `H¹(1)` eigenvalue `α/q` has absolute value `q^(−1/2) ≠ 1` | holds | none |
| 5.2 (headline) | `n = 0`; `n = 6`, `p = 5`; `A = 0` | no prime with `gcd(0, ℓ) = 1`; `13 > 11` and `13 ∤ 30`; `(C, 0, 1)` is a witness, and every `ℓ ≠ p` works | holds | none |
| 5.3 | OAI26TCD pp. 62–63 | (i)–(vii) match the source: closed immersion into `J`, resolution of an excellent surface, Artin–Grothendieck, Mordell–Weil for `J/A` | holds | none |
| SchemeAndStackFoundations §2.26 | `f = id`; `ℙ¹_k`; real conic | `R¹id_* = 0`: `H¹ ↠ 0`, `0 ↪ H²`; `Pic ℙ¹ = ℤ ↠ ℤ` with kernel `H¹(k, 𝔾_m) = 0`; with no section the edge image is `2ℤ` | holds | none |
| SchemeAndStackFoundations §2.27 | `R` a field; `R = ℤ_p`, `𝔾_m`, `q = 0, 1` | identity; `Pic ℤ_p = 0 = H¹(𝔽_p, i⁻¹𝔾_m)`; `H⁰ = ℤ_p^×`, against `𝔽_p^×` for the wrong sheaf | holds | none |
| SchemeAndStackFoundations §2.28 | `Spec 𝔽_q`, `A = ℤ`, `d = 0`; `i_(v*)ℤ` on a curve | `H⁰ = ℤ` is not torsion (the bound is sharp); `H²(𝔽_q, ℤ) = ℚ/ℤ`; `H¹(X, i_*ℤ) = 0`, `H² = ℚ/ℤ` | holds | none |
| SchemeAndStackFoundations §3.9 (and Lean) | `Spec Frac O → Spec O`; quadric cone minus vertex | `0 → 0`; cone not factorial: `Pic X = 0`, `Pic U = Cl = ℤ/2`; elaborated type matches the README; `exact?` finds only itself | holds | none |
| NeronModelsAndSemistableAbelianVarieties §6.16 | `A = 0`; `A = 𝔾_m`; constant quadratic `ℤ/2` class | all `0`; `H¹(B, η_*𝔾_m) = 0`; the class is nonzero at `κ(v)` iff `[κ(v):k]` is odd, and the same over `K_v` | holds | none |
| GaloisActionOnEtaleCohomology §2.7 | `Spec k`, `ℤ/m`; `A = ℤ`; real conic | `0→ℤ/m→ℤ/m→ℤ/m→H¹→0` with zero middle map; `ℤ` fails (`H¹(k, ℤ) = 0`); conic: `ℤ → ℤ` is `×2`, cokernel `ℤ/2` | holds | none |
| MotivesAndAlgebraicCycles §7.28 | `Spec k`; `ℙ¹_k`; `E × E` ordinary | `0 = 0`, `Br k = 0`; `ℤ_ℓ c₁(O(1))`; geometric `H²(1)` has dimension 6, `ρ = 4`, eigenvalue-1 part has dimension 4 | holds | none |

**Supplier citations.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes (#8015 head) | yes | bases are good; places have coheight one and finite residue fields |
| 1.2 | SchemeAndStackFoundations §0.14 | yes | yes | `henselian_smooth_lifting` |
| 1.2 | SchemeAndStackFoundations §2.1 | yes | yes | pullback, higher direct images |
| 1.2 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` (Check) |
| 1.2 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_galois_comparison` |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes | yes | Ш over all places |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | restriction data; `Ш(A/K; R) = Ш(A/K)` |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFields §10.7 | yes | yes | conclusion of joint (b) |
| 2.1 | SchemeAndStackFoundations §2.1 | yes | yes | naturality of pullback |
| 2.1 | SchemeAndStackFoundations §2.27 | yes (this PR) | yes | henselian local rings, any coefficients |
| 2.1 | NeronModelsAndSemistableAbelianVarieties §6.16 | yes (this PR) | yes | covers curves over `𝔽_q` and `A` locally of finite presentation |
| 2.2 | SchemeAndStackFoundations §2.5 | yes | yes | `cohomology_filtered_colimits`; noetherian `X` is quasi-compact and quasi-separated |
| 2.2 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact` |
| 2.3 | SchemeAndStackFoundations §0.14 | yes | yes | |
| 2.3 | SchemeAndStackFoundations §0.31 | yes | yes | completion map of a G-ring is regular |
| 2.3 | SchemeAndStackFoundations §1.15 | yes | yes | torsors |
| 2.3 | SchemeAndStackFoundations §2.3 | yes | yes | torsors and `H¹` |
| 2.3 | SchemeAndStackFoundations §2.11 | yes | yes | |
| 2.3 | SchemeAndStackFoundations §2.27 | yes (this PR) | yes | |
| 2.3 | NeronModelsAndSemistableAbelianVarieties §6.16 | yes (this PR) | yes | applied to a window |
| 2.3 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | (b): `H¹(F_q, H) = 1` for smooth connected `H`, affineness not asked |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes | yes | Check only |
| 3.1 | SchemeAndStackFoundations §2.1 | yes | yes | `higherDirectImage_iso_sheafify` |
| 3.1 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_cohomology_limits` |
| 3.2 | SchemeAndStackFoundations §2.1 | yes | yes | |
| 3.2 | SchemeAndStackFoundations §2.2 | yes | yes | Leray with edge maps |
| 3.2 | SchemeAndStackFoundations §2.11 | yes | yes | `hilbert90` |
| 3.2 | SchemeAndStackFoundations §2.26 | yes (this PR) | yes | split low-degree sequence |
| 3.4 | AlgebraicModuliForArithmeticGeometry §7.2 | yes | yes | `universal_functions` |
| 3.4 | PurityForFlatCohomology §7.4 | yes | yes | |
| 3.4 | SchemeAndStackFoundations §3.9 | yes (this PR) | yes | `Y′` noetherian, `X′` locally noetherian |
| 3.5 | SchemeAndStackFoundations §2.15 | yes | yes | |
| 3.5 | JacobianChallenge §D.8 | yes | yes | Check only |
| 4.1 | SchemeAndStackFoundations §2.1 | yes | yes | |
| 4.1 | SchemeAndStackFoundations §2.15 | yes | yes | Galois cohomology of `κ(v)` |
| 4.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | yes | yes | (a): regular model with a section |
| 4.2 | JacobianChallenge §D.8 | yes | yes | field base change represents degree-zero classes |
| 5.1 | TwistedBundlesAndHermitianPencils §4.2 | yes (#7673 head) | yes | strong at `ℓ`; empty, `Spec k` and curves are strong |
| 5.1 | TwistedBundlesAndHermitianPencils §5.3 | yes | yes | (a) for every smooth projective `X₀` |
| 5.1 | DeligneWeightsAndPurity §4.3 | yes | yes | weight `i`, componentwise |
| 5.1 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness for proper over a separably closed field |
| 5.1 | GaloisActionOnEtaleCohomology §2.7 | yes (this PR) | yes | (a) with `A = μ_(ℓⁿ)` |
| 5.1 | MotivesAndAlgebraicCycles §7.28 | yes (this PR) | yes | `Y` proper over a finite field |
| 5.2 | DivisorClassesOnSurfacesOverFiniteFields §5.1 | yes | yes | `Y` a smooth projective surface over `𝔽_q` |
| 5.2 | TwistedBundlesAndHermitianPencils §4.2 | yes | yes | |
| NM §6.16 | NeronModelsAndSemistableAbelianVarieties §6.4b (own) | yes | yes | comparison only |
| NM §6.16 | SchemeAndStackFoundations §§0.13–0.15 | yes | yes | henselization, Elkik, Popescu |
| NM §6.16 | SchemeAndStackFoundations §0.31 | yes | yes | |
| NM §6.16 | SchemeAndStackFoundations §2.2 | yes | yes | five-term sequence |
| NM §6.16 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_cohomology_limits` |
| NM §6.16 | SchemeAndStackFoundations §2.27 | yes (this PR) | yes | |
| GAEC §2.7 | GaloisActionOnEtaleCohomology §§2.2, 2.5 (own) | yes | yes | discreteness for `D⁺`; Hochschild–Serre for qcqs `X/k` |
| GAEC §2.7 | SchemeAndStackFoundations §2.5 | yes | yes | |
| GAEC §2.7 | SchemeAndStackFoundations §2.11 | yes | yes | |
| GAEC §2.7 | SchemeAndStackFoundations §3.6 | yes | used only in a remark | N03 |
| MAC §7.28 | SchemeAndStackFoundations §2.11 | yes | yes | Kummer sequence for `ℓ` invertible |
| MAC §7.28 | SchemeAndStackFoundations §2.15 | yes | yes | Hochschild–Serre |
| MAC §7.28 | EtaleCohomologyFoundations §F.3 | yes | yes | |

- Source locators checked against the text: 27 in the README (OAI26lib 15, by file and declaration in the cached Lean files; OAI26TCD §13.1, Lemma 13.1 on p. 62, Proposition 13.2 on pp. 62–63; MilneADT I Remark 3.10 on p. 47, II Lemma 5.5 and (5.5.1) on pp. 201–202, III Proposition 9.2 on pp. 295–296; Stacks 03Q9, 03QO, 0DV3, 09ZH, 09ZI; TAT66 Theorem 3.1 on p. 424 and the remark on p. 425). Also the OAI library's eleven class inputs of `MinSha.functionBSD` and the five inputs of `SurfaceBr`.
- Library declarations: 46 names cited in the README and the docstring. 30 were elaborated with `#check` at the pin; 16 (in Tau Ceti modules not yet built, and `TauCeti.Place.Completion` in FieldTheory/FunctionField/Place/Completion/Basic.lean) were read at their source (namespace and statement). Mathlib's `AddCommGroup.primaryComponent` is "killed by some `p^k`" for every natural `p`.
- Cross-roadmap citations resolved: 60 rows above, on main, at the heads of #8015 (6ef3960), #7673 (2c3f882) and #8589 (6b03e1e), and in this PR's supplier additions. The comment-only citations of ResolutionInPositiveCharacteristic §§8.1, 9.2(c), 9.3(b) were read at #7690 and of DivisorClassesOnSurfacesOverFiniteFieldsPartII §§3.8(a), 3.9 at #8589.
- Automatic checks: the worker's checks all passed. Dependency check: `depcheck: 125 roadmaps, 600 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9b8bfb474af4`. `lake env lean` on `Suggested.lean`: exit 0, no output (no declarations). `lake env lean` on SchemeAndStackFoundations' `Suggested.lean`: exit 0, 67 `sorry` warnings and no error, and the new §3.9 theorem's elaborated type matches its README statement.
- Downstream use: the minimal finiteness statement at `p` given Strong(p) and JR (5.2(c); the conclusion of DivisorClassesOnSurfacesOverFiniteFields §10.7(b)), 9 clauses: `p` prime → Mathlib; base `B` over `k` → 1.1, DivisorClassesOnSurfacesOverFiniteFields §10.4; `K` and places → 1.1; abelian variety → Tau Ceti `AbelianVariety`, JacobianChallenge §E.2; `A_K`, `res_v`, `K_v` → 1.2, 1.1(b), `Sheaf.H`, `Sheaf.H.pullback`; `Ш[ℓ^∞]` finite → 1.2, `AddCommGroup.primaryComponent`; `∃ ℓ ≠ p` → 5.2(b); Strong(p) → Conventions, TwistedBundlesAndHermitianPencils §4.2; JR(K) → Conventions, 3.5(b). The comparison with `Ш(A/K; R)` is 1.2(e). Not statable at the pins (the sheaf `A_K` and the maps `A_K → A_(K_v)` are missing), as the docstring says.
- Downstream use: the `ℓ`-primary implication 4.2(a), 9 clauses: `B` → 1.1; `A` → Conventions (`GrpObj`, `IsCommMonObj`); `C` → Tau Ceti `IsProjective`, Mathlib `Smooth`, `GeometricallyConnected`; `f` proper, flat, `X` regular, generic fibre `C` → Mathlib `IsProper`, `Flat`, regular stalks, cartesian square with `η` (1.1(a)); `R(g)` → SchemeAndStackFoundations §2.1, `sheafHigherDirectImage`, `GmEtale`; `a`, `b`, `b∘a = n` → morphisms of sheaves; `(ℓ, n) = 1` → Mathlib; `H²(X, 𝔾_m)[ℓ^∞]` → `Sheaf.H`, `primaryComponent`; `Ш(A/K)[ℓ^∞]` → 1.2. Not statable at the pins (`A_K`), as the docstring says.
- Filed text: 10 sections compared (§§1–10 of board issue 41545, with its notation, class paragraphs and seven additions); departures: none. §§9(a), 9(c) and the minimal statement are carried given Strong(p) (and JR), which reads the filed "given its classes": the strong statement is a class input of the filed route of §9(c). The filed MAC §7.2 addition (ii) is 4.2 here, because as an addition to a roadmap on main its route through Layers 2–4 would cite a later roadmap. The filed model through ResolutionInPositiveCharacteristic and (R₀) is recorded as the library's route, and 5.2(a) takes its model from DivisorClassesOnSurfacesOverFiniteFields §5.1(a).
- Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencils, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencilsPartIII, PurityForFlatCohomology, SchemeAndStackFoundations and TateShafarevichFiniteness. What is shared, and its owner:
  - Jacobian retracts: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8(a); a named hypothesis here.
  - `Br ≅ Ш(J)`: DivisorClassesOnSurfacesOverFiniteFields §5.1(b); here only the `ℓ`-primary embedding, a different statement.
  - The strong property and Tate in codimension one: TwistedBundlesAndHermitianPencils §§4.2 and 5.3.
  - Finiteness of all of `Br`: DivisorClassesOnSurfacesOverFiniteFields §2.2.
  - TwistedBundlesAndHermitianPencils' SchemeAndStackFoundations §2.26 (#7673) contains the first two conclusions of the new MotivesAndAlgebraicCycles §7.28. That addition, to a roadmap on main, cannot cite it while #7673 is open.

Source independence: 32 passages compared with 5 sources (the 27 locators, plus 2.1, 3.2, 3.5 and 4.1 against the docstrings of their OAI26lib files, and 5.3 against OAI26TCD pp. 62–63); none shared. Largest share: OAI26lib, 15 of 27 locators. Contents compared with OAI26lib's FunctionFieldBSD folders: independent. The layer order is the one the *Needs* lines force (2.1 → 1.2, 3.2 → 3.1, 3.4 → 3.1–3.3, 4.1 → 2.1–2.2, 4.2 → 3.4–3.5 and 4.1, 5.2 → 4.2 and 5.1).

Research link: Layers 2–4 give the ℓ-primary, sheaf-level half of the Artin–Tate comparison of the Brauer group of a fibred surface with Ш of the Jacobian (Tate, Séminaire Bourbaki 306, 1966, Theorem 3.1). 5.2 is the input that OAI26TCD (2026), Proposition 13.2, and its formal library use for finiteness of Ш over global function fields. This rests on the README and on TAT66 §3 and OAI26TCD §13.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and fit. Headlines 4.2, 5.1, 5.2, the strong property and Jacobian witnesses are carried by OAI26lib FunctionFieldBSD and OAI26TCD §13.1. Field: arithmetic geometry. No source author matches the pull request's author. Fit: BSD over function fields (Tate, Séminaire Bourbaki 306, 1966).

## Not verifiable

- OAI26lib TateShafarevich/Approx.lean, Cont.lean and HenselCompare.lean, named in the remark of 2.1 on the library's own route: they are not in the sources cache (the service does not fetch `.lean` URLs), so those three file names were not checked.

## Source issues

- none

## For the human reviewers

- 5.1, 5.2 and the minimal statement are stated given Strong(p) (TwistedBundlesAndHermitianPencils §4.2) and JR. The formal library closes both by its own terms (OAI26lib Assembly/BirchSwinnertonDyer.lean, `MinSha.functionBSD`). The roadmap does not claim the library's proof of the strong statement.
