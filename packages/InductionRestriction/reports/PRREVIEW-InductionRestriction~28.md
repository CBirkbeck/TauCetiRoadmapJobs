# Review of InductionRestriction (pull request #6911 at b2ca7d3)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 94 changed lines since `a47988c`. The added §0.2, its source locators, library inputs, examples and comparisons were checked; both previous findings are repaired, and no blocking finding remains. Accepted with two small corrections, concerning concurrent revisions and inherited namespace references, and no format notes. Nothing requires a separate human decision beyond final approval.

## C01 — The overlapping revisions need a stated merge order

The description gives no order for the concurrent revisions of this README. The new EGNO reference at `TauCetiRoadmap/RepresentationTheory/InductionRestriction/README.md`, line 1733, conflicts with the Simpson and Godfard entries that #6769 inserts at lines 1655 and 1658 of the same file. Separately, #3027's §6.2 route, line 982, asks for an induction–inflation comparison, whereas this head preserves main's route through `FDRep.character_sub_finrank_mem_indLinearCharacterDiffSpanInt`, lines 1069–1085. State which revision is rebased on which; for example, #6769 and #3027 can rebase on this revision, retaining main's statements and resolving the reference insertion together.

## C02 — Untouched text: README §5.2 gives six existing declarations the wrong namespace

The references in `TauCetiRoadmap/RepresentationTheory/InductionRestriction/README.md`, lines 838–863 and 1673–1685, still prefix six declarations with `TauCeti.Representation` although they live in `Representation`. At the pin, `conjSubrep`, `conjSubrepOrderIso` and `isAtom_conjSubrep_iff` are in `TauCeti/RepresentationTheory/Induction/Clifford/Basic.lean`, lines 107, 183 and 205; `exists_isAtom_forall_nonempty_linearEquiv_conjSubrep` and `isotypicComponents_eq_range` are in `Clifford/Orbit/Basic.lean`, lines 135 and 147; `isSemisimpleRepresentation_comp_subtype` is in `TauCeti/RepresentationTheory/Semisimple/Restriction.lean`, line 48. Removing the extra `TauCeti.` makes these pointers resolve. These references are unchanged from main and should be corrected in a separate pull request.

## Verified sound

