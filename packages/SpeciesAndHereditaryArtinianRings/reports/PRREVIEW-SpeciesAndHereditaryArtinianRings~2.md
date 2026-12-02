# Review of SpeciesAndHereditaryArtinianRings (pull request #3433 at d4ae1c0)
Folder: `TauCetiRoadmap/RepresentationTheory/SpeciesAndHereditaryArtinianRings/`
**Verdict:** accepted

**Summary.** Accepted: no finding. The conventions (dual actions, Cartan entries, symmetrizer, reflection formula), both triangular-ring examples, the dimension-sequence recurrences and the left/right dual bookkeeping of the I₂(5) case were recomputed and agree with the sources that could be read (Lemay, Šaroch, Ren, Generalov–Tursunbaev). There are two small corrections and two format notes, none blocking. Left to the human reviewers: Dowbor–Ringel–Simson, the source cited most, and Oppermann could not be read this round, so nine of the fifteen sampled targets were checked only by computation; and the uniform I₂(m) realization rests for m ≥ 7 on two preprints of November 2026.

## C01 — The description says five theorem proofs are admitted; the head admits four

The description's sentence "five main theorem proofs are admitted as roadmap targets" describes the earlier head. At this head `Suggested.lean` has four admitted statements (`FieldSpecies.finiteType_iff_positiveDefinite`, `realComplex_count`, `realQuaternion_infiniteType`, `dihedral_exists`); `realComplex_finiteType` (line 161) and `schofield_exists` (line 190) are now proved from `realComplex_count` and `dihedral_exists`. The text that would be right: "four main theorem proofs are admitted as roadmap targets; the finite-type statement for the real–complex ring and the I₂(5) existence statement are proved corollaries of them."

## C02 — The stated map between the journal and arXiv numbering of Lemay does not cover the locator used for crushing

In the References (lines 564–566) the map reads "journal §§3,4,7 are §§2,3,6", but §1.2 (line 98) cites "Definitions 3.1, 7.2 and 6.3", and the third lies in journal §6, which the map does not mention. A reader with the arXiv text finds at 6.3 the proposition on tensor-ring modules, not crushing; crushed species are Definition 5.3 there (Lemay line 853). Extending the sentence to "journal §§3,4,6,7 are §§2,3,5,6" settles it.

## N01 — Title of the Lean module docstring
The docstring is headed "interface prototypes" (line 7 of `Suggested.lean`); the usual heading is "<title>: target signatures", and "prototypes" describes the making of the file rather than what it states.

## N02 — Eleven Lean declarations are not named in the README
`FieldSpecies.titsForm`, `realTriangularSubring`, `RealComplexRing`, `RealQuaternionRing`, `IndecomposableClasses`, `SimpleClasses`, `complexForm`, `quaternionForm`, `quaternionForm_square`, `schofield_dimensionSequence` and the generator and relation declarations of the tensor ring appear only in the Lean file, so a reader of §§1.4, 2.2, 7.1–7.3 cannot match them to the prose (for instance q of §1.4 to `FieldSpecies.titsForm`). Naming each once at its section would do.

## Questions for the author

