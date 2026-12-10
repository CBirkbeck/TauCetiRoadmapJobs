# Review of FaltingsFinitenessAndIsogenyTheoremsPartII (pull request #4811 at 560cf8e)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 58 README lines changed since `340fcd3`. The change turns the four remaining "must provide" contracts into citations of new supplier sections (AbelianSchemesAndArithmeticModuli §A6.40, ArakelovGeometryAndAbelianHeights §5.10, ArithmeticGaloisDuality §R02.4.8) and into two targets of the roadmap's own (§§2.5–2.6); three of the four are sound and the new decay estimate is correct. One finding blocks: the new targets of §§2.5–2.6 take the analytic Fourier expansion of a Siegel cusp form, and the rationality of its coefficients, from AutomorphicBundles sections that do not state it, while SiegelModularForms on `main` does state the expansion. One format note (not blocking); nothing is left for a human to decide.

## R01 (P2) — The analytic Fourier expansion that the new targets of §§2.5–2.6 rest on is cited to AutomorphicBundles §§B4.2 and B5.1a, which do not state it

An implementer of the decay estimate of §2.6 starts from the expansion `u(τ)=Σ_T a_u(T)exp(2πi tr(Tτ))` over positive definite half-integral `T`, absolutely convergent on `H_g`, and the route (line 335) gives as its source "the cusp condition of AutomorphicBundles §B4.2 read on the expansions of §B5.1a"; the *Needs:* line of §2.6 (line 337) lists no other source for it. B5.1a is §12.2 of that roadmap: an algebraic, torsor-level Fourier–Jacobi expansion on a smooth toroidal model at neat level. It is not a Fourier series of a holomorphic function on `H_g` for `Sp_2g(ℤ)`, and AutomorphicBundles says so itself in its Scope and ownership: the comparison of Siegel Fourier–Jacobi expansions "with analytic Fourier series beyond rank one" is listed among the "consumer interfaces, not targets here". Its §12.14 (B5.13) gives the analytic comparison in rank one only, as this README's own contract paragraph says. So for `g ≥ 2` the expansion in §2.6, and with it the constant `M`, has no supplier; and the last clause of the existence route of §2.5 (line 323), "whose Fourier coefficients are rational (B5.1a)", asserts rationality of the analytic coefficients `a_u(T)` of §2.6 on the strength of the same section.

The expansion has an owner on `main`. SiegelModularForms §2.2 states the expansion of a holomorphic form over half-integral `T`, absolutely and locally uniformly convergent, with uniqueness of the coefficients, and its §3.2 states that at level `Γ_g` a form is cuspidal iff `a(T)=0` for every singular `T ≥ 0`, with the level-one comparison to the geometric cusp sections made through AutomorphicBundles §11.9 (B4.9). SiegelModularForms cites neither this roadmap nor any consumer of it, so the citation creates no cycle.

The smallest repair: in the route and the *Needs:* line of §2.6, in the Layer 2 Dependencies and in the supplier contracts, cite SiegelModularForms §§2.2 and 3.2 for the expansion and its support on positive definite `T` (with AutomorphicBundles §B4.9 for the passage from the cusp section of §2.5 to the holomorphic form), in place of "B4.2 read on the expansions of B5.1a". For the rationality clause of §2.5, state the comparison that is used as part of the existence target there, since AutomorphicBundles leaves it to its consumers: for a section over `ℚ`, the analytic coefficient `a_u(T)` in the fixed analytic trivialization is the Fourier–Jacobi coefficient of B5.1a at the standard zero-dimensional cusp, read at a neat level `n ≥ 3` and descended. The decay estimate itself needs no rationality and is correct as stated (computed below).

## N01 — Untouched text: locators given as extraction line numbers, and library declarations given with file line numbers

Not repaired, and not blocking. The README still carries about 110 locators of the form "bost95 lines 598–603" or "mz20 line 937" (several inside the paragraphs this change rewrites) and 14 library declarations followed by a file line number. Each already has the theorem and printed page, or the declaration's name and file, so the line numbers can be dropped.

## Previous findings

The previous report had no finding (R); its small correction and format note are accounted for.

