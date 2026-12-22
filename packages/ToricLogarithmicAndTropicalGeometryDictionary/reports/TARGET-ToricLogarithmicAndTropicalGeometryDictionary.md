# Triage of TARGET-ToricLogarithmicAndTropicalGeometryDictionary (board issue #41468)

**Verdict: design**, roadmap `ToricLogarithmicAndTropicalGeometryDictionary` (the suggested name, used
by no roadmap, pull request or package). The plan is in
`packages/ToricLogarithmicAndTropicalGeometryDictionary/target.md`.

## What was searched

- **Open targets and designs on the board.** Each was compared by object. The dictionary designs are
  RepresentationTheory…, NonpositiveCurvature…, RicciFlatManifolds…, FluidMechanics…,
  GeometricCalculusOfVariations…, SeveralComplexVariables…, SymplecticContactAndFloerTopology… and
  MathematicalQuantumTheory…. None names a toric stack, a tropical manifold, a log map, a superform,
  a δ-form, a skeleton or a Berkovich space. The remaining open targets (EllipticCurveTorsorPoints,
  PressureLaws, RestrictionToSynchronizedIntervals, …) are unrelated. The verdict is therefore not
  merge-into.
- **Board packages.** All `packages/*/README.md`, `target.md` and `design/README.md` were searched for
  toric stack, stacky fan, tropical manifold, punctured map, log curve, stable log map, Artin fan,
  superform, supercurrent, δ-form, Lagerberg, essential skeleton, Kontsevich–Soibelman skeleton,
  virtual resolution, maximally degenerate, slab function and weight function. Relevant hits:
  - WeightedBlowUps' triage says that toric stacks and stacky fans have no owner.
  - ToroidalEmbeddings only lists Brown–Mazzon in its references.
  - EmbeddedContactHomologyDictionary cites SymplecticFieldTheory §1.2, whose "punctured maps" are
    holomorphic curves with punctures; this is a homonym.
  - The board-packages-under-review index is empty.
