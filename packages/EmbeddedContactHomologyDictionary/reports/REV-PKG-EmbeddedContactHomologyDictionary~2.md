<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34959#issuecomment-7729242923 -->
Review (claude) of 5f478ea

Verdict: accepted

**Source independence:** 28 passages compared with 9 sources, none shared (one standard definition noted, N03); largest share Hut09, 67 of 255 source citations; contents compared with Hut09: independent.

**Research link:** the vocabulary in which Colin–Ghiggini–Honda (2012) state the equivalence of Heegaard Floer homology and ECH through open books, and Cristofaro-Gardiner–Humilière–Seyfaddini (2020) prove the simplicity conjecture with PFH spectral invariants; also Hutchings's ECH capacities (2013 notes). Rests on the README's Downstream consumers and on CGH1, CGHS and HutLN as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: all four findings and all five lesser remarks of the first round are repaired, the repaired passages survive recomputation, every sampled locator was found in the text, and the one Lean statement elaborates with `sorry` as its only warning and is not padding. No finding remains. There are three small corrections (an unstated step in 8.2, a reason in the Lean docstring that the pinned library contradicts, and a pinned declaration that 1.4 and 5.3 should name) and three format notes, none blocking.

## Repairs of the first round, one by one

- **F01 (pairing `Q_τ(Z, Z′)` for crossing links): repaired.** 3.2 now reads "Assume that any component of `α` and any component of `α′` are equal or disjoint, and likewise for `β` and `β′`. This holds for orbit sets, since distinct embedded Reeb orbits are disjoint, and for `α′ = α`, `β′ = β`", the closing paragraph says the proofs hold "under the hypothesis above", and a Check *Crossing components* carries the local model. I recomputed it (table below). Every use in the roadmap (`Q_τ(Z)`, the twisted grading over `(α, ρ)`, (2.10) for orbit sets) has `α′ = α`, `β′ = β` or orbit sets.
- **F02 (CGH1's tameness): repaired.** 1.5 now says CGH1, Definition 3.2.1 "asks for invariance, `J ∂_s = R_ς`, `J ξ_ς = ξ_ς` and tameness by `ds ∧ dt + ω`" and asks to "prove that the first three variants agree, that CGH1's implies them and agrees with them for `ς = 0`". CGH1 line 653–658 says exactly this. The new bullet and Check were recomputed.
- **F03 (`[ω]` and `∫_Z ω` unowned): repaired, by a different route than suggested, and the route is sound.** 1.4 has a target *Integrals of closed 2-forms*, resting on DifferentialGeometry §§8.3–8.4 and five pinned declarations; the Conventions, 5.3, 7.2 and 8.2 cite it. The reason given for not using DeRhamCohomologyAndDuality Layer 3 holds: the pinned relative smoothing (`TauCeti/Geometry/Manifold/SmoothSingular/Relative.lean`) is for an open subset `U`, and a link is not open.
- **F04 (two statements of SymplecticFieldTheory §1.3 re-proved): repaired.** 4.1 now says "two statements of SymplecticFieldTheory §1.3 apply to these curves; they are cited, not proved here", with a *Contact case* target identifying its curves with the punctured maps of §1.2 for a nondegenerate contact form; 5.1, 5.2 and 6.1 cite §1.3.
- **C01: repaired.** `TopPair.singularHomologyFunctor` in the `*Needs:*` of 1.4 and in the contracts; it resolves at the pin.
- **C02: repaired.** The first bullet of 1.2 names the three Tau Ceti theorems and ends "what is proved here is the passage to the orbit".
- **C03: repaired.** 2.3: "A `τ`-representative is one whose projection to `Y` is an immersion near `∂S` and whose end braids are `τ`-trivial parallel strands in distinct rays", which is Hut02, Definition 2.3 (Hut02 lines 380–387).
- **N01, N02: repaired.** 3.2 cites "Hut09, after Definition 2.12; Hut02 §2.4" for symmetry (Hut09 lines 442–443, Hut02 line 396); the Not-treated list says "a planned roadmap".

The repaired patterns were looked for elsewhere. Crossing components: 1.4 allows `α` and `β` to cross (an orbit set and a reference cycle off the orbits); its statements survive, because `|α| ∪ |β|` is then a graph with `H₂ = 0` and a smooth simplex into it has rank at most one, and the two links sit at opposite ends in 2.3 and 3.2. A condition attributed to a source that states another: HT07, Definition 1.1 and HS06, Definitions 11.6–11.8 were reread against 1.5 and 5.1 and agree. Unowned prerequisites: see C03 and N02.

## C01 — The action inequality of 8.2 uses, without saying so, that the `ω`-area of a current is the integral of its class

In 8.2 the bullet "The differential does not increase the action" (line 1330) writes `A(β, Z′) = A(α, Z) − ∫_C ω ≤ A(α, Z)`, "by the positivity of 4.1". Additivity in 1.4 gives `A(α, Z) − A(β, Z′) = ∫_{[C]} ω`, the integral of 1.4 over a smooth chain in `Y` representing the class `[C]`; the positivity of 4.1 is about the pointwise density of `u*ω` on the punctured curve. An implementer needs the identity between the two, `∫_C u*ω = ∫_{[C]} ω`, which rests on the convergence of the ends (4.1) and on the passage `[0, ∞) ≅ [0, 1)` that defines `[u]`. In the contact case SymplecticFieldTheory §1.3's end Stokes formula does this job; for `(dt, ω_φ)` nothing is cited. One sentence in that bullet saying that this identity is part of what is proved (or a bullet for it in 4.1, where `[u]` is defined) would close it. CGHS §3.3 writes `∫_C ω_φ` directly (CGHS line 1239), so the source does not help.

## C02 — The Lean docstring says Tau Ceti's Poincaré duality is only a bijectivity statement; the pin has the isomorphism as a definition

The module docstring of `Suggested.lean` (third bullet, on 5.3) says the Poincaré-dual half of `c₁(V) + 2 PD(Γ)` "has no carrier at the pins: Tau Ceti's Poincaré duality is the bijectivity of capping with a fundamental class". The file that proves that bijectivity, `TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/CupPairing.lean`, also defines `TauCeti.HomologicalOrientation.poincareDualEquiv`, the linear equivalence `Hᵖ(M; ℤ) ≃ H_q(M; ℤ)`, and `toHomologicalOrientation` of a smooth orientation (`TauCeti/AlgebraicTopology/Singular/LocalHomology/Orientation/Smooth.lean`) gives the homological orientation it needs. So `PD(Γ)` has a carrier, the inverse of that equivalence.

What still stands in the way of the fibre value, from the signatures I read: three presentations of the same groups. The Euler class of `V` is valued in `ULift ℤ` (`evalFundamentalClass_mk_eulerClass_verticalOrientation`), `poincareDualEquiv` uses `𝟙_ (ModuleCat ℤ)` for chains and values, and the degree of `Γ` as the period of `dt` (`TauCeti.SmoothMappingTorus.timePeriodHom`) lives on `((singularChains ℤ).obj _).homology 1`. I did not elaborate a statement across the three. That is a truthful reason for not writing the statement, and the full monotonicity headline needs the ECH index in any case. Please replace the sentence by this reason and name `poincareDualEquiv`. The `*Needs:*` of 1.4, which cites AlgebraicTopology §6.4 for `A · Γ = ⟨PD(Γ), A⟩`, could name the declaration too.

## C03 — The period of a closed form on integral homology is already a Tau Ceti declaration, and 1.4 and 5.3 do not name it

The case `α = β = ∅` of the new target of 1.4, and the pairing `⟨[ω_φ], ·⟩` on `H₂(Y_φ)` that 5.3 uses for monotonicity and for the Novikov height, is `TauCeti.closedFormHomologyPeriod` (`TauCeti/Geometry/Manifold/SmoothSingular/Period.lean`): the period of a closed smooth real form on `H_p(M; ℤ)`, equal to the integral on the class of a smooth cycle (`closedFormHomologyPeriod_homologyMap_ι_homologyπ`) and zero on exact forms (`closedFormHomologyPeriod_eq_zero_of_mem_exactForms`). The README reaches the same pairing through `TauCeti.deRhamHom` and real coefficients, which is correct but leaves a reader to rebuild the integral-homology version. The relative statement of 1.4 is new and stays; name this declaration in the `*Needs:*` of 1.4 and 5.3 and in the Tau Ceti contracts as the absolute case.

## N01 — In 7.1 the values `CZ(e^k) = ±1` for every `k` are the convention of CGH0, Definition 4.3.1; Proposition 4.1.2(3), cited beside it, gives them for the perturbed orbits only for iterates of action below `L`. "for iterates of action below `L`" after the first citation would keep the two apart.

## N02 — The `*Needs:*` of 3.4 lists 1.5 and 3.3 only, while its closed-class formula uses `⟨c₁(TX), C⟩` and `C · C` on a four-manifold: CharacteristicClasses §2.2 and AlgebraicTopology §6.4 (closed and compact-with-boundary duality), which reach it only through 3.1 and 3.2.

## N03 — The definition of an orbit set in 1.3 is, word for word up to layout, the sentence of Hut09, Definition 2.4 (about twenty words; Hut02 and HutLN use the same sentence). It is the standard definition and the mathematics leaves little room, so I do not count it as shared; the equivalent form the README gives next ("a finitely supported function from embedded orbits to `ℕ`") would serve as the primary wording if the author prefers.

## Verified sound

**Elaboration.** `lake env lean` on `packages/EmbeddedContactHomologyDictionary/Suggested.lean`: exit 0, one warning, `declaration uses sorry` at line 70. No `set_option`, no definitions, no sorry'd data, three `TauCeti.*` imports, one theorem. `#check @isStableHamiltonian_timeForm_fiberForm` on a copy: the elaborated type keeps `[IsManifold I ∞ M] [T2Space M] [LocallyCompactSpace M]`, `φ`, `hσ` and `σ.IsSymplectic`, as README 1.1 states; nothing was lost.

**One-tactic probe (every sorried theorem: 1).** `simp`, `rfl`, `infer_instance`, `aesop`, `constructor <;> simp_all`, `exact ⟨by simp, by simp⟩` and `exact isMIntegralCurve_flow _ _` all fail. No Tau Ceti file states `IsStableHamiltonian` for the time and fibre forms (the six files that mention the predicate are under `Geometry/Contact/`). Not padding.

**Headline theorems (4).** Mapping tori are stable Hamiltonian: stated. The ECH index, the ellipsoid and monotonicity are named in the docstring as not statable. I checked the reasons at the pin: `TauCeti.cylinderClutchingNumber` (`Geometry/Symplectic/Manifold/ConleyZehnder/RelativeChern.lean`) is the relative Chern number of a cylinder with frames at its two ends, not of a surface with boundary on orbits; `TauCeti.OrientedPDCode.writhe` is that of a planar diagram; the reason given for the Poincaré dual is inaccurate (C02), without changing that the headline needs the ECH index.

**Library names.** 69 dotted names of the README resolved by `#check` in one file against the pin, with no error; five more (`TauCeti.chainIntegral`, `TauCeti.SmoothSimplex.integral_mextDeriv`, `TauCeti.smoothSingularHomologyIso`, `TauCeti.deRhamHom`, `TauCeti.singularKronecker_deRhamHom_mk_apply`), whose modules have no object file here, were read in `Geometry/Manifold/SmoothSingular/{Chains,Stokes,Smoothing,SingularCohomology}.lean`: all are in `namespace TauCeti`, `deRhamHom` and its period theorem under `[T2Space M] [SigmaCompactSpace M] [IsManifold I ∞ M] [FiniteDimensional ℝ E]`, as the contracts say. The only backticked name of the roadmap's own is the Lean theorem, and it is declared.

**Adversarial table** (changed passages, sampled targets, headlines).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.2 hypothesis, Check *Crossing components* | sheets `(t, u, 0, t c(t))` and `(t, 0, u′, 0)`; `c ≡ 1`, `c = t − 1` | common points need `u = u′ = 0`, `t c(t) = 0`: `t = 0` only, resp. also `t = 1`; tangents `(0;1,0,0), (1;0,0,1), (0;0,1,0), (1;0,0,0)` have determinant `±1`; counts `0` and `±1`, linking term `0` | Check true; hypothesis excludes it | none |
| 3.2 uses of the pairing | `Q_τ(Z)`; twisted grading; `Q(Z + A)` | `α′ = α`, `β′ = β` in each; `Q(Z+A, Z+A) − Q(Z, Z+A) = A·Γ` and `Q(Z, Z+A) − Q(Z, Z) = A·Γ`, total `2A·Γ` | covered | none |
| 1.5 CGH1's variant | `w ∈ ξ_ς`; `ς = 0`, `v = a∂_s + bR₀ + w` | `ds(w) = ds(Jw) = 0`; `(ds∧dt)(v, Jv) = a·a/C + b·b/C` | true | none |
| 1.5 Check, CGH1 stronger | `α = c dt + b e¹`, `v = (b/2)R + w₁`, `Jv = −(b/2)∂_s + μw₂` | `dt(v) = b/(2c) − b/c = −b/(2c)`; `(ds∧dt)(v, Jv) = −b²/(4c)`; `ω = μ`; `(ds∧α)(v, Jv) = b²/4`; at `c = b = 1`, `μ = 1/8`: `−1/8`, `3/8` | true | none |
| 1.5 Check, `J` not preserving `ξ` | `Je₁ = e₂ + εR`, `Je₂ = −e₁ + ε∂_s` | `J²e₁ = −e₁`, `J²e₂ = −e₂`; form `a² + εax + x² + b² − εby + y²`, definite iff `|ε| < 2` | true for `|ε| < 1` | none |
| 1.4 integrals: existence | `[α] = [β]` | the smooth 1-cycle bounds a smooth 2-chain by injectivity of smoothing on `H₁`; other classes differ by smooth 2-cycles (surjectivity on `H₂`) | true | none |
| 1.4 integrals: independence | two chains, same boundary | difference a cycle, zero in `H₂(Y, L)`, `H₂(L) = 0` so zero in `H₂(Y)`, a smooth boundary, `∫ dω = 0`; change of fundamental cycle: rank `≤ 1`, pullback of a 2-form is `0` | true, also when `α`, `β` cross | none |
| 1.4 Checks | `S¹ × S²`, `γ₊`, `σ` of area `A`; `ω = dλ` | `∫_{k[S²]} σ = kA`; `∫_{γ₊}λ − ∫_{γ₊}λ = 0` | true | C03 |
| 4.1 contact case | SymplecticFieldTheory Conventions with `n = 2` | closed `Y³`, every covered orbit nondegenerate, `Ĵ∂_s = R`, `Ĵ|ξ` compatible with `dλ`: the admissible `J` of 1.5; fibres `{(s,t)} × S²` for `(dt, σ)` are closed and nonconstant | hypotheses match; Check a true negative control | none |
| 1.1 mapping tori (headline, Lean) | `(dt, σ_v)`; degenerate `σ = fσ₀` | `dt(T) = 1`, `ι_Tσ_v = 0`; at a zero of `f` the form vanishes on the 2-plane `Ker dt` | true | none |
| 1.1 Check, CGH1 interpolation | `α = f dt + β_t` | `ι_{∂_t}dα = −d_S f + ∂_tβ`; with `∂_tβ = d_S f`: `dα₁ = d_Sβ` | true (source prints the other sign) | none |
| 1.2 | `diag(2, ½)`, `diag(−2, −½)`, rotation `2π/5`; `S³` | `det(1−P) = −½, 9/2, 1.382`; `λ₀(R) = 1`, period `π`, and `E(π, π)` is the unit ball | true | none |
| 1.3 | `∂E(1, √2)`, `L = 3`; `h·h` | actions `0, 1, 1.414, 2, 2.414, 2.828`, `γ₁³` at `3`; one positive hyperbolic orbit in `h²` against `ε(h)² = 1` | true | N03 |
| 1.4 torsor | `α = β`; `S³`; `γ₊` against `∅` | `H₂(Y, α, α) ≅ H₂(Y)`; one class; `[γ₊]·[S²] = 1 ≠ 0`, empty | true | none |
| 2.1 | `θ = 1/√2`; `τ′ − τ = 1`; `m = 2` | `1, 3, 5, 5`; `θ′ = −0.293`, `CZ = −1, −1`; `μ = 4, −2`, difference `6 = m² + m`; parity `+1, −1, +1` | true | none |
| 2.2 | (2.7)–(2.9) with `m = 2` | full twist `2 = 0 + 0 + 2ℓ`, `ℓ = 1`; `2 − m(m−1) = 0` in `τ′` | true | none |
| 2.3 | trivial cylinder; band `ε(1 − s²)v` | projection of rank 1; `∂_s ↦ ∓2εv ≠ 0` at `s = ±1` | definition separates them | none |
| 3.1 | `τ′` on `γ₁`, `m = 1` | `c_{τ′} = 1 − (τ − τ′) = 2` | true | none |
| 3.3 independence, ellipsoid (headlines) | unit change, multiplicity `m`; `∂E(1, √2)` | `m + m² − (m² + m) = 0`; `2, 4, 6, 8, 10, 12` for `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³` (floors `0; 1; 0,1; 0,1; 1,2; 0,1,2`); in `τ′`: `2 + 1 − 1 = 2` | true | none |
| 3.3 twisted grading Check | rotation of `S²`, `d = 1` | rotation numbers `θ`, `−θ` in the constant frames: `CZ = 1, −1`; `c = Q = 0`; `I = 1, −1`, difference `2` | true | none |
| 3.4 | line in `ℂP²`, exceptional sphere | `3 + 1 = 4`, `1 − 1 = 0`; adjunction `3 = 2 + 1`, `1 = 2 − 1` | true | N02 |
| 4.2 | plane over `γ₁` with `ℝ × γ₂` | `8 − 4 = 4 = 2 + 2·1` | true | none |
| 5.1 | parity of a differential term; `G = H₂(Y)` | `I = 1` forces `ε(β) = −ε(α)`; `H₂(Y, α, ρ)/H₂(Y)` is a point | true | none |
| 5.3 fibre value, monotonicity (headline) | `S²`, `T²`, genus 2 with `d = 1`; `T³`, `Γ = d[S¹ × pt]` | `2 + 2d`, `2d`, `0`; `ν = A/(2d)`; `∫_Z − ∫_{Z′} = ν(I(Z) − I(Z′)) = 0` | true | C03 |
| 5.3 Check, shear of `T²` | `φ = (x + f(y), y)`, `f(y₀) = 0`, `f(y₁) = 1` | under the isotopy `x + s f(y)` the two fixed loops differ by `(1, 0)`; trace of the perturbed map `2 ∓ εf′g″` | true | none |
| 6.2 | model `Uζ_k = ζ_{k−1}`; base-point map | cycles `𝔽₂ζ₀ ⊕ ECC`, boundaries `0 ⊕ ECC`; `D(a, 0) = (∂a, Ua)`; second components `U_{z′}a + ∂Ka` against `U_za + K∂a` | true | none |
| 7.1 | `v₁′ = cv₁ + ev₂`, `v₂′ = fv₂`; `v = cv₁ + ev₂` | `Pv₁′ = v₁′ + (ac/f)v₂′`; `ω(v, Pv) = ac²ω(v₁, v₂)` | true | N01 |
| 7.2 perturbed structure, flux | `R′ = R₀ + λX`; `ζ′ = ζ + ∂D` | `λ(df − df(R₀)α₀) + λdf(R₀)α₀ − λdf + λ²df(X)α₀`, and `df(X) = ω(X, X) = 0`; `∫_D ω − ∫_{h(D)} ω = 0` as `h*ω = ω` | true | none |
| 8.1 | `η = [∅]`; `U^{k+1}η = [∅]` | `c₀ = inf(0, ∞) = 0`; then `U^k(Uη) = [∅]` in the same `ECH^L` | true | none |
| 8.2 | `Z ↦ Z + [S²]`; classes of equal index | action `+A`, grading `+(2 + 2d)`; differ by `ker c(Γ)`, where `[ω_φ] = νc(Γ)` vanishes | true | C01 |

**Sources: sampled locators, all read in the texts.** 1.2: Hut09 §2.2 (lines 250–267); Hut02 §1.2 (76–89); HutLN, Example 1.8 (349–358). 1.3: Hut09, Definition 2.4; Hut02, Definition 1.1 (97–103); HS06, Definition 11.6 (3339); HutLN §1.4 item 3 with (1.15). 1.4: Hut09, Definition 2.5 and §3.3 (579–583, transversal links and framings). 2.1: Hut09 (2.1)–(2.4), footnote 5, Notation 2.13, (2.12); Hut02 (7) (353). 2.2: Hut09, Definitions 2.7–2.10, (2.7)–(2.9). 2.3: Hut09, Definition 2.11; Hut02 §3.1 and Definition 2.3. 3.1: Hut09, Definition 2.6, (2.5), (2.6); Hut02 §3.3 (534–543). 3.2: Hut09, Definition 2.12, (2.10), (2.11); Hut02, Lemma 2.5, Proposition 3.1(b) with (13). 3.3: Hut09, Definitions 2.14–2.15, Remark 2.16; HutLN, Definition 3.5, (3.6), (3.7), Remarks 3.9, (3.12), (3.13), Exercises 3.10–3.11; Hut02, Proposition 1.6; CGHS (22)–(24). 3.4: Hut09, Definitions 4.1–4.3, §4.2, Examples 4.8 and 4.10 with (4.2). 4.2: HutLN §3.1, Proposition 3.7; CGH1 §3.2 (connectors, line 675); CGHS (23); Hut09 (1.2). 5.1: HutLN §3.5, (1.15), Lemma 5.10, Theorem 1.6; HT07, Theorem 7.20 (3535) and Definition 1.1; HS06, Definitions 11.7–11.8 and (107) (3341–3357); Hut09 footnote 3. 6.2: CGH3 §6.1, Lemma 6.1.6. 7.1: CGH0 §4.1, Definition 4.1.1, (P1)–(P4), Proposition 4.1.2(3), Definition 4.3.1, Remark 4.3.2. 8.2: CGHS §3.3, (25), observations 1–2, the remark on the reference cycle; Remark 3.10 located (line 1756). Also HutLN §1.5 (the ECH spectrum, as 8.1 states it), §1.4 item 2 (the overtwisted example of 6.1), §3.8 with (3.15); CGH1 §3.1, Definition 3.2.1, §3.3. No locator was flagged as unverified by the author. All twelve cited works are in the manifest, each certified from arXiv.

**Supplier citations of the sections the repairs changed.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.4, 5.3, 7.2 | DifferentialGeometry §8.4 | yes (main, Layer 8, item 8.4) | yes | chain integral, Stokes for a simplex and for chains, de Rham homomorphism `H^k_dR(M) → H^k(M; ℝ)` under 8.3's hypotheses |
| 1.4, 7.2 | DifferentialGeometry §8.3 | yes (main, item 8.3) | yes | smoothing theorem for `[IsManifold I ∞ M] [T2Space M] [SigmaCompactSpace M] [FiniteDimensional ℝ E]`, any model with corners |
| 1.4 | AlgebraicTopology §2.1, §6.4 | yes (main) | yes | relative chains of pairs; closed-manifold duality by cap with a fundamental class |
| 4.1 | SymplecticFieldTheory §1.2 | yes (main) | yes | punctured maps into symplectizations with orbit and marker data |
| 4.1, 5.1, 5.2, 6.1 | SymplecticFieldTheory §1.3 | yes (main) | yes | "positivity, the end Stokes formula, action bounds, and the exclusion of nonconstant closed components in the exact case", under its Conventions (closed `Y^{2n−1}`, `n ≥ 2`, nondegenerate) |
| 4.1 | HeegaardFloer §4.6b, §4.6e | yes (main) | yes | unchanged from round 1 |
| 5.3 | MorseNovikov §1.1; AlgebraicTopology §5.2, §6.4 | yes (main) | yes | unchanged from round 1 |
| 1.1 | ContactGeometry Layer 2 | yes (main, under `TauCetiRoadmap/SymplecticGeometry/ContactGeometry/`) | yes | the Reeb field `TauCeti.SmoothForm.reebVectorField` as the unique field with `α(R) = 1` and `ι_R dα = 0`, smooth and transverse to `ξ`; this is the normalization 1.1 uses |
| 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes (main, "Bundles over the circle") | yes | the monodromy of `TauCeti.SmoothMappingTorus φ` along the positive loop is `[φ]` (and `[φ⁻¹]` for `TauCeti.MappingTorus φ`), pinned there by `flow φ 1 (mk φ t x) = mk φ t (φ x)`; the return map of 1.2 is `φ` under the same identification |
| 1.5 | ContactGeometry §4.1 | yes (main, "The symplectization of a contact structure") | yes | `ω = dθ = −dλ` with `λ = −θ`, and a contact form `α` identifies the positive component with `ℝ × M` carrying `θ` to `eᵗ α`; so the form is `d(eˢ λ)`, as 1.5 and the Conventions write it |
| 1.5 | HeegaardFloer §4.1 (F2.1) | yes (main, "Symplectic and almost-complex foundations") | yes | Tau Ceti's compatible and tame almost complex structures and `J`-holomorphic maps on the common form carrier; 1.5 uses only these carriers, nothing about closed curves |
| 3.1 | CharacteristicClasses §2.2 (C2.2), §2.3 (C2.3) | yes (main) | yes | §2.2: `TauCeti.eulerClass` with naturality and vanishing when a nowhere-zero section exists (so `c₁(ξ)` of the oriented plane field and the dependence of `c_τ` on `τ`); §2.3: a transverse section's oriented zero locus represents the Euler class, with the sum of local indices (the signed zero count defining `c_τ`) |
| 3.2 | AlgebraicTopology §6.4 | yes (main, "Poincaré–Lefschetz duality") | yes | cap with a fundamental class is bijective `H^p(M; R) → H_q(M; R)` for `p + q = n` on a compact Hausdorff manifold; with `R = ℤ` and the oriented class it defines `A · Γ = ⟨PD(Γ), A⟩`, the pairing 3.2 uses on the closed 3-manifold |
| 7.2 | AlgebraicTopology §5.2 | yes (main, "Wang sequence") | yes | the exact sequence of the mapping torus of a self-homeomorphism with first map `id − φ_*`, natural in the monodromy; 7.2 uses it for `H₂(N) ≅ ker(h_* − 1 : H₁(S) → H₁(S))` on the mapping torus `N` of `h` |
| 8.2 | (none) for `∫_C u*ω = ∫_{[C]} ω` | — | — | C01: part of the bullet's own proof |

ContactGeometry is on main under `TauCetiRoadmap/SymplecticGeometry/ContactGeometry/`; its Layer 2 and §4.1 are there and say what the Conventions use.

**Dependency check.** Output: `depcheck: 29 roadmaps, 119 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every supplier named is on main, none is on the never-cite list, and the roadmap is last in the merge order.

**Duplication audit.** Searched the roadmaps on main and the open roadmap pull requests, by object, for embedded contact homology, the ECH index, periodic Floer homology, PFH, orbit sets, the relative intersection pairing, Morse–Bott tori, stable Hamiltonian structures and the ECH spectrum: no roadmap states them (the hits are arithmetic surfaces, group orbits and Hamiltonian reduction for GGP pairs). The list of packages under review holds no other package. In the pinned Tau Ceti: the absolute period of a closed form (C03) and the Poincaré duality equivalence (C02) exist and should be named; nothing the roadmap owns is already proved there. `additions.json` is empty, and the README has no supplier gap. The overlap report lists no shared roadmap, no dropped id and no revision-only id.

Overlap check: read ContactGeometry, DGFloer, MorseNovikov, SymplecticFieldTheory (scope sections) and HeegaardFloer, HamiltonianFloerOperations (by search); nothing shared: the contact Stokes identity and the constancy of closed curves belong to SymplecticFieldTheory §1.3 and are now cited from it.

**Downstream use.**

- Downstream use: PFH spectral invariant `c_σ(φ) = inf{L : σ ∈ im(PFH~^L → PFH~)}` (the simplicity-conjecture consumer; Downstream consumers and CGHS (25)), 9 clauses: mapping torus with `(dt, ω_φ)` → 1.1; `d`-nondegenerate `φ`, finitely many orbit sets → 1.2, 1.3, `TauCeti.IsNondegenerateUpToPeriod`; reference cycle with `τ₀` → 5.3, 3.3; `Z ∈ H₂(Y_φ, α, ρ)` → 1.4; grading → 3.3; admissible `J` and currents → 1.5, 4.2; differential with `∂² = 0` → 5.3 (cited, hypothesis); action `∫_Z ω_φ` → 1.4 (new); subcomplex and infimum → 8.2 (with C01).
- Downstream use: hat ECH with its contact class (the open-book consumer; CGH1 §1.1), 6 clauses: nondegenerate contact form → 1.1, 1.2; `ECC`, `∂` → 5.1; `U_z` and the chain-map property → 5.2 (cited); cone and grading → 6.2, Mathlib `HomologicalComplex.homotopyCofiber`; `∂∅ = 0` → 6.1 with SymplecticFieldTheory §1.3; `U_z ∅ = 0` → 5.2.
- In Lean: the statable headline is stated and its elaborated type needs no hypothesis the README lacks. For the fibre value of 5.3 I looked for the carriers rather than writing the statement: they exist in three coefficient conventions (C02), which is the accurate reason it is not written.

**Copyright and arrangement.** Passages set beside the sources: Hut09, Definitions 2.1, 2.4–2.7, 2.11, 2.12, 4.1, 4.2, 4.4, 4.5, §2.2, §4.2; Hut02 §1.2, Definitions 1.1, 2.2, 2.3, §3.1; HutLN §1.4 item 2, §1.5, §3.1, Definition 3.5 with its properties, §3.8; CGHS §3.3; CGH0 §4.1, Definition 4.3.1; CGH1 §3.1, Definition 3.2.1, §3.3; HS06, Definitions 11.6–11.8; HT07, Definition 1.1; CGH3, Lemma 6.1.6. The README's sentences are its own. The two closest are definitions: the orbit set of 1.3 (N03; Hut09 line 309) and the current of 4.2, which shares four consecutive words with HutLN line 1430. Hut09's §2 runs structures, orbits, Conley–Zehnder, orbit sets, Chern class, braids, pairing, index; the README has 1.1, 1.2, 2.1, 1.3–1.4, 3.1, 2.2, 2.3 with 3.2, 3.3, grouped in three layers by what the index needs, with cobordisms in Layer 1 and Layers 4–8 drawn from other sources. No table, figure or list is taken over.

Source independence: 28 passages compared with 9 sources, none shared (one standard definition noted, N03); largest share Hut09, 67 of 255 source citations; contents compared with Hut09: independent.

Research link: the vocabulary in which Colin–Ghiggini–Honda (2012) state the equivalence of Heegaard Floer homology and ECH through open books, and Cristofaro-Gardiner–Humilière–Seyfaddini (2020) prove the simplicity conjecture with PFH spectral invariants; also Hutchings's ECH capacities (2013 notes). Rests on the README's Downstream consumers and on CGH1, CGHS and HutLN as read.

## Not verifiable

- The published numbering of CGH0–CGH3: only the arXiv versions were read; the README and the manifest say so.
- The results the README cites without proving (ECH-regularity of generic `J`, `∂² = 0`, invariance, the relative adjunction formula, the index inequality, `Uζ_k = ζ_{k−1}`): the locators were checked, not the proofs.
- CGH1 §1.1 (cited beside CGH3 §6.1 for the cone of `U`) and CGH2, Theorems 1.0.1–1.0.2 were not opened this round; LT12 and HS05, outside the sample, rest on the first round's reading.
- Five Tau Ceti names in modules without an object file on this machine were checked by reading their source, not by elaboration.

## Source issues

- **Misprint** in HutLN at §3.8, definition of `K_η` (before (3.15)): the source says the count runs over pairs of an index-one current and a point of the whole three-manifold; it should be a point of the path `η`; affects nothing.
- **Misprint** in CGH1 at §3.1, first paragraph: the source says the `t`-derivative of `β_t` equals minus the fibre differential of `f_t`; from its own formula for `dα` it should be plus that differential; affects nothing.
- **Misprint** in CGH0 at Remark 4.3.2: the source says the perturbation parameter tends to one; by (P4) of its §4.1 it should tend to zero; affects nothing.
- **Error** in Hut02 at §2.1 with (7) and (11): the source says it uses the convention that Hut09 (2.1) later fixes; its formulas use the opposite one, consistently; affects nothing; corrected in print at Hut09, footnote 5.

## For the human reviewers

- Scope: the two consumers the README names ("Heegaard Floer homology and ECH through open books", "The simplicity conjecture") are planned roadmaps that exist neither on main nor as pull requests (README, Downstream consumers).
- Licence: all twelve sources were read from arXiv; CGH0–CGH3 are cited by arXiv numbering because the published numbering was not compared (`sources.toml`, `version_note` of each).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5f478ea9d5bd4e6ef11e9f749b036a3e7f66fbd5", "job": "REV-PKG-EmbeddedContactHomologyDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
