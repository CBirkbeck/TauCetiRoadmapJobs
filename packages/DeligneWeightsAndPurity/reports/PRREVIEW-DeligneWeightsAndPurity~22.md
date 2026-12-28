# Review of DeligneWeightsAndPurity (pull request #9893 at 17cf8a3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `10d011f`. The change adds one section to Layer DWP.4, §4.8 (Weil's theorems for the pullback by the arithmetic Frobenius), which FunctionFieldLeadingTermsPartIV §3.8 uses. Its statement, its route and its three Checks were recomputed (on `ℙ¹`, `ℙ²`, `ℙ¹ × ℙ¹`, an elliptic curve, `Spec 𝔽₄` over `𝔽₂`, `ℙ¹ ⊔ ℙ¹` and `ℙ¹_(𝔽_(q²))` over `𝔽_q`) and hold. The six supplier sections it cites exist on main and state what it uses, and its hypotheses cover the consumer's use. Accepted, with two small corrections (the layer's Dependencies paragraph and §4.8's *Needs:* line each leave out an input) and no format note; nothing is left for a human to decide.

## Previous findings

- (none) — the previous report on this folder was of another pull request and had no finding, small correction or format note. Nothing carries over to this change.

## C01 — Layer DWP.4's Dependencies paragraph does not name InverseGaloisAndArithmeticFundamentalGroups, although the new §4.8 ends with its trace formula

Anyone who works out the order of Layer DWP.4 from its Dependencies paragraph (line 1003) finds EtaleCohomologyFoundations, FourierDeligneTransform and AlgebraicCurves there, but not the roadmap that supplies the last step of §4.8. The paragraph also says which sections need §§7.1, 7.12 and 7.15 (for §4.3) and §§1.10 and 7.10 (for §4.4), but it says nothing about §4.8. The *Needs:* line of §4.8 is correct, so the section check loses nothing. To fix it, add one sentence at the end of the paragraph, for instance "§4.3 and InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 for §4.8."

## C02 — The route of §4.8 uses two inputs that its *Needs:* line does not list: §0.16 for the transpose step, and EtaleCohomologyFoundations §F.4.5 for the passage to `ℚ_ℓ`

An implementer who follows the *Needs:* line (line 995) would prove again linear algebra that this roadmap already states. That reader would also not see that the torsion-coefficient statements reach `ℚ_ℓ` only through realisation.

- The sentence "So `g^*` on `Hⁱ` is the transpose of `q^(−d)·Φ^*` on `H^(2d−i)`" is §0.16 (i) with `V = H^(2d−i)`, `V′ = Hⁱ`, `F = F′ = g^*` and `c = q^(−d)`.
- EtaleCohomologyFoundations §F.2.2, cited for invariance under extension of separably closed fields, is stated for sheaves with torsion stalks (its first sentence). For `ℚ_ℓ`-cohomology, that invariance (and the duality of §§F.5–F.6) goes through the rational realisation of §F.4.5. FunctionFieldLeadingTermsPartIV §3.8 cites §F.4.5 when it reads §4.8 the same way.

