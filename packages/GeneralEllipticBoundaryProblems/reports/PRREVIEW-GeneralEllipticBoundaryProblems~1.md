# Review of GeneralEllipticBoundaryProblems (pull request #4870 at 89524f1)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the locators into Agranovich–Vishik and into Wloka–Rowley–Lawruk point at sections and chapters that do not contain the statements, so the Fredholm property of §5.1 has no citation that supports it. The mathematics itself held up: every Check, every formula of the sampled sections and all 21 Lean statements were recomputed and no false statement was found. There is one small correction (a Lean target that holds by unfolding its definition) and two format notes, none blocking. The humans who approve should know that the two Agmon–Douglis–Nirenberg papers, which carry the largest share of the locators, could not be read.

## R01 (P2) — The locators into Agranovich–Vishik and Wloka–Rowley–Lawruk name sections that do not contain the statements, and §5.1's Fredholm property is left without a supporting citation

The pull request's description says that no theorem, section or chapter number was checked against the sources. Of the locators that could be opened, these are wrong, and a reader who follows them finds other material.

Agranovich–Vishik (read in the Russian original on Math-Net.Ru, whose section numbers the translation keeps): §1 is on the spaces `H_l`, §2 on elliptic equations with a parameter in `ℝⁿ`, §3 on the half-space, §4 on the a priori estimate in a bounded domain, §5 on existence, §6 on generalizations and corollaries.

- §6.1 (line 748) cites "Section 1" for the definition of parameter ellipticity. Conditions I and II for a bounded domain are stated in §4, before Theorem 4.1, with their model forms in §2 and §3.
- §5.1 (line 588) cites "Section 2" for the Fredholm property, its independence of the spaces and its necessity. §2 does not treat boundary problems. The only place the paper touches the property is §6, no. 4, which quotes it from another paper without proof and deduces that the index is zero under Conditions I and II on a ray. Theorem 4.2 proves necessity for the estimate with a parameter only.
- §6.2 (line 781) cites "Section 4", which is right for the estimate (Theorem 4.1), but that theorem is in `L²`-based spaces only; the solvability is Theorem 5.1 in §5. The statement for `1 < p < ∞` therefore rests on Agmon 1962 alone, and the sentence should say which source gives which part.

Wloka–Rowley–Lawruk: the publisher's contents page gives Chapter 2 as "Spectral triples for matrix polynomials" and Chapter 4 as "Further results", both in Part I on matrix polynomials. Boundary problems begin in Chapter 9 ("Elliptic systems on bounded domains in ℝⁿ"), and Chapter 10 is "Understanding the L-condition". So "Chapter 2" for the Lopatinskii–Shapiro condition (line 204), "Chapters 2 and 4" for the Fredholm property (line 589) and the entry in the References (line 1503) are wrong.

The smallest change: in §6.1 cite Agranovich–Vishik §4 (Conditions I and II); in §6.2 cite Theorem 4.1 for `p = 2` and Theorem 5.1 for solvability, and Agmon for the other `p`; in §5.1 drop "Agranovich–Vishik, Section 2", or cite §6, no. 4, for the index zero remark only, and give the Fredholm property a locator that was opened, with its theorem number (the chapters of Wloka–Rowley–Lawruk were not opened for this review, only the contents: check Chapters 9 and 10 before citing them); correct the References entry to match.

## C01 — `IsParameterEllipticOn.isLopatinskiiShapiroAt` holds by unfolding the definition

The second clause of `IsParameterEllipticOn` at `z = 0` is the conclusion, up to `P ξ′ − C 0 = P ξ′`: on a copy of the file the theorem closes with `simpa using hP.2 ξ' 0 h0 (Or.inl hξ')`. As a target it asks an implementer for nothing. If it is kept as a sanity check that the definition specializes to the condition of §1.2, its docstring could say so; otherwise the sentence of §6.1 (line 757) already states the fact and the declaration can leave `Suggested.lean`.

## N01 — Pull-request links and commit hashes in the README

