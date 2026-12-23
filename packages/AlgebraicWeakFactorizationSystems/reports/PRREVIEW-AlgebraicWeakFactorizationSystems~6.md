# Review of AlgebraicWeakFactorizationSystems (pull request #7683 at 258dcda)

**Verdict:** accepted

**Summary.** An incremental re-review of the 146 lines changed since `ced9f0a`, all of them in `Suggested.lean`. The previous finding is repaired: the file again states `AlgebraicWFS`, `AlgebraicWFS.IsAccessible` and `isAccessibleWFS_iff_exists_algebraicWFS`, imports no other roadmap's module, and restates the five small definitions of WeakFactorizationSystems §3.1.1 and §3.2.1 in its own namespace, with bodies identical to the supplier's. The description now agrees with the head. No finding, no small correction and no format note; nothing new is left for a human to decide.

## Previous findings

- R01 — repaired: `Suggested.lean` has 146 lines and 8 declarations under `import Mathlib`; "it restates in its own namespace five definitions of `ModelCategoryTheory/WeakFactorizationSystems`"; the docstring cites README §2.1.2 and §7.2.3 and lists the headlines not statable.
- C01 — repaired: the description reads "Its Suggested.lean states AlgebraicWFS, AlgebraicWFS.IsAccessible and isAccessibleWFS_iff_exists_algebraicWFS, with the definitions of WeakFactorizationSystems §3.1.1 and §3.2.1 restated in its own namespace."

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `isAccessibleWFS_iff_exists_algebraicWFS` (§7.4.1) | Terminal category with `L = R = ⊤`; same with `R = ⊥`; one-tactic probe (`rfl`, `simp` with both definitions unfolded, `infer_instance`, `tauto`) | `⊤, ⊤`: identity factorization, `δ = μ = 𝟙`, all laws hold; both sides true. `R = ⊥`: no weak factorization system; both sides false. Probe: goal left open, the forward direction needs an `AlgebraicWFS`. | Agrees with the first two clauses of §7.4.1; not padding | none |
| `AlgebraicWFS`, `AlgebraicWFS.IsAccessible` (§§2.1.2, 2.1.4) | Line-by-line comparison with the file of `39f634f`, which the earlier reviews read | Fields and bodies identical; only the docstring's section number changed (§2.1.1 → §2.1.2, as the README now numbers the definition). | Same statements | none |
| `IsAccessibleWFS`, `lFun`, `rFun`, `copoint`, `point` | Bodies against `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/Suggested.lean` at this head | Identical bodies; namespaces differ (`…AlgebraicWeakFactorizationSystems` against `…ModelCategoryTheory.WeakFactorizationSystems`), so no fully qualified name is declared twice. | Restatement, owner cited in each docstring | none |
| Elaborated types | The eight elaborated signatures | Each keeps `{C} [Category C]`; the theorem reads `IsAccessibleWFS L R ↔ L.IsWeakFactorizationSystem R ∧ ∃ A, A.IsAccessible`, universe `w` explicit on both sides. | No binder lost | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `ced9f0a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| `Suggested.lean` docstrings (§2.1.2) | WeakFactorizationSystems §3.1.1 | yes | yes | `Lfun`, `Rfun`, copoint and point of a functorial factorization |
| `Suggested.lean` docstrings (§7.4.1) | WeakFactorizationSystems §3.2.1 | yes | yes | Accessible weak factorization system, as a property of the pair of classes |

- Lean: `Suggested.lean` elaborates; its only warning is `sorry` in the theorem at line 141. No `set_option`, no sorried data, no import of another roadmap's module.
- README against Lean: the three names the README gives in code font (lines 225, 251, 836) are declared; the README is unchanged since `ced9f0a`.
- Dependency check: `depcheck: 94 roadmaps, 405 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f240b5a782cc (CYCLE, UNRESOLVED and HELD block)`. Sign check of the needs lines: 0 problems.
- Fingerprint record: the 95 units of this folder are recorded as strengthened and read so; none is called editorial; the change since `ced9f0a` touches no README unit.
- Changes outside the folders the pull request owns: none. The supplier's `Suggested.lean` no longer says that this file imports it.
- Seeded sample: the change touches only the Lean statement of 7.4; the other sampled sections are untouched.
- Title and description read against the head: no sentence contradicted, no change left unstated.
- Filed text: none found.

Overlap check: read WeakFactorizationSystems, AccessibleLimits and ModelCategories; AWFS, their double categories and their liftings are owned here; accessible weak factorization systems, cloven maps and `Lfun`, `Rfun` stay with WeakFactorizationSystems (five of its small definitions are restated in Lean only, each docstring naming its owner).

Source independence: changed passages only — 8 docstrings compared with 2 sources (GKR, BG), none shared; largest share BG, 76 of about 104 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The added targets are Bourke–Garner (2016) Thm 6, Props 13 and 16, and Garner–Kędziorek–Riehl (2020) Props 3.5, 3.9, 4.1–4.5, the algebraic route to lifting accessible model structures; Rosický (2017) Thm 4.3 gives the comparison. README references and the three texts read.

Scope: mainstream mathematics — category theory; headline targets in Bourke–Garner, J. Pure Appl. Algebra 220 (2016); Garner–Kędziorek–Riehl, J. Topol. 13 (2020) 59–76; Rosický, Appl. Categ. Structures 25 (2017) 187–196 (the last two verified in Crossref's records). The pull request's author co-wrote the second, a refereed article.

## Filed text

Filed text: none found.

## Not verifiable

- Garner, *Understanding the small object argument*, Thm 4.4, cited in §6.2.3: not reopened; the passage is untouched since the earlier reviews.

Automatic checks set aside as false positives: the scan for leftover anchor tags flags the two lines that keep the old anchors of the renamed headings 2.1 and 7.2; they are the kept anchors a renamed heading is meant to carry, not residue.

## Source issues

- none

## For the human reviewers

- The decision on the transfer of Layer 5 of ModelCategoryTheory/WeakFactorizationSystems was applied: the nine statements and the two Checks stand here under the numbers it gives, and the three Lean declarations it names are now stated in this roadmap's `Suggested.lean`.
