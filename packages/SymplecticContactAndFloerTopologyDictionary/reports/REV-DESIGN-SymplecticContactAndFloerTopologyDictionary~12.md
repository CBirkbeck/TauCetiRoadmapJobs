<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41651#issuecomment-7971876687 -->
Review (claude) of ed43836

Verdict: accepted

**Source independence:** 20 passages compared with 20 sources (ABE25, CHLS07, HKO26, GH18, AAO14, AAO08, AK22, GR24, CGHMP, MSi25, CGHM18, Hut14, EHK16, GPS20, KMOS07, LM18, Man03, EN18, Lin18, KLMM26), none shared beyond what the mathematics forces (the three conditions of an index pair, the chain-level description of `H₂(Y, α, β)`, the conditions on `𝓕`); largest share KMOS07, 30 of 222 source-key mentions in the layers; contents compared with KMOS07 §4: independent.

**Research link:** the capacity layers state the notions of Abbondandolo–Benedetti–Edtmair (2025), McDuff–Siegel (2025) and Haim-Kislev–Ostrover (2026); the Legendrian layers those of Ekholm–Honda–Kálmán (2016) and Casals–Gao (2024); the gauge layers those of Kronheimer–Mrowka–Ozsváth–Szabó (2007) and Manolescu (2003). Rests on the sources read (ABE25 §1, MSi25 §1.2b, HKO26 §1, EHK16 §1, KMOS07 §4, Man03 §§5–6) and the filed list of papers.

**Scope:** mainstream mathematics — symplectic and low-dimensional topology; headline sources AAO08 (Int. Math. Res. Not. 2008), KMOS07 (Ann. of Math. 165, 2007), Man03 (Geom. Topol. 7, 2003, read from the running head of the text); the first two venues as the References and the filed source list give them, not reopened at the publishers.

**Summary.** The design is accepted: the one finding of the last round is repaired, and the repaired passages survive a fresh adversarial pass. §5.3 now states the Maslov potential for a front-generic link, the chord degree asks in addition for a chord-generic link with no chord at a cusp point, and §5.4 fixes such a link. There is one small correction (the Morse–Bott sentence of §9.1 states less than the definition it cites and places it in another space) and one format note, neither blocking; both dependency checks pass and every sampled locator holds.

## Previous findings

| previous remark | status | repaired passage and evidence |
|---|---|---|
| F01 (P2), the cusp rule of §5.3 has a meaning only for a generic front | repaired | §5.3 opens "Let `Λ` be front-generic, so that each cusp point lies over a semicubical cusp of the front (§5.1): the two strands that end there lie over the same side of the cusp, one above the other near it, and they are different strands"; the degree paragraph opens "When `Λ` is also chord-generic and no Reeb chord ends at a cusp point"; §5.4 opens "Fix a `Λ` that is chord-generic and front-generic, with no Reeb chord ending at a cusp point (§5.3)"; `design/plan.json` carries the same hypotheses for 5.3 and 5.4. On the instance of the last round (projection `t ↦ (x₀ + t³, y₀ − t)`), I recomputed `z = z₀ + y₀t³ − ¾t⁴`, a `C¹` graph over `x` that is not `C²`, so that link is not front-generic and is excluded; it now stands as the last Check of §5.3. EN18 Remark 3.4 (EN18 lines 463–467) states the rule at the cusps of `F(Λ)`, and EN18 §2.1 (EN18 lines 237–239) describes fronts as having semicubical cusps. |
| C01, §7.1 did not say that WrappedFukayaCategoriesDictionary §1.1 uses the name for the finite-type notion | repaired | "WrappedFukayaCategoriesDictionary §1.1 uses the name in the same way, so a Liouville manifold in its sense is a Liouville manifold of finite type here". Read on main: that section defines a Liouville manifold as "the completion of a compact Liouville domain" and has the Checks "`T*ℝ` is not a Liouville manifold" and that the symplectization "is not a Liouville manifold". |
| C02, the Morse–Bott sentence cited KLMM26 Definition 3.6 for both cases | repaired as asked | "KLMM26 Definitions 3.6 and 3.8", in §9.1 and in the KLMM26 entry of `sources.toml`. Reading both definitions again shows a further mismatch, C01 below. |
| N01, `fourierCoeff` without its namespace | repaired | `AddCircle.fourierCoeff` in the *Needs* line of §2.4 and in the Mathlib contract; at the pin the definition stands inside `namespace AddCircle` of `Mathlib/Analysis/Fourier/AddCircle.lean`. |

