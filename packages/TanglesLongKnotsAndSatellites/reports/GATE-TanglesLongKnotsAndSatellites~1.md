# Answers to review — TanglesLongKnotsAndSatellites (head ea9f657, repairs in 18ebc2e)

Points H01–H18 are the remarks of the review of 612210c (F01–F07, C01–C07, N01, the question,
the note for human reviewers, the source issue); H19 is the reply claiming them fixed in ea9f657.
Each fix claimed for ea9f657 was checked against the text at that head. Line numbers refer to
`TauCetiRoadmap/TanglesLongKnotsAndSatellites/README.md` and `Suggested.lean` at 18ebc2e.

## H01 (CBirkbeck) — applied
GraphManifolds is no longer a supplier. The cable space `C(p, q)` is defined in the Conventions for every `q ≥ 1` (line 131). 5.2 cites only GeometricTopology 1.3 (line 571). The §2.7 and §3.3 comparisons and the `### From GraphManifolds` contract are gone, and Scope (line 872) keeps GraphManifolds only as the owner of the Seifert structures. The dependency check prints no CYCLE or UPWARD line (output below). One Seifert-structure term was left, in 4.3: "the regular fibre `x^q` is central" now reads "the class `x^q` is central" (line 518). `x^q = m^p l^q` commutes with `x`, `m` and `l` because `[m, l] = 1`.

## H02 (CBirkbeck) — applied
`exists_closure_bijective` now has the clause `∀ K z, z ≠ 1 → cl K z = invStereo (K.toEmbedding (circleParam z))` (Suggested.lean line 99). Since `cl K` is continuous, this clause determines `cl`, so a bijection of class sets no longer passes the test. Computed values:
- For `z = e^{iφ} ≠ 1`, `i(1 + z)/(1 − z) = −cot(φ/2)`, which is real and inverts `t ↦ (t − i)/(t + i)`.
- Mathlib's `stereoInvFunAux` at `2x` is `(2x + (‖x‖² − 1)e₃)/(‖x‖² + 1)`.
- At `x = t e₀` with `t = cot(θ/2)` this is `sin θ e₀ + cos θ e₃`, the smooth great circle of 2.1 (lines 283–285).

## H03 (CBirkbeck) — applied
Line 809 has `e₂ = y − 1 − u`. Recomputed over `ℤ[λ^{±1}, u]` from `ρ(w₂) = A B⁻¹ A⁻¹ B`: `z₂ = u² + (2 − y)u + 2` and `e₂ = y − 1 − u`. `S_{n−1}(zₖ)eₖ − S_{n−2}(zₖ)` equals `F_{wₖ^{−n}}` exactly, with unit 1, for every `k ∈ [−6, 6]` and `n ∈ [−3, 3]`. Every Check of 6.4 reproduces: trefoil `y − 1 − u`, figure-eight `u² + (3 − y)u + 3 − y`, `J(4, 2)`, `J(2, 4)` and `J(1, 2) = 1`.

## H04 (CBirkbeck) — applied
Item 1 of 6.4 (lines 782–786) states the two corrected clauses.
- `tr A`, `tr B` and `tr AB = y − u` are invariant under `λ ↔ λ⁻¹`, so the two characters agree.
- On a line invariant under a representation of `G`, the conjugate elements `a` and `b` act by the same scalar. For `A(λ)` and `B(λ, u)`, a common eigenvector with equal eigenvalues exists iff `u = 0`, so a `ρ_{λ,u}` factoring through `G` is irreducible iff `u ≠ 0`.
- At `u = 0` with `λ² ≠ 1`, the unique invariant line carries `λ` for one representation and `λ⁻¹` for the other, so the two are not conjugate even in `GL₂`.
- On the free group, `(1, λ⁻¹ − λ)` is a common eigenvector at `u = y − 2`.

`exists_conj_rileyA_rileyB` (line 184) is true as stated. If neither eigenvalue choice gave independent eigenvectors, `ρ(a)` and `ρ(b)` would be simultaneously diagonal and would commute.