- C01 — repaired: no "must provide" sentence or `gap:` token remains; the four contracts are now §A6.40, §5.10 (with Slopes §3.4 (ii)), §R02.4.8 and targets of §§2.5–2.6. The last of these introduces R01.
- N01 — not repaired: repeated above ("bost95 lines 598–603"; "`Basic.lean`, line 95").

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.6 decay: `\|u(x+iy)\| ≤ M exp(−πδ tr y)`, `M=Σ\|a_u(T)\|exp(−πδ² tr T)`, for `y−δy₀ ≥ 0`, `y_i ≥ δ` | general `T>0` half-integral; `g=1`, `u=Δ`, term `n`, at `y=δ` and `y→∞` | `tr(Ty) ≥ δΣt_ii y_i ≥ ½δ tr y + ½δ² tr T` since `t_ii ≥ 1`, `y_i ≥ δ`; `g=1`: `2πnδ ≥ πδ²(n+1)` iff `2n ≥ δ(n+1)`, true for `δ ≤ 1` | Holds; `M` is the series at `τ=(iδ²/2)·1` with absolute values, finite |
| §2.6 conclusion `y_i ≤ C D max(1,h_F)` from decay and §2.5 | combine the two bounds | `πδ tr y ≤ log M + C_g D max(1,h_F)`; `y_i ≤ tr y` as `y_j>0` | Holds, `C` depends on `g, δ` and the family |
| §2.5 existence of a rational cusp family without common zero | `g=1`; general `g` via ample `L` on `A_g^*` | `g=1`: `Δ` alone, weight 12, zero-free on `H`; general: loci `D(s) ⊂ A_g` cover, `s` vanishes on boundary, powers `s^(N/j)` keep `D(s)` | Statement true; route's analytic expansion unsupplied for `g ≥ 2` (R01) |
| §8.2 with §A6.40: cokernel of specialization torsion-free | non-CM family specializing to `End=ℤ[i]`; `n=2` | `ℤ → ℤ[i]`, cokernel `≅ ℤ`; `2φ ∈ ℤ` forces `φ ∈ ℚ∩ℤ[i]=ℤ` | Holds; base normal, characteristic 0, as A6.40 assumes |
| §3.4 with §R02.4.8: cyclic maximal subfield of degree the index | Hamilton `n=2`; invariants `1/3, −1/3` over `ℚ`, `n=3` | `ℚ(i)`, `u=j`, `j²=−1`; `ℚ(ζ₉)⁺` has local degree 3 at 2 and 3, `m=9`, `2⁹=512` | Supplier states exactly the presentation used, every `n` |
| §2.3 / contracts with §5.10 and Slopes §3.4 (ii): semistable section lattice, degree identity | type (1,2) on `E₁×E₂`, power `n`; normalization | rank `2n²`; `−½h_Del+¼log(2n²/(2π)²)`, exceeds principal by `¼log 2`; supplier's `h_F` "in Deligne's normalisation" = `h_F+(g/2)log π` here | Agree; first HN step is theta-stable and nonzero, hence all |

