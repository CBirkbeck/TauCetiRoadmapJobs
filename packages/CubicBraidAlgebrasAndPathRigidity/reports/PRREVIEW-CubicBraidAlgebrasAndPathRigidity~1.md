# Review of CubicBraidAlgebrasAndPathRigidity (pull request #6759 at 833bfaf)

**Verdict:** needs changes

**Summary.** Changes are needed, on four points; no stated mathematical result was found false. The Lean file states none of the roadmap's headline theorems although the word-basis ranks 24 and 648 and the matrix rigidity theorem are statable at the pins; §2.2 asks for generator matrices that its only cited source does not contain; §§5.1–5.2 use ribbon categories and the G₂ fusion ring with no cited provider; and the categorical braid actions and the four-object example are planned a second time in the open G2TensorCategoryReconstruction roadmap. There are four small corrections and three format notes, and two points for the human reviewers (the main sources are 2025 preprints; an author line with an e-mail address).

## R01 (P2) — `Suggested.lean` states no headline theorem, although the rank theorem of §1.1 and the rigidity theorem of §3.2 are statable at the pins.

The file's only theorem is idempotence of a Lagrange projector for a free matrix `M` with a cubic annihilator. It mentions no braid group, no cubic quotient and not even the structure `AB2Data` declared above it, so an implementer who proves it has tested nothing the roadmap builds, and the header names no headline as not statable.

The headlines are statable. In a probe file, with `import Mathlib.Algebra.RingQuot`, `Mathlib.Algebra.MonoidAlgebra.Basic`, `Mathlib.LinearAlgebra.Dimension.Free` and the pinned `TauCeti.GroupTheory.SpecificGroups.Braid.Basic`, the following elaborates with `sorry` as the only warning:

```lean
inductive CubicRel (R : Type*) [CommRing R] (n : ℕ) (l1 l2 l3 : R) :
    MonoidAlgebra R (BraidGroup n) → MonoidAlgebra R (BraidGroup n) → Prop
  | cubic (i : Fin (n - 1)) : CubicRel R n l1 l2 l3
      ((MonoidAlgebra.of R _ (BraidGroup.sigma i) - algebraMap R _ l1) *
       (MonoidAlgebra.of R _ (BraidGroup.sigma i) - algebraMap R _ l2) *
       (MonoidAlgebra.of R _ (BraidGroup.sigma i) - algebraMap R _ l3)) 0
abbrev CubicQuot (R : Type*) [CommRing R] (n : ℕ) (l1 l2 l3 : R) :=
  RingQuot (CubicRel R n l1 l2 l3)
theorem rank4 (R : Type*) [CommRing R] [Nontrivial R] (l1 l2 l3 : Rˣ) :
    Module.Free R (CubicQuot R 4 (l1 : R) l2 l3) ∧
      Module.finrank R (CubicQuot R 4 (l1 : R) l2 l3) = 648 := by sorry
```

The same holds for the three-strand rank 24, and for §3.2 on matrices: for `A`, `T = Matrix.diagonal x` with `x` injective, `A * T * A * T = δ • 1`, the cubic relation, `((A - l1 • 1) * (A - l2 • 1)).rank = 1` and the two families of denominator conditions, the conclusion `Algebra.adjoin F {A, T} = ⊤` elaborates. The smallest change: state the rank theorems of §1.1 and the generation (or uniqueness up to diagonal conjugation) theorem of §3.2 on `AB2Data`, and say in the header which headlines are not statable and what each lacks (the B₄ classification of §§2.2 and 4.3 needs the regular modules; §5.2 needs the Deligne product). The projector statement can stay as a marked sanity check.

## R02 (P2) — §2.2 asks for the generator matrices of the six-, eight- and nine-dimensional regular modules, and the source it cites contains none.

§2.2 says "Construct all 24 regular modules" with "generator matrices as data with certified equations" (lines 155–168) and gives "[B4], §§1.4–1.7 and Table 1". An implementer who opens those sections finds labels, dimensions, central scalars, weights and restrictions, and no matrix. Section 1.7(c) of [B4] says the 6-, 8- and 9-dimensional representations were determined by Broué–Malle and Malle–Michel and refers to Marin–Wagner, *A cubic defining algebra for the Links–Gould polynomial*, Section 4.4, Table 4, for the explicit matrices; Theorem 1.8 of [B4] is quoted from Malle–Michel. The computations that Layer 4 rests on (Lemmas 2.1(b), 2.3 and 2.4 of [B4]) are explicit calculations in those matrices, so §§4.1–4.3 inherit the gap.