- In §6.5 the hypothesis is "A/rad A is finite over its center". Is that the hypothesis of Dowbor–Ringel–Simson's Theorem 3 as printed (and not, say, A finitely generated over its centre)? The text could not be read, and no text that was read restates this corollary.
- §§2.3, 3.1, 3.3 and 6.4 cite Oppermann's Lemma 5.3, Construction 5.6, Theorems 5.8, 5.11 and 9.10 and Corollaries 5.4, 5.5 and 5.13, all added since the previous review. Do these numbers follow the copy on the author's page, with its printed pagination? The copy could not be fetched this round.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Conventions: actions on Mᴸ, Mᴿ | linearity and associativity | φ(e′md)e = e′φ(md)e; (d(d′φ))(m) = φ(mdd′); dψ(emd′) = dψ(em)d′ | agrees with Lemay lines 345–346 |
| Conventions: Cartan entries, symmetrizer | ℝ–ℂ, ℝ–ℍ | C₂₁ = −1, C₁₂ = −2 resp. −4; 1·(−2) = 2·(−1); 1·(−4) = 4·(−1) | holds |
| 1.3 Valuations and modulation duality | D with inseparable centre | τ = λ∘trd is nonzero, τ(ab) = τ(ba); τ(xD) = 0 forces x = 0 | Lemay Lemma 2.5, Prop. 2.6, Defs 2.1, 2.3 (arXiv numbering), lines 347–431 |
| 1.4 q = ½xᵗ diag(dᵢ)Cx | ℝ–ℂ | diag(1,2)C = ((2,−2),(−2,4)); half gives a² − 2ab + 2b² | equals q of 7.1; Lemay Def. 6.7, line 1221 |
| 2.1 Representation category | one vertex; ordinary quiver | Lemay Defs 6.2, 6.6 (lines 1135, 1201): maps Mρ ⊗ V_t → V_h, Krull–Schmidt in finite dimension | source supports |
| 2.3 Module equivalence | one loop over 𝕜 | T = 𝕜[x]: finitely generated ≠ finite-dimensional; README restricts to finite-dimensional vertex spaces, f.g. only when acyclic | sound; Lemay Prop. 6.3 line 1160; Oppermann not read |
| 2.5 One-arrow triangular ring | product; source projective; M = 0; 𝕜,𝕜,𝕜 | (d;m,e)(d′;m′,e′) row two = (md′+em′, ee′); Ae₁₁ = (D,M,id); 2 and 3 indecomposables | sound |
| `Species.TensorRel` | n = 0; non-composable arrows | 0 ~ 1 gives zero ring; arrow = e_j·arrow·e_i, so non-composable products vanish | presents Tₛ(M) |
| 3.1–3.2 Reflection | ℝ–ℂ sink and source | new dim at sink = −C₂₁a − b; s₂(1,0) = (1,1), s₁(0,1) = (2,1), both then fixed | four positive roots; Oppermann, DRS not read |
| 3.3 Admissible sequences | ℝ–ℂ | (1,1) and (2,1) reached from simples by one inverse reflection each | consistent; Oppermann not read |
| 4.1 Finite-type criterion | connected; loop; 2-cycle | Lemay Thm 6.17(a) line 1310; loop gives 𝕜[x]-modules, 2-cycle gives C₁₂ = −2 twice: infinite | source supports the connected case |
| `FieldSpecies.finiteType_iff_positiveDefinite` | n = 0, n = 1, ℝ–ℂ, ℝ–ℍ | zero ring, both sides true; d·x² > 0; (a−b)² + b² > 0 with 4 classes; (a−2b)² vanishes at (2,1), infinite family | true in each |
| 5.1 Dimension sequences, `IsDimensionSequence`, `branchTail` | (0,0); (1,1,1); (1,2,2,1,3); (1,3,1,2,2); (1,3,1,3,1,3); length 1 and 2 | tails end (1,0),(0,−1) in each; (a,b) forces a = b = 0; an interior ear exists for m ≥ 4 | sound |
| 5.2 Rank-two certificate | A₂, B₂, ℓ = 3 | lengths 3, 4, 5 equal the indecomposable counts; no proper prefix passes the recurrence test | consistent with Šaroch Lemma 1.3; DRS, Oppermann not read |
| 5.3–5.4 Labelled graphs, count nh/2 | A₂, B₂, G₂, H₃, H₄, I₂(p) | 3, 4, 6, 15, 60, p | counts right; DRS §3 not read |
| 6.2–6.3 Diagram and classification | exponents 2, 3, 4, 6, 5, ≥ 7 | zero bimodule 2; A₂, B₂, G₂; new rank-two types p = 5, p ≥ 7 | agrees with Ren's introduction (lines 66–90) and the finite Coxeter list; DRS not read |
| 6.4–6.5 Tensor ring, centrally finite corollary | Ren's ring at ℓ = 3 | centre 𝕜(tᵢ³), T infinite over it: no contradiction with I₂(5) | consistent; DRS Theorem 3 not read |
| 7.1 and `realComplex_count` | all four roots | q = 1, 2, 1, 2; End = ℝ, ℂ, ℝ, ℂ; matrix subring (r,0;z,w) | four classes |
| 7.2 and `realQuaternion_infiniteType` | uₜ = i + tj | uₜ² = −(1+t²); Lₜq = Lₛ with 1 ∈ Lₜ gives q ∈ Lₛ, Lₜ = Lₛ, t = s | infinite family at (2,1) |
| 7.3 dual sides and vectors | n = 3 | right period (1,2,2,1,3); left (1,3,1,2,2) gives (0,1),(1,1),(3,2),(2,1),(1,0) | equals Šaroch Lemma 1.4 list, line 200 |
| 7.3 items 1–4 | ℓ = 2, 3, 4 | (1,2,1,2); (1,2,2,1,3); (1,2,2,2,1,4) ≠ (1,3,1,3,1,3); Hℓ = T so the sum at p = ℓ−1 is not direct | Ren Thms 1.1, 1.3, lines 101–148 |
| `dihedral_exists`, `schofield_exists` | m = 4, 5, ≥ 7; m = 2, 3 | Ren Thm 1.3: ℓ+2 left and right classes over ℚ(ζ), a countable ring in `Type`; second follows from first | true given the source |
| One-tactic probe | four admitted theorems | none closes by `simp`, `rfl`, `infer_instance`, `decide` or `exact?` | no padding |