## H05 (CBirkbeck) — applied
Line 674 has `q₁c + p₁d = 1`. In `H₁` of `⟨x₁, m₁ | x₁^{q₁} = m₁^{p₁}⟩`, `x₁ ↦ p₁` and `m₁ ↦ q₁` (4.1 for `T(q₁, p₁)`). For `(p₁, q₁) = (3, 2)`, the pair `(c, d) = (−1, 1)` satisfies the new condition and `m₁⁻¹x₁ ↦ 1`. The old pair `(−1, 2)` satisfied the old condition but `m₁⁻¹x₁² ↦ 4`.

## H06 (CBirkbeck) — applied
Line 759 states "fibred iff `|mn| ≤ 1`", with `mn = 0` the unknot. `mn t + (1 − 2mn) + mn t⁻¹` is monic exactly when `|mn| = 1` or `mn = 0` (where `Δ = 1`). Macasieb–Petersen–van Luijk list the unknot `J(0, l) = J(k, 0)` among the fibred knots right after Lemma 7.3 (MacasiebPetersenVanLuijk2011 lines 1652–1654).

## H07 (CBirkbeck) — applied
1.1 takes the gluing and its associativity, unit and interchange laws from DiagrammaticCoherence §1.1 (line 167). On main that section proves "associativity and unit/tensor/interchange laws geometrically". The carrier, isotopy rel boundary and the diffeomorphism action come from KnottedSurfaceMovies §1.1 (lines 154, 182). That roadmap's Conventions 1–2 and the bullets "Equivalence" and "Diffeomorphisms act" of its §1.1 say what is used. Scope defers both (lines 864–866). KnottedSurfaceMovies is a new roadmap in an open pull request, does not cite this roadmap, and must merge before it.

## H08 (CBirkbeck) — applied
This is the second of the two repairs offered: the lemma moves out of the Lean file instead of being marked in its docstring. A declaration whose docstring calls it a sanity check and not a headline, and which follows from `Monoid.PushoutI.of_injective` plus infinite order, is padding in the acceptance test.
- Removed from `Suggested.lean`: `twoStrandGroup_of_injective`, and with it `twoStrandVertex`, its instance, `twoStrandMaps` and `TwoStrandGroup`, which no other statement uses.
- The injectivity statement stays in the README as 3.3 item 2, without the two Lean tags (lines 409–410).
- The module docstring now says that the 3.3 amalgam is not stated because it needs the tangle-exterior carriers of Layer 1.

## H09 (CBirkbeck) — applied
Macasieb–Petersen–van Luijk Proposition 3.7 is cited in item 2 (line 791), in item 5 (line 808), in the docstring of `exists_lift_doubleTwist_iff` and in the References (line 995). That proposition holds for all `k, n`: the entries of `A Wₖⁿ − Wₖⁿ B` generate the ideal of `F_{k,n} = f_n(tr Wₖ)F_{k,1} − f_{n−1}(tr Wₖ)`, with `f_j = S_{j−1}` (MacasiebPetersenVanLuijk2011 lines 731–744).

## H10 (CBirkbeck) — applied
Item 5 (lines 809–811) and the supplier contract now say §0.7 states the identity for every `k`, and the inaccurate consumer line is gone. At the head of the SurfaceGroupCharacterVarieties revision, the third item of §0.7 is `W_kⁿ u − v W_kⁿ = (S_{n−1}(s_k) q_k − S_{n−2}(s_k))(u − v)` for all `k, n`. Its values `q₂ = y − 1 − u` and `s₂ = u² + (2 − y)u + 2` agree with item 5.

## H11 (CBirkbeck) — applied
Line 122 defines a pattern as "a knot `P` in the interior of `V`", with no meridian-disc clause. `w_geom(P) ≥ 1` remains a hypothesis of 5.1–5.5 and of the overview (line 25). The Check *Unknotted pattern* of 5.1 (`w_geom = 0`) is now inside the definition.

## H12 (CBirkbeck) — applied
Lines 292–293 now move the midpoint of the great-circle segment to the north pole. The knot then passes through `∞` along a great circle, and its stereographic image is a long knot.

## H13 (CBirkbeck) — applied
Lines 193–195 now use the right bound. A through-arc of `S·T` starts with a distinct through-arc of `S` and ends with a distinct through-arc of `T`, so a stack has at most `min(#S, #T)` of them. Every stack with the cap–cup tangle (0 through-arcs) has 0, while the vertical tangle has 2.

