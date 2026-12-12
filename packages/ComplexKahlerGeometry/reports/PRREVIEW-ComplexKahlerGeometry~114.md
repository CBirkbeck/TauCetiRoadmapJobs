# Review of ComplexKahlerGeometry (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 156 changed lines since `8703658`. I recomputed the two added sections (3.5a, the extension of `∂̄`-equations across analytic sets; 4.2a, the curvature of sub-bundles and quotient bundles), the K6.0 sentence that takes Nakano positivity from 4.2a, and the sections they rest on (3.3, 3.4, 3.5, 4.2, 7.2), and read every new locator in Demailly's book, Demailly 1982, Skoda 1972 and Griffiths 1970. No finding: both statements hold with the hypotheses given, the signs agree with the sources, and the previous review's corrections C01–C04 are repaired. One small correction, in untouched text (a library name in 2.1 that is not at the pin), and one format note, neither blocking. Nothing is left for the human reviewers to decide.

## C01 — Untouched text: README 2.1 names a Tau Ceti declaration that the pinned library does not have

A reader who searches the pinned Tau Ceti for `TauCeti.differentiableOn_integral_sub_inv_smul_compl`, cited in 2.1 (line 347) for the holomorphy of the Cauchy transform off a compact set outside which `f` vanishes, finds nothing. At the pin the statement is `TauCeti.differentiableOn_cauchyTransform_compl_tsupport` in `TauCeti/Analysis/Complex/Pompeiu/Basic.lean` (for integrable `f`, holomorphy off the closed support); the neighbouring name `HasCompactSupport.hasFDerivAt_integral_sub_inv_smul` is there. This pull request did not write the sentence: the repair, replacing the name, belongs in a separate pull request.

## N01 — Griffiths 1969 is cited without a locator

At the end of 4.2a(a) (line 1031) and in the References, Griffiths 1969 carries only the page range of the article. Give a section or page, or say that it is cited for the definition of Griffiths positivity, which is what Demailly, Chapter VII, (6.4) credits it with.

## Previous findings

