# Repair report: FIX-RT-TriangulatedGenerationAndDecompositionsDictionary~2

The two red-team passes of round 2 between them raise one finding (pass a, F01, P2), five small
corrections (pass a C01–C04, pass b C01, which is pass a C02 again) and four format notes (pass a
N01, pass b N01–N03). I checked each against the sources, the sibling roadmaps and the pins. All
are applied. F01 is settled by a supplier addition to DGAInfinity Layer 5. `Suggested.lean` does
not change.

## RT-TriangulatedGenerationAndDecompositionsDictionary~2a/F01 (P2) — applied

DGAInfinity §5.6 is added (unit `additions/ainfinity-twisted-objects-triangulated.md`): H⁰(tw A) of
a strictly unital A∞ category is triangulated, with the subcategory clause. 9.1 now splits the DG
and A∞ cases, citing §5.6 for A∞; Needs, Dependencies, contract and References (Keller2001 §7.5)
follow. The reviewer's first option fails: DGAInfinity's D(C) is DG-only.

## RT-TriangulatedGenerationAndDecompositionsDictionary~2a/C01 (C) — applied

2.2(i) now says each condition makes A thick, then takes the equivalence and the uniqueness of the
triangle from TensorTriangularGeometryDictionary §5.2(ii), which assumes thickness. It keeps the
adjoint-to-triangle argument, needed before thickness is known, and A = ^⊥(A^⊥). The §5.2
contract line says "for a thick subcategory".

## RT-TriangulatedGenerationAndDecompositionsDictionary~2a/C02, RT-TriangulatedGenerationAndDecompositionsDictionary~2b/C01 (C) — applied

7.2 Remark: "D_qc,Z(X) is weakly approximable …" → "For X quasi-compact and quasi-separated and
Z ⊆ X closed with quasi-compact complement, D_qc,Z(X) is weakly approximable …", the hypotheses of
Neeman2024Acta Thm 3.2 (extraction lines 386–387).

## RT-TriangulatedGenerationAndDecompositionsDictionary~2a/C03 (C) — applied

The Layer 5 Example now names the ruling F (KuznetsovShinder2025 Setup 2.2(b), lines 466–468), says
B̃_Y of eq. (22) is defined for the pair (Y, F), and that the crepant resolution is only asserted in
Remark 3.2 (lines 764–768). Setup 2.2(b) is added to the References and the manifest locator.

## RT-TriangulatedGenerationAndDecompositionsDictionary~2a/C04 (C) — applied

New Conventions bullet "DG enhancements": 𝒯 is pretriangulated when X ↦ X[0] into pretr(𝒯)
(DGAInfinity §5.4) induces H⁰(𝒯) ≃ H⁰(pretr(𝒯)); an enhancement adds a triangulated equivalence
H⁰(𝒯) ≃ T. Witness: bounded complexes are pretriangulated, the one-object category on k is not.
4.1 and 5.1 cite the bullet.

## RT-TriangulatedGenerationAndDecompositionsDictionary~2a/N01 (N) — applied

4.1(ii): "So a universal phantom is a phantom, in either convention" → "So the condition of
universality at Y = Spec k returns A itself, in either convention."

## RT-TriangulatedGenerationAndDecompositionsDictionary~2b/N01 (N) — applied

6.1 Check: "A ⊕ ΣA is not presilting …" → "For a nonzero ring A, A ⊕ ΣA is not presilting …". A
clause is added saying that for the zero ring K^b(proj A) = 0 and the object is presilting.

## RT-TriangulatedGenerationAndDecompositionsDictionary~2b/N02 (N) — applied

4.1 *Needs*: "2.1, 2.2, 3.1" → "2.1, 2.2, 3.1, 3.2 (Remark and Example)".

## RT-TriangulatedGenerationAndDecompositionsDictionary~2b/N03 (N) — applied

The 1.2 Remark is reworded: "If a quasi-compact separated scheme X has an affine open cover by
spectra of rings of finite global dimension, then D_qc(X) = Coprod_n(G[−∞, ∞]) for some perfect
complex G and some n > 0 (Neeman2017 Thm 2.1) …". "n > 0" is the source's (extraction line 1140).

## Evidence for the F01 repair

The finding holds: DGAInfinity §5.2 defines tw A only as an A∞ category, §5.4 triangulates only
`TauCeti.DGTwistedObject`, and §5.5 reaches A∞ categories only through Karoubi envelopes. The
reviewer's first repair would move the characterisations to D(C), but the D(C) of DGAInfinity
§§5.1 and 5.5 is defined for DG categories only, and §5.1 gives D_∞(A) no triangulated structure.
So the second repair, a section at the end of DGAInfinity Layer 5, is the one taken.

