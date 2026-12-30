# Review of EnrichedCategories (pull request #10444 at f088f56)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `9f7510f`. The revised module-enriched functor comparison, determinant example, Mathlib references and editorial fingerprint classification were checked; no blocking finding remains. Accepted with one small correction and one format note, both concerning untouched text for separate work. Kelly’s text could not be retrieved through the source service; that limitation is recorded for the human reviewers.

## C01 — Untouched text: EnrichedCategories/metadata.toml omits its core classification

`TauCetiRoadmap/EnrichedCategories/metadata.toml`, line 1, contains only `topic = "math.CT"`. This algebraic category-theory roadmap belongs to the core library, but workers choosing core roadmaps will skip it. A separate pull request should add `core = true`; this file is unchanged here.

## N01 — Untouched text: README §4.1.1 presents proposed names as declared identifiers

In `TauCetiRoadmap/EnrichedCategories/README.md`, line 232, `HasTensor K X`, `HasCotensor K X`, `HasTensors V C` and `HasCotensors V C` have no declarations in `Suggested.lean`. A separate wording correction could identify these as proposed names; this is the previous review’s unchanged format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §8.1.3: module enrichment and linear categories | One object, endomorphism ring ℤ | Unit map sends 1 to 1; composition sends a⊗b to ba; (2+3)·4 = 8+12 = 20 | Bilinearity gives the tensor map; evaluation at 1 recovers ordinary morphisms | none |
| §8.1.3: degenerate bases and object sets | Zero coefficient ring; empty category | Every module element is 0=1·x=0·x; each hom has one element; empty object set gives zero hom pairs | Both descriptions agree without nontrivial-ring or nonempty-category hypotheses | none |
| §8.1.3: enriched functor implies both classes | Identity of the one-object ℤ-category | F(2+3)=5=F(2)+F(3); F(2·3)=6=2·F(3); hom map is idℤ | Module morphisms preserve addition and scalar multiplication | none |
| §8.1.3: both classes give enriched hom maps | General F; evaluation of the recovered map | (F.mapLinearMap R)(f)=F.map(f); recovered value at 2+3 is 5 for idℤ | Same object map; functor identity/composition laws give enriched laws on pure tensors | none |
| §8.1.3: determinant preserves multiplication and identity | All 256 ordered pairs in M₂(𝔽₂); identity | 256 equalities det(AB)=det(A)det(B); det(I)=1; E₁₂E₂₁=E₁₁ gives 0=0·0 | Ordinary functor, also with diagrammatic composition | none |
| §8.1.3: determinant preserves both scalars | All 32 scalar–matrix pairs | det(0A)=0=0det(A); det(1A)=det(A)=1det(A) | Satisfies the scalar law of Functor.Linear | none |
| §8.1.3: determinant fails additivity | A=E₁₁, B=E₂₂ | det(A)=0; det(B)=0; det(A+B)=det(I)=1≠0+0 | Excluded by Functor.Additive, hence not module-enriched | none |
| Added supplier entries: Additive and mapLinearMap | Pinned declarations and elaborated binders | Additive: one map_add field; Linear: one map_smul field; mapLinearMap: both instance arguments | Names, modules and required hypotheses agree | none |
| C01: core key | Metadata at base and head | One topic entry on each side; zero core entries | Inherited omission | C01 |
| N01: proposed tensor-class names | README §4.1.1 against Suggested.lean | Four proposed names; zero corresponding declarations | Inherited form issue | N01 |