The seeded sample meets the changed text only at §0.2. The other sampled sections, the existing headline theorems and their signatures are unchanged and unaffected by this addition; they were not re-reviewed as new work.

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §0.2 restriction keeps modules and maps | Trivial group; zero representation; sign pulled back along `S₃ → C₂` | Carriers: `0 → 0`, `k → k`; transposition acts by `−1` on both restricted descriptions | Agree | None |
| Tensorator equivariance | Sign tensored with sign over ℚ; transposition in S₃ | Tensor of actions: `(−1)(−1)=1`; action on tensor product: `1` | Agree | None |
| Tensorator over a ring | `k=ℤ/4`, sign lines, tensor coefficient `2⊗2` | Both maps give coefficient `2·2=0`; no division by group order | Agree | None |
| Unit map and equivariance | Trivial line; zero ring | Nonzero ring: `1 ↦ 1`, action `1`; zero ring: `0 ↦ 0`, identity equals zero | Agree | None |
| Naturality of tensorator | Trivial ℤ-lines, maps multiplying by 2 and 3 | Both composites send `1⊗1` to `6(1⊗1)` | Agree | None |
| Associativity compatibility | Three trivial ℤ-lines, input `(2⊗3)⊗5` | Both paths give `2⊗(3⊗5)`, coefficient 30 | Agree | None |
| Left and right unit compatibility | Trivial ℤ-line, vector 3 | Left: `1·3=3`; right: `3·1=3`; comparison maps give 3 | Agree | None |
| Braiding compatibility | ℚ², basis tensors | Both paths send `e₁⊗e₂` to `e₂⊗e₁`; negative flip gives its negative | Agree; excludes wrong sign | None |
| Action restriction structure maps | Any monoidal category, objects X,Y | Unit, tensorator and inverses: `id`; both inverse composites: `id` | Existing input | None |
| Action restriction is braided | Any braided category | Two paths: `β(X,Y)∘id=β(X,Y)` and `id∘β(X,Y)=β(X,Y)` | Agree | None |
| Rep–Action restriction comparison | Two trivial ℤ-lines; tensor `3⊗5` | Both underlying maps are identity on `3⊗5`, coefficient 15 | Agree | None |
| Forgetful tensor structure | Sign lines of C₂ over ℚ | Both tensor comparisons send `2⊗3` to `2⊗3`; unit sends 1 to 1 | Agree | None |
| Forgetful square and action comparison | Regular S₃-module over ℚ | Both paths have dimension 6 and the same linear maps; comparison is `I₆` | Agree | None |
| Composition and identity comparisons | `C₃ → S₃ → C₂` and identity homomorphisms | Pulled-back sign sends generator to `1` by either route; identity restriction sends a transposition to `−1` | Agree | None |
| Further composition coherence | Three composable homomorphisms | Components: `id∘id=id` on both associations; actions: `ρ(f(q(r(h))))` on both | Agree | None |
| Finite-dimensional restriction and inclusions | Dimensions 0, 1, 2 | Restricted dimensions `0,1,2`; included tensors have dimensions `0·2=0`, `1·2=2` on both paths | Agree | None |
| Dual comparison | C₃-character with value ω, `ω³=1`, `ω≠1` | Restricted dual and dual restriction both give `ω⁻¹=ω²`; omitting inversion gives ω | Agree; excludes wrong convention | None |
| Evaluation and coevaluation | ℚ², generator of ℤ acts as `diag(2,1/2)` | Dual acts as `diag(1/2,2)`; evaluation: `(1/2)·2=1`; coevaluation coefficients: `2·(1/2)=1`, `(1/2)·2=1` | Agree | None |
| Duality in dimension zero and characteristic 2 | Zero space; trivial 𝔽₂² | Zero space: unique pairing; dimension two: evaluation of coevaluation `1+1=0`, each triangle sends `eᵢ` to `eᵢ` | No characteristic restriction needed | None |
| Faithfulness and linearity | Trivial 𝔽₅-lines, maps 3 and 4 | Maps remain distinct; addition `3+4=2` and scaling `2·3=1` before and after restriction | Agree | None |
| Limits, colimits and exactness | `0 → 𝔽₂ → 𝔽₂² → 𝔽₂ → 0`, unipotent C₂-action | Before/after restriction: kernel and image `⟨e₁⟩`; cokernel dimension 1; underlying matrices unchanged | Exact on both sides | None |
| Fullness for surjective pullback | Regular C₂-module over 𝔽₃, pullback along sign | Equivariant endomorphisms: 9 before, 9 after; arbitrary linear endomorphisms: 81 | Full pullback; forgetting not full | None |
| Non-full subgroup restriction | Trivial and sign lines, `1 → C₂`, characteristic ≠2 | Before: `a=−a` forces `a=0`, Hom dimension 0; after: arbitrary a, dimension 1 | Claimed failure holds | None |
| Nonsplitting before restriction | `J=I+N` on 𝔽₂² | `J²=I`; three lines, one invariant; invariant complements to `⟨e₁⟩`: 0 | Claimed failure holds | None |
| Complements after restriction | Same space over trivial group | Complements: `⟨e₂⟩`, `⟨e₁+e₂⟩`, count 2; generally `⟨e₂+a e₁⟩`, one per a | Claimed count holds | None |
| §5.2 translation underlying C02 | Complex standard S₃-module restricted to A₃ | Constituents `λ,λ²`; transposition interchanges them; orbit size 2, stabilizer size 3, index `6/3=2` | Mathematics unchanged | Correct namespace separately |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | No other roadmap; Mathlib and Tau Ceti only | Yes | Yes | All new prerequisites are library inputs; transitivity refers to existing Layer 0 and its pinned declaration |

- Source locators checked: 2, EGNO Examples 2.3.4 and 2.5.1, printed pages 26 and 32; author-final text lines 1698, 1728–1735, 1998 and 2010–2018.
- Pinned inputs opened: all 15 named Tau Ceti inputs, in `TauCeti/CategoryTheory/Action/Monoidal.lean:53`, `Action/Restriction.lean:45`, `Monoidal/Rigid/Functor.lean:142`, `RepresentationTheory/Rep/ChangeOfGroup.lean:313` and `Induction/Transitivity.lean:176`; Mathlib definitions and instances in `Mathlib/RepresentationTheory/Rep/Res.lean:37`, `Rep/Basic.lean:481`, `FDRep.lean:65`, `Tannaka.lean:42` and `Mathlib/CategoryTheory/Action/Monoidal.lean:68`.
- Cross-roadmap prerequisites in the addition: 0; its 15 Tau Ceti names and Mathlib inputs resolve with hypotheses covered by the statement.
- Automatic checks: all passed, including the targeted build, dependency check, section check and supplier-gap check; no failed check was set aside.
- Independent dependency output: `depcheck: 64 roadmaps, 228 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD block)`.
- Independent elaboration: exit 0, exactly 13 `sorry` warnings, no other warnings; all 27 declarations also checked with `#check @name` in a scratch copy.
- Record comparison: 94 inserted lines, 0 deleted or replaced lines; all 12 layer headings and old items retained; 0 changed Lean declarations, 0 changed existing fingerprints, 0 outside-folder changes; parent metadata has `core = true`.
- Concrete finite checks: 36 S₃ products for the sign homomorphism, 3 lines of 𝔽₂², and 81 matrices over 𝔽₃; counts are recorded in the table.

