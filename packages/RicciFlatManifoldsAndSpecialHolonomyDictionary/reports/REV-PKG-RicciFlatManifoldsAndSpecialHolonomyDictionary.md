<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45177#issuecomment-8062871123 -->
Review (claude) of 9656f55

Verdict: needs_changes

**Source independence:** 27 passages compared with 16 sources, none shared (the lists of hypotheses of a building block and of an ACyl Calabi–Yau threefold are forced by the mathematics); largest share CHNP15, 40 of 157 locators; contents compared with CHNP15 (Sections 2 to 8 there): independent, the nine layers are ordered by their dependency lines and five of them draw on no section of it.

**Research link:** the layers are the vocabulary of Crowley–Goette–Nordström (2025) on the ν̄-invariant and G₂ moduli, Conlon–Hein (2024) on AC Calabi–Yau manifolds, Liu (2024) on hypersymplectic four-manifolds, Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016) on hyper-Kähler manifolds; README "Downstream consumers" and the sources read.

**Scope:** mainstream mathematics — CGN25 (Invent. Math. 239, 2025), CH24 (Duke Math. J. 173, 2024), CHNP15 (Duke Math. J. 164, 2015), DHMV24 (J. Amer. Math. Soc. 37, 2024), Huy99 (Invent. Math. 135, 1999); venues read from the DOIs the manifest records, publishers' pages not opened.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The metric formula of headline 1 is statable at the pins and `Suggested.lean` does not state it

   The Summary's first headline opens with the statement that a G₂-form determines a unique inner
   product and orientation with `(ι_u φ) ∧ (ι_v φ) ∧ φ = 6 g(u, v) vol`, and §1.1 has it under
   "Prove" ("The metric and the orientation", lines 150–156). `Suggested.lean` states the other three
   clauses of that headline (G₂ inside SO(7), compactness, dimension 14, the open orbit) and replaces
   this one by a sentence of the module docstring (lines 20–21) that calls the formula "a finite
   computation on φ₀, a Check of the README". A reader who takes the Lean file as the acceptance test
   is told that the roadmap's definition of `g_φ` is not among the things tested, and the reason given
   does not match the README: the formula is a target of §1.1, and its Check there is only the value
   at `(e₁, e₁)`.

   The clause is statable now. Tau Ceti's `ContinuousAlternatingMap.wedge`
   (`TauCeti/Analysis/Normed/Module/Alternating/Wedge/Specializations.lean`) and Mathlib's
   `ContinuousAlternatingMap.curryLeft` are at the pins, and the following statement, added to a
   scratch copy of the file with those two modules imported, elaborates with `sorry` as its only
   warning:

   ```lean
   theorem interiorProduct_wedge_standardThreeForm (u v : Fin 7 → ℝ) :
       (((standardThreeForm.curryLeft u).wedge (standardThreeForm.curryLeft v)).wedge
         standardThreeForm) (fun i => Pi.single (Fin.cast (by norm_num) i) 1) = 6 * (u ⬝ᵥ v) := by
     sorry
   ```

   It is not a one-tactic statement (it is a bilinear identity in u and v, 28 coefficients, each a
   sum over the pairs of terms of φ₀; I recomputed all 49 entries exactly and obtained the identity
   matrix). With `g2_le_specialOrthogonalGroup` and the naturality of §1.1 it gives the general clause
   for every G₂-form. The smallest change is to add this statement (or the general existence and
   uniqueness statement, if the author prefers) with the two imports, and to replace the docstring's
   sentence by one that names it.

**Summary.** The package needs one change before it is accepted: the first clause of its first
headline, the formula by which a G₂-form names its metric and orientation, is statable at the pins
and is absent from `Suggested.lean`, whose docstring sets it aside as a Check although §1.1 has it
as a target. Everything else I checked holds: every identity and Check I recomputed is true, the
sampled locators agree with the sources, every supplier citation resolves and states what is used,
the four supplier units are sound, and the file elaborates with `sorry` as the only warning. There
are two small corrections and two format notes, none blocking.

## C01 — The definition of K3^[n]-type is in Section 0 of MSYZ25, not in Section 1

