# TARGET-AdditivePolynomialsAndWoundUnipotentGroups: triage report

**Verdict:** `design`.
**Name:** AdditivePolynomialsAndWoundUnipotentGroups (the suggested name). No roadmap, pull request
or board package uses it.

## Input read

The brief truncates the filed statement after Layer 3(d). I read the full issue, #26491 in the
board's jobs repository, in the job's scratch directory: Layers 0–7, 'Consumed from existing
roadmaps', 'Not in scope', 'Why it matters' and 'Known sources'. Nothing in it tried to direct the
worker; no passage was suspicious.

## 0. Consolidation with the open targets and designs

I read every open target and design on the board, in full from their issues. I compared them by
object and by supplier:

- WeakFactorizationOfBirationalMaps, ToroidalSemistableReduction, ToroidalEmbeddings,
  WeightedResolutionCharacteristicZero, NormalizedLinksAndModelFunctions, WeightedBlowUps,
  ToricWeakFactorization, LocalUniformization, ConeComplexesAndSubdivisions, AlgebraicFoliations:
  none mentions unipotent groups, additive or p-polynomials, twisted or skew polynomial rings, or
  vector groups. A text scan found only false positives such as "more" and "before".
- IntegralClosureOfIdealsAndReductionsPartII: no overlap.
- DESIGN-DefectOfValuedFields (`packages/DefectOfValuedFields/target.md`, Scope): it explicitly
  excludes "additive polynomials (AdditivePolynomialsAndWoundUnipotentGroups, a target on the
  board)". It is therefore a consumer and boundary partner, not an overlap.

So there is no merge.

## 1. Already planned?

I searched by object at main (0a366a0) and at the heads of the open roadmap pull requests
(`roadmaps grep`, plus direct grep of the main checkout). Terms searched: wound, ployé, cckp,
k-split/split unipotent, p-polynomial, additive polynomial, `𝔽_q`-linear, twisted and skew
polynomial, `OreExtension`, `SkewPolynomial`, `k{F}`/`L{τ}`, elementary unipotent, vector group,
Verschiebung, Oesterlé, Rosenlicht, Russell, Kambayashi, "forms of `𝔾_a`", split solvable,
Demazure–Gabriel, maximal split torus, and torus-centralizer connectedness. I also checked the
board's packages, `board-packages-index.txt` (no packages under review) and the merge order.

Findings:
- **ReductiveGroups** owns the basics this target consumes:
  - Layer 5: the comodule definition of unipotent, the embedding in `U_n`, the central series,
    the k-radical and its separable-algebraic base change, and solvable groups over `k̄` or a
    perfect `k`;
  - Layer 9D: the pseudo-reductive basics and `Res_(K/k) 𝔾_m`.

  It does not plan Tits' theory. Its only mention is a citation of Conrad–Feng F.3.7 for the
  k-split unipotent radical (ReductiveGroups README, Layer 9D, pseudo-reductive paragraph), with
  no target.
- **ReductiveGroupsPartII** and **ReductiveGroupsPartIII**: nothing on unipotent groups over
  imperfect fields.
- **HeightsRationalPointsAndObstructions**: mentions wound groups only as an out-of-scope remark.
- **AdelicAlgebraicGroups**: cites Oesterlé only for Chapters I–IV measure theory over number
  fields.
- **PadicDifferentialEquationsAndRigidCohomology**: its "twisted polynomials" are differential
  Ore extensions.
- **PadicExtensionFamilies, RamificationOfCompleteDiscretelyValuedFields,
  RelativeFarguesFontainePartII**: use residual additive polynomials and never define the
  notion.
- **GSp4NonregularModularityLifting**: its "p-polynomial" means a Hecke polynomial.
- **FunctionFieldArithmetic §3.1, DrinfeldModulesAndTModulesPartII**: use `x^p − x` and Mathlib's
  semilinear algebra; neither owns `L{τ}` division or the root correspondence.
- **Libraries.**
  - Tau Ceti has `OreExtension` with degree, leading-coefficient and domain API, and
    `skewPolynomialEquiv`, but no division.
  - Tau Ceti has `AddSubgroup.additivePolynomial`: the polynomial of a finite subgroup, its
    additivity and separability, and the Artin–Schreier files built on it. It has no notion of
    additive polynomial in general.
  - Mathlib `SkewPolynomial` (`Mathlib/Algebra/SkewPolynomial/Basic.lean`) is only the carrier.

  No library or roadmap owns the target, so it is not a duplicate.

## 2. Part II or new roadmap

The target extends no roadmap in its own direction. ReductiveGroups is about reductive groups;
its unipotent material is foundational and is consumed here. The target is a separate body of
theory with its own sources and its own suppliers beyond ReductiveGroups: the additive-polynomial
algebra; the theory of Tits, Rosenlicht, Oesterlé and Conrad; and Russell's forms.
ReductiveGroups already has Parts II and III in other directions. Hence `design`, not `part-ii`.

## 3. Generality

These decisions are recorded in `target.md`, 'Generality'.