- The previous review had no finding. Its small corrections: C01 (second Check of 4.2a said "positive") repaired, the Check now reads "nonnegative, as the semipositivity of (a) requires"; C02 (locator of Demailly V §14 over the whole sentence) repaired, the definition and construction are now called "the standard ones, in this roadmap's formulation" and the locator is scoped "for a given exact sequence of holomorphic bundles"; C03 (description silent on this roadmap) repaired, the description now says "ComplexKahlerGeometry gains §3.5a … and §4.2a …; its K6.0 takes Nakano positivity from §4.2a"; C04 (unordered overlap with the pull request on soft-sheaf acyclicity) repaired, that pull request has merged and the Dependencies paragraph of Layer 4 carries both clauses. N01 not repaired, repeated above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.5a, sign of the weak equation | `u` of type `(p,q)`, `α` of type `(n−p,n−q−1)` | `d(u∧α) = ∂̄u∧α + (−1)^(p+q) u∧∂̄α`, so `∫v∧α = (−1)^(p+q+1)∫u∧∂̄α`; Demailly's `(−1)^(p+q)` is for `v` of degree `p+q−1` | agrees | none |
| 3.5a, first statement | `n=1`, `Z={0}`, `u=1/z`, `v=0`; `Z=Ω` | `1/z ∉ L²_loc` and `∂̄(1/z) = πδ₀ dz̄ ≠ 0`; `Z=Ω` makes the hypothesis empty, excluded by nowhere-density | holds; both hypotheses needed | none |
| 3.5a, cut-off route | `Z ⊂ {z₁=0}` | `λ_ε α` supported in `|z₁| ≥ ε/2`; `|∂̄λ_ε| ≤ C/ε` on `ε/2 ≤ |z₁| ≤ ε`, volume `≤ C′ε²`, product bounded; first factor `→ 0` | sound | none |
| 3.5a, second statement | `g = Σ a_k(z′) z_n^k`; `z̄` | `∫_(0<|z_n|<r)|g|² = 2πΣ|a_k|²∫₀^r ρ^(2k+1)dρ`, infinite if `a_k ≠ 0` for some `k ≤ −1`; `z̄` is `L²` but not holomorphic off `Z` | holds | none |
| 3.5a, reduction to a hypersurface | connected neighbourhood, defining functions `f_i` | all `f_i ≡ 0` would give `Z ⊇` the neighbourhood, against nowhere-density; so `Z ⊂ V(f_i)`, `f_i ≢ 0`; `Sing V(f)` has codimension ≥ 2, 3.5's Hartogs applies | sound | none |
| 4.2a, forms and convention | trivial line bundle, weight `e^(−φ)` | `Θ_(jk̄) = ∂_j∂̄_kφ`; `θ ≥ 0` iff `φ` plurisubharmonic; `⟨a,b⟩ = h(b,a)` is linear in `a`, matching Conventions (first slot conjugate-linear) | agrees with Demailly VII (6.1)–(6.4) | none |
| 4.2a(a), blocks | square `(D_S, −β*; β, D_Q)` | `SS` block `D_S² − β*∧β`, `QQ` block `D_Q² − β∧β*`; `(β*∧β)_(jk̄) = −β_k*β_j`, `(β∧β*)_(jk̄) = β_jβ_k*` | Demailly V (14.5)–(14.7) | none |
| 4.2a(a), three formulas | expand in coordinates | `θ_S(ξ⊗v) = θ_E − |Σξ_jβ_jv|²`; `θ_S(u) = θ_E(u) − |Σβ_ju_j|²`; `θ_Q = θ_E + |Σξ̄_jβ_j*w|²`, and `β(ξ)* = Σξ̄_jβ_j*` | Demailly VII (6.10); no Nakano claim for quotients | none |
| 4.2a route identity | line bundle, `s=1`, `|s|² = e^(−φ)` | left `e^(−φ)(∂_jφ ∂̄_kφ − ∂_j∂̄_kφ)`; right `⟨D′_js, D′_ks⟩ − ⟨Θ_(jk̄)s,s⟩` with `D′_js = −∂_jφ·s`: equal | holds (Griffiths 1970, (4.10)) | none |
| 4.2a(b), flat indefinite case | `V=ℂ²` on the unit disc, `S=span(1,z)`, `k=diag(1,−1)` and `diag(1,1)` | metric `1−|z|²`: `Θ_(11̄) = (1−|z|²)^(−2) > 0`; `1+|z|²`: `−(1+|z|²)^(−2) < 0`; `⟨s,τt⟩_S = ⟨σs,t⟩_W` gives `τ = σ*` on `W` | holds; hypothesis on `W` needed | none |
| 4.2a Check 1 | chart frame `(1,w)` of `O(−1)` | norm `1+|w|²`, `Θ_(11̄) = −(1+|w|²)^(−2)`; quotient `O(1)`: `+(1+|w|²)^(−2)` | true | none |
| 4.2a Check 2 | `g=(1,z)`; `p=1` | least norm of `c` with `g·c=1` is `1/|g|`; `Θ(Q) = ∂∂̄log|g|²`; `g=(1,z)`: `|w|²|ξ|²/(1+|z|²)²`; `p=1`: `0` | true as stated (nonnegative) | none |
| 4.2a Check 3 | `k_V` positive definite | (a) with `β=σ`: `θ_S = −|σ|² ≤ 0` | true | none |
| K6.0, "Nakano positivity is that of 4.2a's Hermitian form" | trivial line, `φ=|z|²` on `ℂ` | `θ(u) = |u₁|²`, the form of 4.2a on `T^(1,0)⊗E` | consistent | none |
| 3.4, 3.5 (sample; cited by 3.5a) | Demailly II (4.31); I (3.28); 3.5's Hartogs clause | singular locus analytic (demailly-agbook line 4929); Hartogs for `n ≥ 2` (line 1266); 3.5 states extension across `dim A ≤ n−2`, what 3.5a uses | locators and use verified | none |
| 2.1, Cauchy-transform holomorphy name | pinned Tau Ceti | README name absent; pinned name `differentiableOn_cauchyTransform_compl_tsupport` | untouched text | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5a | DifferentialGeometry Layer 5 (integration of top-degree forms) | yes, on `main` | yes | `integralTopForm`; listed in the supplier contracts as DifferentialGeometry 5 |
| 4.2a | SmoothBundlesConnections B2.2 (fibre metrics) | yes, on `main` | yes | positive-definite metrics; the indefinite form `k_V` of (b) is defined in the section itself |
| 4.2a | SmoothBundlesConnections B3–B4 (connections, flatness, curvature) | yes, on `main` (B3.1–B3.3, B4.1) | yes | flatness as `d_∇² = 0` in B4.1 |

