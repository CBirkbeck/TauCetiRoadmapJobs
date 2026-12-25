<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45177#issuecomment-8065871871 -->
Review (claude) of 3afa4df

Verdict: accepted

**Source independence:** 26 passages compared with 14 sources, none shared (the hypotheses of a building block, of an irreducible symplectic manifold and of the extra-twisted gluing data are lists the mathematics forces; the longest run in common is 7 words, CGN25 line 378); largest share CHNP15, 39 of 161 locators by my count; contents compared with CHNP15 (its Sections 2 and 3): independent, the nine layers are ordered by their dependency lines (Layer 5 needs Layers 1 and 2, Layer 6 needs 5, Layer 8 needs 4 and 5) and Layers 2, 3, 7 and 9 draw on no section of it.

**Research link:** the layers are the vocabulary of Crowley–Goette–Nordström (2025) on the ν̄-invariant and G₂ moduli, Conlon–Hein (2024) on AC Calabi–Yau manifolds, Liu (2024) on hypersymplectic four-manifolds, Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016) on hyper-Kähler manifolds; README "Downstream consumers" and the sources read.

**Scope:** mainstream mathematics — CGN25 (Invent. Math. 239, 2025), CH24 (Duke Math. J. 173, 2024), CHNP15 (Duke Math. J. 164, 2015), DHMV24 (J. Amer. Math. Soc. 37, 2024), Huy99 (Invent. Math. 135, 1999); venues read from the DOIs the manifest records, publishers' pages not opened.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted. The one finding of the first round is repaired: the metric
and orientation of a G₂-form are now a statement of `Suggested.lean`, which I recomputed and found
true, and which no single tactic closes; the two small corrections are applied and the format note
on whole-layer citations is applied where a narrower citation exists. Every identity and Check I
recomputed holds, the fifteen sampled targets agree with their sources, every supplier citation
resolves on main or at the open head that adds the supplier, and the file elaborates with `sorry`
as its only warning. There are no findings and no small corrections; one format note, not
blocking.

## The findings of the first round

- **F01 (the metric formula of headline 1 absent from `Suggested.lean`): repaired.** The file now
  states `wedge_curryLeft_pullbackThreeForm_eq_iff` (lines 81–88): for `φ = h*φ₀`, a matrix G and a
  real c with `c² = det G`, the identity `(ι_u φ ∧ ι_v φ ∧ φ)(e₁, …, e₇) = 6 (uᵀGv) c` for all u, v
  holds exactly when `G = hᵀh` and `c = det h`. §1.1 carries the same sentence ("for every G and c
  with `c² = det G`, the identity … holds for all u, v exactly when `G = hᵀh` and `c = det h`",
  lines 154–159) and a Check on the role of `c² = det G` (lines 188–191); the module docstring
  names the clause among those stated (lines 18–24). README and Lean agree in generality: G is not
  assumed symmetric or positive definite in either. The statement is true (table below) and is the
  whole clause of the Summary, existence and uniqueness, not only the value at φ₀.
- **C01 (locator of the definition of K3^[n]-type): repaired.** §9.3 now cites "MSYZ25, Section 0,
  after Conjecture 0.1, and footnote 1 of Section 1" (line 1199), and the manifest's locator
  follows. Read again: the definition is the sentence after Conjecture 0.1 (MSYZ25 lines 26–28),
  the lattice `Λ_K3 ⊕ ℤδ`, `δ² = 2 − 2n` and footnote 1 open Section 1 (MSYZ25 lines 60–69).
- **C02 (two roadmaps called IntegralLattices): repaired.** The needs line of §8.2 reads
  "Completed/IntegralLattices Layer 1; IntegralLattices Layers 0 and 5" (lines 995–996), and the
  Dependencies paragraph of Layer 8, the scope and both contract entries name the roadmap of each
  layer. On main the completed roadmap has "Layer 1: lattices with forms" and the active one "Layer
  0: the native foundation" and "Layer 5: discriminant forms and Nikulin's theory". The filed text
  (board issue 41467, "Polarising lattice") cites the completed roadmap, so keeping it is right.
- **N01 (whole-layer citations): repaired where a narrower citation exists.** §§9.1 and 9.2 cite
  AlgebraicTopology §§6.1 and 6.2, §5.1 DifferentialGeometry §§0.3 and 0.4, §5.2 DifferentialGeometry
  §§0.4 and 1.1; all five units exist on main. §7.1 keeps DifferentialGeometry Layer 1, of which it
  uses 1.1–1.4 of five units, and HopfRinow Layer 3 is a single unit without section ids in the
  completed roadmap: both reasons hold.
- **N02 (two additions under the id C-1.6):** still the case; it is N01 below.

