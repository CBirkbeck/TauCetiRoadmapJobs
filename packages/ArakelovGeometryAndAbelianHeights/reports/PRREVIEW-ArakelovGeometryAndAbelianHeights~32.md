# Review of ArakelovGeometryAndAbelianHeights (pull request #6706 at bc395f8)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 679 changed lines since `2eed295`. All nineteen new sections were checked against their sources and recomputed; no statement is false. Two groups of them are already stated and owned on `main`, and this part does not carry the #3027 revisions that would turn those copies into corollaries. Layers 1A–1B with §§1.2a, 1.5a, 1.5b and 1.6a repeat SlopesOfHermitianVectorBundles Layers 1–3 (R01), and §§5.1a–5.1d repeat SingularHermitianMetricsAndL2Methods §§5.1–5.4 (R02). Separately, `Suggested.lean` says the maximal-slope statements cannot be stated, but they can be stated against Tau Ceti's `HermitianBundle` at the pin (R03). There are five small corrections (one on untouched text) and four format notes (two on untouched text), none blocking; nothing beyond the usual scope confirmation is left for a human.

## R01 (P2) — Layers 1A–1B and §§1.2a, 1.5a, 1.5b and 1.6a restate SlopesOfHermitianVectorBundles §§1.1–1.7, 2.1–2.5 and 3.1–3.5, which that roadmap owns on `main`, so after this part merges two roadmaps own the same results

After the merge, `main` would state the heights of linear maps, the maximal and minimal slopes, Bost's slope inequality in all its forms, the Harder–Narasimhan filtration with its base change, symmetric powers with their quotient metrics, and the Gram formula twice, and two Scope paragraphs would claim them. A consumer could not tell which to cite (FaltingsFinitenessAndIsogenyTheoremsPartII cites the other copy; see C01), and an implementer would get two targets for each theorem.

`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles/README.md` is on `main` and this pull request does not change it. Its Scope (line 1176) claims as its own the heights of vectors and linear maps, symmetric powers with the quotient metrics, `μ̂_max`, `μ̂_min` and semistability, the Harder–Narasimhan steps, filtration, slopes and polygon, and Bost's slope inequality. This head's Scope (line 2411) now claims "the heights of linear maps between them, their slopes, maximal and minimal slopes and Harder–Narasimhan filtration, and Bost's slope inequality". The sections correspond one to one: 1.2a to its 1.3a, 1.5a to 1.2, 1.5b to 1.1, 1.6a to 1.7, 1A.1 to 1.3, 1A.2 to 1.4, 1A.3 to 2.1, 1A.4 to 2.2, 1A.5 to 2.3–2.4, 1A.6 to 2.5, and 1B.1–1B.5 to 3.1–3.5. Their Checks are the same, word for word: the `ℚ(i)`, `V = K·(1,1)` example with relative height 2 is its line 66 and this head's §1.5b; the bundle `ℤ²` with Gram matrix `diag(1, e^{−2c})` and the `A₂` lattice recur as well. Citing that roadmap from here is not possible, because it cites this roadmap's §§1.1–1.6 (its lines 24, 61 and 86) and the citation would close a cycle. At #3027's head that roadmap is revised so that each of these sections carries a `*Corollary of:*` line citing §§1.2a–1B.5 here, and its Scope defers the published statements to them. This part does not carry that revision. The description's "Every citation resolves on main or in this part" holds for citations, but not for ownership.

The smallest repair is either of two. One: carry #3027's revision of SlopesOfHermitianVectorBundles into this pull request, keeping its sections under their ids with the `*Corollary of:*` lines and changing its Scope and "Not owned here" paragraphs. Two: leave Layers 1A–1B and §§1.2a, 1.5a, 1.5b and 1.6a, with this head's Scope and Downstream sentences about them, to the part of #3027 that revises SlopesOfHermitianVectorBundles, so that the two merge together.

## R02 (P2) — §§5.1a–5.1d restate SingularHermitianMetricsAndL2Methods §§5.1–5.4, which that roadmap owns on `main`; this pull request changes that folder but leaves its Layer 5 as it is

