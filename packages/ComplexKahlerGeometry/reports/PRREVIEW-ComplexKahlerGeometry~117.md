# Review of ComplexKahlerGeometry (pull request #6706 at bc395f8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 166 changed lines since `2eed295`. I recomputed the two added sections (3.5a, which extends `∂̄`-equations across analytic sets; 4.2a, the curvature of sub-bundles and quotient bundles) and the changed lines of 2.1, 4.4 and 6.1, and I read every new locator in Demailly's book, Demailly 1982, Skoda 1972 and Griffiths 1970. The statements are true as written, with their signs and hypotheses. One finding blocks: SingularHermitianMetricsAndL2Methods, which is on `main` and is one of this pull request's folders, still states the theorems of 4.2a and 3.5a in full and cites neither section, so after the merge each theorem would have two owners. There are also two small corrections and two format notes, none of them blocking. Nothing is left for the human reviewers to decide.

## R01 (P2) — After this change, SingularHermitianMetricsAndL2Methods §§3.2a and 3.4 plan the same theorems as the new §§4.2a and 3.5a, and neither roadmap cites the other

This matters because an implementer would find each theorem planned twice, with two routes and two places to mark it done. The family roadmap would also go on restating what the general roadmap now owns. SingularHermitianMetricsAndL2Methods (SHM below) is on `main`, and this pull request changes only one line of it.

The overlap, in SHM's README at this head:
- §3.2a (a), line 792, gives the block form `(D_S, −β*; β, D_Q)`, `Θ_S = Θ_E|_S + β*∧β`, `Θ_Q = Θ_E|_Q + β∧β*` and the three Griffiths and Nakano formulas of 4.2a(a).
- §3.2a (b), line 802, gives `Θ_S = −σ*∧σ` for a sub-bundle of a flat bundle with a parallel indefinite form. Its hypotheses are those of 4.2a(b), including the sub-bundle `W` on which the form is negative definite.
- The route of §3.2a is the route of 4.2a, nearly word for word.
- §3.4, line 905, states 3.5a's two statements: the extension of `∂̄u = g` across a nowhere-dense closed analytic subset for `L²_loc` data, and the corollary for `L²_loc` functions that are holomorphic off it. 3.5a is the slightly more general of the two, since it asks only `L¹_loc` of the right-hand side.

SHM still owns these theorems, and nothing links the two sets of statements:
- The one SHM line this pull request changes (785) cites §4.2a only for the definition of the Nakano form.
- SHM §3.4's *Needs:* cites ComplexKahlerGeometry K3, which now contains 3.5a itself.

ComplexKahlerGeometry is SHM's supplier, so §§4.2a and 3.5a are the right owners, and this folder needs no change. The smallest repair is in SHM, inside this pull request. In §3.2a, say that (a), apart from its last sentence, and (b), apart from its reading for variations of Hodge structure, are ComplexKahlerGeometry §4.2a. In §3.4, say the same of §3.5a. Then add §§3.5a and 4.2a to SHM's supplier sections. The head of #3027 already carries exactly these lines, in SHM's §3.2a and §3.4 (its "*Corollary of:*" lines) and in its supplier list, and this part leaves them out.

## C01 — ShimuraData Layer 3.1 already specifies the holomorphic sub-bundle condition that 4.2a(a) now defines in general

ShimuraData (on `main`, README line 297) defines, for its Hodge filtrations, "a vector subbundle whose inclusion is holomorphic; locally a holomorphic frame extends to a frame of the ambient bundle". It owns the equivalence of these two conditions as a target, and its supplier list (line 1598) says that Layer 3.1 specifies the condition. ComplexKahlerGeometry is ShimuraData's supplier, so 4.2a's general definition is the right home, and nothing in this folder needs to change. A separate pull request would have ShimuraData Layer 3.1 cite §4.2a for the definition and keep only what is special to its filtrations.

## C02 — In the second Check of 4.2a, `|w|²` has to be the quotient norm, not the modulus of `w` read through `Q ≅ O`

The Check (line 1067) first identifies `Q` with `O` through `g`, and then writes `θ_Q = |w|²·Σ(∂_j∂̄_k log|g|²)ξ_jξ̄_k`. If `w` is read as the complex number given by that identification, the correct value is `|g|^(−2)|w|²·Σ(∂_j∂̄_k log|g|²)ξ_jξ̄_k`, because the quotient metric is `|g|^(−2)`. For `g = (1, z)` that is `|w|²|ξ|²(1+|z|²)^(−3)`, not `|w|²|ξ|²(1+|z|²)^(−2)`. Write `|w|²_Q` or `|g|^(−2)|w|²`. The nonnegativity that the Check tests is unaffected.

## N01 — Griffiths 1969 is cited without a locator

