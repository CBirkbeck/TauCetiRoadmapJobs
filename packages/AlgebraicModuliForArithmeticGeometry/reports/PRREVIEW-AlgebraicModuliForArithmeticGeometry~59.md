# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** An incremental re-review of the 92 lines changed since `86a2d65`: all of them came in by merging `main` (the generated `STATUS.md` and `PROGRESS.md`, and 31 lines of `README.md` that are `main`'s own), so the pull request's change to this folder is what it was, 66 inserted lines for §§7.10.4–7.10.5, and `Suggested.lean` is untouched. No finding. One small correction (the description names one of the two open pull requests that add §7.10.6 at the place where this one adds §§7.10.4–7.10.5) and two format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The description gives the order at the end of Layer 7 against #3027 only, and #6706 adds the same §7.10.6 there

A reader who merges #6706 before or after this pull request finds a conflict in this README that the description's prose does not mention: its sentence reads "#3027 (relative Picard representability) adds its section at the same place as §7.10.6; the two heads conflict there in one hunk". The head of #6706 adds the same `### 7.10.6 Relative representability of Picard sheaves along surjective proper morphisms` directly after `main`'s §7.10.3, and a trial merge of it with this head conflicts in `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md` (it merges cleanly with `main` alone, so the conflict is with §§7.10.4–7.10.5). The list of shared folders names #6706 for this folder without saying where. The sentence would be right as: "#3027 and #6706 (relative Picard representability) each add their section at the same place as §7.10.6; each head conflicts with this one there, and the second to merge keeps the sections in the order §7.10.4, §7.10.5, §7.10.6."

## N01 — README.md, §7.10.5, *Needs:* line (line 9525) and Layer 7 Dependencies (line 9545): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; stacks begin at §1.18, and the route of §7.10.5 forms no quotient. "§§1.18–1.23" would match the gloss.

## N02 — Some ModularCurves and GroebnerGeometry sections still go by two labels

`main` now writes ModularCurves §0.7 throughout the layers, but the supplier contracts keep "(§0G)" for the relative Grassmannian (line 10372, beside §0C, §0E, §0F, §4C, §9D), and §1.5 keeps GroebnerGeometry "G2" and "G4" beside "Layers 2 and 4" (lines 574–588). Both suppliers keep a table of former labels, so nothing is broken; this is `main`'s text and could take the new ids when it is next revised.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- N01 (line 9333, the namespace `AlgebraicGeometry.Scheme.Pullback` cited as a declaration) — repaired, by `main`: the *Needs:* line of §7.6a (line 9338) now reads "Mathlib’s fibre products of schemes".
- N02 (the range §§1.17–1.23) — not repaired; untouched, carried as N01.
- N03 (two labels for the same supplier sections) — partly repaired, by `main`: nine prose citations "ModularCurves §0G" in §§1.1, 1.3, 1.7, 1.7a and the Grassmannian contract now read §0.7; the rest is carried as N02.

## Verified sound