After the merge, `main` would have two definitions of a good metric, written in opposite conventions. That roadmap uses `(∂H)H^{−1}` with `h` linear in the first argument, and this head uses `H^{−1}∂H` with Mathlib's convention. It would also have two statements of Mumford's Theorem 1.4 and two Scope paragraphs claiming them.

`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SingularHermitianMetricsAndL2Methods/README.md` has §5.1 Poincaré growth (line 1369), §5.2 Good forms (1386), §5.3 Good metrics and the uniqueness of the extension (1396) and §5.4 Chern–Weil theory for good metrics (1441), on `main` and at this head. The Layer 5 bullet of its Scope (line 2483) claims "Poincaré growth, good forms and good metrics in Mumford's sense, uniqueness of the extension, Chern–Weil theory for good metrics". This head's Scope now claims "Mumford's good metrics along a normal crossings divisor and their Chern forms". The two texts share the Poincaré form `ω_P` on the polydisc of radius `1/2` and the routes. They also share the Checks: the metric with squared norm `−log abs(z)` on the punctured disc, good relative to `O` and not relative to `O(−[0])`, and `O(p)` on a compact Riemann surface with `∫ c₁ = 1`. That Layer 5 bullet cites this roadmap's §5.1, so this roadmap cannot cite it back. At #3027's head, §§5.1–5.4 there carry `*Corollary of:*` lines citing §§5.1a–5.1d here, and its introduction and supplier list name §§5.1a–5.1d as the home of these theorems. This pull request changes that folder by one line (the reference for Nakano positivity) and carries none of this.

The smallest repair is either of two. One: carry #3027's revision of that roadmap's Layer 5 into this pull request's change to its folder: the four `*Corollary of:*` lines, the sentence of its introduction and the supplier entry naming §§5.1a–5.1d. Two: leave §§5.1a–5.1d, with the Layer 5 sentences about them here, to the part of #3027 that carries that revision.

## R03 (P2) — `Suggested.lean` names the maximal slope and the Harder–Narasimhan filtration as not statable, but they can be stated against Tau Ceti's `HermitianBundle` at the pin

The acceptance test omits a headline that it could state, and the reason it gives is wrong. The new bullet (lines 16–20) says that Layers 1A–1B need "hermitian vector bundles over `O_K` with arbitrary metrics, their sub-bundles, normalised degrees and slopes". It adds that Tau Ceti has only subspace heights for the Euclidean norms. The pinned Tau Ceti has every one of these:

- `TauCeti.HermitianBundle` (`NumberTheory/NumberField/HermitianBundle/Basic.lean`, line 831), whose field `metric` is an arbitrary `HermitianMetric`;
- `ofSubmodule` and `quotient` (`Submodule.lean`, lines 320 and 338);
- `degree`, `normalizedDegree` and `slope` (`Degree/Det/Basic.lean`, lines 70, 84 and 93);
- `baseChange` (`BaseChange.lean`, line 314).

The following statements elaborate at the pins (importing `TauCeti.NumberTheory.NumberField.HermitianBundle.Degree.Det.BaseChange` and `.Degree.Det.Quotient`, with number fields `K` and `L` and `[Algebra K L]`), with `sorry` as the only warning. The two theorems are the existence of the maximal destabilising sub-bundle (§1A.3) and the invariance of the maximal slope under finite extension (§1B.5), and the only definition they need is one supremum:

```lean
noncomputable def maxSlope (Ē : HermitianBundle K) : ℝ :=
  ⨆ F : {F : Submodule (𝓞 K) Ē // F ≠ ⊥},
    (Ē.ofSubmodule F.1).normalizedDegree / (Ē.ofSubmodule F.1).rank
theorem maxSlope_baseChange (Ē : HermitianBundle K) (hĒ : Ē.rank ≠ 0) :
    maxSlope (Ē.baseChange (L := L)) = maxSlope Ē := sorry
theorem exists_maxDestabilising (Ē : HermitianBundle K) (hĒ : Ē.rank ≠ 0) :
    ∃ V : Submodule (𝓞 K) Ē, V ≠ ⊥ ∧
      (Ē.ofSubmodule V).normalizedDegree / (Ē.ofSubmodule V).rank = maxSlope Ē ∧
      ∀ W : Submodule (𝓞 K) Ē, W ≠ ⊥ →
        (Ē.ofSubmodule W).normalizedDegree / (Ē.ofSubmodule W).rank = maxSlope Ē → W ≤ V := sorry
```

