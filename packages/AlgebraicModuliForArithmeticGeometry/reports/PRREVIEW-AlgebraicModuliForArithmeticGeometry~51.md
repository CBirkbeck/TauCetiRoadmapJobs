# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 86a2d65)

**Verdict:** accepted

**Summary.** An incremental re-review of the 63 lines changed since `05a3627`: they are the generated `STATUS.md` and `PROGRESS.md`, brought in by merging `main` and identical to `main`'s; `README.md` and `Suggested.lean` are untouched, so no statement changed. The earlier small correction (the count of Lean files in the description) is repaired, and every sentence of the title and description about this folder agrees with the head. Accepted with no finding; three format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## N01 — README.md, §7.6a, line 9333 (untouched text): `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — README.md, §7.10.5, *Needs:* line (line 9520) and Layer 7 Dependencies (line 9540): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; stacks begin at §1.18, and the route of §7.10.5 forms no quotient. "§§1.18–1.23" would match the gloss.

## N03 — The same ModularCurves and GroebnerGeometry sections go by two labels within one unit

The *Needs:* lines and the Layer 1 and Layer 3 Dependencies cite ModularCurves §§0.3, 0.5, 0.6, 0.7, 3.5, 7.4, 8.2 and GroebnerGeometry Layers 2 and 4, while the prose of the same units keeps the former labels ("by ModularCurves §0G" in §1.3, line 447). Both suppliers keep a table of former labels, so nothing is broken; the prose could take the new ids when the text is next revised.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- C01 (the description counted eleven Lean files) — repaired: the description now reads "The pull request changes 51 README files and twelve Lean files"; the head changes 51 `README.md` and 12 `Suggested.lean` against `main`.
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01.
- N02 (the range §§1.17–1.23) — not repaired; untouched, carried as N02.
- N03 (two labels for the same supplier sections) — not repaired; untouched, carried as N03.

## Verified sound

The diff changes no statement (`README.md` and `Suggested.lean` are byte-identical to `05a3627`); the row is the statement the changed text cites, the overlap-to-coalgebra comparison of §3.2, with its Checks recomputed.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §3.2: for any `f:R→S` and overlap datum `(N,θ)`, `p(n)=ε(θ(n⊗1))` is the identity and `d(n)=θ(n⊗1)` is a coalgebra for `S⊗_R –` | `R=S`; `ℤ→ℤ/2`, `N=ℤ/2`, `θ=id`; `N=S⊗_R M` canonical; `S=0` | `R=S`: cocycle reads `θ=θ∘θ`, `θ` invertible, so `θ=id=p`. `ℤ/2`: `d(n)=1⊗n`, `ε(1⊗n)=n`. Canonical: `d(s⊗m)=s⊗1⊗m`, `ε` gives `s⊗m`. `S=0`: `N=0` | Holds without flatness, as the README says; the changed status text ("no flatness hypothesis", coaction `n↦θ(n⊗1)`) agrees; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `05a3627`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9, 1.12 | yes (headings at lines 2902, 3024, 3038, 3064, 3132, 3324) | yes | unchanged text; supplier README unchanged since `05a3627` |
| §7.10.5 | SchemeAndStackFoundations §0.8 (`quasi_sections`) | yes (heading line 699) | yes | unchanged |
| §7.10.5 | SchemeAndStackFoundations §1.14a (`spaceFppfDescent`) | yes (heading line 3438) | yes | unchanged |
| §7.10.5 | SchemeAndStackFoundations §§1.6–1.9, §§1.17–1.23 | yes (§1.17 line 3590, §1.18 line 3708, §1.23 line 4150) | yes, with §1.17 superfluous (N02) | unchanged |

- **Changed passages.** 46 insertions and 17 deletions since `05a3627`, all in `STATUS.md` and `PROGRESS.md`, both generated and both identical to `main`'s at this head. Against the merge base the folder differs by 66 insertions and no deletion, all in `README.md` (§§7.10.4–7.10.5 after `main`'s §7.10.3, one line under each of the Layer 7 Dependencies and the downstream consumers, two reference entries): no layer or item removed, retitled or renumbered; `Suggested.lean` unchanged. Against the merge base the pull request changes 63 files (51 `README.md`, 12 `Suggested.lean`), all in the 51 folders it names; none outside them.
- **The pull request's text** (the full description at this head, 64,909 characters; no summary block opens it). Title: 174 = 132 + 42, as the description's own bullets count. On this folder: the ShimuraVarietiesPartII bullet (new §7.10.5 at the end of Layer 7, quasi-separated stack over any field, route by SchemeAndStackFoundations §0.8 and §1.14a ending in the new §7.10.4, Lemma 11.4); the list of new units ("§7.10.4, §7.10.5", 27 rows for "27 supplier roadmaps"); the sources sentence (§7.10.4 cites the Decent Algebraic Spaces chapter, which the references gain); the paragraph on `main`'s §7.10.3 and #3027 (order §7.10.4, §7.10.5, §7.10.6); "No existing statement of a supplier is moved or renumbered" (0 deletions here); "51 README files and twelve Lean files". All agree with the head.
- **Cross-roadmap citations resolved:** ShimuraVarietiesPartII cites §7.10.5 (lines 1180, 1202 and its supplier contract, line 1460); no README cites §7.10.4 from outside; SchemeAndStackFoundations is not changed by the pull request (only its generated status files moved with `main`).
- **Source locators checked against the text:** none new; no locator changed.
- **Seeded sample.** No sampled target lies in a changed passage; the README flags no locator as unverified.
- **Library declarations opened at the pin:** none this round; no library citation changed, and the pins are those of `05a3627`.
- **Automatic checks and elaboration.** Every check of the worker passed. Dependency check: `depcheck: 37 roadmaps, 146 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared. No open pull request drops an id this roadmap cites or cites an id it drops, and no id of this folder has two adders; #3027 conflicts in this README at the end of Layer 7, with the order stated in the description; #5417 merges cleanly; #6636 conflicts with this pull request only in other folders.

Source independence: changed passages only; 0 passages of the README or the Lean file changed since `05a3627`, where the two new units stood compared with `stacks_decent_spaces` (6 locators, none shared); arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.5 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- The description's sentences on the other 50 folders, and its counts of units and gap declarations (106 units, 132 and 42 declarations), were read only where they bear on this folder; their own reviews check them.
- The trial merge with the head of #3027 was not repeated: that the two heads conflict in this README is taken from the overlap computation at the open heads; the "one hunk" stands as verified at an earlier head.
- The Tau Ceti declarations the generated status text links (the overlap–coalgebra equivalence among them) are later than the pin and were not opened; the README names none of them.
- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3: a paywalled book, not read; §7.10.5 does not cite it.
- Kisin–Zhou, Corollary 5.2.7, p. 53, was not reopened: the text citing it is unchanged since the reviews that read it.

## Source issues

- none

## For the human reviewers

- none
