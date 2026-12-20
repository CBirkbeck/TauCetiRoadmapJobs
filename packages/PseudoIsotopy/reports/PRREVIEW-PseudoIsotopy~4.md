# Review of PseudoIsotopy (pull request #7162 at 64451a0)
**Verdict:** needs changes

**Summary.** Needs changes. All eleven findings of the previous review are repaired except that the homomorphism χ of 4.3 is still given only by citation (now a small correction). Three new findings: Cerf's lemma in 1.2 is false for manifolds with boundary, because the pseudo-isotopies of Conventions 2 do not preserve the function space of Conventions 3; the first k-invariant `k₁ M`, on which the splitting statement of 4.3 rests, is defined neither here nor in any supplier; and the four `*Needs:*` citations of WhiteheadTorsionAndSCobordism name a roadmap that is not on main. There are eight small corrections and one format note. For the humans: Igusa's 1984 paper could not be read, and the order of this pull request and the WhiteheadTorsionAndSCobordism one is theirs to settle.

## R01 (P2) — For `∂M ≠ ∅`, Cerf's lemma in 1.2 is false as stated: `P(M)` of Conventions 2 does not act on `𝓕(M)` of Conventions 3, so `𝓔(M)` is not the orbit of `pr₂`.

Layer 4 works with compact M with boundary and takes `π₀ P(M) ≅ π₀ 𝓔(M)` from 1.2, so an implementer following 1.2 is stuck at its first step. Conventions 2 (line 50) asks of a pseudo-isotopy only `pr₂ ∘ f = pr₂` on `∂M × [0, 1]`; Conventions 3 (line 56) asks of a function in `𝓕(M)` that it equal `pr₂` on a neighbourhood of `∂M × [0, 1]`. Take `M = [0, 1]` and `g(x, t) = (x, t + ε x(1 − x) t(1 − t))` with ε small. Then `g` is a diffeomorphism of the square, `g(x, 0) = (x, 0)`, and `pr₂ ∘ g = pr₂` at `x = 0, 1`, so `g ∈ P(M)`; but `pr₂ ∘ g⁻¹ ≠ pr₂` at every point with `0 < x < 1`, `0 < t < 1`, so `g · pr₂ ∉ 𝓕(M)`. Hatcher–Wagoner avoid this by asking `f(x, t) = t` only for `x ∈ ∂M` (Chapter I, §1, p. 17; HatcherWagoner1973 lines 367–370); the README pairs their group with the frozen-collar function space of CerfTheory §1.3.

Smallest change: in Conventions 2 ask that `pr₂ ∘ f = pr₂` on a neighbourhood of `∂M × [0, 1]` (the section of 1.2 then lands in this group when the metric is a product near `∂M × [0, 1]`), and add to 1.1 the target that the inclusion of this group into Hatcher–Wagoner's is a homotopy equivalence (their Remark, Chapter I, p. 19, makes the same kind of identification). Alternatively state 1.2 for closed M and add that comparison as a target before Layer 4 uses it.

## R02 (P2) — The first k-invariant `k₁ M ∈ H³(π; π₂ M)` of 4.3 is defined nowhere: not in this README, and not in AlgebraicTopology §§8.19–8.20, which the Needs line cites "for the first k-invariant".

The Summary's second headline ("the sequence splits when the first k-invariant of M vanishes") and three sentences of 4.3 (lines 315–321) use `k₁ M`, so the hypothesis of the splitting statement has no provider. AlgebraicTopology §8.19 constructs the twisted Eilenberg–MacLane fibration `E(L, n) → K` and identifies its sections up to vertical homotopy with `H^n(|K|; L)`; §8.20 constructs the Postnikov sections `P_n K` and the model `P₁K ≃ N(Π₁|K|)`. Neither classifies `P₂K → P₁K` by a class in `H³`, and no roadmap on main defines a k-invariant for a space whose `π₁` acts on `π₂` (StableHomotopyKTheory's Postnikov towers are for abelian spaces).

Smallest change: add to 4.3 (or 4.1) the definition as a target, with its Needs on AlgebraicTopology §§8.19–8.20: the class in `H³(|P₁ Sing M|; π₂ M) = H³(π; π₂ M)` that classifies `P₂ → P₁`, and the statement actually used, that it vanishes exactly when `P₂ → P₁` has a section (the σ of `Θ_σ`). A Check that separates it from the zero class: `k₁(ℝP²)` is the nonzero element of `H³(ℤ/2; ℤ⁻) ≅ ℤ/2`.

