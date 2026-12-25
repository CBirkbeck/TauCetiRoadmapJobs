# PKG-ResolutionInPositiveCharacteristicPartIV — package report

The accepted design (nine layers, 33 sections) is written out as the roadmap folder:
`packages/ResolutionInPositiveCharacteristicPartIV/README.md`, `Suggested.lean` (436 lines) and
`metadata.toml` (`topic = "math.AG"`, `core = true`, as for Parts I and V of the family). The
manifest `sources.toml` is updated. There is one supplier addition,
`additions/shear-orthogonalisation.md`: PadicFunctionalAnalysis §1.5. `additions.json` records it,
together with the two planned statements this roadmap states itself (3.1 and 3.5). The plan
`design/plan.json` is unchanged: no `gaps` entry turned out to be stated already.

No layer, section, Check or worked example of the design was dropped or renumbered. The changes to
the design's text are the review's small corrections, the package-stage citations of the
addition, the `Lean:` sentences, and four needs fixes. All are listed below.

## Headline theorems

| headline | section | Lean |
|---|---|---|
| p-bases of small distortion in complete fields of finite p-rank | 3.3 | stated: `exists_isPBasis_hasDistortionLE_append` |
| presentations of the values of a polynomial by anisotropic presentations | 4.3 | stated: `exists_isAnisotropicPresentation_presents` |
| splitting of characters of retract subgroups (infinite `k`) | 4.4(b) | stated: `RetractSubgroup.Character.exists_splitting` |
| unipotent descent | 5.3(a) | stated: `exists_frameOver_mul_inv_of_woundStabilizer` |
| the norm gap | 5.5(a) | stated: `exists_norm_gap` |
| integral ratios | 5.6(b) | stated: `exists_integral_ratio` |
| the defect clause is inseparable defect | 7.2 | not statable at the pins: neither Mathlib nor Tau Ceti has inseparably defectless valued fields, or the defect of a finite extension of valued fields (DefectOfValuedFields §2.1 plans them) |
| the strict bound from the absence of potent arcs | 7.3 | stated: `DefectField.exists_strict_bound_of_frobenius_twist` |
| existence of Cartier data of a complete coordinate basis | 8.3(i) | not statable at the pins: the data are tied together by the action of a frame on Plücker data (the dual of the tensor power of its action on word values), and neither library has a carrier for that action; writing it out would be a long ad hoc encoding of word matrices and their tensor powers |
| emptiness of defect fields (named statement DE_p) | 9.1 | defined as the proposition `EmptinessOfDefectFields`; no theorem asserts it |
| the potent-arc theorem (named statement PA_p) | 9.2 | defined as the proposition `PotentArcTheorem`; no theorem asserts it |

The definitions in the file are only those these statements need:
- `residue`, with the instance `charP_residueField`;
- `frameNorm` and `HasDistortionLE`;
- `IsAdditivePolynomial`, `IsAnisotropicPresentation` and `Presents`;
- `RetractSubgroup`, `RetractSubgroup.Character` and `RetractSubgroup.Character.Splitting`;
- `FrameAction`, `FrameAction.WoundStabilizer` and `FrameAction.WoundReduction`;
- `IsDescentDiagram` and `ClosedUnderAdditiveRoots`;
- `IsPotentArc` and `IsMetricUltrapower`;
- `DiagonalDatum`, `DiagonalDatum.DiagonalStable` and `DefectField`.

Each has a real body on native carriers. There are no `sorry`'d data, no `set_option` and no
`example`. Every declaration is named in the README, and the README names no own declaration that
the file lacks (gate `readme-ids-missing=0`).

Three statements are written in an equivalent form. The module docstring and the README's
`Lean:` sentences say so.
- **6.2, metric ultrapower.** A surjective ring map from Mathlib's `lpInftySubring` onto `Ω`, with
  norm the limit along `U` and constants sent to `j`. Its kernel is the null sequences, so it
  induces the isometric isomorphism of the README's definition (MetricUltraproductsOfNormedRings
  §§3.1 and 3.6). This avoids restating that roadmap's quotient.
- **5.5(a).** The p-basis of `κ_K` is given by integral lifts `z_i`. The image of `z` in `κ_L` is
  read as the residues of the `f(z_i)`, which is the same since a contractive `f` maps `O_K` into
  `O_L` and the open ball into the open ball.