**Earlier review.** R01 is repaired: “use Tau Ceti's existing `Action.resMonoidal`” (line 192) and “their monoidal compatibility is the target” (line 216), together with the explicit dual-transport inputs at lines 224–232, distinguish supplied constructions from new work. R02 is repaired: “Examples 2.3.4 and 2.5.1” now names the authors at lines 188–190 and resolves to the complete reference at lines 1733–1737. Both locators were read. C01's coherence wording and C02's obsolete description claim are repaired. The former C03 names have been corrected by the incorporated main text; the previous linter note N02 no longer occurs. The earlier namespace observation survives only in untouched text, as C02 above; the remaining style suggestions need no remark.

**Signatures and headlines.** The 27 elaborated types agree with the unchanged signatures. `AbstractUCE.derived` legitimately drops `[Group G]`: it is the commutator subgroup of `FreeGroup G`, which needs only a type of generators. The resolver's seven unresolved-name leads are six declarations in this file and its namespace. The unchanged headlines are the structural and character forms of Clifford's theorem, Clifford correspondence, universal central extensions and their kernels, scalar Clifford obstruction, and essential surjectivity of the crossed-product multiplicity functor; the finite-biproduct Mackey statement is also present. The docstring records the missing intermediate-subgroup multiplicity carrier for §7.8. Section 0.2 adds functor structures and their compatibility laws, not a new deep headline requiring an admitted signature. No new admitted declaration needs a one-tactic padding probe; old admissions were not reclassified in this change review.

Downstream use: symmetric monoidal restriction of representations, 5 clauses: arbitrary commutative ring and group homomorphism → Mathlib `Rep.resFunctor`; diagonal tensor action → Mathlib `Rep.tensor_ρ`; identity tensorator equivariance → Tau Ceti `Rep.isIntertwiningMap_tensor_res`; coherence and symmetry → §0.2; compatible forgetting and composition → §0.2 and `TauCeti.Rep.resFunctorCompIso`.

Downstream use: restriction on finite-dimensional representations with dual compatibility, 5 clauses: native finite-dimensional carrier → Mathlib `FDRep`; restriction structure → Tau Ceti `Action.resMonoidal`; general dual transport → `CategoryTheory.Functor.mapExactPairing` and `mapRightDualIso`; identity comparison and evaluation/coevaluation → §0.2; exactness and inclusion comparisons → §0.2 using Mathlib `Rep.res_map_exact` and the underlying vector-space maps.

A 13-line native-interface probe also elaborated without warnings: finite dimensionality of the restricted `FDRep`, its representation action, the forgetful-square equality, and `Rep.res_map_exact`. Writing `FDRep.ρ` explicitly disambiguates it from `Action.ρ`; no additional mathematical hypothesis was needed.

Overlap check: read FiniteGroupInvariants (#6060, #3027), CharacterTheory (#6792, #6841), PolynomialGaloisGroupsPartIII (#5447), ModularCharactersAndBlocksPartII, ModularInduction and ArtinRepresentations. InductionRestriction owns Mackey/Clifford theory, projective representations and the finite-group Gassmann adapters; the others consume these for character theory, modular Grothendieck groups, blocks, finite-group invariants and arithmetic applications. None owns the new representation tensor comparisons. General monoidal action restriction and dual transport belong to the pinned Tau Ceti modules cited above. Open-head, main and board-package searches by these objects found no second owner; #6847 merges cleanly. The concurrent #6769 reference insertion and #3027's differing preserved §6.2 route are covered by C01.

Source independence: changed passages only; 7 prose passages compared with 1 source, EGNO, including the representation, action, forgetting, composition, finite-dimensional, exactness and example paragraphs; no copied expression or reused source material found. EGNO supplies both changed locators (2 of 2). No layer was added, removed or reordered, so arrangement comparison is outside this change review; EGNO's contents were available. The broader unchanged bibliography was not re-audited.

Research link: The added tensor restriction and forgetful comparisons are the representation-category examples of Etingof–Gelaki–Nikshych–Ostrik (2015), Examples 2.3.4 and 2.5.1. They connect the roadmap's representation functors to tensor categories and representation-ring operations. This rests on the added reference and the pinned representation-ring use of monoidal action restriction.

Scope: mainstream mathematics — finite-group representation theory; the added section is stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories (American Mathematical Society, 2015; publisher read from the copy's own footer). Serre (Springer GTM 42, 1977), Isaacs (Academic Press 1976), Curtis–Reiner (Wiley 1981) as the README gives them, not opened this round.

## Not verifiable

- None within the changed passages. The EGNO publisher fetch returned HTTP 403, but the sources cache held the publisher-authorized author-final version, which was read. Unchanged seeded targets and their source texts are outside this review of the addition.

## Source issues

- none

## For the human reviewers

- none
