# Review of SpeciesAndHereditaryArtinianRings (pull request #3433 at d63808e)
Folder: `TauCetiRoadmap/RepresentationTheory/SpeciesAndHereditaryArtinianRings/`
**Verdict:** accepted

**Summary.** Accepted: no finding. The conventions, the two triangular-ring examples, the dimension-sequence recurrences and the dual-side bookkeeping for the I₂(5) case were recomputed and agree with the sources that could be read (Lemay, Oppermann, Šaroch, Ren, Generalov–Tursunbaev); Dowbor–Ringel–Simson, the two Dlab–Ringel texts and Schofield's papers could not be read. There are three small corrections and six format notes, none blocking. Two points are left to the human reviewers: the uniform I₂(m) realization (Layer 7.3 and the Lean existence theorem) rests for m ≥ 7 on two preprints of November 2026, and the Lean file was not compared with the external Lean repository the README mentions.

## C01 — Two admitted statements and one conjunct follow at once from the other targets, so they ask an implementer for nothing

In `Suggested.lean`, `realComplex_finiteType` (line 166) is a consequence of `realComplex_count` (line 170): representation-finiteness is by definition finiteness of the type whose cardinality the count gives as 4, and the proof `(TauCeti.isRepresentationFinite_iff _).2 (Nat.finite_of_card_ne_zero (by rw [realComplex_count]; decide))` elaborates on a copy of the file. For the same reason the conjunct `TauCeti.IsRepresentationFinite.{0} A` in `dihedral_exists` (line 190) is implied by `Nat.card (IndecomposableClasses A) = m` with `4 ≤ m`. `schofield_exists` (line 195) is `dihedral_exists 5` and is already proved by that one term.

The smallest repair: mark `realComplex_finiteType` and `schofield_exists` in their docstrings as corollaries kept as sanity checks (or keep them only in the README, where Layer 7.1 and 7.3 already state them), and either drop the redundant conjunct or say in the docstring that it is implied.

## C02 — The proved computations at the end of the Lean file mirror README Checks and serve no stated headline

`complexForm`, `quaternionForm`, `quaternionForm_square`, the three `example`s (lines 218, 246, 252), `IsDimensionSequence`, `schofield_dimensionSequence` and `branchTail` compute the q-values of Layer 7.1–7.2 and the two recurrence lists of Layers 5 and 7.3. Each restates a Check the README already carries, with the same numbers, and no admitted theorem of the file mentions any of these definitions. If they are kept as sanity checks of the conventions (the side of the dual in 7.3 is a real trap), say so in one line of the module docstring; otherwise the README Checks suffice. A headline that would use `IsDimensionSequence`, for instance the recurrence characterization of Layer 5 item 1, would also justify keeping it.

## C03 — Two supplier contracts cite a section range that does not contain what is consumed

Under "From quiver representations and Artin algebras" (lines 444–451), "Quiver representations, §§3–5 supplies the ordinary path-algebra equivalence": on main that equivalence is Layer 1 of QuiverRepresentations ("representations and the module equivalence"); Layers 3–5 hold the Morita frame (3.1), reflections (4.2) and Gabriel (5.1), which the sentence also names correctly. Likewise "Artin algebras, §§1–5 supplies projective covers, radical/irreducible-morphism and valued-quiver interfaces": projective covers are 1.5 and the valued quiver is Layer 5, but the radical as a morphism ideal is 0.6, outside the range. Cite Layer 1 of QuiverRepresentations for the module equivalence and §0.6 of ArtinAlgebras for the radical.

## N01 — Imports of `Suggested.lean`
The file imports ten `Mathlib.<submodule>` lines (lines 3–13) instead of the single line `import Mathlib` followed by `TauCeti.Algebra.Category.ModuleCat.RepresentationFinite`, which is the form the sibling roadmaps use.

## N02 — `letI` inside the existence statements
`dihedral_exists` and `schofield_exists` bind `ringA : Ring A` and then `letI`. An anonymous instance binder, `∃ (A : Type) (_ : Ring A), …`, states the same thing without it.

