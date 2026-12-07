# Review of SchurWeyl (pull request #4172 at 1218a13)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `f141f54`. The change narrows four citations in Layer 8 from "ClassicalGroups Layer 2" to "ClassicalGroups §2.2". §2.2 is the section that owns the Schur functor and its vanishing criterion, which is everything §§8.1 and 8.3 use from it, and with this change the section-level needs between the two roadmaps run ClassicalGroups §2.2 → SchurWeyl §§8.1, 8.3 → ClassicalGroups §2.3, with no cycle. I checked this against ClassicalGroups at this head and on `main`, against the Tau Ceti pin and with the dependency check. There are no findings. There are four small corrections (a text conflict with another open pull request on the same paragraph, a description that describes roadmaps this head does not touch, two sentences that still state the edge at layer level, and one unresolved declaration name in untouched text) and one format note in untouched text. None of them blocks, and nothing is left for a human to decide.

## C01 — This pull request and the open revision that adds §8.4 rewrite the same Dependencies paragraph of Layer 8, and neither says which merges first

Whichever of the two merges second will hit a conflict on this line and has to combine the two by hand. A three-way merge of this head with the SchurWeyl README at the head of #3027, which adds §8.4 ((GL_n, GL_m)-duality on polynomials in n × m matrices), gives exactly one conflict: the paragraph under "### Dependencies" of Layer 8 (line 908 here). This pull request turns "ClassicalGroups Layer 2" into "ClassicalGroups §2.2", and #3027 adds "Layer 6 (§8.4)" and "§§3.1 and 3.3 for §8.4" to the same sentence. Neither description names the other. The hunks at lines 810, 827 and 893 merge cleanly.

The smallest change is one sentence in the description saying which goes first, and what the merged line should read: "Tau Ceti Layer 8 suppliers; Layer 4 (§4.3 for §8.2); Layer 6 (§8.4); ClassicalGroups §2.2, and §§3.1 and 3.3 for §8.4; Mathlib `DirectSum.lmap`, `TensorProduct`."

## C02 — The description covers roadmaps that this head does not change

The description opens with "In 107 roadmaps a section stated a need on a section that … needed it back". It then sets out new sections in AdelicAlgebraicGroups (§§1.6, 5.4) and CotangentLagrangian (§2.4), edits to BelyiMaps, FuchsianOrbifolds and KleinianGroups, and a list of 79 further roadmaps (AnalyticNumberTheoryPartI §0.29c, HeightsRationalPointsAndObstructions §§2.29, 3.22–3.24, and so on). The head changes 42 files in 41 roadmap folders, and none of the roadmaps just named is among them. For example, `TauCetiRoadmap/AdelicAlgebraicGroups/README.md` is the same as on `main` and has no §1.6 or §5.4. The sentence about this roadmap ("`ClassicalGroups`, `SchurWeyl`: the order is ClassicalGroups §2.2 → SchurWeyl §8.1 → ClassicalGroups §2.3") is accurate. The description would be right if it limited itself to the 41 roadmaps the head changes, or said which other pull request carries the rest.

## C03 — Two untouched sentences still say Layer 8 consumes ClassicalGroups' "Layer 2 carrier", the granularity the change removes from the *Needs:* lines

Layer 2 of ClassicalGroups contains §2.3, and §2.3 needs §8.1. So a reader who works out the order from these sentences still finds the cycle that the narrowed *Needs:* lines remove. The sentences are "§8.1 here consumes the Layer 2 carrier" in the ClassicalGroups supplier contract (line 1569) and "Layer 8 here consumes its Layer 2 carrier" under Downstream consumers (line 1345). Both are true about where the carrier lives. Writing "the §2.2 carrier" in both would make them agree with lines 810, 827, 893 and 908. The ownership sentences ("Layer 2 owns the Schur functor …", line 1566, and line 1403) can stay as they are.

## C04 — Untouched text: README, Exact supplier contracts, *From Tau Ceti*, Layer 0 (line 1450): `TauCeti.partitionEquivYoungDiagram` does not exist at the pins

