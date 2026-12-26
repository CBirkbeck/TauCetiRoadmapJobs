# Review of CategoricalOperatorAlgebras (pull request #8038 at fde8722)
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `f7f90fd`, and of the pull request's title and description against this head. The one changed passage, the functoriality bullet of CA2e, now states that F is ℂ-linear and that D is a unitary tensor category, which is what PivotalSpherical §9.2 needs; it was recomputed on three instances and is sound. No finding remains. There are two small corrections (one in untouched text) and two format notes (one in untouched text), none blocking; nothing is left for a human to decide.

## C01 — The description does not say that the open change adding "CA2d. Automatic unitarity of braidings" also edits this folder, and no order against it is stated

The description names #6764 only for its §0.2 (the generated subcategory of a fusion category), and its shared-folder paragraph lists #6785 alone for `CategoricalOperatorAlgebras`. At its present head #6764 also inserts a section `### CA2d. Automatic unitarity of braidings` into `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md`, after CA2b, at the place where this pull request inserts CA2e, and the two heads conflict in that file. A reader of the description does not learn that whichever of the two merges second must be rebased, or that the layer will then hold CA2d and CA2e from different pull requests (the id CA2e itself collides with nothing).

The text that would be right: in the bullet on #6764, add "it also adds a section CA2d to CategoricalOperatorAlgebras after CA2b; whichever of the two pull requests merges second is rebased onto the first and keeps both sections".

## C02 — Untouched text: the module docstring of `Suggested.lean` says Tau Ceti has no dagger category or C*-category, and CA2e cites both from the pin

`TauCetiRoadmap/CategoricalOperatorAlgebras/Suggested.lean`, lines 17–18, says that neither library "has a dagger category, C*-category or W*-category". The pinned Tau Ceti has `TauCeti.DaggerMonoidalCategory` and `TauCeti.DaggerTensorFunctor` (`TauCeti/CategoryTheory/Dagger/Monoidal.lean`) and a C*-category with its full subcategories, and the needs line of CA2e lists five such declarations. The W* part of the sentence is still right and no headline becomes statable. A separate pull request could restrict the sentence to W*-categories and to what each headline still lacks.

## N01 — Untouched text: three citations of OperatorKTheory use a label its headings do not carry

`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md` cites "OperatorKTheory K2.3" at lines 1242, 1243 and 1318. That roadmap has the layer `K2` and the section `### 2.3`, so `OperatorKTheory §2.3` is the form its headings carry. For a separate pull request.

## N02 — The Dependencies paragraph of CA2 does not name what CA2e adds

The paragraph (line 674) covers §9.2 through "PivotalSpherical Layers 0–6 and 9" but not the five Tau Ceti declarations of CA2e's needs line. A clause "and, for CA2e, the C*-category and dagger monoidal declarations of its needs line" would complete it.

## Previous findings

- The previous report (of `f7f90fd`) had no finding (no R-numbered remark). Its other remarks:
- C01 (functoriality: F not said linear, D unspecified) — repaired: "A fully faithful ℂ-linear dagger tensor functor F:C→D with unitary tensorator, into a unitary tensor category D, restricts to a unitary monoidal equivalence ⟨X⟩≃⟨F(X)⟩."
- C02 (docstring of `Suggested.lean`) — not repaired, untouched text: C02 here.
- N01 (OperatorKTheory K2.3) — not repaired, untouched text: N01 here.
- N02 (Dependencies of CA2) — not repaired: N02 here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA2e functoriality: fully faithful ℂ-linear dagger tensor F:C→D, D unitary tensor, restricts to a unitary monoidal equivalence ⟨X⟩≃⟨F(X)⟩ | `Hilb(ℤ/2)→Hilb(ℤ/4)`, δ_1↦δ_2; fibre functor `Hilb(ℤ/2)→Hilb_fd`; conjugation on `Hilb_fd` | ⟨δ_1⟩ and ⟨δ_2⟩=`Hilb({0,2})`: 2 simples each, equivalence; fibre functor not full, 2 simples against 1, excluded; conjugation acts `λ↦λ̄` on `End(ℂ)`, now excluded by ℂ-linearity | sound | none (previous C01 repaired) |
| same, essential surjectivity | subobject of `F(W)`, W a word in X, X∨ | projection in `End(F W)=F(End W)` is `F(p)`, `p=p²=p†` since F is faithful and preserves †; range of p lies in ⟨X⟩, F of it is the subobject | sound | none |
| same, against the supplier clause | PivotalSpherical §9.2 Functoriality at this head | supplier: fully faithful `k`-linear monoidal functor "between such categories"; CA2e: ℂ-linear, C and D unitary tensor (semisimple, abelian, simple unit): hypotheses covered | covered | none |

