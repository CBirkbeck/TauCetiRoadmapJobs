<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34827#issuecomment-7723533720 -->
Review (claude) of 8290d84

Verdict: needs_changes

**Source independence:** 16 passages compared with 6 sources (Hut09 Definitions 2.1, 2.6, 2.11, 4.1–4.2, 4.5; Hut02 Definition 2.3; HutLN §1.4 item 2, §1.5, §3.8; CGHS §3.1.1, §3.3; CGH1 §2.2, §3.3; CGH0 §4.1; HS05 §2), none shared beyond what the mathematics forces (longest shared run about six words, "and no other ends" type clauses); largest share Hut09, 56 of 190 locators; contents compared with Hut09: independent.

**Research link:** Layers 1–7 are the vocabulary in which Colin–Ghiggini–Honda (2012, arXiv; CGH1 Theorem 1.2.1) state HF = ECH, and Layers 3, 5, 8 that of the PFH spectral invariants Cristofaro-Gardiner–Humilière–Seyfaddini (2020) use for the simplicity conjecture; rests on the README's consumers section and CGHS §3, CGH1 §2.

1. **F01** (P2) The twisted grading of 3.3 uses `c_τ(Z)` and `Q_τ(Z)` for `Z ∈ H₂(Y, α, ρ)` with `ρ` a transverse weighted link, but 2.2, 2.3, 3.1 and 3.2 define these only when both ends are orbit sets.

   An implementer who builds Layers 2 and 3 as written obtains trivializations `T(γ)` of `γ*ξ` for a Reeb orbit `γ` (2.1), braids "around an embedded orbit `γ`" (2.2, first sentence), admissible representatives whose negative boundary lies over orbits `βⱼ` (2.3), and `c_τ` for "trivializations over the orbits of `α` and `β`" (3.1). None of these accepts the reference cycle of 3.3 ("a weighted link with `[ρ] = Γ`, positively transverse to `ξ`, with a trivialization `τ₀` of `ξ` over it"), nor `d·γ₀` in 5.3, where `γ₀` is a section of `Y_φ → S¹` and in general not an orbit. So `I(α, Z) = c_τ(Z) + Q_τ(Z) + μ_τ(α)` in 3.3, the grading of twisted PFC in 5.3 and everything 8.2 builds on it are written as if supplied but have no provider; the simplicity-conjecture consumer named under "Downstream consumers" (3.3, 5.3, 8.2) rests exactly on this chain. 1.4 already anticipates the need: it defines `H₂(Y, α, β)` for weighted links and names `d·γ₀` as an example. The instance: the irrational rotation of `S²`, `d = 1`, `γ₀ = S¹ × {pt}` with `pt` not a pole. `γ₀` is no Reeb orbit, so `Q_τ(Z)` for `Z ∈ H₂(Y_φ, γ₊, γ₀)` is undefined by 2.2–3.2, yet the Check of 8.2 computes with its grading.

   The definitions extend with no new idea, because they use only that the loop is positively transverse to `ξ` (so `ξ` restricted to it is its normal bundle). The smallest change: state 2.2, 2.3, 3.1 and 3.2 for weighted links whose components are positively transverse to `ξ`, each with a homotopy class of trivialization of `ξ` along it (orbit sets being the case in which the components are Reeb orbits), and say in 3.3 that the change-of-trivialization formulas (2.6), (2.11) and the difference formula (2.10) are proved in that generality, since the identity `I(α, Z) − I(β, Z′) = I(α, β, Z − Z′)` needs additivity of `c_τ` and `Q_τ` across the common end `ρ`. On the instance above this makes `Q_τ(Z)` defined, with the braid at the negative end taken around `γ₀` in the trivialization `τ₀`.

**Summary.** The design is mathematically careful: every sampled locator holds, every sign witness I recomputed agrees, all cited library declarations exist at the pins, and the dependency check is clean. One finding blocks: the twisted grading of 3.3 (and with it twisted PFH in 5.3 and the spectral invariants of 8.2) applies the relative Chern number and the relative intersection pairing to classes ending on a reference cycle that is not a Reeb orbit, while 2.2–3.2 define braids, admissible representatives, `c_τ` and `Q_τ` only for orbits and orbit sets. There are seven small corrections and two format notes, none blocking. This lane does not elaborate Lean, and a design has no `Suggested.lean`.

## C01 — The Examples of Layer 3 place the exceptional sphere in `ℂP²`.