- Source locators checked against the text: 14 (demailly-agbook V §14, Th. 14.3, Th. 14.5, (14.6)–(14.7), lines 13453–13554; VII (6.1)–(6.4), (6.10), lines 16633–16739; VIII Lemma 7.3, lines 18681–18720; II (4.31); I (3.28); Demailly 1982 Lemme 6.9, pp. 485–486; Skoda 1972 Lemme 2, pp. 560–561; Griffiths 1970 Lemmas 4.3, 4.5 (p. 137), 4.13 (p. 138), 4.14 and Theorem 5.2 (p. 139)).
- Library declarations opened at the pin: the Cauchy-transform file named in C01; `TauCeti/Geometry/Manifold/Complex/ShapeOperator.lean` (second fundamental form of holomorphic maps into inner product spaces, not of Hermitian sub-bundles); no Griffiths or Nakano notion in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 3 (table above). Consumers at this head cite and do not own: ComplexComparisonPartII (supplier table and C7.5–C7.8) and SingularHermitianMetricsAndL2Methods (its 3.2a is a corollary of §4.2a).
- Record audit: the merge base has 8 layers; none removed or retitled, no item removed, two sections added (3.5a, 4.2a). The 8 deleted lines are the rewrapped Dependencies, scope and reference sentences and the K6.0 sentence whose definition now lives in 4.2a.
- Dependency check: `depcheck: 37 roadmaps, 167 edges, 0 problem(s)`. No upward or cyclic supplier.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 27 `sorry` warnings, nothing else; the pull request changes no declaration, so no signature was compared again and no padding probe was needed.
- The pull request's text: the description's sentence on this roadmap agrees with the head (two sections added, K6.0 repointed, nothing renumbered).

Overlap check: read ComplexComparisonPartII, SmoothBundlesConnections, RealAnalyticGeometry; ComplexComparisonPartII uses the `∂̄`-extension and the sub-bundle curvature as a consumer, owner ComplexKahlerGeometry (§§3.5a, 4.2a); nothing else shared. The open pull requests that touch this pull request conflict in other folders only.

Source independence: changed passages only; 8 passages compared with 4 sources (3.5a's statement and route with demailly-agbook VIII.7.3, Demailly 1982 Lemme 6.9 and Skoda Lemme 2; 4.2a's definitions, statements and route with demailly-agbook V §14, VII §6 and Griffiths 1970 §4), none shared beyond formulas; the cut-off route has the steps of Demailly's short proof, which the argument forces, in other words and with reasons added. Largest share demailly-agbook, 5 of 10 locators in the changed passages; contents not compared (no layer added, removed or reordered).

Research link: 3.5a and 4.2a are inputs of Skoda's division theorem (Skoda 1972) and Demailly's `L²` estimates for semipositive bundles (Demailly 1982); 4.2a(b) is Griffiths' curvature of Hodge bundles (Griffiths 1970). Rests on the README's citations and the sources read.

## Not verifiable

- Griffiths 1969 (in the Kodaira volume): no legal open copy found; it is cited without a locator (N01) and no stated result rests on it alone.

Automatic checks set aside as false positives: of the two names the citation resolver could not find, `TauCeti.Analysis.Distribution.DeltaSeries` is a module path that exists at the pinned Tau Ceti, not a declaration (the other is C01).

## Source issues

- **Misprint** in demailly-agbook at Chapter VIII, Lemma 7.3, p. 382: the source says only that the set is an analytic subset of the open set; it should require empty interior, since for the whole open set the hypothesis is empty and the conclusion false; affects nothing.
- **Misprint** in demailly-1982 at Lemme 6.9, p. 485: the source omits the same empty-interior hypothesis on the analytic set; it should be required, as the reduction to a regular point inside a hyperplane uses it; affects nothing.
- **Misprint** in demailly-agbook at Chapter V, Th. 14.3, p. 273: the source calls β "the second fundamental of S in E"; it should read "second fundamental form"; affects nothing.
- **Gap** in skoda-1972 at Lemme 2, pp. 560–561: the source reduces to regular points of the hypersurface without extending across its singular locus, and passes from almost every `z′` to every `z′` silently; it should invoke Hartogs in codimension two and continuity of the coefficients; affects the proof.

## For the human reviewers

- The decision that published theorems of the family live in the general roadmaps was applied: §§3.5a and 4.2a state in full what SingularHermitianMetricsAndL2Methods now cites; nothing beyond it was found in this folder.