No remark of the last repair was marked not actionable, and no maintainer note was left for this roadmap.

## C01 — The Morse–Bott sentence of §9.1 gives two of the three conditions of the definition it cites, and places KLMM26's submanifolds in the blown-up space

A reader who takes the sentence as the definition gets a notion with fewer conditions than Lin18's, attributed to Lin18. §9.1 (line 1421) says that in the Morse–Bott version "the critical set is a union of closed submanifolds of `B^σ(Y, s)`, each consisting entirely of reducibles or of irreducibles, whose normal Hessians are invertible (Lin18 Chapter 2, Definitions 1.1 and 1.2; KLMM26 Definitions 3.6 and 3.8)". Lin18 Chapter 2, Definition 1.2 (Lin18 lines 1246–1255) has a third condition for a reducible submanifold: its blow-down is a Morse–Bott submanifold in the sense of Definition 1.1, and the blow-down restricted to it is a fibration. And KLMM26 Definitions 3.6 and 3.8 (KLMM26 lines 1364–1371 and 1444–1449) are stated before the blow-up: for finite-dimensional submanifolds of the irreducible part `B*(Y, s)` and of the reducible locus `B^red(Y, s)`, through the Hessian of the unperturbed functional there.

I could not decide whether the third condition follows from the other two for the whole critical set, so this is not raised as a missing hypothesis; the Check on `ℂP^{m−1}` in §9.1 satisfies it (the blow-down is one point). The smallest change is one clause and one preposition: after "whose normal Hessians are invertible" add "and, for a reducible one, whose blow-down is a Morse–Bott submanifold downstairs over which it fibres (Lin18 Chapter 2, Definitions 1.1 and 1.2)", and cite KLMM26 as "KLMM26 Definitions 3.6 and 3.8 state the condition before blowing up, on `B*(Y, s)` and on the reducible locus".

## N01 — The front of the negative-control Check of §5.3 is written with `(x − x₀)^{4/3}`

For `x < x₀` the intended value is `|x − x₀|^{4/3}` (it is `t⁴` with `t³ = x − x₀`); writing the absolute value removes the doubt (line 812).

## Questions for the author

- The Summary names the research the vocabulary serves but no roadmap that will state a result with it, and the plan lists no consumer. If a later roadmap is intended as the reader of these sections (the filed text of board issue 41461 says only "a later roadmap on the same subject"), would its name and its headline belong in the first two sentences? Nothing in the files names one, so I propose none.

## Verified sound

The design has 10 layers and 39 targets. There is no `Suggested.lean` at the design stage and elaboration is not available (this lane does not elaborate; say so in the report): no build, binder comparison or one-tactic probe is claimed. The README holds no machine path, pull-request number, job id, round label, LaTeX delimiter, `set_option`, executable procedure or gap token. The 35 works of the References are the 35 entries of `sources.toml` (30 certified, 5 uncertified), which holds no local path.

Headline statements of the Summary: (1) the action and period of the closed characteristics on `∂Ē(a)` and `c_EHZ(Ē(a)) = min_j a_j` (§§2.1–2.2); (2) the gauge change `2π²([u] ∪ c₁(s))[Y]` of the Chern–Simons–Dirac functional (§8.4); (3) no irreducible trajectory leaves a boundary-stable point or arrives at a boundary-unstable one (§9.2). Each is stated in its layer with the same hypotheses.

### Adversarial computations