The Check of 3.4 is right as computed (`⟨c₁, E⟩ = 1`, `E · E = −1`, `I = 0`), but the closing Examples list "the line and the exceptional sphere in `ℂP²`", and the Check's paragraph opens "In `ℂP²`". The intersection form of `ℂP²` is `(1)`, so no class has square `−1`; the exceptional sphere lives in a blow-up, for instance the blow-up of `ℂP²` at a point. Name that manifold.

## C02 — In 8.2 the statement that `c_σ` is the action of a generator carries no hypothesis, while its route needs monotonicity.

The bullet "The value `c_σ` of a homogeneous `σ` is the action of a generator (CGHS §3.3, observations 1–2)" follows the bullet "Under monotonicity", but stands on its own. CGHS proves it for `S²`, where every class is monotone, from finiteness of action values in a grading (CGHS line 1264–1284). In the Novikov-completed case of 5.3 a grading holds infinitely many generators and the filtration on the completed complex is not defined in 8.2. Add "for a monotone `(φ, Γ)`" to the bullet.

## C03 — Two Tau Ceti declarations are cited in files that do not hold them.

The supplier contracts place `TauCeti.SmoothTwoForm.Tames` in `TauCeti/Geometry/Symplectic/Manifold/AlmostComplex/TwoForm.lean` and `TauCeti.IsPseudoholomorphic` in `…/AlmostComplex/JHolomorphic.lean`. At the pin there are no such files; the declarations are in `TauCeti/Geometry/Symplectic/Manifold/TwoForm.lean` (`def Tames`) and `TauCeti/Geometry/Symplectic/Manifold/JHolomorphic.lean` (`def IsPseudoholomorphic`). The names themselves are right.

## C04 — 5.3 cites HS05 §2 for "generic `J` is regular under monotonicity", but HS05 asks more than genericity.

HS05 defines its complex for `(φ, J)` `d`-regular and `J` generic, and `d`-regularity includes local linearity of `φ` near orbits and `J` close to preserving `V` (HS05 lines 247–258, 298). LT12 §1.1 does give a residual set of `J` (LT12 near line 300, the set `J_1f`). Either cite LT12 alone for this sentence or add HS05's `d`-regularity.

## C05 — The HeegaardFloer sections cited in 4.1 state less than "simple maps" and "positivity of intersections" for punctured curves.

HeegaardFloer §4.6b concerns simple closed spheres in a class `A` and §4.6e intersection multiplicities of simple `J`-branches. 4.1 only defines simple and multiply covered punctured curves and proves nothing that uses either section (adjunction and the index inequality are cited from the sources). Say that the two sections are named for the local notions (somewhere injectivity, local intersection multiplicity), or drop them from the `*Needs:*` line of 4.1 and from 4.2's dependency sentence.

## C06 — AlgebraicTopology §6.5 is cited for "the intersection pairing", which it mentions but does not define between `H₂` and `H₁` of a three-manifold.

§6.5 is "Linking forms and degree"; its opening sentence promises duality formulas for the intersection pairing and its stated target is the torsion linking pairing. The roadmap's own convention `A · Γ = ⟨PD(Γ), A⟩` needs only §6.4. Cite §6.4 for the definition in 1.4 and 3.2, and §6.5 only where its statement is used.

## C07 — "SymplecticFieldTheory §1.1 and DGFloer use the same normalization" is true of the index DGFloer imports but not of the grading its Layer 7.C uses.

DGFloer takes HeegaardFloer's `CZ = −μ_RS` and then grades Layer 7.C by `μ = −CZ_HF` (its Conventions, "Floer grading"), which is `+1` on the path `exp(εtJ₀)`, the ECH sign. One clause in the Conventions saying so spares a reader the wrong conversion.

## N01 — "No roadmap on main or in an open pull request consumes these sections" (Downstream consumers) is process wording; "No other roadmap consumes these sections" says the same timelessly.

## N02 — LT12, Definition 1.1 writes `[w_f] = −λ c_Γ` and calls the class positive monotone when `λ > 0`; the letter `κ` is that of (6.4). The Conventions attribute `κ` to both.

## Questions for the author