- Source sample: the changed part of seeded §8.1, item §8.1.3, checked against native definitions; §1.1.2 read as its prerequisite. No literature locator was added; Kelly §§1.2–1.3 could not be retrieved. Other sampled sections are untouched and unaffected.
- Pinned declarations opened: `CategoryTheory.Linear` (Mathlib/CategoryTheory/Linear/Basic.lean:50), `Functor.Linear` and `Functor.mapLinearMap` (Mathlib/CategoryTheory/Linear/LinearFunctor.lean:36,95), `Functor.Additive` (Mathlib/CategoryTheory/Preadditive/AdditiveFunctor.lean:40), `EnrichedFunctor` (Mathlib/CategoryTheory/Enriched/Basic.lean:293).
- Changed-section prerequisites: one internal citation, §1.1.2, and native Mathlib declarations; no cross-roadmap supplier citation added or changed. The added supplier entries name existing declarations, not new targets.
- Automatic checks: all passed at this head, including the targeted build, dependency check, section check and supplier-gap check; none set aside. Independent dependency and section runs also passed, with their output below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EnrichedCategories/Suggested.lean` succeeded with six existing `sorry` warnings and no errors. A separate native-API probe elaborated `F.mapLinearMap R` with `[F.Additive] [F.Linear R]`, without additional hypotheses.
- Signatures: all 17 supplied elaborated types compared with their declarations; required category, monoidal and enrichment binders remain present. No Lean declaration changed or is affected; no new padding or headline-signature obligation arises.
- Record and description: eight layers, 43 headings and 34 labelled items retain their ids, order and statements except the specified clarification. No unrelated outside change. The title and description accurately identify the comparison and determinant witness. The sole fingerprint entry, EnrichedCategories.8.1.3, is correctly editorial: “R-linear functors” already means linear hom maps, including additivity.
- Filed text: none found.

```text
depcheck: 165 roadmaps, 1141 edges, 0 problem(s)
sections: 0 finding(s) against 9f7510f0781b (CYCLE, UNRESOLVED and HELD block)
```

Previous review: there were no blocking findings. Its N01 is not repaired: “Define `HasTensor K X`, `HasCotensor K X`” remains in §4.1.1, line 232, and is carried above only as an untouched-text format note. Its repaired C01 concerned the description of pull request #5440, not this pull request; #10444’s description independently matches this change. The earlier question about Kelly–Lack, Proposition 2.4 in §7.2.2, remains unverified in untouched text and is outside this correction.

The unchanged headline list is: enriched functor categories and Yoneda (§§3.2–3.3), tensors/cotensors and closed actions (§4.2), enriched adjoints of restriction (§6.2), and cocompleteness/local presentability of enriched categories (§7.2). None depends on the converse linear-functor comparison in §8.1.3. The first three remain identified in the module docstring; the fourth remains stated there as two theorems. This change adds no headline theorem.

Overlap check: read EnrichedHomotopyTheory, MonoidalModelCategories and BousfieldLocalization on main and at #6810, plus DGAndStableInfinityCategories at #7173 and the ModelCategoryTheory family’s scope at #6810. EnrichedCategories owns ordinary enriched functors, tensors/cotensors, enriched diagram categories and their colimits; these three ModelCategoryTheory consumers use them to construct model structures and localizations. DGAndStableInfinityCategories owns dg model structures and stable ∞-categorical comparisons, not the module-enriched comparison changed here. Object searches found no new competing owner of this correction. The EnrichedCategories text at #6810 retains the old §8.1.3; its other edits merge cleanly with this change and do not prescribe another version of this target.

Source independence: changed passages only: the comparison and supplier listing were compared with three pinned Mathlib files (Linear/Basic, Linear/LinearFunctor, Preadditive/AdditiveFunctor); the determinant passage was independently recomputed. No copied exposition or reused source material found. Kelly has the largest unchanged citation share, 31 of 44 named-source citation occurrences, excluding the illustrative locator in line 41. Kelly’s text was unavailable; no layer was added, removed or reordered, so arrangement was not re-reviewed.

Research link: the README supplies enriched categorical foundations to ModelCategoryTheory’s MonoidalModelCategories and EnrichedHomotopyTheory. Muro, arXiv v4 (2014), §1, pp. 1–2, constructs Dwyer–Kan model structures using general enriched categories and includes chain-complex bases. This connection rests on the README’s consumer statements and Muro’s introduction.

Scope: mainstream mathematics — correction of an existing category-theory comparison, with no new target or source. Kelly’s monograph (Cambridge University Press, 1982; TAC reprint 10, 2005) has its venue verified on the [journal’s bibliographic page](https://www.tac.mta.ca/tac/reprints/articles/10/tr10abs.html); the correction directly uses pinned Mathlib structures.

The scope tests for the addition pass: the subject is algebraic category theory; it clarifies existing published mathematics rather than adding a result; no contributor manuscript or repository supplies a new notion; and the corrected interface directly connects the existing enrichment and linear-category APIs.

## Not verifiable

- Kelly §§1.2–1.3: the source service refused the journal PDF because its host has no configured licence class; only bibliographic metadata was verified. The changed comparison was checked directly against the pinned mathematical definitions.
- The earlier Kelly–Lack Proposition 2.4 question concerns untouched §7.2.2 and was not resolved by this review; the previously reported inaccessible sources outside the change were not re-requested.

## Source issues

- none

## For the human reviewers

- **Not tested.** Kelly carries most existing citations. Its text could not be retrieved through the source service, so wording was not compared with Kelly this round. The changed native-API comparison and its counterexample were checked independently.