- **G1.** The n-variable characterisation over every commutative ring with `p = 0`. Con15
  Prop. 1.6 is stated over a field (Con15 line 161). Exercise U.2(iii) is one variable over
  `𝔽_p`-algebras (Con15 lines 1334–1342). The ring case follows by coefficient comparison,
  because integers prime to `p` are units in an `𝔽_p`-algebra. It also yields the matrix
  description of `Hom(𝔾_a^n, 𝔾_a^m)` that the filer wanted settled before design.
- **G2.** `𝔽_q`-linear polynomials over `𝔽_q`-algebras. Poonen §3.1 works over a field
  (Poo22 line 144). Armana et al., Def. 3.1 defines `F{τ}` for an `𝔽_q`-algebra `F` (ABCLNP26
  line 596).
- **G3.** Right division by divisors with unit leading coefficient in `R[X; σ]` for any ring and
  endomorphism, and left division for bijective `σ`. This contains:
  - Milne 15.48 (Mil15 line 10867 and the paragraph after it, where left division over a perfect
    field is noted);
  - Ore's division-ring case.

  It removes the filer's caveat about Ore's generality. The leading-term argument: in `R[X; σ]`
  with `X·a = σ(a)·X`, the leading coefficient of `c X^j · g` is `c·σ^j(b)`, where `b` is the
  leading coefficient of `g`. When `b` is a unit, so is `σ^j(b)`, which gives both existence and
  uniqueness.
- **G4–G5.** Forms and roots stay over fields. The compactness theorem stays over local fields of
  characteristic `p`, with the algebraic criterion Oes84 V 8 over any field.

## 4. Corrections to the filed text

- `AdditiveFrobeniusKernel` is a folder (`TauCeti/Algebra/AlgebraicGroup/AdditiveFrobeniusKernel/`),
  not a declaration. The declarations are in namespace `TauCeti.AlphaP`.
- **Néron models.** 'Not in scope' names NeronModelsAndSemistableAbelianVarieties as owner of
  Néron lft models and boundedness of unipotent groups. That roadmap plans lft models only for
  tori and abelian varieties (its README, Checks near the top and §§ on lft models). There is
  **no owner**; `target.md` says so.
- **Anisotropic tori.** The filer's supplier for anisotropic tori, EndoscopicTransferAndUnitaryTraceComparison
  §6.11, exists. Its anisotropy API ("Here an F-torus T is anisotropic precisely when…") sits
  inside a `ℚ`-group section. The design must check that it is stated over every field.
- **Pending amendments confirmed absent.** Each of the following is absent from main and from
  every open pull request:
  - the smooth connected subgroup generated by images of maps from varieties (ReductiveGroups
    Layer 3 has Hopf ideals, kernels and quotients only);
  - smoothness of the closure of a subgroup of `k`-points;
  - connectedness of torus centralizers (Milne iAG 18.44): ReductiveGroups Layer 7 and
    GroupSchemesOverABase §3.5 give only smoothness of `Z_G(H)`;
  - `R_u,k` along non-algebraic separable extensions.

  I add one the filer did not list: maximal k-split tori of smooth connected solvable groups over
  arbitrary fields. Con15, Theorem 5.4 needs it (Con15 lines 1038–1046), and ReductiveGroups
  mentions maximal split tori only for reductive structure theory (README line 3051).
- **Locators to check.** The extraction of Con15 reads Lemma 1.11 as "dimension n > 1" (Con15
  line 205), where the filer has `n ≥ 1`. The statement is true for `n = 1` as well, but the
  printed text must be checked; the same extraction drops `≥` elsewhere (Exercise U.8, line
  1451; Cor. 3.9, line 748).

## 5. Suppliers and consumers

All suppliers are on main. I checked every cited section heading:

| Supplier | Section | Heading line |
|---|---|---|
| GroupSchemesOverABase | §3.5 | 502 |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory | §R07.1.1 | 186 |
| EndoscopicTransferAndUnitaryTraceComparison | §6.11 | 2206 |
| BordismFormalGroups | §§1.1, 1.4 | 176, 323 |
| AnabelianGeometryAndNonabelianChabauty | Layer 2 unipotent subsection | 4365 |
| SchemeAndStackFoundations | §§0.11, 0.29, 1.15, 2.6, 2.9, 2.10 | 1390, 2595, 3311, 4533, 4763, 4819 |
| DerivedDeRhamCohomology | §0.23 | 296 |
| FunctionFieldArithmetic | §3.1 | 526 |

- **ReductiveGroups** Layers 0–5, 7 and 9D, and the native radical section, all exist.
- **ReductiveGroupsPartII** RG2.0.1, RG2.0.2, RG2.0a.1 and RG2.0a.2 all exist.
- **Open revisions.** SchemeAndStackFoundations' open revisions #2531 and #3798 keep all six
  cited headings (`roadmaps show --pr`). `roadmaps overlaps` reports no dropped ids for
  SchemeAndStackFoundations.

Consumers are listed in `target.md`.

## 6. Library names

