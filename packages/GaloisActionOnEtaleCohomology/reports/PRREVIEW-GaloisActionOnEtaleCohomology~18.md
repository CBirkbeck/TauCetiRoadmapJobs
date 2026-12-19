# Review of GaloisActionOnEtaleCohomology (pull request #7019 at 2d49d2d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `9d49247`, whose subject is the pull request's title and description. The folder's change against `main` is still the five citations of AdicSpacesPartIV that now name §R4.3, and the title and description agree with this head, including the PCurvature row rewritten since the last review: fifteen READMEs and three `Suggested.lean` files change, nothing outside the fifteen folders. Accepted with no findings and no small corrections; two format notes on untouched text, neither blocking. Nothing is left for a human to decide.

## N01 — Untouched text: three citations still name AdicSpacesPartIV by its layer "R4"

The definition of `c_a` in §1.1 (line 105), the last bullet of §1.2 (line 135) and the Layer 1 Dependencies (line 191) each use a clause of §R4.3 (composition, or `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X`), so "§R4.3" would fit there as in the five places this pull request changes.

## N02 — Untouched text: 45 lines of the README locate sources by line numbers of a text extraction

A reader of the published texts cannot resolve them; for example "(dejongvanderput1996, §3.6, lines 1481–1488.)" in §1.1 is printed page 36 of that article, as the References already say. The description leaves this out on purpose and says so.

## Deferred findings

- D01 — stands

## Previous findings

The previous review (of this pull request at `9d49247`) had no findings, and the folder has not changed since. Its remarks, at this head:

- C01 of an earlier round (the §4.4 theorem belongs in ClassicalAdicEtaleCohomology Layer 11) — not repaired: deferred (D01); that roadmap's Layer 11 on `main` still ends with §11.3, then Examples.
- N01 (three citations of AdicSpacesPartIV as "R4", lines 105, 135, 191) — stands, in untouched text (N01 here).
- N02 (line-number locators) — stands, in untouched text (N02 here).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 Composition, `(a ∘ b)^♮ = b^♮ ∘ a^♮`, resting on §R4.3's `(g ∘ f)_proét ≅ g_proét ∘ f_proét` | `Gal(L/K) = S₃`, `a ↔ s = (12)`, `b ↔ r = (123)`, `a^♮ δ_g = δ_{sg}`, `b^♮ δ_g = δ_{rg}` | `b^♮ a^♮ δ_1 = δ_{rs}`, `rs = (13)`; the other order gives `δ_{sr}`, `sr = (23) ≠ (13)` | the order is detected, as the Check of §1.1 says | none |
| Description row for this folder: "Five citations … name §R4.3 instead of the whole layer R4" | the folder's diff against the merge base `cb36662` | 5 lines replaced (103, 126, 144, 512, 559), each `R4` or `layer R4` → `§R4.3`; 0 other lines; 0 headings, 0 declarations | true | none |
| Description, PCurvature row (rewritten since `9d49247`): seven theorems and four definitions leave `Suggested.lean`, three declarations of 2.0–2.2 enter, "changes no remaining statement" | declaration heads of that file against `main` | removed: 7 theorems, `jacobsonLie`, `RestrictedLieAlgebra`, `pPow`, 1 instance; added: `horizontalSections`, `cartier_descent`, `pCurvature_eq_zero_iff_span`; 9 kept signatures identical | true | none |
| Description: pins `9a422c5b` and `f98bd9c3`; eight *In Tau Ceti:* lines; label *finrank_relativeFrobenius_of_smooth* | the manifest; PCurvature README; SchemeAndStackFoundations §0.29 on `main` | manifest revisions `9a422c5b…`, `f98bd9c3…`; 8 lines (0.1–0.4, 1.1, 1.2, 1.4, 2.3); the label stands in §0.29 | true | none |
| Description: "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG in the 15 changed READMEs" | the section check of the whole tree against the merge base | "15 changed READMEs: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors" | true against the merge base | none |

The rows for the untouched statements stand as in the previous review, of `9d49247`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | AdicSpacesPartIV §R4.3 (*proetale-site-functoriality*) | yes, on `main` (heading "R4.3 the pro-étale site and `ν`") | yes: morphisms of locally noetherian analytic adic spaces; composition of the pro-étale base change | changed against `main`, not since `9d49247` |
| §1.2 | AdicSpacesPartIV §R4.3 | yes | yes: `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X` | changed against `main`, not since `9d49247` |

- Pull request text against the head: the title's "fifteen roadmaps" = 15 table rows = 15 READMEs changed against the merge base (18 files: 15 READMEs and 3 `Suggested.lean`); the diff outside the fifteen folders is empty. Since `9d49247` only PCurvature's README and `Suggested.lean` changed, and the description's PCurvature row and its "Checks run" sentence describe them as they are now.
- The same section check run against today's `main` instead of the merge base reports 209 READMEs and lines in other roadmaps: `main` has moved since the branch point, and none of those lines is in a README this pull request changes.
- SolvingPolynomialEquationsByRadicals, which the description leaves out: `main` no longer has that folder; the sentence holds.
- Section check for this README against the merge base: 0 findings (no CYCLE, UNRESOLVED or HELD line).
- Dependency check: `depcheck: 51 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Source locators checked against the text: none new; the folder did not change, no locator is flagged unverified, and the seeded sample falls in untouched text.
- Cross-roadmap citations resolved: AdicSpacesPartIV §R4.3 on `main`; ClassicalAdicEtaleCohomology Layer 11 on `main` (§§11.2, 11.3, then Examples); SchemeAndStackFoundations §0.29 on `main` for the description's label. Library declarations opened: none named by the change to this folder.
- Automatic checks: all passed (the bare `import Mathlib` gets no remark). Elaboration of `Suggested.lean`: one `sorry` warning at line 120 and nothing else. Record: against the merge base no layer, heading, item or Lean declaration of this folder is removed or retitled; no other open pull request changes this folder.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology; nothing newly shared. ClassicalAdicEtaleCohomology §1.11 leaves the geometric Galois action to this roadmap's §3.1, EtaleCohomologyFoundations §F.4.6 owns the scheme action §2.6 compares with, and the change moves no ownership.

Source independence: changed passages only. No passage changed since `9d49247`; the 5 passages changed against `main` are citations of a roadmap section, compared with 1 source (dejongvanderput1996 §3.6) in an earlier review, none shared. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–4 give the `ℓ`-adic cohomology of qcqs rigid spaces its continuous Galois action and finiteness; Hansen–Zavyalov (2023, Theorems 3.3.1–3.3.2) study these representations and §4.4 follows Huber (2007, Corollary 5.6). Rests on README §§3.1, 4.4 and its References.

Scope: mainstream mathematics — de Jong–van der Put, Doc. Math. 1 (1996); Berkovich, Publ. Math. IHÉS 78 (1993); Huber, Ann. Inst. Fourier 57 (2007): venues read on the articles' first pages. Scholze (Forum Math. Pi 2013) read as arXiv v2 only; Hansen–Zavyalov is a preprint beside these.

## Not verifiable

- The description's runs of `gen_goals.py --validate`, `check_roadmap_topics.py` and `roadmap_ids.py`, its sentence on the generated line of `umbrellas/GRH-targets.md`, and the mathematics of the fourteen other rows (each folder has a review of its own) were not rerun or recomputed here.
- huber1996, huber1994, sga4half and serreGC1997 are recorded as uncertified; their texts were not read, and none is cited in the changed text.

## Source issues

- none

## For the human reviewers

- none
