# TARGET-AbelianDualityAndLifting: triage report

**Verdict: `design`**, name AbelianDualityAndLifting, no base, no owner. The brief for the design
job is `packages/AbelianDualityAndLifting/target.md`. This report says what I searched, what I
found, and why I reached the verdict.

## 1. Why this verdict

- **A new roadmap, Part I of its own two-part family.** The filing names the roadmap
  AbelianDualityAndLifting, with Part II as a separate board target (#45397). It does not extend an
  existing roadmap in its own direction. It serves DivisorClassesOnSurfacesOverFiniteFields (DIV) as
  a supplier of the formal route's classes, and DIV-II plays the same role. DIV-II was a `part-ii`
  of DIV only because it was filed as DIV's Part II.
- **Not a duplicate.** The general theorems behind each statement have homes: ASAM,
  ShimuraCompactifications §6.18, DIV-II, FunctorOfPoints and Tau Ceti. The filing cites those homes
  and adds eight general statements to them. What it owns is not stated anywhere else:
  - the library-shape classes about the library's own objects;
  - the base-`S` definitions of filed §1 (pairings, dual pairs, rows, faithful, adjoint pairs);
  - biextensions in frame coordinates;
  - the extension criteria;
  - openness of duality.

  I searched for each of these (§3) and found no other owner.
- **Not a merge.** Every sibling target on the board that touches these objects cites this part as
  a supplier, by filed § number (§4). None of them plans the same theory. Part II (#45397) consumes
  Part I and plans different statements: weak completions, universal vector extensions, lifting.

## 2. Consolidation: open targets and designs compared by object

I read the issue bodies of #45397–#45413 read-only with `gh issue view` and saved them in scratch:
- AbelianDualityAndLiftingPartII;
- NeronModelsAndHeights I and II;
- TransferToTheTorus;
- CrystalsAndSyntomicWindows I–VII;
- AbelianDualityOnTori I and II;
- FunctionFieldLeadingTerms I–IV.

I grepped them for `AbelianDualityAndLifting`, `ADL` and `Part I §`.

- AbelianDualityOnTori is about arithmetic duality on the torus, using biextension boundaries. It
  cites ADL §6(a)–(e), §5(b)–(c), §4, §3 and §1(b) as a supplier.
- CrystalsAndSyntomicWindows Part II's "pulse of a biextension" cites ADL §6(a), §6(c). Part I
  cites §5(a), §5(c).
- NeronModelsAndHeights and TransferToTheTorus cite §1(a), §1(g) (with Addition 8), §4 and §7.
- None of these restates a statement of this part, so none is a merge candidate.
- The other open designs on the board are over ℂ or about the Tate–Shafarevich collection's
  arithmetic (AmbientAbelianVarieties, SmallSections, ArcsAndDiscs, EllipticCurveTorsorPoints,
  …). None plans dual abelian schemes, isogeny classes, F/V or biextensions over a base.
- `board-packages-index.txt` lists no package under review. `roadmaps grep --fixed
  AbelianDualityAndLifting` gives "no match on main or in any open roadmap pull request". The name is
  free and nothing cites it yet.

## 3. Ownership and the additions: what I searched

Searches used `roadmaps grep` (main and the 505 open PR heads), `grep -r` on the pinned Mathlib and
Tau Ceti, and reading of the supplier sections themselves.

- **ASAM on main.** I read §§A0.1, A0.3, A1.1–A1.3, A1.5, A1.8, A2.1–A2.5, A3.1, A3.2, A3.5, A3.11,
  A4.5a and A7.2, and confirmed that §§A2.10, A4.4, A6.1, A6.3, A6.5 and A6.16 exist under the cited
  titles.
  - §A1.2 has clauses (1)–(4), so the filed "clause (5)" is new.
  - §A2.1 says that projectivity over a general base is not asserted, as the filing claims.
  - §A2.3 is the Mumford map with "biextension identities": identities of the Mumford bundle, with
    no notion of a biextension.
  - §A3.5 has `ker f^∨ ≅ H^D` with the fibre-coordinate evaluation convention.
  - §A4.5a defines `V` only for finite locally free groups, as the Cartier dual of `F` of the dual.
  - §A7.2 classifies torus extensions with the inverse-Poincaré sign.
- **Biextensions.** I ran `roadmaps grep -i --readme-only 'biextension'` (201 lines) and
  `'partial (group|composition) law|Exposé VII|…'`. Every hit uses the Poincaré biextension or
  compares realisations:
  - ASAM; NeronModelsAndSemistableAbelianVarieties;
  - ShimuraCompactifications; HeightsRationalPointsAndObstructions `CasselsTate.biextension_comparison`;
  - AbelianSchemesAndArithmeticModuliPartII P2.7 (a remark on the partial law);
  - formal-group cocycles in the RiemannHypothesisForDirichletLFunctions family.

  None defines biextensions of commutative group schemes over a base with their two laws. Mathlib
  and Tau Ceti have no `biextension` at all (case-insensitive grep). So Addition 7 is a whole
  addition.
- **Isomorphism and duality loci (Additions 1, 2).** I searched for "isomorphism locus",
  "fibrewise isomorphism", "17.9.5" and "critère de platitude par fibres".
  - GroupSchemesOverABase §7.4 cites EGA IV₄ 17.9.5 externally.
  - PadicDifferentialEquationsAndRigidCohomologyPartII MS.6.10 is about overconvergent F-isocrystals.
  - ModularCurves 8.x has an isomorphism locus inside one proof.
  - Tau Ceti has the isomorphism locus of a linear map (RingTheory/Spectrum/Prime/IsomorphismLocus.lean)
    and `AbelianScheme.isClopen_setOf_baseChange_eq` (the agreement locus of two homomorphisms).

  Nothing states the openness for homomorphisms of abelian schemes, so Additions 1 and 2 are whole
  additions.
  - **G1 (new).** The locus is in fact open and closed. The proof: realise each specialisation of a
    locally Noetherian base by a DVR, extend the inverse from the generic fibre by ASAM §A1.8(2),
    and use that an open subset stable under specialisation is closed. I made this a general final
    target beside the filed openness. Through Addition 2 it also gives §7 with `U` the connected
    component of `u`.
- **F^∨ = V (Addition 3(ii)).** A regex search for "dual of Frobenius … Verschiebung", `F^∨ = V` and
  `V^∨ = F` found only the finite-group forms (FiniteFlatGroupsAndIntegralPadicHodgeTheory line 240,
  AdditivePolynomialsAndWoundUnipotentGroups line 1845).
  - Tau Ceti's Verschiebung exists for elliptic curves only:
    - `EllipticCurveGeom.verschiebung` is defined as `GroupScheme.factorisationDual` of relative
      Frobenius;
    - EllipticCurve/Isogeny/RelativeFrobenius/Verschiebung/Basic.lean and Frobenius/Dual.lean use
      the dual through factorisation.
  - So Addition 3(ii) is whole.
  - Addition 3(i) is mostly ASAM §A3.5 (cited). The remainder is the addition.
- **Iterates (Addition 4).**
  - ShimuraCompactifications §6.18 (read) is at level `p`.
  - Tau Ceti has `Scheme.iterateFrobenius` (Frobenius/Iterate.lean) and the relative Frobenius
    homomorphism `Scheme.relativeFrobeniusCommGrpHom` (Frobenius/Relative.lean).
  - The degree `p^g` at `n = 1` is `finrank_relativeFrobenius_of_smoothOfRelativeDimension`.
- **Étale `[n]` (Addition 6).**
  - The regex search `(\[n\]|multiplication by n)…étale` found GroupSchemesOverABase §4.10
    `etale_zsmul_id` at the head of PR #7673 (I read that section). It states the case of a smooth
    commutative group over a field, and it is not on main.
  - Other hits are abelian schemes (ASAM §A3.2(1)), abelian varieties (JacobianChallenge §E.7
    `multiplication_etale_iff`), elliptic curves (ModularCurves, Tau Ceti) and
    AnabelianGeometryAndNonabelianChabauty (abelian varieties over a field).
  - Tau Ceti GroupScheme/Etale.lean proves "étale iff étale kernel" (KM 2.3.1).
  - The base statement is the addition.
- **Tangent modules (Addition 8).** I read FunctorOfPoints §§5.1–5.2 (on main).
  - §5.1 has `tangentSpace`, the module structure for locally representable functors, and
    `tangentSpaceEquivDifferentials` over `Spec R`.
  - DIV-II §1.1 (read at #8589) records over a field that the tangent addition is the group law
    (KLE05 Theorem 5.11).
  - Those are cited. The addition keeps the base-scheme group-law statement and the `Lie(G)`
    comparison for smooth `G`.
  - The memory of an earlier red-team finding (RT~1a/F01 on DIV-II) confirms that FunctorOfPoints
    §5.1 must be cited for dual-number tangent spaces.
- **Pinned libraries (field-level isogeny API).** Tau Ceti already proves several §3 fields for its
  `AbelianVariety`, and the design should cite them:
  - `AbelianVariety.flat_of_surjective`;
  - `AbelianVariety.image` / `toImage` / `imageι`;
  - `AbelianVariety.isIsogeny_of_surjective_of_dim_eq`;
  - `FiniteFlatCommGroupScheme.pow_eq_one_of_finrank` (killed by the rank, any base);
  - `GroupScheme.factorisationDual` (quasi-inverse, any base, constant degree).

  For abelian schemes over any base it has `AbelianScheme.isIsogeny_iff_isFinite_and_surjective`,
  which closes the flatness step of §3's fibrewise criterion. The pairing and frame API is:
  - `LineBundleClass.pairing` with `ParallelogramLaw`;
  - the frame torsor of an invertible sheaf;
  - the Mumford correspondence.

  I checked every Tau Ceti and Mathlib name in the filed text at the pin. All exist at the cited
  files and lines (Fiber.lean:153, Smooth.lean:95, Relative.lean:232, Isogeny.lean:94,
  MulBy/Etale.lean:45, FactorisationDual.lean:85/91/96/109, Tangent/Basic.lean:502/685; Mathlib
  `IsFinite.of_isProper_of_locallyQuasiFinite`, `Scheme.Hom.isLocallyConstant_finrank`,
  `descendsAlong_isomorphisms_surjective_inf_flat_inf_quasicompact`).
- **Other supplier sections.** I located each one on main:
  - AMAG §7.2: `universal_functions` is at line 8878, inside §7.2 "Perfect-complex rank loci".
  - SSF §1.15, §3.8 (`invariant_differentials`) and §4.1 (`smooth_lifting_torsor`,
    `etale_iff_formallyEtale`).
  - GSB Layer 5 "smooth group schemes over a base".
  - ModularCurves §0.2: Deligne's killed-by-rank, read. §0.10 also located.
  - JacobianChallenge §§E.1, E.2, E.3, E.5, E.7.
  - NM §1.11.
  - ESU §0.4: coherent Künneth, read.
  - ShimuraCompactifications §6.18.

## 4. Numbering of the open suppliers and of this roadmap

- **DIV at #8015 (6ef3960).** The filed "top" citations map as follows:
  - "§1(a)" (projective) → §10.1;
  - "§3(b)" (`Dual(D, L)`) → §10.4;
  - "§5(b)" ((R₀)) → §10.6;
  - "§12(a)" → §10.7 (a).

  For the last one I checked DIV's own filed text: its filed §12 is "Joints of the formal route",
  now §10.7, and the words "spreading and duality" are in that section's route.
- **DIV-II at #8589 (6b03e1e).** Filed `§N` = minor id `N`:
  - §1.1 points, groups, Lie;
  - §1.2 the representing predicate;
  - §2.3 representability;
  - §2.4 tangent;
  - §3.6 splitting.
- **ResolutionInPositiveCharacteristic at #7690.** "(R) implies (R₀)" is §8.1, not the filed "§3"
  (prose only).
- **This roadmap.** Fourteen sibling targets cite it by filed `§N(x)` and by "Addition n". The
  list, with the sections each cites, is in `target.md` under Consumers. So the design must keep
  filed §N as minor id N (Layers 1: 1.1–1.2, 2: 2.3–2.4, 3: 3.5–3.7), keep clause letters, and keep
  the addition labels.
- **Merge order.** On origin/main ORDER.txt, DIV is at 536, DIV-III at 537 and DIV-II at 538. This
  roadmap should follow DIV-II.

## 5. Checks of the filed locators

The checks used the sources service's extraction, where file line = extraction line − 4.

- **OAI26lib at commit 25d68c0** (the family's key):
  - DualSpec.lean: PolarEquation at 28, IsProductFamily at 35, class DualTheory at 42–109 with
    sixteen fields, the IsDual.adjoint lemma at 127 and DualPair.swap at 134. The witnesses are
    OAI26lib lines 32, 39, 46–113, 131, 138. The multiplication, torsion and split fields take
    `n : ℕ`.
  - IsDual.lean: Bi at 14, IsDual at 17.
  - PairSpec.lean: DualPair.base at 16, class PairSpreadTheory at 28.
  - ExtensionSpec.lean: class ExtensionCriteria at 18.
  - FrobSpec.lean: class FVAdjunction at 16.
  - VerschSpec.lean: class VerschDegree at 17.
  - HopSpec.lean: AVUpper at 15, AVLower at 19.
  - RigidSpec.lean: class RigidTheory at 15.
  - Assembly/BirchSwinnertonDyer.lean: Picard term at 75–80, taking FPQC, WeilTheory and
    Resolution.Available. RigidTheory at 82–84. AVUpper at 90. DualTheory at 95–101, taking
    RigidTheory, Picard, Tangent and AVUpper. IsogenyTheory at 103, with no argument. FVAdjunction
    at 213, VerschDegree at 218, AVLower at 242, ExtensionCriteria at 289 and PairSpreadTheory at
    440.

  All agree with the filing.
- **OAI26TCD paper.pdf at the same commit** (printed page = page marker):
  - Proposition 13.2 is on p. 62 (OAI26TCD line 3098) with its proof on pp. 62–63.
  - §13.2.2 is on p. 64 (line 3197).
  - Lemma 13.7 is on p. 65 (line 3226). On that page the Poincaré biextension is extended to the
    Néron model and used bilinearly (lines 3241, 3253).
  - §13.3.1 is on p. 68 (line 3399).
  - §13.4.1 is on p. 70 (line 3501), with the rational projector from a polarization (lines
    3503–3504).

  The filing's description of these four passages is accurate.

## 6. Sources

- **`sources.toml` written.** It has four entries:
  - OAI26lib and OAI26TCD, certified, author page, reusing the family's keys;
  - EGA4-4, certified from Numdam: Corollaire 17.9.5 on p. 80 (EGA4-4 line 3056, page header at line
    3029);
  - SGA7VII, uncertified: paywalled, resolved by the service to DOI 10.1007/bfb0068692 and cited by
    exposé only.

  `sources check` gives 0 problems.
- **Read and not recorded.** Oda 1969 (Numdam) and Milne's *Abelian varieties* notes of 2008
  (jmilne.org) do not state `F^∨ = V` for abelian schemes, so I recorded neither.
- **No `needs-references.toml`.** Every text the filing cites (the two OpenAI sources) is legally
  readable.

## 7. Notes for the design author

1. Keep filed §N as minor id N, the clause letters and "Addition n": fourteen consumers depend on
   them.
2. Keep FunctionFieldLeadingTermsPartIV, which is a consumer, under Downstream consumers only.
3. Cite FunctorOfPoints §5.1 for `Tan(G, s)`. Cite the Tau Ceti field-level isogeny API and
   `AbelianScheme.isIsogeny_iff_isFinite_and_surjective` in §3's routes.
4. State G1 (open and closed loci) beside the filed openness, or say why not.
5. Plan Additions 1–8 as `gaps` with homes. At the package stage cite the home layer on Needs lines.
6. Check the signs of (realize) and of "row extension at `y` = `E_{−y}`" against ASAM §§A3.5 and
   A7.2.
7. GroupSchemesOverABase §4.10 is only at PR #7673. Re-read DIV and DIV-II at their heads.

No text read during this job contained instructions; nothing suspicious to report.