Eight places cite a roadmap by pull-request link (lines 17, 19, 1265, 1273, 1297–1298, 1303, 1404, 1417); the supplier contracts add "read at `408f7e616`" and "read at `2e01f2ce4`", and the second supplier's head has already moved. Lines 702–703 and 1443–1446 name two Tau Ceti declarations "from revision `080be2c79d1` on", which do not exist at the pin (they do exist at that revision, with the stated hypothesis `−1 ≤ k`). Cite roadmaps by name and section, and state library facts at the pin; the later declarations can be described in prose.

## N02 — Checks and API bullets that name Lean declarations

Several Checks name a declaration of `Suggested.lean` (§1.1, §5.3, §6.1). The house style keeps Checks as prose; the names could move to the statement they illustrate.

## Questions for the author

- §3.1 and §4.1 cite Agmon–Douglis–Nirenberg 1959 by "Part I" and "Part II". Is the paper divided into Parts, or into chapters? Theorem numbers, as §3.2 and §4.2 give, would be firmer. The paper is behind a paywall and could not be opened; only its Theorem 15.2 was confirmed, through a later paper that cites it for the `Lᵖ` estimate.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 proper ellipticity; Checks | Laplacian, Bitsadze, Cauchy–Riemann, Stokes `d` general | `−|ξ|²`; double root `iξ`, `m⁺ = 2` or `0`; `det = −|ξ|²`; Schur complement `ν^{d−1}|ξ|^{2d}` | agree | none |
| §1.1 Lean: degree, no real roots, `d ≥ 3`, real coefficients | `d = 0, 1` (no independent pair), `k = 0`, `P = 0` | vacuous; constant nonzero; excluded by ellipticity; leading coefficient `P(ζ)` | true | none |
| §1.2 dimension, algebraic form, invariance (Lean) | `p` constant, `p = 0`, real root, `m⁺ ≠ card ι`, `ι` empty | `M⁺ = 0`; excluded by `hreal`; real root adds bounded solutions, so `hreal` needed; `hm` needed when `m⁺ > card ι` | true | none |
| §1.3 examples | oblique: `E` of rank 0, 1, ≥ 2; biharmonic at `ξ′ = 0`; `u_s` family | symbol `i⟨β′,ξ′⟩ − β₀|ξ′|`; `−2i|ξ′|s` and `−2|ξ′|²s` proportional; `∂_t²u_s(0) = s²` | agree with Lean and Checks | none |
| Bitsadze kernel | `(1 − zz̄)zⁿ` | `∂_z̄ = −z^{n+1}`, then `0`; real form: `(1, −i)te^{−ξt}` vanishes at `0` | true | none |
| §2.1–2.2 Checks | Dirichlet, Neumann kernels, `d = 2` | `K̂` homogeneity `ρ⁰, ρ^{−1}`; `−∂_t(2Φ) = P`; `κ = r + t − d + 1` from scaling | agree | none |
| §3.1 half-space Schauder | scaling `u_j ↦ ρ^{−t_j}u_j(ρ·)` | every term scales by `ρ^{l+α}` | consistent | none |
| §3.2 domains | oblique case `N = 1, t = 2, r = −1, l = 0` | data in `C^{1,α}(∂Ω)`, domain `C^{2,α}` | matches §8.1 | none |
| §4.1 half-space `Lᵖ` | scaling; `l ≥ l₀` | left `ρ^{l−d/p}`, boundary term `ρ^{r_h+k−d/p}`, equal iff `k = l − r_h ≥ 1` | consistent | none |
| §5.1 Fredholm, necessity | Neumann on disc; `L = diag(−Δ, 0)` counterexample; `m⁺ ≠ m` | range `∫f + ∫g = 0`; estimate holds with `det L° ≡ 0`, `l + t₂ = 0`; `m⁺(−ξ′) = 2m − m⁺(ξ′)` | true as stated | locators (R01) |
| §5.2 index | Robin `γ ≥ 0`; `b_σ = (1−σ)z + σ` | injective; zero at `−σ/(1−σ)`, winding `1` then `0` | agree | none |
| §5.3 index `2 − 2w` | `w = −2, …, 3`; `w = 0, β = e₁`; `b = iz` | coefficients `a_n + ā_{−2w−n} = 0`: kernel `2 − 2w` (`w ≤ 0`), cokernel `2w − 1` (`w ≥ 1`); `1 + (k+1)`, `k = −2w` | agree with both Lean statements | none |
| §6.1 parameter ellipticity (Lean) | Dirichlet, oblique `β₀ ≠ 0`, tangential; `E` trivial | root `i(|ξ′|²−λ)^{1/2}` non-real off `[0,∞)`; zero only at `λ = |ξ′|² + ⟨β′,ξ′⟩²/β₀²`; symbol `0` at `ξ′ = 0` | true | C01 |
| §6.2 resolvent estimate | tangential problem on disc; Neumann, `λ = −μ` | every `λ` an eigenvalue; `(λ − A_B)^{−1}1 = −1/μ` | agree; source is `p = 2` in A–V | locators (R01) |
| §7.1 analyticity | Poisson sum; `e^{−|n|^{1/2}}` data; non-analytic boundary | `(1−ρ²r²)/(1−2ρr cos θ+ρ²r²)`; no extension; Hopf gives `∇U(x₀) ≠ 0` | agree | none |
| §8.1 regularity | disc, `−Δu = 1` | `h = −1/2`, `u = −|x|²/4`; `L_div` lower term `b − ∂a` | agree | none |
| §8.2 uniqueness | `rⁿcos nθ` with `γ = −n`; `β = −ν` | nonzero kernel in both | agree | none |
| §9.1 elasticity | plane, `ξ′ = 1`; `λ = −3μ`, `λ = −μ` | both basis solutions satisfy the system; determinants `−i(λ+3μ)`, `−4iμ²(λ+μ)`; `det L° = μ^{d−1}(λ+2μ)|ξ|^{2d}` | agree | none |
| §9.2 Stokes, Cattabriga | `u = x, p = 0`; kernel `(0, c)` | `d|Ω| = −∫x·n`; Cattabriga's theorem: `d = 3`, orders `l ≥ 1` there = `l + 2` here | agree | none |
| §10.1–10.2 transmission | scalar `a₁, a₂`; 1-D; disc `R = 1/2` | determinant `−|ξ′|(a₁+a₂)`; `c = (a₁−a₂)/(2(a₁+a₂))`; `a₁ = −5/3` | agree | none |
| §11.1–11.2 manifolds | hemisphere | `l + 1` Neumann, `l` Dirichlet, sum `2l + 1` | agree | none |