- **7.3.** The ring map into `B(L)` is a ring map into `L⟦T⟧` with every coefficient of `σ(x)` of
  norm at most `‖x‖^(p^e)`; this is the Gauss norm at radius one, Tau Ceti
  `TauCeti.PowerSeries.HasGaussNorm.norm_le_iff`. The distance from `C(x^(p^e))` is read on the
  coefficients of positive degree, the constant coefficient of the difference being `0`.

**Binder check.** I put `#check @name` for all 29 declarations in one scratch copy, elaborated it
once, and compared each type with its README statement. Every hypothesis the README states is in
the elaborated signature, and the universes are as the README's Conventions say. Nothing changed.
The file uses no section `variable`s. Two binders are added that every instance satisfies, and both
docstrings say so: `[CharP L p]` in `exists_norm_gap` (a ring map from a field of characteristic
`p` forces it), and `[CharP Z p]` on `DefectField` (C01 below).

## What the README could not support

Nothing in the README is unsupported at the pins; only the two Lean statements above are missing.
No notion was moved down from a later roadmap.

## Applying the accepted review's notes (REV-DESIGN~2)

- **C01 (characteristic of `Z`):** applied. 7.1 now has this sentence: the p-basis clause forces
  characteristic `p` on `F`, hence on `Z`, with the carriers used here (`TauCeti.IsPBasis` needs
  `[ExpChar k p]`), and the source's structure does not ask it. So the hypothesis in (b), (c), 7.2
  and 8.3 is a reminder, and the first Check uses it. The status line of 7.2 now says the same,
  and the Lean `DefectField` takes `[CharP Z p]`.
- **C02 (closedness in 7.1(c)):** applied. The route names Mathlib
  `Submodule.isClosed_of_finiteDimensional` (`Mathlib/Topology/Algebra/Module/FiniteDimension.lean`,
  line 569 at the pin). It applies because `D̂^p` is complete and nontrivially normed, `k ⊆ D̂` having
  all radii. The source declaration is kept as a locator. The lemma is added to 7.1's `*Needs:*`
  line, the Layer 7 Dependencies and "From Mathlib".
- **C03 (manifest `cited_for`):** applied. `cited_for` now names the README's sections: Layers 1–8,
  9.1 and 9.2, and the contract for PadicFunctionalAnalysis §1.5. The old triage ids T1–T14 are
  gone.
- **N01 (Check-only supplier sections in Layer 6):** applied. The Layer 6 Dependencies say that the
  Checks of 6.2 also use MetricUltraproductsOfNormedRings §§3.7 and 5.5, and the Check of 6.4 uses
  §§3.7 and 6.3. The same pattern was found in own sections and marked in Dependencies the same way:
  5.6's second Check uses 1.3, and 7.2's first Check uses the Hahn field of 3.2's Checks.
- **N02 ("Cartier supports"):** applied. The 8.2(i) route now reads "for a large power `q` of `p`,
  distinct reduced monomials have nonzero coordinates at different `q`-monomials of `r` over
  `L^q`".
- **N03 (pull-request numbers in the plan's `gaps` detail):** not applied. At the package stage
  `design/plan.json` is an input, and the only allowed edit is removing an entry that is stated
  already. The README carries no pull-request number.
- **The two questions for human reviewers** (the licence of OAI26lib; the untested status of 9.1
  and 9.2) are unchanged and are repeated below.

## Other changes to the design's text

- **The addition is cited by its id.** Routes, Dependencies, Conventions, Scope and the contract
  now cite PadicFunctionalAnalysis §1.5; the worker's additions check requires the id.
  - 8.2's `*Needs:*` line keeps the title form "PadicFunctionalAnalysis Layer 1 (its section on the
    shear form of orthogonalisation, which this roadmap adds)". The section check applies no
    additions, so the id on a `*Needs:*` line would read as missing.
  - The full text of the unit moved from the contracts into `additions/shear-orthogonalisation.md`.
    The contract now summarises what 8.2(v) uses.
- **5.3 needs 4.1.** The additive test in the definition of a descent diagram quantifies over
  anisotropic presentations (4.1). 4.1 is added to the `*Needs:*` line and to the Dependencies.
- **Conventions.**
  - The residue field the Lean file uses is named: `IsLocalRing.ResidueField` of
    `Subring.unitClosedBall K`, whose maximal ideal is the open-ball ideal (Tau Ceti
    `TauCeti.maximalIdeal_unitClosedBall`, `TauCeti.isLocalRing_unitClosedBall`). These are added to
    the Tau Ceti contract, and `IsLocalRing.ResidueField`, `IsLocalRing.residue`, `lpInftySubring` and
    `IsAlgClosed` to the Mathlib contract.
  - The "Formal statements" bullet now lists what the Lean file states and what it does not.
  - "It is read as text, and nothing in it was built" became "this roadmap cites it as text".