## R03 (P2) — The `*Needs:*` lines of 2.4, 4.1 and 4.2 cite WhiteheadTorsionAndSCobordism, which is not a roadmap on main, so these needs cannot be scheduled.

The project schedules work from the Needs lines, and a need on a roadmap that main does not have blocks the three sections and everything after them. The citations are `§5.2` (line 205), `§1.1` (line 289) and `§§5.1–5.3` (line 300); the roadmap exists only in the open pull request that the description names as a dependency. At that head the sections exist and state what is used (table below), so nothing is wrong with the mathematics of the citations.

Two repairs: let that pull request merge first and then merge main into this branch, with no change of text; or state here, in a section of this roadmap's own, the three statements used (the handle chain complex over `ℤ[π]`, the Whitney trick with fundamental group, handle trading to two adjacent indices), saying that they belong in WhiteheadTorsionAndSCobordism Layer 5, and cite that section. Either way the `§1.1` of 4.1 can go: 4.1 defines `Wh₂` and `Wh₁⁺` and does not use `Wh(π)`.

## C01 — In 4.3, χ is "Igusa's homomorphism" with no locator in Igusa's 1984 paper, and only its `π₂ M`-component is described.

Exactness at `Wh₁⁺` is the statement `ker ρ = im χ`, so an implementer needs χ, including its `ℤ/2`-component and the map from `K₃(ℤ[π])` that precedes the cap product. Singh (§1, p. 3) and Igusa (arXiv:2110.09659v1, Introduction, p. 2, and §2, p. 14) name χ and refer to the 1984 paper for its formula. Say in 4.3 that the construction of χ is part of the target, and give the theorem or section of the 1984 paper (pp. 104–172 of the volume) that defines it. This is what remains of the previous review's R11; the realisation map ρ is now constructed.

## C02 — The route of 2.2 makes families transverse to jet strata only, and then "deduces" the curves of double values, triple points and isolated intersections, which are conditions on several critical points at once.

Transversality to strata of spatial jets at single points controls births, deaths and swallowtails. Coincidences of critical values need the second step that CerfTheory §2.5 uses for paths (perturbing by sums `Σ aᵢ βᵢ` of bump functions near the critical branches, with Sard). Add that step to the route; the Needs line already has its inputs.

## C03 — The swallowtail normal form in 2.1 has n variables, but by Conventions 2 the functions live on `M × [0, 1]` of dimension `n + 1`.

2.1 (line 129) copies Cerf's indexing, where n is the dimension of the triad (Chapter I, §3.1, p. 23); 3.2 says so explicitly, 2.1 does not, and 4.3 uses Hatcher–Wagoner's `n = dim M`. Say in 2.1 that n there is `dim (M × [0, 1])`, or shift the indices.

## C04 — In 3.4, "a diffeomorphism of `Dⁿ` is isotopic to one that is the identity on the ball of radius `1/2`" holds only for orientation-preserving diffeomorphisms.

A reflection is not isotopic to such a map. The clause justifies `π₀ Diff⁺(Dⁿ) = 0`, and Cerf's `Diff` is orientation-preserving by convention (Introduction, p. 7); add "orientation-preserving" (line 259).

## C05 — "Both outer groups vanish" (Summary, line 29, and 4.4, line 331) reads as `K₃(ℤ[π])` and `Wh₂(π)`, and `K₃(ℤ) ≅ ℤ/48` is not zero.

What is meant, and what 4.1 proves, is `Wh₁⁺(1; Γ) = 0` and `Wh₂(1) = 0`, the two neighbours of `π₀ P(M)`. Name them.

## C06 — The concordance theorem of 1.1 is a target with no source that proves it.

Cerf's Remarque 5 (p. 9) only recalls Hudson's result, and Hatcher–Wagoner (p. 19) invoke their reference [15] without stating the relative form that 1.1 asks for (embeddings agreeing near `∂Q`, isotopy rel a neighbourhood of `∂Q`). Add Hudson's papers to the References with the theorem number that gives the smooth relative statement, or give a route.

## C07 — Three Needs lines omit an input that the section's own route names.