- CGHS cites the invariance statement as "[LT12, Corollary 1.1]" and the arXiv v3 of LT12 has it as Corollary 1.3. Is this a difference between the arXiv and the published numbering of LT12? I could not open the published version.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, torsor sign, `τ′ = ρ⁻¹∘τ` | `deg(τ∘τ′⁻¹) = deg ρ` | `τ′ − τ = 1`; `CZ_{τ′}(γ) = 1 − 2 = −1`; `w_{τ′} = 2 − 2·1 = 0` for `m = 2` | agrees with Hut09 (2.1), (2.4), (2.7) | none |
| Conventions, CZ sign at the pin | `L = εJ₀`, `ω(e₁,e₂) = 1` in `conleyZehnderIndex_eq_sigNeg_sub` | `Q(e₁,e₁) = Q(e₂,e₂) = −ε`, `sigNeg = 2`, `n = 1`, index `2 − 1 = 1`; matrix index on `diag(e^{ibt})`: `−(0 + 1) = −1` | intrinsic `+1`, matrix `−1`, as stated | none |
| Conventions, writhe embedding | Jacobian at `(0,0,0)`; core linked with one counterclockwise strand | `det = +1/4`; alternative map `det = −1`; strand crosses the disc at `θ = π` with `dz/dθ = +r/2`, linking `+1` | orientation-preserving, right-handed | none |
| 1.1 `(λ∧ω)(R,u,v)` | `u, v ∈ ξ` | `λ(R)ω(u,v) − 0 + 0 = ω(u,v)` | true | none |
| 1.1 same 2-form | `R₀ = ηR₁` | `α_t(R₁) = (1−t)/η + t > 0` on `[0,1]` | true | none |
| 1.1 Check, CGH1 interpolation | `ι_{∂_t} d(f_t dt + β_t)` | `−d_S f_t + ∂_tβ_t`; with `β_t = β − t d_S f`: `−2 d_S f` | true; CGH1 prints the other sign | none |
| 1.1 mapping torus, 1.1 `(dt, 0)` | `S¹ × S²` | `λ∧ω = 0`; `(dt, ±σ)` both satisfy the library predicate | Checks true and separating | none |
| 1.2 `det(1 − P) = 2 − tr P` | `diag(2, ½)`, `diag(−2, −½)`, rotation `2π/5`, `P = −1` | `−½ = 2 − 5/2`; `9/2 = 2 + 5/2`; `2 − 2cos(72°) ≈ 1.38`; `P² = 1` degenerate | true | none |
| 1.3 action list on `∂E(1, √2)` | `m₁ + √2 m₂ < 3` | `0, 1, 1.414, 2, 2.414, 2.828`; `γ₁³ = 3` excluded | true | none |
| 1.3 degree-`d` orbit sets, rotation of `S²` | `d = 0, 1, 2` | `1, 2, 3 = d + 1` | true | none |
| 1.4 torsor | `S³`; `S¹ × S²` with `γ₊`, both ends and one end | one class; `ℤ·[S²]`; empty since `[γ₊]·[S²] = 1` | true | none |
| 1.5 HS05 control | `Jv` for `v = a∂_s + bR + xe₁ + ye₂` | `J² e₁ = −e₁`, `J² e₂ = −e₂`; form `a² + b² + x² + y² + ε(ax − by)`, positive for `|ε| < 2` | true (stated for `|ε| < 1`) | none |
| 2.1 elliptic, `θ = 1/√2` | `k = 1..4`; shifted `τ′`, `m = 2` | `1, 3, 5, 5`; `μ_τ = 4`, `μ_{τ′} = −1 − 1 = −2`, difference `6 = (4 + 2)·1` | agrees with (2.12) | none |
| 2.1 parity | positive hyperbolic `n = 0`; negative `n = 1`; elliptic | `(−1)^{0+1} = −1 = ε`; `(−1)^{2} = 1`; `(−1)^{2} = 1`; library: `(−1)^{1 − k}` | true | none |
| 2.2 half twist | strands `±r(cos θ/2, sin θ/2)` | crossing at `θ = π`; over-strand `y = −r` at height `r/2`; directions `(r/4, 1)`, `(−r/4, 1)`; cross product `r/2 > 0` | writhe `+1` | none |
| 2.3 trivial cylinder | Hut02 Definition 2.3 | projection to `Y` has rank one near `∂S`, immersion condition fails | not a `τ`-representative, as stated | none |
| 3.3 independence of `τ` | one unit on a positive end, `m = 1, 2` | `m + m² − (m² + m) = 0`; on `γ₁`: `c = 2, Q = 1, μ = −1`, sum `2` | true | none |
| 3.3 ellipsoid formula | `c + Q + μ` with `c = m₁ + m₂`, `Q = 2m₁m₂` | `γ₁, γ₂, γ₁², γ₁γ₂, γ₂², γ₁³ ↦ 2, 4, 6, 8, 10, 12`; F1.4 sign gives `I(γ₁) = 0 = I(∅)` | true, control separates | none |
| 3.3 fibre value `χ(Σ) + 2d` | `S²`, `T²`, genus 2 with `d = 1` | `2 + 2d`, `2d`, `0`; on `S¹ × c`: `0 + 0` | true | none |
| 3.3 twisted grading | `Z ∈ H₂(Y_φ, γ₊, γ₀)`, `γ₀` not an orbit | `Q_τ(Z)` has no definition in 2.2–3.2 | no provider | R01 |
| 3.4 closed classes | line; exceptional sphere | `3 + 1 = 4`; `1 − 1 = 0`; adjunction `3 = 2 + 1`, `1 = 2 − 1`; `ℂP²` has form `(1)` | values true, ambient manifold mislabelled | C01 |
| 4.1 Fredholm index | plane at `γ₁`; trivial cylinder | `−1 + 2 + 1 = 2`; `0 + 0 + 0 = 0`; `τ`-change `2q(τ − τ′) + 2q(τ′ − τ) = 0` | true | none |
| 4.2 union | plane over `γ₁` with `ℝ × γ₂` | `8 − 4 = 4 = 2 + 0 + 2·1` | true | none |
| 5.2 index-2 steps | actions below `3` | `1→0, 1.414→1, 2→1.414, 2.414→2, 2.828→2.414` | all decrease | none |
| 5.3 monotonicity | `S²`; `T²`, `Γ = d[S¹×pt]`; genus 2, `d = 1` | `ρ = A/(2 + 2d)`, LT12's `λ = −ρ < 0`, negative monotone, consistent with `d > g − 1`; `ρ = A/(2d)`; `0·ρ = A` impossible | true | none |
| 5.3 Novikov direction | `h = −[C]`, `N = −⟨[ω_φ], ·⟩` | `N(h) = ∫_C ω_φ ≥ 0`; finitely many terms below any energy | matches MorseNovikov §1.1's support condition | none |
| 6.2 cone | `D²`; model `Uζ_k = ζ_{k−1}`; base point | `D² = (∂², U∂ + ∂U + ∂²) = 0`; cycles `𝔽₂ζ₀ ⊕ ECC`, boundaries `0 ⊕ ECC`, homology `𝔽₂`; `U′a + ∂Ka = Ua + K∂a` | true | none |
| 7.1 sign of `a` | basis change `v₁′ = cv₁ + ev₂`, `v₂′ = fv₂` | `Pv₁′ = v₁′ + (ca/f)v₂′`; `ω(v, Pv) = x² a ω(v₁, v₂)` | true | none |
| 7.1 boundary shear | CGH1, `f = f(0) + y²/2`, `g = g(0) + y` | `dα = dy∧dθ` at `y = 0`; `dα(∂_y, f∂_θ − g∂_t) = f > 0`; `dh(∂_y) = ∂_y − ∂_θ ≡ v₁ − (1/f)v₂` | `a = −1/f < 0`, negative | none |
| 7.2 perturbed Reeb field | `R′ = R₀ + λX` | `ι_{R′}ω′ = λ(df − df(R₀)α₀) + λ(df(R₀) + λdf(X))α₀ − λdf = λ² df(X)α₀ = 0` | true | none |
| 8.1 spectrum of `∂E(1, √2)` | `k = 0..6` | `0, 1, √2, 2, 1 + √2, 2√2, 3` | equals `N(1, √2)` | none |
| 8.2 reference shift | `S²`, `d = 1`, `A ↦ Z + [S²]` | action `+A`, grading `+4`; contact case `∫_{[S²]} dλ = 0` | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 1.1 | ContactGeometry Layer 2 | yes, "Layer 2: Reeb dynamics…" | yes | Reeb field through `TauCeti.SmoothForm.reebVectorField` |
| Conventions, 1.5 | ContactGeometry §4.1 | yes | yes | `λ = −θ`, `ω = dθ`, `θ ↦ eᵗα` |
| Conventions, 1.2 | SurfaceBundlesAndMappingClassGroupsOfSpheres §5.3 | yes | yes | Check with `flow_one_mk` |
| 1.4 | AlgebraicTopology §2.1 | yes | yes | relative chains of pairs |
| 1.4, 3.2 | AlgebraicTopology §6.4 | yes | yes | closed-manifold duality with a fundamental class |
| 1.4, 3.2 | AlgebraicTopology §6.5 | yes | partly | see C06 |
| 7.2 | AlgebraicTopology §5.2 | yes | yes | Wang sequence with `id − φ_*` |
| 1.5 | HeegaardFloer §4.1 (F2.1) | yes | yes | tame and compatible `J` |
| 4.1 | HeegaardFloer §4.6b (F2.6b), §4.6e (F2.6e) | yes | partly | see C05 |
| Conventions | HeegaardFloer §3.4 (F1.4) | yes | yes (compared) | small positive rotation has `CZ = −1` there |
| 2.2 | GeometricTopology Conventions, §4.2 | yes | yes | right-handed `+1`, Hopf link `+1`, braid closures |
| 3.1 | CharacteristicClasses §2.2 (C2.2), §2.3 (C2.3) | yes | yes | Euler class; transverse sections and local indices |
| 5.3 | MorseNovikov §1.1 | yes | yes | support condition `{h : a(h) ≠ 0 ∧ N(h) < C}` finite |
| Scope | SymplecticFieldTheory §§0.1, 1.1–1.3; TaubesGromov §1.1; DGFloer §10.1; HamiltonianReduction §R1a.0 | yes, all | compared only | see C07 |