The added §5.6 holds over a commutative ring, which is DGAInfinity's generality for category
statements. Its route is the A∞ Yoneda functor of DGAInfinity §2.4: with strict units the Yoneda
lemma has an explicit contracting homotopy (GanatraPardonShende2024 Lemma A.2, over a commutative
ring; extraction line 5390). Over a field, Keller2001 Section 7.5, Theorem, gives
H⁰ tw A ≃ tria A ⊂ D∞A (Keller2001 lines 936–946). Keller's Introduction is already in
DGAInfinity's References ("Section 7, categories and twisted objects"), and this README now cites
Section 7.5, so the addition's locator is one the READMEs give. Nothing at the pins or in another
roadmap states it: Tau Ceti has no A∞ twisted objects, and WrappedFukayaCategoriesDictionary,
FukayaTheory and DGFloer only use twisted complexes. The {k ⊕ Σk} Check of 9.1 is unchanged.

## Checks

- **Elaboration.** `lake env lean packages/TriangulatedGenerationAndDecompositionsDictionary/Suggested.lean`,
  run from the content checkout: no errors, and the nine expected "declaration uses `sorry`"
  warnings (lines 91, 102, 114, 155, 166, 176, 184, 206, 246). The file is unchanged.
- **Binder check.** I put a `#check @name` for each of the 20 declarations in one scratch copy and
  elaborated it once. I compared each elaborated type with its README statement and nothing
  differs.
  - The section binders that drop out are instance arguments the type does not mention. For
    example `IsSemiorthogonal` keeps only `[Preadditive C]`, and `IsHomFinite` and `IsExceptional`
    keep `[Preadditive C] [HasShift C ℤ]`.
  - Every hypothesis the README asks for is a binder of the declaration's own signature:
    `[IsTriangulated C]`, `[EssentiallySmall.{w} C]`, `IsHomFinite k`, `[NeZero n]`,
    `[HasCoproducts C]` and `hA`.
  - No change was needed.
- **Dependency check**, as printed:

      depcheck: 37 roadmaps, 134 edges, 0 problem(s)

  There is no UPWARD or CYCLE line. DGAInfinity is on main.
- **Gate**, run on a scratch commit of README, Suggested.lean and metadata.toml: every count is 0,
  result `OK`.
