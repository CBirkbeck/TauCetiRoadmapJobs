# Review of AdelicAlgebraicGroups (pull request #4856 at 453ffe3)
**Verdict:** accepted

**Summary.** An incremental re-review: the 115 lines by which this folder differs from `e8feaff` are text of `main` (§1.5a, §4.2a, the two unimodularity locators and the list entries for them), brought in by merging `main`; the pull request's own change to the folder (§§2.8, 2.9, 3.9, 4.15 and the §3.1 definition) is the same patch as before. The merged sections were checked against their sources and computed, and nothing in them is wrong. There are no findings and one small correction, on a sentence of the description that the merge has made inexact; nothing is left for a human to decide.

## C01 — The description calls the §2.6 against §§2.8–2.9 clash "the only conflict" of #3027 with this head in this README; at this head there are six

The description says: "AdelicAlgebraicGroups is also edited by #3027, which inserts a §2.6 at the end of Layer 2, where this one inserts §§2.8–2.9: the only conflict of an open pull request with this head in that README." A reader who rebases #3027 on this pull request, as the next sentence asks, expects one conflict and meets six.

A trial merge of this head with #3027 at `5181fd7` gives six conflict blocks in `TauCetiRoadmap/AdelicAlgebraicGroups/README.md`: the guide to the layers in the Summary, the §2.6 against §§2.8–2.9 block, the introduction of Layer 4, the Layer 4 bullet of Scope and ownership, the "Lattices in vector spaces" line of the Mathlib contract, and the Kneser and Oesterlé entries of the References. The same trial merge of #3027 with `main` gives the five others without the Layer 2 block: they are #3027's own conflicts with the text of §§1.5a and 4.2a that `main` now has, and this head carries them because it has merged `main`. The text that would be right: "…where this one inserts §§2.8–2.9: the only conflict that this pull request's change adds between #3027 and that README (#3027 conflicts in five more places with the §§1.5a and 4.2a text now on main, which it resolves against main in any case)."

## Previous findings

- none: the review of `e8feaff` raised no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| The pull request's own change to the folder | patch of the folder against the merge base, at `e8feaff` (base `5cf9e1b`) and at this head (base `30a4ed9`) | same patch identity `46e0762…` at both; 330 insertions, 3 deletions; headings added §§2.8, 2.9, 3.9, 4.15, removed 0 | unchanged since the previous review | none |
| The 115 lines since `e8feaff` | patch `e8feaff`→head against patch `5cf9e1b`→`main` of the folder | same patch identity `39fac5d…`; `Suggested.lean` equal to `main`'s | all of it is `main`'s text | none |
| §1.5a Check: `U = g GL₂(ℤ̂) g⁻¹`, `g_p = diag(p, 1)` | `[[a,b],[c,d]] ∈ GL₂(ℤ_p)`; vectors `(px, y)` and `(1, 0)` | conjugate `[[a, pb],[c/p, d]]`; `(px, y) ↦ (p(ax+by), cx+dy) ∈ pℤ_p ⊕ ℤ_p`; `c = 1`: `(1,0) ↦ (a, 1/p) ∉ ℤ_p²` | true; the family of (c) differs from that of `L` at `p` | none |
| §1.5a (c), the route's lattice | `L = ℤ²`; `U = GL₂(ℤ̂)`; `U` of the Check | first: `M = (L_v)`. Second: `[U_p : U_p ∩ GL₂(ℤ_p)] = p + 1`; the sum of transforms is `ℤ_p ⊕ p⁻¹ℤ_p = p⁻¹(pℤ_p ⊕ ℤ_p)`; `M_ℓ = L_ℓ` for `ℓ ≠ p` | a `U`-stable family, equal to `L` outside `{p}` | none |
| §1.5a locators | [Borel] §2.1 and §8.7 in the text | §2.1 on printed p. 11 (lattices, `Λ_p = 𝔬_p^n` for almost all `p`); §8.7 on printed pp. 28–29 (stability groups open and compact; stable lattice as a finite sum of transforms) | supports (a)–(c) as cited | none |
| §4.2a statement | [Rapinchuk] Theorem 2.3; `D¹`, `S = {p}` split; `S = {∞}`; `S = ∅`; `SL₂/ℚ`, `S = {∞}` | source: connected absolutely almost simple, global field, any finite `S`; dense iff simply connected and `G_S` noncompact, printed p. 12. `D¹(ℚ_p) ≅ SL₂(ℚ_p)` noncompact; `D¹(ℝ) = SU(2)` compact; `G_∅ = 1` | hypotheses equal the source's; Checks true | none |
| §4.2a against §4.2 | `S ⊇ ∞`: `G(F)·G_S` against the set of `Approximation.HasStrongApproximation` | both are `G(F)·{y : y_v = 1 for finite v ∉ S_f}`; for `S ⊉ ∞` the predicate's set is strictly larger (it keeps all archimedean factors), as the section says | consistent; no second owner of the `S ⊇ ∞` case | none |
| §1.5 unimodularity, new locator | [Oesterlé] I, 5.3–5.4; `GL₂`; Borel subgroup of `GL₂` | modulus `‖det∘Ad‖⁻¹`, local form in the proof of 5.3; reductive: `det∘Ad = 1`; Borel subgroup: `det Ad(diag(a,b)) = a/b ≠ 1` | printed p. 23; supports both items | none |
| Description: "51 README files and fourteen Lean files"; title "Close 187" | file list against the merge base; the body's breakdown | 51 `README.md`, 14 `Suggested.lean`, 0 other files, 0 outside the 51 folders; 140 + 47 = 187, 107 + 33 = 140 | agrees | none |
| Description: #3027 "the only conflict … with this head in that README" | trial merges of #3027 (`5181fd7`) with this head and with `main` (`50e96f1`) | 6 conflict blocks with this head, 5 with `main`; the sixth is §2.6 against §§2.8–2.9 | inexact | C01 |