What is missing at the pin is the height of a linear map: the lattice operator norms at the finite places of §1A.1. So the slope inequality (§1A.5) may stay in the docstring as not statable. The smallest change is to state the maximal-slope headlines of §§1A.3 and 1B.5 in this form (and §1B.2, if the filtration is wanted), importing the `HermitianBundle` modules. The bullet should then name only the height of linear maps as missing, and the sentence of "How to read the build" (line 21) that says arithmetic hermitian bundles are needed should be narrowed to match. If R01 is repaired by leaving these layers to the part that revises SlopesOfHermitianVectorBundles, this falls away here and applies to that roadmap's `Suggested.lean`.

## C01 — The new Downstream sentence says FaltingsFinitenessAndIsogenyTheoremsPartII takes its slope inputs from Layers 1A–1B; that roadmap cites SlopesOfHermitianVectorBundles for them

The sentence at line 2390 begins "FaltingsFinitenessAndIsogenyTheoremsPartII takes from Layers 1A–1B the slope inputs of Bost's proof". At this head and on `main`, `TauCetiRoadmap/FaltingsFinitenessAndIsogenyTheoremsPartII/README.md` cites SlopesOfHermitianVectorBundles §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4, 3.4, 3.5 and 4.5 for them (lines 290, 307 and 437, and its supplier subsection at line 1140), and never this roadmap's Layers 1A–1B. Either say that it takes them through SlopesOfHermitianVectorBundles, whose sections are corollaries of these (once R01 is repaired), or add the sentence when that roadmap cites §§1A.3–1B.5.

## C02 — §§1.5a and 1.6a restate results the pinned Tau Ceti proves without naming the declarations

The rank and degree additivity of §1.5a (`rank Ē_V + rank Ē/V = rank Ē`, `deg^(Ē) = deg^(Ē_V) + deg^(Ē/V)`) is `TauCeti.HermitianBundle.rank_ofSubmodule_add_rank_quotient` (`Submodule.lean`, line 357) with `degree_eq_add` and `normalizedDegree_eq_add` (`Degree/Det/Quotient.lean`, lines 48 and 53). §1.6a has the following counterparts:

- the dual: `normalizedDegree_dual` and `slope_dual` (`Degree/Det/Dual.lean`, lines 55 and 60);
- the direct sum: `normalizedDegree_prod` (`Degree/Det/Prod.lean`, line 51);
- the rescaling: `normalizedDegree_rescale` (`Degree/Det/Basic.lean`, line 179);
- finite extension: `normalizedDegree_baseChange` and `slope_baseChange` (`Degree/Det/BaseChange.lean`, lines 63 and 72).

An implementer reading these sections would re-prove them. Name these declarations in the two sections, as §1.2a already does for the symmetric powers, so that the Gram and comparison formulas, the index formula and the symmetric-power slope stand out as the work left.

## C03 — The new Layer 5 sentence of the `Suggested.lean` docstring says Tau Ceti's currents live only on open subsets of a real vector space; at the pin they live on manifolds

Lines 33–37 end "Tau Ceti's currents live on open subsets of a finite-dimensional real vector space". The pinned Tau Ceti defines `TauCeti.Current I M k`, the `k`-currents on a smooth manifold `M` modelled on a finite-dimensional real space (`Geometry/Manifold/Current/TestForm.lean`, line 79). §5.1d is still out of reach. A search of the pinned Tau Ceti and Mathlib finds no Chern forms of a connection, and no Chern classes beyond a first Chern class of topological bundles. The sentence would be right if it named those missing pieces, the Chern forms of the Chern connection of a hermitian holomorphic bundle and its classes `c_k` in `H^{2k}(X̄, ℝ)`, in place of the currents.

## C04 — The description does not say that this folder gains five suppliers, nor that two roadmaps on `main` already state its new results