3.2 uses the beak and swallowtail lemmas but lists only §3.1 (add §2.4). 3.4 uses the exact sequence of the restriction `Diff(Dⁿ) → Diff(Sⁿ⁻¹)` and isotopy extension but lists no GeometricTopology section (§3.3 has the restriction fibration, for a boundaryless target). 1.1 starts from an index-ordered Morse function, which needs CerfTheory §3.2 (general position of the gradient-like field) together with the reordering move of §3.2a.

## C08 — The description calls the CerfTheory edits of #7146 "open"; they are on main and in this branch.

"(section numbers as on main, which the open CerfTheory edits in … do not renumber)" can read "(section numbers as on main)". The supplier list could also say that DifferentialGeometry supplies Sard's theorem as well as flows.

## N01 — 3.4 never says what `Γₙ` is.

One clause would do: the cokernel of `π₀ Diff⁺(Dⁿ) → π₀ Diff⁺(Sⁿ⁻¹)`, as the exact sequence quoted there implies.

## Verified sound

Previous findings at this head: R01 repaired (4.1 now starts from `Γ[π] = ⊕_σ Γ`); R02 repaired (3.1 states path-connectedness of `𝒪` for every compact triad); R03 repaired (2.3 asks for Theorem 3.1 and partial general position, and says Probable Theorem 4.1 is not used); R04 repaired (1.1 proves the concordance theorem and routes Lemma 1.1 through it); R05 repaired (3.2: `n ≥ 6`, V simply connected, `2 ≤ i ≤ n − 3`); R06 repaired (3.4: `π₁ Diff⁺(Sⁿ⁻¹)` maps onto `Γₙ₊₁`, with the sequence); R07 repaired (Check of 2.4, compared with the figure on Cerf's p. 12); R08 repaired ("of dimension at least six"); R09 repaired (K2SymbolsBrauer §§6.12, 12.10); R10 repaired (`natCard_zerothHomotopy_diff_closedBall`); R11 partly (ρ constructed; χ by citation: C01). C01–C07 and N01 repaired; the question on the Check of 3.4 is answered by the new text (Hatcher–Wagoner, p. 12).

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions 2–3, 1.2 Cerf's lemma | M = [0,1], g(x,t) = (x, t + εx(1−x)t(1−t)) | g ∈ P(M); pr₂∘g⁻¹ ≠ pr₂ on 0<x<1, 0<t<1, so not in 𝓕(M); HW's 𝓕 asks f = t on ∂M only | false for ∂M ≠ ∅ | R01 |
| 1.1 `P(pt)`, Check | M a point | {f : f(0)=0, f(1)=1, f′>0}, convex | true | none |
| 1.1 concordance theorem | dim Q = 0, dim N = 3; ∂Q = ∅ | arc in N×I of dimension 4 unknots; "agree near ∂Q" vacuous; Cerf p. 9 only recalls it | plausible, unsourced | C06 |
| 1.1 HW Lemma 1.1 route | dim M = 6, k = 3 | A: handle index ≤ 2, core codim ≥ 4; B dually index ≤ 3, codim ≥ 3; supports meet in f⁻¹(c)×I where both are identity | holds; matches HW p. 19 | C07 |
| 1.2 stacking | f = g = pr₂ | (2t)/2 = t for t ≤ 1/2 and (1 + 2t − 1)/2 = t for t ≥ 1/2: pr₂ # pr₂ = pr₂ | consistent; HW p. 18 | none |
| 1.2 Check | h-cobordism of dim ≥ 6 | 𝓔 ≠ ∅ ⟺ product ⟺ τ = 0 by WT §5.4 (n+1 ≥ 6) | true | none |
| 2.1 six types, normal forms | Cerf p. 23, p. 25 | a1, a2, b1, b2, c1, c2 as listed; Cerf's n = dim W, README's n = dim M | list matches; index off | C03 |
| 2.1 Checks | x⁴+sx²+tx; three points on a level | disc(4x³+2sx+t) = −16(8s³+27t²); 3 − 1 = 2 | true | none |
| 2.2 order-four transversality | swallowtail, corank 2, D³=D⁴=0 | codim 2, 3, 3: order 4 detects the first, the others avoided by 2 parameters; value coincidences not jet conditions | statement fine; route short | C02 |
| 2.3 locators | HW I §§3–8 | Thm 3.1 p. 42; §4 pp. 51–53 with Probable Thm 4.1 p. 52; §5 p. 54; §6 p. 62; Lemma 7.1 p. 65; Prop 8.1 p. 68; Prop 8.2 p. 70 | match | none |
| 2.4 Check | figure, Cerf p. 12 | swallowtail picture → single arc; eye → nothing is uniqueness of deaths | true | none |
| 3.1 Théorème 1 | pr₂ and a function with one cancelling pair | both in 𝒪, joined through a birth stratum in 𝒪¹; Cerf p. 96, any compact triad | true | none |
| 3.2 Théorème 2 | Cerf p. 100 | W = V×I, n ≥ 6, π₁V = 0, 2 ≤ i ≤ n−3 on both sides | match | C07 |
| 3.4 Théorème 0 / Lean | n = 4, 5; V = S⁵ | Cerf p. 8: compact, no boundary, π₁ = 0, dim ≥ 5; Lean: CompactSpace, T2Space, model 𝓡 n, SimplyConnectedSpace, 5 ≤ n | match | none |
| 3.4 Corollaire 2 | n = 6; a reflection of Dⁿ | sequence gives π₁Diff⁺S⁵ ↠ π₀Diff⁺S⁶ ≅ Γ₇; reflection not isotopic to a map fixing a ball | clauses true; one sentence too wide | C04, N01 |
| disc theorem in Lean | n = 6; orientation | π₀Diff(Dⁿ) = ℤ/2 × π₀Diff⁺(Dⁿ), so card 2 ⟺ π₀Diff⁺ = 0; `simp`, `rfl` fail | matches 3.4 | none |
| 4.1 `Wh₁⁺` | π = Γ = ℤ/2; π = 1; π = D∞ | (ℤ/2)²/⟨b·1⟩ = ℤ/2; 0; one ℤ/2 per nontrivial class, infinitely many | agrees with 4.4 Check and HW p. 12 | none |
| 4.1 `Wh₂(1) = 0` | π = 1 | w₁₂(1)⁴ ∈ W(±1) generates K₂(ℤ) (K2SymbolsBrauer §§6.12, 12.10) | true | none |
| 4.2 Σ | HW p. 11, p. 126, p. 211 | homomorphism for any compact connected M; surjective n ≥ 5 | match | none |
| 4.3 ρ | HW VII Prop 5, p. 227 | 3 ≤ i ≤ n−2, n = dim M, invariant in (ℤ/2×π₂M)[π₁M] on both sides | match | none |
| 4.3 exact sequence, χ, k₁ | Singh p. 3; Igusa p. 2, p. 14; π = 1 | dim ≥ 6, χ = 0 and splitting when k₁ = 0 match; π = 1: 0 → π₀P → 0; K₃(ℤ) = ℤ/48 ≠ 0; k₁ undefined | statement supported; gaps | R02, C01, C05 |
| `PseudoIsotopyGroup` | closed V | RelativeDiff of V×[0,1] fixing {p.2 = 0}: Cerf's Définition 2; `inferInstance` gives the group | matches Conventions 2 | none |
| `connectedSpace_pseudoIsotopy` | `infer_instance`, `simp` | both fail | not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CerfTheory §§1.1–1.3, 3.2a | yes (main) | yes | index-ordering also needs §3.2 (C07) |
| 1.1 | GeometricTopology §§3.1–3.3 | yes (main) | yes | Diff(M), families, isotopy extension |
| 1.2 | CerfTheory §§1.3, 2.6 | yes | yes | cornered triads; lifting critical-point-free paths |
| 1.2 | DifferentialGeometry Layer 3 | yes | yes | flows |
| 1.2 Check | WhiteheadTorsionAndSCobordism §5.4 | open pull request only | yes, n+1 ≥ 6 | R03 |
| 2.1 | CerfTheory §§2.1–2.3, 2.5 | yes | yes | §2.2 family normal form; §2.5 cubic-perturbation genericity |
| 2.2 | CerfTheory §§2.4–2.5 | yes | yes | |
| 2.2 | DifferentialGeometry §10.2 | yes | yes | Sard |
| 2.3 | CerfTheory §§3.1–3.4 | yes | yes | |
| 2.4 | CerfTheory §§3.2a, 3.4 | yes | yes | |
| 2.4 | WhiteheadTorsionAndSCobordism §5.2 | open pull request only | yes | R03 |
| 3.1 | CerfTheory §§2.5, 3.2a | yes | yes | |
| 3.3 | AlgebraicKTheory §§1.1–1.3 | yes | yes | |
| 4.1 | AlgebraicKTheory §§5.1–5.2 | yes | yes | |
| 4.1 | K2SymbolsBrauer §§6.12, 12.10 | yes | yes | `{−1,−1}_n = w_12(1)⁴` over ℤ; K₂(ℤ) of order two |
| 4.1 | WhiteheadTorsionAndSCobordism §1.1 | open pull request only | section exists; not used by 4.1 | R03 |
| 4.2 | WhiteheadTorsionAndSCobordism §§5.1–5.3 | open pull request only | yes | R03 |
| 4.2 | CerfTheory §3.2a | yes | yes | |
| 4.3 | GeneralAlgebraicKTheory Layer 3 | yes | yes | K-groups of rings |
| 4.3 | AlgebraicTopology §§8.19–8.20 | yes | no k-invariant there | R02 |

- Source locators checked against the text: 24 in Cerf1970 (numdam scan, with the figure of p. 12), 31 in HatcherWagoner1973 (numdam scan), 3 in Singh2021 (arXiv v3), 2 in Igusa2021 (arXiv v1). Witnesses: Cerf1970 lines 125–150, 177–203, 697–785, 3100–3123, 3251–3267, 5306; HatcherWagoner1973 lines 178–228, 231–251, 367–430, 488–494, 633–638, 989, 1248–1259, 1517, 1638, 1888, 5238–5240; Singh2021 lines 95–108, 1363–1367; Igusa2021 lines 49–52, 567–579.
- Library declarations opened at the pins: `TauCeti.RelativeDiff` (Geometry/Diffeomorphism/FixingSubgroup/Basic.lean), `TauCeti.Diff` (Geometry/Diffeomorphism/Group.lean), `TauCeti.Diffeotopy` (Geometry/Diffeomorphism/Diffeotopy/Basic.lean), `TauCeti.instIsManifoldClosedBall` (Geometry/Manifold/Instances/ClosedBall/Basic.lean), `TauCeti.SteinbergGroup` (LinearAlgebra/Matrix/GeneralLinearGroup/Steinberg/Basic.lean), `TauCeti.AlgebraicK2` (…/Steinberg/K2.lean). No pseudo-isotopy group, `Wh₂` or `K₃` at the pins.
- Cross-roadmap citations resolved: the 20 rows above; also KirbyCalculus and TopologicalManifolds at their open heads cite PseudoIsotopy §§2.2–2.4 and §3.4, which exist with those subjects.
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. Section check: four lines, `WhiteheadTorsionAndSCobordism §5.2` (README line 205), `§1.1` (289), `§5.1` and `§5.3` (300), each "no roadmap has that name" (R03); no cycle, no section without a Needs line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning. `#check @` of the three declarations in one test file: the elaborated types equal the README statements, no binder lost, nothing changed. One-tactic probes (`infer_instance`, `simp`, `rfl`) fail on both theorems.
- Nothing outside the folder is changed by the pull request. `metadata.toml` has `topic = "math.GT"` and `core = true`.
- Headline theorems: Cerf's pseudo-isotopy theorem (stated), the disc corollary (stated), the Hatcher–Wagoner–Igusa sequence (named in the module docstring as not statable: no `K₃`, and Σ, ρ, χ are constructions).

Downstream use: Cerf's pseudo-isotopy theorem (Summary, 3.4), 6 clauses: V closed → `CompactSpace`, `T2Space`, model `𝓡 n`; simply connected → `SimplyConnectedSpace`; dim ≥ 5 → `5 ≤ n`; P(V) → `PseudoIsotopyGroup` on `TauCeti.RelativeDiff`; topology → the scoped weak Whitney instance; connected → `ConnectedSpace`.

Downstream use: `π₀ Diff⁺(Dⁿ) = 0` for n ≥ 6 (Summary, 3.4), 4 clauses: Dⁿ → `TauCeti.instIsManifoldClosedBall`; Diff(Dⁿ) with topology → `TauCeti.Diff`; orientation → the two-component form; n ≥ 6 → `6 ≤ n`.

Downstream use: Hatcher–Wagoner–Igusa sequence (Summary, 4.3), 12 clauses: M compact connected, dim ≥ 6 → Mathlib; P(M) with boundary → Conventions 2, 1.1; π₀P(M) ≅ π₀𝓔(M) → 1.2 (fails for ∂M ≠ ∅, R01); K₃(ℤ[π]) → GeneralAlgebraicKTheory Layer 3; Wh₂, Wh₁⁺ → 4.1; Σ → 4.2; ρ → 4.3; χ → 4.3 by citation (C01); k₁M → none (R02); section of P₂ → P₁ → AlgebraicTopology §8.20; Θ_σ → 4.3.

Overlap check: read CerfTheory (main and its open revision), KirbyCalculus, TopologicalManifolds, KnottedSurfaceMovies, GaugeQuiltFieldTheory, WhiteheadTorsionAndSCobordism and FourManifolds. Shared objects and owners: one-parameter strata, generic paths and handle moves (CerfTheory, cited; its scope leaves two-parameter theory outside); Whitehead group, handle chain complex, s-cobordism theorem (WhiteheadTorsionAndSCobordism, cited); four-dimensional stable pseudo-isotopy (FourManifolds, excluded here); `π₀ Diff(Sⁿ⁻¹) ≅ Γₙ` (this roadmap; TopologicalManifolds cites §3.4). Nothing else shared.

Source independence: 9 passages compared with 4 sources (Conventions 2, the route of 1.1, 1.2, the list of 2.1, 2.3, 3.1, 3.2, 4.1, 4.3), none shared beyond definitions and short lists the mathematics forces; largest share HatcherWagoner1973, about 43 of 76 locators; contents compared with HatcherWagoner1973 and Cerf1970: independent (Hatcher–Wagoner's Chapter I is spread over 1.1–2.3, Chapter V precedes Chapters II–IV here, Layer 2 interleaves both sources; the order 3.1 → 3.4 and 4.1 → 4.4 is forced by the Needs lines).

Research link: Layers 3–4 are Cerf's pseudo-isotopy theorem (Cerf 1970) and the Hatcher–Wagoner obstructions with Igusa's correction (Hatcher–Wagoner 1973; Igusa 1984), which Singh (2021) and Igusa (2021) use to realise pseudo-isotopies of 4-manifolds not isotopic to the identity. Rests on Singh2021 §1 and Igusa2021, Introduction.

Scope: mainstream mathematics — Cerf, Publ. Math. IHÉS 39 (1970), and Hatcher–Wagoner, Astérisque 6 (SMF, 1973), carry the theorem and the obstructions (venues read on the numdam scans); Igusa, Lecture Notes in Math. 1046 (Springer, 1984), carries the corrected sequence (venue from Igusa's 2021 bibliography; text not read). No cited author is the pull request's author.

## Not verifiable

- Igusa 1984 (Lecture Notes in Math. 1046, pp. 104–172): paywalled, no legal copy found; the sequence and χ were checked only against Singh2021 §1 and Igusa2021 pp. 2 and 14.
- Hudson's concordance theorem (Hatcher–Wagoner's reference [15]): not read; the relative smooth form stated in 1.1 was not checked against a source.
- Siebenmann's torsion invariant (Cerf's reference [15]): not read; the Check of 3.4 was checked against Cerf, Remarque 6, and Hatcher–Wagoner, p. 12, only.

## Source issues

- **Error** in HatcherWagoner1973 at the main theorem, Introduction, p. 11: the source says Σ ⊕ Θ is an isomorphism for every connected compact M of dimension ≥ 7 (≥ 6 by the note added in proof); it should assume the first k-invariant of M vanishes, since Θ is defined on all of π₀P(M) only then; affects a stated result; corrected in print at Igusa, Lecture Notes in Math. 1046 (1984), as restated in Singh §1 and §8.
- **Misprint** in Igusa2021 at §2, p. 14: the source says the exact sequence there has the term π₁P(M); it should be π₀P(M), as in sequence (0.2) of its Introduction, p. 2; affects nothing.

## For the human reviewers

- The exact sequence of 4.3, a headline, and its map χ rest on Igusa (Lecture Notes in Math. 1046, 1984), which could not be read; they were checked only against the restatements in Singh2021 §1 and Igusa2021.
- Four Needs citations (README lines 205, 289, 300) are of WhiteheadTorsionAndSCobordism, which exists only in the open pull request the description names. Whether this pull request waits for that one or restates what it uses is a decision on the merge order.