Dependency check output: `candidate: EmbeddedContactHomologyDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary` / `depcheck: 27 roadmaps, 113 edges, 0 problem(s)`. No UPWARD or CYCLE line. No supplier gap, no supplier addition.

## Verified sound

- **Sources.** All fifteen sampled targets checked against the texts: Hut09 Definitions 2.1, 2.4–2.12, 2.14, Notation 2.13, (2.1)–(2.12), Examples 2.2–2.3, Definitions 4.1–4.6, Example 4.8, (4.2), footnotes 3 and 5; Hut02 §1.2, Definition 1.1, Proposition 1.6, (7), Definitions 2.2–2.3, Lemma 2.5, §3.1, (13); HutLN Example 1.8, §1.4 items 2–3, (1.15), §1.5, (1.19)–(1.20), (3.2), (3.6)–(3.8), Remarks 3.9, Exercises 3.10–3.11, (3.12)–(3.15), Proposition 4.1; CGHS §3.1, Examples 3.1–3.2, (15), Lemma 3.3, §3.1.1, (19), (22)–(25), §3.3; HS05 (8) and "The chain complex"; HS06 Definitions 11.6–11.9; HT07 Definition 1.1, Theorem 7.20; LT12 Definition 1.1, Corollary 1.3, (6.4), (6.6); CGH0 Definition 4.1.1, (P1)–(P4), Proposition 4.1.2, Definition 4.3.1, Remark 4.3.2; CGH1 Lemma 2.1.2, §2.2, (2.2.1), §3.1, Definition 3.2.1, §3.3, §3.7, Lemma 6.2.3 and Theorem 6.2.4; CGH3 Lemma 6.3.2. About 70 locators opened; all support the statements as written, with the remarks C02 and C04.
- **Library.** 44 Tau Ceti and Mathlib names opened at the pins; all exist. Two are in files other than those cited (C03). `TauCeti.SmoothForm.IsStableHamiltonian` has fields `isClosed`, `isContact`, `ker_le_ker` and no orientation, as the Conventions say. `finite_setOf_closedOrbit_isPrimitive_and_period_le` assumes `[CompactSpace M]` and nondegeneracy up to the bound, as 1.2 uses it.
- **Duplication.** Searched the pinned Tau Ceti and every roadmap on main and at the open heads for embedded contact homology, ECH index, periodic Floer homology, orbit sets, Morse–Bott tori, relative first Chern number and relative intersection pairing, and stable Hamiltonian structures: no roadmap states any of them; Tau Ceti has the unoriented stable Hamiltonian predicate and return maps, which the design cites, and has no mapping-torus stable Hamiltonian theorem, no orbit sets and no writhe of braids around an orbit. Ownership against the open pull requests was checked through the open-roadmap search.
- Overlap check: read ContactGeometry, DGFloer, SymplecticFieldTheory (main), TaubesGromov, MorseNovikov, HeegaardFloer; nothing shared: Reeb orbits of contact forms and stable punctured maps stay with SymplecticFieldTheory, closed configurations with TaubesGromov, and the design's Scope section says so.
- **Organisation.** The layers do not follow one source: Layers 1–3 draw on Hut09 §2 and §4.1–4.2 in the order 2.1, 2.2, 2.4, 4.1 / 2.3, 2.6, 2.7 / 2.5, 2.7, 2.8, 4.2, and Layers 5–8 on HutLN, CGHS and CGH0–CGH3.
- **Headline theorems** (from the Summary): mapping tori are stable Hamiltonian; the ECH index is independent of `τ`, additive, with the ambiguity formula and parity; the ellipsoid formula; the fibre value and equal areas under monotonicity. Each is a stated target (1.1, 3.3, 3.3, 5.3). A design has no `Suggested.lean`, so the probes for padding and for statable headlines do not apply at this stage.
- Downstream use: the ECH index of 3.3, 6 clauses: orbit sets → 1.3; `H₂(Y, α, β)` → 1.4; `c_τ` → 3.1; `Q_τ` → 3.2 with 2.2–2.3; `μ_τ` → 2.1; independence of `τ` → 3.3.
- Downstream use: PFH spectral invariant `c_σ(φ)` (CGHS (25), the simplicity-conjecture consumer), 8 clauses: `Y_φ` and `(dt, ω_φ)` → 1.1; generators → 1.3; `H₂(Y_φ, α, d·γ₀)` → 1.4; grading `I(α, Z)` → 3.3, **no provider for `c_τ`, `Q_τ` at the end `γ₀`** (R01); currents → 4.2; differential and regular `J` → 5.3 (hypothesis, cited); action filtration → 8.2; `c_σ` → 8.2.
- Downstream use: hat ECH and its contact class (the Heegaard Floer consumer), 5 clauses: ECC → 5.1; `U_z` → 5.2; cone → 6.2; `∂∅ = 0`, `U_z∅ = 0` → 6.1, 5.2; page complexes and limits → 7.2.
- Source independence: 16 passages compared with 6 sources (Hut09 Definitions 2.1, 2.6, 2.11, 4.1–4.2, 4.5; Hut02 Definition 2.3; HutLN §1.4 item 2, §1.5, §3.8; CGHS §3.1.1, §3.3; CGH1 §2.2, §3.3; CGH0 §4.1; HS05 §2), none shared beyond what the mathematics forces (longest shared run about six words, "and no other ends" type clauses); largest share Hut09, 56 of 190 locators; contents compared with Hut09: independent.
- Research link: Layers 1–7 are the vocabulary in which Colin–Ghiggini–Honda (2012, arXiv; CGH1 Theorem 1.2.1) state HF = ECH, and Layers 3, 5, 8 that of the PFH spectral invariants Cristofaro-Gardiner–Humilière–Seyfaddini (2020) use for the simplicity conjecture; rests on the README's consumers section and CGHS §3, CGH1 §2.

