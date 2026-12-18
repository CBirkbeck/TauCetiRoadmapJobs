# Review of TriangularHopfClassification (pull request #6876 at d467ae0)
**Verdict:** needs changes

**Summary.** Changes are needed: four findings, all P2, none of them a false statement. Five of the previous review's six findings are repaired and the sixth partly: the finite supergroup algebra still has two owners. New on this head: two steps of Layer 3 rest on supplier sections that the needs lines do not cite, the Larson–Radford target of §3.0 restates what two open roadmaps already plan, and the Chevalley headline is statable at the pins but absent from `Suggested.lean`. There are three small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — The finite supergroup algebra and Rep(G⋉W,u) still have two owners, and the sentence that names the other roadmap as a consumer is not true of its head

Scope and ownership (lines 452–454) says "ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras §0.2 consumes the general-G algebra and representation category of §§0.2 and 1.3 here." At the head of pull request #7016 that roadmap's §0.2 (README lines 73–86) reads "For `(G,W,u)` as above construct the Hopf superalgebra representing `G ⋉ W` … and its finite-dimensional superrepresentation category `Rep(G ⋉ W,u)`", with needs `FiniteTensorAndExactModuleCategories` §§0.1–0.4 and `HopfologicalAlgebra` §§2.1, 7.1; this roadmap is named nowhere in it. So two implementations would still follow, and a reader of this README is told otherwise. (The exterior half of the earlier finding is repaired: ExteriorBosonizationTensorCategories, Scope and ownership, names this roadmap as owner of the general `k[G]⋉ΛW` and §0.1 here consumes its exterior object.)

Either the other roadmap's §0.2 is changed to cite §§0.2 and 1.3 here (the description says such a change is prepared; it has to be at that head for the sentence to hold), or §§0.2 and 1.3 here cite its §0.2 for the superalgebra and the category and keep only the Hopf-side statements. Until one of the two is done, the sentence should say what is the case: that both roadmaps build the object.

## R02 (P2) — Two steps of Layer 3 use supplier statements that the needs lines do not cite

An implementer following the needs lines is sent to sections that do not contain the step.

In §3.0 (lines 267–277), passing from a symmetric equivalence `Rep(H) ≃ Rep(G,u)` to a triangular Hopf isomorphism `H ≅ k[G]^J` uses that a monoidal fibre functor on the representation category of a finite-dimensional Hopf algebra is the forgetful functor with a twist (EGNO, proof of Proposition 9.9.28: "(H,R) corresponds to a (non-symmetric) fiber functor … which corresponds to some twist J"). The needs line cites QuasiHopfAlgebrasAndTwists §§2.1–2.2 for it; §2.2 there says this classification "is consumed from NonsymmetricTannakaReconstruction, not repeated", and it is NonsymmetricTannakaReconstruction §4.2 that states it ("for finite-dimensional `H`, … every monoidal fiber functor on `FGComoduleCat k H` is isomorphic to some `(forget, J^σ)`"). Add NonsymmetricTannakaReconstruction §4.2 (and QuasiHopfAlgebrasAndTwists §2.3 for the transport to modules) to the needs of §3.0 and to the supplier contracts.

In §3.3 (lines 320–321, "Construct its semisimple quotient and splitting") the quotient `H/Rad(H)` is a Hopf algebra because the Chevalley property makes the radical a Hopf ideal (AEG Proposition 4.2). The needs cite CoalgebraFiltrationsAndChevalley §2.1, which is the Loewy-length bound; the comparison of the Chevalley property with the coradical being a sub-Hopf algebra is its §2.2. §4.1 then asks to "identify the Hopf-radical criterion for Rep(H)" again. Cite CoalgebraFiltrationsAndChevalley §2.2 in §§3.3 and 4.1 and in the contract paragraph, and drop the restatement in §4.1.

## R03 (P2) — The Larson–Radford target of §3.0 plans again what two roadmaps of the pull request it already depends on state