The rows for the untouched statements stand as in the previous review, of `f7f90fd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA2e | PivotalSpherical §9.2 | yes, at this head (added by this pull request) | yes: ⟨X⟩, its simples, duals from tensor powers, restricted pivotal structure; functoriality for fully faithful `k`-linear monoidal functors between categories of its kind, which the bullet's F and D now are | none |

- Change since `f7f90fd`: 3 lines replaced by 3 in the last bullet of CA2e; nothing else in the folder. No layer, item or id removed or renamed; no change outside the pull request's two folders and its two record files.
- Library at the pin, opened: `TauCeti.DaggerTensorFunctor` (`TauCeti/CategoryTheory/Dagger/Monoidal.lean`): a dagger-preserving lax monoidal functor with unitary unit and tensor comparison maps, no linearity field; so the bullet's "ℂ-linear" is a real added hypothesis and "with unitary tensorator" restates the structure.
- Sources: the changed passage adds no locator; the seeded sample named no target.
- Cross-roadmap citations of the changed text: 1 of 1 resolved (table).
- Checks: `depcheck: 150 roadmaps, 787 edges, 0 problem(s)`; `sections: 0 finding(s) against d6212b789d01`. The automatic checks all passed. `lake env lean` on `Suggested.lean` exits 0 with no output; the file is unchanged and declares nothing, so there is no statement to probe.
- Fingerprints: one unit of this folder, CA2, changes fingerprint (`ea4c1f693910` → `0d8b4ed75606`); the pull request's record gives that transition the kind `strengthened`, which is right (a section was added). `metadata.toml`: `core = true`, math.OA.
- Pull request text: the first sentence (three sections, two roadmaps), the CA2e bullet and "No existing statement changes" agree with this head (50 insertions, 3 deletions, one heading added, no Lean declaration changed). The one omission is C01. Other open changes to this folder: one adds CA2c and CA2d (named in the description), one adds a CA2d (C01), one merges cleanly.
- Filed text: none found.

Overlap check: read Subfactors, PivotalSpherical, QuantumGroups; nothing shared: PivotalSpherical §9.2 owns ⟨X⟩ and is cited; the change since `f7f90fd` adds no object.

Source independence: changed passages only. 1 passage (the functoriality bullet of CA2e) compared with 1 source (PivotalSpherical §9.2's clause and its EGNO citation), none shared; the passage adds no locator, so no source has a share; the diff adds no layer, so the arrangement was not compared.

Research link: CA2e is the unitary form of the subcategory generated by an object. Henriques–Penneys–Tener (2023, §1) define finite depth by it, and CA10 rests on that definition. Its algebraic part is the generated fusion subcategory of Etingof–Gelaki–Nikshych–Ostrik (2015), through PivotalSpherical §9.2. This rests on the README and the sources read.

Scope: mainstream mathematics — CA2e is the unitary generated fusion subcategory: Penneys, Higher Structures 4 (2020), for unitary tensor categories (venue from the pinned Tau Ceti citation; arXiv lists none); EGNO, *Tensor Categories*, AMS (2015), for generated subcategories; Henriques–Penneys–Tener (preprint) use it. The pull request's author wrote none.

## Not verifiable

- EGNO, Lemma 4.11.3 and Corollary 4.11.4, which PivotalSpherical §9.2 cites for duals from tensor powers: not read here; they belong to that folder's review.
- The journal venues of Penneys (1808.00323) and Henriques–Penneys–Tener (2307.13822): the arXiv records list no journal reference.
- The content repository's fingerprint check, run here against `origin/main` directly and not on the merge, stops on record files of other roadmaps that `main` gained after this branch was cut; the classification of CA2 above is read from the record file and the fingerprints of the merge.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