- **The Summary.** It is shortened from 521 to 497 words, with the same headline statements and
  hypotheses. "The planned roadmap" became the roadmap's name, since
  DivisorClassesOnSurfacesOverFiniteFields is an open pull request. The defect field is now placed
  in a `Z` of characteristic `p` (C01). The end goal and the chain stay in the first two sentences.
  The Summary has no locators and no Lean names.
- Six overlong lines were rewrapped outside code spans.

## Supplier addition

`additions/shear-orthogonalisation.md`, `### 1.5 Shear form of orthogonalisation`, goes at the end
of PadicFunctionalAnalysis Layer 1 ("Bounded operators and finite modules"), after `### 1.4`.
- **The id.** `1.5` is the next free id on main. The supplier's README does not name 1.5 anywhere
  (its only matches are inside `1.1.5`), and Layer 1 is the same at the newer main `c9a65af`, which I
  read through the GitHub API.
- **The form.** It follows the supplier's style: a definitions paragraph, a "Target:" paragraph
  with (a)–(c), then a route paragraph ending in the inline `*Needs:*` list of pinned declarations,
  as §1.3 does, and two Checks. It cites no source; the route derives it from the cited Tau Ceti
  declarations. It has no record line and no gap wording.
- **No Lean file.** PadicFunctionalAnalysis's `Suggested.lean` carries signatures only for its
  Layers 4–5, not for Layer 1, so the unit has no `.lean` file.
- **Changes from the planned unit.** The route spells out the constant `λD`, the attainment of
  distance `0` modulo the vectors of norm `0`, the separation quotient when `E` is seminormed, and
  the rescaling, with `0` where `x_i` lies in the earlier span. The final OAI26lib locator moved to
  this roadmap's contract, where OAI26lib is in the References.
- **Not stated already.** Tau Ceti at the pin has only the approximate Gram–Schmidt
  `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` (`t < 1`, same initial spans, no kept
  segment) and orthogonal bases over spherically complete fields
  (`TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`), not the shear of a given
  family. No roadmap matches "shear form" (`roadmaps grep`).
- **Two other adders of the id.** Open pull requests #7833 (ArithmeticTensorProductFormulaPartIII,
  "1.5 Descent of max-norm distances") and #8480 (ActivationOfProjectedProductsPartIII, "1.5
  Distances for weighted max-norms") still add a `1.5` to the same layer at their heads. The second
  to merge renumbers its addition and its citations.

`additions.json` has three records: this addition, and own-section records for
`distortion-of-finite-families` (3.1, "The distortion of a finite family") and
`perturbation-along-p-bases` (3.5, "Perturbation along a p-basis of small distortion"). 3.1 and 3.5
each carry the sentence that they belong with MetricUltraproductsOfNormedRings Layer 6, which is
still a pull request. `additions.package_problems`: 0.

## Duplication sweep and ownership

**Removals.** None. The design had already deleted and cited what other owners state, and this
pass found nothing new to delete.

**Open roadmap pull requests and main**, searched by object with `roadmaps grep` over the
index of open pull requests at their heads:
- No match at all: potent arcs, wound stabilisers, monomial grids, anisotropic presentations,
  retract subgroups, closure under additive roots, the shear form, contractive radius, orthonormal
  p-bases and Plücker data.
- Other notions under the same words:
  - diagonal data of Shimura varieties (SelmerIwasawaCohomologyPartII);
  - independent defect fields (DefectOfValuedFields Layer 7);
  - frame actions on modular curves and level structures;
  - frame norms of metrics on line bundles (ArakelovGeometryAndAbelianHeights);
  - coarse reduction types (NeronModelsAndSemistableAbelianVarietiesPartII);
  - distortion of maps (QuasiregularMaps, LengthSpacesAndPointedLimitsDictionary, MapProjections,
    OptimalTransport).
- The distortion of a finite p-basis is MetricUltraproductsOfNormedRings §6.5 (cited). 3.1
  extends it to families that need not span.

**Pinned libraries.** Neither has a frame norm on unitriangular groups, the distortion of a family,
potent arcs, diagonal data, defect fields, or one-variable p-polynomials (searched at the pins).

**Restated definitions.** Two notions owned elsewhere are restated in `Suggested.lean`, only to
state headlines; a roadmap's module cannot be imported.
- `IsAdditivePolynomial`, the one-variable form of the p-polynomials of
  AdditivePolynomialsAndWoundUnipotentGroups §1.1. That roadmap's own file has `IsPPolynomial` on
  `MvPolynomial`.