## N03 — Process words in the README
"without widening the scope of its implementation PRs" (line 380), "prototype"/"prototyped" (lines 44, 122, 394), "`Suggested.lean` is an interface aid" (line 389) and the instruction that code integration "requires author coordination, a license check and a statement/axiom audit" (lines 436–437) describe the making of the roadmap, not the mathematics; a reader a year from now does not need them.

## N04 — Locators are given per layer, and the layers have numbered items rather than `k.n` subsections
Each layer ends with one "Sources:" line, so a reader cannot tell, for example, which of DRS Proposition 1, §2 and Theorem 1 supports item 2 of Layer 5 and which item 4, and other roadmaps cannot cite "5.2" by heading. Moving each locator to its claim (as Layer 7.3 already does for Ren) would settle both; DR76 "Main Theorem" would be easier to find with its page.

## N05 — The README names none of the Lean declarations
The scope section describes what the Lean file states but gives no names, so a prose target cannot be matched to `FieldSpecies.finiteType_iff_positiveDefinite`, `realComplex_count`, `realQuaternion_infiniteType` or `dihedral_exists`. Naming each at its target (Layer 4 item 3, Layer 7.1, 7.2, 7.3) would do.

## N06 — The bound `4 ≤ m` in `dihedral_exists`
The statement as written (two simple classes, m indecomposable classes) also holds for m = 2 (ℝ × ℝ) and m = 3 (triangular matrices over a field). The bound matches the source's theorem and is harmless; a word in the docstring that 4 is the source's range, not a necessity, would avoid the question.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Conventions: actions on Mᴸ, Mᴿ | associativity of both actions | (d(d′φ))(m) = φ(mdd′) = ((dd′)φ)(m); ((ψe)e′)(m) = ψ(ee′m) | agrees with Lemay, text lines 345–346 |
| Layer 1 item 1: Mᴸᴿ ≅ M, not Mᴸᴸ | M finite on the left over E | Mᴸ is a finite right E-space; its right dual is M | sound |
| Layer 1 item 3: symmetric pairing, 𝕜 not perfect | D with centre K inseparable over 𝕜 | λ∘trd: symmetric; λ(K·trd(xy)) = 0 forces trd(xy) = 0, x = 0 | sound; Lemay Lemma 2.5 (arXiv numbering), line 414 |
| Layer 1 item 4: q = ½xᵗ diag(dᵢ)Cx | ℝ–ℂ ring | diag(1,2)C = ((2,−2),(−2,4)); half the form is a² − 2ab + 2b² | equals q of 7.1 |
| Symmetrizer dᵢCᵢⱼ = dⱼCⱼᵢ | ℝ–ℂ, ℝ–ℍ | 1·(−2) = 2·(−1); 1·(−4) = 4·(−1) | holds |
| `Species.TensorRel` presents Tₛ(M) | n = 0; non-composable arrows | n = 0: relation 0 ~ 1, zero ring; arrow = arrow·e_i by right action with d = 1, so orthogonality kills non-composable products | correct presentation |
| Layer 2 Check: source projective | T(D,E;M) | Ae₁₁ = (D; M), structure map M ⊗ D → M the identity | (D,M,id) as stated |
| Layer 3 item 2: reflection = simple reflection in C | ℝ–ℂ | sink: x − y = −y − C₂₁x; source: 2y − x = −x − C₁₂y; s₂(1,0) = (1,1), s₁(0,1) = (2,1) | consistent with the four vectors of 7.1 |
| Layer 4 items 1–2 | connected acyclic; oriented 2-cycle | Lemay Thm 6.17(a) (arXiv numbering), line 1310; 2-cycle gives Cᵢⱼ = −2, not Dynkin, infinitely many nilpotent indecomposables | source supports; cycle case consistent |
| `FieldSpecies.finiteType_iff_positiveDefinite` | n = 0; n = 1; ℝ–ℂ; ℝ–ℍ | zero ring, both sides true; d·x² > 0; (a−b)² + b² > 0, 4 classes; form vanishes at (2,1), infinite family | true in each |
| Layer 5 item 1 and `IsDimensionSequence` | (0,0); (1,2,2,1,3); (1,3,1,2,2); length 1; non-cyclic insertion | tails (1,1),(2,1),(3,1),(1,0),(0,−1) and (1,1),(3,2),(2,1),(1,0),(0,−1); length 1 excluded since v₁ = (0,1) ≠ (1,0); interior ear exists for m ≥ 4 | agrees with Oppermann 6.1–6.2, lines 1108–1120 (coordinates swapped) |
| Layer 5 item 2: rank-two finiteness | n odd | Oppermann Thm 6.7, lines 1213–1219: M^{nR} ≅ M (rings exchanged for odd n) and a dimension sequence; n = number of indecomposables | source supports |
| Layer 5 item 4 and Layer 6 counts | H₃, H₄, I₂(p) | 3·10/2 = 15; 4·30/2 = 60; 2·p/2 = p | as stated |
| Layer 6 item 3 list | exponents 3, 4, 6 | A₂, B₂, G₂; new rank-two types p = 5, p ≥ 7 | Oppermann Thm 8.10, line 2066; RootSystems 3.5 |
| Layer 7.1 and `realComplex_count` | all (a,b) with q ≤ 2 | q = 1,2,1,2 at (1,0),(0,1),(1,1),(2,1); (1,2) decomposes; End = ℝ,ℂ,ℝ,ℂ | four classes |
| Layer 7.2 and `realQuaternion_infiniteType` | uₜ = i + tj | uₜ² = −(1+t²); Lₜq ⊂ Lₛ with 1 ∈ Lₜ gives q ∈ Lₛ, Lₜ = Lₛ, t = s | infinite family at (2,1) |
| Layer 7.3: left-dual rotation and vectors | ℓ = 3 | left sequence starts dim Tₜ = 1, then [T:H] left = 3: (1,3,1,2,2); vectors {(0,1),(1,1),(3,2),(2,1),(1,0)} | equals Šaroch Lemma 1.4 list at n = 3, line 200 |
| Layer 7.3 items 1–4 | ℓ = 2, 3, 4 | (1,2,1,2); (1,2,2,1,3); (1,2,2,2,1,4) ≠ (1,3,1,3,1,3); Hℓ + tHℓ = T not direct | Ren Thms 1.1, 1.3, lines 101–148 |
| "not finite over its center" (7.3) | ℓ finite | Ren Thm 1.4(1), line 161: centre 𝕜(tᵢ^ℓ : i ≥ 1), infinitely many generators | supported |
| `dihedral_exists` | m = 4, 5, 6, ≥ 7; m = 2, 3 | ℝ–ℂ ring; Schofield / Ren ℓ = 3; degree-3 field extension; Ren and Generalov–Tursunbaev Thm 1.1; also true at 2, 3 | true given the sources (N06) |
| `realComplex_finiteType` | one-step probe | closes from `realComplex_count` | C01 |