§9.3 (line 1187) and the manifest cite "MSYZ25, Section 1 and footnote 1" for the definition of
K3^[n]-type. In arXiv v5 the sentence that defines these varieties as deformation equivalent to the
Hilbert scheme of n points of a K3 surface is in Section 0, the Introduction, after Conjecture 0.1
(MSYZ25 line 26–28); Section 1 opens with the lattice `Λ_K3 ⊕ ℤδ`, `δ² = 2 − 2n`, and carries
footnote 1 (non-projective manifolds allowed) (MSYZ25 lines 60–69). So the locator is right for the
lattice cited later in §9.3 and for the footnote, and one section off for the definition. Cite
"Section 0, after Conjecture 0.1, and footnote 1 of Section 1" at the definition, and let the
manifest's locator follow.

## C02 — §8.2 names two different roadmaps called IntegralLattices, and its needs line and the contracts disagree on which is used

The needs line of §8.2 (line 985) cites "IntegralLattices Layer 0; IntegralLattices Layer 5", which
are layers of the active roadmap (its Layer 0 is the native foundation, its Layer 5 discriminant
forms and Nikulin's theory, where primitive embeddings are). The contracts add, under "From
completed roadmaps" (line 1575), "IntegralLattices, Layer 1 (lattices with forms, evenness,
signature): 8.2", a layer of the completed roadmap of the same name, which the needs line does not
list; and "Layer 5" exists in both with different subjects (the completed one's Layer 5 is rank
one and ADE discriminant forms). An implementer cannot tell from §8.2 which Layer 5 is meant
without opening both. Say in the needs line which roadmap each layer belongs to, and either add the
completed Layer 1 there or drop it from the contracts.

## N01 — Some needs lines cite a whole layer of a supplier that is divided into sections

AlgebraicTopology Layer 6 (§§9.1, 9.2) has sections 6.0–6.6, of which cochains and products are
6.1 and 6.2; DifferentialGeometry Layers 0 and 1 (§§5.1, 5.2, 7.1) and HopfRinow Layer 3 (§§3.1,
3.2) are cited whole as well. Where one or two sections are used, citing them lets the section be
scheduled without the rest of the layer.

## N02 — Two open changes add a section C-1.6 to ComplexComparisonPartII

This package adds "Normal complex spaces" as ComplexComparisonPartII §C-1.6, and the open pull
request that adds SeveralComplexVariablesDictionary adds a different section under the same id: the
second to merge renumbers its addition and its citations.

## Verified sound

**Elaboration.** `lake env lean` on `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/Suggested.lean`,
run from the content checkout: exit 0, five warnings `declaration uses 'sorry'` (the five theorems)
and nothing else. No `set_option`, no sorry'd data, one proved `example`. The ten elaborated types
agree with §§1.1–1.2 (no section variables, so no binder can be lost).

**One-tactic probe.** Each of the five theorems was tried, on a scratch copy, with `simp`, `rfl`,
`infer_instance`, `decide`, `exact?`, `aesop` and `simp` with the definitions unfolded: 35
attempts, none closes. Nothing in the file is padding.

**Headline theorems.** (1) Linear G₂: three clauses stated, the first absent (R01). (2)
Hypersymplectic structures, (3) the matching condition, (4) Riemann–Roch: named in the docstring as
not statable; I confirmed at the pins that there is no metric of a G₂-structure, no definite
triple, no hyperkähler K3 surface and no Todd class or holomorphic Euler characteristic (searches
of the pinned Mathlib and Tau Ceti for holonomy, G₂, hyperkähler, Calabi–Yau and Todd return only
unrelated modules).

**Dependency check.**

```
depcheck: 129 roadmaps, 618 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary; LengthSpacesAndPointedLimitsDictionary; MinimalModelProgramDictionary
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Adversarial table** (sampled targets, headlines, the target of R01; values computed by me, the
forms by exact arithmetic on the 35 coefficients).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §1.1 `B_φ`, metric and orientation | φ₀; `8φ₀`; `−φ₀`; `e¹²³` | `B_(φ₀)` = identity matrix times `e¹…⁷` (all 49 entries); `(2 Id)*φ₀`: metric 4, volume `2⁷ = 8^(7/3)`, `4·2⁷ = 8³`; `B_(−φ₀) = −B_(φ₀)`; `B_(e¹²³) = 0` | true | R01 (Lean only) |
| §1.1 dual 4-form | φ₀ | `∗φ₀` computed termwise equals ψ₀ of the Conventions; `φ₀ ∧ ψ₀ = 7 e¹…⁷` | true | none |
| §1.2 `g2LieAlgebra`, dimension | the 35 × 49 system `a·φ₀ = 0` | rank 35, kernel 14; kernel inside skew matrices 14; kernel of `a ↦ (Σ ε_ijk a_jk)_i` on 𝔰𝔬(7) 14; intersection 14 | true; the three descriptions agree | none |
| §1.2 third Check | α = (π, 0, 0) | `x₂, x₃ ↦ −x₂, −x₃` sends `e²⁴⁶` to `−e²⁴⁶`; pullback is `dx¹ ∧ ω₀ − Re Ω₀ ≠ φ₀` | true | none |
| §1.3 splitting | `Re`, `Im` of `dz₁dz₂dz₃` | `Re = e²⁴⁶ − e²⁵⁷ − e³⁴⁷ − e³⁵⁶`; `−dx¹ ∧ Im = −e¹²⁴⁷ − e¹²⁵⁶ − e¹³⁴⁶ + e¹³⁵⁷`; `ω₀²/2 = e²³⁴⁵ + e²³⁶⁷ + e⁴⁵⁶⁷`: sum is ψ₀ | true | none |
| §1.4 positivity and `φ_ω` | θ standard; `(ω_I, ω_J, −ω_K)`; 2θ; general `ω = Aθ` | `β_θ = +dx⁰¹²³` on all four basis vectors, `β = −dx⁰¹²³` for the second; B of `dt¹²³ − Σ dtᵃ ∧ ω_a` has diagonal (1,1,1,1,1,1,1) for θ, (1,1,1,−1,−1,−1,−1) for the second, (4,4,4,8,8,8,8) for 2θ = `(dt² + 2g) ⊗ 4 vol`; for `Aθ`: `Q = AAᵀ/det(A)^(2/3)`, metric `Q dt dt + det(A)^(1/3) g_θ` | true; signature (3, 4) without positivity | none |
| Conventions, hypersymplectic and cylinder 3-forms | standard triple | `dt¹²³ + dt¹ω_I + dt²ω_J − dt³ω_K = φ₀` exactly; `(dθ, du, −dt)` has determinant 1 and gives `dθ dt du + dθ ω_I + du ω_J + dt ω_K` | true | none |
| §2.1 normalisation | n = 1, 2, 3; hyperkähler surface | `(−1)^(n(n−1)/2) iⁿ = i^(n²)`; constants `2^(−1/2), 2^(−1/2), (3/4)^(1/2)`; `ω_I²/2 = ¼(ω_J² + ω_K²)`; `e^(z₁)dz₁dz₂` has modulus `abs(e^(z₁))` | true | none |
| §2.2 cones | cone over S² of radius 2; ℂ | `Ric = ¼ g_L` against `(m − 2) = 1`; `(i/2)∂∂̄ abs(z)² = dx ∧ dy`; `ι_(r∂_r)ω₀ = −½ d(r²)∘J₀`; ComplexKahlerGeometry's `d^c = i(∂̄ − ∂)` gives `¼ dd^c r²` | true | none |
| §2.3 Checks | `ℂ⁴/±`, `ℂ³/±`, conifold | `det(−Id₄) = 1`, `det(−Id₃) = −1`; degree 2 in z is degree 3 in `r ∝ abs(z)^(2/3)` | true | none |
| §3.1 definition, one end, Checks | `ℝ × L` with `f = abs(t)`; `h = abs(x)^(−λ−2) sin abs(x)` | `f(ψ(r))²/r²` unbounded as r → R; j-th derivatives of size `abs(x)^(−λ−2)` exceed `abs(x)^(−λ′−j)` once `j > λ − λ′ + 2`; order-2 decay `abs(x)^(−λ−2)` meets PositiveMass §0.1 | true | none |
| §3.4 Candelas–de la Ossa metrics | change of variables; dilation | `xy − zw = z₁² + z₂² + (z₃ + iz₄)(z₃ − iz₄)`; `δ_λ*g₀ = λ^(4/3) g₀`, area of E unchanged by `δ_λ*`, so size `λ^(−4/3) a` | true | none |
| §4.1 ACyl | `dt² + (1 + e^(−t))h`; `dt² + (1 + t⁻¹)h`; `ℝ × X`; scaling | k = 0 terms `e^(−t)`, `t⁻¹`; `f″/f ≈ t⁻³`; `t ↦ ct` turns `e^(−δt)` into `e^(−(δ/c)s)` | true | none |
| §4.2 model and fourth Check | cylinder | `Ω_∞ ∧ Ω̄_∞ = −2i dt du ∧ 4 vol`, `(i/8)(−8i) = 1`, `ω_∞³ = 6 dt du vol`; `Ψ*ω = ω_∞ + d((ψ − t)du)` | true | none |
| §5.1 Checks | `x₁φ₀` | G₂-form iff `x₁ ≠ 0`, orientation `sign(x₁)` (odd power 7/3) | true | none |
| §5.2 scaling, Calabi–Yau products | `λ³φ` | `g = λ² g_φ`, same connection; pointwise form is §1.3's | true | none |
| §5.3 relations | φ₀, −φ₀, cφ | opposite orientations; `(−Id)*φ₀ = −φ₀`; `(1 − s) + sc > 0` | true | none |
| §6.1 holonomy in G₂ | flat T⁷; `S¹ × V` | trivial holonomy, `π₁ = ℤ⁷`; holonomy in the stabiliser SU(3) of `∂_θ` | true | none |
| §6.2 quotients | T⁷ | lies in the "contained in G₂" variant only | true | none |
| §7.2 dual form and Checks | θ; `Aθ`; `q = diag(1, 1, f)`, `f = 1 + ½ sin x⁰` | `∗φ_θ = μ − dt²³ω_I − dt³¹ω_J − dt¹²ω_K` (computed); cofactor identity gives `Q⁻¹ = det(A)^(2/3)(AAᵀ)⁻¹`; `d(f^(1/3)ω_I) = (1/6) f^(−2/3) cos x⁰ dx⁰²³` | true | none |
| §8.3 ϑ-rotations | ϑ = π/2; flat ℝ⁴ | `A_ϑ` has determinant 1 and square Id; the swap of x¹, x² with `x³ ↦ −x³` pulls the triple back to `(ω_J, ω_I, −ω_K)` | true | none |
| §8.4 gluing | `F(θ, t, u, x) = (u, c − t, θ, r(x))`; `t(z) = e^(iϑ) z̄` | `F*(dθ dt du) = dθ dt du`, remaining terms `du r*ω^I + dθ r*ω^J − dt r*ω^K`; `dz₋dz̄₋ = −dz₊dz̄₊`; ϑ = π/2 gives `u + iv`; collar `(T, T + 2)` maps to itself under `2T + 2 − t` | true | none |
| §9.2 Beauville form | `α = λσ + β + λ̄σ̄`; 2σ | `nλλ̄ + (1 − n)λλ̄ = λλ̄`; factors `4^(n−1)` and `4^(2n−1)` | true | none |
| §9.3 K3^[n]-type | n = 1; torus | `b₂ = 22` against 6; dimension 2n | true | C01 (locator) |
| §9.4 Fujiki constant | n = 1, 2; `q(α) = 0` | `(2n)!/(n! 2ⁿ) = 1, 3`; coefficient of tⁿ: `C(2n, n) ∫αⁿβⁿ = 2ⁿ c q(α, β)ⁿ` | true | none |
| §9.5 Riemann–Roch | K3; K3^[2] | `t/2 + 2`; `(t + 6)(t + 4)/8`, value 3 at 0, leading `1/8 = 3/4!`; `∫ l²m² = (c/3)(0 + 2) = 2` | true | none |

**Supplier citations** (each cited section opened, on main or at the head of the open pull request
that adds the roadmap).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | CalibratedGeometry §5.3 | yes | yes | modulus 1 on unitary frames |
| 1.4 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes | yes | `2Q`, `g_ω`, oriented triples |
| 2.1 | CalibratedGeometry §§4.3, 5.3 | yes | yes | Kähler metrics; normalised Ω is parallel |
| 2.1 | ComplexKahlerGeometry §6.1 | yes | yes | Kähler iff `∇J = 0` |
| 2.1 | RiemannianGeometry §1.1 | yes | yes | first Bianchi identity |
| 2.2 | RiemannianGeometry §1.3 | yes | yes | warped-product connection and Ricci |
| 2.2 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes | yes | cone distance with `min(π, d)` |
| 2.2 | ComplexKahlerGeometry §6.1 | yes | yes | |
| 2.3 | CalibratedGeometry §5.3 | yes | yes | |
| 3.1 | PositiveMass §0.1 | yes | yes | decay for orders at most 2; finite-ended |
| 3.1 | HopfRinow Layer 3 | yes | yes | completed roadmap; closed bounded sets compact |
| 3.2 | ComplexKahlerGeometry §6.1; PositiveMass §0.1; HopfRinow Layer 3 | yes | yes | |
| 3.3 | CalibratedGeometry §5.3 | yes | yes | |
| 3.4 | MinimalModelProgramDictionary §6.2 | yes | yes | total space, map to `xy = zw`, point `([s : t], a(s,t), b(s,t))` |
| 3.4 | CalibratedGeometry §4.3 | yes | yes | complex submanifolds calibrated |
| 3.4 | ComplexComparisonPartII §C-1.1 | yes | yes | scheme analytification |
| 4.2 | K3Surfaces §2.1 | yes | yes | `ω_I² = ω_J² = ω_K²`, zero mixed wedges |
| 4.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 | yes | yes | |
| 4.2 | CalibratedGeometry §5.3 | yes | yes | |
| 5.1 | SmoothBundlesConnections §B2.5 | yes | yes | frame bundles and reductions |
| 5.1 | DifferentialGeometry Layer 0 | yes | yes | N01 |
| 5.2 | DifferentialGeometry Layers 0 and 1 | yes | yes | N01 |
| 5.3 | ComplexKahlerGeometry §5.3 | yes | yes | Fréchet topology on smooth sections |
| 5.3 | GeometricTopology §3.1 | yes | yes | `Diff(M)` |
| 5.3 | SpinGeometry Layer 4 (spin diffeomorphisms) | the unit this package adds | yes | reviewed below |
| 6.1 | RiemannianGeometry Layer 1 (holonomy group) | the unit this package adds | yes | reviewed below |
| 6.1 | SmoothBundlesConnections §§B3.3, B5.2 | yes | yes | Levi-Civita on frames; based and restricted holonomy |
| 6.2 | ComplexKahlerGeometry §5.3; GeometricTopology §3.1 | yes | yes | |
| 6.2 | SpinGeometry Layer 4; RiemannianGeometry Layer 1 | the units | yes | |
| 7.1 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2, 1.2 | yes | yes | |
| 7.1 | K3Surfaces §2.1; DifferentialGeometry Layer 1 | yes | yes | |
| 7.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes | yes | |
| 8.1 | ComplexComparisonPartII §§C-1.1, C5.4 | yes | yes | Chern normalisation, frame torsors |
| 8.1 | ComplexKahlerGeometry §4.1 | yes | yes | holomorphic bundles |
| 8.1 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods |
| 8.1 | K3Surfaces §2.1 | yes | yes | |
| 8.2 | K3Surfaces §2.1 | yes | yes | marking, lattice |
| 8.2 | IntegralLattices Layer 0; IntegralLattices Layer 5 | yes (active roadmap) | yes | C02 |
| 8.3 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2, 1.3 | yes | yes | rotation by SO(3) |
| 8.4 | GeometricTopology §1.3 | yes | yes | gluing with collars |
| 8.4 | K3Surfaces §5.2 | yes | yes | twistor sphere of a K3 |
| 9.1 | ComplexKahlerGeometry §§2.5, 6.1 | yes | yes | |
| 9.1 | AlgebraicTopology Layer 6 | yes | yes | N01 |
| 9.2 | ComplexKahlerGeometry §5.5; AlgebraicTopology Layer 6; K3Surfaces §2.1 | yes | yes | |
| 9.3 | ComplexKahlerGeometry Layer 1 (deformation equivalence) | the unit this package adds | yes | reviewed below |
| 9.3 | ComplexKahlerGeometry §§6.3, 7.3 | yes | yes | `b_k = Σ h^(p,k−p)`; closed submanifolds of projective space are compact Kähler |
| 9.3 | SchemeAndStackFoundations §4.14 | yes | yes | Hilbert schemes of projective schemes |
| 9.3 | ComplexComparisonPartII §C-1.1 | yes | yes | |
| 9.3 | K3Surfaces §§1.1, 2.1, 3.1 | yes | yes | §2.1 proves simple connectivity |
| 9.5 | IndexTheory §7.3 | yes | yes | no Kähler hypothesis |
| 9.5 | CharacteristicClasses §§3.2, 6.1 | yes | yes | Todd sequence in §6.1 |
| 9.6 | EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2, F.6 | yes | yes | cospecialisation is constructed in F.2.3; trace compatible with base change in F.6 |
| 9.6 | ComplexComparisonPartII §§C6.6, C-1.1 | yes | yes | integral Artin comparison |
| 9.7 | ComplexComparisonPartII Layer C-1 (normal complex spaces) | the unit this package adds | yes | reviewed below; N02 |
| 9.7 | ComplexTori §1.1 | yes | yes | |
| RiemannianGeometry 1.4 | SmoothBundlesConnections §§B3.3, B5.2 | yes | yes | the unit this package adds; B3.3 has the Levi-Civita connection as induced from the orthonormal frame bundle, B5.2 based holonomy and its conjugation under change of fibre point |
| ComplexKahlerGeometry 1.5 | SmoothBundlesConnections §B1.5 | yes | yes | the unit this package adds; Ehresmann's fibration theorem for a proper surjective submersion onto a connected base |
| ComplexComparisonPartII C-1.6 | ComplexKahlerGeometry §3.4 | yes | yes | the unit this package adds; the analytic local rings are Noetherian factorial domains |

**Supplier units.** RiemannianGeometry §1.4: placed after §1.3, the last unit of Layer 1; rests on
its §1.2 (the general statement that a tensor field is parallel exactly when parallel transport
preserves it) and §1.3 (naturality under local isometries, constant scaling), both present on main,
and on SmoothBundlesConnections §§B3.3 and B5.2; the three Checks are true (rotation through the
area on S²; `Hol = O(2)` on ℝP²; rotation through 2πβ on the cone). SpinGeometry §4.5: after §4.4a,
in the layer's heading style; uses §4.2's pullback and metric-change transport and §4.4's torsor,
both present; the T² Check is right (R acts on `H¹(T²; ℤ/2)` by exchanging the two classes, fixing
0 and their sum). ComplexKahlerGeometry §1.5: after §1.4; uses its §1.2 and Ehresmann's theorem of
SmoothBundlesConnections §B1.5, present; Checks true (automorphism orders 4 and 6; `b₁ = 0` against
2; fibres `ℂ ∖ 0` and ℂ). ComplexComparisonPartII §C-1.6: after §C-1.5; uses §C-1.1's stalk
comparison and ComplexKahlerGeometry §3.4's factoriality, present; Checks true (`(y/x)² = x` on the
cusp). None carries a record line, a gap or a source the READMEs lack; none is stated already on
main, at an open head or at the pins (normal analytic spaces are used, not defined, in
ComplexComparisonPartII, BallQuotientsAndComplexHyperbolicLattices and ShimuraVarieties; the pinned
Tau Ceti has normal schemes only). §1.4 of this roadmap is the fifth planned statement and says
where it belongs.

**Library names.** Opened at the pins: Mathlib `Matrix.detRowAlternating`
(`LinearAlgebra/Matrix/Determinant/Basic.lean`), `ContinuousAlternatingMap.curryLeft`
(`Analysis/Normed/Module/Alternating/Curry.lean`), `CovariantDerivative.leviCivitaConnection`,
`IsRiemannianManifold`, `SimplyConnectedSpace`; Tau Ceti `ContinuousAlternatingMap.wedge`,
`AlternatingMap.toContinuousAlternatingMap` (`Topology/Algebra/Module/FiniteDimension.lean`),
`Orientation.formHodgeStar` (`Analysis/InnerProductSpace/HodgeStar/AlternatingForm.lean`),
`TauCeti.Diff`, `TauCeti.Diffeotopy` with `trans` and `symm`, `TauCeti.IntegralLattice.k3Lattice`,
`IsPrimitiveEmbedding`, `kahlerTwoForm`, `ricciTensor`, `iteratedCovariantDerivative`,
`TauCeti.ComplexAnalyticSpace.ofManifold`, `TauCeti.DivisionOctonionReal`,
`TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`. All exist. Every backticked name
the README gives as its own (five definitions, five theorems) is declared in `Suggested.lean`.

**Sources.** Read at their locators: CHNP15 (eqs. (2.2), (2.3), (2.5), (2.9c), (2.16)–(2.18),
(3.7), (3.10), (3.11); Proposition 2.4; Remarks 2.7, 2.30; Definitions 2.11, 2.12, 2.29, 2.31,
2.32, 3.1, 3.3, 3.5, 3.9; Proposition 2.33; Theorems 2.35, 3.4, 3.12; Lemma 3.6); Bry05 (eqs.
(2.1)–(2.5), Definitions 1 and 2, Sections 2.1, 2.4, 2.5, 2.8, 3.1.1, Proposition 2, Remark 6);
CGN25 (Introduction, eqs. (7)–(16), Theorem 2.1, Definitions 2.2, 2.3); Nor23 (Theorems 1.1, 1.9,
eqs. (1.3)–(1.7), Definition 1.8, Construction 1.10, Section 1.3); CH24 (Definitions 1.1–1.4,
Remark 1.5, Proposition 1.6, Theorem C (1)); CH13 (Definitions 1.5, 1.11, Lemma 1.6, Theorem 1.8,
Examples 4.1, 4.4); LZ26 (Definition 2.5); HHN15 (Definition 1.1, Remark 1.2); FY17 (eqs. (2),
(5), (6), Lemmas 2.2, 2.5); Liu24 (Definition 2.1, eq. (45)); SZ24 (Definitions 2.9, 2.10); Huy99
(1.1, 1.9, 1.11, 2.1, 2.2); DHMV24 (eqs. (3)–(6), Section 2.2 (a), (b), Theorem 1.7, Section 3);
Cha16 (Definition 2.3, Theorem 2.4, Proposition 1.5); MSYZ25 (Sections 0, 1, footnote 1); Mat99
(Definitions 1, 2, Theorem 2, Example); Kov03 (Section 4, Theorem 5.34). All fifteen sampled
targets are supported as written; the one slip is C01. The author flagged no locator as
unverified. All 22 cited works are in the manifest.

**Duplication.** By object, on main, at the open heads and at the pins: G₂-structures, the
Beauville–Bogomolov–Fujiki form, Fujiki constants, Lagrangian fibrations, hypersymplectic
structures and twisted connected sums occur in no other roadmap; "holonomy" elsewhere is foliation
or principal-bundle holonomy (FoliationCStarAlgebras, LongitudinalIndexTheory,
SmoothBundlesConnections §B5.2, which the new RiemannianGeometry unit specialises); AC occurs in
MeanCurvatureFlowDictionary for self-shrinkers only. No declaration of `Suggested.lean` has a
same-name or same-statement match at the pins.

Overlap check: read HyperkahlerAndQuaternionKahlerGeometryDictionary, CalibratedGeometry,
K3Surfaces, PositiveScalarCurvature, SymplecticContactAndFloerTopologyDictionary; definite triples,
hyperkähler structures, triples and rotations are owned by
HyperkahlerAndQuaternionKahlerGeometryDictionary and cited here (its scope leaves compact
irreducible holomorphic symplectic manifolds and higher-dimensional AC Calabi–Yau metrics out);
normalised holomorphic volume forms by CalibratedGeometry; hyperkähler K3 surfaces by K3Surfaces;
nothing else shared.

Downstream use: disconnected moduli of G₂-metrics over one homotopy class (CGN25, Theorem 5), 5
clauses: closed 7-manifold → Mathlib; holonomy G₂ → §6.1 with the RiemannianGeometry unit; homotopy
class of G₂-structures → §5.3; moduli space with its topology → §6.2 with ComplexKahlerGeometry
§5.3; quotient by diffeomorphisms fixing the class → §6.2, first variant.

Downstream use: uniqueness of AC Calabi–Yau structures asymptotic to the conifold (CH24, Theorem C
(1)), 4 clauses: AC Calabi–Yau manifold → §3.3; Calabi–Yau cone → §2.3; the conifold's cone
structure → §2.3, third Check (existence cited); the resolved conifold with its metric → §3.4 and
MinimalModelProgramDictionary §6.2.

Downstream use: the Riemann–Roch polynomial of a hyper-Kähler fourfold (DHMV24, Theorem 1.7), 4
clauses: IHS manifold of dimension 4 → §9.1; integral classes and their products →
AlgebraicTopology Layer 6; `∫ l⁴`, `∫ l²m²` → ComplexKahlerGeometry §5.5; `P_X` → §9.5 with §§9.2,
9.4. In Lean none of the three is statable at the pins; the linear clause that is statable is R01.

Source independence: 27 passages compared with 16 sources, none shared (the lists of hypotheses of
a building block and of an ACyl Calabi–Yau threefold are forced by the mathematics); largest share
CHNP15, 40 of 157 locators; contents compared with CHNP15 (Sections 2 to 8 there): independent, the
nine layers are ordered by their dependency lines and five of them draw on no section of it.

Research link: the layers are the vocabulary of Crowley–Goette–Nordström (2025) on the ν̄-invariant
and G₂ moduli, Conlon–Hein (2024) on AC Calabi–Yau manifolds, Liu (2024) on hypersymplectic
four-manifolds, Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016) on hyper-Kähler
manifolds; README "Downstream consumers" and the sources read.

Scope: mainstream mathematics — CGN25 (Invent. Math. 239, 2025), CH24 (Duke Math. J. 173, 2024), CHNP15 (Duke Math. J. 164, 2015), DHMV24 (J. Amer. Math. Soc. 37, 2024), Huy99 (Invent. Math. 135, 1999); venues read from the DOIs the manifest records, publishers' pages not opened.

Filed text: 22 sections compared; departures: none (the three statements the design reviews corrected, the compactness clause of §4.2, positivity in §7.2 and the circle lengths and gluing map of §8.4, and the projective S of §9.3, are carried as corrected; definite triples, hyperkähler manifolds and hyperkähler rotations are carried as citations of HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2, 1.1–1.3, the name the board gave the filed "HyperkahlerAndQuaternionKahlerGeometry"; board issue 41467).

## Not verifiable

- CdlO90 (Nuclear Phys. B 342, 246–268): not read, the manifest records it as uncertified; §3.4
  cites it for the explicit potential only, and the facts used are checked against CH13, Example
  4.4 and CH24, Theorem C (1).
- The journals' printed numbering: every locator was checked against the arXiv version the
  References name, which is the numbering the README says it uses.
- Mat00 and Mat01 (cited facts of §9.7, not sampled): not opened.

## Source issues

- **Error** in FY17 at Lemma 2.2, printed p. 5: the source says the 3-form on X × T³ is a G₂-structure exactly when the triple spans a maximal definite subspace; it should also require the triple to be positively oriented (det A > 0 in its eq. (6)), since `(ω_I, ω_J, −ω_K)` gives signature (3, 4); affects a stated result.
- **Misprint** in CHNP15 at eq. (3.10) (arXiv v3): the source says the gluing map sends the cylinder coordinate t to T + 1 − t on the region T < t < T + 1, which lands in (0, 1); it should be 2T + 1 − t, so that the region maps to itself; affects nothing.

## For the human reviewers

- The venues on the `Scope:` line come from the DOIs in `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/sources.toml` and the filed text; I did not open the publishers' pages. No cited author matches the package's author.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9656f5514fbe5fd2acd1d1fe1e064c6fefc69f0d", "job": "REV-PKG-RicciFlatManifoldsAndSpecialHolonomyDictionary", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