- Source locators checked against the text: 28 (Lemay 11, in arXiv v1; Šaroch 3; Ren 12; Generalov–Tursunbaev 2).
- Library declarations opened at the pin: `TauCeti.IsRepresentationFinite` and `TauCeti.isRepresentationFinite_iff` (`TauCeti/Algebra/Category/ModuleCat/RepresentationFinite.lean`, lines 48–57), `TauCeti.BalancedTensorProduct` (`TauCeti/LinearAlgebra/TensorProduct/Balanced/Basic.lean`, line 55; commutative k, any semiring A, so k = ℤ is allowed), `CoxeterMatrix` (`Mathlib/GroupTheory/Coxeter/Matrix.lean`, line 69); the cited files for skew polynomials, Ore localization and the Dynkin classification exist.
- Cross-roadmap citations resolved on main: QuiverRepresentations (Layer 1, 3.1, 4.2, 5.1), ArtinAlgebras (0.6, 1.5, 5.1, 5.3), RootSystems (3.3–3.5), SemisimpleAlgebras: every anchor present.
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no upward or cyclic line. No change outside the folder.
- Elaboration of `Suggested.lean`: four `sorry` warnings and nothing else; the elaborated signatures were compared with the README statements, none lost a binder.
- Previous review: its three small corrections are repaired (the two corollaries are proved and marked, the docstring says what the computations check, the two supplier ranges now point at Layer 1 and §0.6); of its six format notes five are repaired and the docstring title remains (N01).
- Duplication: no species, tensor ring of a bimodule, dimension sequence or hereditary-artinian classification in the pinned Mathlib or Tau Ceti, on main, or in the open roadmap pull requests searched at their heads.
- Overlap check: read StratifiedAlgebras, BiserialAlgebras, QuiverRepresentations, ArtinAlgebras, ZigzagPreprojective; nothing shared (the valuation of ArtinAlgebras 5.1 is of irreducible-morphism bimodules and is consumed, not restated).

Source independence: 11 passages compared with 4 sources (Lemay, Šaroch, Ren, Generalov–Tursunbaev), none shared beyond formulas; largest share DRS, 13 of 45 locators, whose text and contents could not be read; contents compared with Lemay (9 citations in the layers): independent, since its sections on the Frobenius morphism and Ringel–Hall algebras have no counterpart and Layers 3 and 5–7 have none in it.

Research link: the README's sources place it in the classification of hereditary artinian rings of finite type (Dlab–Ringel 1976; Dowbor–Ringel–Simson 1980), Schofield's 1987 I₂(5) example and the dimension-sequence problem behind the pure semisimplicity conjecture (Šaroch 2021; Ren 2026; Generalov–Tursunbaev 2026); rests on the README and the texts read.

## Not verifiable

- Dowbor–Ringel–Simson (LNM 832): the linked host is in no licence class the sources service knows. Its 13 locators (§§1–5, Propositions 1 and 2, Theorems 1–3) were not read; the list of Theorem 2 was cross-checked through Ren's introduction only.
- Oppermann (Diplomarbeit): the sources service did not accept the linked page as the author's own, so its 9 locators were not read this round.
- Dlab–Ringel 1976 and 1978, Schofield 1985 and 1987: paywalled. The Main Theorem was checked through Lemay's restatement; the mathematics of 7.1–7.2 was recomputed.
- Lemay's journal numbering: only arXiv v1 was read; the README's shift by one section was applied, not confirmed against the journal text.
- The external Lean repository named in the supplier contracts was not opened; its description (the case 𝕜 = ℚ, q = 1/2) agrees with Ren lines 706–707.

## Source issues

- **Error** in Lemay at Proposition 6.3 of arXiv:1109.2107v1 (journal Proposition 7.3), p. 24: the source says finite-dimensional representations of a species, oriented cycles allowed, are equivalent to finitely generated tensor-ring modules; it should be modules with finite-dimensional vertex spaces, or acyclic species (one loop gives 𝕜[x]); affects nothing.

## For the human reviewers

- **Not tested.** DRS has the largest share of locators (13 of 45, README Layers 1, 3, 5, 6, 7.3); its text and contents could not be read, so wording and arrangement were not compared with it.
- **Not tested.** Oppermann (9 locators, README §§2.3, 3.1, 3.3, 5.1, 5.2, 6.2, 6.4, 7.3) could not be fetched from the linked page this round; the previous review read it at an earlier head.
- **Scope.** §7.3 and `dihedral_exists` for m ≥ 7 rest on arXiv:2610.39883v2 (Ren, 12 November 2026, declares AI use at line 695) and arXiv:2611.11619v1 (8 November 2026); only the second has a journal record in the README.
- **Licence.** The README (lines 520–523) names an external Lean repository on quantum chains as prior work; `Suggested.lean` has no quantum-chain declarations and was not compared with it.
- **Licence.** The README links DRS on a host the sources service could not classify (`noah.nrw`).