The rows cover the repaired passages, the sampled targets, the headlines and the sections the last round's table did not carry (1.1–1.3, 1.5, 5.2, 6.2, 8.1–8.3, 10.1). The values are mine, computed this round.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.3 opening (repaired): front-generic gives an upper and a lower strand at every cusp point | zero of `dx` of order 2, 3; a component with one cusp point | order 2: `x − x₀ ∼ at²`, `z − z₀ − y₀(x − x₀) ∼ ⅔ a y₁ t³`, opposite signs for `±t`, same side of `x₀`; order 3: `C¹` graph, opposite sides; `x` not constant on a compact component (a curve with `dx ≡ 0` has `dz = 0` and is a line in `y`), so max and min of `x` are two cusp points | holds | none |
| 5.3 negative control (new Check) | projection `(x₀ + t³, y₀ − t)` at `x₀ = ±½` | `dz = 3t²(y₀ − t)dt`, `z = z₀ + y₀t³ − ¾t⁴`; unknot's upper branch `y = −3x(1 − x²)^{1/2}` has derivative `−3(1 − 2x²)(1 − x²)^{−1/2} < 0` at `±½`, matching `y` decreasing in `x`; potentials `(1,1,1,0)`, `(1,7,1,0)`: degrees `1 − 0 + 1 − 1 = 1` and `7` | Check true; link excluded | N01 |
| 5.3 chord degree | unknot; right cusp of a resolution; front crossing | unknot `1 − 0 + 1 − 1 = 1`; right cusp: upper minus lower `1`, local maximum, degree `1`; crossing: upper strand at the chord is the one of more negative slope, slopes swap at a maximum of the difference, `m(a₋) − m(a₊) + 1 − 1` | agrees with EN18 Remark 3.4 | none |
| 5.3 base point degree | one base point, rotation `ρ` | cusps up add `1`, down subtract `1`: total `U − D = −2ρ`; EN18 §3.1 has `−2 rot` (EN18 line 342) | agrees | none |
| 5.2 `rot` in the front (repaired) | unknot `(cos θ, −(3/2) sin 2θ, sin³θ)` | tangent of the projection `(−sin θ, −3 cos 2θ)` never zero, figure eight, winding `0`; `½(1 − 1) = 0`; `tb = 0 − 1 = −1` | agrees | none |
| 5.4 hypotheses (repaired) | standard unknot | cusps at `x = ±1` with `z ∼ ±(2(1 − x))^{3/2}`, semicubical; one transverse double point at `θ = π/2, 3π/2`; chord at `x = 0`, not a cusp point | the unknot Checks still apply | none |
| 5.4–5.5 | `∂a = 1 + t^{−1}`; graded commutator | `ε(t) = −1`; `∂[x, y] = [∂x, y] + (−1)^{|x|}[x, ∂y]` expanded term by term; `[a, a] = 2a²` for odd `a` | agrees | none |
| 7.1 (clause added) | `T*ℝ`; symplectization; `T*[0, 1]` | zero section fixed, closed and open in itself inside a domain, so a domain meeting it contains `ℝ`; WrappedFukayaCategoriesDictionary §1.1 "not a Liouville manifold"; its §3.1 treats `T*[0, 1]` as a sector | the two roadmaps agree once translated | none |
| 9.1 Morse–Bott sentence (locator changed) | Lin18 Definition 1.2; KLMM26 Definitions 3.6, 3.8; `ℂP^{m−1}` over one reducible | three conditions in Lin18, two in the README; KLMM26 on `B*` and `B^red`; blow-down of `ℂP^{m−1}` a point | sentence incomplete | C01 |
| 1.1 model domains | `E(1, 2)`; ball; cylinder; `n = 1` | `N_k = 1, 2, 2, 3, 4, 4`; `⌈k/n⌉πr²`; `kπr²`; `vol = (πⁿ/n!) Π(a_j/π) = Πa_j/n!`, so `x/2` and `(πr²)²/2`; inclusion iff `a ≤ a′` by coordinate lines | agrees | none |
| 1.2 capacities | `d` of §1.4; `S = diag(2, ½)` on `z₁`; `n = 1` | `ψ⁻¹` continuous, so `ψ(A)` bounded forces `A` bounded; `d(B) = π`, `d(Z) = 2π`, `d(E(a)) = min a_j`; inradius of `S(B(1))` is `½`, giving `π ≤ π/4`; `n = 1`: `Z(1) = B(1)` | `1`-normalized, not normalized, for `n ≥ 2` only | none |
| 1.3 Gromov width | `(M, sω)`; `E(a)` | `(B(r), ω₀/s) ≅ (B(r/√s), ω₀)`, so `w(M, sω) = s w`; ball of area `min a_j` inside `E(a)` | agrees | none |
| 1.4 cylindrical capacity | `P(a)`; `B²(r)` | permutation carries `P(a)` into `{π|z₁|² < a_j}`; area gives `πr²` | agrees | none |
| 1.5 Hofer–Zehnder | `F = f(π|z|²)`; `sσ`; annulus | `ι_X(dx ∧ dy) = a dy − b dx = 2πf′(x dx + y dy)` gives `X_F = 2πf′(y∂_x − x∂_y)`, period `1/|f′| > 1`; `ι_X(sσ) = d(sF)`; fewer excluded orbits give the inequality with the contractible capacity | agrees with `TauCeti.IsHZNormalized` as read at the pin | none |
| 2.1–2.2 headline | `Ē(1, 2)`; reversed loop; polydisc face; sandwich | `γ̇_j = (2πi/a_j)z_j = J(2πz_j/a_j)`; action `T Σπ|z_j|²/a_j = T`; closes iff `T/a_j ∈ ℤ`; reversed `−T`; face loop `π`; `s²c ≤ c(int K) ≤ t²c` | agrees | none |
| 2.5 Ekeland–Hofer | ball `n = 2`; `H_s` | `⌈k/2⌉π = ⌊(k + 1)/2⌋π`: `π, π, 2π`; slope of `s²H(z/s)` is `a` | agrees with CHLS07 §2.3.1 | none |
| 3.1 embedding function | `x = 1`; `X = E(1, 1)`; `X = ∅` | `c_X(1) = 1/w(X)` since `w(X, λω) = λw(X)`; `√x ≤ c ≤ x`; `inf ∅ = ∞ = 1/0` | agrees | none |
| 3.3 staircases | model on `[1, 2)`; corner at every integer | limit `1 + Σ_{k even} 2^{−k−1} = 5/3`; integer corners: infinitely many non-smooth points, finitely many on each bounded interval | the two notions differ as stated | none |
| 3.4 stabilization | `N = 0`; rescaling | `(E(1, x) × ℂ^N, ω₀/λ) ≅ E(1/λ, x/λ) × ℂ^N` and `(ℂ^N, ω₀/λ) ≅ (ℂ^N, ω₀)`; `N = 0` gives `c_X` | agrees; MSi25 (1.3.1) has `N ≥ 1` | none |
| 4.3 relative Chern number | disc, `τ` and `zτ`; trivial cylinder; twisting | `0` and `1`; `0`; `∂S` covers `α_i` with degree `m_i` and `β_j` with `−n_j`, so the change is `Σm_id_i − Σn_je_j` | agrees with the third Check of §4.1 | none |
| 6.1 cobordisms | trivial cylinder | `e^sα₀` vanishes on `ℝ × Λ`, primitive constant | agrees with EHK16 Definition 1.1 | none |
| 6.2 local model | `X = (−ix, iy)`; `x = ae^{iφ₁}`, `y = ae^{iφ₂}`; `|w| = ε`; balanced graphs | `JX = (x, −y)`, `ι_Xω₀ = ⟨(x, −y), ·⟩ = dµ`; `λ₀ = ½a²d(φ₁ + φ₂)`; `d(½|w| d arg w) = ½|w|^{−1}dA`; period `πε = ½∫_{|w|<ε}|w|^{−1}dA`; `(|x|² + |y|²)² = 4µ² + 4|π|²`; `wind_C = −1` on `Ω₁`, `+1` on `Ω₂(s)`, the latter integral increasing to `∞`; thimble over `[0, iε]` is the plane `y = i x̄` | sign, exactness and balance agree | none |
| 6.2 exactness under surgery | change of the primitive; mirror `s = 0` | `∫_{ℓ₋} − ∫_{ℓ₊} = −∮_C = −½∫wind_C|w|^{−1}dA`; circle `|w| = δ` contributes `wind_C(0)πδ` on each side; mirror `+½∫_{Ω₁}|w|^{−1}dA > 0` | agrees | none |
| 6.3 merodromy | disc with two marked points | `H₁ ≅ ℤ`, `A_η = v₁/v₂`; `H₀(∂L, P) = 0` gives the surjection onto `H₁(L, ∂L)` | agrees | none |
| 7.2 polygons | `k = 2`; exact Lagrangians | `dim R₃ = 0`; `Σ_i(f_i(x_{i+1}) − f_i(x_i)) = Σ_j(f_{j−1} − f_j)(x_j)` | agrees | none |
| 8.1–8.2 | `L(p, q)`; `Cl(ℝ³)` | `H² ≅ H₁ = ℤ/p`, `H¹ = 0`; `(e₁e₂e₃)² = (e₁e₂)²e₃² = (−1)(−1) = 1`, central; `−ρ` gives `−1` | agrees | none |
| 8.3 gauge group and Coulomb slice | `u = e^f`; `S³ ⊔ S³` | `u·(a, φ) = (a − df, e^fφ)`; `d*(a − dGd*a) = 0`; stabilizer `(1, e^{iθ})` of an irreducible configuration on a disconnected `Y` | agrees with LM18 §§3.1–3.2 | none |
| 8.4 headline | `h = 2πiη`, `F = −2πiϕ`; variation `c` | change `¼∫h ∧ (2F₀ + dβ) = ½∫h ∧ F₀ = 2π²∫η ∧ ϕ`; first variation `−½∫c ∧ F = ½⟨c, ∗F⟩` for imaginary forms | agrees | none |
| 8.5 blow-up | `(B, 2, ψ)`; `S³ ⊔ S³` | blow-down `(B, 2ψ)`, inverse `(B, 2, ψ)`; single `r`: stabilizer `(1, e^{iθ})` | agrees with KMOS07 §4.1 | none |
| 9.2 headline | `ṙ = −λr` | `r(t) = r₀e^{−λt}`, unbounded as `t → −∞` for `λ > 0` unless `r ≡ 0` | agrees | none |
| 9.4 | `S³` | `j` has degree `0` (KMOS07 §2.4), supports `≥ [ξ₋]` and `≤ [ξ₋] − 1` are disjoint, so `j = 0` | agrees with KMOS07 Proposition 3.1 | none |
| 10.1 Conley index | `S = ∅`; attracting linear flow; hyperbolic linear flow; fixed points | `∅/∅` is a point; `N/∅ ≃ S⁰`; `D(V⁻) × D(V⁺)` modulo `S(V⁻) × D(V⁺)` is `(V⁻)⁺`; `Inv` and interiors restrict to `M^G` | agrees with Man03 §5 | none |

