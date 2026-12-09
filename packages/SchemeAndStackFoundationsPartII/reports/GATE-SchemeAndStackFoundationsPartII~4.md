# GATE-SchemeAndStackFoundationsPartII~4: answers to human review

There was one comment, by loefflerd, and it makes two points: the title is misleading (H01), and the roadmap could be renamed `FppfCohomologyOfAnimatedAlgebras` (H02). The repairs are in commit `d3f806f8` on top of `e2095932`. Nothing was pushed.

## H01 (loefflerd) — applied

The title of `TauCetiRoadmap/SchemeAndStackFoundationsPartII/README.md`, line 1, changes from "scheme and stack foundations, part II — flat cohomology" to "flat cohomology of henselian and complete rings", and the docstring title of `Suggested.lean`, line 8, changes to match. In the overview (line 3), "This second part of the scheme and stack foundations builds" becomes "This roadmap builds", and in Scope and ownership (line 357), "This Part II owns" becomes "This roadmap owns". The point is correct: CS24 §1.2 (p. 6; CS24 lines 202–204, 223–225) presents the continuity formula (Theorem 5.6.6) and its henselian consequences (Example 5.6.7, Corollary 5.6.9) as new even for ordinary rings. The roadmap also extends no item of SchemeAndStackFoundations: it imports that roadmap's §§0.14, 2.9a, 2.22 and Layer 4 by section (line 357).

## H02 (loefflerd) — answered

The folder, the Lean module path and namespace `TauCetiRoadmap.SchemeAndStackFoundationsPartII`, and `metadata.toml` all lie outside `README.md` and `Suggested.lean`. Main also already names this roadmap as a consumer under its current name, in `TauCetiRoadmap/PurityForFlatCohomology/README.md` lines 234, 241, 244 and 3312 and in `TauCetiRoadmap/PerfectoidQuotientsPartII/README.md` line 1652. The rename is therefore a maintainers' step that this revision cannot make. The proposed folder name is `FlatCohomologyOfHenselianAndCompleteRings`, which matches the new title and is used by no roadmap on main, no open head and no board package. `FppfCohomologyOfAnimatedAlgebras` is not recommended because that subject already has owners on main, and this roadmap imports from both:
- PrismaticCohomologyPartIII §6.0, "Animated flat cohomology and the multiplicative fracture square", owns the construction, the deformation triangle, `p`-adic continuity and principal excision;
- PurityForFlatCohomology Layer 3, "Flat cohomology of animated rings", owns supports, finite-ideal excision and fpqc hyperdescent.

Moreover, the two headline theorems that `Suggested.lean` states (§2.2 henselian invariance, §2.3 algebraization) concern ordinary rings.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| New title "flat cohomology of henselian and complete rings", tested against each overview headline | §2.2, §2.3, §1.5, §3.2 | §2.2: hypothesis "(R,I) henselian pair" (henselian). §2.3: "B′ open, henselian nonunital; comparison with B̂" (henselian, then completion). §1.5: "A derived I-complete, I=(a₁,…,a_r)" (complete). §3.2: A need not be complete, but RΓ_I(A,G) depends only on the iterated derived completion by finite-ideal excision (PurityForFlatCohomology §3.5; CS24 Theorem 1.2.1 = Theorem 5.4.4), and the descent hypothesis is imposed modulo a₁,…,a_r | all four headlines fall under the title | title set |
| Suggested name `FppfCohomologyOfAnimatedAlgebras`, compared with its owners on main | PrismaticCohomologyPartIII README line 35 (§6.0 heading); PurityForFlatCohomology README line 1403 (Layer 3 heading) and lines 1405–1415 | §6.0: construction of animated flat cohomology, deformation triangle, Theorem 5.3.5, Lemma 5.4.2. Layer 3: CS24 §§5.2.4–5.2.10, 5.3.7–5.3.8, 5.4.3–5.4.5, 5.5. This roadmap: CS24 §§5.6–5.7 and BC22 §2.1 | the name would claim another roadmap's subject | not adopted (H02) |
| Overview line 3: "This roadmap builds the complete and henselian theory …" | the removed clause "second part of the scheme and stack foundations", checked against the scope paragraph (line 357) | line 357 lists 17 items owned here; none is a numbered item of SchemeAndStackFoundations, which is cited only by section (§§0.12, 0.14–0.15, 0.21, 1.13–1.15, 1.18–1.22, 2.1–2.6, 2.7, 2.9, 2.9a, 2.10–2.11, 2.15, 2.22, Layer 4) | the removed claim was the only false part | clause removed |
| Scope line 357: "This roadmap owns …" | the owned list compared with the exports in Downstream consumers (line 345) | exports §§1.5, 1.6, 2.2, 2.3–2.4, 2.5–2.6, 3.2: all 6 are in the 17-item list, and the list is word-for-word unchanged | consistent | "This Part II" → "This roadmap" |
| Six declarations of `Suggested.lean` | `#check @name` for `pointsAddFunctor`, `coefficientSheaf`, `flatCohomology`, `flatCohomology_henselian_invariance`, `IsHenselianNonunitalSubring`, `flatCohomology_algebraization` in one scratch file | e.g. `flatCohomology_henselian_invariance : ∀ {R} [CommRing R] [HasExt …] (I) [HenselianRing R I] G n, (1 ≤ n → Surjective …) ∧ (2 ≤ n → Bijective …)`; `flatCohomology_algebraization` keeps `IsOpen ↑B'`, `IsHenselianNonunitalSubring B'`, the neighbourhood-basis hypothesis and `2 ≤ n`. All six types are identical to those recorded in the previous round | no binder lost; only the docstring changed | none |
| Name collision of the new title and the proposed folder name | `roadmaps grep -i --readme-only '^# Roadmap: .*(henselian\|continuity of flat\|complete rings\|flat cohomology)'` over main and 407 open heads; `board/packages`, `ORDER.txt` and `roadmaps list` searched for henselian, flatcohom, animated, fppf | titles: only this roadmap and "purity for flat cohomology and the conjectures of Gabber". Names: only `PurityForFlatCohomology` | no collision | none |

## Checks of the brief

- **`#check` pass.** One scratch file containing `#check @name` for all six declarations elaborated without errors. No elaborated type changed, because the only edit to the Lean file is its docstring title.
- **Ownership against open work.** The repair adds no construction, comparison or theorem, so there was no new object to search for in the 35 open checkouts. The new title was checked against every roadmap title on main and at the 407 indexed heads (table above).
- **Sources.** No new source was cited and none was needed. No `needs-references.toml` was written.
- **README and Lean agree.** Both titles read "flat cohomology of henselian and complete rings". The namespace stays `TauCetiRoadmap.SchemeAndStackFoundationsPartII`, matching the folder until it is renamed (H02).
- **Suspicious text.** The comment contains no instruction beyond the naming suggestion.

## Build, gate and dependency check

- `lake build TauCetiRoadmap.SchemeAndStackFoundationsPartII.Suggested`: `Build completed successfully (18288 jobs).` with two warnings, both "declaration uses `sorry`": `Suggested.lean:102:8` and `Suggested.lean:130:8`.
- Gate at `d3f806f8`: `gate SchemeAndStackFoundationsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`. The gate also prints a note about the form of `import Mathlib` on line 3, which is never a finding. A run before the commit reported `dirty=2` (the two edited files) and nothing else.
- Dependency check: `depcheck: 33 roadmaps, 155 edges, 0 problem(s)`. There are no UPWARD, CYCLE or `moved:` lines.