The rows of the previous reviews for untouched statements stand as in the previous review, of `340fcd3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§2.3, 2.4; Layer 2 Dependencies; contracts | ArakelovGeometryAndAbelianHeights §5.10 | yes, at this head | yes | model, cubist extension, rank `χ(L)`, degree identity, isometric irreducible theta action, base change |
| 2.3 | SlopesOfHermitianVectorBundles §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4, 3.4, 3.5, 4.5 (in RiemannHypothesisForDirichletLFunctions) | yes, all nine | yes | height of a map, symmetric powers and their slopes, `μ̂_max`, slope inequality 2.4 (a)–(b), base change, 4.5 bounds; 3.4 (ii): every step stable under isometric automorphisms |
| 2.4 | SlopesOfHermitianVectorBundles §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4, 3.4, 3.5, 4.5 (in RiemannHypothesisForDirichletLFunctions) | yes, all nine | yes | same sections as 2.3; 3.4 is the one the change adds |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A5.1–A5.4 | yes | yes | A5.1 exponential and period lattice; A5.2 Riemann forms; A5.3 Appell–Humbert, sections; A5.4 type `(d_i)`, `h⁰(L)=∏d_i`; untouched citation |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A5.2–A5.4 | yes | yes | Riemann form, line bundles, polarization type and degree; untouched citation |
| 2.3 | ArakelovGeometryAndAbelianHeights §§1.1–1.6, 2.4, 2.7, 3.4, 3.7, 5.8 | yes | yes | Hermitian bundles and degree, Hodge line, `h_Del=h_Fal+(g/2)log π`, stable height, semistable tangent bundle, matrix lemma in 5.8; untouched citations |
| 2.4 | ArakelovGeometryAndAbelianHeights §§3.4, 3.7, 5.8 | yes | yes | stable height, semistable tangent bundle, matrix lemma; untouched citations |
| 2.6 | ArakelovGeometryAndAbelianHeights §§5.7–5.8 | yes | yes | theta height and its comparison with `h_F`, entering through the value bound of §2.5; untouched citation |
| 3.4 | SemisimpleAlgebras Layers 2–3, 6 (in RepresentationTheory) | yes, on `main` | yes | Wedderburn presentation, double centralizer, index and maximal subfields of degree `deg D` (§§6.2–6.3); untouched citation |
| 8.2 | InverseGaloisAndArithmeticFundamentalGroups §§IG.2.4, IG.2.6 | yes | yes | Hilbert subsets and Hilbertian fields; full-group specialization over a Hilbertian field of characteristic 0; untouched citations |
| 8.2 | NeronModelsAndSemistableAbelianVarieties §6.0 | yes | yes | Noot's torsion specialization over a normal geometrically irreducible base, full-image closed points via `P/Φ(P)`; untouched citation |
| §2.5; contracts | ArakelovGeometryAndAbelianHeights §5.0b | yes | yes | `A_g^*` normal projective over `ℤ`, ample `L` with `π^*L ≅ ω̄^m` |
| §2.5 | AutomorphicBundles §§B4.2, B4.9 (= 11.2, 11.9) | yes | yes | cusp sections as kernel of restriction to the reduced boundary; analytic comparison |
| §§2.5, 2.6 | AutomorphicBundles §B5.1a (= 12.2) | yes | no | algebraic torsor-level expansion at neat level; analytic comparison beyond rank one disclaimed: R01 |
| §2.6 | AutomorphicBundles §B5.13 (= 12.14) | yes | yes, for `g=1` | rank-one analytic comparison |
| §3.4; Layer 3 Dependencies; contracts; scope | ArithmeticGaloisDuality §R02.4.8 | yes | yes | cyclic `E/F` of degree `n`, `D=⊕uⁱE`, `uⁿ=a∈Fˣ` |
| §8.2; Layer 8 Dependencies; contracts | AbelianSchemesAndArithmeticModuli §A6.40 (with A6.7, A6.25) | yes | yes | no `n`-torsion in the cokernel, `n` invertible; torsion-free in characteristic 0 |

- Source locators re-read for the changed passages: 2 (bost95 §4.2, Théorème 4.2 and the remarks after it, bost95 lines 398–453: good reduction proved, semistable case referred to Moret-Bailly; mz20 Lemma 4.3 and proof, mz20 lines 937–958).
- Cross-roadmap citations resolved at this head: 17 rows (table above), the untouched ones of the changed sections included; SiegelModularForms §§2.2, 2.3, 3.2 and AutomorphicBundles' Scope and ownership opened for R01.
- Record against the merge-base README: 8 layers, none removed or retitled; no Lean declaration removed or added; the supplier-contract heading for ClassFieldTheory is replaced by one for ArithmeticGaloisDuality, as the description says.
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged): two `sorry` warnings (lines 47, 68), nothing else.
- Automatic checks: all passed on this head; the bare `import Mathlib` note is not raised.
- Pull request's text: the paragraph on this roadmap states the four closures as the head has them (A6.40, §5.10 with Slopes §3.4 (ii), R02.4.8 replacing ClassFieldTheory, the cusp family and decay as targets of §§2.5–2.6) and the merge order against the conflicting open revision; no sentence contradicted.
- Overlap check: read ArakelovGeometryAndAbelianHeights, SlopesOfHermitianVectorBundles, FaltingsFinitenessAndIsogenyTheorems. Cubist models and section lattices: owner ArakelovGeometryAndAbelianHeights §5.10, cited. Invariance of Harder–Narasimhan steps: owner SlopesOfHermitianVectorBundles §3.4, cited. FaltingsFinitenessAndIsogenyTheorems shares none of the changed objects. Beyond the three lists, SiegelModularForms owns the Fourier expansion of Siegel forms (R01); the decay on the region `y ≥ δ diag(y)` and the zero-free cusp family are stated nowhere else and stay here.

Source independence: changed passages only; 3 passages compared with 2 sources (bost95, mz20), none shared; largest share mw95, 40 citations by source id; contents not compared (no layer added, removed or reordered).

Research link: Layer 2 is Bost's proof (bost95, 1996) of the Masser–Wüstholz period theorem; later layers are the Masser–Wüstholz isogeny and endomorphism estimates (mw93-isog-preprint, mw94-preprint, mw95), used by Richard–Yafaev (ry25, 2025) through the uniform integral Tate bounds of Layers 7–8. Rests on the README's summary and references.

## Not verifiable

- mw93-periods and mw95-refine (waived), igusa and fw84 (uncertified): the decay estimate attributed to Igusa's Lemma 20 was checked by direct computation, not against that text.
- The seeded sample targets outside §§2.4 and 8.2 lie in untouched text and were not re-read; in §§2.4 and 8.2 only the route and *Needs:* lines changed.

Automatic checks set aside as false positives: the overlap report that SuccessiveMinima §1.5 is defined only by an open revision (on `main`, 1.5 is a numbered item of Layer 1, so the citation resolves); the citation report that AutomorphicBundles has no B4.2 (that README maps B4 to Layer 11, so B4.2 is its §11.2); the report that the name `ScalarFourierJacobi.torsorDescription` is found nowhere (it is the name AutomorphicBundles gives its own target §12.2, cited here as that supplier's).

## Source issues

- none

## For the human reviewers

- none
