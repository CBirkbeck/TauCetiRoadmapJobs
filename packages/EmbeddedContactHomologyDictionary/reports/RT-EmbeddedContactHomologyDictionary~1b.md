<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34959#issuecomment-7730064542 -->
Red team round 1 pass b (claude) of 5f478ea

Verdict: accepted

**Source independence:** 16 passages compared with 9 sources, none shared; largest share Hut09, 67 of 255 source mentions; contents compared with Hut09: independent (Layers 1–3 regroup and reorder its §2 and §§4.1–4.3, the remaining order being forced by the needs lines of 2.3, 3.2 and 3.3).

**Research link:** The README's summary and its downstream section place the vocabulary in Colin–Ghiggini–Honda's equivalence of Heegaard Floer homology and ECH (CGH1–CGH3, 2012) and in Cristofaro-Gardiner–Humilière–Seyfaddini's proof of the simplicity conjecture (CGHS, 2020), with ECH capacities after Hutchings (HutLN, 2013); checked in those sources' introductions.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and one format note, none blocking. Every line of
`packages/EmbeddedContactHomologyDictionary/README.md` and of `Suggested.lean` was read. Every
worked example and Check was recomputed (table below), every backticked library name was looked up
at the pins, every cross-roadmap citation was opened on main, and the locators listed under
"Verified sound" were opened in the sources.

## C01 — The index inequality of 4.1 is cited without its hypothesis that the curve is simple

In 4.1, after the relative adjunction formula "for simple curves", the next sentence cites the index
inequality `ind(C) ≤ I(C) − 2δ(C)` with no hypothesis (README line 837). Hut09, Theorem 4.15 begins
"Suppose `C ∈ M(α₊, α₋)` is simple" (Hut09 line 1091), and HutLN (3.8) is stated for a somewhere
injective `C` (HutLN line 1675). A reader who takes the sentence alone would apply it to the
multiply covered curves that 4.1 has just defined, for which `δ` is not defined. Write "for simple
`C`, the index inequality …".

## C02 — The downstream entry gives Theorems 1.10–1.11 of CGHS as the simplicity conjecture

Under "Downstream consumers" (README line 1380) the simplicity conjecture is located at "CGHS,
Theorems 1.10–1.11". In CGHS the simplicity conjecture is Theorem 1.2 (the group of compactly
supported area-preserving homeomorphisms of the disc is not simple; CGHS line 99). Theorems 1.10
and 1.11 are the two properties of the PFH spectral invariants that its proof uses: `C⁰`-continuity
with extension to homeomorphisms, and the Calabi property (CGHS lines 425–433). Write "CGHS,
Theorem 1.2, proved through the properties of PFH spectral invariants in Theorems 1.10–1.11".

## C03 — The route of 1.1 identifies the characteristic field by a lemma that needs a finite-dimensional model, which the statement does not assume

The route of the mapping-torus bullet of 1.1 (README lines 186–188) gets `R = T` from
`TauCeti.SmoothForm.eq_characteristicVectorField_iff`. In
`TauCeti/Geometry/Contact/StableHamiltonian.lean` that lemma stands after
`variable [FiniteDimensional ℝ E]` and uses it through
`Module.Dual.IsContact.eq_reebVector_iff_of_isAlt`; the lemmas beside it that do not need the
instance say `omit [FiniteDimensional ℝ E] in`. The signature of
`isStableHamiltonian_timeForm_fiberForm` has `[NormedSpace ℝ E]` and no finite-dimensionality, and
the README says "in every dimension". So the route as written does not apply to the statement as
typed. Two repairs are open, and either is one line. Add `[FiniteDimensional ℝ E]` to the signature
and "finite-dimensional" to the bullet (no generality is lost in practice: a nonempty locally
compact manifold forces it). Or keep the signature and replace that step of the route: `T` satisfies
`dt(T) = 1` and `ι_T σ_v = 0`, and two vectors with these properties differ by a vector of
`Ker dt` that is `σ_v`-orthogonal to `Ker dt`, hence zero by the nondegeneracy in
`Module.Dual.IsContact`; so the vector chosen by `Module.Dual.reebVector` is `T`. The first
conjunct needs no change: `TauCeti.SmoothForm.isStableHamiltonian_of_isClosed` already omits the
instance.