A reader who looks up this name finds nothing. It is in neither pinned Tau Ceti nor Mathlib. The partition–diagram equivalence at the pin is Mathlib's `YoungDiagram.equivPartition : {μ : YoungDiagram // μ.card = n} ≃ n.Partition` (`Mathlib/Combinatorics/Enumerative/Partition/YoungDiagram.lean`), next to Tau Ceti's `YoungDiagram.ofPartition` and `TauCeti.shapePartition` (`Combinatorics/Young/Partitions.lean`). Name one of those instead (and the Mathlib one under *From Mathlib*). This is for a separate pull request.

## N01 — Untouched text: `Suggested.lean`, Layer 4: four theorems conclude `Nonempty (… ≅ …)` or `Nonempty (… ≃ₗ …)` without a `nonempty_` name

The four theorems are `spechtModule_tensor_sign_iso`, `inducedSpechtTranspose`, `kroneckerDoubleTranspose` and `kroneckerSingleTranspose`. §4.2 constructs the specific intertwiner `T_λ`. A name such as `nonempty_spechtModule_tensor_sign_iso` would show that the statement only asserts that some isomorphism exists. Alternatively, the file could state the `T_λ` comparison it stands for. This is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| ClassicalGroups §2.2 (cited by the changed lines): Schur functor, height vanishing, extremes | dim V = 2, λ = (1,1,1), (2,1); dim V = 1, λ = (2), (1,1) | `⋀³ℂ² = 0`; hook-content `2·3·1/(3·1·1) = 2`; `𝕊^(2)(ℂ) = ℂ`; `𝕊^(1,1)(ℂ) = 0` | agrees with the Checks of §§8.1, 8.3 |
| Section order after the change | SW L2 (Tau Ceti) → CG §2.2 → SW §§8.1, 8.3, L8 Deps → CG §2.3; CG §2.1 native only | no edge from SW Layers 2, 7 to ClassicalGroups; dependency check: 0 problems | acyclic |
| §8.1 `schurWeylDecomposition` | d=2,n=3; d=3,n=3; d=1,n=2; d=0,n=0; d=0,n=2 | `1·4+2·2=8=2³`; `10+2·8+1=27`; `1=1¹`; `1·1=1`; empty sum `0` | holds; Lean `(d n : ℕ)`, `parts.card ≤ d` matches |
| Layer 8 intro: faithful iff n ≤ d | d=1, n=2; n ≤ d | `1−(0 1)` acts by 0 on ℂ (sign shape in kernel); all λ ⊢ n have ≤ d rows, image `⊕ End(S^λ)` of dim n! | holds |
| §8.2 balanced presentation | d=n=2, μ=(1,1) and (2) | relations `2e₀e₀, e₀e₁+e₁e₀, 2e₁e₁` (dim 3, quotient 1); for (2) dim 1, quotient 3 | matches ⋀², Sym² |
| §8.3 transpose comparison | λ=(2), μ=(1); λ=μ=(1); d=1 | `s₂s₁=s₃+s₂₁` ↔ `s₁₁s₁=s₁₁₁+s₂₁`; `ω(s₁²)=s₂+s₁₁`; `𝕊^(1,1)(ℂ)=0`, `𝕊^(2)(ℂ)=ℂ` | holds |
| 4.1 sign automorphism ε | (0 1 2) in S₃; `1+(0 1)` | ε gives (0 1 2), inversion (0 2 1); `ε(1+(0 1)) = 1−(0 1)` | Check true |
| 4.2 `T_λ`, κ_t | λ=(2); λ=(2,1) | `(1+(01))² = 2(1+(01))`, κ=2; κ = 3!/2 = 3 | Check true |
| 4.3 self-duality, character form | S^(2,1) polytabloids `[2]−[0]`, `[1]−[0]` | Gram `[[2,1],[1,2]]`, det 3 (≡ 0 mod 3); `χ^(21)·sgn = (2,0,−1)` | Check true |
| 7.1 ballot reading word | shape (2,1)/(1), entries 1, 0 | word `1 0`: first prefix has one 1, no 0 | not ballot, as stated |
| 7.4 Hall form, isometry | d=2 and d=1, n=2 | `⟨p₁₁,p₁₁⟩=2`, `⟨p₂,p₂⟩=2`, cross 0; at d=1: 1, 1 | `n ≤ d` necessary |
| 7.7 Hopf structure | e₂, h₂ | `S(e₂)=h₂` (`S(eₙ)=(−1)ⁿhₙ`); coefficient of `e₁⊗e₁` in `Δ(e₂)` is 1 (`e₂(x,y)=xy`) | Check true |
| 7.8 matrix Newton | A = diag(2,3) | `(tr²−tr A²)/2 = (25−13)/2 = 6 = det A` | holds |
| 7.9 power-sum basis | r=2, d=2 and d=1 | `(x+y)²−(x²+y²)=2xy≠0`; d=1 both `x²` | Check true |
| 9.3 matching tensors | n=k=2, three matchings | Gram diagonal `n²=4`, off-diagonal `n=2`, det `4·12−2·4+2·(−4)=32` | Check true |
| 9.6 matchings | P_(4,2) | `4!/(2²·2!) = 3` | Check true |
| 9.7 labels | Sp₂, k=2; O₃, k=2 | harmonic `= Sym²ℂ²` (dim 3) since ω kills symmetric tensors; `5+3+1=9` | Check true |
| 9.9 rank-one relations | `e₁(v,−v,v)` | `−2v − (−v) + v = 0` | Check true |
| Headline: Littlewood–Richardson | `s₂₁²` | `c^(321)_(21,21)=2`; dims `80 = 9+10+5+2·16+10+5+9` | holds |
| Headline: Frobenius, Murnaghan–Nakayama | n=2 in two variables; χ^(21) at a 3-cycle | `x²+y² = (x²+xy+y²) − xy`; one rim hook (2,1), h=1: `−1` | holds |
| Headline: orthogonal FFT, false for SO_n | n=2, k=2 | O₂: `Sym²₀`, `⋀²`, ℂ distinct irreducibles, commutant dim 3 = `|B₂|`; SO₂: weights ±2 plus two trivial lines, commutant dim 6 | holds; SO exclusion needed |
| Headline: harmonic decomposition | n=3, q=2; n=1, q=2 | `8 = 5·1 + 3·1`; both shapes excluded (columns 1+1, 2 > 1), harmonic space 0 | holds |
| C04 Layer 0 dictionary name | grep at both pins | no `partitionEquivYoungDiagram`; `YoungDiagram.equivPartition` present | correction |
| N01 Layer 4 `Nonempty` conclusions | four theorems | concludes existence; §4.2 constructs `T_λ` | format note |
| C01 merge with #3027 | three-way merge of the README | one conflict, Layer 8 Dependencies line | correction |