- **Supplier-addition check** (the worker's `additions.package_problems`, run locally): 0 problems.
- **Citation resolver**: no citation or Lean name is found nowhere. It finds "DGAInfinity §5.6" only
  at the head of TensorTriangularGeometryDictionary's open pull request, where §5.6 has different
  content. See the note to the maintainer below.

## Adversarial pass (changed and added statements)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| DGAInfinity §5.6, triangulated H⁰(tw A) | A = the field k with only m₂; empty A | Cone(0: k → k) = k ⊕ k[1], total dimension 2, not a shift of k; Cone(id_k) ≅ 0; empty A: tw A = {0}, the zero triangulated category | true | none |
| §5.6, generation by cones | r = 0, 1, 2 terms | r = 0: zero object; r = 1: a shift of an object of A, 0 cones; r: Cone(A_r[−1] → (A₁…A_{r−1})), r − 1 cones, the map closed by (7.1) | the first draft said "every twisted object … finitely many cones", which fails at r = 0 | restated with r ≥ 1 and r − 1 cones, plus the r = 0 case |
| §5.6, full subcategory clause | A′ = ∅; A′ = A | ∅: image {0} = least triangulated subcategory containing ∅; A′ = A: all of H⁰(tw A) | true | none |
| §5.6, cone direction | DGAInfinity §5.4 and its Examples | Cone(f) on Y ⊕ X[1], triangle X → Y → Cone(f) → X[1], f the off-diagonal block from X[1] to Y (Keller's δ_ij, i < j) | agrees with §5.4 | none |
| §5.6, generality | commutative ring k against a field | Yoneda over a ring: GPS Lemma A.2 contraction f ↦ f(− ⊗ 1_X); over a field also = tria A ⊂ D_∞(A) (Keller2001 §7.5) | ring case for the structure, field only for the D_∞ identification | none |
| 9.1 (i), A∞ case | DG category read as an A∞ category; C = field k, 𝒢 = {k}; {k ⊕ Σk} | both readings put the least triangulated subcategory inside the one-sided objects, which §5.6 identifies; {k} generates; Euler characteristic 0 against 1 for k | consistent | none |
| 2.2(i), restructured | A = 0, A = T, Perf(ℤ) ⊂ D(ℤ), A = {X ∈ D^b(k) : χ(X) even} | the last is triangulated, not thick (k ⊕ k ∈ A, k ∉ A); A^⊥ = 0, so the triangle for k forces k ∈ A, false, and there is no adjoint; Perf(ℤ): ⊕_ℕ ℤ has no triangle | both sides agree in every case; "each condition makes A thick" holds | none |
| Conventions, pretriangulated | bounded complexes of finite-dimensional k-spaces; full subcategory on {k}; on {k[n] : n ∈ ℤ} | closed under cones, so H⁰ is an equivalence; Cone(0) = k ⊕ k[1] ≇ k; shifts alone: k ⊕ k[1] ≇ k[n] for every n | the definition separates them | witness added |
| 7.2 Remark | X = Spec R, Z = V(f₁, …, f_r) | X − Z quasi-compact; Neeman2024Acta Remark 8.1 uses this very B = ⊗(R →^{f_i} R) | matches Thm 3.2 | hypotheses added |
| Layer 5 Example | the cusp against the node | cusp: Ext•(O_E(F), O_E(F)) = k ⊕ k[−1] ⊕ k[−2] (lines 744–746), not exceptional; node: (22) holds for each ruling F | the Example needs 1-nodal Y and F | F named |
| 4.1(ii) | Y = Spec k | A ⊠ D^b(k) = thick⟨p₁*a ⊗ O⟩ = thick A = A | true | wording |
| 6.1 second Check | A = 0; A = ℤ | 0: K^b(proj 0) = 0, presilting; ℤ: End(ℤ) = ℤ ≠ 0, not presilting | needs a nonzero ring | "nonzero" added |
| 1.2 Remark | n from Neeman2017 Thm 2.1 | the source has n > 0 | matches | wording |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (DG enhancements) | DGAInfinity §5.4 | yes, main | yes | defines pretr(C) with C ↦ pretr(C) and H⁰ = `oneSided` |
| 2.2(i) | TensorTriangularGeometryDictionary §5.2(ii) | yes, open head | yes | for thick S: Bousfield ⇔ triangle s → x → l → Σs; triangle unique |
| 4.1 | DGAInfinity §§5.4, 8.1 | yes, main | yes | the enhancement (through the Conventions); HH_* of DG and A∞ categories in §8.1's text |
| 4.1 | EnhancedDerivedSheaves §E1.3; SchemeAndStackFoundations §2.18 | yes, main | yes | unchanged citations, headings confirmed |
| 5.1 | DGAInfinity §§5.4, 9.1 | yes, main | yes | §9.1 "Smoothness and properness" |
| 9.1 | DGAInfinity §§5.2, 5.4, 5.5 | yes, main | yes | as before |
| 9.1 | DGAInfinity §5.6 | new section added by this package | yes | the triangulated structure of H⁰(tw A), and the least triangulated subcategory as an image |
| 9.1 (Remark) | DGAInfinity §3.5 | yes, main | yes | unchanged |
| DGAInfinity §5.6 (addition) | DGAInfinity §§2.3–2.4, 5.1–5.2, 5.4 | yes, main | yes | A∞ categories; A∞ modules, their DG category and the quasi-fully-faithful Yoneda functor; D_∞(A); tw A; DG twisted objects and `oneSided` |

## For the maintainer

- **Two packages add DGAInfinity §5.6.** TensorTriangularGeometryDictionary also adds a §5.6 to
  DGAInfinity Layer 5 ("Compact objects form a thick subcategory"), in its board package and in its
  open pull request. This package must carry §5.6, the next free id on main. Whichever merges
  second renumbers its addition and its citations. TensorTriangularGeometryDictionary is earlier in
  the merge order, so this package's unit and its four citations of DGAInfinity §5.6 would become
  §5.7 at the port: in 9.1 twice, in the 9.1 Needs line and in the Layer 9 Dependencies, plus the
  contract line.
- **Open revisions.** The open revision of DGAInfinity touches only Layer 11, not Layer 5.
  Ownership was checked against main, the board packages and the 38 open heads supplied.
- **Unchanged files.** `design/plan.json` is unchanged (`gaps` stays `[]`), and no Lean name
  changed.
- **New source.** `sources.toml` gains Keller2001 (arXiv math/9910179v2, open repository,
  certified), and the KuznetsovShinder2025 locator gains Setup 2.2(b). `needs-references.toml` was
  not written: every text was readable.
- **No suspicious instructions** were found in the reviews or the sources.