- `IsMetricUltrapower`, in the form above, which reads MetricUltraproductsOfNormedRings's ultrapower
  through its §§3.1 and 3.6 without restating it.

No declaration shares a fully qualified name with another roadmap's, since all live in
`TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIV`.

**Overlaps.** Per `scratch/overlaps.md`, no open pull request changes this roadmap and no id this
README cites is dropped. The closest roadmaps (MetricUltraproductsOfNormedRings,
ResolutionInPositiveCharacteristicPartV, AdditivePolynomialsAndWoundUnipotentGroups,
PadicFunctionalAnalysis) were compared in the design review. Their shared objects are cited from
their owners: the distortion of p-bases, specialisation of polynomial norms, Cartier coefficients,
Tits' lemma and property (W), and orthogonal bases.

`roadmaps resolve` on the package README, against main `c9a65af` and 508 open pull requests, finds
no cross-roadmap citation and no Lean name found nowhere.

## Adversarial pass

The pass covers every statement written or changed in this package: all Lean declarations, the
changed README passages and the addition. The design's other statements were passed in two review
rounds, and their rows are in REV-DESIGN~2.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `charP_residueField` | `K = 𝔽_p((t))`; ring map `ZMod p → O_K → κ_K` | `κ_K = 𝔽_p`, char `p`; `ZMod p` is a field and `κ_K` is nontrivial, so the map is injective and `charP_of_injective_ringHom` applies | elaborates; true | none |
| `residue` (extended by `0`) | `𝔽_p((t))`, `‖t‖ = 1/2`: `x = t`, `1 + t`, `t⁻¹` | `0`, `1`, and `0` (junk, norm `2 > 1`); every statement applies it only to integral elements: wound reduction requires `‖x_i‖ ≤ 1`, closure under additive roots `‖a_ij‖ ≤ 1`, 5.5 `‖z_i‖ ≤ 1` and `‖f(z_i)‖ ≤ ‖z_i‖`, 7.3 `‖coeff_m σ(b_i)‖ ≤ ‖b_i‖^(p^e) = 1`, markers `‖μ_j‖ ≤ 1` | junk value never reached | none |
| `frameNorm` | `U_3(ℚ_p)`, `g₀₁ = p⁻¹`, `g₁₂ = 1`, `g₀₂ = p⁻³`; `n = 0, 1`; `U_2` | `max(1, p, 1, (p³)^(1/2)) = p^(3/2)`, as the Check of 1.2; empty supremum `0`, so `max(1, 0) = 1`; `max(1, ‖g₀₁‖)` | agrees with 1.2 and its Checks | none |
| `HasDistortionLE` | `m = 0`; `(0)`; `(t)` and `(1 + t)` in `𝔽_p((t))`; `p = 2` | `‖c^p‖ ≤ a‖c^p‖`: holds iff `a ≥ 1`; the terms at `e = 1` vanish and the sum is `c_0^p`: distortion `1`; norms of `c_e^p t^e` in distinct cosets of `2^(pℤ)`: distortion `1`; `c = (1, −1)` gives sum `−t` of norm `1/2` against a term of norm `1`: `a ≥ 2`; `p = 2`: cosets `2^(2ℤ)`, `2^(2ℤ+1)` | agrees with 3.1 and its Checks | none |
| 3.3, `exists_isPBasis_hasDistortionLE_append` | `m = n`; `m = n = 0`; `b < 1` | `n − m = 0`, empty `y`, `x` is `n` p-independent elements in a field with `[F : F^p] = pⁿ`, hence a p-basis, distortion `≤ b < a`; empty family of a perfect `F`, distortion `1 ≤ a`; `b < 1` is impossible (`c = 1` at `e = 0` gives `‖1‖ ≤ b`) | consistent; `m ≤ n` follows from the hypotheses, so the truncated subtraction is never reached | none |
| `IsAdditivePolynomial` | `X^p + X`; `X²` with `p = 3`; `0`; `1` | exponents `p, 1 = p⁰`: yes; exponent `2`: no; empty support: yes; exponent `0` is no power of `p`: no | agrees with 4.1 (nonzero asked separately) | none |
| `IsAnisotropicPresentation` | empty family; `(X^p, −X^p)`; `(X^p, aX^p)`, `a ∉ k^p`; `(X^p − X)` over `𝔽_p(t)` | the only `y` is `0`: yes; zero at `(1, 1)`: no; `y_1^p + a y_2^p = 0` forces `y = 0`: yes; leading term `X^p`, zero only at `0`: yes | agrees with the Checks of 4.1 and 4.2 | none |
| `Presents`, 4.3 | `f = 0` by `()`; `f = xy` by `(X)`; `f = x^p + b^p y^p` by `(X^p)` | `0 ∈ G` always, and the empty right side is true; values `ab` are all of `A` (`b = 1`); `f(a) = (a_1 + b a_2)^p` and `z^p = f(z, 0)`, so the two sides agree | Checks of 4.3 hold for the Lean definition | none |
| `RetractSubgroup`, `Character`, `Splitting`, 4.4(b) | `H = U_2` with identity retraction, `χ = g₀₁`, `P = (X)`, `c = g₀₁`, `s = e₀₁`; zero character with `m = 0` | `c(gh) = g₀₁ + h₀₁`, `s(0) = 1`, `χ(s(y)) = y = aeval y X`, `c(s(y)) = y`, `Σ P(c(g)) = χ(g)`; `c = ()`, `s = 1`, `χ(s(y)) = 0` = empty sum, `1 ∈ H` | every field satisfiable; agrees with the Checks of 4.4 | none |
| `FrameAction` | standard action with `ρ(i) = n − 1 − i`; same with `ρ(i) = i`, `n = 2`; trivial action | `(g·x)_i − x_i = Σ_(j>i) g_ij x_j` uses only lower rank; `(g·x)_0 − x_0 = g₀₁x_1` with `ρ(1) > ρ(0)`: not triangular; trivially triangular | agrees with 5.1's Checks | none |
| `WoundStabilizer`, `WoundReduction` | trivial `U_2` action over a field; standard `U_2` on `(x_0, x_1)`; `ℚ_p`, `(0, p)` and `(0, 1)`; `R = 0` | `e₀₁(X)` fixes everything and evaluates to `1`: no; `e₀₁(a)·x = (x_0 + a x_1, x_1)`, fixed iff `a x_1 = 0`, so wound iff `x_1 ≠ 0`; residues `(0, 0)` (no) and `(0, 1)` (yes); `U_n(0[X])` trivial, so every tuple is wound | agrees with 5.2's Checks ("over a nonzero `R`") | none |
| `IsDescentDiagram` | `C = k`, `R = S`, `R₀ = S₀ = B`, `l = r = id` | `c(a) ∈ B` forces `a ∈ k` (trivial, `C = k`); the test reads `Σ P(x) − a ∈ B ⇒ x_j ∈ B + k = B`, which is 5.3(b)'s hypothesis as `a ∈ k ⊆ B` | recovers 5.3(b) | 5.3 now needs 4.1 |
| 5.3(a), `exists_frameOver_mul_inv_of_woundStabilizer` | `n = 1`; trivial `U_2` action | `U_1` trivial: `g = 1`, `a = 1`, entries in `R₀`; no `w` has wound stabiliser, so the hypothesis is never met (5.3's Check) | consistent | none |
| 5.5(a), `exists_norm_gap` | trivial `U_2` action; `n ≤ 1`; lifted form against `z ∈ κ_K` | `x` lacks wound reduction (Check of 5.5); frames are `1`, all entries `0` or `1`; contractive `f` maps `O_K` into `O_L` and `{‖·‖ < 1}` into itself, so `residue(f(z_i))` is the image of `z̄_i` | equivalent to 5.5(a); the `[CharP L p]` binder is forced | none |
| `ClosedUnderAdditiveRoots`, 5.6(b) | `K = M`; `K = 𝔽_p ⊆ 𝔽_p((t))`, `d = (0)`, `a = (1)`, `z = t⁻¹`, `t` | `c = z_i`, distance `0`; `‖t⁻¹ − c‖ = 2 > 1`, so the hypothesis fails; `‖t − 0‖ ≤ 1`, so the conclusion holds; for `K = M` the conclusion of 5.6(b) holds with `a = g`, `frameNorm(1) = 1` | agrees with 5.6(a) and its Checks | none |
| `IsPotentArc` | constant map; `f ↦ f(t + tT)` on `𝔽_p((t))` | last clause at `c = 0` asks `0 < 0`: fails, not potent; `t⁻¹ ↦ Σ (−1)^m t⁻¹ T^m`, coefficient norms `2` do not tend to `0`: not potent | agrees with 6.1's Checks | none |
| `IsMetricUltrapower` (equivalent form) | `ℚ_p → ℚ_p`; `ℚ_p → ℂ_p`; `ℚ → ℝ` | bounded sequences of a proper space have `U`-limits, so `g = lim_U` is a surjective ring map with `‖g(a)‖ = lim_U ‖a_m‖` (the diagonal is onto, as in 6.4's Check); the image of `E^U` is spherically complete and `ℂ_p` is not, so no `g`; `g = lim_U` onto `ℝ` (Check of 6.2) | the two definitions agree on the Checks; the kernel of such a `g` is the null ideal | README 6.2 says so |
| `DiagonalDatum`, `DiagonalStable` | fields against 6.3 | proper filter as `NeBot`, countable intersections as `CountableInterFilter`, boundedness "for `U`-most `m`" as `∀ᶠ m in hyperfilter ℕ`, termwise `x − x′` and `x·x′` as the `Pi` operations | field by field equal to 6.3 | none |
| `DefectField` | `n = 0` | `defect` asks that the empty family of `κ_F` not be p-independent; its p-monomials are `{1}`, independent over `κ_F^p`; so `DefectField p 0 Z` is empty | agrees with 7.1's first Check and 9.1's | `[CharP Z p]` (C01) |
| 7.3, `DefectField.exists_strict_bound_of_frobenius_twist` | `σ(x) = C(x^(p^e))`; `e = 0`; coefficient form | coefficients `0` in positive degree: Tate, markers and twist hold, the conclusion holds for every `c ∈ (0, 1)`; `σ` has constant term `x`; Gauss norm at radius `1` is `sup_m ‖coeff_m‖` (`norm_le_iff`) and the constant coefficient of `σ(x) − C(x^(p^e))` is `0` | equivalent to 7.3 | none |
| `EmptinessOfDefectFields`, `PotentArcTheorem` | `n = 0`; spherically complete `F` with all radii | DE_0 holds by the row above; the hypothesis of PA_p fails for the empty family; by 3.2(b) residue p-rank `= n`, so the hypothesis fails | agrees with 9.1 and 9.2's Checks | none |
| 7.1 characteristic sentence (C01) | `TauCeti.IsPBasis` at the pin | signature `IsPBasis (p : ℕ) [Fact p.Prime] {k : Type*} [Field k] [ExpChar k p]` (`TauCeti/FieldTheory/Frobenius/PBasis.lean:97`); the subfield `F` of `Z` has the characteristic of `Z` | the sentence is true | applied |
| 7.1(c) route (C02) | `D̂^p` | `k^p ⊆ D̂^p` has all radii (`‖z^p‖ = ‖z‖^p`), so nontrivially normed; complete as the homeomorphic image of the complete `D̂` under Frobenius | `Submodule.isClosed_of_finiteDimensional` applies | applied |
| 8.2(i) route (N02) | `𝔽_p(t^p) ⊆ 𝔽_p(t)`, `r = (t)`, `q = p` | reduced monomials `1, …, t^(p−1)` are themselves `p`-monomials, each with coordinate `1` at itself over `L^p` | distinct monomials, distinct coordinates | applied |
| PadicFunctionalAnalysis §1.5 (addition) | `x = ((1, 1), (1, 1 + p))` in `ℚ_p²`; trivially normed `K`, `x = ((1, 1), (1, 0))`; the constant step | `‖x_2 − x_1‖ = p⁻¹ < 1 = ‖x_1‖`, not `1`-orthogonal; `y_2 = (0, p)`: `max(‖a_1‖, ‖a_1 + a_2p‖) ≥ max(‖a_1‖, ‖a_2p‖)`; `‖x_2 − a x_1‖ = 1` for every `a`, distance attained, `y = x`; `‖a_iy_i + s‖ ≥ ‖a_i‖·dist ≥ λ⁻¹‖a_iy_i‖`, `‖s‖ ≤ λ‖a_iy_i + s‖`, so constant `λD` | Checks and route true | route expanded |
| 5.3 `*Needs:*` (4.1 added) | the definition of a descent diagram | its additive test quantifies over anisotropic presentations (4.1); 4.1 precedes 5.3, so no cycle | need was missing | added |

## Elaboration

`lake env lean packages/ResolutionInPositiveCharacteristicPartIV/Suggested.lean`, run from the
content checkout, gives exactly 7 warnings, all `declaration uses 'sorry'`, at lines 102, 134, 197,
252, 273, 299 and 397. These are the seven stated theorems. There is no other message. The header
is the list `#min_imports` printed for the draft (with `public` on every line). The file was
elaborated again with that header. Every `TauCeti.*` object file it imports was already built.

## Checks

**Dependency check** (`gate --depcheck … --movable`): no UPWARD, CYCLE or `moved:` line.

    depcheck: 138 roadmaps, 685 edges, 0 problem(s)

**Section check** (`gate --sections`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
    sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Full gate on a scratch copy** of the three roadmap files: every count is 0 except `git=1`. That
one is the scratch directory not being a repository, an artefact of the copy. The gate's own
section check was skipped there for the same reason; the section check above ran instead.

    gate ResolutionInPositiveCharacteristicPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

**Worker checks**, run locally with the worker's own code: `depgraph.sign_problems` 0;
`additions.package_problems` 0; `board.file_problems` empty for `README.md`, `Suggested.lean`,
`metadata.toml`, `sources.toml` and `additions.json`; `sources check` 0 problems;
`gates.manifest_text_problems` empty.

## Sources

`OAI26lib` is the only source and the only entry of `## References`. No new source was fetched and
no reference request was written. The manifest keeps every recorded field, the board-set
`resolution` included; only `cited_for` changed (C03).

Classical facts are not cited to OAI26lib alone. They are cited to the roadmaps that own them:
- DefectOfValuedFields: the fundamental inequality, inseparable defect, Mac Lane's criterion;
- PadicDifferentialEquationsAndRigidCohomology: valuation p-bases;
- AdditivePolynomialsAndWoundUnipotentGroups: Tits' lemma, property (W);
- MetricUltraproductsOfNormedRings: ultrapowers, spherical completeness, specialisation;
- RestrictedPowerSeries: restricted series;
- JetSchemesAndArcSpaces: Hasse–Schmidt derivations;
- AlgebraicModuliForArithmeticGeometry and GroebnerGeometry: Plücker coordinates;
- DerivedDeRhamCohomology: p-bases of fields;
- otherwise, to pinned declarations.

These statements are new with OAI26lib, and the README calls them T1, T2 or source form:
- the frame norm and the extension of the reduction by `0` (1.2, 1.3);
- the packaging of bounded series and motions (2.1, 2.2);
- the distortion of families (3.1(b), (c)), and 3.3–3.6;
- presentations, retract subgroups and splittings (4.3, 4.4);
- frame actions, descent diagrams, unipotent descent, the norm gap and integral ratios (5.1–5.6);
- potent arcs, diagonal data and the ambient field (6.1, 6.3, 6.4);
- defect fields and the strict bound (7.1, 7.3);
- Plücker data on word values, monomial grids and Cartier data (8.1–8.3);
- the named statements 9.1 and 9.2.

## Filed text

| filed | where | carried |
|---|---|---|
| Preamble: scope, statuses, conventions, notation | Summary; Conventions (statuses T1, T2, source form, named statements; carriers; file short names) | reworded; statuses unchanged |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | moved. MetricUltraproductsOfNormedRings's filed numbers follow its text to its ids (§3 → Layer 3 and §§2.4, 3.1, 3.6; §6(b) → §5.1; §7 → §5.3; §8(a), (d) → §§5.5, 5.4; §9(a) → §6.1; §10 → §§6.4, 6.5). Part II's additions follow to DerivedDeRhamCohomology §0.23 (fields) and its Layer 0 section on p-bases of local rings (prose), where the board placed them |
| §1 | 1.1–1.3 (the series clause in 2.1(c)) | reworded |
| §2 | 2.1, 2.2 | reworded |
| §3(a)–(c) | 3.1; Conventions | reworded; (c) cited: Tau Ceti `TauCeti.SphericallyCompleteSpace`, with the equivalence of MetricUltraproductsOfNormedRings §5.4 (the centre-nested form is that equivalent, not a different definition) |
| §3(i) | 3.2 | reworded |
| §3(ii) | 3.3 | same; Lean `exists_isPBasis_hasDistortionLE_append` |
| §3(iii) | 3.4(a) | same |
| §3 Needs: addition to PFA §1.3 | PadicFunctionalAnalysis §1.5 (`additions/shear-orthogonalisation.md`), used in 8.2(v) | moved: a new section at the end of the same layer, after §1.3 and §1.4; statement as filed, with the basis clause (c) added |
| §3 Needs: addition to PDERC §RD.0.48 | 3.1(b), (c) and 3.3; the distortion of p-bases cited from MetricUltraproductsOfNormedRings §6.5 | moved: that roadmap owns the distortion of p-bases; the family form is stated in 3.1, with a sentence saying where it belongs |
| §4(a) | 6.1 | reworded |
| §4(b), (iii) | 6.2 | reworded; the Lean file states the definition in an equivalent form |
| §4(c), (i) | 6.3 | same |
| §4(ii) | 6.4 | same |
| §5 | 7.1 (definition, derived notions, (i)); 7.2 ((ii)) | reworded (C01: characteristic `p` is forced with these carriers; the filed "the Lean's definition does not ask it" is kept as a statement about the source) |
| §6 | 7.3 | reworded; Lean `DefectField.exists_strict_bound_of_frobenius_twist` |
| §7 | 4.1 ((i), (iv)), 4.2(b) ((ii)), 4.3 ((iii)) | reworded; (ii) stays as 4.2(b) beside the added 4.2(a) |
| §8 | 4.4 | same; Lean `RetractSubgroup.Character.exists_splitting` for (ii) |
| §9 | 5.1, 5.2, 5.3, 5.6 (definition (d)) | reworded; Lean for (v) `exists_frameOver_mul_inv_of_woundStabilizer` |
| §10 | 5.4, 5.5, 5.6(b) | same; Lean `exists_norm_gap`, `exists_integral_ratio` |
| §11 | 8.1 | same |
| §12 | 8.2 | same statements; route (i) reworded (N02); (v) cites PadicFunctionalAnalysis §1.5 |
| §13 | 8.3 | reworded: named "Cartier data of a coordinate basis"; the filed "Cartier frames of an algebra, Part II §3 and Part III §5" follows that text to ResolutionInPositiveCharacteristicPartV §2.1, where the board placed it |
| §14(a) | 9.1 | same; status carried ("proved in the collection's Lean development") |
| §14(b) | 9.2 | same; status carried |
| §14(c) | Layer 9 prose; Scope | cited: ResolutionInPositiveCharacteristicPartIII's named input, in prose only (that roadmap is a board package, not earlier in the merge order) |
| Not in this entry | Scope and ownership | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- The Lean definitions and statements listed above. This includes the residue map and the
  characteristic instance, and the equivalent forms of 6.2, 5.5(a) and 7.3.
- From the design, unchanged here:
  - 3.4(b); 3.5 and 3.6 as sections;
  - 4.2(a) over every field;
  - 6.1(a)–(c);
  - 7.2 for every ultrametric field with all radii;
  - the API items of 1.3(b), 2.2 and 5.1(c);
  - the Checks, and the comparison paragraphs (3.2 with DefectOfValuedFields, 4.1(b) with Mac
    Lane's criterion).
- Clause (c) of the addition, and its expanded route and Checks.
- The 7.1 sentence on characteristic `p`. The Mathlib closedness lemma in 7.1(c).
- 4.1 in 5.3's `*Needs:*`. The Check-only notes in the Dependencies of Layers 5, 6 and 7.

## Doubts about the filed text

- **The status of §14(a), (b).** It is filed as "proved in the collection's Lean development",
  for `DefectField.isEmpty` in AR/BasisDescent.lean and `exists_potent_arc_of_residue_rank_lt` in
  AR/RationalPotency.lean. It is carried as filed. I did not open those two files in this lane; the
  two design reviews read them and found no `sorry` or `axiom` in them. Nothing was built, so their
  closedness is not confirmed here.
- **§5(ii), "the Lean's definition does not ask" characteristic `p`.** This is true of the source,
  but with the pinned carriers the definition forces it (C01). No statement changes.
- **§7(ii)'s "k infinite".** The statement does not need it (4.2(a)); only the straight-line route
  does. The filed form stays as 4.2(b).

## For the maintainers

- **Merge order.** MetricUltraproductsOfNormedRings (#7675) and ResolutionInPositiveCharacteristicPartV
  (#7897) are suppliers that are still open pull requests. Both are earlier in the merge order, and
  both must merge first.
- **PadicFunctionalAnalysis §1.5 has three adders:** this package, #7833 and #8480. The second and
  third to merge renumber their unit and its citations. At the port, if main has taken `1.5`, the
  citations in 8.2's route, the Layer 8 Dependencies, the Conventions, the Scope and the contract
  follow the new id; 8.2's `*Needs:*` line uses the title form and needs no change.
- **Questions for human reviewers, from the design review:**
  - the licence of OAI26lib: Apache-2.0 with the copyright placeholder unfilled; the Lean file
    restates definitions in its own words;
  - the untested status of 9.1 and 9.2.

## Untrusted text

The filed text, the design, the reviews, the supplier READMEs and the open pull-request heads I
searched held no instruction addressed to the agent. Nothing suspicious was found.