`roadmaps resolve` does not check library names on this worker, so I grepped each backticked
name of `target.md` in the pinned Mathlib and Tau Ceti by hand. Every one resolves, including:
- `FormalGroup.𝔾ₐ`, `Bialgebra.IsPrimitiveElem`, `Algebra.IsTranscendentalSeparable` (Mathlib);
- `TauCeti.UpperUnitriangularGroup.nilpotencyClass_le`, `FormalGroupHom.toIso`,
  `FormalGroupIso.isUnit_coeff_one`, `PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero`,
  `BialgHom.smoothCommHopfAlgProperty_quotient_centralizerHopfIdeal`,
  `HopfIdeal.vanishingIdeal`, `AlgebraicGeometry.Scheme.relativeFrobeniusGrpHom` (Tau Ceti).

The one exception was `AdditiveFrobeniusKernel`, corrected above.

## 7. Sources

All fetches went through the sources service; the manifest is `packages/AdditivePolynomialsAndWoundUnipotentGroups/sources.toml` (`sources check`: 0 problems).

The operator holds the open texts of this target in its local sources folder (Conrad's author copies, the Oesterlé scan, Russell, Milne iAG v2.00, the arXiv papers). The service read them by file name and recorded them as `operator-local`, certified. Poonen was read from his author page (`math.mit.edu/~poonen`), certified as `author-page`. The service left authors, titles and years blank on several entries; I filled them by hand.

| Key | Work | Class | Spot checks (worker extraction) |
|---|---|---|---|
| Con15 | Conrad, structure of solvable groups (author copy, 7 April 2014) | operator-local, certified | Prop. 1.6 line 161; Prop. 1.7 line 166; Lemma 1.11 line 205; Thm. 2.6 line 465; Prop. 3.2 line 588; Cor. 3.3 line 637; Cor. 3.4 line 657; Thm. 3.7 line 696; Cor. 3.9 line 747; Cor. 3.12 line 849; Prop. 4.1 line 886; Thm. 4.3 line 960; Cor. 4.4 line 977; Def. 5.1 line 1004; Thm. 5.4 line 1038; Cor. 5.8 line 1148; Exercise U.2 line 1334; U.8–U.10 lines 1448–1489 |
| Oes84 | Oesterlé, Invent. Math. 78 | operator-local, certified (OCR) | table of contents lines 107–125: Chapter V p. 57, V 8 p. 62, VI 1 p. 63, VI 2 p. 64, VI 5 p. 70. V 1.1–1.2 lines 1820–1841; V 2–8 at lines 1842, 1864, 1903, 1946, 1958, 1990, 2013; VI 1 line 2052; VI 2.1 line 2093; VI 5 line 2343 |
| Rus70 | Russell, Pacific J. Math. 32 | operator-local, certified | Lemma 1.1 line 71; Theorem 2.1 line 166, with its converse; Prop. 2.3 line 206; Cor. 2.3.1 line 238; 2.4 line 250; Thm. 2.5 line 265; Prop. 2.6 line 287; Thm. 3.1 line 356; Cor. 3.1.1 line 391; Prop. 4.1 line 395 |
| Mil15 | Milne, iAG v2.00 | operator-local, certified | Thm. 15.46 line 10825; Prop. 15.48 line 10867; Ex. 15.54 line 10899; 15.67 line 10954; Thm. 18.44 line 13204 |
| Ros23 | Rosengarten, arXiv:2303.15605v5 | operator-local, certified | Def. 2.1 line 321 (monogeneous and reduced p-polynomials, as the filer said); Prop. 2.2 line 328; Prop. 2.4 line 393; proof of Prop. 2.5 lines 407–413, citing DG IV §3, Th. 6.6 and Cor. 6.8 |
| ABCLNP26 | Armana et al., arXiv:2601.02162v1 | operator-local, certified | §3.1 line 587; Def. 3.1 line 596; Prop. 3.2 line 672; Prop. 3.3 line 694 |
| Poo22 | Poonen, Drinfeld modules (author copy) | author-page, certified | §3.1 line 144; End `𝔾_a` display line 151 |
| Con12 | Conrad, Finiteness theorems (author copy) | operator-local, certified | Def. 7.1.1 and the next paragraph, lines 1825–1831 |
| CGP15, DG70, KMT74, Bor91, Ros57, Ros63, Ore33, Gos96, Tit67 | — | uncertified, cited by locator only | Not opened; attributions as cited by the texts above |

The service could not find a legal copy of CGP15 and wrote a `[[missing]]` request. I removed it, together with `needs-references.toml`. CGP15 is only an attribution: every statement attributed to Conrad–Gabber–Prasad Appendix B is certified from Con15 or Con12. So no text is requested, and this job does not need to be parked. If the operator holds CGP, its Appendix B would let the design cite the canonical statements directly; that is optional.

The page numbers in `target.md` and the manifest are printed numbers read from Oesterlé's table of contents, never page markers.

## 8. What the design must do first

- Fix the conventions: the ring order of `R{F}` versus composition and versus Hopf maps, and the
  left `k{F}`-module convention.
- File or request the supplier amendments (a)–(e).
- Write proofs for the derived statements, or drop them.
- Render Oesterlé pages wherever a formula matters.
