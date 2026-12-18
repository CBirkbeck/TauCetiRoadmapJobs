# Review of GaloisActionOnEtaleCohomology (pull request #7019 at 2793730)

**Verdict:** accepted

**Summary.** An incremental re-review whose subject is the pull request's title and description: the folder has not changed since `635f4b1` (0 lines), and its change against `main` is still the five citations of AdicSpacesPartIV that now name §R4.3. The title and description agree with this head: fifteen roadmaps and fifteen READMEs changed, two `Suggested.lean` edits inside docstrings, nothing outside the listed folders, and the stated section check reproduces at the merge base. Accepted with no findings: one small correction and two format notes, all on untouched text and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: §4.4 states a theorem that it says belongs to ClassicalAdicEtaleCohomology Layer 11, which is on `main` and open to additions

In §4.4, line 449, the finiteness theorem for quasi-compact quasi-separated adic spaces locally of finite type over `Spa(C, 𝒪_C)` without an algebraic presentation ends with "the theorem belongs with it in Layer 11 of that roadmap". ClassicalAdicEtaleCohomology is on `main` and its Layer 11 holds §§11.1–11.3, so the statement would be added there as §11.4 and cited from here; stating it in the consumer is the course for a supplier that is completed or still a pull request. A separate pull request could do this. It changes no statement.

## N01 — Untouched text: three citations still name AdicSpacesPartIV by its layer "R4"

The definition of `c_a` in §1.1 (line 105), the last bullet of §1.2 (line 135) and the Layer 1 Dependencies (line 191) each use a clause of §R4.3 (composition, or `ν ∘ f_proét ≅ f_ét ∘ ν`), so "§R4.3" would fit there as in the five places this pull request changes.

## N02 — Untouched text: 45 lines of the README locate sources by line numbers of a text extraction

A reader of the published texts cannot resolve them. For example "(dejongvanderput1996, §3.6, lines 1481–1488.)" in §§1.1 and 1.2 is printed page 36 of that article, as the References already say. The description leaves this out on purpose and says so.

## Previous findings

The previous review (of this pull request at `635f4b1`) had no findings, and the folder has not changed since that head. Its remarks, at this head:

- C01 (the §4.4 theorem belongs in ClassicalAdicEtaleCohomology Layer 11): stands, in untouched text (C01 here).
- N01 (three citations of AdicSpacesPartIV as "R4" at lines 105, 135, 191): stands, in untouched text (N01 here).
- N02 (line-number locators): stands, in untouched text; the description defers it (N02 here).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 (b): `c_a` from §R4.3's `(g∘f)_proét ≅ g_proét ∘ f_proét` (the statement the description's row cites) | `X = Spa(ℚ_2, ℤ_2)`, `Y = Spa(C, 𝒪_C)`, `a = Spa(σ̂)`, `M = μ_5`; then `a = id` | `H⁰ = μ_5(C)`; Frobenius lift gives `a^♮(ζ) = ζ²` (2 has order 4 mod 5); for `a = id`, `a^♮ = id` | agrees with the first Check of §1.1 | none |
| §1.1 Check, wrong-convention control | `(a^{-1})^♮` in place of `a^♮`, `σ(ζ) = ζ²` | `σ^{-1}(ζ) = ζ³` since `2·3 = 6 ≡ 1 mod 5`; `ζ³ ≠ ζ²` | Check separates the conventions | none |
| Description row: "Five citations … name §R4.3 instead of the whole layer R4" | the diff against the merge base | 5 lines replaced (103, 126, 144, 512, 559), each `R4`/`layer R4` → `§R4.3`; 0 other lines | true | none |
| Description: "Nothing here changes what a target states" (this folder) | headings, Lean declarations against the merge base | 0 headings and 0 declarations removed, added or restated | true | none |

The rows for the untouched statements stand as in the previous review, of `635f4b1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | AdicSpacesPartIV §R4.3 (*proetale-site-functoriality*) | yes, on `main` (heading "R4.3 the pro-étale site and `ν`") | yes: arbitrary `f` between locally noetherian analytic adic spaces, composition | changed against `main` |
| §1.2 | AdicSpacesPartIV §R4.3 | yes | yes: `ν_Y ∘ f_proét ≅ f_ét ∘ ν_X` | changed against `main` |

- Pull request text against the head: title "fifteen roadmaps" = 15 table rows = 15 READMEs changed against the merge base; "The two `Suggested.lean` edits are inside docstrings" (GraphDirectedSystemsAndSchiefsTheorem, PolynomialsOverFiniteFields: both diffs are docstring lines); SolvingPolynomialEquationsByRadicals is left out (no path changed outside the fifteen folders); both pull requests the description names for it are open and change that folder.
- The description's section check, rerun against the merge base `cb36662`: 15 changed READMEs, 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG.
- Source locators checked against the text: none new; the diff adds no locator, and no README locator is flagged unverified. The seeded sample falls in untouched text.
- Library declarations opened: none named by the change. Cross-roadmap citations resolved: AdicSpacesPartIV §R4.3 on `main` (heading at its line 254).
- Automatic checks: all passed (the bare `import Mathlib` gets no remark). Elaboration of `Suggested.lean`: one `sorry` warning at line 120 and nothing else.
- Dependency check: `depcheck: 42 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base no layer, heading, item or Lean declaration is removed or retitled. The other open pull request touching this folder (#5417) merges cleanly with this one, and the description's shared-folder list names it.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology; nothing newly shared. ClassicalAdicEtaleCohomology §1.11 leaves the geometric Galois action to this roadmap's §3.1, EtaleCohomologyFoundations §F.4.6 owns the scheme action §2.6 compares with, and the change moves no ownership.

Source independence: changed passages only. No passage changed since `635f4b1`; the 5 passages changed against `main` are citations of a roadmap section, compared with 1 source (dejongvanderput1996 §3.6) in the previous review, none shared. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–4 give the `ℓ`-adic cohomology of qcqs rigid spaces its continuous Galois action and finiteness; Hansen–Zavyalov (2023, Theorems 3.3.1–3.3.2) study these representations and §4.4 follows Huber (2007, Corollary 5.6). Rests on README §§3.1, 4.4 and its References.

Scope: mainstream mathematics — de Jong–van der Put, Doc. Math. 1 (1996); Berkovich, Publ. Math. IHÉS 78 (1993); Huber, Ann. Inst. Fourier 57 (2007): venues read on the articles' first pages. Scholze (Forum Math. Pi 2013) read as arXiv v2 only; Hansen–Zavyalov is a preprint beside these.

## Not verifiable

- The description's runs of `gen_goals.py --validate`, `check_roadmap_topics.py` and `roadmap_ids.py`, and its sentence on the generated line of `umbrellas/GRH-targets.md`, were not rerun. Run today with `--base origin/main` as written, the section check also counts READMEs that `main` has changed since the branch point; against the merge base it gives the description's figures.
- huber1996, huber1994, sga4half and serreGC1997 are recorded as uncertified; their texts were not read, and none is cited in the changed text.

## Source issues

- none

## For the human reviewers

- none
