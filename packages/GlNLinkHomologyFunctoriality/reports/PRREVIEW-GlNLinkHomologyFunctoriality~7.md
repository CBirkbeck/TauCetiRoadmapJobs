# Review of GlNLinkHomologyFunctoriality (pull request #3771 at 004b065)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 101 lines changed since `53837f0` finds the one finding of the previous review repaired, with `−2` times the right derivative of `ℷ_N` at `0` now stated as the slice-torus invariant, Lewark–Lobb's Definition 1.1 quoted beside it, and the trefoil value at `N = 2` added as a Check. The three small corrections and the format note are repaired as well, and the repairs introduce no new problem. There are no small corrections and no format notes; nothing is left for a human to decide.

## Previous findings

- R01 — repaired: "that `−2` times its right derivative at `0` is a slice-torus invariant in the sense of this layer (their Theorem 1.5, which states that the derivative itself is one for their Definition 1.1 …)"; Summary and Check agree.
- C01 — repaired: §9.2 now has "Prove that the filtration degrees do not depend on the orientation of the knot, `j_r(K^r) = j_r(K)`", with EquivariantGlNLinkHomology §§4.1, 6.1 in its *Needs*; the docstring no longer names `s̃_{P,α}`.
- C02 — repaired: the consumer list has a KhovanovArcAlgebras bullet (§§7.1–7.2), "the filtered movie maps of §9.1" in the SkeinLasagnaModules bullet, and a TensorProductAlgebrasAndKnotHomology bullet (§0.3, Layer 2), each matching the citing roadmap's head.
- C03 — repaired: the description reads "GeometricTopology (collars, isotopy extension, braid closures, the Wirtinger presentation, Seifert surfaces, torus knots, the concordance group and slice genus)".
- N01 — repaired: §4.4 names a route, "restrict the integral equivalences `f′`, `g′` … to the simple resolutions of the two sides, and compare them for each move with the foams and scalars of their Lemmas 3.18–3.19".

## Verified sound

| Statement | Instances tried | Values computed (README / source or recomputation) | Result | Change |
| --- | --- | --- | --- | --- |
| 9.5 `−2·ℷ_N′(0)` slice-torus | `N = 2`, `T(2, 3)`; general `T(p, q)` | LL Def 1.1: `|ν| ≤ g_s`, `ν(T(p,q)) = −(p−1)(q−1)/2` (ll-ups 115–120, 183–184); `−2ν`: `≤ 2g_s`, `(p−1)(q−1)`; trefoil `−2·(−1) = 2` | holds | none |
| 9.5 Check, trefoil | `N = 2`, `s = 2` | `ℷ_2 = −s·t/2 = −t` (Prop 1.9, ll-ups 212–213); derivative `−1`; `|−t| = t·1`; supplier §7.2 Check gives `t ↦ −t` on the right-handed trefoil | holds | none |
| 9.5 quasi-homomorphism and genus bounds | Thms 1.4, 1.7, Prop 1.8 | `≤ 2t` on `[0, 1]` (ll-ups 173–178); `g_s ≥ |ℷ(t)/t|`, `g(K₀, K₁) ≥ |ℷ(K₀)(t) − ℷ(K₁)(t)|/t`, `0 < t ≤ 1` (199–206) | holds | none |
| 9.2 reversal `j_r(K^r) = j_r(K)` | Wu Cor 1.5; unknot | isomorphism preserves quantum filtration and homological grading, `P` not necessarily generic (wu 164–168); supplier §4.1 over `ℂ`; unknot `K^r ≅ K` trivially | holds | none |
| 9.2 bound for unoriented surfaces | surface inducing `K₁^r` on top | orient with incoming end `K₀`: cobordism to `K₁` or `K₁^r`; `|j_r(K₀) − j_r(K₁^r)| ≤ 2(N−1)g` and `j_r(K₁^r) = j_r(K₁)` | holds | none |
| 9.3 `s_N` has the slice-torus bounds | `j_r = (N−1)s_N + 2r − N − 1` | `(N−1)|Δs_N| = |Δj_r| ≤ 2(N−1)g`, so `|Δs_N| ≤ 2g`; unknot `0`; `T(p, q)`: `(p−1)(q−1)` | holds | none |
| `IsSliceTorusBound` (docstring changed) | `K.reverse`; `ν = 0` | `ν K.reverse = ν K` proved at the pin from `abs_sub_le` with `g = 0` and `TauCeti.cobordismDistance_reverse_right`; `ν = 0` refuted at `T(2, 3)`: `0 ≠ 2` | holds | none |
| 4.4 route for `z₁, z₂ ∈ ℤ` | supplier §3.1 | §3.1 constructs the integral maps for every oriented colored variant of each move, over `Λ_N`; restriction to simple resolutions is §§4.2–4.3 (in *Needs*) | route has its inputs | none |