## Not verifiable

- Lean elaboration: not available in this lane, and the design has no Lean file.
- Published numbering of CGH0–CGH3 and of LT12: only the arXiv versions were read; the manifest's version notes say the same.
- The appendix cited by HutLN for the overtwisted example and Taubes's isomorphism (HutLN Theorem 1.6) are cited through HutLN only; not opened.
- Automatic checks set aside as false positives: none.

## Source issues

- **Misprint** in HutLN at §3.8, definition of `K_η`: the source says pairs range over the moduli space times all of `Y`; it should be the moduli space times the path `η`; affects nothing.
- **Misprint** in CGH1 at §3.1, after the formula for `dα`: the source says the `t`-derivative of `β_t` equals minus `d_S f_t`; it should be plus `d_S f_t`, by contracting `dα` with `∂_t`; affects nothing.
- **Misprint** in CGH0 at Remark 4.3.2: the source says the perturbation parameter tends to one; it should tend to zero, as its condition (P4) states; affects nothing.
- **Error** in Hut02 at §2.1 with (7) and (11): the source says it uses the trivialization-difference convention later fixed in Hut09 (2.1); its formulas use the opposite one; affects a stated result; corrected in print at Hut09, footnote 5.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8290d84ab8d2038cdd7bdd708b3fff02ad3bd51e", "job": "REV-DESIGN-EmbeddedContactHomologyDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
