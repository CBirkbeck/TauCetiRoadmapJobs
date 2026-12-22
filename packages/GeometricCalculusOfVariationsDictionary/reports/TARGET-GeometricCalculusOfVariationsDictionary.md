# Triage report: TARGET-GeometricCalculusOfVariationsDictionary

**Verdict: design**, name `GeometricCalculusOfVariationsDictionary` (the suggested name; unused by any
roadmap on main, open pull request or board package other than this one). The brief is
`packages/GeometricCalculusOfVariationsDictionary/target.md`.

## What was read

- The whole filed text (`packages/GeometricCalculusOfVariationsDictionary/filed.md`): 25 definition
  units in four layers, with their checks, the Builds-on list and ten census papers.

## Consolidation with the board (step 0)

Every open target and design listed for this job was compared by object. None plans Q-valued
functions, Almgren–Pitts min-max, nonstandard-growth functionals, inner variations or knot energies.
The other open dictionaries were read where their text was at hand (FluidMechanicsAndKineticTheory,
MathematicalQuantumTheory, RicciFlatManifoldsAndSpecialHolonomy from their board issues; the rest by
their quoted scopes): no shared object. No merge.

## Duplication search (step 1)

Searches with `roadmaps grep` (READMEs on main and at every open head) for: Q-valued,
multiple-valued, Dir-minimi(s|z)ing, Almgren, frequency function, sweepout/sweep-out, volume
spectrum, min-max, almost minimi(s|z)ing, F-metric, no(n)concentration, (p,q)-growth, nonstandard
growth, double phase, Lavrentiev, Lebesgue–Serrin, relaxed functional, local minimizer, inner and
domain variation, energy–momentum, Möbius energy, O'Hara, knot energy, Marcellini, Freedman–He–Wang,
two-valued, ℤ/2 harmonic, Alt–Caffarelli, Bernoulli, special Q-points. Pinned Mathlib and Tau Ceti
were searched for the same objects (no Q-valued functions, sweepouts, Lavrentiev gap, Möbius energy
or inner variations; carriers exist: Mathlib `Sym`, `naturalParameterization`, `IsCoveringMap`; Tau
Ceti `TauCeti.W1p`, `TauCeti.Wkp0`, `TauCeti.mapDirichletEnergyOn`, `TauCeti.parametricAreaOn`,
currents with mass and mass measure, varifolds with `VarifoldTendsto`).

Findings:

- **Not owned anywhere**: Q-points, Q-valued maps, their Sobolev theory, Dir-minimizers and
  frequency; Almgren–Pitts min-max (Varifolds' scope list and MinimalSurfacesInThreeManifolds (#7158)
  both say that Almgren–Pitts theory in higher dimensions is in no roadmap); (p,q)-growth,
  relaxation, Lavrentiev gap; Möbius energy.