### Seeded source sample

Read in the cached versions the manifest records.

| sampled target | source read | outcome |
|---|---|---|
| 1.1 | GH18 §1, (1.1)–(1.3) (GH18 lines 71–88, 129); ABE25 §1 (ABE25 lines 190–201) | ellipsoids indexed by areas; the `k`-th term of the ordered multiset `{h a_j}` with repetitions |
| 1.2 | HKO26 Definition 1.1 (HKO26 lines 52–58); ABE25 §1 (ABE25 lines 42–59, 202–207); CHLS07 §2.1 (CHLS07 lines 156–186) | normalization `c(B) = c(Z) = π`; relative capacities and `k`-normalization; CHLS07 normalizes by `c(B) = 1` and takes restrictions of global symplectomorphisms as morphisms of open sets |
| 1.4 | ABE25 §1 (ABE25 lines 60–67); CHLS07 §3.2 heading | relative ball and cylindrical capacities, the smallest and largest normalized ones |
| 2.2 | AAO14 Lemma 2.4, Definition 2.6, Proposition 2.7 (AAO14 lines 252–255, 282–311); AAO08 Theorem 1.3 (AAO08 lines 160–162); AK22 Introduction, (3)–(4), definition of `c_SH`, Corollary (AK22 lines 172–201); HKO26 Theorem 1.3 (HKO26 line 129) | all found as described; AAO14's loops are piecewise smooth with `|A(γ)|`, as the README says |
| 2.5 | CHLS07 §2.3.1 (CHLS07 lines 272–298); GR24 Theorem 1.2 (GR24 lines 42–43); GH18 (1.3) | class `𝓕`, the minimax value, bounded and unbounded sets, values on ball and cylinder; equality with the Gutt–Hutchings capacities on star-shaped domains |
| 3.1 | CGHMP (1.1) (CGHMP lines 96–100); MSi25 §1.2b (1.2.3) (MSi25 lines 193–201); MS12 (1.1) (MS12 line 95) | both forms of the function; closed ellipsoids in MSi25 |
| 3.3 | CGHMP Definition 1.2 (CGHMP lines 105–106); MSi25 §1.2b (MSi25 lines 203–209) | infinitely many non-smooth points; the zigzag description |
| 3.4 | MSi25 (1.3.1) (MSi25 lines 287–288); CGHM18 §1 (CGHM18 lines 73–76) | found, with `N ≥ 1` |
| 4.3 | Hut14 §3.1–§3.2, Exercise 3.2 (Hut14 lines 1442–1495) | chains modulo boundaries; section constant in `τ`; representative in `[−1, 1] × Y`; parts (a), (b) |
| 6.1 | EHK16 Definition 1.1 (EHK16 lines 55–68) | direction from `Λ₊` to `Λ₋`, constants on the ends, compact core |
| 7.1 | GPS20 §2.2, Examples 2.2–2.3 (GPS20 lines 344–379) | finite-type definition; `T*Q` not one for noncompact `Q` |
| 7.2 | GPS20 §3.2, (3.31)–(3.34) (GPS20 lines 1650, 1715–1739) | strip-like ends and compatible families |
| 8.3 | KMOS07 §4.1 (KMOS07 lines 763–784); LM18 §§3.1–3.2 (LM18 lines 1128–1157) | half-integer Sobolev exponents; gauge action, normalized gauge group, global Coulomb projection with the Green's operator |
| 8.5 | KMOS07 §4.1 (KMOS07 lines 785–801) and §2.1 (KMOS07 line 147) | quadruples, boundary fibre a projective space, connected three-manifolds |
| 10.1 | Man03 §5, Theorem 4, Proposition 4 (Man03 lines 664–757) | index pairs, the three properties, the equivariant version |