The pull request's diff of this folder changes no statement since `86a2d65`; the rows are the statements the changed text cites, and §7.10.5, which C01 touches.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §1.3 `grassmannSmoothness`: `Gr_d(E)` (ModularCurves §0.7) smooth of relative dimension `d(n−d)`; extreme ranks give `S` | `n=2,d=1`; `d=0`; `d=n`; `d>n`; `n=0` | `P¹`: `1·1=1`. `d=0`: `0·n=0`, `Gr=S`. `d=n`: `n·0=0`, `Gr=S`. `d>n`: no rank-`d` quotient, empty. `n=0,d=0`: `S` | Holds; the cited §0.7 owns the quotient Grassmannian of finite locally free `E` with rank-`N` quotients, same convention; none |
| §1.7 `frobeniusStableLocus` against the O-linear invariant locus of ModularCurves §0.7 | rank two, graph `(1,t)`, identity coefficients; `𝔽₄`, `t²=t+1`, `p=2`; `t∈𝔽_p` | Frobenius: `t^p−t`; at `𝔽₄`: `t²−t=(t+1)−t=1≠0`, excluded. O-linear: `t−t=0`, kept. `t∈𝔽_p`: `t^p−t=0`, kept by both | The two loci differ as the changed sentence says; none |
| §7.10.5: a `k`-point of a quasi-separated algebraic stack lifts to a `k`-point of an affine smooth chart | `𝒳=BG`, `G` finite étale, `x` trivial torsor; `x` a torsor `P` with `P(k)=∅`; `𝒳` a scheme | Trivial: chart `Spec k→BG`, fibre `G`, has `k`-point. Nontrivial: fibre of that chart over `x` is `P`, no `k`-point; chart `x:Spec k→BG` is étale with a `k`-point. Scheme: affine open at `x` | Holds; "a chart fixed in advance need not have a `k`-point" is exactly the second instance; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `86a2d65`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9, 1.12 | yes (headings at lines 2902, 3024, 3038, 3064, 3132, 3325) | yes | supplier changed by `main` since `86a2d65` (two *Needs:* lines reworded, §§1.26–1.27 added); cited sections stand |
| §7.10.5 | SchemeAndStackFoundations §0.8 (`quasi_sections`) | yes (line 699) | yes | unchanged |
| §7.10.5 | SchemeAndStackFoundations §1.14a (`spaceFppfDescent`) | yes (line 3439) | yes | unchanged |
| §7.10.5 | SchemeAndStackFoundations §§1.6–1.9, §§1.17–1.23 | yes (§1.17 line 3591, §1.18 line 3709, §1.23 line 4154) | yes, with §1.17 superfluous (N01) | unchanged |
| §7.4 (`main`'s line) | SchemeAndStackFoundations §2.10, §4.15 (`spaceChowModification`) | yes (lines 5321, 8052; the construction at line 8193, inside §4.15) | yes: a proper integral finite-type space over a field receives a proper birational map from a projective integral scheme | `main`'s text |
| §7.4 (`main`'s line) | AdicSpacesPartIII §R3.7 (*proper-gaga*, *proper-gaga-coherent-equivalence*) | yes (heading line 10542; items at lines 10781, 10814) | yes | `main`'s text |
| §§1.1, 1.3, 1.7, 1.7a (`main`'s lines) | ModularCurves §0.7 | yes (line 703; former label 0G maps to it in the table at line 4848) | yes: relative Grassmannian of rank-`N` quotients, properness, zero-map loci | `main`'s text |
| §1.1 (`main`'s lines) | SchemeAndStackFoundations §0.3 (`relativeProj`), §5.4 | yes (headings at lines 294, 9236) | yes: §0.3 gives the relative Proj of a graded quasi-coherent algebra with its base map, chart squares and twisting sheaves `O(n)`, `n ∈ ℤ`, invertible when the algebra is generated in degree one; §5.4 is the projective-bundle section | `main`'s text; the diff changes only the ModularCurves label in §1.1 |
| §1.1 (`main`'s lines) | StableReduction Layer 2 | yes (layer heading at line 365; §2.5 at line 477) | yes: §2.5 states base change of `relativeProj` along arbitrary `S' → S` and the Veronese comparison of twists | `main`'s text; StableReduction's README is not changed by this pull request |
| §7.4 (`main`'s lines) | AdicSpacesPartII §R1.3 (*analytification-functor*) | yes (line 8955) | yes: `X ↦ X^ad` for schemes locally of finite type over a complete nontrivially valued rank-one field, with no separatedness assumption, functorial | `main`'s text, untouched by the diff |

- **Changed passages.** `git diff 86a2d65 HEAD` on the folder: `PROGRESS.md` (+7), `STATUS.md`, both generated and identical to `main`'s; `README.md` 31 changed lines, all `main`'s (the folder at this head differs from `origin/main` by 66 inserted README lines and nothing else, the same two units, two list sentences and two reference entries as at `86a2d65`); `Suggested.lean` unchanged. No layer or item removed, retitled or renumbered.
- **Source locators checked against the text:** 8. Stacks, Decent Algebraic Spaces: Lemma 5.1 (03JX), Definition 6.1 (03I8), Example 6.2 (03ID), Lemma 11.1 (03K4), Definition 11.2 (0EMW), Lemma 11.4 (0BBP) (`stacks_decent_spaces` lines 427, 567, 587, 1214, 1225, 1251); and, on the Stacks Project's own pages, the two locators of `main`'s new §7.4 line: tag 08AN is Lemma 69.14.6 (dévissage on a Noetherian algebraic space), tag 088U is Chow's lemma for algebraic spaces (Lemma 76.40.5).
- **Seeded sample.** Two sampled targets fall in changed lines: §1.3 (the ModularCurves citation, resolved above) and §7.6.1 (cited by the reworded *Needs:* line of §7.6a; heading at line 9244, `relativePicardSheaf` defined at line 9248). The README flags no locator as unverified.
- **Library declarations opened at the pin:** `Mathlib/AlgebraicGeometry/Pullbacks.lean` exists (the fibre products the reworded line of §7.6a means).
- **Cross-roadmap citations resolved:** the seven rows above; ShimuraVarietiesPartII cites §7.10.5 (lines 1180, 1202, 1460); no README outside the folder cites §7.10.4.
- **The pull request's text** (the live description, 65,664 characters, no summary block). On this folder: the ShimuraVarietiesPartII bullet (§7.10.5, its route and §7.10.4), the list of new units, the sources sentence, the paragraph on `main`'s §7.10.3 (see C01), "No existing statement of a supplier is moved or renumbered" all agree with the head. "51 README files and fourteen Lean files": this head changes 51 `README.md` and 13 `Suggested.lean`; the pull request's head has since moved to `8d7ec26`, which adds `BorelRegulators/Suggested.lean` (the fourteenth) and does not touch this folder, so the count is right for the head it describes.
- **Overlaps.** No id cited here is dropped by an open pull request, and none this pull request drops; no id of this folder has two adders among the units this pull request adds. #5417 merges cleanly; #3027 and #6706 conflict in this README (C01).
- **Automatic checks and elaboration.** Every check of the worker passed. Dependency check: `depcheck: 41 roadmaps, 138 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared.

Source independence: changed passages only; the pull request's own passages are unchanged since `86a2d65`, where the two new units stood compared with `stacks_decent_spaces` (6 locators, none shared); arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.5 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

Scope: mainstream mathematics — the pull request adds two units of algebraic geometry to a roadmap on main: §7.10.4 is Stacks Project, Decent Algebraic Spaces, Lemmas 5.1, 11.1, 11.4 (read in the cached chapter); §7.10.5 is the chart step of Kisin–Zhou, arXiv 2103.09945 (preprint; journal not verified). No cited source is the pull request author's.

## Not verifiable

- The description's sentences on the other 50 folders and its counts (183 = 136 + 47, 106 units) were read only where they bear on this folder; their own reviews check them.
- Laumon–Moret-Bailly, *Champs algébriques* (Springer, 2000), Théorème 6.3: a paywalled book, not read; §7.10.5 does not cite it.
- Kisin–Zhou, Corollary 5.2.7, p. 53, was not reopened: the text citing it is unchanged since the reviews that read it.
- The Tau Ceti declarations the generated status and progress text link (change of band, relative strict normal crossings) are later than the pin and were not opened; the README names none of them.

## Source issues

- none

## For the human reviewers

- none