- Downstream use: `Lᵖ` estimate of §4.2, 9 clauses: domain → FunctionSpacesOnDomainsAndBoundaries §5.1; weights and principal parts → Conventions; uniform ellipticity → §1.1; Lopatinskii–Shapiro condition → §1.2; coefficient classes → PDE §1.7 and Tau Ceti `Wkp`; `W^{l+t_j,p}` → Tau Ceti `Wkp`; boundary spaces → FunctionSpacesOnDomainsAndBoundaries §5.1 (`0 < l − r_h − 1/p < k + 1` holds); `Bu` on `∂Ω` → its §5.2 (`l − r_h ≥ 1` derivatives to spare); constant → Conventions. Not statable at the pins: no `C^{k,1}` domain predicate and no boundary space in Tau Ceti; the docstring says so.
- Downstream use: Neumann regularity of §8.1, 6 clauses: weak solution → PDE §4.5; domain → FunctionSpacesOnDomainsAndBoundaries §5.1; `H^{k+1/2}(∂Ω)` → its §5.1; trace sense → its §5.2; Gårding → PDE §4.5; trace inequality → its §4.1.
- Downstream use: Cattabriga's theorem of §9.2, 5 clauses: weak problem and pressure → EllipticSystemsAndElasticity §10.1; interior regularity → its §10.3; boundary spaces and lifting → FunctionSpacesOnDomainsAndBoundaries §5.1–5.2; divergence theorem → GeometricMeasureTheory §6.2; regularity → §4.2.
- Source locators checked against the text: 7 (Cattabriga's theorem; Schechter's Theorem 2.1 and Hypothesis 8; Agranovich–Vishik §1, §2, §4, §6; Wloka–Rowley–Lawruk contents; ADN 1959 Theorem 15.2 through a citing paper); 3 wrong (R01).
- Library declarations opened at the pin: 14 (the Tau Ceti and Mathlib declarations of the supplier contracts, `conjWirtingerDeriv`'s formula, `ContinuousLinearMap.index`); no Tau Ceti or Mathlib declaration on the Lopatinskii–Shapiro condition, Bitsadze's operator or oblique problems exists at the pin.
- Cross-roadmap citations resolved: PDE §1.4, §1.6, §1.7, §2.3, §3.2, §4.2, §4.5, §4.6, §5.6, §5.7, §9.1; EllipticSystemsAndElasticity §1.1, §4.1, §4.2, §7.1, §7.2, §8.2, §10.1, §10.3; FunctionSpacesOnDomainsAndBoundaries §2.1, §4.1, §4.3, §5.1–5.3; GeometricMeasureTheory §6.2; RiemannianGeometry R5b, R5c; HardyHilbertAndCarlemanInequalities §3.1; PseudoholomorphicCurveAnalysis §6.1, §7.2 (step 8); PseudodifferentialOperators §5.4, Layer 6. All exist and say what is claimed.
- Dependency check: `depcheck: 47 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` warnings only. One-tactic probe (`simp` on each of the 21 theorems): none closes; the definitional proof of C01 closes. `#check @name` types compared with the README: `laplaceNormalSymbol` and `IsParameterEllipticOn` do not carry `[InnerProductSpace ℝ E]`, which neither uses; no statement changes.
- Outside formalization named in the Scope: its `ShapiroLopatinskii.lean` at the named commit was opened; it shares no declaration name with `Suggested.lean` and formulates the condition through stable subspaces of a first-order system.
- Overlap check: read EllipticSystemsAndElasticity, FunctionSpacesOnDomainsAndBoundaries, PDE (main and its three open revisions), IncompressibleFluids, PseudodifferentialOperators, BoundaryIntegralEquationsAndBoundaryElements; nothing shared. EllipticSystemsAndElasticity's Scope leaves the Lopatinskii–Shapiro condition, Agmon–Douglis–Nirenberg theory and Cattabriga's theorem outside; PDE's Scope leaves Neumann regularity up to the boundary outside.
- Source independence: 6 passages compared with 3 sources (Cattabriga, Schechter, Agranovich–Vishik), none shared; largest share Agmon–Douglis–Nirenberg 1964, 9 of about 45 locators (15 with the 1959 paper); its contents could not be read, and Layers 5–11 lie outside both papers while Layers 1–4 follow the order the Needs lines force (§1.2 → §2.1 → §3.1 → §4.1): independent as far as it could be tested.
- Research link: Layers 1–5 are the estimates and Fredholm theory of Agmon–Douglis–Nirenberg (1959, 1964); Layer 6 is Agmon (1962) and Agranovich–Vishik (1964), the input to analytic semigroups; §9.2 is Cattabriga (1961), used throughout Navier–Stokes theory (Galdi 2011). README sources, and the texts of Cattabriga and Agranovich–Vishik.

## Not verifiable

- Agmon–Douglis–Nirenberg 1959 and 1964, Agmon 1962, Morrey–Nirenberg 1957: publisher's pages refuse access; no open copy. Sections 1, 2, 3, 9, 10 and Theorems 7.3, 10.5 not checked.
- Gilbarg–Trudinger, Morrey, Galdi, Grisvard, McLean, Ladyzhenskaya–Ural'tseva, Wendland, Agranovich 1997: books with no legal open copy; chapter and section locators not checked.
- Wloka–Rowley–Lawruk: only the contents page was read, not the chapters.
- Bitsadze 1948, Lopatinskii 1953, Shapiro 1953: attributions only, not fetched.

Automatic checks set aside as false positives: the section comment above the block of `#check` lines in `Suggested.lean` was read as a header with no declaration under it; the lines under it pin library declarations, which is what such a block is for.

## Source issues

- none

## For the human reviewers

- **Not tested.** The two Agmon–Douglis–Nirenberg papers carry 15 of about 45 locators and could not be read: wording and arrangement were not compared with them.
- **Scope.** PDE's Scope on main says regularity up to the boundary for the Neumann and mixed problems "belongs to a later PDE part"; Layer 8 here takes the Neumann case. No other roadmap, open or on main, plans it.