Also opened for the repairs: EN18 §2.1, §3.1 and Remark 3.4; Lin18 Chapter 2, Definitions 1.1–1.2; KLMM26 Definitions 3.6 and 3.8; PT20 Lemma 4.14; CG24 Remark 4.5; KMOS07 §2.4, Propositions 2.6 and 3.1. No author-flagged unverified locator remains; no source was fetched and the manifest is unchanged.

### Suppliers, ownership and library names

Citations of the sections the repair changed (§§5.2, 5.3 and 9.1 cite no other roadmap):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | DGFloer §6.1 | `TauCetiRoadmap/DGFloer/README.md`, "6.1 Time-dependent flows, periodic orbits and the action functional" | yes | the action functional that `A_H` extends |
| 5.4 | DGAInfinity §1.1 | `TauCetiRoadmap/DGAInfinity/README.md`, "1.1 DG algebras" | yes | degree-one differential and `TauCeti.IsDGAlgebra`, as the regrading Check uses |
| 5.4 | SymplecticFieldTheory §0.3 | `TauCetiRoadmap/SymplecticFieldTheory/README.md`, "0.3 The free supercommutative algebra" | yes | over `ℚ`, "odd squares vanish", as the Check says |
| 5.4 | SymplecticFieldTheory §0.5 | same file, "0.5 Odd derivations of the orbit algebra" | yes | degree-one signed Leibniz rule |
| 7.1 | WrappedFukayaCategoriesDictionary §1.1 | `TauCetiRoadmap/WrappedFukayaCategoriesDictionary/README.md`, "1.1 Liouville manifolds and their skeleta" | yes | finite-type definition and the two Checks the new clause reads |
| 7.1 | WrappedFukayaCategoriesDictionary §3.1 | same file, "3.1 Liouville manifolds-with-boundary and Liouville sectors" | yes | sectors, with `T*[0, 1]` among its Checks |
| 7.1 | ContactGeometry §4.1 | `TauCetiRoadmap/SymplecticGeometry/ContactGeometry/README.md`, "4.1 The symplectization of a contact structure" | yes | heading read |
| 7.1 | ContactGeometry §4.3 | same file, "4.3 Liouville fields and collars of contact-type hypersurfaces" | yes | heading read |
| 7.1 | DGFloer §6.2 | `TauCetiRoadmap/DGFloer/README.md`, "6.2 Liouville domains" | yes | consumes `TauCeti.IsLiouvilleDomain` |