- **Main and the 443 open roadmap pull requests** (`roadmaps grep`, fixed-string and case-insensitive)
  were searched for: toric stack, stacky fan, toric Deligne, Geraschenko, Borisov, virtual resolution,
  Cox ring, Cox quotient, irrelevant ideal, toric Frobenius; tropical manifold, gluing data,
  maximally degenerate, slab function, monodromy polytope, multivalued piecewise, toric degeneration,
  fan ring, Gross–Siebert, focus-focus, piecewise linear function; log curve, punctured map, punctured
  curve, stable log map, log stable map, logarithmic stable, contact order, tropical map, Artin fan,
  basic monoid, minimal log structure, log smooth curve, tropical curve, log Gromov; superform,
  supercurrent, Lagerberg, δ-form, delta-form, Chambert-Loir, Gubler–Künnemann, essential skeleton,
  Kontsevich–Soibelman, weight function. Findings:
  - No owner exists for any of the 26 filed definitions.
  - Cox rings in general: MinimalModelProgramDictionary §5.1 (#6482).
  - "Slab function" appears only in a check of ScatteringDiagrams §6.3.
  - Stable log curves: AnabelianGeometryAndNonabelianChabauty uses only those pulled back from the
    moduli of stable curves.
  - Weight functions and the Kontsevich–Soibelman skeleton: NormalizedLinksAndModelFunctions (#4796)
    names them as left to "roadmaps on these subjects". This dictionary is that roadmap for them.
  - "Toric Frobenius" in HabiroCohomologyFoundationsPartII and elsewhere means a δ-ring Frobenius
    lift; this is a homonym.
- **Overlaps.** `roadmaps overlaps ScatteringDiagrams`: only #7296 changes it, and it drops no cited
  id. #7296 adds §1.6 (facet maps) and §1.7 (reconstruction of the affine structure); it cites GS-F
  Definitions 1.1–1.2 only for the discriminant and defines no fan structures. `roadmaps resolve` on
  `target.md`: every cross-roadmap citation resolves.
- **Suppliers read section by section.**
  - On main: WeilConjectures §6.2; AnalyticToricGeometryPartII §1.3; GroupSchemesOverABase §§1.1,
    1.4; WeightedBlowUps §§0.2–0.3, 7.1–7.2; SchemeAndStackFoundations §§1.18–1.23;
    GroebnerGeometry §§4.9–4.10; ScatteringDiagrams §§1.1, 1.5, 4.4, 6.3, and its scope section;
    ConeComplexesAndSubdivisions §§2.4, 9.1 and its section list; ToroidalEmbeddings, conventions
    and scope; CrystallineCohomology CR.5:log-algebra, the list of its items;
    TropicalAndBerkovichArithmetic §§4.1–4.4 and its section list; LogCalabiYauPairs, section list;
    GeometricCurrents G1.
  - Open pull requests, read at their heads: NormalizedLinksAndModelFunctions §§2.4, 5.1, 5.4 and
    its consumers and scope; MinimalModelProgramDictionary §§3.2, 5.1; AlgebraicGromovWittenTheory
    conventions and §3.1; PolyhedralAndCubicalComplexesDictionary, section list.
- **Libraries.**
  - Tau Ceti: `TauCeti.Toric.Fan`, `FanHom`, `Fan.nsmulHom` (with `nsmulHom_one` and
    `nsmulHom_mul`), `Fan.algebraicRealization`, `FanCat.algebraicRealization`, `dualSemigroup`,
    and `IsToricCone`, which requires salient cones.
  - Mathlib: `TestFunction`, `Distribution` and `AlgebraicGeometry.Scheme.GlueData`.
  - Neither library has algebraic stacks, log structures or superforms.

## What was found

1. **Every filed definition is unowned, and so are several notions the filed Needs lines place
   elsewhere.** "Stacky fan (ConeComplexesAndSubdivisions unit after §2.4)" does not exist there.
   "Log curve (planned at CR.5:log-algebra.3)" does not exist there either: that item is log
   smoothness. "Artin fan (planned at ToroidalEmbeddings §8.1)" is wrong: §8.1 is the generalized cone
   complex of a log regular pair, and the scope section of ToroidalEmbeddings excludes Artin fans.
   "Tropicalization of a log scheme" and "Monodromy of an integral affine structure" (in the
   Gross–Siebert form) have no owner. The same holds for superforms, polyhedral weights and currents,
   and log structures on stacks. Under the filed rule "No gaps", these become 11 supporting sections.
   The full list of corrected Needs lines is in `target.md`.
2. **Filed wording checked against the sources:**
   - *Simplicity.* GS I Definition 1.60 states its condition (1) as an implication, not "exactly
     when"; the sets may be empty; and it applies only to cells with 1 ≤ dim τ ≤ n − 1.
     Witness: gross-siebert-log-degeneration-data-i lines 1633–1661.
   - *Weight function.* The filed bundle `(ω_{𝒳/R}(𝒳_{k,red} − 𝒳_k))^{⊗m}` shifts Mustaţă–Nicaise's
     weight by −m. Mustaţă–Nicaise (4.2.3) defines μ through `div_𝒳(ω)` plus m
     (mustata-nicaise-weight-functions lines 863–866). Nicaise–Xu (3.2.1) writes
     `wt_ω(x) = v_x(div_𝒳(ω) + m(𝒳_s)_red)` (nicaise-xu-essential-skeleton line 324). The skeleta are
     unchanged, but filed Check 3's value "0" is 1 in the source normalization (m = 1).
   - *Integral of a δ-form.* The checker's note is right. The design uses the δ-current evaluated
     on 1: Gubler–Künnemann Definition 5.8 (gubler-kunnemann-tropical-arakelov line 2562) and
     Mihatsch Definition 4.10 (mihatsch-delta-forms-lubin-tate line 3107).
   - *Toric DM stack.* The checker's note is addressed in two parts:
     - The BCS charts use `N′_σ = ⊕ ℤ b_ρ`, for which every cone is regular
       (borisov-chen-smith-toric-dm lines 233–263).
     - Singular altered cones give general toric stacks (fantastacks and canonical stacks:
       geraschenko-satriano-toric-stacks-i lines 500–516 and 661–686), not BCS stacks.
   - *Virtual resolution.* The checker's note about torus factors is addressed by Cox presentations
     with a Laurent factor. Cox assumes that the rays span N_ℝ
     (cox-homogeneous-coordinate-ring line 60). Berkesch–Erman–Smith work on smooth projective toric
     varieties (berkesch-erman-smith-virtual-resolutions lines 13 and 25–27).
   - *Base fields.* Geraschenko–Satriano work over an algebraically closed field but note that
     stacky fans define toric stacks over any base (geraschenko-satriano-toric-stacks-i lines
     155–160). ACGS work over an algebraically closed field of characteristic 0 (acgs-punctured-log-maps
     line 383).
   - *Toric Frobenius.* Hanlon–Hicks–Lazarev define it as the stacky-fan morphism (ℓ·, ℓ·)
     (hanlon-hicks-lazarev-resolutions lines 1869–1874).
   - *Fan ring.* Chan–Leung–Ma use the fan ring of fans with lineality, the localized fans
     `τ^{−1}Σ_v` (chan-leung-ma-fukaya-conjecture lines 640–671).
   - *Reflexive polytopes.* The example is GS I Example 1.18, with Batyrev duality in Example 1.53
     (gross-siebert-log-degeneration-data-i lines 1407–1424). The hypersurface degeneration whose
     central fibre is ∂P_{Ξ*} is GS I Example 4.2 (lines 4223–4232).
   - *Gluing.* GS-F Definition 1.18 and Construction 1.17 (gross-siebert-real-affine-complex lines
     755–819) give the open gluing data and the colimit, and cite [GrSi2] = GS I for existence (§2.2)
     and for the cohomology class (Proposition 2.32).
   - *Integral tropical manifolds.* GS-F Definition 1.2 gives fan structures only at vertices, allows
     boundary and unbounded cells, and does not require the induced fan structures along every cell
     as data (lines 353–359). The filed "fan structure along every cell" is equivalent and becomes a
     check.
   - *Hand-checked filed checks.* Every other filed check was verified by hand and is true:
     - the fan-ring computations, including joint injectivity;
     - `P_v = ⟨(−1,0), (1,1), (0,1)⟩` with xy = q;
     - the MPL convexity examples;
     - the toric stack examples;
     - the Frobenius degrees and the stabilizer of the root stack;
     - the contact orders;
     - the basic monoids 0 and ℕ;
     - the Stokes sign of supercurrents;
     - the tropical line, stable-intersection weights 2 and 1;
     - the `t ↦ t²` projection formula.

     A few need a stated hypothesis or a clearer reason, recorded in `target.md`:
     - BCS Check 3 needs N free.
     - The "standard reflexive simplex" is made explicit.
     - Virtual-resolution Check 3 needs the correct reason, `S̃ ≠ 0`.
3. **Generality.** Eight decisions are recorded in `target.md`:
   - toric stacks over any base, including non-strict ones;
   - BCS stacks over any base;
   - virtual resolutions on Cox presentations;
   - fan rings of fans with lineality;
   - tropical manifolds with boundary;
   - δ-forms on tropical spaces and on boundaryless Berkovich spaces (Mihatsch §§2, 4);
   - the corrected δ-integral;
   - the corrected weight normalization.

   Each general form is a final target beside the filed one.
4. **Supplier order.** All suppliers are on main or earlier in the merge order:
   - MinimalModelProgramDictionary, position 404;
   - NormalizedLinksAndModelFunctions, position 499;
   - AlgebraicGromovWittenTheory, open pull request #1998, accepted but not merged.

   No supplier cites this roadmap, so there is no cycle.

## Why the verdict

- **Not a merge.** No open target or design plans these objects.
- **Not a duplicate.** No roadmap or library owns any of the 26 definitions. Where a narrower or
  neighbouring form exists, it is cited; 15 such owners are listed in `target.md`, "Already planned".
- **Not a Part II.** The target extends no single roadmap. It draws on about fifteen roadmaps across
  toric geometry, log geometry, Gross–Siebert mirror symmetry and non-archimedean geometry, which is
  the shape of a dictionary.

The organisation follows the mathematics in eight layers:

1. toric stacks;
2. Cox presentations;
3. fan rings and tropical manifolds;
4. degenerate Calabi–Yau spaces;
5. log stacks, curves and tropicalization;
6. punctured maps;
7. superforms and δ-forms on tropical spaces;
8. Berkovich δ-forms and skeleta.

The layers form four independent blocks.

## Sources

The manifest has 26 keys.

- **Certified (25).** These were fetched from arXiv through the sources service.
  `mustata-nicaise-weight-functions` came from the operator-local text of arXiv 1212.6328v3.
- **Uncertified (1).** `olsson-log-geometry-stacks` resolves only to its paywalled DOI. One retry
  through Numdam failed with a connection reset, so the design may refetch it under the same key.
- **No request.** F. Kato's paper on log smooth curves (Internat. J. Math. 2000) is cited only
  through its open restatement in GS13 (Theorem 1.1, Definition 1.3). The service had written an
  automatic `[[missing]]` entry for it, under a DOI that resolved to a different paper. That entry was
  withdrawn, and `needs-references.toml` was removed, so this run requests no text.

Locators in the README follow the arXiv numbering of the recorded versions, and every
`version_note` records that version. The published numberings were not compared in this run.

## Suspicious text

None. The filed text contains workflow notes such as "planned in this roadmap by assignment 112" and
"(another list entry)". They were read as data, and the design should drop them.