Downstream use: `schurWeylDecomposition`, 7 clauses: tensor power → Mathlib `PiTensorProduct`; Sₙ-action → Tau Ceti `TauCeti.permTensorAction`; GLₔ-action → `TauCeti.tensorPowerRep`; complex Specht module → `TauCeti.spechtModuleℂ`; Schur functor → `TauCeti.schurFunctor` (ClassicalGroups §2.2 carrier, `ClassicalGroups/WeylModule/Basic.lean`); index set → `Nat.Partition` with `parts.card ≤ d`; summand-wise transport → Mathlib `DirectSum.lmap`.

- Merge-base comparison: no layer or heading removed, retitled or added; `Suggested.lean` unchanged; the 8 lines change only citation strings.
- Cross-roadmap citations resolved: ClassicalGroups §2.2 (on `main` and at this head), ClassicalGroups §§2.1, 2.3 at this head, and SchurWeyl §8.4 and ClassicalGroups at the head of #3027. The open revisions of ClassicalGroups drop no id cited here.
- Library declarations opened at the pin: `TauCeti.schurFunctor` (abbrev, `ClassicalGroups/WeylModule/Basic.lean`), `TauCeti.YoungTableau.intertwiningMapEquivWeylModule` (`WeylModule/Multiplicity.lean`), `TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom` (`Symmetric/TensorAction/GeneralLinear.lean`), `TauCeti.mem_range_permTensorActionAlgHom_iff_forall_commute` (`Symmetric/TensorAction/SchurWeyl.lean`), `TauCeti.sum_finrank_spechtModule_mul_finrank_weylModuleOfShape` (`WeylModule/SchurWeyl.lean`), Mathlib `YoungDiagram.equivPartition`.
- Elaboration: `lake env lean` on `Suggested.lean`: 26 `sorry` warnings, no other message. `#check @name` for all 41 declarations, elaborated once: no error, and the Layer 8 types match §§8.1–8.2 (`d n : ℕ`, `parts.card ≤ d`, both equivariances).
- Dependency check output: `depcheck: 50 roadmaps, 243 edges, 0 problem(s)`.
- Automatic checks rerun: the four `Nonempty`-naming hits are real and in untouched text (N01). The changes outside the folder are all in folders this pull request owns.
- Seeded sample: §§8.1, 8.3 fall in the changed text and §8.2 next to it. §§4.1–4.3, 7.1, 7.4, 7.7–7.9, 9.3, 9.6, 9.7 and 9.9 are untouched and unaffected; one Check from each was recomputed above.