Every other cited section heading was opened on main and exists under the id cited: HeegaardFloer §§2.2, 2.4, 4.1, 4.6f, 5.2; DGFloer §§6.0, 6.4, 6.5, 7.4, 7.5; ConvexAnalysisAndDuality §3.7; GeneralizedCohomology §§2.4, 5.1, 5.7; CharacteristicClasses §§2.2, 2.3, 3.0; AlgebraicTopology §§2.1, 2.6, 6.4, 6.5; ContactGeometry §§2.1, 5.3; CotangentLagrangian §§2.2, 4.7; HamiltonianReduction §§R1a.1, R1a.4; SmoothBundlesConnections §§B4.2, B5.2; ClusterAlgebras §§1.1, 1.2; WrappedFukayaCategoriesDictionary §§4.1, 5.1–5.3, 6.1, 6.2; FukayaTheory §§2.1, 2.2; HamiltonianFloerOperations §2.2; PseudoholomorphicCurveAnalysis §2.2; SpinGeometry §§3.1–3.3, 6.1, 6.3; FourManifolds §4.1; SeibergWittenTheory §§1.2–1.4, 4.1, 4.3, 10.1. EmbeddedContactHomologyDictionary §§1.3, 1.4 and 3.1 were read at the head of its open pull request: §1.4 defines weighted links and `H₂(Y, α, β)` inside `H₂(Y, |α| ∪ |β|; ℤ)` with nonemptiness, the free transitive action and concatenation, and §3.1 the relative first Chern number of positively transverse weighted links, as §§4.2–4.3 report. SurfacesInFourManifolds §2.4 on main states the relative Euler class of a normal bundle with a boundary framing, as §4.1 says. No cited roadmap is later in the merge order or on the list of roadmaps never to cite.