- Source locators checked against the text: 21 (Lemay 7, Oppermann 9, Šaroch 3, Ren 4, Generalov–Tursunbaev 1 of its 2); Lemay read in arXiv v1, whose numbering the README maps correctly (journal §§3, 4, 7 are §§2, 3, 6).
- Library declarations opened at the pin: `TauCeti.IsRepresentationFinite` and `isRepresentationFinite_iff` (`TauCeti/Algebra/Category/ModuleCat/RepresentationFinite.lean`, lines 48–57), `BalancedTensorProduct` (`TauCeti/LinearAlgebra/TensorProduct/Balanced/Basic.lean`, line 55; commutative ground ring k, any semiring A), `CategoryTheory.Indecomposable` (`Mathlib/CategoryTheory/Limits/Shapes/BinaryBiproducts.lean`, line 1096); the cited files for Ore extensions, skew polynomials, Ore localization and the Dynkin classification exist.
- Cross-roadmap citations resolved on main: QuiverRepresentations (Layers 1, 3.1, 4.2, 5), ArtinAlgebras (0.6, 1.5, 5.1–5.3), RootSystems (3.3–3.5, with H₃, H₄, I₂(m)), SemisimpleAlgebras (Artin–Wedderburn); see C03 for two ranges.
- Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else; the elaborated signatures were compared with the README statements, none lost a binder.
- Duplication: no structure of species, tensor ring of a bimodule or dimension sequence in the pinned Tau Ceti or Mathlib; no other roadmap, on main or open, states species, modulated quivers, the Dlab–Ringel theorem or the Dowbor–Ringel–Simson theorem.
- Pull-request text read against the head: five admitted theorems, proved computations, seven layers, the supplier list and the source limits all agree with the files.
- Overlap check: read StratifiedAlgebras, QuiverRepresentations, ArtinAlgebras, ZigzagPreprojective; nothing shared (the valued Auslander–Reiten quiver of ArtinAlgebras Layer 5 is a different object from the species of rad/rad², and is consumed, not restated).