The rows for untouched statements stand as in the previous review, of `53837f0`.

- Source locators checked against the text: 8 (Lewark–Lobb, *Upsilon-like*, Definition 1.1, Theorems 1.4, 1.5, 1.7, Propositions 1.8, 1.9; Wu, Corollary 1.5 and its use in Corollary 1.15). The seeded sample falls in the changed passages at §§9.2 and 9.3 only, checked above.
- Library declarations opened at the pin: `TauCeti.cobordismDistance`, `TauCeti.cobordismDistance_comm`, `TauCeti.cobordismDistance_reverse_right`, `TauCeti.cobordismDistance_self` (KnotTheory/Cobordism.lean): 4.
- Cross-roadmap citations resolved: EquivariantGlNLinkHomology Conventions 8, §§3.1, 4.1, 6.1, 7.1, 7.2 at its open head; the citations of this roadmap in KhovanovArcAlgebras (§§7.1–7.2), SkeinLasagnaModules (§9.1), EquivariantKhovanovHomology (§§7.1, 9.3–9.4) and TensorProductAlgebrasAndKnotHomology (§§0.3, 2.2) at their open heads; all found.
- Dependency check on this head: `depcheck: 50 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings and nothing else. No statement changed; the elaborated types of the four declarations match the README, no binder lost.
- The pull request's title and description agree with this head; the supplier list of GeometricTopology now covers Layer 9.
- Overlap check: read EquivariantGlNLinkHomology, EquivariantKhovanovHomology, AnnularKhovanovHomology, KnottedSurfaceMovies, SkeinLasagnaModules (open) and KhovanovHomology, Foams, DiagrammaticCoherence (main); the change moves no ownership. EquivariantGlNLinkHomology owns the definition of `j_r`, `s̃_{P,α}`, `s_P^{(m)}`, `ℷ_N` and the unfiltered reversal isomorphism; this roadmap owns its filtered refinement and the concordance properties. Nothing has two owners.

Source independence: changed passages only; 8 passages compared with 2 sources (ll-ups, wu), none shared beyond forced formulas; largest share etw, about 67 of about 122 locators; the diff adds, removes and reorders no layer, so the comparison of contents with etw stands as before: independent.

Research link: Layers 5–6 are Ehrig–Tubbenhauer–Wedrich's functoriality theorem (2018) over ℤ; Layer 8 is Morrison–Walker–Wedrich's sweep-around theorem (2022), the input of skein lasagna modules; Layer 9 is the concordance theory of Lobb (2009, 2012), Lewark (2014), Lewark–Lobb (2016, 2019) and Wu (2011). Rests on the README and the sources read.

## Not verifiable

- Whether the quantum filtration of the foam model is carried to Wu's by the reversal isomorphism is a target of §9.2, not a cited fact; Wu's Corollary 1.5 was read in its statement only, not its proof in his §3.2.

## Source issues

- none

## For the human reviewers

- none