## H14 (CBirkbeck) — applied
Lines 646–648 now name a definite space. The map `π₁(X_J) → ℤ` is `w` times the abelianization. For `w ≠ 0` its image has index `|w|` and its kernel is the commutator subgroup, so the preimage is `|w|` copies of the infinite cyclic cover of `X_J`. For `w = 0` it is `ℤ` copies of `X_J`.

## H15 (CBirkbeck) — applied
`Suggested.lean` lines 1–5 are `import Mathlib` followed by four `TauCeti.*` modules, all present at the pin. The gate reports `imports=0 mathlib-subimports=0`.

## H16 (CBirkbeck) — answered
No: neither `[CharZero K]` nor the field hypothesis is needed. The equivalence holds over every commutative ring.

Proof:
1. Let `σ` be the anti-automorphism of `F(a, b)` that reverses words and swaps `a` and `b`. Then `σ(ab⁻¹) = a⁻¹b`, `σ(a⁻¹b) = ab⁻¹` and `σ(ab) = ab`, so `σ(wₖ) = wₖ` and `σ(wₖ⁻ⁿ) = wₖ⁻ⁿ` for all `k, n`.
2. Over `ℤ[λ^{±1}, u, u⁻¹]`, the map `M ↦ D Mᵀ D⁻¹` with `D = diag(1, −u)` is an anti-automorphism that swaps `A` and `B`. It therefore fixes `V = ρ(wₖ⁻ⁿ)`, which gives `V₂₁ = −u V₁₂` in `ℤ[λ^{±1}, u]`.
3. It follows that `V A − B V = F_v · [[0, 1], [u, 0]]` identically.

So over any commutative ring, `ρ(v)A = Bρ(v)` holds iff `F_v = 0`. The identity was also checked by computation for `k ∈ [−6, 6]` and `n ∈ [−3, 3]`.

The statement was not edited, because the review asked a question. With this proof, `exists_lift_doubleTwist_iff` can be stated over `{R : Type*} [CommRing R]`, and `ℚ` can become `ℤ` in item 2.

## H17 (CBirkbeck) — answered
The continued fractions of 6.1 (line 697) are mathematical data with their locator (MPvL §2.3), not reused prose. Each was recomputed against the rule `q/p ≡ l/(1 − kl)` with `p = |kl − 1|`, and all agree:

| `(k, l)` | fraction | value |
|---|---|---|
| `(4, 4)` | `[1, 2, 1, 2, 1]` | `15/11` |
| `(3, 4)` | `[1, 1, 1, 2, 1]` | `11/7` |
| `(4, −2)` | `[1, 3, 2]` | `9/7` |
| `(2, −2)` | `[1, 1, 2]` | `5/3` |
| `(−2, 4)` | `[2, 3, 1]` | `9/4` |
| `(−4, −4)` | `[3, 1, 3]` | `15/4` |

## H18 (CBirkbeck) — answered
The README no longer cites Macasieb–Petersen–van Luijk Remark 2.3; item 1 states the corrected clauses (lines 782–786). The source issue is confirmed. Remark 2.3 speaks of non-conjugacy "for `r₀ = 0`" (MacasiebPetersenVanLuijk2011 lines 383–390), but in that paper's normalization the reducible representations are those with `r₀ = 2` (line 347).

## H19 (kim-em) — answered
The fixes the reply claims are in ea9f657 as described (H01–H18), with two differences: C01 is now settled by removing the lemma, not by marking it in its docstring (H08), and the leftover "regular fibre" wording of 4.3 is replaced (H01). The claim that `stereographic'` uses an arbitrary isometry holds: it composes with `OrthonormalBasis.fromOrthogonalSpanSingleton`, a chosen basis. H16 supplies the proof over every commutative ring that the reply asked for before removing `[CharZero K]`.

## Build

`lake build TauCetiRoadmap.TanglesLongKnotsAndSatellites.Suggested`: **Build completed successfully (18774 jobs).** The warnings are five "declaration uses `sorry`" (lines 96, 119, 174, 184, 193) and the module-system note on `import Mathlib`.

## Gate

    gate TanglesLongKnotsAndSatellites: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=1 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 FAIL
      depcheck: NOT IN ORDER: TanglesLongKnotsAndSatellites (insert it after its last supplier)

The only failure is the design-stage placement line. The roadmap is new and not yet in the merge order.

