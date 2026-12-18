# Review of TriangularHopfClassification (pull request #6876 at 1cd6dd9)
**Verdict:** needs changes

**Summary.** Changes are needed: six findings, all P2. Mathematically, §2.4 claims minimality of the twisted `k[A]⋉ΛY` without the nondegeneracy of B, and Layer 3 uses two theorems nobody owns (a semisimple triangular Hopf algebra is a twisted group algebra, which rests on Deligne's theorem; and Larson–Radford). Beyond that: the nilpotent exponential and the exterior basis are already in the pinned Mathlib, `Suggested.lean` states none of the headline theorems although two are statable, the finite supergroup algebra is also built by another open roadmap, and no target carries a locator a reader can resolve. There are two small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — The last claim of §2.4 is false for a degenerate B: A-invariance alone does not make the minimal part of the twisted `k[A]⋉ΛY` the whole algebra

§2.4 (lines 215–217) says "If B is A-invariant, prove 𝓙_BJ_V is a twist in k[A]⋉ΛY and its minimal triangular part is the whole algebra." The twist claim is fine; the minimality claim needs B nondegenerate, and the sentence before it has just made nondegeneracy an "iff", so a reader takes this one as holding for every invariant B. Take A trivial, Y one-dimensional, B = 0: B is invariant, the twist is `1⊗1`, the R-matrix is `1⊗1`, and the minimal part is k, of dimension 1, inside ΛY of dimension 2. The sources assume it: AEG Proposition 3.4.1 has minimality of `(ΛV)^J` exactly when r is nondegenerate, and Etingof–Gelaki (Chevalley paper) Proposition 2.5 starts from a minimal `(A, R_A)`.

Write "If B is A-invariant, 𝓙_BJ_V is a twist in k[A]⋉ΛY; if B is moreover nondegenerate, its minimal triangular part is the whole algebra", and keep `A = 1, Y = k, B = 0` as a negative Check.

## R02 (P2) — Layer 3 uses that a semisimple triangular Hopf algebra is a twisted group algebra, and the Larson–Radford theorem; neither is a target, a supplier section or a pinned declaration

§3.3 (lines 255–262) asks to "construct its semisimple quotient and splitting, the central-type group twist" and to "prove u² = 1". An implementer of Layer 3 is stuck at both steps with the listed needs (§§0.3, 1.2, 2.1–2.4, 3.1–3.2, CoalgebraFiltrationsAndChevalley §§0.2, 2.1).

The first step is the theorem that a semisimple triangular Hopf algebra over k is `(k[G]^J, J₂₁⁻¹R_uJ)`. The sources take it from Etingof–Gelaki 1998, and say that it rests on Deligne's theorem: AEG, proof of Proposition 5.3.6 ("by [EG1, Theorem 2.1] … relying on Deligne's theorem"), and the Chevalley paper, proof of Proposition 2.4 ("by [EG1] and [EG2], A_s = ℂ[H]^J"). §2.3 of this roadmap classifies twists of a group algebra; it does not show that a semisimple triangular Hopf algebra is one. So the conditional classification of Layer 3 already needs a Deligne-type input, contrary to the layer guide ("Layer 4 uses Deligne to remove that hypothesis"). The second step, u² = 1, is AEG Remark 5.5.2, which uses S² = id on the semisimple quotient, that is Larson–Radford; AEG Proposition 5.3.6 uses the same theorem for semisimplicity of the coradical. No roadmap on main or open states Larson–Radford, and the pinned Mathlib does not.

Add a target for the semisimple case (the unconditional paper's Theorem 4.1; EGNO Proposition 9.9.28), with `*Needs:*` TannakianCategories §4.4, placed before §3.3 and listed in its needs; and add Larson–Radford (a finite-dimensional semisimple Hopf algebra in characteristic zero is cosemisimple with S² = id) as a target here, or as a section of a supplier added in this pull request. Then correct the layer guide's sentence on where Deligne enters.

## R03 (P2) — The nilpotent exponential and the increasing-subset basis of the exterior algebra are in the pinned Mathlib, and the roadmap states them as missing

§2.4 asks to "prove finite exponential addition, inverse and logarithm identities", "From Mathlib" lists "nilpotent-exponential" among what is missing, and `Suggested.lean` defines `nilpotentExp` and states `nilpotentExp_mul` and `nilpotentExp_mul_neg`. At the pin, `Mathlib/RingTheory/Nilpotent/Exp.lean` has `IsNilpotent.exp` on any ring that is a ℚ-module, with `IsNilpotent.exp_eq_sum` (the truncation at any N with `a ^ N = 0`), `IsNilpotent.exp_add_of_commute`, `IsNilpotent.exp_mul_exp_neg_self` and `IsNilpotent.isUnit_exp`. The two Lean theorems are those statements for an algebra over a field of characteristic zero. Likewise §0.1 asks to "supply its increasing-subset basis, homogeneous pieces … and dimension", and `Mathlib/LinearAlgebra/ExteriorAlgebra/Basis.lean` has `Module.Basis.ExteriorAlgebra`, a basis indexed by `Finset I`, with `basis_mul_of_disjoint` and `basis_mul_of_not_disjoint`; the grading is in `ExteriorAlgebra/Grading.lean`.

Delete `nilpotentExp` and its two theorems, cite the Mathlib declarations by name under "From Mathlib", and keep in §§0.1 and 2.4 only what Mathlib lacks (the logarithm; the parity action and the count 2^dimW if not derived; the super tensor identities).

## R04 (P2) — `Suggested.lean` states none of the headline theorems, although the antipode and odd-dimension theorems are statable at the pins

The file's four theorems are elementary facts about a representation, a natural number and a truncated exponential; none mentions a Hopf algebra, so the file cannot test the roadmap. The headline of §4.3 (for every finite-dimensional triangular Hopf algebra over an algebraically closed field of characteristic zero, S⁴ = id; if its dimension is odd it is semisimple) needs only Mathlib's `HopfAlgebra` and a structure for a triangular R-matrix. HopfBraidingAndDoubles writes that structure (`RMat`) natively in fourteen lines, and adding the field `comm (R) * R = 1` makes it triangular. This elaborates at the pins with `sorry` as the only warning:

    theorem antipode_pow_four {k H : Type*} [Field k] [IsAlgClosed k] [CharZero k] [Ring H]
        [HopfAlgebra k H] [FiniteDimensional k H] (_r : TriangularStructure k H) (h : H) :
        HopfAlgebra.antipode k (HopfAlgebra.antipode k (HopfAlgebra.antipode k
          (HopfAlgebra.antipode k h))) = h := by sorry
    theorem semisimple_of_odd … (_r : TriangularStructure k H)
        (hodd : Odd (Module.finrank k H)) : IsSemisimpleRing H := by sorry

State these two (and u² = 1 with the Drinfeld element, six more lines). In the module docstring, name the headlines that are not statable and the carrier each lacks: the septuple bijection of §§3.4 and 4.2 lacks the Hopf algebra H(G,W,A,Y,B,V,u), the realization theorem lacks the finite symmetric tensor category carrier.

## R05 (P2) — The Hopf superalgebra of a finite supergroup and the category Rep(G⋉W, u) are built here and, independently, in the open roadmap ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras

§§0.2 and 1.3 construct `k[G⋉W] = k[G]⋉ΛW`, its supermodules, and "its finite supergroup representation category" for `(G,W,u)` with u central acting by −1 on W. ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras §0.2 (pull request #7016, README lines 72–86) constructs, for the same data, "the Hopf superalgebra representing G ⋉ W" and Rep(G ⋉ W,u) with its symmetric monoidal structure. Neither README names the other, so the object has two owners and two implementations would follow. ExteriorBosonizationTensorCategories §0.1 (pull request #6871) similarly builds the parity automorphism and subset basis of the exterior algebra that §0.1 here asks for.

Settle one owner. This roadmap is the natural one for the supergroup algebra (it needs the Hopf structure, the other only its module category): say so under "Scope and ownership", naming the other roadmap's §0.2 as a consumer of §§0.2 and 1.3 here, and have that roadmap cite these sections; or cite its §0.2 here and drop the duplicate construction.

## R06 (P2) — No target carries a locator, and the reference list locates results by labels of the TeX source that no printed or PDF copy shows

The nineteen sections cite no theorem number, and References gives labels such as `kostantf`, `cores0`, `main1`, `p6`, `main7`. A reader holding the journal or arXiv PDF cannot find any of them, so no stated result can be checked against its source; §§2.2–2.3 have no source in the list at all (the semisimple inputs are Etingof–Gelaki, IMRN 2000, and Movshev). The locators, as read in the arXiv PDFs:

- §0.3: AEG Corollary 2.3.5 and Theorem 5.2.1. §1.1: AEG Theorem 3.1.1. §1.2: AEG Proposition 3.2.1, Theorem 3.3.1, Corollaries 3.3.2–3.3.3. §2.4: AEG Proposition 3.4.1 and Lemma 5.3.2. Sweedler Checks: AEG Example 3.4.2.
- §3.1: Chevalley paper Definition 2.1. §3.2: its §2 construction and Proposition 2.5. §3.3: its Propositions 2.4 and 2.6; AEG Theorem 5.1.1. §3.4: its Theorem 2.2 and Proposition 2.7. §4.4: its Proposition 3.1 and the two types of data of §3. §4.5: its Remark 3.2.
- §4.1: unconditional paper Theorem 3.1, Corollary 3.2, Theorems 4.3 and 5.1, Remark 5.3. §4.2: its Theorems 4.4 and 5.2. §4.3: its Theorem 4.6.

Put each at its claim, replace the labels in References by these numbers, and add the two missing sources with locators (EGNO Corollary 7.12.24 and Proposition 9.9.28 cover both for a reader without the papers). AEG and the Chevalley paper are stated over ℂ; say once that the arguments are used over k as the unconditional paper does.

## C01 — The two remaining theorems of `Suggested.lean` ask an implementer for nothing

`parity_one_forces_subsingleton` is `w = −w` in a module over a field of characteristic zero, and `odd_dimension_forces_no_odd_part` is that `|G|·2^m` odd forces `m = 0`; the latter closes with `Nat.even_pow` and `Even.mul_left` in two lines, and its `[Group G]` is unused, as is `hN` in `nilpotentExp_mul_neg` (for N = 0 the ring is zero). The file's docstring calls them "basic controls". Move them to the README as Checks of §§1.3 and 4.3, or mark them as sanity checks beside the headline statements of R04.

## C02 — The description pins the open supplier at a head it has left

The description says CoalgebraFiltrationsAndChevalley is "explicitly unmerged in #6418 at head a6dcfe1546798104a14daad09874aaea3e35cc9b". That pull request is now at 8f5d515; §§0.2, 1.2 and 2.1 are still there under the same numbers and subjects. Drop the hash or update it.

## N01 — Form of `Suggested.lean`

The four theorems have no docstring, `universe z` is unused, and the module docstring's title is not "…: target signatures".

## Questions for the author

- §2.3 asks for "the symmetric-twist coboundary theorem" with needs §§2.1–2.2 and QuasiHopfAlgebrasAndTwists §2.2 only. The Chevalley paper (proof of Proposition 2.7) takes it from Etingof–Gelaki, IMRN 2000, which I could not read; EGNO Theorem 9.9.26(ii) suggests it is uniqueness of the symmetric fibre functor. Is a Tannakian input missing from the needs of §2.3, and which section would supply it?
- CoalgebraFiltrationsAndChevalley §§0.2 and 1.2 are stated for ordinary coalgebras. Does §0.3 apply them to the underlying ordinary coalgebra of a Hopf superalgebra, or does it need super versions that nobody states?

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 Check, super tensor | one odd x | `(x⊗1)(1⊗x) = x⊗x`, `(1⊗x)(x⊗1) = −x⊗x`; ordinary sum `2x⊗x` | true | none |
| 0.1 exterior basis | Mathlib at pin | `Module.Basis.ExteriorAlgebra` indexed by `Finset I` | duplicate | R03 |
| 0.2 supergroup algebra | G = 1, W = 0; C₂, W = sign | dim 1; dim 2·2 = 4; S² = id (AEG Ex. 2.3.2) | true; second owner | R05 |
| 0.3 finite super Kostant | AEG Cor. 2.3.5 | `H = ℂ[G(H)]⋉ΛV`, V primitives, odd | matches | locator, R06 |
| 1.1 parity correspondence | AEG Thm 3.1.1 | `Δ̃h = Δ₀h − (−1)^p(h)(u⊗1)Δ₁h`, Δ₀ ∈ H⊗H₀; `S̃h = u^p(h)Sh` | matches | R06 |
| 1.2 R and twist transport | AEG Thm 3.3.1, Prop. 3.2.1 | `𝓡 = (R₀+(1⊗u)R₁)R_u`; `J = 𝓙₀ − (g⊗1)𝓙₁`; rank ≤ 2 ⇔ cocommutative (Cor. 3.3.3) | matches | R06 |
| 1.3 Check | C₂ with sign line; trivial | dim 4 Sweedler (AEG Ex. 3.4.2); dim 1 | true | none |
| 2.1 minimal part, R-rank | R_u, u ≠ 1 | tensor rank 2 = dim k[C₂]; S(B) = H for triangular, so dim H_R = rank R | consistent | none |
| 2.2 central type | C₂×C₂ Pauli | ZX = −XZ, dim 2, 2² = 4, twisted algebra M₂ | true | source missing, R06 |
| 2.3 minimal group twists | — | symmetric-twist theorem: source not read | open | question |
| 2.4 odd exponential | Y = k, B = λx⊗x; A = 1, B = 0 | `(x⊗x)² = 0`, `exp(B/2) = 1+λx⊗x/2`, flip B = −B, `J₂₁⁻¹J = exp B`; B = 0: minimal part dim 1 ≠ 2 | last claim false | R01, R03 |
| 3.1 septuples | Chevalley paper Def. 2.1; Y = 0 | seven conditions agree; `0* → 0` bijective | matches | R06 |
| 3.2 construction | its §2 | twist `e^(B/2)J_V`, modification by u, Drinfeld element u (proof of Prop. 2.7) | matches | R06 |
| 3.3 inverse | its Prop. 2.4, 2.6; AEG 5.3.6 | semisimple quotient = `ℂ[H]^J` by EG1 Thm 2.1 (Deligne); u² = 1 by Larson–Radford | inputs unowned | R02 |
| 3.4 bijection | its Thm 2.2, Prop. 2.7 | bijection on isomorphism classes, triangular isomorphisms | matches | R06 |
| 4.1 Deligne, Chevalley | unconditional paper Thm 3.1, Cor. 3.2, 4.3, 5.1 | growth `length(X^⊗n) ≤ (dim X)^n`; finite ⇒ finite supergroup type; Rep(G_a) excluded (Rem. 5.3) | matches | R06 |
| 4.2 classification, realization | its Thm 4.4, 5.2 | bijection without Chevalley; rank ≤ 2 model | matches | R04, R06 |
| 4.3 u² = 1, S⁴ = id, odd | its Thm 4.6; Sweedler | `|G|·2^m` odd ⇒ m = 0, |G| odd, u = 1; Sweedler S²x = −x, S⁴ = id | true; statable | R04 |
| 4.4 minimal, minimal pointed | Chevalley paper Prop. 3.1, §3 | minimal ⇔ Y = W, G = ⟨A,u⟩; pointed ⇔ also G abelian; data (G, φ, n), n_g = n_(g⁻¹), φ(g,g) = −1 | matches | R06 |
| 4.5 finiteness | its Remark 3.2; non-minimal case | only continuous parameter is B, unique up to isomorphism; non-minimal excluded by source too | matches | R06 |
| `nilpotentExp_mul` | N = 0, 1, 2 (b = c, b² = 0) | zero ring; 1·1 = 1; `(1+b)² = 1+2b` both sides | true, in Mathlib | R03 |
| `parity_one…`, `odd_dimension…` | G = 1; m = 0, 1 | `w = −w ⇒ w = 0`; `c·2` even | true, trivial | C01 |
| scope remark, sVec in char 3 | — | global dimension 2 ≠ 0 mod 3; odd-line braiding −1 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | HopfologicalAlgebra §7.3 | main | yes | super case `G = ℤ/2`, Hopf objects |
| 0.2 | HopfologicalAlgebra §3.1 | main | yes | `SmashProduct.lift_unique` |
| 0.3 | CoalgebraFiltrationsAndChevalley §§0.2, 1.2 | open, #6418 | yes for ordinary coalgebras | question on the super use |
| 1.2 | HopfBraidingAndDoubles §§1.1, 2.1 | main | yes | R-matrix, triangular, Drinfeld element |
| 1.2 | QuasiHopfAlgebrasAndTwists §§2.1–2.2 | main | yes | same `Δᴶ = J⁻¹ΔJ`, same twist identity, `Rᴶ = J₂₁⁻¹RJ` |
| 1.3 | HopfBraidingAndDoubles §0.1 | main | yes | |
| 2.1 | HopfBraidingAndDoubles §§0.2, 1.1 | main | yes | |
| 2.2 | InductionRestriction §§7.2–7.4 | main | yes | `TauCeti.IsProjectiveRep` at the pin |
| 2.3 | QuasiHopfAlgebrasAndTwists §2.2 | main | yes | gauge equivalence |
| 3.2 | CoalgebraFiltrationsAndChevalley §2.1 | open, #6418 | yes | Chevalley property |
| 3.3 | CoalgebraFiltrationsAndChevalley §§0.2, 2.1 | open, #6418 | partly | not the semisimple-case theorem, R02 |
| 4.1 | TannakianCategories §4.4 | main | yes | moderate growth, super fibre functor over k |
| 4.1 | FiniteTensorAndExactModuleCategories §0.1 | main | yes | |
| 4.1 | CoalgebraFiltrationsAndChevalley §2.1 | open, #6418 | yes | |
| 4.2 | HopfBraidingAndDoubles §§0.1, 1.1 | main | yes | |
| 4.5 | InductionRestriction §§7.2–7.4 | main | yes | |

- Downstream use: classification (unconditional paper Theorem 4.4), 6 clauses: triangular Hopf algebra and isomorphism → HopfBraidingAndDoubles §1.1; septuple and its isomorphisms → §3.1; H(S) → §3.2; injectivity → §3.4; surjectivity under Chevalley → §3.3, whose semisimple step has no provider (R02); Chevalley → §4.1.
- Downstream use: u² = 1, S⁴ = id, odd ⇒ semisimple (Theorem 4.6), 4 clauses: triangular structure → HopfBraidingAndDoubles §§1.1, 2.1; model → §4.2; dimension `|G|·2^dimW` → §3.2; semisimple ⇔ W = 0 → §4.3. Statable in Lean, absent (R04).
- Downstream use: realization (Theorem 5.2), 3 clauses: finite symmetric tensor category → FiniteTensorAndExactModuleCategories §0.1; finite supergroup → §4.1 with TannakianCategories §4.4; rank ≤ 2 model → §§1.2–1.3.
- Source locators checked against the text: 27, in three arXiv PDFs and EGNO.
- Library declarations opened at the pin: `IsNilpotent.exp` and five theorems (`Mathlib/RingTheory/Nilpotent/Exp.lean`), `Module.Basis.ExteriorAlgebra` (`Mathlib/LinearAlgebra/ExteriorAlgebra/Basis.lean`), `TauCeti.IsProjectiveRep`; no R-matrix structure in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 16 (table above), 12 on main, 4 at the head of #6418.
- Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; the eight elaborated signatures were compared with the README, none lost a binder. The scratch statements of R04 elaborate.
- Overlap check: read ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras, IsocategoricalFiniteGroups, ExteriorBosonizationTensorCategories, CoalgebraFiltrationsAndChevalley, HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists; the finite supergroup Hopf superalgebra and Rep(G⋉W,u) are shared with the first (no single owner, R05); the exterior subset basis with the third (owner: Mathlib, R03); IsocategoricalFiniteGroups §1.1 treats only cocommutative twists and shares nothing owned here.
- Ownership against open pull requests was checked through the search over all open heads, not only the listed checkouts.

Source independence: 11 passages compared with 3 sources, none shared beyond formulas and the list of septuple conditions; largest share AEG, 10 of 24 locators; contents compared with AEG (§§2–8): independent.
Research link: The headline targets are Theorems 4.4, 4.6 and 5.2 of Etingof–Gelaki (2003), built on Andruskiewitsch–Etingof–Gelaki (2001), Etingof–Gelaki (2001) and Deligne (2002); EGNO (2015) Remark 9.11.7 records the classification. Rests on the sources read.
Scope: mainstream mathematics — Michigan Math. J. 49 (2001) 277–298; Math. Res. Lett. 8 (2001) 249–255; Moscow Math. J. 3 (2003) 37–43; Deligne, Moscow Math. J. 2 (2002). The first from the 2003 paper's bibliography, the next two from Crossref; none is by the pull request's author.

## Not verifiable

- Etingof–Gelaki, IMRN 2000, and Movshev 1994 (the inputs of §§2.2–2.3): not in the reference list and not read; checked only through the citing papers and EGNO Proposition 9.9.28.
- Kostant 1977 (the general super theorem behind §0.3): not read; AEG Corollary 2.3.5 and its proof in AEG §5.2 were.
- Deligne 2002: read only as TannakianCategories §4.4 and the unconditional paper's §3 report it.

## Source issues

- **Error** in Etingof–Gelaki, arXiv:math/0202258v3 at Theorem 5.4, p. 7: the source says a symmetric fusion category of nonzero global dimension in characteristic p is equivalent, as a symmetric category, to representations of a finite group; it should be representations of a finite group with the symmetry possibly modified by a central involution, as in its Corollary 3.2; affects a stated result.

## For the human reviewers

- none
