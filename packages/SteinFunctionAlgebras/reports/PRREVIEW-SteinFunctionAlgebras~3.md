# Review of SteinFunctionAlgebras (pull request #3185 at cdd8be2)

**Verdict:** accepted

**Summary.** Accepted: no finding. All seven findings of the previous review are repaired at this head, and the full pass found no false statement, no unowned prerequisite and no upward supplier; `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and three format notes, none blocking. Two points are left to the human reviewers: which roadmap should own the general embedding construction, and that the Grauert–Remmert locators could not be read.

## C01 — The scope section says ComplexKahlerGeometry K4.P owns the Oka principle and Grauert's classification of bundles; it owns the line-bundle case only

Under "Explicitly not in scope" (line 680): "The Oka principle for holomorphic bundles and Grauert's theorem on the classification of bundles: owned by ComplexKahlerGeometry K4.P". A reader who follows the pointer finds no such theorem. ComplexKahlerGeometry §4.5 on main states, for line bundles, that under `H¹(M, O) = H²(M, O) = 0` the forgetful map from holomorphic to continuous complex-line classes is a bijection (its README, lines 1148–1153); it has no statement for bundles of higher rank, and no roadmap on main or in an open pull request names the Oka principle or Grauert's theorem.

Say that the rank-one comparison is K4.P's and that the higher-rank Oka–Grauert classification is not claimed here, without naming an owner.

## C02 — `Biholomorphism` restates Mathlib's `Diffeomorph` at regularity `ω`

`Suggested.lean` (line 189) defines a structure with a map, an inverse, the two inverse laws and analyticity of both. Mathlib's `Diffeomorph`, written `X ≃ₘ^ω⟮𝓘(ℂ, Fin m → ℂ), 𝓘(ℂ, Fin n → ℂ)⟯ Y`, has exactly these fields; on a copy of the file I built each from the other by listing the fields, with no proof needed. An implementer would otherwise have to rebuild, for the new structure, the composition, inverse and continuity API that `Diffeomorph` already has (and that Corollary 5.4 needs).

State `nonempty_algEquiv_iff_nonempty_biholomorphism` with Mathlib's type and drop the structure; add `Diffeomorph` to the Mathlib contracts.

## C03 — The docstring of `IsStein` points to "README Convention 8 and §3.0", which are RealAnalyticGeometry's numbers

`Suggested.lean`, line 59: "**Stein manifolds** (README Convention 8 and §3.0)". In this roadmap's README the Stein predicate is Convention 2 and §0.2 (Definition 0.3); Convention 8 and §3.0 are where RealAnalyticGeometry defines it, as the module docstring says correctly. Write "README Convention 2 and Definition 0.3; RealAnalyticGeometry Convention 8 and §3.0".

## C04 — The Check on the hull of the unit sphere needs `n ≥ 1`

Checks of Layer 0 (line 130): "On `ℂ^n`, … the hull of the unit sphere is the closed unit ball." For `n = 0` the unit sphere is empty, its hull is empty by Definition 0.1, and the closed unit ball is the one point of `ℂ^0`. The roadmap treats dimension zero as a case elsewhere (Proposition 0.4(3), Theorem 1.1), so add "for `n ≥ 1`".

## N01 — A broken code span in §2.3

Line 330 reads "nonzero at `` `a) ``": the closing backtick is replaced by a parenthesis, so the rest of the paragraph renders as code up to the next backtick. Write `` `a` ``.

## N02 — The README never names the declarations of `Suggested.lean`

The Lean docstrings give the README numbers, but the README's statements (Theorems 1.1, 2.2, 3.2, 5.2, Lemmas 2.0–2.1, Corollaries 3.3–3.4, Definitions 3.1 and 5.1) carry no Lean name, so a reader of the README cannot find the formal statement of a target. One name in code font at each stated target would do.

## N03 — The "Not stated here" list of the module docstring does not say what is missing

"Cousin II (README Layer 4) is stated against the sheaf of units, exponential sequence and Picard group API of ComplexKahlerGeometry K4.P" does not say that these carriers are absent from the pinned libraries, which is the reason the theorem is not stated (I found no holomorphic unit sheaf, exponential sequence or first Chern class in the pinned Tau Ceti). The bullet on Corollary 5.4 describes the map and gives no reason either. A clause each would settle it.

