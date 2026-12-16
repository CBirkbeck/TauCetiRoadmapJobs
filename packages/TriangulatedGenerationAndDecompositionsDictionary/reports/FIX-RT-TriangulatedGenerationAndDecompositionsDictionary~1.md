# Repair report: red-team round 1 (passes a and b)

Neither pass raised a finding (P1 or P2). Pass a listed five small corrections and three format
notes, and pass b four small corrections and one format note. Three of b's corrections overlap
three of a's, and each overlapping pair is settled once below. Every item was checked against the
sources and the pinned libraries before it was applied. None is disputed.

## RT-TriangulatedGenerationAndDecompositionsDictionary~1a/C01, RT-TriangulatedGenerationAndDecompositionsDictionary~1b/C02 (small correction) — applied

`exists_tStructure_le_zero_eq_iff`: the locator "AJS Lemma 1.3, Neeman2024Acta Reminder 2.4" becomes "for the notions: Neeman2024Acta Reminders 2.1 and 2.4, AJS Section 1, (t1)–(t3)". `iteratedExtensionProduct_eq_top_iff` now reads "for the notions: KuznetsovLunts2015 Def 2.1 (tower form), Kuznetsov2014 Section 1.1, BondalOrlov1995 Def 2.4 (generation form)". Same pattern fixed in three more docstrings and README 2.2(ii), listed below.

Evidence: AlonsoJeremiasSouto2003 Lemma 1.3 is about coproducts of objects of an aisle
(AlonsoJeremiasSouto2003 line 214). Its conditions (t1)–(t3) are at lines 113–117, and the
statement that the aisle determines the t-structure is at lines 184–185. Neeman2024Acta Reminder 2.4
defines "generates a t-structure" (Neeman2024Acta line 251).

Pattern repair, other places:

- `isSemiorthogonalDecomposition_rightOrthogonal_iff` cited "Kuznetsov2014 Section 1.1". That
  passage gives ⟨A^⊥, A⟩ only for an admissible A (Kuznetsov2014 line 57). The docstring now cites
  GorchinskiyOrlov2013 Remark 1.2 for the triangle form of right admissibility (line 86), and
  Kuznetsov2014 eq. (1) "for admissible `A`".
- README 2.2(ii) now reads "(for admissible A, Kuznetsov2014 Section 1.1, eq. (1)–(3))".
- `isLeftAdjoint_and_isRightAdjoint_ι_triangEnvelope` now reads "Kuznetsov2014 Section 1.1 for
  one exceptional object" (Kuznetsov2014 line 65).
- `exists_basis_K0_of_isFull` cited "GorchinskiyOrlov2013 Def 1.5 and after it". Def 1.5 defines
  strong collections, so this now reads "after Def 1.5", where the K₀ statement is
  (GorchinskiyOrlov2013 lines 114–118).

The other docstrings were checked and state their theorem at the place they cite:

- Kuznetsov2014 eq. (5) (line 70);
- GorchinskiyOrlov2013 after Def 1.5 for additivity of K₀;
- DimitrovHaidenKatzarkovKontsevich2014 Lemma 2.5 (line 252).

## RT-TriangulatedGenerationAndDecompositionsDictionary~1a/C02, RT-TriangulatedGenerationAndDecompositionsDictionary~1b/C01 (small correction) — applied

The declaration stays (pass b's second option, pass a's suggestion). The docstring of `exists_tStructure_le_zero_eq_iff`, the module docstring's bullet, the Summary bullet and README 7.1(iii) now say it is the aisle criterion for any isomorphism-closed, Σ-stable class, read at Coprod(A), and that 7.1(i)–(ii) and the D(R) Check depend on the closure.

Why I kept it rather than deleting it:

- The statement is true and not vacuous. Without `hA`, take D(k) with A = {k}: the right side holds
  and the left side fails.
- It is the README's headline formulation, and both passes accept this repair.

The reviewers' reduction holds. I checked it against the fields of
`CategoryTheory.Triangulated.TStructure`: put `le n` = {X : ΣⁿX ∈ U} and `ge n` =
{X : Σ^(n−1)X ∈ U^⊥}. `ge_one_le` needs Σ⁻¹U^⊥ ⊆ U^⊥, which follows from ΣU ⊆ U. No Lean change;
the elaborated type is unchanged.