Overlap check: read ModularSchurWeyl (open), ClassicalGroups (on `main`, at this head and at its open revisions), SymmetricFunctions and NonintersectingPathsAndLGV (on `main`). The Schur functor `𝕊^λ(ℂᵈ)` is owned by ClassicalGroups §2.2 and consumed here. The complex simultaneous decomposition is owned here (§8.1) and consumed by ClassicalGroups §2.3. The stable ring `Λ_R` and its Hall form are owned here (§7.5) and consumed by SymmetricFunctions. The modular Schur algebra, its centralizer over every commutative ring and the exact Schur functor `S(n,d)`-mod → `kSₙ`-mod are ModularSchurWeyl's. Finite Jacobi–Trudi is Tau Ceti's (`TauCeti.diagramSchurPoly_eq_det_hsymmInt`), and NonintersectingPathsAndLGV only uses it. Nothing else is shared.

Source independence: changed passages only: 4 passages (the four citation phrases) compared with 0 sources, since none restates a source; nothing shared. Largest share Macdonald, 9 of about 50 source mentions. Contents not compared, because no layer is added, removed or reordered.

Research link: Layer 9's first fundamental theorem and the Brauer-algebra dualities are the classical-group Schur–Weyl dualities of Brauer (1937), Dipper–Doty–Hu (2008) and Doty–Hu (2009). Layer 7's stable ring and Littlewood–Richardson rule (Macdonald 1995; Fulton 1997) are what KacMoody, TensorProductCombinatorics and DeligneWeightsAndPurity consume. This rests on the README's References and Downstream consumers.

## Not verifiable

- Fulton–Harris, Theorem 6.3 and §6.1 (§§8.1, 8.2): no legal copy. GTM 129 is paywalled, and the only online copy found is on a third-party course page, which was not read.
- Goodman–Wallach, §9.1.1 (§8.1): no legal copy. GTM 255 is paywalled, and the author's page carries only Appendix F.
- James, LNM 682, Theorem 16.4 (§8.3): no legal copy (paywalled).
- Macdonald, I.7 and I.9 (§8.3): no legal copy. The OUP edition is paywalled, and the only online copy found is on a third-party course page, which was not read.

These four locators are in text the change does not alter. The change touches only the *Needs:* citations next to them.

Automatic checks set aside as false positives: the check that flags files changed outside the roadmap folder listed 41 files. All of them are in folders this pull request owns, each reviewed separately.

## Source issues

- none

## For the human reviewers

- none