## Verified sound

Previous findings, at this head: R01 repaired (`pullbackAlgHom`, line 154, has the body built from `TauCeti.holomorphicStructureSheaf.precomp`; `evalAt x (pullbackAlgHom f hf h) = evalAt (f x) h` holds by `rfl` on a copy). R02 and R03 repaired (Lemma 4.3 and the divisor dictionary are gone; Convention 5 and §4.1 state cocycles only; the divisor formulation is listed as out of scope). R04 repaired ("The manifold topology is the initial topology of its coordinate functions `ι_j ∈ O(X)`", line 556). R05 repaired ("via `f ↦ (f⁻¹)^*`", line 576). R06 repaired (Definition 0.3 "supplied by RealAnalyticGeometry §3.0"; the Lean bodies of `holomorphicHull` and `IsStein` equal those of that roadmap's file, lines 255–269 there). R07 repaired (Lemma 1.2 removed; Lemma 1.3 cites `TauCeti.isLocalDiffeomorphAt_of_mfderiv_eq`). C01–C06 and N01–N04 of that review are all taken up.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 hull, Lemma 0.2 | `K = ∅`; point `a ∈ ℂ^n`; unit sphere, `n = 0, 1, 2`; idempotence | `f = 1` gives no `y`, hull `∅`; `z_j − a_j` give `{a}`; `n = 0`: sphere `∅`, hull `∅ ≠ {0}`; two witnesses compose | sound for `n ≥ 1` | C04 |
| 0.2 Stein predicate (Def 0.3, Prop 0.4) | dimension 0; compact `X`; `ℂ^*`; `ℂ^n ∖ {0}`; `∅` | indicator of `x ∉ K` gives hull `K = K`, `r = 0` injective on `E = 0`; components singletons; annulus `min|z| ≤ |x| ≤ max|z|`; hull of sphere noncompact | sound; same form as supplier | C03 (docstring) |
| 1.1 embedding (Thm 1.1; Lean 111) | `X = ∅`; `n = 0` countable; corank count `k = 1, 2` | `∅ → ℂ^0`; enumeration into `ℂ`, `N = 1 ≤ 1`; `(n+2−k) − (n−k²) = k²−k+2 = 2, 4`; pair locus dim `n < n+1` | sound; Forstneric2018 line 98 gives `N > 2n` | none |
| Lemma 1.3, Cor 1.4 | `ℂ^* ⊂ ℂ` (not proper); `z ↦ (z, 1/z)` | preimage of `[−1, 1]` is `[−1,1] ∖ {0}`, noncompact; second map proper | sound | none |
| 1.2 ideal sheaf (Lemma 1.5) | `X = ∅`; `X = ℂ^N`; `M = ℂ^n ∖ {0}`, `X = {(1/k,0,…)}`, `a = (2,0,…)` | `I = O`, `f = 1`; (4) vacuous; zeros `1/k → 0` force `f = 0` on the axis, `f(a) = 0` | sound; non-example correct | none |
| 2.1 Hadamard, Lemma 2.1 (Lean 125, 136) | `N = 0`; `N = 1`; `f` entire | empty sum and one-point polydisc, `0 = 0`; `f(z) − f(a) = (z−a) g(z)`; `g_j` entire, `φ(f) − f(a) = Σ 0·φ(g_j)` | sound | none |
| 2.2 character theorem (Lean 143) | `X = ∅`; `ℂ^*`; `ℂ^n ∖ {0}`; `ℙ¹` | `O(∅) = 0`, no character, vacuous; `c·0 = 1` impossible at `0`; characters `= ℂ^n`; one character | sound; Benoist Thm 3.1 (lines 181–182) | none |
| 2.3 character space (Cor 2.3) | `O(ℂ)`, ideal of functions vanishing off finitely many integers | `sin πz` at `a ∉ ℤ` nonzero; `sin πz/(z−a)` at `a ∈ ℤ` equals `π cos πa ≠ 0`; `1` not in the ideal | sound | N01 |
| 3.1 pullback (Def 3.1; Lean 154) | body; evaluation law | `precomp … (op ⊤)`; `evalAt x (f^* h) = evalAt (f x) h` by `rfl` | sound | none |
| 3.2 automatic holomorphy (Lean 165) | `X = ∅`; `Y = ∅`, `X ≠ ∅`; `Y = ℙ¹`; `X = ℙ¹, Y = ℂ` | one map, one hom; no unital hom `0 → O(X)`; two constants give one hom; constant map at `a` | sound; Benoist Prop 3.4 (lines 221–231) | none |
| 3.3 full faithfulness, Cor 3.4 (Lean 178, 206) | `X = Y = ∅`, `m ≠ n`; `ℂ`; `ℂ^*` | both sides nonempty; automorphisms `az + b`; `z ↦ 1/z` | sound | C02 |
| 4.1 Cousin II data (Def 4.1–4.2) | `ℙ¹`, `c_01 = z = x_1/x_0`; injectivity of `Ȟ¹(𝒰) → H¹` | sections `s_0 = z s_1`, so `O(1)`; `h_0 = z h_1(1/z)` grows linearly, has a zero | sound; convention `h_i = c_ij h_j` consistent | none |
| 4.2 exponential sequence | ComplexKahlerGeometry §4.5; Demailly VI (9.1) | owner states `exp(2πi·)`, kernel `ℤ`; DemaillyAG line 15569 | citation resolves | none |
| 4.3 criterion (Thm 4.4, Cor 4.5) | `ℂ^n`; `ℂ^*`; quadric; elliptic curve | `H² = 0`; `H² = 0`; `H² = ℤ`, unsolvable datum; `Pic⁰ ≠ 0` with `c₁ = 0`, criterion fails off Stein | sound; uses supplier's conditional isomorphism under `H¹(O) = H²(O) = 0` | none |
| 4.4 relation to Cousin I | RealAnalyticGeometry §3.2 | scalar splitting and `Hᵏ(X, F) = 0` stated there | citation resolves | none |
| 5.1 functor | contravariance | `(g ∘ f)^* = f^* ∘ g^*` | sound | none |
| 5.2 Gelfand topology (Def 5.1, Thm 5.2; Lean 99, 221) | `X = ℂ`; `X = ∅`; finite `X`; Zariski in dimension `> 0` | coordinate `z` gives the usual topology; empty homeomorphism; discrete; `D(f)` dense or empty on a component, small ball not Zariski-open | sound | none |
| 5.3 consequences (Cor 5.3, 5.4) | `S₃` on three points | `((fg)⁻¹)^* = (f⁻¹)^* (g⁻¹)^*`, a homomorphism | sound | none |
| 5.4 what is not claimed | `ℂ[ε]`; `Y = ℙ¹` | nonreduced algebra is no `O(X)`; uniqueness fails | sound | C01 (scope line 680) |

- Source locators checked against the text: 11 (Forstneric2018 Theorem 2.1(a), (d) lines 97–101, Proposition 2.2 line 113, Bishop paragraph lines 132–146; Benoist arXiv:2410.05521v2 Theorem 3.1 lines 181–182, Proposition 3.4 lines 221–231; DemaillyAG (6.16) line 2404, V (8.2) line 13017, V (9.2) line 13040, V (9.5) line 13051, VI (9.1) line 15569, II (8.7)–(8.8) lines 5839–5844); the DOI of the Grauert–Remmert chapter resolves at Crossref to Chapter V, "Applications of Theorems A and B", pp. 125–185.
- Library declarations opened at the pin: 11 (`holomorphicStructureSheaf` Basic.lean 68, `ofContMDiff` 166, `evalHom` 193, `eval` 210, `germ_evalHom` 215, `precomp` 259, `homOfContMDiff` 282; `smoothSheafIso` SmoothComparison.lean 80; `isLocalDiffeomorphAt_of_mfderiv_eq` LocalDiffeomorph/Basic.lean 358; `ContDiff.addHaar_image_criticalPoints_eq_zero` Sard/OutermostStratum.lean 369; Mathlib `Manifold.IsImmersion`, `Manifold.IsSmoothEmbedding`, `Diffeomorph`).
- Cross-roadmap citations resolved on main: RealAnalyticGeometry Convention 8, §§3.0, 3.1, 3.2, 4.1 and its three declaration names; ComplexKahlerGeometry §§3.4, 3.5 (`hartogs_extension_across_point`), 4.5; ComplexManifolds §7.3; ComplexComparisonPartII C4.1 and its two names.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `sorry` is the only warning (eight declarations). One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on the eight sorried theorems, on a copy: none closes, so no padding.
- Elaborated signatures compared with the README statements for all 16 declarations: no lost binder; generality agrees for 1.1, 2.0–2.2, 3.2–3.4, 5.2 (the Lean form of 3.2 does not ask second countability of the source, which is harmless).
- Headline theorems: 1.1, 2.2, 3.2, 3.3, 3.4, 5.2 stated; 4.4 not statable at the pins (no holomorphic unit sheaf, exponential sequence or `c₁` there) and named in the docstring; 5.4 named in the docstring (N03). The pull request's title and description agree with the head.

Overlap check: read RealAnalyticGeometry, SingularHermitianMetricsAndL2Methods and Hyperfunctions (scope and Stein passages), with ComplexKahlerGeometry and ComplexComparisonPartII at the cited sections; the Stein predicate, the hull and `ℂⁿ` Stein: owner RealAnalyticGeometry §3.0, cited; Cartan A and B and Cousin I: owner RealAnalyticGeometry §3.2, cited; the exponential sequence, `Pic` and `c₁`: owner ComplexKahlerGeometry §4.5, cited; Hadamard's lemma in germ form is pinned Tau Ceti (the polydisc form of Lemma 2.0 is this roadmap's); the proper embedding: tube case RealAnalyticGeometry §4.1, general case here (for the human reviewers). No other roadmap, on main or open, states the character theorem, automatic holomorphy, Cousin II or the reconstruction theorem.