The smallest change: cite in §2.2 a source that contains the matrices, with its locator, and add it to the References (I have not opened Marin–Wagner or Malle–Michel; the locator above is the one [B4] gives), or describe the route by which the roadmap constructs these modules without them.

## R03 (P2) — §§5.1 and 5.2 use ribbon categories, the rank-one braiding and twist, and the G₂ fusion ring, and their Needs lines name no provider for them.

§5.1 opens "For an actual semisimple ribbon category with a marked generating object V, construct the braid action on every Hom(Y,V⊗ⁿ)" and uses twist scalars and decomposition maps, yet its Needs line is "§§2.2, 3.2, 4.3" (line 289): nothing supplies the ribbon category, its braiding and twist, or semisimple decompositions. §5.2 says "Compare it explicitly with the k=−2 G₂ fusion ring" and uses the braiding scalars `r₁, r_X` of the even-label SL₂ category, while it cites only QuantumGroupsAtRootsOfUnity §§10.1, 10.2, which give the rank-one simple objects, fusion rules and the Temperley–Lieb comparison.

Providers exist and can be cited: the pinned `TauCeti.RibbonCategory` (TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean) and `TauCeti.BalancedCategory`; QuantumGroupsAtRootsOfUnity §§2.2–2.3 for the braiding and twist and §9.2 for the fusion category; QuantumGroupsAtRootsOfUnity §9.5 (the Kac–Walton formula) for the G₂ fusion ring at ℓ = 10, or a definition of that four-object ring in §5.2 with the locator [G2] §1.5. Add them to the two Needs lines.

## R04 (P2) — The braid actions on `Hom(Y,V⊗ⁿ)` with their path spaces, and the four-object ring with its two-strand failure, are planned here and again in G2TensorCategoryReconstruction.