The description lists the nineteen sections. It does not say that the change adds five roadmaps that this README never cited before as suppliers: DiophantineApproximationAndTranscendence (§§2.5–2.5c, three of them added in this pull request), SuccessiveMinima §0.1, ArithmeticGaloisRepresentations §7.7, ComplexKahlerGeometry (Layer 3 and §§4.1–4.2) and CharacteristicClasses §§4.1–4.2. Nor does it say that SlopesOfHermitianVectorBundles and SingularHermitianMetricsAndL2Methods on `main` state the same results (R01, R02). A sentence would do, for example: "In ArakelovGeometryAndAbelianHeights the new sections cite DiophantineApproximationAndTranscendence, SuccessiveMinima, ArithmeticGaloisRepresentations, ComplexKahlerGeometry and CharacteristicClasses for the first time; their counterparts in SlopesOfHermitianVectorBundles and SingularHermitianMetricsAndL2Methods become corollaries of them [in this part | in the part of #3027 that carries those revisions]."

## C05 — Untouched text: README.md, §§1.1–1.6: the sections do not name Tau Ceti's `HermitianBundle` declarations that realise them

The pinned Tau Ceti has realisations of the definitions and identities of §§1.1–1.6:

- the bundle `TauCeti.HermitianBundle` with `rank` and `rescale` (`Basic.lean`, lines 831, 850 and 861);
- `dual`, the products and `baseChange`;
- `degree`, `normalizedDegree` and `slope`, with additivity, duality and base change.

The README names none of them. The repair for a separate pull request is to name them in those sections, as C02 asks for the new ones.

## N01 — The new Layer 5 introduction leaves "Its height" without its antecedent

At line 1799 the sentence about good metrics is inserted between "A logarithmic metric is allowed to grow…" and "Its height differs from a continuous ample height…". "Its" now reads as the height of "the extension". Writing "The height of a logarithmic metric differs…" would restore the reference.

## N02 — The locator "Bost, Algebraic leaves, §4.1.2" in §1.2a has no page and points past the convention it is cited for

§4.1.2 (p. 196) is the bound for the maximal slope of a symmetric power. The quotient-metric convention for symmetric powers that §1.2a uses is footnote 11 of §4.1.1, p. 194. Giving "§4.1.1, footnote 11, p. 194" (and "§4.1.2, pp. 196–197" if the symmetrisation in the proof of Lemma 4.3 is meant) would make it checkable.

## N03 — Untouched text: README.md, §5.3, line 2006: the extension is written `ω_G` in a sentence that writes the Hodge line `ω̄_G`

This was N01 of the previous review and is not repaired: line 2006 still has "the Faltings metric on `ω̄_G|_S`" followed by "for the extension `ω_G`". One notation for the Hodge line would read more clearly.

## N04 — Untouched text: README.md, §5.10, first Check, line 2224: "No power of it is principal" is not the reason §5.8 fails to apply

This was N02 of the previous review and is not repaired. §5.8 also covers the `r²`-th powers of a principal line, so the reason that settles the point is that no power of the line is such a power: `χ(L^{⊗n}) = 2n²` is never a fourth power. The conclusion stands.

## Verified sound