## N01 — `TauCeti.IsNondegenerateUpToPeriod φ d` omits the model argument

In 1.2 (README line 268) the predicate is written with two arguments; at the pin it is
`TauCeti.IsNondegenerateUpToPeriod I f N`, with the model with corners first
(`TauCeti/Geometry/Manifold/MFDeriv/FixedPoint.lean`).

## Verified sound

Counts: 1 declaration of `Suggested.lean` read and compared with its elaborated type; 23 bold
targets (1.1–1.5, 2.1–2.3, 3.1–3.4, 4.1–4.2, 5.1–5.3, 6.1–6.2, 7.1–7.2, 8.1–8.2) and the
Conventions read; about 110 source locators opened in 12 sources; 86 Check bullets and 9
Convention witnesses tested, those with a computable value recomputed (table below); 80 backticked
library names looked up at the pins (all found, in the files the supplier contracts name); 28
cross-roadmap section citations opened on main.

### Suggested.lean

| declaration | context | README | result |
| --- | --- | --- | --- |
| `isStableHamiltonian_timeForm_fiberForm` | no `variable` block; all binders in the signature: `E` normed space, `I : ModelWithCorners ℝ E H`, `[IsManifold I ∞ M] [T2Space M] [LocallyCompactSpace M]`, `φ : M ≃ₘ⟮I, I⟯ M`, `hσ : φ*σ = σ`, `hsymp : σ.IsSymplectic` | 1.1, mapping tori | Elaborated type has every binder. Same hypotheses as the README bullet. Instances: `M` a point, `σ = 0`: `Y_φ` is a circle, `(dt, 0)` is stable Hamiltonian in the pinned sense (`Ker dt = 0`), `R = ∂_t`; true. `M` empty: vacuous, true. `σ = f σ₀` degenerate at a point: excluded by `hsymp` (README Check). Not in Tau Ceti: no declaration mentions both `IsStableHamiltonian` and `timeForm`. Not one tactic: it needs the pointwise contact condition from `ker_bilinFormAt_fiberForm` and `timeForm_timeVectorField`, then `isStableHamiltonian_of_isClosed`, then the identification of the characteristic field. See C03 for the model dimension. |

Headline theorems of the README: mapping tori are stable Hamiltonian (stated); the ECH index, the
ellipsoid, monotonicity (named in the module docstring as not statable, each with the missing
carrier). The three library declarations the docstring names exist at the pin
(`TauCeti.cylinderClutchingNumber`, `TauCeti.OrientedPDCode.writhe`,
`TauCeti.HomologicalOrientation.bijective_singularCapLinearMap_intFundamentalClass`), and
`evalFundamentalClass_mk_eulerClass_verticalOrientation` has coefficients `ULift ℤ` as said. No
padding, no `set_option`, no sorry'd data, `theorem` throughout, imports are three Tau Ceti modules.
No `#check` elaboration was run (this pass is read-only and runs no Lean); the comparison used
the elaborated type of the declaration as it stands at this head.