At the end of 4.2a(a) (line 1032) and in the References, Griffiths 1969 has only the page range of the article. Give a section or page, or say that it is cited for the definition of Griffiths positivity, which is what Demailly, Chapter VII, (6.4) credits it with.

## N02 — The *Needs:* paragraph of 3.5a names DifferentialGeometry without a layer, and carries a remark

"DifferentialGeometry's integration of top-degree forms" (line 891, and again in Layer 3's Dependencies, line 904) names no layer or section, so the dependency tools record no edge. The supplier contracts already call this DifferentialGeometry 5, and its heading is Layer 5, item 5.2. Separately, the parenthetical "(the expansion … are proved in this target)" is a remark, and it would read better in the prose before the paragraph.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.5a, sign of the weak equation | `u` of type `(p,q)`, `α` of type `(n−p,n−q−1)` | `d(u∧α) = ∂̄u∧α + (−1)^(p+q)u∧∂̄α` on `(n,n−1)`-forms, so `∫v∧α = (−1)^(p+q+1)∫u∧∂̄α`; Demailly's `(−1)^(p+q)` is for degree `p+q−1` | agrees | none |
| 3.5a, first statement | `n=1`, `Z={0}`: `u=1/z`; `u=|z|^(−1/2)`; `Z=Ω` | `∫|z|^(−2)` diverges and `∂̄(1/z)=πδ₀`; `|z|^(−1/2)` is `L²_loc` with `|∂̄u| = |z|^(−3/2)/4` in `L¹_loc`, no point mass; `Z=Ω` excluded by nowhere-density | holds, both hypotheses needed | none |
| 3.5a, cut-off route | `Z ⊂ {z₁=0}`, `λ_ε = λ(|z₁|/ε)` | `∂̄λ_ε` lives on `ε/2 ≤ |z₁| ≤ ε` with size `≤ C/ε`; slab volume `≤ C′ε²`; product bounded; `∫_(|z₁|≤ε)|u|²|α|² → 0` | sound | none |
| 3.5a, second statement | `g = Σa_k(z′)z_n^k` on polydisc × punctured disc | `∫_(0<|z_n|<r)|g|² = 2πΣ|a_k|²∫₀^r ρ^(2k+1)dρ`, infinite if some `a_k ≠ 0`, `k ≤ −1`; holomorphic `a_k` vanishing a.e. vanish | holds | none |
| 3.5a, reduction to `V(f)` | connected neighbourhood, local equations `f_i` | all `f_i ≡ 0` would put an open set in `Z`; `Sing V(f)` has dimension `≤ n−2` (3.4), so 3.5's Hartogs applies | sound | none |
| 4.2a, forms and slot convention | trivial line with weight `e^(−φ)` | `A = −∂φ`, `Θ = ∂∂̄φ`, `Θ_(11̄) = φ_(zz̄)`; `⟨a,b⟩ = h(b,a)` linear in `a`, matching Conventions | agrees with Demailly VII (6.1)–(6.4) | none |
| 4.2a(a), block form | square `(D_S, −β*; β, D_Q)` | `SS` block `D_S² − β*∧β`, `QQ` block `D_Q² − β∧β*`; `⟨D_E t, s⟩ = −⟨t, βs⟩` gives `−β*` | Demailly V (14.4)–(14.7) | none |
| 4.2a(a), three formulas | expand `(β*∧β)_(jk̄) = −β_k*β_j`, `(β∧β*)_(jk̄) = β_jβ_k*` | `θ_S = θ_E − |Σξ_jβ_jv|²`; `θ_S(u) = θ_E(u) − |Σβ_ju_j|²`; `θ_Q = θ_E + |Σξ̄_jβ_j*w|²` | Demailly VII (6.10); no Nakano claim for quotients | none |
| 4.2a route identity | line bundle, `s` with `|s|² = e^(−φ)` | left `e^(−φ)(φ_jφ_k̄ − φ_(jk̄))`; right `⟨−φ_js, −φ_ks⟩ − φ_(jk̄)e^(−φ)`: equal | Griffiths 1970 (4.10) | none |
| 4.2a(b) | `V=ℂ²` over the unit disc, `S = span(1,z)`, `k = diag(1,−1)` | `S^(⊥k) = span(z̄,1)`, `σ(∂_z)s = (z̄,1)/(1−|z|²)`, `−k`-norm² `1/(1−|z|²)`; direct `Θ_(11̄)|s|² = (1−|z|²)^(−1)` | equal, positive | none |
| 4.2a Check 1 | chart frame `(1,w)` of `O(−1)` | `h = 1+|w|²`, `Θ_(11̄) = −(1+|w|²)^(−2)`; quotient `O(1)` isometric to `O(−1)*` via `Λ²ℂ²`: `+(1+|w|²)^(−2)` | true | none |
| 4.2a Check 2 | `g = (1,z)`; `p = 1` | quotient metric `|g|^(−2)`, `Θ(Q) = ∂∂̄log|g|² = (1+|z|²)^(−2)`; `θ_Q = |w|²_Q|ξ|²(1+|z|²)^(−2) ≥ 0` | true with `|w|_Q` | C02 |
| 4.2a Check 3 | `k = diag(1,1)` in the example above | metric `1+|z|²`, `Θ_(11̄) = −(1+|z|²)^(−2)`; generally `θ_S = −k(σ(ξ)v, σ(ξ)v)` | true; hypothesis on `W` needed | none |
| 2.1, holomorphy off the support | pinned `Integrable f ⊢ DifferentialOn ℂ (cauchyTransform f) (tsupport f)ᶜ`; `f = 0` | compactly supported C¹ `f` is integrable; `f = 0`: transform zero, entire; 2.3's `χf` has `tsupport ⊆ tsupport χ` | matches the pin | none |
| 4.4, *Needs:* | SmoothBundlesConnections B3.3, B4.1; Mathlib torsion | B3.3 identifies induced connections with `CovariantDerivative`; B4.1 curvature operator; `CovariantDerivative.torsion : T_x → T_x → T_x` at the pin | each input where stated | none |
| 6.1, Nakano positivity from 4.2a | trivial line, `φ = |z|²` on ℂ | `Θ_(11̄) = 1`, `θ(u) = |u₁|²`; `ω = (i/2)dz∧dz̄` gives `½|u₁|²`, so `a = 2`, as 6.1's Check says | consistent | none |
| R01: SHM §§3.2a, 3.4 against §§4.2a, 3.5a | SHM at this head, lines 792, 802, 905 | identical formulas and hypotheses (the sub-bundle `W`); §3.4 asks `u, g ∈ L²_loc`, 3.5a asks `u ∈ L²_loc`, `v ∈ L¹_loc` | two owners | R01 |
| C01: ShimuraData Layer 3.1 | ShimuraData on `main`, lines 297, 1598 | its condition (holomorphic inclusion ⇔ local frames extend) equals 4.2a's definition by part of a holomorphic frame | same object; later roadmap | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | GlobalHolomorphicFunctions Layer 2.5 (finite-rank Runge operator), through 2.2's parameter form | yes, on `main` (2.5, `exists_finite_rank_runge_operator`) | yes | Runge pair, open `U ⊇ K`, collar `L`, error on K at most ε times the sup of f on L, with points, weights and outputs independent of f; each `K_(j−1)^+` is filled in Ω |
| 2.3 | GlobalHolomorphicFunctions Layer 7.1 (scalar solver `exists_smooth_conjWirtingerDeriv_eq`) | yes, on `main` (7.1) | yes | every open Ω ⊆ ℂ, smooth f, smooth u with `u_x + i u_y = 2f`; cited as 2.3's scalar case; the change in 2.3 only renames a Tau Ceti declaration |
| 3.5a | DifferentialGeometry, integration of top-degree forms | yes, on `main` (Layer 5, item 5.2) | yes | `integralTopForm`; no layer named in the line (N02) |
| 4.2a | SmoothBundlesConnections B2.2 (fibre metrics) | yes, on `main` | yes | positive-definite metrics; the indefinite form of (b) is defined in 4.2a itself |
| 4.2a | SmoothBundlesConnections Layers 3–4 (connections, flatness, curvature) | yes, on `main` (B3.3, B4.1) | yes | B4.1: curvature operator and `d_∇² = 0` on a flat bundle |
| 4.4 | SmoothBundlesConnections Layers 3–4 (induced covariant derivatives, curvature) | yes, on `main` | yes | B3.3 identification with Mathlib's `CovariantDerivative`; B4.1 `curvatureOperator` |

- Source locators checked against the text: 14. These are demailly-agbook V §14 with Th. 14.3, Th. 14.5 and (14.6)–(14.7) (lines 13453–13554, pp. 273–275); VII (6.1)–(6.4) and (6.10) (lines 16633–16739, pp. 338–340; (6.1)–(6.4) sit on p. 338); VIII Lemma 7.3 (lines 18681–18726, pp. 382–383); Demailly 1982 Lemme 6.9 (lines 1023–1053, pp. 485–486); Skoda 1972 Lemme 2 (lines 557–585, pp. 560–561); and Griffiths 1970 Lemmas 4.3, 4.5 (p. 137), 4.13 (p. 138), 4.14 and Theorem 5.2 (p. 139) (lines 454–572).
- Library declarations opened at the pin: `TauCeti.differentiableOn_cauchyTransform_compl_tsupport` and `TauCeti.cauchyTransform` (`TauCeti/Analysis/Complex/Pompeiu/Basic.lean`), and `CovariantDerivative.torsion` (`Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/Torsion.lean`). There is no Griffiths or Nakano notion in either library. Tau Ceti's `secondFundamentalForm` (`TauCeti/Analysis/InnerProductSpace/SecondFundamentalForm.lean`) belongs to maps into inner product spaces, not to Hermitian sub-bundles.
- Cross-roadmap citations resolved: 6 in the changed sections (table above). Consumers at this head: ComplexComparisonPartII cites §§3.5a and 4.2a as their owner (C7.5, C7.6, C7.8 and its supplier table); SHM is R01.
- Record audit: the merge base has 8 layers, and none is removed or retitled; no item is removed and two sections are added. Of the 13 deleted lines, two are the renamed declaration in 2.1 and 2.3, two the 4.4 *Needs:* line, two the K6.0 sentence, and the rest rewrapped Dependencies, scope and reference sentences.
- Dependency check output: `depcheck: 37 roadmaps, 147 edges, 0 problem(s)`. No upward or cyclic supplier.
- Automatic checks: all passed. `Suggested.lean`, unchanged here, elaborates with 27 `sorry` warnings and nothing else. In the four definitions the signature tool flagged (`dolbeaultCocycles`, `dolbeaultCoboundaries`, `DolbeaultCohomology`, `lefschetzMap`), the bodies need none of the omitted binders.
- The pull request's text: its sentence on this roadmap ("ComplexKahlerGeometry (∂̄-equations across analytic sets; curvature of sub- and quotient bundles)") agrees with the head. The corrected names in 2.1 and 4.4 change no section, statement or supplier roadmap.
- Previous review (of #3027 at `f9436a3`, the same folder text): no finding; its one format note, on Griffiths 1969, is not repaired (N01). Other open pull requests changing this folder (#3027, #5417) do not conflict with it here.

Overlap check: read ComplexComparisonPartII, SmoothBundlesConnections and RealAnalyticGeometry. ComplexComparisonPartII consumes §§3.5a and 4.2a, and their owner is ComplexKahlerGeometry; nothing else is shared with these three. Searching by object found two more. SingularHermitianMetricsAndL2Methods §§3.2a and 3.4 state the same theorems (R01; the owner should be ComplexKahlerGeometry). ShimuraData Layer 3.1 specifies the holomorphic sub-bundle condition (C01; the owner should be ComplexKahlerGeometry).

Source independence: changed passages only. I compared 9 passages with 4 sources: 3.5a's statement and route with demailly-agbook VIII.7.3, Demailly 1982 Lemme 6.9 and Skoda Lemme 2; 4.2a's definitions, statements and route with demailly-agbook V §14 and VII §6 and with Griffiths 1970 §4. Nothing is shared beyond formulas. The cut-off route takes the steps of Demailly's short proof, which the argument forces, in other words. The largest share is demailly-agbook, 5 of 10 locators in the changed passages. Contents were not compared, since no layer is added, removed or reordered.

Research link: 3.5a and 4.2a are inputs of Skoda's division theorem (Skoda 1972) and of Demailly's `L²` estimates for semipositive bundles (Demailly 1982). 4.2a(b) is the curvature computation behind Griffiths' curvature of Hodge bundles (Griffiths 1970, Theorem 5.2). This rests on the README's citations and on the sources I read.

## Not verifiable

- Griffiths 1969 (in the Kodaira volume): it is in neither the source cache nor the manifest; it is cited without a locator (N01), and no stated result rests on it alone.

Automatic checks set aside as false positives: the citation resolver reported `TauCeti.Analysis.Distribution.DeltaSeries` (5.2, untouched) as found nowhere. It is a module path that exists at the pinned Tau Ceti, not a declaration.

## Source issues

- **Misprint** in demailly-agbook at Chapter VIII, Lemma 7.3, p. 382: the source asks only for an analytic subset of the open set; it should require empty interior, since for the whole open set the hypothesis is empty and the conclusion fails; affects nothing.
- **Misprint** in demailly-1982 at Lemme 6.9, p. 485: the source omits the same empty-interior hypothesis on the analytic set; it should be required; affects nothing.
- **Misprint** in demailly-agbook at Chapter V, Th. 14.3, p. 273: the source calls β the second fundamental of S in E, dropping a word; it should read second fundamental form; affects nothing.
- **Gap** in skoda-1972 at Lemme 2, pp. 560–561: the source works only near regular points of the hypersurface and passes from almost every z′ to every z′ silently; it should extend across the singular locus by Hartogs in codimension two and use holomorphy of the coefficients; affects the proof.

## For the human reviewers

- none
