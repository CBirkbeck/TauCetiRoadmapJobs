# TARGET-EinsteinEvolutionAndBlackHolesDictionary — triage report

**Verdict: design.** The new roadmap is `EinsteinEvolutionAndBlackHolesDictionary`, with no base
and no owner. The brief is `packages/EinsteinEvolutionAndBlackHolesDictionary/target.md`, and the
sources are in `packages/EinsteinEvolutionAndBlackHolesDictionary/sources.toml`. The manifest
passes `sources check` with 0 problems. No `needs-references.toml` was written, because every
work the brief relies on was read from arXiv.

## 1. What was searched

### The filing
The brief truncates the filed text, so the full statement was read from board issue #34607 with
`gh issue view`: 15 definitions in nine layers, nine papers, and a checker's note on the Kerr unit.

### Consolidation with open targets and designs
- The sibling target issues #34608 (DonaldsonThomas), #34609 (HarmonicMaps), #34610 (Hyperkähler)
  and #34611 (TriangulatedGeneration) were read in full.
- DESIGN-MotivicHomotopyAndCobordismDictionary was also checked.
- Only #34610 touches gravity, and it covers Riemannian gravitational instantons only. There is
  no Lorentzian notion in common, so nothing is merged.

### Roadmaps on main and in open pull requests
`roadmaps list` was run (308 lines). `roadmaps grep` was then run, without `-E`, on these topics:
- the Klein–Gordon equation;
- Maxwell;
- the Einstein–scalar system;
- spherical symmetry, area radius and Hawking mass;
- double null;
- Reissner–Nordström, tortoise coordinates, Kerr, Boyer–Lindquist, Kerr-star and boosts;
- maximal and globally hyperbolic developments;
- null infinity and conformal completions;
- radiation fields;
- black-hole regions and event horizons;
- naked singularities;
- weak null singularities.

Every `main:` hit was read. The roadmaps that the hits pointed to were then read section by section:
- LorentzianGeometry;
- SemiRiemannianFoundations;
- EinsteinConstraintEquations (formerly pull request 5649, now on main);
- WaveEquationsOnLorentzianManifolds;
- LocalVariationalFieldTheory §6.1;
- CompressibleEulerEquations §8.1–§8.2;
- CompressibleEulerEquationsPartII §3.3.

### Open pull requests
- The roadmaps in #4384 (HorizonThermodynamicsAndUnruh), #6394 (CosmologyFLRW), #2948
  (SelfGravitatingSphericalEquilibria) and #2953 (GravitationalLensing) were read from their
  pull-request copies.
- #5417 (a meta change marking core roadmaps) touches the LorentzianGeometry and
  SemiRiemannianFoundations READMEs. Its copies were diffed against main, and only the header
  line differs, so every cited section is the same as on main.

### Pinned libraries
- **Tau Ceti:** searched under its `Geometry/Manifold/Lorentzian`, `NondegenerateMetric` and
  `LinearAlgebra/BilinearForm/Lorentzian` directories, for Lorentzian metrics, time orientation,
  causal relations, Cauchy surfaces, extensions, warped products, Ricci tensors, Kerr and
  Reissner–Nordström.
- **Mathlib:** searched for the same notions.

## 2. What was found

### Already owned (cited, not restated)
| Notion | Owner on main |
|---|---|
| Klein–Gordon operator `□_g + V`, `V = m²`, real or complex | WaveEquationsOnLorentzianManifolds §1.3; Cauchy data in its Conventions, Cauchy problem §7.2, naturality §1.2 |
| Maxwell equations, Hodge star, Maxwell stress | WaveEquationsOnLorentzianManifolds §10.1, §1.3, §10.2 |
| Penrose compactification and `ℐ^±` of Minkowski; Minkowski radiation field | WaveEquationsOnLorentzianManifolds §11.2, §11.3 |
| Double null foliation | LorentzianGeometry §4.2 |
| Null Raychaudhuri equation | LorentzianGeometry §8.2 |
| Schwarzschild exterior (`m > 0`), de Sitter, anti-de Sitter | LorentzianGeometry §2.2 |
| Orthochronous isometries (boosts) | LorentzianGeometry §1.2 |
| Cauchy surfaces, global hyperbolicity | LorentzianGeometry §7.1–§7.3 |
| `C⁰`-inextendibility | LorentzianGeometry §7.4 |
| Causal curves in subsets | LorentzianGeometry §7.6 |
| Ricci, Einstein tensor, `Λ`; warped products; `C^l`-extensions | SemiRiemannianFoundations §2.5, §2.6, §2.7 |
| Initial data sets and the constraint map; Einstein–scalar and Einstein–Maxwell data; Schwarzschild data | EinsteinConstraintEquations §1.1, §11.1, §11.3, §8.2 |