## RT-TriangulatedGenerationAndDecompositionsDictionary~1a/C03, RT-TriangulatedGenerationAndDecompositionsDictionary~1b/C04 (small correction) — applied

1.1(v) now gives the swindle in place, for any class 𝒮 closed under countable coproducts, Σ and extensions. It covers closure under cones and summands (W = ∐_ℕ(X ⊕ Y), X ⊕ W ≅ W, X = cone(W → X ⊕ W)) and why Coprod(𝒢[−∞, B]) is Σ-closed. 7.1(i) now cites "the swindle of 1.1(v)". No cycle remains.

## RT-TriangulatedGenerationAndDecompositionsDictionary~1a/C04, RT-TriangulatedGenerationAndDecompositionsDictionary~1b/C03 (small correction) — applied

5.1's Needs line gains 2.1, 3.2 (B_Y) and MinimalModelProgramDictionary §7.2 (Example). The Layer 5 Dependencies gain Layers 2–3 and §7.2, and the §§7.2, 7.4 contract adds the Layer 5 Example. 2.3's Needs line gains 2.2 (Checks), §E1.3 (Checks) and VStackSheavesAndLisseCategories §VS4.3 (Remark). A script scan found the last one, which the Layer 2 Dependencies also gain.

A script compared the roadmap and section citations in each section's text with its `*Needs:*`
line, for all 15 sections. Beyond the reviewers' items it found two more omissions in 2.3: §VS4.3,
used by the 2.3 Remark, and 2.2(ii), used by the second Check. Both were added. No other section
had an omission.

## RT-TriangulatedGenerationAndDecompositionsDictionary~1a/C05 (small correction) — applied

The bullet naming VStackSheavesAndLisseCategories, RefinedTraceMethods and AnalyticStacks moved, word for word, from "Downstream consumers" to "Narrower or neighbouring forms elsewhere" under Scope and ownership. The sentence is accurate: AnalyticStacks §2.7 and RefinedTraceMethods both state semiorthogonal decompositions on main. None of the three cites this roadmap.

## RT-TriangulatedGenerationAndDecompositionsDictionary~1a/N01 (format note) — applied

In the 9.1 Remark, "Thm 1.13 (sectorial descent, with generation by cocores)" becomes "Thm 1.13
(generation by cocores and linking disks)", the theorem's own title (GanatraPardonShende2024
line 475). No other occurrence of the wording was found.

## RT-TriangulatedGenerationAndDecompositionsDictionary~1a/N02 (format note) — applied

In 2.2(i), "by the five lemma" now reads "by the long exact sequence of Hom(a′, −)", using the counit bijections. A sentence adds the converse: given the triangles, Hom(a′, a) ≅ Hom(a′, X), so X ↦ a is right adjoint. The last sentence now ends "b = 0 and X ≅ a", which proves A = ^⊥(A^⊥).

## RT-TriangulatedGenerationAndDecompositionsDictionary~1a/N03 (format note) — applied

The HanlonHicksLazarev2024 reference no longer lists "Introduction (pp. 4–5)". It keeps Appendix C (pp. 59–60, footnote 10), the only locator the text uses. The `sources.toml` locator changed to match. The Introduction gives only an informal description of generation time (HanlonHicksLazarev2024 lines 183–187).

## RT-TriangulatedGenerationAndDecompositionsDictionary~1b/N01 (format note) — applied

The third Check of 4.1, "(ii) read at Y = Spec k", was folded into 4.1(ii) and deleted. 4.1(ii) now reads: A ⊠ D^b(coh(Spec k)) = A, since X × Spec k = X, objects of D^b(coh(Spec k)) are sums of shifts of O, p₂*O = O, and A is thick (2.2(i)).

## Checks run