| target | statement | computed or read | agrees |
|---|---|---|---|
| 1.2a (ii) | monomials orthogonal, squared norm α!/m! | Sym²ℤ²: squared norms 1, ½, 1; degree ½ log 2 | yes |
| 1.2a (v) | Σ over multi-indices of m!/α! = r^m | r = 2, m = 2: 1 + 2 + 1 = 4 = 2² | yes |
| 1.2a (iii) | operator norm of Sym^m φ at most ‖φ‖^m | φ = diag(1,2), m = 2: Sym²φ = diag(1,2,4), norm 4 = 2² | yes |
| 1.5a (seeded) | additivity deg Ē = deg Ē_V + deg Ē/V | ℤ(1,1) ⊂ ℤ²: −½ log 2 + ½ log 2 = 0 | yes |
| 1.5a index formula | full-rank F′: deg F̄′ = deg Ē − log #(E/F′) | index-2 sublattice of ℤ²: −log 2 both ways | yes |
| 1.5a Gram formula | deg = −log N(𝔟) − ½ Σ log det Gram | basis e1±e2 of ℤ²: 𝔟 = (½), log 2 − ½ log 4 = 0 | yes |
| 1.5a comparison | 𝔠 with det E′ = 𝔠 det E | E′ = ½ℤ ⊂ ℚ, 𝔠 = (½): deg rises by log 2 on both sides | yes |
| 1.5b | relative height of V gives deg | ℚ(i), V = K(1,1): H = 2, deg −log 2, deg_n −½ log 2 | yes |
| 1.5b dual | deg_n(Ē^∨ on V^⊥) = deg_n(Ē_V) − deg_n(Ē) | ℤ², V = ℚ(1,1), V^⊥ = ℚ(1,−1): −½ log 2 both sides | yes |
| 1.5b | diagonal presentation | Ξ = diag(1, e^{−c}) over ℚ: H = e^{−c}, deg = c | yes |
| 1.6a Sym^m | slope formula with N = binom(m+r−1, m) | ℤ², m = 2, N = 3: (log 2)/6 both by formula and directly | yes |
| 1.6a Λ^p | μ_n(Λ^p Ē) = p·μ_n(Ē) | binom(r−1,p−1)/binom(r,p) = p/r | yes |
| 1.6a rescaling | μ_n(Ē(c)) = μ_n(Ē) + c | Tau Ceti degree_rescale adds rank·[K:ℚ]·c | yes |
| 1.6a, DAT §2.5 | det Sym^m Ξ = (det Ξ)^binom(m+r−1, r) | exponent/N = m/r, matches the slope term m·μ_n | yes |
| 1A.1 | height of a map at all places | ×2 on Ō_ℚ: −log 2 at p = 2, +log 2 at ∞, h = 0 | yes |
| 1A.1 | vector height is projective | h((1,1)) = h((2,2)) = ½ log 2 in ℤ² | yes |
| 1A.2 | h(Λ^r φ) bounded by r·h(φ) | diag(1,2): h = log 2, h(Λ²φ) = 0 ≤ 2 log 2 | yes |
| 1A.3 | μ_max, μ_min, maximal destabilising | ℤ ⊕ (ℤ, e^{−c}): μ_max = c, μ_min = 0, V_max = ℚe2 | yes |
| 1A.3 Check | A₂ lattice semistable | slope ½ log(2/√3) ≈ 0.0719; lines at most 0; reduced-basis slopes 0, 0.1438 | yes |
| 1A.4 | μ_min(Ē) = −μ_max(Ē^∨) | same bundle: dual μ_max = 0, dual μ_min = −c | yes |
| 1A.5 | μ_min(Ē) ≤ μ_max(F̄) + h(φ), φ injective | projection p onto ℤ: h = 0 yet μ_max(Ē) = c > 0, so injectivity is needed | yes |
| 1A.6 | filtered inequality | Check: h(φ0) = −a, μ_max(G0) = a gives 0 ≤ 0 | yes |
| 1B.1–1B.2 | steps E_{≥θ}, HN filtration | ℤ ⊕ (ℤ, e^{−c}): ℚ² (θ ≤ 0), ℚe2 (0 < θ ≤ c), 0 (θ > c) | yes |
| 1B.3 | polygon area is deg_n | c·1 + 0·1 = c = deg_n of the example | yes |
| 1B.4 (iv), (vi) | dual steps; finite-index twist | dual steps of the example match; 2ℤ²: all slopes −log 2 | yes |
| 1B.5 | invariance under finite extension | ℚ(i), V = K(1,i): H = 2, deg_n −½ log 2; ideal (1+i): deg_n −½ log 2 | yes |
| 5.1a | finite Poincaré area | 2·2π ∫₀^{½} dr/(r log² r) = 4π/log 2 | yes |
| 5.1b Check | ∂ log(−log r) = dz/(2z log r), r = abs(z) | its ∂̄ is dz∧dz̄/(4r²(log r)²), Poincaré-bounded | yes |
| 5.1c | θ = H^{−1}∂H, H′ = g*Hg | ∂h(e_i,e_j) = h(e_i, D′e_j) gives ∂H = Hθ in Mathlib's convention | yes |
| 5.1c Check | frame z·e violates (i) | (det H)^{−1} = 1/(r²(−log r)), not bounded by a power of log | yes |
| 5.1d | Chern forms good; ∫ c₁ = deg | ∂(θ∧θ) = 0 so d(∂̄θ) = d(θ∧θ); O(p): ∫ c₁ = 1, O: 0 | yes |
| 1.14 locator | Faltings §3, p. 354 | §3 begins p. 353; degree and height by metrized O(1) on p. 354 | yes |
| Conventions, line 29 | μ^ = deg^/rank, μ^_n = μ^/[K:ℚ] | Tau Ceti slope = degree/rank, normalizedDegree = degree/[K:ℚ] | yes |
| R01 | Slopes on main states the same | Slopes §1.1 line 66 = §1.5b Check; Scope line 1176 claims them | duplicate |
| R02 | SHM on main states the same | SHM §§5.1–5.4, Scope line 2483; same Checks, opposite convention | duplicate |
| R03 | maximal slope statable | maxSlope_baseChange, exists_maxDestabilising elaborate, only sorry warnings | statable |
| C03 | currents only on vector spaces | TauCeti.Current I M k on manifolds, TestForm.lean line 79 | false |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5b | DiophantineApproximationAndTranscendence §§2.5–2.5a | yes (§2.5 on main; §2.5a added here) | yes | H_Ξ, value at Ξ = 1, conjugate Cauchy–Binet, dual-height identity |
| 1.6a | DiophantineApproximationAndTranscendence §2.5 | yes | yes | det(Sym^r A) = (det A)^binom(r+n−1, n), same identity |
| 1A.1 | DiophantineApproximationAndTranscendence §§2.5–2.5a | yes | yes | adelic height of a vector |
| 1A.2 | SuccessiveMinima §0.1 | yes (main line 193) | yes | orthonormal_coordinate_hadamard |
| 1A.3 | DiophantineApproximationAndTranscendence §§2.5b–2.5c | yes (added here) | yes | submodularity (Gaudron Prop. 4.23) and Northcott |
| 1B.1 | DiophantineApproximationAndTranscendence §§2.5b–2.5c | yes | yes | as for 1A.3 |
| 1B.5 | ArithmeticGaloisRepresentations §7.7 | yes (main line 4752) | yes | Galois-stable subspaces descend |
| 5.1a | ComplexKahlerGeometry Layer 3 | yes (line 563) | yes | analytic hypersurfaces |
| 5.1a | ComplexComparisonPartII §C5.4 | yes (head line 2982) | yes | currents on complex manifolds; extension of locally integrable forms |
| 5.1b | ComplexComparisonPartII §C5.4 | yes | yes | d on currents with its sign |
| 5.1c | ComplexKahlerGeometry §3.5 | yes (line 815) | yes | Riemann extension theorem |
| 5.1c | ComplexKahlerGeometry §§4.1–4.2 | yes (lines 872, 928) | yes | holomorphic bundles, Chern connections |
| 5.1d | CharacteristicClasses §§4.1–4.2 | yes (lines 2135, 2147) | yes | Chern–Weil, transgression, Chern forms against classes |
| 5.1d | ComplexComparisonPartII §C5.4 | yes | yes | closed currents |