### The adversarial pass

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| Conventions, trivializations | `τ′ = ρ⁻¹∘τ` | `τ′ − τ = deg ρ = 1`; rotation angle `θ − 1`; `CZ_{τ′} = CZ_τ − 2k`; a full clockwise twist added, `w_{τ′} = w_τ − m(m−1)` | agrees with Hut09 (2.1), (2.4), (2.7) |
| Conventions, CZ sign | `L = εJ₀`, `ω₀(e₁, e₂) = 1` | `Q(w, u) = ω(Lw, u)` is `−ε⟨w, u⟩`, negative index `2`, `n = 1`; `conleyZehnderIndex_eq_sigNeg_sub` gives `2 − 1 = 1` | ECH sign, as claimed |
| Conventions, writhe | half twist under Hut09's embedding | Jacobian triple product `+1/4` (orientation preserving); at `θ = π` over-strand `(r/4, 1)`, under-strand `(−r/4, 1)`, cross product `r/2 > 0`; other embedding has determinant `−1` | right-handed, writhe `+1` |
| Conventions, mapping cone | Mathlib `homotopyCofiber`, shape `down` | degree `n` is `F.X (n−1) ⊞ G.X n`; `d = (−d_F, φ + d_G)` (`d_fstX`, `d_sndX`) | as claimed |
| Conventions, monotonicity | `S²`, area `A`, degree `d` | `⟨c(Γ), [S²]⟩ = 2 + 2d`, `ν = A/(2+2d) > 0`, LT12's `λ = −ν < 0`; LT12 says negative monotone iff `d > g − 1` | consistent |
| 1.1 identities | `(λ∧ω)(R, u, v)`; `L_Rλ`; same 2-form | `ω(u, v)`; `ι_R dλ = 0`; `α_t(R₁) = (1−t)α₀(R₁) + t > 0` | true |
| 1.1 Check, CGH1 interpolation | `ι_{∂_t} d(f_t dt + β_t)` | `−d_S f_t + ∂_tβ_t`; with CGH1's printed sign `dα = 2 d_S f ∧ dt + d_Sβ ≠ d_Sβ`; `β − t d_S f` gives `−2 d_S f` | README's sign is right, the source's is not |
| 1.1 Check, `S³` | `λ₀(R)` | `½ · 2 · Σ(x² + y²) = 1`; angular speed 2, period `π` | true |
| 1.2 | `diag(2, ½)`, `diag(−2, −½)`, rotation `2π/5`, `P = −1` | `det(1−P) = −½, 9/2, 1.38, 4`; `(−1)² = 1` degenerate | true |
| 1.3 | `ε(αβ)` for `α = β = h` | `ε(h²) = −1 ≠ ε(h)²`; `h²` not admissible, so the hypothesis is needed and present | true |
| 1.3 Check | `∂E(1, √2)`, action `< 3` | `0, 1, 1.414, 2, 2.414, 2.828`; `γ₁³` has action 3 | true |
| 1.4 | chain-level set versus `H₂(Y, |α|∪|β|)`; `S³`; `S¹×S²` | injective and surjective by `H₂(L) = 0`; one class; `ℤ`; empty since `[γ₊]·[S²] = 1` | true |
| 1.5 Checks | HS05 example; CGH1 example | `J² = −1` on `e₁, e₂`; form value `a² + b² + x² + y² + ε(ax − by)`; `v = (b/2)R_ς + w₁`: `ds∧dt` term `−b²/(4c)`, `ω` term `μ`; `ds∧α_ς` term `b²/4`; `−1/8`, `3/8` | true |
| 2.1 | `θ = 1/√2`; `τ′`; `m = 2` | `1, 3, 5, 5`; `−1`; `μ_τ = 4`, `μ_{τ′} = −2`, difference `6 = (m²+m)·1` | true |
| 2.2 | (2.9) on the full twist | `2 = 0 + 0 + 2ℓ`, `ℓ = 1`; `2 − m(m−1) = 0` | true |
| 3.1–3.3, independence of `τ` | one unit on a positive end of multiplicity `m` | `c: +m`, `Q: +m²`, `μ: −(m²+m)`; sum `0`; on `γ₁`: `c = 2, Q = 1, μ = −1`, `I = 2` | true |
| 3.2 Check, crossing components | `c(t) = t − 1` | zero of `t c(t)` at `t = 1`; tangents `(0;1,0,0), (1;0,0,1), (0;0,1,0), (1;0,0,0)` independent | true |
| 3.3 ellipsoid | `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³` on `∂E(1, √2)` | `2, 4, 6, 8, 10, 12`, from `c = m₁+m₂`, `Q = 2m₁m₂`, `μ = m₁ + m₂ + 2Σ⌊·⌋`; with the opposite CZ sign `I(γ₁) = 0 = I(∅)` | true |
| 3.3 fibre value | `S²`, `T²`, genus 2 with `d = 1`; `S¹×Σ₂` | `2+2d`, `2d`, `0`; `c₁(V)` and `PD(Γ)` both vanish on tori `S¹×c` | true |
| 3.3 Check, reference cycle | rotation of `S²`, `d = 1` | map `[t, x] ↦ (t, R_{tθ}x)` is well defined; `CZ(γ₊) = 1`, `CZ(γ₋) = −1`; `I = 1, −1`; difference `2 = 0+0+1−(−1)`; a unit change of `τ₀` shifts by `d + d²`, even | true, parity independent of `τ₀` |
| 3.4 Checks | line in `ℂP²`, exceptional sphere | `3 + 1 = 4`; `1 − 1 = 0`; adjunction `3 = 2+1`, `1 = 2−1` | true |
| 4.1 Checks | trivial cylinder; plane at `γ₁` | `ind = 0`; `ind = −1 + 2 + 1 = 2 = I`; adjunction `1 = 1+0+0−0`; `τ`-change `2q(τ−τ′) + 2q(τ′−τ) = 0` | true |
| 4.2 Check | plane over `γ₁` with `ℝ×γ₂` | `I = 8 − 4 = 4 ≥ 2 + 2·1` | agrees with Hut09 (1.2) |
| 5.2 Check | `U` steps on `∂E(1, √2)` | index order `∅, γ₁, γ₂, γ₁², γ₁γ₂, γ₂²`; actions fall at each step | true |
| 5.3, reference cycles | Wang sequence, `Σ` connected | `H₁(Y_φ) → H₀(Σ) = ℤ` onto, kernel the image of `H₁(Σ)` | true |
| 5.3 Checks | `T²` with `φ = id`; shear `φ(x, y) = (x + f(y), y)` | `ν = A/(2d)`; `φ(0, y₁) = (1, y₁) = (0, y₁)`; `[γ₁] − [γ₀] = ±(1, 0)`; `±(1, 0) ≠ 2v` in `ℤ³`; trace `2 ± ε f′ g″` | true |
| 6.2 | cone grading; base-point map; model | `D : ECC_n ⊕ ECC_{n−1} → ECC_{n−1} ⊕ ECC_{n−2}`; second components `U_{z′}a + ∂Ka` and `U_z a + K∂a`; cycles `𝔽₂ζ₀ ⊕ ECC`, boundaries `0 ⊕ ECC` | true |
| 7.1 | change of basis; boundary shear | `a′ = ca/f`; `ω(v, Pv) = x² a ω(v₁, v₂)`; `dα(∂_y, f∂_θ − g∂_t) = f`; `a = −1/f` | negative, as CGH1 §2.2 says |
| 7.2 | perturbed Reeb field; flux on `T²` | `ι_{R′}ω′ = λ² df(X) α₀`, `df(X) = ω(X, X) = 0`; `det(w, v)` mod 1 | true |
| 8.1 | `c₀`; monotone in `k`; finiteness; ellipsoid | `η = [∅]` for every `L > 0`; `U^k(Uη)`; both directions of "finite iff in the image of `U^k`" by taking `L` above the actions of a cycle and of a bounding chain; `1, √2, 2, 1+√2, 2√2, 3` | true |
| 8.2 | shift by `[S²]`, `d = 1` | action `+A`, grading `+4`; contact case `∫_{[S²]} dλ = 0` | true |