- **Elaboration.** `lake env lean packages/TriangulatedGenerationAndDecompositionsDictionary/Suggested.lean`
  was run from the content checkout after the last edit. It printed 9 warnings, "declaration uses
  `sorry`", one per theorem, and no error. The `TauCeti.CategoryTheory.GrothendieckGroup.Triangulated.Basic`
  object file was already built.
- **Binder check.** I put `#check @name` for all 20 declarations in one scratch file and elaborated
  it once. I compared each elaborated type with its README statement. They are identical to the
  types before this round, since only docstrings changed. Every hypothesis the README asks for is
  an explicit binder: `[IsTriangulated C]` on the seven theorems that compose extensions,
  `[EssentiallySmall.{w} C]` and essential smallness of the components on the K₀ statements, and
  `(k)` `[Field k]` `[Linear k C]` `(hT : IsHomFinite k)` on the three Hom-finite statements.
- **Dependency check**, the command of the brief, verbatim output on the last run (content
  checkout at main `bca30b5`): `depcheck: 36 roadmaps, 134 edges, 0 problem(s)`. There is no
  UPWARD or CYCLE line. The unedited README gives the same line at that checkout. Against the
  earlier checkout both versions gave `37 roadmaps, 145 edges, 0 problem(s)`, so the change in
  counts comes from main, not from this round.
- **Gate**, on a scratch copy of the package, run after the last edit:
  `gate TriangulatedGenerationAndDecompositionsDictionary: set_option=0 … depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
- **Citation resolver** (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean
  name found nowhere. It did not check Mathlib or Tau Ceti names, because there are no pinned Lake
  packages on this host. No Lean name changed this round.
- **Gate failures listed in the brief:** none.
- **Repair pass (worker refusal "Suggested.lean: not elaborated — only 19 GB free … wants 20 GB").**
  The cause is the disk, not the deliverables. The disk still had 19 GB free during the repair. The
  one `TauCeti.*` import, `TauCeti.CategoryTheory.GrothendieckGroup.Triangulated.Basic`, already
  has its object file in the pinned Tau Ceti build, so no targeted build is needed. No package file
  was changed. Re-run results:
  - `lake env lean` on `Suggested.lean` gave the same 9 "declaration uses `sorry`" warnings and no
    error.
  - The `#check @name` file again elaborated all 20 declarations. Their types are identical to the
    earlier run apart from line breaks.
  - The dependency check again printed `depcheck: 37 roadmaps, 145 edges, 0 problem(s)`.
- **Second repair pass.** The package had been reset to its base, which is byte-identical to the
  base this round started from. The four deliverables (README, `Suggested.lean`, `sources.toml`,
  this report) were restored unchanged from the last submission. The new docstring and README
  locators were checked again in the sources: Neeman2024Acta Reminders 2.1, 2.4;
  AlonsoJeremiasSouto2003 (t1)–(t3); GorchinskiyOrlov2013 Remark 1.2; KuznetsovLunts2015 Def 2.1.
  The disk had 25–33 GB free. Results:
  - `lake env lean` exits 0 with the 9 "declaration uses `sorry`" warnings and no error.
  - A fresh `#check @name` file for the 20 declarations elaborates with no error, and its types
    match the earlier run exactly once whitespace is collapsed.
  - The dependency check gives the line quoted above.
  - The scratch gate gives `OK` with every count 0.
  - The resolver finds no citation or Lean name missing anywhere, at main `bca30b5` and 354 open
    heads.
  - `sources.toml` parses, with 23 entries, and `additions.json` is `{"additions": []}`.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(v) swindle: a class 𝒮 closed under countable coproducts, Σ and extensions is closed under cones and summands | 𝒮 = D^(≤0)(R); 𝒮 = {0}; X = k, Y = 0; negative control: {X ∈ D(k) with finite-dimensional total cohomology and even χ} | cone(R → 0) = ΣR ∈ D^(≤0); k ⊕ ∐_ℕ k ≅ ∐_ℕ k; the control is closed under Σ and extensions, contains k ⊕ k (χ = 2) but not k (χ = 1), and is not closed under ∐_ℕ | holds; countable coproducts are needed | new text |