G2TensorCategoryReconstruction (pull request #6762, a new roadmap that names this one as supplier) says in its §0.2 "Construct the braid actions both on V⊗ⁿ and on Hom(Y,V⊗ⁿ)" together with path sets and endpoint multiplicity spaces, with Needs "§0.1" only; this roadmap's §5.1 (lines 291–296) constructs the same action and the two-step path spaces. Its §4.2 constructs "the full k=−2 based ring on 1,V,A,B" and proves that the B₂ map fails to generate `End(V²)` "as in the cubic supplier", without citing §5.2 here in its Needs, and its §4.1 constructs the Fibonacci category a second time by F-matrices while §5.2 here constructs it from the even-label SL₂ category. Each object then has two owners and two constructions that nothing relates.

One owner is needed. This roadmap is the earlier one, and #6762 already cites §5.1 from its §§2.1–2.2, so the smallest settlement is that §§5.1–5.2 stay here as written and #6762 §§0.2 and 4.2 cite them instead of constructing again. The alternative is to state §5.1 here for a given braid representation with a path basis (which is all that Layers 2–4 need) and leave the categorical construction and the four-object example to #6762. Say which in the description, so that the two pull requests agree.

## C01 — Four locators into Marin's paper are TeX labels or point at the wrong section.

§1.1 cites "[M], introductory theorem, §§3–5, Theorem labeled theodecA4 and Corollary labeled corA4B72" (lines 109–110). A reader of the arXiv PDF cannot find a label. The statements are Theorem 1.2 (the bases and ranks 3, 24, 27, 648, 72), Theorem 3.2 (three strands), Theorems 4.1 and 4.7 with Proposition 4.8 (the 27 generators over A₃) and Corollary 5.12 (72 generators over ⟨s₁,s₃⟩), with Corollary 1.3 for the injectivity of the tower. §0.1 cites "[M], §2" for the quotient; §2 of [M] is preliminaries, and the algebra `Aₙ` and its coefficient ring are defined in §1.

## C02 — The assertion that §5.2 refutes is in version 1 of [G2] only; the current arXiv version already restricts it.

§5.2 records "a concrete failure of the all-n assertion in [G2] Theorem 5.10 under its Definition 1.4 at k=−2", and the References pin arXiv:2510.09922v1. That is correct for v1: its Theorem 5.10 and Lemma 1.5(a),(c) include k ≥ −2, and equal braided Fibonacci factors give equal scalars on the two mixed channels. In v3 the surjectivity theorem is Theorem 5.5 and is stated for k ≥ 1, Lemma 1.5(c) claims only the fusion rules of a product of two Fibonacci categories, and Definition 1.4 requires a ribbon category; there is no Theorem 5.10. A reader who opens the current version finds neither the theorem number nor the error. Add a clause saying that the failure concerns v1 and that later versions restrict the theorem to k ≥ 1; the pull request's description ("This corrects the finite-level source assumption") would say the same.

## C03 — The hypothesis `l1 ≠ l2` of `projectorZero_idempotent` is not needed.

From `(M − l0)(M − l1)(M − l2) = 0` one gets `(M − l1)(M − l2)·M = l0·(M − l1)(M − l2)`, hence `((M − l1)(M − l2))² = (l0 − l1)(l0 − l2)(M − l1)(M − l2)`, which is the claim after dividing; only `l0 ≠ l1` and `l0 ≠ l2` are used, and the statement holds with `l1 = l2`. This matches §3.2, which assumes only `(λ₁−λ₃)(λ₂−λ₃) ≠ 0`. Drop `h12`. Likewise the field `braid` of `AB2Data` follows from `central` (conjugate `ATAT = δ` by `A`); keep it if it is meant as a convenience, and say so.

## C04 — The group that §3.1 constructs is already in the pinned Tau Ceti.

§3.1 says "Construct the presented affine braid group on σ,τ with στστ=τστσ". At the pin this is `TauCeti.ArtinGroup (CoxeterMatrix.B 2)` (TauCeti/GroupTheory/Coxeter/Artin.lean; `CoxeterMatrix.B` in Mathlib/GroupTheory/Coxeter/Matrix.lean), the same construction that defines `TauCeti.BraidGroup`. Name it in §3.1 and its Needs line, and construct only the homomorphism to `Bₙ₊₁`.

## N01 — Form of the Lean file.

The declarations live in `TauCeti.CubicBraidPrototype`, the library's own namespace, where a later library declaration of the same name would clash; the roadmap's namespace is `TauCetiRoadmap.CubicBraidAlgebrasAndPathRigidity`. The header is a plain comment and the theorem has no docstring.

## N02 — Two phrases a reader cannot resolve.

"an independent ordinary-tensor invariant" (§5.2, line 334) uses a term that is neither standard nor defined: say that the global dimension 5+5φ separates Fib⊠Fib from the product of the two inequivalent rank-two categories, whose global dimension is 5. "with its hypotheses rechecked block by block" (§5.1 References) describes work on the text, not a locator.

## N03 — The last reference is cited nowhere.

Etingof–Gelaki–Nikshych–Ostrik §§4.6–4.7, 8.2 and 8.18 appears in the References and in no section; cite it where it is used (the Deligne product and ribbon structure of §5.2, presumably) or drop it.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 cubic quotient and Marin's presentation | expand `(σ−λ₁)(σ−λ₂)(σ−λ₃)`; n = 1, 2 | `σ³ = e₁σ² − e₂σ + e₃`, so a = e₁, b = −e₂, c = e₃; n = 1 gives R; ring ℤ[a,b,c,c⁻¹] as M line 32 | agrees | C01 (locator §2) |
| 0.2 full twists and γₙ | n = 1, 2; identity (3.5) | γ₁ = 1, γ₂ = σ₁²; σ₁γ₁σ₁γ₁ = σ₁² = γ₂γ₁; γₙ₊₁ = σₙγₙσₙ | agrees with B4 lines 84–85, 574 | none |
| 0.2 transpose model | ρ(b)ᵀ versus ρ(rev b)ᵀ | (ρ(ab))ᵀ = ρ(b)ᵀρ(a)ᵀ: anti-representation; with reversal a representation; relations palindromic | agrees (B4 Remark 1.3) | none |
| 1.1 word bases | sizes | 3; 3+2·9+3 = 24; 648/24 = 27; 648/9 = 72 | agrees with M Theorem 1.2 (lines 75–85), Cor 1.3 | C01 |
| 1.2 Lagrange projectors | Pᵢ² with cubic relation | `((M−l1)(M−l2))² = (l0−l1)(l0−l2)(M−l1)(M−l2)` | idempotent; `l1 ≠ l2` unused | C03 |
| 2.1 three-strand modules | squared dimensions; twist scalar | 3·1+3·4+9 = 24; scalar³ = det⁶ gives (λ₁λ₂λ₃)² on the 3-dim module; locus λᵢ²+λⱼλₖ | agrees with B4 Thm 1.4; G2 v1 Thm 2.2 prints λᵢ²+λᵢλₖ | none |
| 2.2 four-strand table | counts; central scalars | 3+3+7+6+3+2 = 24; 3+12+63+216+192+162 = 648; scalar^dim = det¹² for dims 8, 9 | agrees with B4 Table 1 | R02 |
| 3.1 AB₂ path representation | inverse entries | A⁻¹ = TAT/δ, entries xᵣxₛaᵣₛ/δ; δ = Δ²ₙ₋₁(λ)Δ²ₙ₊₁(ν) | agrees with B4 (3.4), Lemma 3.1 | C04 |
| 3.2 rigidity, dᵣ ≠ 0 | n = 1; n = 2; K₃ three-dim block | n=1: b = (λ₁−λ₃)(λ₂−λ₃)/λ₃, d = 1; n=2: d₁ = −(λ₃x₂+λ₁x₁)/((x₁−x₂)(λ₃−λ₁)) = (3.6); K₃: zeros of dᵢ(λ₃) all excluded by the hypotheses | agrees | none |
| 3.2 uniqueness and generation | rank-one P with nonzero diagonal | conjugating by diag(v) gives Pᵣₛ = dₛ; all entries vᵣwₛ ≠ 0, distinct xᵣ give matrix units | agrees | none |
| 4.1 exceptional loci | block scalars mod p | λᵢ² = θλⱼλₖ: scalars of {λⱼλₖ}, 9_θ, 8, {λᵢ} all equal (λⱼλₖ)⁶; λᵢ³ = λⱼ²λₖ: all equal λᵢ¹² | agrees with B4 Table 2, §4.5 | none |
| 4.2 single-locus simples | Table 3 dims against Lemmas 4.2, 4.3 | 8 = 5+3, 8 = 7+1, 9 = 7+2, 9 = 6+3 | agrees | none |
| 4.3 exhaustion | table numbers | intro says Tables 1 and 3, Theorem 4.7 says 1 and 2 (B4 lines 52, 1053) | README's reading correct | none |
| 5.1 interfaces | Needs against text | uses ribbon category, twists; Needs lists §§2.2, 3.2, 4.3 only | provider missing | R03, R04 |
| 5.2 four-object product | ring; scalars; dimension; P₊,₋₂ | V² = 1+V+A+B; VA = V+B; mixed scalars r_X r₁ = r₁ r_X; (2+φ)² = 5+5φ; G₂ side: [2,0]⊗V = [1,1]+[1,0] | agrees; fails G2 v1 Thm 5.10 | C02, R03 |
| Lean `projectorZero_idempotent` | one-tactic probe; l1 = l2 | `rfl`, `simp`, `ring`, `noncomm_ring` leave goals; true with l1 = l2 | not a headline | R01, C03 |
| Lean probe: ranks 24, 648; generation | probe elaboration | elaborates, `sorry` only | statable | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | QuantumGroupsAtRootsOfUnity §10.1 | yes (main) | yes: even-label simple objects and fusion rules, ℓ = 5 gives X² = 1 + X | braiding and twist are §§2.2–2.3, not cited (R03) |
| 5.2 | QuantumGroupsAtRootsOfUnity §10.2 | yes (main) | yes: Temperley–Lieb comparison and braiding | G₂ ring needs §9.5 (R03) |
| 5.2 | PivotalSpherical §6.1 | yes (main and head) | yes: squared norms | none |
| 5.2 | PivotalSpherical §6.2 | yes (main and head) | yes: global dimension | none |
| 5.2 | PivotalSpherical §6.4 | yes (at this head) | yes: braided and ribbon product, product of squared norms | text added by this pull request |

- Downstream use: non-surjectivity of ℂ[B₂] → End(V²) for Fib⊠Fib (§5.2), 5 clauses: Fib → QuantumGroupsAtRootsOfUnity §10.1; ribbon Deligne product → PivotalSpherical §6.4; braiding scalars → no cited provider (R03); B₂ ≅ ℤ → `TauCeti.BraidGroup.exponentSum_bijective_two`; G₂ ring at k = −2 → no cited provider (R03).
- Downstream use: matrix generation for a two-step block (§3.2, consumed by G2TensorCategoryReconstruction §2.2), 6 clauses: AB₂ relation and δ → §3.1; distinct xᵣ → hypothesis; cubic relation → §0.1; rank-one projector → §1.2; denominators → hypotheses; generation → §3.2.
- Source locators checked against the text: 31 (B4 23, M 5, G2 4 in v1 and v3, R 1, O 1 by section title and statement).
- Library declarations opened at the pin: `TauCeti.BraidGroup`, `sigma`, `strandIncl`, `exponentSum_bijective_two` (GroupTheory/SpecificGroups/Braid/Basic.lean); `TauCeti.ArtinGroup` (GroupTheory/Coxeter/Artin.lean); `CoxeterMatrix.B`; `TauCeti.RibbonCategory`, `TauCeti.BalancedCategory`; no cubic quotient, full twist or braid action on tensor powers found in Tau Ceti.
- Cross-roadmap citations resolved: 5 of 5.
- `#check`-level comparison of the four elaborated signatures with the README: no binder lost; the README names none of the four declarations.
- Dependency check: `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside this folder and PivotalSpherical.
- Automatic checks: all passed; `Suggested.lean` elaborates with `sorry` as the only warning.

Overlap check: read G2TensorCategoryReconstruction (#6762), G2PolynomialRecognitionAndDeformations (#6755), TypeAFusionReconstruction (#6695), QuantumGroupModularData (main), GeometricTopology §4.5 (main); braid actions on Hom(Y,V⊗ⁿ), path spaces, the k = −2 ring and the Fibonacci category are shared with #6762 and should be owned here or there (R04); GeometricTopology states that it introduces no generic cubic Hecke algebra; nothing else shared.

Source independence: 9 passages compared with 3 sources (B4, M, G2), none shared beyond formulas; largest share B4, 23 of 35 locators; contents compared with B4: independent (Layers 0–1 come from M, Layer 4 merges B4 §2.4 and §4, and the order 3.2 → 4.1 → 4.2 → 4.3 is forced by the Needs lines).

Research link: Layers 1–4 state Marin's freeness theorem for the cubic Hecke algebras of G₄ and G₂₅ (2012) and the Martirosyan–Wenzl classification of diagonalizable simple B₄-modules (2025 preprint), used in their reconstruction of G₂ tensor categories (2025 preprint); rests on B4 §5.2 and the README's opening.

## Not verifiable

- The generator matrices of the 6-, 8- and 9-dimensional modules (Marin–Wagner §4.4 Table 4; Malle–Michel): not cited by the README and not opened.
- The closed forms for b(r,3) and dᵣ(λ₃) for n ≥ 3: they rest on Lemmas 5.5–5.6 of Wenzl, *On tensor categories of Lie type E_N*, not opened; checked here for n = 1, 2 and against the n = 3 example of B4 §3.6 only.
- Etingof–Gelaki–Nikshych–Ostrik §§4.6–4.7, 8.2, 8.18: cited by no section, not compared.

## Source issues

- **Error** in G2 (arXiv:2510.09922v1) at Theorem 5.10 with Lemma 1.5(c), p. 29 and p. 8: the source says braid surjectivity holds for every type G₂,ₖ with k ≥ −2 and that type G₂,₋₂ is a product of the two inequivalent Fibonacci categories; it should be restricted to k ≥ 1, since Fib⊠Fib with equal braided factors has two equal mixed scalars; affects a stated result; corrected in print at arXiv v3, Theorem 5.5 and Lemma 1.5(c).
- **Misprint** in G2 (arXiv:2510.09922v1) at Theorem 2.2: the source says K₃ fails to be semisimple on λᵢ²+λᵢλₖ = 0; it should be λᵢ²+λⱼλₖ = 0, as in its own table of §2.3 and in B4 Theorem 1.4; affects nothing.
- **Misprint** in B4 (arXiv:2510.09928v1) at Theorem 4.7, p. 28: the source says Tables 1 and 2 list all simple representations; it should be Tables 1 and 3, as in Theorem C of its introduction; affects nothing.
- **Misprint** in B4 (arXiv:2510.09928v1) at Lemma 2.4(a), p. 12: the source says the nine-dimensional module labelled θ fails on λᵣλₛ = θλₜ²; it should be λₜ² = θλᵣλₛ, as in Table 2, Lemma 4.3 and §4.5, which the central scalar θλ₁⁴λ₂⁴λ₃⁴ confirms; affects nothing.

## For the human reviewers

- Scope: 27 of the 35 locators are into two arXiv preprints of October 2025 by Martirosyan and Wenzl (B4, G2), not yet refereed as far as the texts show; Marin's paper (J. Pure Appl. Algebra 2012) is published.
- The README (last line) and the header of `Suggested.lean` carry an author credit with a personal e-mail address and the names of two AI tools; whether such a line belongs in a roadmap is a project decision.