Source independence: 11 passages compared with 4 sources (Lemay, Oppermann, Šaroch, Ren), none shared beyond formulas; largest share Oppermann, 12 of about 42 locators; contents compared with Oppermann (§5 species and hereditary rings, §6 dimension sequences, §§7–9 combinatorics, classification, root system): independent, since Layers 1–3 split its §5, Layers 4 and 7 have no counterpart, and the order 1 → 2 → 3 → 5 → 6 is forced by the Needs lines. Dowbor–Ringel–Simson (8 locators) could not be read.

Research link: the README's sources place it in the classification of hereditary artinian rings of finite type (Dlab–Ringel 1976; Dowbor–Ringel–Simson 1980), Schofield's 1987 I₂(5) example, and the dimension-sequence problem behind the pure semisimplicity conjecture (Šaroch 2021; Ren 2026; Generalov–Tursunbaev 2026); rests on the README and the texts read.

## Not verifiable

- Dowbor–Ringel–Simson (LNM 832): the linked host is in no licence class the sources service knows; §§1–3, Proposition 1, Theorems 1–3 and pp. 238–239 were checked only through Oppermann's and Ren's restatements. The centrally finite corollary (Layer 6 item 5) has no restatement in a text read.
- Dlab–Ringel 1976 (AMS Memoir) and 1978 (Canad. J. Math.): paywalled; the Main Theorem was checked through Lemay, the §1 objects not at all (the mathematics of 7.1–7.2 was recomputed).
- Schofield 1985 and 1987: paywalled; the I₂(5) invariants were checked through Oppermann Remark 6.8 and Šaroch §1 (lines 241–246).
- The journal record of Generalov–Tursunbaev (Zap. Nauchn. Sem. POMI 555) and the description of the external Lean repository (its main theorem at q = 1/2) were not opened.
- Ownership against open pull requests was checked by search over their READMEs and Lean files at their heads.

## Source issues

- **Error** in Lemay (arXiv:1109.2107v1) at Proposition 6.3 (journal Proposition 7.3): the source says finite-dimensional representations of a species, oriented cycles allowed, are equivalent to finitely generated modules over the tensor ring; it should be modules with finite-dimensional vertex spaces, or acyclic species (one loop: 𝕜[x] is finitely generated, not finite-dimensional); affects nothing.

## For the human reviewers

- **Scope.** Layer 7.3 and `dihedral_exists` for m ≥ 7 rest on arXiv:2610.39883v2 (12 November 2026, author declares AI assistance) and arXiv:2611.11619v1 (8 November 2026); the README's reference list gives a journal record only for the second.
- **Licence.** The README (lines 432–437) names an external Lean repository on quantum chains as prior work. `Suggested.lean` contains no quantum-chain declarations; it was not compared with that repository.
- **Licence.** The README links Dowbor–Ringel–Simson on a host the sources service could not classify (`noah.nrw`).
