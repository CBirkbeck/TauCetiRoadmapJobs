# GATE-SchemeAndStackFoundationsPartII~5: answers to human review

There is one new comment, by loefflerd. It makes one point, a question (H01): can the roadmap's canonical name `SchemeAndStackFoundationsPartII` change to one that fits better, given that the README title is beside the point? The question gets an answer and no edit. Nothing was committed or pushed, and the head stays at `af0e805`.

## H01 (loefflerd) — answered

Yes, it can change. This roadmap is not on main, so no record rule fixes its name, and the README does not mention the name at all (0 occurrences). The recommended new name is `FlatCohomologyOfHenselianAndCompleteRings`, which is the README title in CamelCase. No roadmap on main, no open roadmap pull request, no board package and no merge-order entry uses it.

The name lives outside `README.md` and `Suggested.lean`, the only files this revision may change, so the rename is a step for the worker or a maintainer. It consists of four changes:
- move the folder `TauCetiRoadmap/SchemeAndStackFoundationsPartII/` to `TauCetiRoadmap/FlatCohomologyOfHenselianAndCompleteRings/`. This also moves the module `TauCetiRoadmap.SchemeAndStackFoundationsPartII.Suggested`. The lakefile picks modules up through the glob `TauCetiRoadmap.*`, and `TauCetiRoadmap.lean` does not list the module;
- change the namespace at `Suggested.lean` lines 47 and 143 to match the new folder;
- rename the board package `packages/SchemeAndStackFoundationsPartII/` and the board's `merge-order/ORDER.txt` line 280;
- retitle the pull request.

`metadata.toml` contains only `topic = "math.AG"` and does not change.

Two roadmaps on main already name this one under its current name, as a consumer of their sections:
- `TauCetiRoadmap/PurityForFlatCohomology/README.md`, lines 234, 241, 244 and 3312;
- `TauCetiRoadmap/PerfectoidQuotientsPartII/README.md`, line 1652.

These lines describe a consumer; they are not dependency edges, so nothing breaks at merge. After the rename, though, they name a roadmap that does not exist until a small revision of those two READMEs replaces the name.

The project's naming convention does not require the "Part II" suffix. That suffix marks an extension in an existing roadmap's direction. This roadmap takes SchemeAndStackFoundations only as a supplier, by section: README line 357 lists §§0.12, 0.14–0.15, 0.21, 1.13–1.15, 1.18–1.22, 2.1–2.6, 2.7, 2.9, 2.9a, 2.10–2.11, 2.15, 2.22 and Layer 4. Its flat cohomology of animated rings comes from PurityForFlatCohomology Layer 3 and PrismaticCohomologyPartIII §6.0 (README lines 15 and 361). A "Part II" of either of those roadmaps would misdescribe it too, because it proves no purity theorem and no prismatic comparison. Its subject, how flat cohomology changes under henselian quotients and completions, is what the title on line 1 already names. The title stays as it is; under the recommended name the title and the folder name say the same thing.

## Adversarial pass on the claims of the answer

The answer changes no statement of the roadmap. Each row checks one factual claim the reply makes.