- Source locators: every locator of the twenty new source paragraphs was checked at its page (Gaudron, Bost 2001, Bost 1996, Chen, Chen–Moriwaki, Gaudron–Rémond, Mumford), with the changed §1.14 locator (Faltings).
- Seeded sample: 1.5a is in changed text and was verified. The other fourteen targets lie in untouched text that the change does not affect.
- Library: about thirty declarations opened at the pins: Tau Ceti `SymmetricPower` (eight, with `RingHom.extendScalarsSymmetricPowerIso`), `HermitianBundle` (fifteen), `subspaceHeight`, `relativeSubspaceArakelovHeight`, `adelicHeight`, `Current`; Mathlib `SymmetricPower`, `InfinitePlace.mult`, `prod_abs_eq_one`, `FractionalIdeal.absNorm`.
- Cross-roadmap citations: 13 supplier sections resolved (table); none of the five new suppliers cites this roadmap.
- Dependency check: 37 roadmaps, 151 edges, no problem (no upward edge, no cycle).
- Elaboration: `Suggested.lean` elaborates with no output. The statements of R03 elaborate with `sorry` warnings only.
- Previous review (accepted, two format notes on untouched text): neither is repaired; they are carried as N03–N04.
- Overlaps with open pull requests: #6292 and #6719 conflict in this README with no fixed order. The description's merge-order block states the rule that the second to merge is rebased. No id this roadmap cites is dropped.

