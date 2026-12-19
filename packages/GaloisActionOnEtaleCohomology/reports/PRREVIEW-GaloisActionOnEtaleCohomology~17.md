# Review of GaloisActionOnEtaleCohomology (pull request #7019 at 9d49247)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `2793730`, whose subject is the pull request's title and description. The folder's change against `main` is still the five citations of AdicSpacesPartIV that now name §R4.3, and the title and description agree with this head: fifteen roadmaps, fifteen READMEs, three `Suggested.lean` files changed as the description says, nothing outside the listed folders. Accepted with no findings and no small corrections; two format notes on untouched text, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: three citations still name AdicSpacesPartIV by its layer "R4"

The definition of `c_a` in §1.1 (line 105), the last bullet of §1.2 (line 135) and the Layer 1 Dependencies (line 191) each use a clause of §R4.3 (composition, or `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X`), so "§R4.3" would fit there as in the five places this pull request changes.

## N02 — Untouched text: 45 lines of the README locate sources by line numbers of a text extraction

A reader of the published texts cannot resolve them; for example "(dejongvanderput1996, §3.6, lines 1481–1488.)" in §1.1 is printed page 36 of that article, as the References already say. The description leaves this out on purpose and says so.

## Deferred findings

- D01 — stands

## Previous findings

The previous review (of this pull request at `2793730`) had no findings, and the folder has not changed since. Its remarks, at this head:

- C01 (the §4.4 theorem belongs in ClassicalAdicEtaleCohomology Layer 11) — not repaired: deferred (D01); that roadmap's Layer 11 on `main` still ends with §11.3.
- N01 (three citations of AdicSpacesPartIV as "R4", lines 105, 135, 191) — stands, in untouched text (N01 here).
- N02 (line-number locators) — stands, in untouched text (N02 here).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 Composition, `(a ∘ b)^♮ = b^♮ ∘ a^♮`, resting on §R4.3's `(g ∘ f)_proét ≅ g_proét ∘ f_proét` | `Gal(L/K) = S₃`, `s = (12)`, `r = (123)`, `H⁰(Y, ℤ) = ℤ^{S₃}`, `a^♮ δ_g = δ_{sg}`, `b^♮ δ_g = δ_{rg}` | `b^♮ a^♮ δ_1 = δ_{rs}`, `rs = (13)`; wrong order gives `δ_{sr}`, `sr = (23) ≠ (13)` | agrees with the Check of §1.1; the order is detected | none |
| §1.1 Check, swap | `X` a point, `Y = X ⊔ X`, `a` the swap, then `a = id` | `H⁰(Y, ℤ) = ℤ²`, `a^♮(m, n) = (n, m)`; `a^♮ ∘ a^♮ = id = (a ∘ a)^♮`; `id^♮ = id` | consistent with the composition law | none |
| Description row: "Five citations … name §R4.3 instead of the whole layer R4" | the folder's diff against the merge base `cb36662` | 5 lines replaced (103, 126, 144, 512, 559), each `R4` or `layer R4` → `§R4.3`; 0 other lines | true | none |
| Description: "Nothing here changes what a target states" (this folder) | headings and Lean declarations against the merge base | 0 headings and 0 declarations removed, added or restated | true | none |

The rows for the untouched statements stand as in the previous review, of `2793730`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | AdicSpacesPartIV §R4.3 (*proetale-site-functoriality*) | yes, on `main` (heading "R4.3 the pro-étale site and `ν`") | yes: arbitrary `f` between locally noetherian analytic adic spaces; `(g ∘ f)_proét ≅ g_proét ∘ f_proét` | changed against `main`, not since `2793730` |
| §1.2 | AdicSpacesPartIV §R4.3 | yes | yes: `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X` | changed against `main`, not since `2793730` |

- Pull request text against the head: the title's "fifteen roadmaps" = 15 table rows = 15 READMEs changed against the merge base (18 files: 15 READMEs and 3 `Suggested.lean`). The edits of the `Suggested.lean` files of GraphDirectedSystemsAndSchiefsTheorem (4 hunks) and PolynomialsOverFiniteFields (1 line) are inside docstrings; that of PCurvature removes the seven theorems and the definitions the description names (`jacobsonLie`, `RestrictedLieAlgebra`, `pPow`, the instance) and changes no remaining statement. No path is changed outside the fifteen folders (the diff outside them is empty).
- SolvingPolynomialEquationsByRadicals, which the description leaves out: `main` has since removed that folder, its text carried over by the two merged pull requests the description names; the sentence still holds.
- Section check for this README against the merge base: 0 findings (no CYCLE, UNRESOLVED or HELD line).
- Dependency check: `depcheck: 50 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Source locators checked against the text: none new; the folder did not change, and no locator is flagged unverified. The seeded sample falls in untouched text.
- Cross-roadmap citations resolved: AdicSpacesPartIV §R4.3 on `main` (the tagged statement and both isomorphisms read there); ClassicalAdicEtaleCohomology Layer 11 on `main` (§§11.1–11.3, then Examples). Library declarations opened: none named by the change.
- Automatic checks: all passed (the bare `import Mathlib` gets no remark). Elaboration of `Suggested.lean`: one `sorry` warning at line 120 and nothing else.
- Record: against the merge base no layer, heading, item or Lean declaration is removed or retitled; no other open pull request changes this folder.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology; nothing newly shared. ClassicalAdicEtaleCohomology §1.11 leaves the geometric Galois action to this roadmap's §3.1, EtaleCohomologyFoundations §F.4.6 owns the scheme action §2.6 compares with, and the change moves no ownership.

Source independence: changed passages only. No passage changed since `2793730`; the 5 passages changed against `main` are citations of a roadmap section, compared with 1 source (dejongvanderput1996 §3.6) in an earlier review, none shared. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–4 give the `ℓ`-adic cohomology of qcqs rigid spaces its continuous Galois action and finiteness; Hansen–Zavyalov (2023, Theorems 3.3.1–3.3.2) study these representations and §4.4 follows Huber (2007, Corollary 5.6). Rests on README §§3.1, 4.4 and its References.

Scope: mainstream mathematics — de Jong–van der Put, Doc. Math. 1 (1996); Berkovich, Publ. Math. IHÉS 78 (1993); Huber, Ann. Inst. Fourier 57 (2007): venues read on the articles' first pages. Scholze (Forum Math. Pi 2013) read as arXiv v2 only; Hansen–Zavyalov is a preprint beside these.

## Not verifiable

- The description's runs of `gen_goals.py --validate`, `check_roadmap_topics.py` and `roadmap_ids.py`, the figures it gives for the fourteen other READMEs on the rule that every section states its needs and that those needs contain no cycle (a cycle would make the work unschedulable section by section), and its sentence on the generated line of `umbrellas/GRH-targets.md` were not rerun.
- huber1996, huber1994, sga4half and serreGC1997 are recorded as uncertified; their texts were not read, and none is cited in the changed text.

## Source issues

- none

## For the human reviewers

- none