The rows for the roadmap's other statements stand as in the previous review, of `e8feaff`: the diff changes none of them.

Supplier citations of the changed passages (§§1.5a and 4.2a cite no other roadmap; the diff rewords the locator of the §1.5 unimodularity item and one sentence of the Layer 1 Dependencies, and the roadmaps those two passages name were opened at this head and on `main`):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 *Local unimodularity of reductive groups* | ReductiveGroupsPartII RG2.4 (`Decomposition.modularCharacter_eq_one`) | yes: Layer RG2.4, item *iwasawa-integration-and-unimodularity* in RG2.4.4, and the theorem of that name in its `Suggested.lean`; same on `main` | yes: `G(E)` unimodular for connected reductive `G` over a nonarchimedean local field, any characteristic, which covers the characteristic-0 use | citation unchanged by the diff; only the source locator moved to [Oesterlé] |
| §1.5 *Local unimodularity of reductive groups* | RepresentationTheory/LieGroups layer 9 | yes: Layer 9 (Cartan, Iwasawa and KAK decompositions, §§9.1–9.5); identical on `main` | yes, as an input: it supplies the real decompositions; archimedean unimodularity is this item's own target, not claimed of the supplier | citation unchanged by the diff |
| Layer 1 Dependencies | ReductiveGroupsPartII RG2.1 and RG2.4 | yes: Layers RG2.1 and RG2.4 | yes (RG2.4 as above; RG2.1 valued root data and the arithmetic invariants of RG2.1.5) | sentence unchanged apart from the added Mathlib clause |
| Layer 1 Dependencies | ReductiveGroupsPartII §RG2.3.1 | yes: RG2.3.1, item *reductive-model* | yes: defines `IsHyperspecialSubgroup` as the integral points of a reductive model, the predicate §1.6 uses at `O = 𝒪_v`, `K = F_v` | line rewrapped only |
| Layer 1 Dependencies | ReductiveGroups layers 1 and 7 | yes: Layer 1 (representations = comodules), Layer 7 (structure theory); on `main` | yes | line rewrapped only |
| Layer 1 Dependencies | GlobalNumberFields layers 4, 5, 6 and 8 | yes: completed roadmap, layers 4 (finite adeles), 5 (full adeles), 6 (strong approximation and ideles), 8 (finite extensions) | yes | unchanged by the diff |
| Layer 1 Dependencies | RepresentationTheory/LieGroups layers 2 and 9 | yes: Layer 2 (closed-subgroup theorem), Layer 9 | yes | unchanged by the diff |