Source independence: 9 passages compared with 3 sources (Forstneric2018, Benoist arXiv:2410.05521v2, DemaillyAG), none shared; largest share tied between DemaillyAG and Grauert–Remmert 1979, 6 of 20 locators each; contents compared with DemaillyAG (Chapters I–IX): independent; the Grauert–Remmert text and its table of contents could not be read.

Research link: the embedding theorem is that of Remmert (1956), Narasimhan (1960) and Bishop (1961), the starting point of Forstnerič's 2017 survey of embedding dimensions (§2.1); the character and morphism theorems are the manifold case of Benoist's 2024 anti-equivalence between Stein spaces and Stein algebras (Theorems 3.1, 3.3). Rests on the README's references and the two texts read.

## Not verifiable

- Grauert–Remmert, *Theory of Stein Spaces*, Chapter V, §§2.4, 3.3 and 7.3 (the locators of Theorems 4.4 and 5.2): paywalled chapter; only its title and pages were confirmed at Crossref.
- Remmert 1956, Narasimhan 1960, Bishop 1961, Forster §§26–30, Cartan 1950 and 1955, Oka, Grauert 1958: general references with no locator into a sampled target; not fetched.
- Ownership against open pull requests was checked through the search over their heads only; no open roadmap names these objects.

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in the Lean file flagged the Stein criterion's name, which is RealAnalyticGeometry's declaration cited as a supplier's.

## Source issues

- **Misprint** in Forstneric2018 at §2.1, the paragraph on Bishop's method, p. 4: the source says the added function `g` satisfies `g > j` on the compact shell `L_j`; it should be `|g| > j`, since `g` is complex-valued; affects nothing.

## For the human reviewers

- Scope: Theorem 1.1 embeds every Stein manifold; RealAnalyticGeometry §4.1 on main proves the tube case by the same construction, which the proof route here generalizes (README lines 164–189). Which roadmap should own the construction is a design decision.
- Not tested: Grauert–Remmert 1979 ties for the largest share of locators (6 of 20) and could not be read; wording and arrangement were not compared with it.
- Licence: the sources manifest records, as uncertified, Grauert–Remmert *Coherent Analytic Sheaves* (1984), while the README now cites *Theory of Stein Spaces* (1979); Benoist's arXiv paper is cited and not recorded.