The repaired pattern, a statable headline clause set aside, does not occur elsewhere: headlines
2–4 are named in the docstring as not statable, and at the pins there is no hyperkähler or definite
triple, no Calabi–Yau or asymptotically cylindrical carrier, no metric of a G₂-structure, and of
Todd classes only the power series (`TauCeti/RingTheory/PowerSeries/CharacteristicSeries.lean`),
no Todd class of a manifold and no `χ(X, L)`.

## N01 — Two open changes add a section C-1.6 to ComplexComparisonPartII

This package adds "Normal complex spaces" as ComplexComparisonPartII §C-1.6, and the open pull
request that adds SeveralComplexVariablesDictionary adds "Holomorphic vector fields and holomorphic
submersions of complex spaces" under the same id: the second to merge renumbers its addition and its
citations.

## Questions for the author

- The roadmap is a dictionary that later roadmaps cite, and its Summary names no end goal; the
  filed text names none either (it lists ten papers), and "Downstream consumers" names seven
  results without a roadmap. Is there one result the dictionary was written for first? If so, a
  clause in the opening would say it; I propose none.

## Verified sound

**Elaboration.** `lake env lean` on `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/Suggested.lean`,
run from the content checkout: exit 0, six warnings `declaration uses 'sorry'` (lines 81, 146, 151,
156, 163, 169) and nothing else. No `set_option`, no sorry'd data, one proved `example`. The file
has no section variables; the eleven elaborated types agree with §§1.1–1.2.

**One-tactic probe.** On copies of the file, every one of the six sorried theorems was tried with
`simp`, `rfl`, `infer_instance`, `decide`, `exact?`, `aesop`, `norm_num`, `tauto` and `simp` with
the five definitions unfolded: 54 attempts, none closes. Nothing in the file is padding.

**Headline theorems.** (1) Linear G₂: all four clauses stated (metric and orientation, G₂ ⊆ SO(7)
and compactness, dimension 14, open orbit). (2) Hypersymplectic structures, (3) the matching
condition, (4) Riemann–Roch: named in the docstring as not statable, with reasons that hold at the
pins (above). Every backticked name the README gives as its own (five definitions, six theorems) is
declared in `Suggested.lean`.

**Dependency check.**