Library declarations opened at the pins, each under the name and file the README gives: `Manifold.IsSmoothEmbedding`, `Flow`, `AddCircle.fourierCoeff`, and the Mathlib files named for `EuclideanSpace`, `MeasureTheory.volume`, `MeasureTheory.integral`, `AddCircle`, `FreeAlgebra`, `LaurentPolynomial`, `MvPolynomial`; in Tau Ceti `TauCeti.SmoothTwoForm.IsSymplecticMap`, `TauCeti.SmoothTwoForm.IsSymplectomorphism`, `TauCeti.IsHZNormalized` (smooth, compact support in the interior, nonnegative, zero on a nonempty open set: the three clauses §1.5 lists, plus smoothness), `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible`, `TauCeti.SmoothTwoForm.contractibleHZCapacity`, `TauCeti.contractibleHZCapacity_annulus_eq_top`, `TauCeti.SmoothTwoForm.hamiltonianVectorField`, `TauCeti.IsLiouvilleDomain`, `TauCeti.IsLiouvilleCompletion`, `TauCeti.IsDGAlgebra`, `TauCeti.DGAlgAugmentation`, `Flow.exitTime`.

Duplication by object. Searches of the roadmaps on main and of the open roadmap pull requests for the Conley index, index pairs and isolated invariant sets, the Gromov width, Maslov potentials, the Chekanov–Eliashberg algebra, Ekeland–Hofer capacities, ellipsoid embedding functions, merodromies, the blown-up configuration space and the Chern–Simons–Dirac functional find no statement of them. "Rational homology sphere" occurs on main only as a hypothesis (HeegaardFloer, GraphManifolds, CombinatorialHeegaardFloer), never as a defined class. GraphManifolds §2.4 has a relative Euler number of a Seifert piece, a different object; SurfacesInFourManifolds §2.4 has the normal-bundle case that §4.1 names. MorseTheory cites a paper on Conley pairs for a Lusternik–Schnirelmann bound and defines no index pair. The five sections the plan records as belonging with other roadmaps (§§4.1, 4.2, 8.1, 10.1, 10.2) are stated here, each saying where it belongs; no addition to another roadmap is made and nothing is left to be provided.

Overlap check: read EmbeddedContactHomologyDictionary, BauerFurutaInvariants, SkeinLasagnaModules, SymplecticGeometry, SurfacesInFourManifolds, WrappedFukayaCategoriesDictionary, HeegaardFloer, DGFloer; relative classes and relative first Chern numbers in three-manifolds for the plane field: EmbeddedContactHomologyDictionary (§§4.2–4.3 here are the forms in any dimension and for any bundle, and say so); relative Euler classes of normal bundles: SurfacesInFourManifolds §2.4 (§4.1 here is the general bundle); Liouville manifolds of finite type, sectors, branes and Floer complexes: WrappedFukayaCategoriesDictionary (§7.1 here owns the complete-field notion); nonsqueezing: HeegaardFloer; the `π₁`-sensitive capacity and symplectic homology: DGFloer; nothing shared with SkeinLasagnaModules or the open revision of SymplecticGeometry; BauerFurutaInvariants states in its scope that Seiberg–Witten Floer homotopy types of three-manifolds and the equivariant stable homotopy category are not its own.

The dependency check returned:

```text
candidate: SymplecticContactAndFloerTopologyDictionary is not in the merge order yet; checked as if placed after EmbeddedContactHomologyDictionary (the intake inserts it when its design is accepted)
depcheck: 84 roadmaps, 336 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Organisation. The layers are the roadmap's own four strands. The source cited most, KMOS07, is used in Layers 8–9; its §4 runs configuration space and blow-up, functional, four-manifolds, four-dimensional equations, transversality, compactness, three complexes, cobordism maps, while the README runs rational homology spheres, Spinᶜ structures, configurations, functional, blow-up, critical points, trajectories, complexes, groups, an order the *Needs* lines of §§8.3–9.4 force.

Downstream use: ellipsoid action and minimum, 5 clauses: finite positive axes → §1.1; loops in `J N_K` → §2.1 with ConvexAnalysisAndDuality §3.7; action → §2.1; periods `m a_j` → the ellipsoid Check of §2.1; minimum → §2.2, existence cited to AAO14 Proposition 2.7.

Downstream use: gauge-change formula, 5 clauses: Spinᶜ connection and `B^t` → §8.2; gauge action → §8.3; functional → §8.4; `c₁ = [(i/2π)F]` → Convention 8 and SeibergWittenTheory §1.4; cup product on `[Y]` → AlgebraicTopology §6.4.

Downstream use: reducible-end exclusion, 4 clauses: blown-up space, `Y` connected → §8.5; boundary-stable and boundary-unstable points → §9.1; trajectories and their limits → §9.2; the radial equation → §9.1.

Downstream use: grading of the Chekanov–Eliashberg algebra, 5 clauses: strands and cusp points → §5.1; front-generic `Λ` and the cusp rule → §5.3; chord-generic `Λ` with no chord at a cusp point → §§5.1, 5.3; chord degree → §5.3; even jumps → §§5.3–5.4.

Filed text: 25 sections compared; departures: none. The filed text of board issue 41461 is carried: capacities in §§1.3–2.5; embedding function, full filling, staircase and stabilization in §§3.1–3.4 (the filed staircase definition is the notion called staircase-shaped in §3.3, with CGHMP's wider notion, whose name it is in that source, beside it); relative first Chern number in §§4.1–4.3; Maslov potential in §5.3, `corrected: F01` of round 10, and with the filed "generic front" restored this round; the algebra in §5.4, whose added hypotheses are those the filed Maslov potential needs; surgery in §6.2; merodromy in §6.3, `corrected: F01` of rounds 8 and 9; Liouville manifolds and polygons in §§7.1–7.2; branes and Floer complexes `cited: WrappedFukayaCategoriesDictionary §6.1 with §§5.1–5.3, and §§6.2–6.5`; the monopole sections in §§8.2–10.3 with the corrections the earlier repair reports record.

## Not verifiable

- EH90, FR78, Che02, HZ94 and KM07 are settled as uncertified; their texts were not read, so the original Ekeland–Hofer and Fadell–Rabinowitz definitions, Chekanov's algebra and the integral signs of KM07 Definition 22.1.3 rest on the secondary sources cited beside them.
- Lean elaboration, binder comparison and the one-tactic probe: not available at the design stage.
- Whether Lin18's third Morse–Bott condition follows from the two the README states (C01): not decided.
- The locators of §6.2 into PT20 (Definitions 4.7, 4.10, 4.18, Lemmas 4.11–4.15) and CG24 (Definition 4.1, §4.4) were not all reopened this round; I read PT20 Lemma 4.14 and CG24 Remark 4.5 and recomputed the model. For the others, and for the locators of sections outside the sample, the earlier rounds' readings stand.
- The analytic theorems cited as such (nonsqueezing, existence of index pairs, regular perturbations, `∂² = 0`, invariance) are not proved by any computation above.

Automatic checks set aside as false positives: none.

Source independence: 20 passages compared with 20 sources (ABE25, CHLS07, HKO26, GH18, AAO14, AAO08, AK22, GR24, CGHMP, MSi25, CGHM18, Hut14, EHK16, GPS20, KMOS07, LM18, Man03, EN18, Lin18, KLMM26), none shared beyond what the mathematics forces (the three conditions of an index pair, the chain-level description of `H₂(Y, α, β)`, the conditions on `𝓕`); largest share KMOS07, 30 of 222 source-key mentions in the layers; contents compared with KMOS07 §4: independent.

Research link: the capacity layers state the notions of Abbondandolo–Benedetti–Edtmair (2025), McDuff–Siegel (2025) and Haim-Kislev–Ostrover (2026); the Legendrian layers those of Ekholm–Honda–Kálmán (2016) and Casals–Gao (2024); the gauge layers those of Kronheimer–Mrowka–Ozsváth–Szabó (2007) and Manolescu (2003). Rests on the sources read (ABE25 §1, MSi25 §1.2b, HKO26 §1, EHK16 §1, KMOS07 §4, Man03 §§5–6) and the filed list of papers.

Scope: mainstream mathematics — symplectic and low-dimensional topology; headline sources AAO08 (Int. Math. Res. Not. 2008), KMOS07 (Ann. of Math. 165, 2007), Man03 (Geom. Topol. 7, 2003, read from the running head of the text); the first two venues as the References and the filed source list give them, not reopened at the publishers.

## Source issues

- **Misprint** in EN18 at Remark 3.4, printed p. 12: the source says the base-point variable of a component has degree twice its rotation number; it should be minus twice, as in its own §3.1; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ed438369c9625d10f7af0405b19c97f72fa79cee", "job": "REV-DESIGN-SymplecticContactAndFloerTopologyDictionary~12", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