## Dependency check

    NOT IN ORDER: TanglesLongKnotsAndSatellites (insert it after its last supplier)
    depcheck: 50 roadmaps, 247 edges, 1 problem(s)

There is no UPWARD or CYCLE line.

## Signatures

All 22 remaining declarations were checked with `#check @name`. The checks were appended to `Suggested.lean` for one build, and the file was then restored. Each elaborated type matches its README statement and no binder was lost. The only change from the earlier signature list is the removal of the five two-strand declarations (H08).

## Suppliers and ownership

- **Defined only by an open revision.** SurfaceGroupCharacterVarieties Layer 0 and §§0.1, 0.4 and 0.7 (cited in 6.4 and in the supplier contract) exist only at the head of that roadmap's open revision, which must merge first.
- **New roadmaps still in pull requests.** GraphsOfSpaces and KnottedSurfaceMovies are suppliers that are new roadmaps in open pull requests. Neither cites this roadmap.
- **DiagrammaticCoherence.** It is on main.
- **No new owner claims.** These repairs add no ownership claim and no `Suggested.lean` declaration.

## Sources

Macasieb–Petersen–van Luijk (arXiv 0902.2195v1) was read through the sources service and not recorded in a manifest, since this job does not edit `sources.toml`. Its Propositions 2.1, 2.2 and 3.7, Remark 2.3, Lemma 7.3, its normalization (`B` has lower-left entry `2 − r`, so `r = 2 + u`) and its bibliography entries [3], [26] and [27] match the README's locators. No text was requested, and no `needs-references.toml` was written.

## Adversarial pass (statements changed in ea9f657 and 18ebc2e)

| Statement | Instances | Values | Result | Change |
|---|---|---|---|---|
| `e₂`, `z₂`, recursion (6.4.5) | k ∈ [−6, 6], n ∈ [−3, 3] | `e₂ = y − 1 − u`; `z₂ = u² + (2 − y)u + 2`; recursion = `F` with unit 1 in all 91 cases | true | none |
| `V A − B V = F_v[[0, 1], [u, 0]]` (H16) | same 91 cases, and the proof | the identity holds in every case | true over ℤ | answer only |
| 6.4 Checks | J(2, 2), J(2, −2), J(4, 2), J(2, 4), J(1, 2) | `y − 1 − u`; `u² + (3 − y)u + 3 − y`; `−u³ + (y − 5)u² + (3y − 8)u + 2y − 3`; `−u³ + (2y − 3)u² − (y² − 3y + 4)u + 2y − 3`; `1` | match | none |
| Item 1 conjugacy clauses | u = 0 with λ = 2; u = y − 2 on F(a, b) | invariant line has λ = 2 vs λ⁻¹ = 1/2; common eigenvector `(1, λ⁻¹ − λ)` with eigenvalues `λ⁻¹`, `λ` | true | none |
| `exists_conj_rileyA_rileyB` | trace² ≠ 4; parabolic (λ = ±1) | one eigenvalue choice gives independent eigenvectors, else ρ(a), ρ(b) commute | true | none |
| Meridian of 5.5 | (p₁, q₁) = (3, 2) | `(−1, 1) ↦ 1`; old `(−1, 2) ↦ 4` | true | none |
| Fibredness (6.3) | mn = 0, ±1, 2 | Δ = 1; monic; monic; `2t − 3 + 2t⁻¹` not monic | true | none |
| Torus-knot longitude (4.1) | (2, 3) | `h ↦ pq = 6`, `λ = h μ⁻⁶ ↦ 0` | true | none |
| Closure clause (2.1, Lean) | z = e^{−iθ} near 1 | `invStereo(cot(θ/2) e₀) = sin θ e₀ + cos θ e₃` | true | none |
| Through-arc bound (1.1 Check) | σ₁ · cap–cup | 2 and 0 through-arcs give 0 | true | none |
| Cyclic cover (5.4) | w = 0, 2 | ℤ copies of X_J; 2 copies of X̃_J | true | none |
| 4.3 centrality | ⟨x, m, l \| [m, l], x^q = m^p l^q⟩ | `x^q = m^p l^q` commutes with m, l, x | true | wording only (H01) |
| 4-plat table (6.1) | the six cases of H17 | as tabulated in H17 | match | none |