```
depcheck: 131 roadmaps, 625 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at 392e33b)
sections: 0 finding(s) against 7a20c61f7c71 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Adversarial table** (the changed statements, the headlines and the sampled targets; values
computed by me this round, the forms by exact arithmetic in the exterior algebra of ℝ⁷ with the
determinant normalisation, which is the one of Tau Ceti's `ContinuousAlternatingMap.wedge`: its
`wedge_apply_one_one` gives `φ(v)ψ(w) − φ(w)ψ(v)`).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `wedge_curryLeft_pullbackThreeForm_eq_iff`, (←) | h = 1; five random integer h with det h = 10276, −16852, 922, 3056, 2460, four pairs (u, v) each | `(ι_(e_i)φ₀ ∧ ι_(e_j)φ₀ ∧ φ₀)(e₁…e₇) = 6δ_ij` (all 49 entries); each of the 20 pairs has LHS = `6⟨hu, hv⟩ det h` (for example 8323560 = 8323560, −40343688 = −40343688) | true | none |
| same, (→) | general (G, c) | identity on basis vectors gives `cG = d·hᵀh`, d = det h ≠ 0; determinants: `c⁷ det G = d⁹`; with `c² = det G`, `c⁹ = d⁹`, so c = d (odd power) and `G = hᵀh`; symmetry and positivity of G not used | true | none |
| same, need for `c² = det G`; junk pairs | `(λ Id, λ⁻¹)` for φ₀; c = 0; h = −Id; h = 2 Id | `6(λ uᵀv)λ⁻¹ = 6uᵀv` for every λ ≠ 0, and `λ⁻² = λ⁷` only for λ = 1; c = 0 makes the right side 0 while LHS(e₁, e₁) = `6·abs(he₁)²·det h ≠ 0`, both sides of the iff false; h = −Id: LHS(e₁, e₁) = −6, pair (Id, −1); h = 2 Id: pair (4 Id, 2⁷), `(2⁷)² = 4⁷ = 16384` | true; hypothesis necessary | none |
| §1.1 new Check and renamed scalar in the route | as above; `g′ = g/a` | unit volume of `g/a` is `abs(a)^(−7/2)` vol, so `abs(a)^(9/2) = 1` | true | none |
| §1.1 dual 4-form | φ₀ | termwise `∗φ₀ = ψ₀` of the Conventions; `φ₀ ∧ ψ₀ = 7 e¹…⁷` | true | none |
| §1.3 splitting (sampled) | `dz₁dz₂dz₃`; `i dz₁dz₂dz₃` | `dx¹ ∧ ω₀ + Re Ω₀ = φ₀` term by term (`Re = e²⁴⁶ − e²⁵⁷ − e³⁴⁷ − e³⁵⁶`); `z ↦ e^(−iπ/6)z` multiplies the form by `e^(−iπ/2) = −i` | true | none |
| §1.4 and headline 2 | θ; `(ω_I, ω_J, −ω_K)`; 2θ | `B` of `dt¹²³ − Σ dtᵃ ∧ ω_a` is diagonal with entries (1,1,1,1,1,1,1), (1,1,1,−1,−1,−1,−1), (4,4,4,8,8,8,8) times `dt¹²³ ∧ dx⁰¹²³`; `β_θ(∂₀, ∂₀) = dx⁰¹²³`; `dt¹²³ + Σ dtᵃ ∧ ω′_a = φ₀` exactly for `ω′ = (ω_I, ω_J, −ω_K)` | true; signature (3, 4) without positivity | none |
| §2.1 (sampled) | n = 1, 2, 3; scaling | `(n!/2ⁿ)^(1/2) = 2^(−1/2), 2^(−1/2), (3/4)^(1/2)`; `(−1)^(n(n−1)/2) iⁿ = i^(n²)`; unitary frames of `c²g` are `u/c`, so `cⁿΩ` has modulus 1 | true | none |
| §2.2 (sampled) | cone over S² of radius 2; any Kähler cone | `Ric = ¼ g_L` against `(m − 2) = 1`; `d(r²)∘J₀ = −2 g(J₀ r∂_r, ·)`, so `ι_(r∂_r)ω₀ = −½ d(r²)∘J₀` | true | none |
| §2.3 (sampled) | `ℂ⁴/±`, `ℂ³/±`, conifold | `det(−Id₄) = 1`, `det(−Id₃) = −1`; degree 2 in z is degree `2/(2/3) = 3` in r | true | none |
| §3.2 (sampled) | Eguchi–Hanson; scaling | Calabi's potential `r² + c r^(−2) + …` (n = 2), so `i∂∂̄` of the correction is `O(r^(−4))`: rate 4; `r ↦ cr` carries `c²g₀` to g₀ | true | none |
| §3.4 (sampled) | change of variables; dilation; action | `xy − zw = z₁² + z₂² + z₃² + z₄²`; `as·bt − at·bs = 0`; `δ_λ*g₀ = λ^(4/3) g₀`, `δ_λ` fixes E, so `λ^(−4/3) δ_λ*g` has size `λ^(−4/3) a` and `δ_λ*Ω₀ = λ²Ω₀` matches `c³Ω` with `c = λ^(−2/3)`; right factor acts on the row `(s, t)` | true | none |
| §4.2 (sampled) | model; full cylinder | `Ω_∞ ∧ Ω̄_∞ = −2i dt du ∧ 4 vol`, `(i/8)(−8i) = 1`, `ω_∞³ = 6 dt du vol`; `Ψ*ω = ω_∞ + d((ψ − t) du)`, `Ψ*Ω = Ω_∞ + d(−i(ψ − t)(ω_J + iω_K))`; complement `(−∞, ψ(1)] × S¹ × Σ` not compact | true | none |
| §5.2 (sampled) | `λ³φ`; product | `g = λ² g_φ`, same connection; pointwise form is §1.3's | true | none |
| §6.2 (sampled) | T⁷; `±φ₀` | holonomy {1}: only in the "contained in" variant; `(−Id)*φ₀ = −φ₀` with `B(e₁, e₁) = −6`, opposite orientation | true | none |
| §7.1, §7.2 (7.1 sampled) | `q = diag(1, 1, f)`, `f = 1 + ½ sin x⁰` | `ω₃² = 2f dx⁰¹²³`, mixed wedges 0, `dω₃ = 0`; `Q⁻¹ = f^(1/3) diag(1, 1, 1/f)`; `d(f^(1/3) ω_I) = (1/6) f^(−2/3) cos x⁰ dx⁰²³`; `d(dtᵃ ∧ ω_a) = −dtᵃ ∧ dω_a` | true | none |
| §8.1, §8.2 (sampled) | blow-up of ℙ³ along the base curve | `−K_Z = 4H − E`, the class of the proper transform of a quartic; `E` restricted to S is `C ∼ 4H` restricted to S, so `N = ℤH`, `H² = 4`: `⟨4⟩`, signature (1, 0); `2ℤ ⊂ ℤ` not primitive | true | none |
| §8.3 | ϑ general; ϑ = π/2 | `A_ϑ = [[c, s, 0], [s, −c, 0], [0, 0, −1]]`: det `(−c² − s²)(−1) = 1`, `A_ϑ² = Id`; `e^(iπ/2)(ω^I − iω^J) = ω^J + iω^I` | true | none |
| §8.4 and headline 3 | `F(θ, t, u, x) = (u, c − t, θ, r(x))`; `t(z) = e^(iϑ) z̄` | `F*(dθ dt du) = du ∧ (−dt) ∧ dθ = dθ dt du`; other terms `du r*ω^I + dθ r*ω^J − dt r*ω^K`, equal to `dθ ω^I₊ + du ω^J₊ + dt ω^K₊` iff the three relations; `t*(dz dz̄) = −dz dz̄`; `i z̄ = u + iv`; for `t > T` the cut-off is 1, and `2T + 2 − t` maps `(T, T + 2)` to itself, fixing `T + 1` | true | none |
| §9.1 (sampled) | K3; torus; `S₁ × S₂` | `σσ̄ = 4 dx₁dy₁dx₂dy₂`; `π₁ = ℤ⁴`; `h^(2,0) = 2` | true | none |
| §9.2 | `α = λσ + β + λ̄σ̄`; 2σ; n = 1 | `nλλ̄ + (1 − n)λλ̄ = λλ̄`; `f(σ) = 0`, `f(σ + σ̄) = 1`; factors `4^(n−1)`, `4^(2n−1)`; n = 1: `f = ½∫α²`, bilinear form of `2f` is the unimodular cup form | true | none |
| §9.3 (sampled) | n = 1; torus | `b₂ = 22` against 6; `dim S^[n] = 2n` | true | none |
| §9.4, §9.5 and headline 4 | n = 1, 2; `q(α) = 0` | `(2n)!/(n! 2ⁿ) = 1, 3`; tⁿ-coefficient: `C(2n, n)∫αⁿβⁿ = 2ⁿ c q(α, β)ⁿ`; K3: `t/2 + 2`; K3^[2]: `(t + 6)(t + 4)/8`, 3 at 0, leading `1/8 = 3/4!`; `∫l²m² = (3/3)(0 + 2) = 2`, and `6∫l²m² = 4·3·1` agrees | true | none |
| §9.6 (sampled) | `k = 𝔽̄_p`; `abs(k) > 2^ℵ₀` | a complete discrete valuation ring finite over W(k) has `abs(k)^ℵ₀` elements, at most the continuum iff k is; K maps onto k through R, so a larger k admits no embedding of K̄ in ℂ; n = 1: the form is the cup product for every datum | true | none |
| Supplier units (unchanged since round 1) | T², `R(x, y) = (−y, x)`; cusp; `ℂ² ∖ 0 → ℂ`; cone of angle 2πβ | R exchanges the two coordinate classes of `H¹(T²; ℤ/2)`, fixing 0 and their sum; `(y/x)² = x³/x² = x`; fibres `ℂ ∖ 0` and ℂ; holonomy generated by the rotation through 2πβ | true | none |

**Supplier citations.** The table has one row for each citation of another roadmap on a needs
line: first the needs lines the repair changed, then the others, then the needs lines of the four
units the package adds to its suppliers (the first column names the supplier and the id the unit
takes there), each opened on main (or at the open head where the row says so) and read for what
the section uses. Every other cross-roadmap
citation of the README, those outside the needs lines included, was resolved again this round (the section check
above, and the cited headings opened on main at its present head: CalibratedGeometry §§1.1, 4.3,
5.3; K3Surfaces §§1.1, 2.1, 3.1, 5.2, 6.1; PositiveMass §0.1; IndexTheory §7.3;
CharacteristicClasses §§3.2, 6.1; ComplexKahlerGeometry §§2.5, 3.4, 4.1, 5.3, 5.5, 6.1, 6.3, 7.3;
EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2, F.6; ComplexComparisonPartII §§C-1.1, C5.4,
C6.6; SchemeAndStackFoundations §§4.14, 5.8; GeometricTopology §§1.3, 1.5, 3.1;
SmoothBundlesConnections §§B1.5, B2.5, B3.3, B5.2; ComplexTori §1.1;
ExceptionalThetaCorrespondencesForG2 §0.1; HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2,
1.1–1.3, 2.2 and Layer 4 at its open head), and the first round's table of what each states stands,
the three open heads being the ones it read.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1 | DifferentialGeometry §0.3 | yes | yes | rough forms and their pullback |
| 5.1 | DifferentialGeometry §0.4 | yes | yes | `SmoothForm`, closed under the wedge |
| 5.2 | DifferentialGeometry §0.4 | yes | yes | wedge of smooth forms, `IsClosed` |
| 5.2 | DifferentialGeometry §1.1 | yes | yes | the exterior derivative |
| 7.1 | DifferentialGeometry Layer 1 | yes | yes | uses 1.1–1.4 |
| 8.2 | Completed/IntegralLattices Layer 1 | yes | yes | lattices with forms |
| 8.2 | IntegralLattices Layers 0 and 5 | yes | yes | native carrier and isometry group; discriminant forms and Nikulin's theory |
| 9.1 | AlgebraicTopology §§6.1 and 6.2 | yes | yes | singular cochains with the universal coefficient equivalence; products |
| 9.2 | AlgebraicTopology §§6.1 and 6.2 | yes | yes | cup products |
| 5.3, 6.2 | SpinGeometry Layer 4 (spin diffeomorphisms) | the unit this package adds | yes | Layer 4 on main ends at 4.4a; 4.5 free |
| 6.1, 6.2 | RiemannianGeometry Layer 1 (holonomy group) | the unit this package adds | yes | Layer 1 on main ends at 1.3; 1.4 free |
| 9.3 | ComplexKahlerGeometry Layer 1 (deformation equivalence) | the unit this package adds | yes | Layer 1 on main ends at 1.4; 1.5 free |
| 9.7 | ComplexComparisonPartII Layer C-1 (normal complex spaces) | the unit this package adds | yes | Layer C-1 on main ends at C-1.5; N01 |
| 1.3 | CalibratedGeometry §5.3 | yes | yes | normalised holomorphic volume forms, modulus 1 on unitary frames |
| 1.4 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (open head) | yes | definite triples, their metric, oriented triples |
| 2.1 | CalibratedGeometry §§4.3 and 5.3 | yes | yes | Kähler metrics; the normalised Ω is parallel |
| 2.1 | ComplexKahlerGeometry §6.1 | yes | yes | Kähler exactly when `∇J = 0` |
| 2.1 | RiemannianGeometry §1.1 | yes | yes | curvature identities, first Bianchi identity |
| 2.2 | RiemannianGeometry §1.3 | yes | yes | warped products, their curvature, constant scaling |
| 2.2 | LengthSpacesAndPointedLimitsDictionary §3.1 | yes (open head) | yes | the cone metric over a metric space |
| 2.2 | ComplexKahlerGeometry §6.1 | yes | yes | Kähler metrics |
| 2.3 | CalibratedGeometry §5.3 | yes | yes | normalised holomorphic volume forms |
| 3.1 | PositiveMass §0.1 | yes | yes | asymptotically Euclidean ends with their decay |
| 3.1 | HopfRinow Layer 3 | yes (completed roadmap) | yes | completeness; closed bounded sets are compact |
| 3.2 | ComplexKahlerGeometry §6.1 | yes | yes | Kähler metrics |
| 3.2 | PositiveMass §0.1 | yes | yes | as for 3.1 |
| 3.2 | HopfRinow Layer 3 | yes (completed roadmap) | yes | as for 3.1 |
| 3.3 | CalibratedGeometry §5.3 | yes | yes | normalised holomorphic volume forms |
| 3.4 | MinimalModelProgramDictionary §6.2 | yes (open head) | yes | the resolved conifold and its map to `xy = zw` |
| 3.4 | CalibratedGeometry §4.3 | yes | yes | complex submanifolds calibrated by powers of ω |
| 3.4 | ComplexComparisonPartII §C-1.1 | yes | yes | scheme analytification |
| 4.2 | K3Surfaces §2.1 | yes | yes | Ricci-flat forms on a K3 surface |
| 4.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 | yes (open head) | yes | hyperkähler triples on oriented four-manifolds |
| 4.2 | CalibratedGeometry §5.3 | yes | yes | normalised holomorphic volume forms |
| 5.1 | SmoothBundlesConnections §B2.5 | yes | yes | frame bundles and reductions |
| 5.3 | ComplexKahlerGeometry §5.3 | yes | yes | Fréchet topology on smooth sections |
| 5.3 | GeometricTopology §3.1 | yes | yes | the topological group `Diff(M)` |
| 6.1 | SmoothBundlesConnections §§B3.3 and B5.2 | yes | yes | Levi-Civita connection as induced from frames; holonomy |
| 6.2 | ComplexKahlerGeometry §5.3 | yes | yes | Fréchet topology on smooth sections |
| 6.2 | GeometricTopology §3.1 | yes | yes | `Diff(M)` |
| 7.1 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.2 | yes (open head) | yes | definite triples; hyperkähler triples |
| 7.1 | K3Surfaces §2.1 | yes | yes | hyperkähler K3 surfaces |
| 7.2 | HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 | yes (open head) | yes | definite triples and their metric |
| 8.1 | ComplexComparisonPartII §§C-1.1 and C5.4 | yes | yes | analytification; Chern normalisation for line bundles |
| 8.1 | ComplexKahlerGeometry §4.1 | yes | yes | holomorphic bundles |
| 8.1 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods |
| 8.1 | K3Surfaces §2.1 | yes | yes | simple connectivity, the K3 lattice |
| 8.2 | K3Surfaces §2.1 | yes | yes | markings and the integral cup lattice |
| 8.3 | HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.3 | yes (open head) | yes | definite triples; the twistor sphere and rotations |
| 8.4 | GeometricTopology §1.3 | yes | yes | gluing along the boundary with collars |
| 8.4 | K3Surfaces §5.2 | yes | yes | twistor families of a K3 surface |
| 9.1 | ComplexKahlerGeometry §§2.5 and 6.1 | yes | yes | holomorphic-form sheaves; Kähler metrics |
| 9.2 | ComplexKahlerGeometry §5.5 | yes | yes | integration and de Rham cohomology with complex coefficients |
| 9.2 | K3Surfaces §2.1 | yes | yes | the integral cup lattice, for the case n = 1 |
| 9.3 | ComplexKahlerGeometry §§6.3 and 7.3 | yes | yes | compact Kähler Hodge decomposition; projective submanifolds are compact Kähler |
| 9.3 | SchemeAndStackFoundations §4.14 | yes | yes | Hilbert schemes |
| 9.3 | ComplexComparisonPartII §C-1.1 | yes | yes | scheme analytification |
| 9.3 | K3Surfaces §§1.1, 2.1 and 3.1 | yes | yes | analytic K3 surfaces; simple connectivity; local families |
| 9.5 | IndexTheory §7.3 | yes | yes | Hirzebruch–Riemann–Roch on a compact complex manifold, no Kähler hypothesis |
| 9.5 | CharacteristicClasses §§3.2 and 6.1 | yes | yes | Chern classes; the Todd sequence |
| 9.6 | EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2 and F.6 | yes | yes | proper and smooth base change; cospecialisation in F.2.3; adic realization; purity and trace in F.6 |
| 9.6 | ComplexComparisonPartII §C6.6 | yes | yes | integral Artin comparison |
| 9.6 | ComplexComparisonPartII §C-1.1 | yes | yes | scheme analytification |
| 9.7 | ComplexTori §1.1 | yes | yes | complex tori as translation quotients |
| RiemannianGeometry 1.4 (added unit) | SmoothBundlesConnections B3.3 | yes | yes | its third Check: the Levi-Civita connection is the one induced from the torsion-free connection on the orthonormal frame bundle |
| RiemannianGeometry 1.4 (added unit) | SmoothBundlesConnections B5.2 | yes | yes | based holonomy and its conjugation under change of fibre point; full and restricted holonomy on a connected based M; closedness not asserted, as the unit's cone Check needs |
| ComplexKahlerGeometry 1.5 (added unit) | SmoothBundlesConnections B1.5 | yes | yes | Ehresmann's theorem for a proper surjective submersion onto a connected base, finite-dimensional boundaryless manifolds, model fibre one fibre; its own Check is the real form of the unit's third Check |
| ComplexComparisonPartII C-1.6 (added unit) | ComplexKahlerGeometry §3.4 | yes | yes | the holomorphic stalk on a complex manifold is a Noetherian factorial domain |

**Supplier units.** The four units are unchanged since the first round. Each stands at the end of
its layer on main as it is now, under the next free id, in the heading form of the layer's last
unit, and writes its needs line as its supplier does (RiemannianGeometry itself writes
"SmoothBundlesConnections B1.5"). The unit for SpinGeometry cites no other roadmap: its needs line names G4.2 and G4.4 of
SpinGeometry itself (§§4.2 and 4.4 on main) and Tau Ceti `TauCeti.Diff` and `TauCeti.Diffeotopy`,
both at the pin. None is stated already: on main the Riemannian holonomy group and
the holonomy principle, deformation equivalence through families, normal complex spaces and spin
diffeomorphisms are used (SmoothBundlesConnections §B5.2 for principal bundles, TangentialBordism,
FourManifolds, TropicalAndBerkovichArithmetic, ComplexComparisonPartII) and nowhere defined, and
the open SeveralComplexVariablesDictionary uses normal complex spaces without defining them. No
unit carries a record line, a gap or a source. §1.4 of this roadmap is the fifth planned statement
and says where it belongs.

**Library names.** Opened at the pins: Mathlib `Matrix.detRowAlternating`
(`LinearAlgebra/Matrix/Determinant/Basic.lean`), `ContinuousAlternatingMap.curryLeft`
(`Analysis/Normed/Module/Alternating/Curry.lean`), `Matrix.specialOrthogonalGroup`
(`LinearAlgebra/UnitaryGroup.lean`), `CovariantDerivative.leviCivitaConnection`,
`IsRiemannianManifold`, `SimplyConnectedSpace`; Tau Ceti `ContinuousAlternatingMap.wedge`
(`Analysis/Normed/Module/Alternating/Wedge/Specializations.lean`),
`AlternatingMap.toContinuousAlternatingMap`, `Orientation.formHodgeStar`,
`TauCeti.SmoothForm.hodgeStar`, `TauCeti.mextDeriv`, `CovariantDerivative.ricciTensor`,
`CovariantDerivative.iteratedCovariantDerivative`, `CovariantDerivative.continuousMultilinearMap`,
`kahlerTwoForm`, `TauCeti.Diffeotopy`, `TauCeti.IntegralLattice.k3Lattice`,
`IsPrimitiveEmbedding`, `TauCeti.ComplexAnalyticSpace.ofManifold`, `TauCeti.OrthonormalFrameBundle`,
`TauCeti.DivisionOctonionReal`, `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`.
All exist.

**Sources.** Read at their locators for the fifteen sampled targets: CHNP15 (eqs. (2.3a)–(2.3b),
(2.16)–(2.18), (3.10); Definitions 2.31, 2.32, 3.1, 3.3, 3.5; Remark 2.30; Proposition 2.33;
Theorems 2.35, 3.4; Lemma 3.6 and the remarks after Definitions 3.3 and Lemma 3.6); CGN25
(Introduction, questions (i)–(iii) and the next paragraph; Section 2.2, eqs. (8), (10)–(16);
Theorem 2.1; Definitions 2.2, 2.3); CH24 (Definitions 1.1–1.4, the paragraph before Definition 1.3,
Remark 1.5, Proposition 1.6, Theorem C (1)); CH13 (Definitions 1.5, 1.7, 1.9, 1.11, Lemma 1.6,
Theorem 1.8, Examples 4.1, 4.4); LZ26 (Definition 2.5); HHN15 (Definition 1.1, Remark 1.2 and the
next paragraph); FY17 (Section 1, eq. (2), Lemmas 2.2, 2.5); Liu24 (eq. (1), Section 2.2,
Definition 2.1); SZ24 (Definitions 2.9, 2.10); Huy99 (1.1, 1.9, 2.1, 2.2); Mat99 (Definitions 1, 2,
Theorem 2, Example); MSYZ25 (Sections 0, 1, footnote 1); Cha16 (Definition 2.3, Theorem 2.4
(i)–(iii), Proposition 1.5); Nor23 (Theorem 1.1). Every sampled target is supported as written.
The author flagged no locator as unverified. All 22 cited works are in the manifest, 21 certified
and CdlO90 uncertified; no machine path, pull-request number or process word is in the README, the
Lean file, the manifest or the units.

**Duplication.** By object, on main, at the open heads and at the pins: G₂-structures and
G₂-holonomy, hypersymplectic structures, twisted connected sums, Calabi–Yau cones, the
Beauville–Bogomolov–Fujiki form, Fujiki constants and Lagrangian fibrations occur in no other
roadmap; "asymptotically conical" and "asymptotically cylindrical" occur elsewhere only in
MeanCurvatureFlowDictionary (ends of hypersurfaces, as the first round read them) and in a scope
sentence of HyperkahlerAndQuaternionKahlerGeometryDictionary that leaves the Calabi–Yau case out; "holomorphic symplectic" on main occurs in titles
of references and in two unrelated uses. No declaration of `Suggested.lean` has a same-name or
same-statement match at the pins.

Overlap check: read HyperkahlerAndQuaternionKahlerGeometryDictionary, CalibratedGeometry,
K3Surfaces, SymplecticContactAndFloerTopologyDictionary, PositiveScalarCurvature; definite triples,
hyperkähler structures, hyperkähler triples and rotations are owned by
HyperkahlerAndQuaternionKahlerGeometryDictionary (§§0.2, 1.1–1.3) and cited here, and its scope
leaves compact irreducible holomorphic symplectic manifolds and asymptotically conical Calabi–Yau
metrics out; normalised holomorphic volume forms by CalibratedGeometry §5.3; hyperkähler K3
surfaces by K3Surfaces §2.1; nothing else shared.

Downstream use: disconnected moduli of G₂-metrics over one homotopy class (CGN25, Theorem 5, from
"Downstream consumers"), 5 clauses: closed 7-manifold → Mathlib; holonomy G₂ → §6.1 with the
RiemannianGeometry unit; homotopy class of G₂-structures → §5.3; the space of metrics with its
topology → §6.2 with ComplexKahlerGeometry §5.3; quotient by the diffeomorphisms fixing the class →
§6.2, first variant.

Downstream use: uniqueness of AC Calabi–Yau structures asymptotic to the conifold (CH24, Theorem C
(1)), 4 clauses: AC Calabi–Yau manifold → §3.3; Calabi–Yau cone → §2.3; the conifold's cone
structure → §2.3, third Check (existence cited); the resolved conifold with its metrics → §3.4 and
MinimalModelProgramDictionary §6.2.

Downstream use: the Riemann–Roch polynomial of a hyper-Kähler fourfold (DHMV24, Theorem 1.7), 4
clauses: IHS manifold of dimension 4 → §9.1; integral classes and their products →
AlgebraicTopology §§6.1 and 6.2; `∫ l⁴`, `∫ l²m²` → ComplexKahlerGeometry §5.5; `P_X` → §9.5 with
§§9.2, 9.4. In Lean none of the three is statable at the pins; the linear statements that are
statable are in the file.

Source independence: 26 passages compared with 14 sources, none shared (the hypotheses of a
building block, of an irreducible symplectic manifold and of the extra-twisted gluing data are
lists the mathematics forces; the longest run in common is 7 words, CGN25 line 378); largest share
CHNP15, 39 of 161 locators by my count; contents compared with CHNP15 (its Sections 2 and 3):
independent, the nine layers are ordered by their dependency lines (Layer 5 needs Layers 1 and 2,
Layer 6 needs 5, Layer 8 needs 4 and 5) and Layers 2, 3, 7 and 9 draw on no section of it.

Research link: the layers are the vocabulary of Crowley–Goette–Nordström (2025) on the ν̄-invariant
and G₂ moduli, Conlon–Hein (2024) on AC Calabi–Yau manifolds, Liu (2024) on hypersymplectic
four-manifolds, Debarre–Huybrechts–Macrì–Voisin (2024) and Charles (2016) on hyper-Kähler
manifolds; README "Downstream consumers" and the sources read.

Scope: mainstream mathematics — CGN25 (Invent. Math. 239, 2025), CH24 (Duke Math. J. 173, 2024), CHNP15 (Duke Math. J. 164, 2015), DHMV24 (J. Amer. Math. Soc. 37, 2024), Huy99 (Invent. Math. 135, 1999); venues read from the DOIs the manifest records, publishers' pages not opened.

Filed text: 22 sections compared; departures: none (board issue 41467; the statements the design
reviews corrected, the compactness clause of §4.2, positivity in §7.2, the circle lengths and
gluing map of §8.4, the projective S of §9.3 and "for some spin structure" in §6.1, are carried as
corrected; definite triples, hyperkähler manifolds and hyperkähler rotations are carried as
citations of HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.1–1.3, the name the board
gave the filed "HyperkahlerAndQuaternionKahlerGeometry", with the needs of those sections; the
filed SchemeAndStackFoundations §5.8 stays cited in §9.5 as the algebraic case, beside IndexTheory
§7.3 for compact complex manifolds; the filed Completed/IntegralLattices is cited again in §8.2).

## Not verifiable

- CdlO90 (Nuclear Phys. B 342, 246–268): not read, the manifest records it as uncertified; §3.4
  cites it for the explicit potential only, and the facts used are checked against CH13, Example
  4.4 and CH24, Theorem C (1).
- The journals' printed numbering: every locator was checked against the arXiv version the
  References name, which is the numbering the README says it uses.
- Mat00 and Mat01 (cited facts of §9.7, not sampled): not opened. Kov03 and DHMV24 were not opened
  this round, and of Bry05 only the presence of Definition 2, Proposition 2 and Remark 6 was
  confirmed; the first round read all three at their locators.
- Ownership against the open pull requests was checked through the search of their heads, not by
  reading each of them.

## Source issues

- **Error** in FY17 at Lemma 2.2, printed p. 5: the source says the 3-form on X × T³ is a G₂-structure exactly when the triple spans a maximal definite subspace; it should also require positive orientation of the triple, since `(ω_I, ω_J, −ω_K)` gives signature (3, 4); affects a stated result.
- **Misprint** in CHNP15 at eq. (3.10) (arXiv v3): the source says the gluing map sends t to T + 1 − t on the region T < t < T + 1, which lands in (0, 1); it should be 2T + 1 − t, so that the region maps to itself; affects nothing.

## For the human reviewers

- The venues on the `Scope:` line come from the DOIs in `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/sources.toml` and the filed text; I did not open the publishers' pages. No cited author matches the package's author.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3afa4df26442c50e4d476b7b85d7f1ca96c054cf", "job": "REV-PKG-RicciFlatManifoldsAndSpecialHolonomyDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
