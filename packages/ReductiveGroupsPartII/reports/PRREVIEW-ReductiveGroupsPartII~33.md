# Review of ReductiveGroupsPartII (pull request #6701 at e1411a3)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `11b3c3e`, and this round reads the pull request's title and description against the head. Every sentence that concerns this roadmap is true at this head, and so are the counts the description gives (45 sections in eight roadmaps, 15 files, five `Suggested.lean` files, ten roadmaps in the dependency check). Accepted, with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- none: the previous review, of `11b3c3e`, raised no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| `Lang.lang_surjective`, as the description names it ("over `[Finite F]` with `Nat.card F`") | `𝔾_a` over `𝔽_2`; `𝔾_m` over `𝔽_4`; `μ₂` over `𝔽_3` | `x ↦ x² − x` onto `F̄`; `g ↦ g³` onto `F̄ˣ`, `Nat.card 𝔽_4 = 4`; `g ↦ 1` misses `−1`, excluded by connectedness | head has `[Finite F]`, `Nat.card F` in both Lang theorems | none |
| `modularCharacter_eq_adjointModulus`, `modularCharacter_eq_one` ("`[MeasurableSpace …] [BorelSpace …]` instance binders") | `𝔾_m` over `ℚ_3` | abelian, adjoint action trivial: factor `1`, `μ` right invariant on both sides | head has both binders in both signatures; no `letI … := borel _` left | none |
| Description: "restates four theorems … adds no section to that roadmap" | diff of the folder against the merge base `ecfde0d` | 16 lines (8 + 8), all in `Suggested.lean`, in exactly these four theorems; README identical | true | none |
| Description: "each is byte-identical to its version there" (#3027), for this folder | `Suggested.lean` here against #3027's head | 341 lines, 0 differing | true | none |
| Description: §RG2.3.5a stays in #3027; ReductiveGroups §9D.11 added here, 9D.10 taken on `main` | #3027's README of this roadmap; ReductiveGroups README at head and on `main` | RG2.3.5a heading present at #3027, absent here; `### 9D.11 Unitary groups of Hermitian spaces` at head; `### 9D.10 Inner twists over an arbitrary field` on `main` | true | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `11b3c3e`.

- Title and counts: the stated-section graph at the head against the merge base gains 45 sections and loses none (DeligneLusztigTheory 22, ReductiveGroups 14, AdelicAlgebraicGroups 2, ClassicalGroups 2, EtaleCohomologyFoundations 2, CharacterSumsOverFiniteFields 1, EtaleDualityAndPerverseSheaves 1, FiniteGroupInvariants 1: eight roadmaps), with the same 10 cyclic components and the same 401 unresolved references.
- `check_sections.py` against the merge base: 9 changed READMEs, 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 errors.
- Files: the pull request changes 15 files, five of them `Suggested.lean` (DeligneLusztigTheory, EtaleDualityAndPerverseSheaves, FiniteGroupInvariants, ReductiveGroups, ReductiveGroupsPartII); none lies outside the ten folders it owns.
- Byte-identity with #3027 also holds for the `Suggested.lean` of ReductiveGroups and of FiniteGroupInvariants (0 differing lines each); the files the description lists as differing do differ. `DeligneLusztigTheory/metadata.toml` was not compared.
- Description sentences on the commits since `11b3c3e` (other folders, read as data): EtaleDualityAndPerverseSheaves drops §8.1's two similitude theorems from `Suggested.lean` and speaks of alternating traces in §7.6; FiniteGroupInvariants names the two `TauCeti.*` Gassmann theorems and lists 10.2 alone for HermitianFormsAndLattices; GeometryOfNumbersAndQuadraticArithmetic 2.9.3 needs the signed hermitian carrier and its adjoint. Each agrees with the diff.
- #7144 states a different §7.5 of ReductiveGroups (root spaces of the Lie algebra) after §7.4, as the description says; this head's §7.5 is the centralizers of semisimple elements.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` gives 11 `sorry` warnings and no error. The elaborated types of the two Lang theorems show `[Finite F]` and `Nat.card F`.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed; the note on the bare `import Mathlib` is no remark.

No changed section cites another roadmap (the folder is unchanged since `11b3c3e`), so there is no citation table. The seeded sample falls in no changed passage and was not re-checked.

Overlap check: read AdelicAlgebraicGroups, ReductiveGroups, ReductiveGroupsPartIII; nothing shared by the change. #3027 changes this roadmap too (the same 16 Lean lines, and RG2.3.5a in the README), and #4856 and #5417 merge cleanly with this head; the description's shared-folder paragraph names all three.

Source independence: changed passages only; no passage changed since `11b3c3e`, so 0 passages compared with 0 sources; contents not compared, since no layer is added, removed or reordered.

Research link: the README's purpose is Bruhat–Tits theory (Bruhat–Tits 1972, 1984), parahoric models and the Cartan, Iwasawa and Iwahori decompositions; the restated theorems are Lang's theorem (Milne) and unimodularity of reductive p-adic groups (Cartier 1979), used by Kisin–Zhou (2025) and Lipnowski–Tsimerman (2018). Rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's reference list gives them: Bruhat–Tits, Publ. Math. IHÉS 41 (1972) and 60 (1984); Cartier, Proc. Sympos. Pure Math. 33 (AMS 1979); Milne's Algebraic Groups (CUP 2017). Venues read from the README, not re-verified at the publishers.

## Not verifiable

- The description's sentence "The dated sources run from 1887 to 2023": it concerns the sources of the other nine folders, which this review does not read.
- The description's sentences on what merging `main` into #3027 will conflict in and keep: predictions about another pull request, not simulated here.

## Source issues

- none

## For the human reviewers

- none