| Claim | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Nothing in the folder except the namespace depends on the name | `grep` for `SchemeAndStackFoundationsPartII` in `README.md`, `Suggested.lean` and `metadata.toml` | README: 0 hits. `Suggested.lean`: 2 hits (lines 47 `namespace …`, 143 `end …`). `metadata.toml`: 0 hits; its only line is `topic = "math.AG"` | holds | none |
| Outside the folder, only two roadmaps on main use the name | `git grep` of the whole tree at `origin/main` (`ed839844`); `TauCetiRoadmap.lean`, `lakefile.toml` (globs `TauCetiRoadmap.*`, `Completed.+`), `umbrellas/` | 5 lines: PurityForFlatCohomology 234, 241, 244, 3312; PerfectoidQuotientsPartII 1652. `TauCetiRoadmap.lean`, lakefile, umbrellas: 0 | holds | none |
| No open pull request uses the current name outside this one | `roadmaps grep --fixed 'SchemeAndStackFoundationsPartII'` over main and the 407 indexed heads | hits only in #2272's own `Suggested.lean` (lines 47, 143) and the 5 lines on main above | holds | none |
| The recommended name is unused | `roadmaps grep --fixed 'FlatCohomologyOfHenselian'`; `ls TauCetiRoadmap/`; board `packages/` and `merge-order/ORDER.txt` searched for "flat", "henselian" and "SchemeAndStack" | grep: "No match on main or in any open roadmap pull request". Folders: none. Packages: FiniteFlatGroupsAndIntegralPadicHodgeTheory(PartII), MobiusFunctionsOfLattices, NoncommutativeFlatness, PurityForFlatCohomology, SchemeAndStackFoundations(PartII). ORDER.txt: lines 73, 142, 237, 280, none of them the new name | holds | none |
| "Part II" of SchemeAndStackFoundations is not forced | README line 357 (scope), line 15 (overview), line 361; citation counts in the README | SchemeAndStackFoundations: 80 mentions, all as a supplier (55 by §, 14 by layer, 9 supplier contracts "must provide"), none extending one of its items. PurityForFlatCohomology: 41 mentions; PrismaticCohomologyPartIII: 22. The items line 357 says this roadmap owns include no numbered item of SchemeAndStackFoundations | holds | none |
| The title and the recommended name agree | README line 1, "flat cohomology of henselian and complete rings"; `Suggested.lean` docstring title (line 8) | CamelCase of line 1 is `FlatCohomologyOfHenselianAndCompleteRings` | holds | none |
| The Lean statements agree with the README | the six elaborated types at head `af0e805` (`signatures.md`) compared with README §2.0 (lines 157, 171, 183, 199), §2.2 (line 228) and §2.3 (line 242) | §2.2: `[HenselianRing R I]`, G finite locally free, `1 ≤ n → Surjective` and `2 ≤ n → Bijective` of the map induced by `Ideal.Quotient.mkₐ R I`, as in line 228. §2.3: `IsOpen ↑B'`, `IsHenselianNonunitalSubring B'`, every `U ∈ nhds 0` contains an open `J ⊆ B'` closed under multiplication by B′, `2 ≤ n → Bijective` for `B → UniformSpace.Completion B`, as in line 242 | agree; no binder lost | none |

## Checks of the brief

- **`#check` pass.** `Suggested.lean` is unchanged in this round. The folder's diff from `d3f806f8` (where the last round ran `#check @name` on all six declarations) to `af0e8055` is empty. The six elaborated types recorded at this head match that round's types and the README statements (last row above).
- **Ownership against open work.** The answer adds no construction, comparison or theorem, so there is no new object to search for in the 35 open checkouts. The recommended name was checked against main, the 407 indexed heads, the board packages and the merge order (table above). One regex search (`roadmaps grep -i 'FlatCohomologyOfHenselian|HenselianAndComplete'`) stopped with "unable to resolve revision: refs/open/4775". The fixed-string search for `FlatCohomologyOfHenselian` that followed covered the same ground and found no match.
- **Sources.** No source was cited or needed, and no `needs-references.toml` was written.
- **README and Lean agree.** No change. The namespace stays `TauCetiRoadmap.SchemeAndStackFoundationsPartII`, which matches the folder until the folder itself is renamed. Renaming the namespace alone would make it disagree with the module path.
- **Suspicious text.** The comment contains no instruction beyond the naming question.

## Build, gate and dependency check

- `lake build TauCetiRoadmap.SchemeAndStackFoundationsPartII.Suggested`: `Build completed successfully (18660 jobs).` It printed two warnings, both "declaration uses `sorry`", at `Suggested.lean:102:8` and `Suggested.lean:130:8`.
- Gate at `af0e805`: `gate SchemeAndStackFoundationsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`. The gate also printed a note about the form of `import Mathlib` on line 3 of `Suggested.lean`, which is never a finding.
- Dependency check: `depcheck: 33 roadmaps, 155 edges, 0 problem(s)`. There are no UPWARD, CYCLE or `moved:` lines.