Downstream use: Bost's period-theorem slope inputs (README Downstream consumers, line 2390), 4 clauses: hermitian bundle over `O_K` → §1.1 (Tau Ceti `HermitianBundle`); attained `μ̂_max` with `−h_Ē(x) ≤ μ̂_max` → §1A.3 with §1A.1; the morphism inequality → §1A.5 with heights of maps §1A.1 (no Tau Ceti carrier); invariance under finite extension → §1B.5 with ArithmeticGaloisRepresentations §7.7.

Overlap check: read SlopesOfHermitianVectorBundles (main and #3027's head), FaltingsFinitenessAndIsogenyTheorems and its Part II (main), ArakelovGeometryAndAbelianHeightsPartII (this head), HeightsForLogSingularMetrics (#3027's head), HeightsRationalPointsAndObstructions (scope), and SingularHermitianMetricsAndL2Methods (main, this head and #3027's head). Shared: heights of maps, slopes, the slope inequality and the HN filtration, owned on `main` by SlopesOfHermitianVectorBundles (R01); Poincaré growth, good forms, good metrics and their Chern forms, owned on `main` by SingularHermitianMetricsAndL2Methods (R02); nothing else is shared.

Source independence: changed passages only; the nineteen new sections compared at their locators with 7 sources, no wording shared beyond formulas. Largest share: Gaudron, Pentes, cited in 14 of the 20 new source paragraphs. Arrangement against Gaudron's table of contents (§3 constructions, §4 degree, §5 slopes and HN, §6 morphisms): independent. Here the slope inequality (1A.5) comes before the HN filtration (1B), the reverse of Gaudron's order, and 1B.4 uses 1A.5. The new sections' text is close to SlopesOfHermitianVectorBundles and SingularHermitianMetricsAndL2Methods (project roadmaps, R01–R02), not to a source.

Research link: Layers 1A–1B are the slope method of Bost (Bost 1996, 2001; Gaudron 2008; Chen 2010) behind Bost's period theorem and its use in FaltingsFinitenessAndIsogenyTheoremsPartII; §§5.1a–5.1d are the good metrics of Mumford (1977), introduced for his proportionality theorem in the non-compact case. Rests on the README's sources and Downstream section.

## Not verifiable

- Roy–Thunder, *An absolute Siegel's lemma* (Crelle 476, 1996), cited in §1.5b for the twisted heights `H_Ξ`: behind a paywall and not in the sources cache; cited as an attribution only.
- Stuhler 1976 (Arch. Math.) and Grayson 1984 (Comment. Math. Helv.), cited in the Layer 1B introduction and §§1B.1–1B.2: behind publisher paywalls and not cached; cited as attributions only.

Automatic checks set aside as false positives: the declaration listing read the docstring line of `Suggested.lean` that begins "theorem on the Chern forms of good metrics" as a declaration named `on`, so the signature listing failed with an unknown identifier; the file declares nothing.

## Source issues

- **Misprint** in Bost, *Algebraic leaves of algebraic foliations over number fields* (Publ. Math. IHÉS 93, 2001) at the proof of Proposition 4.6, p. 201: the last line says the inequality (4.6) follows from (4.15)–(4.17); it should be (4.14), the inequality of Proposition 4.6 ((4.6) is the symmetric-power bound of §4.1.2); affects nothing.

## For the human reviewers

- Whether this part should merge before the parts of #3027 that revise SlopesOfHermitianVectorBundles and SingularHermitianMetricsAndL2Methods is a planning choice for the operator; R01 and R02 give both repairs.
- Roy–Thunder, Stuhler and Grayson could not be read (publisher paywalls). They are cited as attributions only, but a human with access may wish to confirm that the locators exist.