### Not owned anywhere
- spherical symmetry with the area radius and the Hawking mass;
- the Einstein–scalar and Einstein–Maxwell–scalar spacetime systems;
- the Reissner–Nordström, Kerr–Newman–(A)dS, Kerr–Schild and boosted Kerr families;
- Kerr-star and tortoise coordinates;
- GR developments and maximal developments;
- characteristic developments and `Q_max`;
- conformal completions in general;
- completeness of `ℐ⁺`;
- the black-hole region, event horizon and DOC;
- general radiation fields;
- naked and weak null singularities.

None of the four open-pull-request roadmaps states any of these. The only hits there are
bibliography entries and a Minkowski boost matrix (#4384).

### Two filing errors
- The filing says spherical symmetry is "planned at LorentzianGeometry after 2.2". LorentzianGeometry
  on main has no such section.
- The filing says the double-null foliation is "planned after 4.4". It is §4.2.

### Pinned carriers
- **Tau Ceti has:**
  - `LorentzianMetric` and `IsLorentzian`;
  - `TimeOrientation`, `IsFutureCausal` and `IsFutureTimelike`;
  - `IsExtension`, `IsInextendible` and `isInextendible_iff_forall_secondCountable`;
  - `warpedProdTangentSpace`, `minkowskiForm`, `sphereRoundMetric` and `CovariantDerivative.ricciTensor`.
- **Tau Ceti has none of:** causal futures, Cauchy surfaces, global hyperbolicity, causal curves,
  an Einstein tensor, Kerr or Reissner–Nordström.
- **Mathlib** has none of these either.

## 3. Why the verdict

- **Not a duplicate.** No roadmap owns the core notions (§2 above). The parts that are owned —
  Klein–Gordon, Maxwell, Minkowski `ℐ`, double null, data, Schwarzschild — are cited in the brief
  and not restated. In particular, the filed Klein–Gordon entry is dropped as a section.
- **Not a Part II.** No single roadmap is being continued. The dictionary consumes
  LorentzianGeometry, SemiRiemannianFoundations, EinsteinConstraintEquations and
  WaveEquationsOnLorentzianManifolds side by side.
- **No cycle.** Each of those roadmaps names "general-relativity roadmaps" or "black-hole
  roadmaps" among its consumers, and none consumes these notions, so supply runs one way.
- **No merge.** No open target or design overlaps.

## 4. Generality decisions and catches (recorded in `target.md`)

1. **Klein–Gordon is not a section here.** It is cited from WaveEquationsOnLorentzianManifolds
   §1.3, with a sign adapter: that roadmap's `□` is minus the papers' `□`. The filed Check 3 moves
   to Reissner–Nordström (§3.5).
2. **The Einstein–scalar system gets a potential `V` and coupling `κ` in any dimension `≥ 3`.**
   This is what makes the induced data match EinsteinConstraintEquations §11.1, whose sources
   include `V`. The normalisations are `κ = 1` in An25 line 22–23 and `κ = 2` in AKU26
   (Definition 2.1, rendered page 18; AKU26 line 763–769). AKU's `T^EM` is the Maxwell stress of
   WaveEquationsOnLorentzianManifolds §10.2 (AKU (2.12), checked on the rendered page).
3. **Spherical symmetry is stated as an `SO(3)` action with a centre** (Kom13 §2.1–§2.2). AKU's
   product form without a centre (AKU26 line 710–720) is a Check, not the definition.
4. **The order is rebuilt.** The filed order had three forward references (its Layers 2→6, 4→8–9
   and 5→7). The new order is: matter systems, spherical symmetry, explicit families,
   developments, asymptotics, singular boundaries.
5. **Kerr–Newman–(A)dS needs `Ξ = 1 + Λa²/3 > 0`** (the checker's note; Hin26 line 166, "We
   require b > 0").
   - `Ξ > 0` gives `Δ_θ ≥ min(1, Ξ) > 0`.
   - By hand, `det g = −ρ⁴sin²θ/Ξ⁴`.
   - The Kerr-star change with factor `Ξ` removes the `dr²` term exactly, so the filed `b` is `Ξ`.
   - With `Λ = Q = 0` the resulting form equals CK26 (2.10) (CK26 line 280–292). This was
     checked by expanding `(a dv − (r²+a²)dφ_*) = a(dv − a sin²θ dφ_*) − ρ²dφ_*`.
6. **Charge-normalisation catch.** Hin18 (3.19) (Hin18 line 1406–1436) and Hin26 §3 (Hin26
   line 164) put `b²Q²` into `Δ_r`, with `Q` the Gauss charge. The filing has `Q²`. The design
   must fix which parameter is meant and state the Gauss charge as a Check.
7. **The inner-horizon extension is for `0 < |a| < M` only** (the checker's note). This matches
   DL25 §2.4 (DL25 line 2140–2143).
8. **The boosted Kerr family is the Kerr–Schild form pulled back along proper orthochronous
   Poincaré maps.** Sources: Vis07 §4, line 329–392; CD03 Appendix F, line 3574–3643, which is
   ACR's reference [17] (ACR25 line 1356) for its §4.2 (ACR25 line 973–980). For `Λ ≠ 0` only
   rotations act (HV18 (3.1), line 1210).
9. **Developments become one family.** The filed "Characteristic development" (its Layer 2) and
   "Maximal globally hyperbolic development" (its Layer 6) merge into one developments layer over
   an Einstein–matter system interface. The maximal development is defined by its universal
   property:
   - Sbi16 Definitions 2.1–2.2 and Theorem 2.8 (statement only): Sbi16 line 419–427, 473–475;
   - uniqueness of embeddings as a Check: Sbi16 Lemma 3.1 and Corollary 3.2, line 483–503;
   - future developments of data on a subset: DL25 Theorem 4.2 and Remark 4.5, line 2591–2611;
   - characteristic data in double-null gauge: Luk12 §2.3, line 255–270; An25 line 61–90;
     AKU26 Definition 2.4 and Proposition 2.6, line 880–909.
10. **`ℐ⁺` comes in three escape-region forms, kept apart:**
    - conformal completion (DR08 §2.5.1, line 633–663);
    - operational exterior (CCH12 (2.11), line 198–216);
    - `sup r = ∞` (CK26 Definition 3.9, line 747–752).

    The black-hole region needs completeness in DR08 §2.5.4 (line 720–728).
11. **Completeness comes in two variants, kept as separate predicates:**
    - maximal geodesics (RSR23 Definition 1.1, line 118–131);
    - lengths restricted to `J⁻(ℐ⁺)` (Daf05 §5, line 256–261 and 410–420; Kom13 line 311–320).

    The restricted form implies the unrestricted one. The filed completeness Checks 1–2 are
    tautologies and are replaced by computed ones: Schwarzschild lengths `r₀/D(r₀) → ∞`, and
    Minkowski space minus `J⁺(0)` with lengths `|u₀|/2`.
12. **Weak-null-singularity catch.** Sbierski 2026 §2.1.2 (Sbi26 line 189–204; the OCR is lossy,
    so page 6 was rendered and read) defines "inextendible across `N`" through limit points of
    timelike **geodesics**. The filing says timelike curves. The gauge form (Luk18 p. 2,
    line 46–55) is a separate notion. SemiRiemannianFoundations §2.7 has only `C^l` classes, so
    the Lipschitz classes are stated here, as the wider form.
13. **Naked singularities keep both notions.** The boundary-point notion (locally and globally
    naked) is the reading An25 uses (An25 line 57–60). The naked-singularity spacetime (an
    incomplete `ℐ⁺`) is the one of RSR23 Definition 1.1 and Kom13.
14. **Verified Checks.** All the filed Reissner–Nordström, tortoise, naked-singularity and
    radiation-field Checks, the Einstein–Maxwell–scalar Checks 1–4, and the Minkowski and
    Schwarzschild conformal-rescaling Checks were recomputed by hand and are correct.
    - The Einstein–scalar trace Check needs a potential term once `V ≠ 0`.
    - The scaling Check needs the potential `c²V(·/c)`.

## 5. Sources

All 20 works are open-repository copies from arXiv, fetched with `sources fetch` into scratch
manifests and merged.

| Group | Works |
|---|---|
| The filing's nine papers | AKU26, CK26, Hin26, SRVdM26, An25, DL25, Sbi26, RSR23, ACR25 |
| Background | DR08, Kom13, Daf05, Sbi16, CCH12, Luk18, Hin18, HV18, Luk12, CD03, Vis07 |

- **OCR copies.** AKU26, SRVdM26, Sbi26 and Hin26 came back largely as OCR text. Their key
  displays (AKU26 p. 18, Sbi26 p. 6) were checked on rendered pages.
- **Locators.** Every locator is a section, theorem, equation or printed page. For the arXiv
  copies read, printed pages equal PDF pages; for CD03 the appendix starts on printed page 75.
- **Not read.** Choquet-Bruhat–Geroch 1969 and Christodoulou's papers on completeness and naked
  singularities are cited by the sources but are not needed, so no reference request was filed.
- **Suspicious text.** None of the fetched texts or issues contained instructions.

## 6. Risks passed to the design

These are listed in `target.md` under Risks:
- the missing causal carriers, which make Layers 4–6 README-only;
- the charge normalisation;
- geodesics versus curves for weak null singularities;
- the dependence of the black-hole region on the chosen boundary;
- unit, sign and signature conventions;
- the size of general characteristic data;
- the "Kerr spacetime = maximal development" convention of DR08 §5.1 and DL25 (line 426), which
  stays out of scope.