### Cross-roadmap citations

All cited roadmaps are on main. ContactGeometry and HamiltonianReduction are under
`TauCetiRoadmap/SymplecticGeometry/`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, 1.1 | ContactGeometry Conventions, Layer 2 | yes | yes | Reeb field fixed by `α(R) = 1` and `ι_R dα = 0` |
| Conventions, 1.5 | ContactGeometry §4.1 | yes | yes | `λ = −θ`, `ω = dθ = −dλ`, `θ ↦ eᵗα` on `ℝ × M` |
| Conventions, 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes | yes | monodromy `[φ]`; Check with `flow_one_mk` |
| Conventions, 1.4, 5.3, 7.2 | DifferentialGeometry §8.3, §8.4 | yes | yes | bold items "8.3 Smooth chains" and "8.4 Simplices, Stokes for chains, the de Rham map" |
| 1.4 | AlgebraicTopology §2.1 | yes | yes | relative chain quotients |
| 1.4, 3.2, 5.3 | AlgebraicTopology §6.4 | yes | yes | closed-manifold duality by cap with a fundamental class |
| 5.3, 7.2 | AlgebraicTopology §5.2 | yes | yes | Wang sequence with `id − φ_*` |
| 1.5, 4.1 | HeegaardFloer §4.1 (F2.1) | yes | yes | almost complex foundations |
| 4.1 | HeegaardFloer §4.6b (F2.6b) | yes | yes | simple maps, somewhere injectivity |
| 4.1 | HeegaardFloer §4.6e (F2.6e) | yes | yes | positive local intersection multiplicities of distinct simple branches |
| Conventions | HeegaardFloer §3.4 (F1.4) | yes | yes (compared) | `CZ = −μ_RS`; small positive rotation has index `−1` |
| 2.2 | GeometricTopology Conventions, §4.2 | yes | yes | right-handed crossing `+1`, positive Hopf link `+1`; diagrams and braids |
| 3.1 | CharacteristicClasses §2.2 (C2.2), §2.3 (C2.3) | yes | yes | Euler classes; transverse sections and local indices |
| 5.3 | MorseNovikov §1.1 | yes | yes | `Nov(R, H, N)` with `{h : a(h) ≠ 0 ∧ N(h) < C}` finite |
| 4.1 | SymplecticFieldTheory Conventions, §1.2 | yes | yes | cylindrical `Ĵ`; punctured maps with markers |
| 4.1, 5.1, 5.2, 6.1 | SymplecticFieldTheory §1.3 | yes | yes | positivity, end Stokes formula, action bounds, exclusion of nonconstant closed components in the exact case; standing hypothesis nondegenerate, as in the README |
| Scope | SymplecticFieldTheory §0.1, §1.1 | yes | yes (compared) | orbits and iterates; small positive rotation shifts the eigenvalue to `−ε` |
| Conventions, Scope | DGFloer Conventions, Layer 7.C, §10.1 | yes | yes (compared) | "Layer 7.C uses `μ = −CZ_HF`"; `ρ(σ) = inf{c : σ ∈ im SH^{<c}}` |
| Scope | TaubesGromov §1.1 | yes | yes (compared) | configurations `{(C_a, m_a)}` |
| Scope | HamiltonianReduction §R1a.0 | yes | yes (compared) | flux of a symplectic path; swept-chain formula |