To fix it, add `§0.16` and `EtaleCohomologyFoundations §F.4.5` to the *Needs:* line, and "(§0.16 (i))" after the transpose sentence. That makes the list of the route's inputs complete.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §4.8, trace clause | `ℙ¹_k` | `g^*` is `1` on `H⁰`, `1/q` on `H²`; sum `1 + 1/q`; `#ℙ¹(k)/q = (q+1)/q` | pass |
| §4.8, trace clause | `ℙ²`; `ℙ¹ × ℙ¹` (`d = 2`) | `1 + 1/q + 1/q² = (q²+q+1)/q²`; `1 + 2/q + 1/q² = (q+1)²/q²` | pass |
| §4.8, trace clause | `E/𝔽₂`, `a = 1`, `#E(𝔽₂) = 2` | `α+β = 1`, `αβ = 2`; `1 − (1/α+1/β) + 1/2 = 1 − 1/2 + 1/2 = 1 = 2/2` | pass |
| §4.8, no connectedness (Check 3) | `Spec 𝔽₄/𝔽₂`; `ℙ¹ ⊔ ℙ¹` | `𝔽₄ ⊗ Ω ≅ Ω × Ω`, `g^#(u,v) = (v², u²)`: swap, trace `0 = #X₀(𝔽₂)`; `2 + 2/q = 2(q+1)/q` | pass |
| §4.8, geometrically disconnected, `d = 1` | `ℙ¹_(𝔽_(q²))` over `𝔽_q` | `g^*` swaps the two components on `H⁰` and `H²`: traces `0`, `0`; `#X₀(𝔽_q) = 0` | pass |
| §4.8, degenerate | `X₀ = ∅`; `X₀ = Spec 𝔽_q` | `0 = 0/q^d`; `1 = 1/q⁰` | pass |
| §4.8, eigenvalue clause | `H²(ℙ¹)`; `H¹(E)`; `H⁰(Spec 𝔽₄)` | `1/q`: modulus `q^(−1)`; `1/α`: `p^(−1/2)`; `±1`: `1 = q⁰` | pass |
| §4.8, wrong model (geometric Frobenius, or `g` over `Spec τ⁻¹`) | `ℙ¹` | `Φ^*` gives `1 + q = #ℙ¹(k) ≠ (q+1)/q`; Check 1 separates them | Check discriminates |
| Route: `g ∘ Φ` is absolute Frobenius | `x ⊗ a` on `X₀ ⊗ k̄` | `Φ^#: x^q ⊗ a`, `g^#: x ⊗ a^q`, composite `x^q ⊗ a^q = F_X^#`; `F_X^* = id` gives `g^* = (Φ^*)⁻¹` | pass |
| Route: `g^*` on `ℚ_ℓ(−d)` | constants `μ_(ℓⁿ)(Ω)` | `g^#ζ = ζ^q`: `q` on `ℚ_ℓ(1)`, `q^(−d)` on `ℚ_ℓ(−d)`; agrees with the Check of EtaleCohomologyFoundations §F.10.2 | pass |
| Route: transpose and sum | `⟨g^*a, b⟩ = tr(g^*(a ∪ Φ^*b)) = q^(−d)⟨a, Φ^*b⟩` | `tr(g^*\|Hⁱ) = q^(−d) tr(Φ^*\|H^(2d−i))`; `(−1)^i = (−1)^(2d−i)`; total `q^(−d)·#X₀(k)` | pass |
| §4.3 (cited by §4.8) against WI Lemme (1.7), p. 276, and WII Corollaire (3.3.9), p. 207 | hypotheses on each side | WI: smooth projective, eigenvalues of `F*` on `Hⁱ` algebraic, conjugates of modulus `q^(i/2)`; WII: proper smooth; README: smooth projective | pass |
| §4.8 against the consumer's clause arith (FunctionFieldLeadingTermsPartIV §3.8 (a)) | each clause | relative dimension `d` matches pure dimension `d`; `f` over the identity and `Spec σ` is `g`; `Σ_(i≤2d)` matches `Σ_i` (`Hⁱ = 0` for `i > 2d`); root moduli match the eigenvalue clause | pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.8 | EtaleCohomologyFoundations §F.2.2 | yes, on main | yes: invariance under extension of separably closed fields, keeping cup and twist maps | torsion coefficients (C02) |
| 4.8 | EtaleCohomologyFoundations §F.5 | yes, on main | yes: Verdier and proper duality | |
| 4.8 | EtaleCohomologyFoundations §F.6 | yes, on main | yes: `f^!Λ ≅ Λ(d)[2d]`, higher-dimensional Poincaré duality, compatible with arbitrary base change of the base | |
| 4.8 | EtaleCohomologyFoundations §F.10.2 | yes, on main | yes: absolute Frobenius acts as the identity (Stacks 03SN); the `q`-power pullback is the geometric action | |
| 4.8 | EtaleCohomologyFoundations §F.10.2b | yes, on main | yes: the same comparison through adic realisation | |
| 4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, on main | yes, at `K = ℚ_ℓ`, `r = 1`, `X` proper (`H_c = H`) | §IG.0.T4 is the constant-sheaf count; either serves |

Downstream use: FunctionFieldLeadingTermsPartIV §3.8 (a), clause arith, 6 clauses: finite `k` → §4.8 hypothesis; `X` smooth projective of relative dimension `d` → §4.8 hypothesis (pure dimension `d`); `Ω` algebraically closed with `k → Ω` → §4.8 hypothesis; `f` over the identity and over `Spec σ` → §4.8's `g`; the alternating trace equals `#X(k)/(#k)^d` → §4.8 trace clause with EtaleCohomologyFoundations §F.3.0 (which the consumer cites); root moduli `(#k)^(−i/2)` → §4.8 eigenvalue clause.