| 1.1(v), Σ-closure of Coprod(𝒢[−∞, B]) | 𝒢 = {G}, B = 0 | Σ(Σ^(−i)G) = Σ^(−(i−1))G with i − 1 ≤ 0; {X : ΣX ∈ Coprod} contains 𝒢[−∞, 0] and is closed under ∐ (Σ is an equivalence) and under extensions | holds | new text |
| 2.2(i) sketch, both directions | A = 0, A = T, A = ⟨P₂⟩ (quiver 1 → 2), A = Perf(ℤ) ⊂ D(ℤ) | A = 0: b = X ∈ T = 0^⊥; A = T: b = 0; ⟨P₂⟩: Hom(P₂, b) = 0 for b the cone of ⊕Σᵐ P₂^(dₘ) → X; Perf(ℤ): no triangle for ⊕_ℕ ℤ, and no adjoint | consistent | wording |
| 2.2(ii) locator "for admissible A" | Kuznetsov2014 line 56–57 | gives ⟨A^⊥, A⟩ and ⟨A, ^⊥A⟩ from admissibility only | locator now matches | narrowed |
| 4.1(ii) A ⊠ D^b(coh Spec k) = A | Krah's phantom A ⊂ D^b(coh X); A = tri⟨E⟩ | p₁*a ⊗ p₂*(⊕ Σᵐ O^(nₘ)) = ⊕ Σᵐ a^(nₘ) ∈ A; thick⟨A⟩ = A since admissible ⇒ thick | holds | reason added |
| 7.1(i) Σ-closure of Coprod(A) | A = {ΣⁿR, n ≥ 0}; without ΣA ⊆ A: A = {ℤ} in D(ℤ) | first: Coprod = D^(≤0) ∋ ΣX; second: Coprod({ℤ}) = free modules in degree 0, ΣZ ∉ | hypothesis needed, as stated | wording |
| 7.1(iii) "aisle criterion for any iso-closed Σ-stable class" | U = D^(≤0)(ℤ); U = Add({Σⁿℤ, n ≥ 0}) (a wrong closure) | first: both sides true; second: U^⊥ = D^(≥1), and for X = ℤ/2 a triangle u → X → v would force u ≅ τ^(≤0)X = ℤ/2 ∉ U, so both sides false; the D(R) Check gives Coprod = D^(≤0) ≠ U | criterion true for both; the Check separates | sentence added |
| docstring locators | KuznetsovLunts2015 Def 2.1 (line 291); BondalOrlov1995 Def 2.4 (line 679); GorchinskiyOrlov2013 Remark 1.2 (line 86); Neeman2024Acta Reminder 2.1 (line 214) | each states the notion cited | match | relabelled |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 (Checks) | EnhancedDerivedSheaves §E1.3 | yes, main (heading `### E1.3`) | yes | the stable ∞-category D(k), via K-injectives; already in the Layer 2 Dependencies and the contract |
| 2.3 (Remark) | VStackSheavesAndLisseCategories §VS4.3 | yes, main (heading `### VS4.3.`) | yes | HN semiorthogonal decomposition on qc opens of Bun_G; already in the contract |
| 5.1 (Example) | MinimalModelProgramDictionary §7.2 | yes, at its open head | yes | del Pezzo threefolds, nodal ones included; it is earlier in the merge order |
| 5.1 (Remark) | MinimalModelProgramDictionary §1.1 | yes, at its open head | yes | unchanged citation, recorded for completeness |

## For the maintainer

- No Lean name changed and no declaration was added or removed. Other roadmaps can cite this one
  unchanged.
- No supplier addition: `additions.json` stays empty and `design/plan.json` is untouched.
- No new supplier edge: the edited and unedited READMEs give the same depcheck counts (134 edges at
  main `bca30b5`, 145 before). Every roadmap newly named in a
  `*Needs:*` line was already cited elsewhere in the README.
- Ownership: the round adds no construction. The swindle moved inside this roadmap, from 7.1(i)
  to 1.1(v). Tau Ceti's `isStableUnderRetracts_of_isClosedUnderCoproducts_nat` still needs
  closure under fibres, which Coprod(A) lacks, as 7.1(i) says.
- No suspicious instruction was found in either review.