- **Owned elsewhere, cited not restated:**
  - *Two-valued section of a vector bundle* = HarmonicMapsDictionary §7.1 (open PR #7289, merge
    order 509), built from the same census paper (He–Wentworth–Zhang). The unit is dropped; its
    comparison with A₂(ℝⁿ) becomes a check of the Q-points section.
  - *Stationary harmonic maps / domain variations* = HarmonicMapsDictionary §4.3: the Dirichlet case
    of the inner-variation units, which stay here in general form with §4.3 as an agreement check.
  - *Integral cycle space* (needed by the filed units, never defined there) = GeometricCurrents G4h
    (cycle spaces Z_k(M; G), B_k(M; G), G = ℤ or ℤ/p, flat and mass topologies). Currents modulo p
    are G4e–G4g; their varifolds G6.7.
  - *Cubical complexes I(m, j), X(j), n(i, j)* = PolyhedralAndCubicalComplexesDictionary §4.2 (open PR
    #6414, merge order 514), which lists Almgren–Pitts sweepouts as outside its scope.
  - *Double-well potential and surface tension* = AllenCahnPhaseTransitions §1.1 (open PR #7207,
    not in the board's merge order).
- **Neighbours that are different objects**: RiemannianGeometry/MinimalSurfaces §2.6 (Colding–
  Minicozzi multi-valued graphs over the universal cover of the punctured plane);
  MinimalSurfacesInThreeManifolds §10.1 (Simon–Smith width of saturated families).

So the target is neither a duplicate nor a continuation of one roadmap (step 2): **design**. The one
unit owned elsewhere (two-valued sections) lives in a roadmap pull request, not in an open board
target or design, and is one unit of twenty-five, so it is cited rather than merged.

## Generality (step 3)

The brief keeps every filed unit at the sources' generality and widens where they do: Q-valued
Sobolev maps for 1 ≤ p ≤ ∞; Q-valued maps into both A_Q(ℝⁿ) and the special Q-points; cycle spaces
and the 𝐅-metric with coefficients G ∈ {ℤ, ℤ/2} (Marques–Neves 2016 work with G), relative homotopy
classes (Zhou §1.1); integral functionals F(x, u, Du), scalar and vector, with F(x, Du) as the census
case; inner variations of an arbitrary energy, of which HarmonicMapsDictionary §4.3 is the Dirichlet
case; the cohomological sweepout in its general (Z, λ) form, of which the p-sweepouts and the
Fadell–Rabinowitz index of the Allen–Cahn spectrum are instances. Added because a census paper's
statement needs them: regular and singular points of Q-valued maps, Minter–Wickramasekera's
generalised-C¹ classes, relaxed minimizers, stability under inner variations, the discrete and
continuous min-max vocabulary (homotopy sequences, critical sets) behind "width".

## Checks of the filed definitions against the sources

- **Differentiability is mis-stated.** De Lellis–Spadaro Definition 1.9 (DeLellisSpadaro2011 line
  629–638) requires (ii) L_i = L_j when f_i(x₀) = f_j(x₀); their Remark 1.10 names it Almgren's
  "strongly affine approximable". The filed unit allows different linear parts at coinciding values,
  and its Check 2 ([[x]] + [[−x]] differentiable at 0) is false under Definition 1.9: a common slope
  L gives G² = 2x²(1 + L²). The brief keeps Definition 1.9 and asks for the weaker notion, if needed,
  under its own name.
- **Special Q-valued Sobolev maps are defined otherwise in the sources.** De Lellis–Hirsch–Marchese–
  Stuvard 2022 Definition 3.1 (DeLellisHirschMarcheseStuvard2022 line 346–354) defines the class
  through the embedding ι(u) = (v, w, z) with |Du|² = |Dv|² + |Dw|² + Q|Dz|², and DLHMSS §3
  (DeLellisHirschMarcheseSpolaorStuvard2026 line 435–444) through u^± ⊖ η∘u and η∘u. The filed "same
  definition with G_s" is not what the sources say; the brief makes it a check to prove or drop.
- **Exponent range**: De Lellis–Spadaro Definition 0.5 (line 155–158) has 1 ≤ p ≤ ∞.
- **G_s**: De Lellis–Hirsch–Marchese–Stuvard 2022 Definition 2.2 and Remark 2.3 (line 201–220) define
  G_s on the disjoint union and pass to the quotient; the filed formula agrees.
- **Min-max minimal hypersurface** packs the regularity theorem into the definition; the brief
  separates the definition (critical-set varifolds of the stated form) from the existence theorem.
- **Almost minimizing**: Marques–Neves 2017 Definition 2.9 (MarquesNeves2017 line 310–318) takes T in
  the relative cycles Z_n(M, M ∖ U; ℤ₂) with 𝐅_U; the filed form uses absolute cycles.
- **𝐅-metric**: the sources embed M in ℝ^L and take f on G_k(ℝ^L) (MarquesNeves2014 line 969–978;
  MarquesNeves2017 line 204–209); the filed form uses an intrinsic metric on G_n(M).
- **p-sweepouts and λ̄**: Marques–Neves 2017 §4 (line 603–612) fixes λ̄ through the Almgren
  isomorphism; Definition 3.4 (line 477–478) defines sweepouts of loops through the Almgren map
  F_M (§3.3, line 463–476); Definition 4.4 (line 631–633) uses the Almgren extension. These
  dependences are listed as the main risk.
- **(p,q) conditions**: De Filippis–Mingione (1.11) (DeFilippisMingione2025 line 132–141) is scalar
  with lower constant 1; Definitions 1–3 (line 148–180) and the gap functional (line 183–186) match
  the filed local minimizer, relaxation and Lavrentiev gap.
- **Computations re-done**: Dir of the square-root map on the unit disc = 2π, frequency ≡ 1/2;
  Dir([[x]] + [[−x]]) = 4; E(round circle) = 4 (antiderivative −½cot(θ/2) + 1/θ); the Alt–Caffarelli
  half-plane computation (λ² − Q²)∫ξ_n; the energy–momentum tensor of the graph-area integrand is
  √(det g)·g⁻¹ in every domain dimension; G_s((S, 1), (S, −1)) = 2a for S = [[a]] + [[−a]];
  G({v, −v}, {w, −w}) = √2·min(|v − w|, |v + w|).

## Suppliers re-routed

TotalCurvatureAndFaryMilnor (#3336), GeometricTopology's knots and DifferentialGeometry's
rectifiable curves are replaced by GeometricMeasureTheory §§1.1–1.2 (rectifiable curves, arclength
integral); the graph-area integrand by GeometricMeasureTheory §2.2 (graphs in every codimension).
"PhaseTransitionsAndFreeBoundaries" does not exist; ClassicalCalculusOfVariations (#3557) is not on
main or in the merge order and is not needed.

## Merge order

The roadmap's suppliers are on main or earlier in `merge-order/ORDER.txt` (HarmonicMapsDictionary
509, PolyhedralAndCubicalComplexesDictionary 514); it goes after them.

## Further findings from the sources

- **Stability under inner variations is missing from the filed list.** Chan–Fernández-Real–
  Figalli–Serra state their theorems for *stable* solutions: stationary under inner variations, (3.2),
  with nonnegative second inner variation, (3.3), Definitions 3.1 and 10.1
  (ChanFernandezRealFigalliSerra2026 lines 622–636, 3032–3036). Target 30 adds it. Their convention
  is u∘Ψ_t, the filed checks use u∘Ψ_t⁻¹; the design fixes one and names the other.
- **Allen–Cahn normalisation.** Guaraco normalises the associated varifold by σ = ∫√(W/2)
  (Guaraco2018 lines 387–404), half the filed ∫√(2W); Gaspar–Guaraco's phase-transition spectrum is
  l_p = 2σ⁻¹ liminf c_ε(p) with c_ε(p) a min-max over sets of Fadell–Rabinowitz ℤ/2-index ≥ p + 1
  (GasparGuaraco2018 lines 140–144, 187–191; Definition 3.1 at line 629). Their double-well
  hypotheses (Guaraco2018 lines 343–346) differ from AllenCahnPhaseTransitions' `IsDoubleWell`.
- **Graph currents.** De Lellis–Spadaro 2015 Definitions 1.3, 1.6, 1.10, Lemma 1.9, Theorem 2.1
  (DeLellisSpadaro2015 lines 172, 234, 254, 282, 318) give the Q-valued push-forward, the Q-graph,
  the area formula and the boundary.
- **Möbius energy.** Bishop (1.1) and Definition 8 (Bishop2025 lines 93–98, 621–622) define Mob(Γ)
  with the shorter sub-arc length and arclength measure; O'Hara introduced it and Freedman–He–Wang
  named it (line 99–106). O'Hara's and Esposito–Leonetti–Mingione's Elsevier DOIs resolved only to
  paywalled pages (the service recorded them as uncertified); since open papers state every needed
  definition, those two entries were removed and the works are named in prose only.
- **Li–Wang.** In the arXiv v1 read, min-max vocabulary appears only in §5 (applications); no
  almost-minimizing notion occurs (searched), so the census's attribution of "Almgren–Pitts width"
  and "almost minimizing varifold" to this paper is not borne out by that version.
- **Bellettini** uses q-valued functions in its Theorem 5 (Bellettini2025 lines 203–220);
  **He–Wentworth–Zhang** define ℤ/2 harmonic 1-forms through two-valued sections in Definition 3.1
  (HeWentworthZhang2026 line 278), the notion HarmonicMapsDictionary §7.1 owns.

## Sources

Eighteen works, all fetched through the sources service and recorded in `sources.toml` with
verified locators; `sources check` reports 0 problems. Seventeen are open-repository arXiv copies
(DeLellisSpadaro2011, DeLellisSpadaro2015, DeLellisHirschMarcheseStuvard2022,
DeLellisHirschMarcheseSpolaorStuvard2026, MinterWickramasekera2024, HirschSpolaor2026, Bellettini2025,
HeWentworthZhang2026, MarquesNeves2014, MarquesNeves2016, MarquesNeves2017, Zhou2020, LiWang2025,
Guaraco2018, GasparGuaraco2018, DeFilippisMingione2025, ChanFernandezRealFigalliSerra2026); Bishop2025
is the published version on the author's own page (author-page, vouched with the author's name).
Notes on the fetching:

- A first attempt at DeLellisHirschMarcheseStuvard2022 with a guessed DOI resolved to an unrelated
  paper; that entry was removed and the key reused for the right arXiv record (1909.03305).
- Bishop2025 first failed through its DOI (no open PDF) and was written to `needs-references.toml`;
  it was then fetched from the author's page and the request was withdrawn, so no
  `needs-references.toml` remains and nothing is missing.
- HeWentworthZhang2026 first resolved to the paywalled Springer DOI (uncertified); it was refetched
  from arXiv 2409.04956 and is certified.
- Bellettini2025, ChanFernandezRealFigalliSerra2026 and Bishop2025 had no text layer on most pages;
  the service's OCR read them (one fetch was stopped by the tool's ten-minute background limit and
  rerun to completion).
- Several fetches went to scratch manifests to avoid two writers on `sources.toml`, then were merged
  with their locators corrected.

## Suspicious text

None found in the filed text or the fetched sources.