- Source locators checked against the text: 3. These are WI Lemme (1.7), p. 276, and WII Corollaire (3.3.9), p. 207, for §4.3, which the change cites; and WI (2.3)–(2.6), pp. 281–282, the duality of eigenvalues behind §4.8. WI was read from Numdam through the sources service. The other 14 targets of the seeded sample lie in untouched text that the change does not affect; none was re-read.
- Cross-roadmap citations resolved: 6 (the table above), on main. The id 4.8 was free on main: no heading, label or bare `§` cited it. Only this pull request's FunctionFieldLeadingTermsPartIV cites it.
- Record: 11 layers at the merge base and at the head; none removed, retitled or added. Two headings were added (§4.8 and its Checks), after §4.7 and before the layer's Examples. The numbering of existing units is untouched, and no list line was added. The added lines hold no hidden character, HTML, comment or link.
- Dependency check: `depcheck: 168 roadmaps, 1157 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 10d011f5fe4c (CYCLE, UNRESOLVED and HELD block)`. Supplier-gap check: `gaps=0`.
- Automatic checks: all passed in the worker's run. A run of the gate made here without the pull request's own folders flagged `outside-folder` for the three files of FunctionFieldLeadingTermsPartIV, which is this pull request's own roadmap, so that flag is no remark.
- Elaboration of `TauCetiRoadmap/DeligneWeightsAndPurity/Suggested.lean`: 5 `sorry` warnings (lines 83, 97, 112, 155, 180) and no error. The file is unchanged against main, and §4.8 adds no declaration: its carriers are absent at the pins, and the docstring already says so for DWP.4. The `IsPure` lead of the signatures report is false, since `[FiniteDimensional K V]` occurs in the elaborated type.
- Outside the folder: only FunctionFieldLeadingTermsPartIV and SchemeAndStackFoundations change, both this pull request's own. `metadata.toml` has `core = true`.
- Pull request text: the description's "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes" is true of this folder, where only README.md gains §4.8 at the end of Layer DWP.4. No sentence of the title or description is contradicted for this folder.

Overlap check: read LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves and WeightsInEtaleCohomology, and also WeilConjectures, whose §2.1 states the Poincaré-duality correspondence `α ↔ q^d/α` for geometric Frobenius. Nothing is shared. None of them states the trace of the arithmetic-Frobenius pullback of §4.8. WeilConjectures comes later in the merge order and cites this roadmap's §§0.16 and 7.15, so it consumes this roadmap and does not own §4.8. No other open pull request adds a §4.8 here: #9167 adds §0.20, and #6810 merges cleanly with this head.

Source independence: changed passages only; 2 passages compared with 2 sources, none shared. §4.8's statement and route were set beside WI (2.3)–(2.6), pp. 281–282: the route is in English with its own steps (reduction to `k̄`, absolute Frobenius, disconnected `X`) and is not a translation of WI (2.5) a)–d). §4.3 was set beside WI (1.7) and WII (3.3.9). The arrangement was not compared, since no layer is added, removed or reordered. Largest share: WII, 147 of about 215 linked source citations, unchanged by this change.

Research link: §4.8 is the arithmetic form of Deligne's Poincaré-duality relation between eigenvalues (Weil I, 1974, (2.4)–(2.6)), joined to the purity of Weil I (1.7) and Weil II (1980) (3.3.9). FunctionFieldLeadingTermsPartIV §3.8 uses it for the two main terms on the way to Birch and Swinnerton-Dyer over function fields. This rests on the README's references and the WI and WII texts read here.

Scope: mainstream mathematics — §4.8 is the arithmetic-Frobenius form of Weil I (2.4)–(2.6) with §4.3 (Weil I (1.7), Weil II (3.3.9)); Weil I is Publ. Math. IHÉS 43 (1974), Weil II Publ. Math. IHÉS 52 (1980), verified from the Numdam texts; the pull request's author wrote neither.

## Filed text

Filed text: none found.

## Not verifiable

- Lau, Corollaire (4.1.3.1), p. 204, a locator of §4.3 (which the change cites): Laumon's text is not in the sources cache, so it was not read.

## Source issues

- none

## For the human reviewers

- none