- Source locators checked against the text: 5 ([Borel] §2.1 and §8.7; [Rapinchuk] Theorem 2.3; [Oesterlé] I, Proposition 5.3 and Corollary 5.4), each with its printed page read from the running head. The seeded sample falls in the changed passages at §1.5a only.
- Library declarations opened at the pin: `Submodule.IsFullLattice` (Mathlib, `Algebra/Module/Lattice/Full.lean`), `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective` (Tau Ceti, `Topology/Algebra/PointTopology/Functoriality.lean`; a surjection of algebras gives a closed embedding of points into a T1 ring), `Approximation.HasStrongApproximation` (this roadmap's `Suggested.lean`).
- Internal citations of the changed sections resolved: *Stable lattices for compact p-adic matrix groups* (§4.3), *The general linear group* (§1.4), *Functoriality of adelic points* and the discreteness of `G(F)` (§1.3), *strong-approximation-sufficiency* and *quaternion-norm-one-strong-approximation* (§4.2); reference entries Kneser, Oesterlé, Platonov, Platonov–Rapinchuk, Rapinchuk present.
- Record: against `main` no layer is removed or retitled, no heading is removed, and `Suggested.lean` is `main`'s.
- Automatic checks at this head: every check of the worker passed. Dependency check: `depcheck: 43 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 19 `sorry` warnings, no error.
- The description was read at the live head of the pull request, which is this head; its sentences about this folder other than the one of C01 agree with it, as in the previous review.
- Overlap check: read ReductiveGroupsPartII, GlobalFields, AdelicUnitaryGroupsAndAlgebraicModularForms; nothing shared (as at `e8feaff`; no id this README cites is dropped by an open pull request, and this one drops none).

Source independence: 4 passages compared with 3 sources (changed passages only: §1.5a with [Borel] §§2.1 and 8.7, §4.2a with [Rapinchuk] Theorem 2.3, the unimodularity items with [Oesterlé] I, 5.3–5.4), none shared beyond what the statements force; largest share [Borel], 51 of about 300 locators; arrangement not compared, as the change adds, removes and reorders no layer.

Research link: Layer 3 is the adelic reduction theory of Borel–Harish-Chandra as in Arthur (2005), §8; unit 3.9 states the parabolic-quotient estimates of Beuzart-Plessis–Chaudouard–Zydor (2022), §2.4, and unit 2.9 their measures of §2.3, used by GanGrossPrasadUnitaryGroups; 2.8 feeds BorelRegulators. Rests on the README, the consumers' READMEs, Arthur §8 and BPCZ §§2.3–2.4.

Scope: mainstream mathematics — the additions §§3.9 and 2.9 are stated in Beuzart-Plessis–Chaudouard–Zydor, Publ. Math. IHÉS 135 (2022), read in the publisher's file; §§2.8 and 4.15, without locator, are derived from §§2.1, 2.4, 3.1, 3.4 and close contracts consumers declare on main. No cited work is the author's.

## Not verifiable

- The sentences of the description about the other roadmap folders of the pull request, and its counts over the whole pull request beyond their own arithmetic (187 declarations, 106 units, 27 suppliers, 29 consumers), were not checked here: each folder has a review of its own.
- [Platonov–Rapinchuk], §7.4, cited in §4.2a for the archimedean places outside `S`, and [Kneser] were not opened: neither text is among those held; [Rapinchuk] Theorem 2.3 carries the statement.
- No refereed locator was looked up for §§2.8 and 4.15, which cite none; their routes rest on sections of this roadmap, and earlier reviews read them.
- The five declarations of `Suggested.lean` that may have lost a section binder were not compared with the README: the file is `main`'s and the pull request does not touch it.

## Source issues

- none

## For the human reviewers

- none