§3.0 (lines 279–286) asks to prove that a semisimple Hopf algebra in characteristic zero is cosemisimple with `S² = id` and to "construct the integral/cointegral and antipode-trace identities needed", with needs in Mathlib only. In pull request #6418, FusionArithmeticAndLifting §4.1 states "For a finite-dimensional semisimple and cosemisimple Hopf algebra over any field prove S²=id" by the integral identity for `Tr(S²)`, and DistinguishedObjectsAndQuasiHopfIntegrals §4.2 states that `Tr(S²) ≠ 0` implies semisimplicity and cosemisimplicity, with the integral identities. What neither states is the remaining half: semisimple implies cosemisimple in characteristic zero.

Keep that half as the target here, cite the two sections for the rest in the needs line and the supplier contracts, and remove the instruction to build the integral and trace identities.

## R04 (P2) — The Chevalley property of every finite-dimensional triangular Hopf algebra is a headline, is statable at the pins, and is absent from `Suggested.lean`

The Summary states it ("Every such Hopf algebra has the Chevalley property"; §4.1, the unconditional paper's Theorem 4.3), and the module docstring does not list it among the statements that cannot be written. The pinned Tau Ceti has the tensor product of modules over a bialgebra (`TauCeti.HopfModuleCat`, in `TauCeti/Algebra/Category/HopfModuleCat/Monoidal.lean`), and this elaborates after adding `import TauCeti.Algebra.Category.HopfModuleCat.Monoidal`, with `sorry` as the only warning:

    open CategoryTheory MonoidalCategory in
    theorem chevalley {k : Type u} {H : Type v} [Field k] [IsAlgClosed k] [CharZero k] [Ring H]
        [HopfAlgebra k H] [FiniteDimensional k H] (_r : TriangularStructure k H)
        (M N : TauCeti.HopfModuleCat k H) [IsSimpleModule H M] [IsSimpleModule H N] :
        IsSemisimpleModule H (M ⊗ N : TauCeti.HopfModuleCat k H) := by
      sorry

State it (in this or an equivalent form) beside the three statements of §4.3.

## C01 — Two locators point at AEG §2.2 for material that is elsewhere in that paper

§0.2 cites "[AEG] §2.2, supergroup algebra construction"; the construction is Example 2.3.2 with Remark 2.3.3, in §2.3 (§2.2 defines Hopf superalgebras). §2.1 cites "[AEG] §2.2" for the nondegenerate R-pairing; §2.2 there only introduces the minimal part and its dimension, and the isomorphism of a minimal triangular Hopf algebra with its opposite dual is used in the proof of Proposition 5.3.6. Replace the two locators.

## C02 — Five Lean names do not occur in the README, and one structure is used by no statement

`ParityData`, `SymmetricTensorCoordinates`, `supergroupDimension` and the two sanity checks are not mentioned in the README, so a reader cannot match them to a section; `SymmetricTensorCoordinates` appears in no theorem of the file. Name them where they belong (§§1.3, 3.1, 4.3), and either use `SymmetricTensorCoordinates` in a statement or leave the coordinate comparison to §3.1's prose.

## C03 — The description speaks of a revision, but the pull request adds the roadmap

"This revision consumes…", "Suggested.lean now carries…" and "All 19 original section ids survive" compare with earlier heads of the same pull request; the folder is not on main. A reader takes it for a change to an existing roadmap. Say that the pull request adds the roadmap, with 20 sections, and drop the comparison.

## N01 — Locator form

[LR] carries no theorem number, and [EG-S] is cited as arXiv v1 (the numbers agree with v2, which is what the arXiv serves now).

## Verified sound

Previous findings at this head: R01 (minimality in §2.4 without nondegeneracy) repaired, lines 248–250 "if B is moreover nondegenerate, prove its minimal triangular part is the whole algebra" and the negative Check at 259–261. R02 (semisimple case and Larson–Radford unowned) repaired by §3.0, cited in §3.3's needs; the layer guide now places Deligne in Layer 3; what remains is R02 and R03 above. R03 (nilpotent exponential, exterior basis) repaired: §2.4 and "From Mathlib" cite `IsNilpotent.exp` and four theorems, the Lean definitions are gone. R04 (no headline in Lean) repaired for u² = 1, S⁴ = id and odd dimension; the docstring names the two that cannot be stated. R05 (two owners) partly: R01 above. R06 (no locators) repaired: every section cites numbered results. C01, C02, N01 repaired. Both questions are answered in the text (§2.3's Tannakian route; §0.3's underlying ordinary coalgebra).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 super ambient, Check | one odd x | `(x⊗1)(1⊗x) = x⊗x`, `(1⊗x)(x⊗1) = −x⊗x`: sum 0; ordinary: `2x⊗x` | true; AEG eq. (4) agrees | none |
| 0.2 supergroup algebra | G=1,W=0; C₂ with sign line | dim 1; dim 2·2¹ = 4 = dim E(1); S(x) = −x so S² = id | true; locator is §2.3 | C01, R01 |
| 0.3 finite super Kostant | AEG Cor. 2.3.5, Thm 5.2.1 | `H = k[G(H)]⋉ΛV`, V primitives, odd; local ⇒ exterior | matches | none |
| 1.1 parity correspondence | AEG Thm 3.1.1 | `Δ₀h ∈ H⊗H₀`; `Δ̃h = Δ₀h − (−1)^p(h)(u⊗1)Δ₁h`; `S̃h = u^p(h)Sh` | matches | none |
| 1.2 R and twist transport | AEG Prop. 3.2.1, Thm 3.3.1 | `𝓡 = (R₀+(1⊗u)R₁)R_u`; `J = 𝓙₀ − (g⊗1)𝓙₁`; `R_u² = 1` | matches | none |
| 1.3 comparisons, Check | Sweedler; G=1; u=1 | dim 4 (AEG Ex. 3.4.2); k of dim 1; `w = −w ⇒ w = 0` | true | none |
| 2.1 minimal parts | R = R_u, u ≠ 1; R = 1⊗1 | span{1,u}, dim 2; k, dim 1 | consistent; locator | C01 |
| 2.2 central type | C₂×C₂ Pauli; A = 1 | `ZX = −XZ`, 2² = 4, twisted algebra M₂; V = k, 1² = 1 | true; EGNO Cor. 7.12.24 read | none |
| 2.3 minimal group twists | EG-S Thm 3.1, Lemma 3.2, Cor. 3.3 | symmetric twist ⇒ `J = Δ(x)(x⁻¹⊗x⁻¹)` via two fibre functors | matches; needs cite Tannakian §§1.3, 3.2 | none |
| 2.4 odd exponential | Y=k, B=λx⊗x; A=1, B=0; Y=0 | `B² = 0`; `B₂₁ = −B`, so `J₂₁⁻¹J = e^B`; B=0: minimal part dim 1 < 2; Y=0: k minimal | true | none |
| 3.0 semisimple input | EG-U Thm 4.1; EGNO Prop. 9.9.28 | `(H,RR_u) ≅ (k[G]^J, J₂₁⁻¹J)`, so `R ↔ J₂₁⁻¹R_uJ` (R_u central) | matches; step uncited | R02 |
| 3.0 Larson–Radford | open roadmaps | S² = id for semisimple and cosemisimple, and Tr(S²) criterion, stated in #6418 | overlap | R03 |
| 3.1 septuples | EG-C Def. 2.1; Y = 0 | seven conditions agree; `0* → 0` bijective | matches | none |
| 3.2 construction | EG-C §2, Prop. 2.5 | twist `e^(B/2)J_V`; Drinfeld element u; dim `|G|·2^dimW` | matches | none |
| 3.3 inverse | EG-C Prop. 2.4, 2.6; AEG Prop. 4.2 | radical Hopf ideal ⇔ Chevalley: supplier §2.2, cited §2.1 | step uncited | R02 |
| 3.4 bijection | EG-C Thm 2.2, Prop. 2.7 | `f(u₁) = u₂`; `f⊗f(e^B₁) = e^B₂ ⇒ f⊗f(B₁) = B₂` | matches | none |
| 4.1 Deligne, Chevalley | EG-U Thm 3.1, Cor. 3.2, 4.3, 5.1, Rem. 5.3 | `length(X^⊗n) ≤ (dim X)^n`; Rep(G_a): one simple, no projective cover | matches | R02, R04 |
| 4.2 classification, realization | EG-U Thm 4.4, 5.2 | bijection without Chevalley; rank ≤ 2 model | matches | none |
| 4.3 `drinfeld_sq`, `antipode_pow_four`, `semisimple_of_odd` | H = k; Sweedler | u = 1, dim 1; u = g, `S²x = −x`, `S⁴ = id`, dim 4 even | true (EG-U Thm 4.6); no one-tactic proof | none |
| `TriangularStructure` | legs | `(Δ⊗id)R = R₁₃R₂₃`, `(id⊗Δ)R = R₁₃R₁₂`, `Δᵒᵖ(h)R = RΔ(h)`, `R₂₁R = 1`; `u = ΣS(bᵢ)aᵢ` | same as HopfBraidingAndDoubles `RMat`, `RMat.u` | none |
| 4.4 minimal, pointed | EG-C Prop. 3.1, §3; G = 1 | `Y = W`, `G = ⟨A,u⟩`; abelian; `n_g = n_(g⁻¹)`, `φ(g,g) = −1`; trivial data ↦ k | matches | none |
| 4.5 finiteness | EG-C Rem. 3.2 | invariant forms: one `GL(M_i)`-orbit per isotypic block over closed k | true | none |
| scope remark, sVec in char 3 | — | global dimension 2 ≠ 0 mod 3; odd line braiding −1 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | ExteriorBosonizationTensorCategories §0.1 | open, #6871 | yes | exterior Hopf object, subset basis, parity, 2^n |
| 0.1 | HopfologicalAlgebra §7.3 | main | yes | super case of the bicharacter category |
| 0.2 | ExteriorBosonizationTensorCategories §0.2 | open, #6871 | yes | E(n), dim 2^(n+1) |
| 0.2 | HopfologicalAlgebra §3.1 | main | yes | `SmashProduct.lift_unique` |
| 0.3 | CoalgebraFiltrationsAndChevalley §§0.2, 1.2 | open, #6418 | yes | ordinary coalgebras; applied to the underlying one |
| 1.2 | HopfBraidingAndDoubles §§1.1, 2.1 | main | yes | same three identities |
| 1.2 | QuasiHopfAlgebrasAndTwists §§2.1–2.2 | main | yes | same twist identity |
| 1.3 | HopfBraidingAndDoubles §0.1 | main | yes | |
| 2.1 | HopfBraidingAndDoubles §§0.2, 1.1 | main | yes | |
| 2.2 | InductionRestriction §§7.2–7.4 | main | yes | |
| 2.3 | QuasiHopfAlgebrasAndTwists §2.2 | main | yes | gauge `Δ(t)J(t⁻¹⊗t⁻¹)` |
| 2.3 | TannakianCategories §§1.3, 3.2 | main | yes | torsors and the gerbe, field case |
| 3.0 | TannakianCategories §4.4 | main | yes | super fibre functor over closed k |
| 3.0 | HopfBraidingAndDoubles §0.1 | main | yes | |
| 3.0 | QuasiHopfAlgebrasAndTwists §§2.1–2.2 | main | partly | fibre functor ⇒ twist is not there: R02 |
| 3.2 | CoalgebraFiltrationsAndChevalley §2.1 | open, #6418 | yes | definition of the property |
| 3.3 | CoalgebraFiltrationsAndChevalley §§0.2, 2.1 | open, #6418 | partly | radical criterion is §2.2: R02 |
| 4.1 | TannakianCategories §4.4 | main | yes | moderate growth |
| 4.1 | FiniteTensorAndExactModuleCategories §0.1 | main | yes | |
| 4.1 | CoalgebraFiltrationsAndChevalley §2.1 | open, #6418 | partly | as for 3.3 |
| 4.2 | HopfBraidingAndDoubles §§0.1, 1.1 | main | yes | |
| 4.5 | InductionRestriction §§7.2–7.4 | main | yes | |

- Downstream use: classification (EG-U Theorem 4.4), 6 clauses: triangular Hopf algebra and isomorphism → HopfBraidingAndDoubles §1.1; septuple and isomorphism → §3.1; H(S) → §3.2; injectivity → §3.4; surjectivity under Chevalley → §3.3 with §3.0 (two uncited steps, R02); Chevalley → §4.1. Not statable in Lean (no carrier H(S)); the docstring says so.
- Downstream use: u² = 1, S⁴ = id, odd ⇒ semisimple (EG-U Theorem 4.6), 4 clauses: triangular structure → `TriangularStructure`; Drinfeld element → `TriangularStructure.drinfeld`; dimension `|G|·2^dimW` → §3.2; semisimple ⇔ W = 0 → §4.3. Stated in Lean.
- Downstream use: realization (EG-U Theorem 5.2), 3 clauses: finite symmetric tensor category → FiniteTensorAndExactModuleCategories §0.1; finite supergroup → §4.1 with TannakianCategories §4.4; rank ≤ 2 model → §§1.2–1.3. Not statable; the docstring says so.
- Source locators checked against the text: 31, in four arXiv texts (AEG v2, EG-C v1, EG-U v3, EG-S v2) and EGNO (authors' copy).
- Library declarations opened at the pin: `IsNilpotent.exp_eq_sum`, `exp_add_of_commute`, `exp_mul_exp_neg_self`, `isUnit_exp` (`Mathlib/RingTheory/Nilpotent/Exp.lean`); `Module.Basis.ExteriorAlgebra` (`Mathlib/LinearAlgebra/ExteriorAlgebra/Basis.lean`); `TauCeti.HopfModuleCat` and its monoidal structure.
- Cross-roadmap citations resolved: 22 (table), 16 on main, 6 at open heads.
- Dependency check: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (three). The ten elaborated signatures were compared with the README; none lost a binder. One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) closes none of the three admitted theorems.
- Overlap check: read ExteriorBosonizationTensorCategories, ExactModuleCategoriesForFiniteSupergroupsAndTaftAlgebras, IsocategoricalFiniteGroups, CoalgebraFiltrationsAndChevalley, HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, NonsymmetricTannakaReconstruction, FusionArithmeticAndLifting, DistinguishedObjectsAndQuasiHopfIntegrals; the supergroup Hopf superalgebra and Rep(G⋉W,u) are shared with the second (no single owner, R01); S² = id and the trace identities with the last two (owners there, R03); the exterior object is owned by the first and cited.
- Ownership against open pull requests was checked through the search over all open heads.

Source independence: 14 passages compared with 5 sources, none shared beyond formulas and the list of septuple conditions; largest share AEG, 12 of 31 citations in the layers; contents compared with AEG (§§2–5): independent (Layer 1 follows the order of its §3, which the dependencies 1.1 → 1.2 → 1.3 force; Layers 0 and 2 mix its §§2, 3.4, 5.2 with the semisimple paper).
Research link: The headline targets are Theorems 4.3, 4.4, 4.6 and 5.2 of Etingof–Gelaki (2003), built on Andruskiewitsch–Etingof–Gelaki (2001), Etingof–Gelaki (2000, 2001) and Deligne (2002); EGNO (2015), Remark 9.11.7, records the classification. Rests on the sources read.
Scope: mainstream mathematics — Michigan Math. J. 49 (2001) 277–298; Math. Res. Lett. 8 (2001) 249–255; Int. Math. Res. Not. 5 (2000) 223–234; Moscow Math. J. 3 (2003) 37–43; EGNO, AMS 2015. Venues read in the bibliographies of the 2003 paper and of EGNO; no author is the pull request's.

## Not verifiable

- Movshev 1994, Proposition 5 (§2.2): no legal copy read; checked through EG-S §4, which reproduces the construction, and EGNO Corollary 7.12.24.
- Larson–Radford 1988 (§3.0): paywalled; the statement was checked only as the citing papers use it (EG-S §2, AEG Remark 5.5.2, EG-U Remark 4.2).
- Deligne 2002: read only as TannakianCategories §4.4 and EG-U §3 report it.

## Source issues

- **Error** in Etingof–Gelaki, arXiv:math/0202258v3 at Theorem 5.4, p. 7: the source says a symmetric fusion category of nonzero global dimension in characteristic p is symmetrically equivalent to representations of a finite group; it should be of a finite group with the symmetry possibly modified by a central involution, as in its Corollary 3.2 (super vector spaces, p odd); affects a stated result.
- **Misprint** in Etingof–Gelaki, arXiv:math/0101049v1 at §3, data of Type 1, p. 6: the source says u is an element of G of order 2; it should be of order at most 2, as in its Definition 2.1 (the trivial group gives k); affects nothing.

## For the human reviewers

- none