Ownership: a search of the roadmaps on main, the open roadmap pull requests and the board's
packages for embedded contact homology, the ECH index, periodic Floer homology, stable Hamiltonian
structures and Morse–Bott tori found no other owner (the only hits for "relative intersection
pairing" are about arithmetic surfaces). The package adds nothing to a supplier
(`additions.json` is empty) and states no gap.

Dependency check, run as the brief gives it:

    depcheck: 30 roadmaps, 120 edges, 0 problem(s)

### Locators opened

Hut09: Definitions 2.1, 2.4–2.12, 2.14, 2.15, 4.1–4.6, 4.12; Examples 2.2, 2.3, 4.8, 4.10; (1.2),
(2.1)–(2.13), (4.2); footnotes 3 and 5; Notations 2.13, 4.11; Remark 2.16; Proposition 4.9; Theorem
4.15; §3.3 (framings of transversal links). HutLN: (1.15), (1.19), (1.20), (1.23)–(1.24), (3.1)–(3.3),
(3.6)–(3.8), (3.12), (3.13), (3.15); Theorem 1.6; Examples 1.8, 1.11; §1.4 items 2 and 3; §1.5;
Definition 3.5; Proposition 3.7; Remarks 3.9; Exercises 3.10, 3.11; §3.8; Proposition 4.1; Lemma
5.10; §5.4. Hut02: §1.2, Definition 1.1, Proposition 1.6, §2.1, (5)–(7), Definition 2.3, Lemma 2.5,
§3.1, Proposition 3.1 with (13), §3.3. CGHS: Theorems 1.2, 1.10, 1.11; Examples 3.1, 3.2; (15), (19),
(22)–(25); Lemma 3.3; §3.1.1 with its four observations; §3.3 with its two observations; footnote
14; the citation of LT12 as Corollary 1.1. CGH1: Theorem 1.2.1; §2.1; Lemma 2.1.2 with (2.1.1); §2.2
with (2.2.1); Lemma 2.3.1; §3.1 with (3.1.1); Definition 3.2.1; §3.2 (connectors); §3.3; §3.7; §4.5;
Lemma 6.2.3; Theorem 6.2.4. CGH0: §4.1 with Definition 4.1.1, (4.1.1), (P1), (P4); Definition 4.3.1;
Remark 4.3.2; Lemma 7.3.1. LT12: Definition 1.1 with (1.2); Corollary 1.3; (6.4); (6.6); §6.2. HS05:
§2 (monotonicity (8), admissible `J`, `d`-regularity). HS06: Definitions 11.6–11.9, (107). HT07:
Definition 1.1, Theorem 7.20. CGH2: Theorems 1.0.1, 1.0.2. CGH3: Theorem 1.0.1, §6.1, Lemma 6.1.6.

The three source corrections the README makes (the sign in CGH1 §3.1, `y ∈ Y` in HutLN §3.8,
`ε → 1` in CGH0, Remark 4.3.2) were each checked against the text and are right; they are listed
under "Source issues".

### Copyright, licences and scope

Wording: 16 passages of the README were set beside the source at its locator (Conventions and 1.1
with Hut09 Definition 2.1; 2.3 with Hut09 Definition 2.11 and Hut02 Definition 2.3; 1.5 with Hut09
Definitions 4.1–4.2, CGHS §3.1 and §3.1.1, CGH1 Definition 3.2.1, HS05 §2 and HT07 Definition 1.1;
3.4 with Hut09 §4.2; 5.2 with HutLN §3.8; 5.3 and 8.2 with CGHS §3.3; 7.1 with CGH0 §4.1; 7.2 with
CGH1 §§2.2, 3.3, 3.7; 8.1 with HutLN §1.5; Conventions with LT12 Definition 1.1). The longest run
of shared consecutive words outside formulas is four or five ("be an oriented basis", "the same
orientation as"), in definitions that can be written one way. No passage is copied, and no table,
figure or exercise list is taken over.

Arrangement: Hut09 has the largest share, 67 of 255 source mentions. Its §2 runs 2.1 stable
Hamiltonian structures, 2.2 Reeb orbits, 2.3 Conley–Zehnder index, 2.4 orbit sets, 2.5 relative
Chern class, 2.6 braids, 2.7 relative intersection pairing, 2.8 ECH index, and its §4 opens with the
cobordism setup, the index in cobordisms and holomorphic curves. The README's Layers 1–3 cover the
same notions in three layers and another order: 1.1–1.2 ↔ 2.1–2.2, 1.3–1.4 ↔ 2.4, 1.5 ↔ 4.1,
2.1 ↔ 2.3, 2.2 ↔ 2.6, 2.3 ↔ part of 2.7, 3.1 ↔ 2.5, 3.2 ↔ 2.7, 3.3 ↔ 2.8, 3.4 ↔ 4.2. This is not one
to one in the same order: cobordisms move from §4 into Layer 1, the Conley–Zehnder index moves
behind relative classes, the relative Chern number moves behind braids, and one section of the
source is split over three layers. The order that remains is forced by the needs lines (3.3 needs
2.1, 3.1, 3.2; 3.2 needs 2.2, 2.3; 2.3 needs 1.4, 2.2). Hut09 §§3, 5, 6 have no counterpart, and
Layers 5–8 rest on HutLN, CGHS, CGH0, CGH1, HS05 and LT12.

Source independence: 16 passages compared with 9 sources, none shared; largest share Hut09, 67 of 255 source mentions; contents compared with Hut09: independent (Layers 1–3 regroup and reorder its §2 and §§4.1–4.3, the remaining order being forced by the needs lines of 2.3, 3.2 and 3.3).

Research link: The README's summary and its downstream section place the vocabulary in Colin–Ghiggini–Honda's equivalence of Heegaard Floer homology and ECH (CGH1–CGH3, 2012) and in Cristofaro-Gardiner–Humilière–Seyfaddini's proof of the simplicity conjecture (CGHS, 2020), with ECH capacities after Hutchings (HutLN, 2013); checked in those sources' introductions.

## Not verifiable

- The Lean statement for an infinite-dimensional model `E`: the argument of C03 says it holds, but
  no Lean was run in this pass.
- LT12 §1.1 and §2.2 on the residual set of regular `J` and its remark on admissible `J` (5.3,
  cited results): the section was located but the remark was not read line by line.
- CGH0, Proposition 4.1.2(3) and §4.2, §7.3 (buildings and complexes), CGH1 §2.4, HutLN §1.3 on
  admissible `J`, Hut09 §2.8 and §4.3 as section locators: the neighbouring numbered statements were
  opened, these were not read in full.
- That the three "prove" items of 2.1 (integrality, `kn`, `2⌊kθ⌋ + 1`) hold for Tau Ceti's
  intrinsic index was checked only through its normalization
  (`conleyZehnderIndex_eq_sigNeg_sub`, value `1` on the small positive rotation); they are targets,
  not library facts.

## Source issues

- **Error** in CGH1 at §3.1, before (3.1.1): the source says the Reeb field of `f_t dt + β_t` is parallel to `∂_t` when the `t`-derivative of `β_t` is `−d_S f_t`; it should be `+d_S f_t`, since contracting `dα` with `∂_t` gives `∂_tβ_t − d_S f_t`; affects nothing.
- **Misprint** in HutLN at §3.8, the definition of `K_η` before (3.15): the source says the count runs over pairs of an index-one curve and a point `y` of `Y`; it should be a point `y` of the path `η`; affects nothing.
- **Misprint** in CGH0 at Remark 4.3.2: the source says the Morse–Bott ECH index is the limit of the indices of the perturbed forms as `ε → 1`; it should be `ε → 0`, as in (P4) of §4.1; affects nothing.
- **Gap** in Hut02 at §2.1 with (6), (7) and Lemma 2.5(b): the source says it uses the convention `τ₁ − τ₂ = deg(τ₂ ∘ τ₁⁻¹)`, but its change-of-trivialization formulas have the opposite sign; it should be read with `τ − τ′` replaced by `τ′ − τ`; affects a stated result; corrected in print at Hut09, footnote 5.

## For the human reviewers

- **Scope.** The single statement of `Suggested.lean` (1.1, mapping tori) follows from about six pinned lemmas; the three deeper headlines are named as not statable for want of carriers (relative Chern number, braids with writhe, Poincaré dual class). Whether that file suffices as an acceptance test is yours to judge.
- **Licence.** All 12 sources are arXiv versions recorded as `open-repository`, `certified` in `sources.toml`; CGH0–CGH3 are cited by arXiv numbering, and the README says the published numbering may differ.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5f478ea9d5bd4e6ef11e9f749b036a3e7f66fbd5", "job": "RT-EmbeddedContactHomologyDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
