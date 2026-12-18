# PKG-EntireCurvesAndGeneralTypePartIV

Package of the accepted design (REV-DESIGN~3, accepted, 0 findings, notes N01 and N02 and one question for the author). Deliverables: `packages/EntireCurvesAndGeneralTypePartIV/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.CV"`, as Parts II and III), `additions.json` (`{"additions": []}`: the plan's `gaps` is empty, and no statement was found missing at this stage), `sources.toml` (unchanged: AAC26 is the only source, and no new citation was added). `design/plan.json` is unchanged.

## Headline theorems

The README's Summary names four headline theorems. All four are statable at the pins and stated, each with `sorry`:

| headline | README | Lean name | status |
|---|---|---|---|
| Brody's lemma on a cone | (59), 17.4 | `exists_fs_deriv_le_of_hasNoEntireCurve` | stated |
| General type from local derivative bounds | 21.1(a) | `isOfGeneralType_of_localDerivativeBounds` | stated |
| Theorem A | 21.2(b) | `ProjectiveVariety.isOfGeneralType_of_hasNoEntireCurve` | stated |
| Theorem B | 21.3(c) | `ProjectiveVariety.isOfGeneralType_of_isHyperbolicModulo` | stated |

The design's Conventions also listed 18.2, 18.3, 18.5, 19.2, 19.3 and (62) for the Lean file. Those are steps toward the four headlines, so they stay in the README as targets, and the Formal statements bullet of the Conventions now says so. The transports 18.2 and 18.3, the transport maps 18.5 and the weight (62) are what the README's Downstream consumers line offers a logarithmic variant, not theorems the roadmap is named by.

**Definitions in `Suggested.lean`.** Each has a real body on native carriers.
- Own:
  - `IsClosedHomogeneous` (17.1(a));
  - `Cone.HasLocalDerivativeBound` (18.1);
  - `modelPoints` (18.4, S_x).
- Restated from the earlier parts, which a Lean file cannot import:
  - base §1.1(a): `ProjectiveVariety` (with an instance giving `V.I.IsPrime`), `ProjectiveVariety.functionField` (an `IntermediateField` of the fraction field of `k[X]/I`), `ProjectiveVariety.complexCone`;
  - base §1.2(b): `HasNoEntireCurve`;
  - base §1.2(c): `HasChain` (the inductive chain relation), `chainDist` (an `ENNReal` infimum), `IsHyperbolicModulo`;
  - base §1.3(d): `PluricanonicalForm` (`⨂[K]^m (⋀[K]^n Ω[K⁄k])`), `IsRegularForm` (additive closure of the decomposable terms with coefficients in O);
  - base §1.4(e): `IsOfGeneralType`;
  - base §2.1: `IsModel`;
  - base §§4.1–4.2: `Cone`, `Cone.pts`, `fsLength`;
  - EntireCurvesAndGeneralTypePartII §8.4(c): `Cone.HasDerivativeBound`.

`Cone`, `Cone.pts` and `Cone.HasDerivativeBound` are copied character for character from the head of the open pull request of EntireCurvesAndGeneralTypePartII. So is `fsLength`, whose body there is now `Real.pi * (TauCeti.fubiniStudyHermitian ℂ y V V).re`, not the explicit quotient the Part II package and the Part III package write. The two agree: a scratch `example` proves FS(e₁; e₂) = 1 with this body.

**Names.** The design used no Lean names. The Lean development AAC26 (628 of its files are in the sources cache) uses `ProjVariety`, `PluriForm`, `IsRegularOn`, `IsGeneralType` and `NoEntireCurve` as identifiers (`NoEntireCurve` at AAC26 line 45 of the Brody.lean extraction). The README's Sources convention says none of the development's identifiers is used as a mathematical name, so the Lean names were chosen to differ: `ProjectiveVariety`, `PluricanonicalForm`, `IsRegularForm`, `IsOfGeneralType`, `HasNoEntireCurve`, `HasChain`, `complexCone`. A search of those 628 files finds none of these. The only shared names are `Cone` and `pts`, the family's restated structure, as in Parts II and III; the Sources convention now says so. `HasChain` also avoids a clash with Mathlib's root `IsChain`, which made `#check @IsChain` ambiguous in a scratch file.

## What the README could not support; notions moved down

- None could not be supported: every target, Check and worked example of the design is in the README.
- No notion was moved down from a later roadmap.
- No supplier addition: the plan has no `gaps`.

## Changes to the design text

1. **N01, applied** (route of 19.2): the opening now gives both constants a reason. "Given a point p of the conclusion, (ii) at p, whose left side is positive as f(u(p)) ≠ 0, gives c > 0, and the comparison of the framed map at p, |u(p)|²·Gram(F(p)) ≤ B·|P_l(p)|²·(1 + |ξ|²) with a positive left side, gives B > 0."
2. **N02, applied** (second Check of 18.3): "…as a(y) ∈ Δ wherever h(y) ≠ 0." At a y with h(y) = 0 the conclusion is empty anyway.
3. **Question for the author, answered in the Summary by one sentence:** "Theorems A and B, in this generality, have one source: a machine-written Lean development that has not been refereed (see the References)." No claim about the refereed literature is made: no text for it is in the manifest (see the end of this report).
4. **Summary headlines aligned with the Lean.** Brody's lemma now says "there is D ≥ 0" (the statement of (59) and the Lean). The fourth headline names h as a polynomial over k and the excluded set as the zero set of h^ι (21.1 and the Lean).
5. **Conventions.**
   - Formal statements: rewritten for the four headlines, the own definitions and the restated carriers, with their Lean names.
   - Sources: now notes that `Cone`/pts are the development's names.
6. **Lean names on the layer items** ("Lean: `…`."): 17.1(a), (59), 18.1, 18.4, 21.1, 21.2, 21.3.
7. **Supplier contracts and scope.**
   - From Mathlib: a bullet for the carriers of the restated definitions (`MvPolynomial.aeval`, `Ideal.Quotient.mk`, `FractionRing`, `IntermediateField.adjoin`, `KaehlerDifferential.D`, `exteriorPower.ιMulti`, `TensorPower`, `PiTensorProduct.tprod`, `ValuationSubring`, `AlgebraicIndependent`, `IsTranscendenceBasis`), each with its file.
   - From Tau Ceti: `TauCeti.fubiniStudyHermitian` is now also the body of `fsLength`.
   - From EntireCurvesAndGeneralType: §1.3(d) (pluricanonical forms and their regularity), through which §1.4(e) is stated. It is also listed in Scope.
   - The Scope line "not restated" now says that the formal statements' carriers are written out again in `Suggested.lean`.

## Duplication sweep (by object)

- Searched the roadmaps on main and the open roadmap pull requests at their heads (`roadmaps grep -i`) for: Brody, "entire curve", "hyperbolic modulo", Kobayashi/Brody hyperbolicity and the Kobayashi pseudo-distance, Green–Griffiths/Lang's conjecture, "pluricanonical" and "of general type".
  - Brody: only E. J. Brody's lens-space classification (GeometricTopology and its Part II), and EntireCurvesAndGeneralTypePartII's own source citation.
  - "entire curve": unrelated uses ("the entire curve" as a whole curve) and Part II.
  - "hyperbolic modulo": only Part II's Summary.
  - Kobayashi: BlochLandauAndSchottky (excludes Kobayashi hyperbolicity) and BallQuotientsAndComplexHyperbolicLattices (the Kobayashi pseudo-distance of complex spaces; distance-decreasing maps §10.1). Both are already in the README's Boundaries.
  - Lang's conjecture: only Ax–Kochen's Lang conjecture on p-adic zeros (CiFieldsAndArtinsConjecture), which is unrelated.
  - "pluricanonical": EllipticSurfacesAndUniruledness, LogPluricanonicalForms, StableReduction(PartII), SchemeAndStackFoundations, BallQuotients… (all scheme-theoretic sheaves). None defines regularity of forms of a function field at all valuation rings, which is the base's §1.3 (the base cites EllipticSurfacesAndUniruledness §0.1 for its comparison).
  - "of general type": automorphic "general type" (GSp₄, GL₄), surfaces of general type (HilbertModularSurfaces, StableReductionPartII) and MinimalModelProgramDictionary (log general type, compared by the base's Remark of 1.5). None states Theorem A or B.
- Pinned libraries: `Brody`, `Zalcman` and `Kobayashi` occur in Mathlib only in a citation of Kobayashi–Nomizu (`Mathlib/Geometry/Manifold/StructureGroupoid.lean`). Tau Ceti has only citations of Burungale–Kobayashi–Ota (number theory) and of Y. Kobayashi (gradient flows). There is no general type, Kodaira dimension or pluricanonical form in either.
- **Removals: none.** No definition or theorem of this roadmap exists elsewhere. The carriers restated in `Suggested.lean` are owned by the earlier parts; the README cites them in the supplier contracts and in Scope.

**Ownership against open pull requests.**
- The 47 open roadmap pull requests named in the brief were covered by the `roadmaps grep` searches above.
- `roadmaps overlaps` (in the brief) lists no open pull request that changes this roadmap and no dropped id. The closest open roadmap is EntireCurvesAndGeneralTypePartII (#7261), which this roadmap cites.
- EffectiveBombieriLangAndLangVojta, named as a planned consumer, is nowhere: not on main, not in the open pull requests, not in the board's package index. The README calls it planned and gives it nothing.

## Supplier citations (resolved at the current heads)

- EntireCurvesAndGeneralType: the board design at 69b1681 (not on main, not in the merge order; its fix round is parked and its branch head is unchanged).
- EntireCurvesAndGeneralTypePartII: the head of its open pull request (`roadmaps show`).
- EntireCurvesAndGeneralTypePartIII: its package text at dcb241a.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 21.2, 21.3, `Suggested.lean` | EntireCurvesAndGeneralType §1.1(a) | yes | yes | homogeneous prime I with some X_b ∉ I; k(V) generated by X_i/X_j, X_j ∉ I; S(V) |
| (59), 21.2, `Suggested.lean` | EntireCurvesAndGeneralType §1.2(b) | yes | yes | pairwise proportional values |
| 18.3, 21.3, `Suggested.lean` | EntireCurvesAndGeneralType §1.2(c) | yes | yes | least relation with scalar steps and disc steps; d_S infimum, ∞ when empty |
| 21.1–21.3, `Suggested.lean` | EntireCurvesAndGeneralType §1.3(d), §1.4(e) | yes | yes | P_m, regularity as finite sums with c, z_ei ∈ O; m ≥ 0, ω_0 ≠ 0, g_i algebraically independent |
| 21.1 | EntireCurvesAndGeneralType §5.4(c) | yes | yes | its route proves regularity on every valuation ring containing k (the form of §1.4(e) that the Lean states) |
| 18.4, 21.1, `Suggested.lean` | EntireCurvesAndGeneralType §2.1 | yes | yes | x_0 = 1, nonzero entries, generating |
| 18.1, `Suggested.lean` | EntireCurvesAndGeneralTypePartII §8.4(c) | yes (pull-request head) | yes | `Cone.HasDerivativeBound`, identical body |
| (62) | EntireCurvesAndGeneralTypePartII §8.3 (43)(i), (ii) | yes | yes | n ≥ 1; constants γ with e^γ > max(b, 1)^n; stability for some ε > 0 |
| (62) | EntireCurvesAndGeneralTypePartII §11.2 (53) | yes | yes | δ ≥ 0, derivative bound D and envelope condition give φ(x) ≥ −D |
| (62) | EntireCurvesAndGeneralTypePartIII §12.6 (58) | yes | yes | n ≥ 1, frames through χ, g ≠ 0, a lower bound near each t; (i)–(iii) |
| (62), 21.1 | EntireCurvesAndGeneralTypePartIII §16.1(b)(ii) | yes | yes | class P along branches, det ≥ c on a polydisc |
| 21.1 | EntireCurvesAndGeneralTypePartIII §16.6 (29) | yes | yes | n ≥ 1, X_0 = Δ^e, a ≥ 0, b ∈ ℕ; τ ∈ (0, 1], E |

The other citations of the design (base §§3.1(b)(i), 3.2(c)(iii), 4.1–4.7, 5.1–5.6, 6.1–6.5; Part II §§8.2, 8.4(d)) are unchanged from the text REV-DESIGN~3 verified, and their suppliers' heads have not moved since.

## Adversarial pass

Every Lean statement was written for this package, and every README statement was carried over from the design and re-read against it. One row per statement, with the values computed on each side.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 17.1(a) `IsClosedHomogeneous` | ℂ² ∖ {0}; unit sphere; {y_0 ≠ 0}; N = 0 | ℂ²∖{0}: 0 ∉ S, insert 0 S = ℂ² closed, scalar-stable. Sphere: e₁ ∈ S, 2e₁ ∉ S. {y_0 ≠ 0}: (1/k, 1) → (0, 1) ∉ S ∪ {0}. N = 0: ℂ⁰ = {0}, so S = ∅, which qualifies | definition separates as the Checks say | none |
| 17.1(d) | X = (z − ½)(1, z) | X(0) = (−½, 0), X′(0) = (1, −½): abs(X(0))² = ¼, abs(X′(0))² = 5/4, abs⟪X(0), X′(0)⟫² = ¼; FS = (5/16 − 4/16)·16 = 1. X̃ = (1, z): FS((1, 0); (0, 1)) = 1 | equal | none |
| 17.2 | automorphism with z₀ = ½ at w = ½; R arbitrary | φ(½) = 1/(5/4) = 4/5; φ′(½) = (3/4)/(25/16) = 12/25; (3/4)(12/25) = 9/25 = 1 − 16/25; (1 − ¼)^(−2) = 16/9 | holds | none |
| 17.3 | Y = (1, z), Λ = 1; Λ = 0 | FS(Y; Y′) = (1 + abs(z)² − abs(z)²)/(1 + abs(z)²)² ≤ 1; abs(e^θY)² = (1 + abs(z)²)/(1 + r′²) ≥ 1/(1 + r′²) ≥ e^(−r′²) ≥ e^(−2r²) when r′² ≤ 2r². Λ = 0: e^z·v₀, FS ≡ 0, abs(e^θY)² ≡ 1 | holds | none |
| (59) and its Lean form | N = 1; N = 0; ℂ² ∖ {0}; punctured line | N = 1: abs(y)²abs(V)² − abs(conj(y)V)² = 0, so D = 0. N = 0: S = ∅, so the disc hypothesis cannot hold (the ball is nonempty) and D = 0. ℂ²∖{0}: FS((1, 0); (0, R)) = R², unbounded, and the hypothesis fails (scratch `example` proves `¬ HasNoEntireCurve` with f(z) = e₀ + z·e₁). Punctured line: FS(λ(0)v; λ′(0)v) = 0. `fsLength` at y = 0 is a junk 0, never reached since X(0) ∈ S ∌ 0 | holds; context: the binders of `#check @` match the README | none |
| 18.1 `Cone.HasLocalDerivativeBound` | C = ℂ²; y₁y₂ = 0; y off the closure of pts | ℂ²: x + Rz·v, v ⊥ x, gives FS = R²abs(v)²/abs(x)², no bound. Axes: D = 0. Off the closure of pts the eventual condition is vacuous, "empty at points off pts" as the README says | holds | none |
| 18.2 | Veronese a = (y₀², y₀y₁, y₁²), b = (w₀, w₁), h = y₀ at x = (1, 1), V = (0, 1) | FS(x; V) = (2·1 − 1)/4 = ¼; Da(x)V = (0, 1, 2), FS(a(x); ·) = (3·5 − 9)/9 = 2/3; κ = 1·3/(1·2) = 3/2; ¼ ≤ 1 | holds | none |
| 18.3 (N02) | Δ = S, at h(y) = 0 and at h(y) ≠ 0; chart y = (1, 0), x = (1, s) | h(y) ≠ 0 ⇒ a(y) ≠ 0 ⇒ a(y) ∈ S = Δ: empty. h(y) = 0: empty by hypothesis. ν = 1/(1 + abs(s)²), Y = (0, s), abs(Y)² = abs(s)² = (1/ν − 1) | holds | N02 wording |
| 18.4 `modelPoints` | x = (1, t); x = (1, t, t²) with the non-homogeneous Y₂ − Y₁² | (1, t): no nonzero homogeneous G vanishes, S_x = ℂ² ∖ {0}. Y₂ − Y₁² vanishes at x but would exclude (2, 2, 2) (2 ≠ 4) while keeping (1, 1, 1); the Lean quantifies over homogeneous G only | holds | none |
| 18.5 | ℙ¹ with the model (1, t, t²) | b(a(Y)) − h·Y = (Y₀⁴ − Y₀⁴, Y₀³Y₁ − Y₀³Y₁, Y₀²Y₁² − Y₀³Y₂) = (0, 0, Y₀²(Y₁² − Y₀Y₂)); deg h = 3 = ee′ − 1 | holds | none |
| 19.1 | ℂ², c = 2, Λ = diag(1, 3) | P_l(2y; ΛQ) = 2·det((1, ξ), (0, 3)) = 6 = 2·3·1 | holds | none |
| 19.2 (N01) | trivial cover, u = (1, ξ), f = g = y₀^d, j = 3m | comparison (1 + abs(ξ)²)·1 ≤ B·1·(1 + abs(ξ)²) forces B ≥ 1 > 0; (ii) (1 + abs(ξ)²)^(3m) ≤ c·(1 + abs(ξ)²)^(3m) forces c ≥ 1 > 0; log(c·B^j) is defined | holds | N01 sentence |
| 19.3 | K = k(t), x = (1, t) | nonzero sections at (3m, j) iff j ≥ 3m; j ≤ (1 + δ)m forces δ ≥ 2 | consistent with 19.2, Checks | none |
| (62) | the framed map (1, ξ), n = 1 | Gram = P_l = B = 1, so w = (1 + δ)·log 1 − (2 − δ)·ℓ + φ_min − (1 + δ)·log 1 = −(2 − δ)ℓ + φ_min; right side of (W2): A + (1 + δ)ℓ − 3ℓ = A − (2 − δ)ℓ | holds | none |
| 21.1 and its Lean form | a = 1, τ = ½, E₁ = 3, m = 10; n = 0 | j₀ = 9, j₁ = 15 + 3 = 18, i = 9 ∈ [4, 10), i < 2mτ = 10, j₁ + 1 = 19 < m(a + 2τ) = 20. n = 0: scratch `example`s prove that ω₀ = the empty tensor is nonzero in `PluricanonicalForm k k 0 0` and regular on every valuation subring (m = 0, as base §1.4(e) allows). Vacuity: S_x ≠ ∅, since I_x·ℂ[Y] ∩ k[Y] = I_x (ℂ is free over k), so no power of Y₀ lies in I_x·ℂ[Y], and its projective zero set is nonempty | holds | none |
| Theorem A and its Lean form | ℙ¹ (M = 1, I = 0); (M = 1, I = (X₁)), n = 0 | ℙ¹: `complexCone` = ℂ² ∖ {0} carries (1, z) (Lean `example`), so the hypothesis fails, consistent with κ(k(t)) = −∞. (X₁): `functionField` = k (the only generator X₀/X₀ = 1), the cone is the punctured line, values λ(z)v are proportional, and k is of general type in dimension 0 | consistent | none |
| Theorem B and its Lean form | G = 1 on ℙ¹; G ∈ I (negative control) | G = 1: Δ = ∅, d_S ≡ 0 on ℂ² ∖ {0} (scalar chain length 0 is an `example`; lines p + Rz(q − p) give the rest), and (1, 0), (0, 1) are not proportional, so the hypothesis fails. G = 0 ∈ I: Δ = ℂ², so the hypothesis holds trivially while k(t) is not of general type; `hGI` is needed | consistent | none |
| `ProjectiveVariety` | I = (X₁ − X₀ − X₀²); I = (X₀, X₁) | the first has the homogeneous component X₀² ∉ I, excluded by `homogeneousComponent_mem`; the second is a homogeneous prime containing every X_b, excluded by `exists_X_notMem` | definition determines the object | none |
| `IsRegularForm` | plausible wrong model: K-span | a K-span would make every form regular, so R_m(k(t)) ≠ 0; the additive closure of O-coefficient terms is the base's "finite sum of terms c·(dz ∧ ⋯) ⊗ ⋯ with c, z_ei ∈ O" and closes under O-multiples (c·c′ ∈ O) | matches the base | none |
| `fsLength` (Part II pull-request body) | e₁, e₂ ∈ ℂ²; y = 0 | π·(1·1 − 0)/(π·1) = 1 (Lean `example`); at y = 0 both bodies give 0/0 = 0, a junk value never used | equal to the explicit formula | body aligned with the Part II head |

**Context and generality.**
- `#check @` was run on all 22 declarations in a scratch copy. Every theorem carries its hypotheses in its own signature.
  - `[Algebra k ℂ]` enters Theorems A and B through the namespace `variable`, and their types show it.
  - `[Field K] [Algebra k K]` and the model, cone and polynomial hypotheses of 21.1 are explicit.
  - No `def` lost a binder.
- README generality equals the Lean: k is any field with ι (`Algebra k ℂ`); K is any field extension; n ≥ 0 everywhere; N is arbitrary in (59).

**Unused hypotheses.** The transcendence-degree hypothesis of 21.1 and A/B is part of the conclusion's definition (`IsOfGeneralType` includes a transcendence basis of n elements), so it is needed.

## Elaboration

`lake env lean packages/EntireCurvesAndGeneralTypePartIV/Suggested.lean`, run from the content checkout, gives exactly 4 warnings, `declaration uses 'sorry'` at lines 204, 231, 246 and 255. There are no other messages, no errors and no `set_option`.
- Header: 12 Mathlib modules (from `#min_imports`, minus a stray `Mathlib.Analysis.CStarAlgebra.Module.Constructions` that the file does not need) and `TauCeti.Analysis.InnerProductSpace.FubiniStudy`. Its olean was present.
- 264 lines; no line is over 100 characters.

## Checks run

- Dependency check, exact output:

      depcheck: 45 roadmaps, 152 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. This roadmap is in the merge order after EntireCurvesAndGeneralTypePartIII.
- Full gate on a scratch copy of the three files: every check 0 except `git=1`. The scratch directory is not a git repository; that failure is an artefact of the copy.
- `roadmaps resolve` on the README: the same two leads as for the design. "EntireCurvesAndGeneralType §§1.1" and "EntireCurvesAndGeneralTypePartIII §12.1" are found nowhere because the base and Part III exist only on the board; both were resolved by hand above. Lean names found nowhere: none.
- Section edges as the content repository reads them (`gen_umbrella` `Tree.refs` on a scratch tree with the three suppliers): 196 references to the base, 29 to Part II, 17 to Part III, none unresolved. All 40 own references point at earlier sections or layers (for example the needs line of 21.1 → 18.1, 18.4, 19.3, 20.1); there are no forward or self edges.
- Worker checks run locally: `board.file_problems` on each deliverable `[]`; `gates.manifest_text_problems` `[]`; `additions.package_problems` `[]`.

## Sources

- AAC26 only, unchanged in `sources.toml`; its `cited_for` already covers 17.1–21.3.
- There is no `needs-references.toml`: no text is missing.
- Locators quoted in this report are of the worker's extraction of HyperbolicCones/Brody.lean: `NoEntireCurve` at AAC26 line 45, the closed homogeneous condition at line 48, step 59 at line 51.

## For the human reviewers

- **Scope of Theorem A (carried from the design reviews).** Read on V(ℂ), Theorem A says that a projective variety whose complex points admit no non-constant entire curve has function field of general type. I believe this is the "hyperbolic ⇒ general type" half of a conjecture of Lang (Green–Griffiths–Lang), open in the refereed literature in dimension at least three. No text for this was read: the manifest has none. The roadmap's only source is the unrefereed, machine-written Lean development AAC26, read but not compiled here; the Summary now says this in one sentence.
- **Base not in the merge order.** EntireCurvesAndGeneralType is a board design whose fix round is parked on a reference request. It is not in the merge order and not on main; all four parts cite it. The dependency check does not flag it. The port of this roadmap waits for it, and for Part III, which is at its package stage.
