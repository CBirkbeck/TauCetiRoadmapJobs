# Review of FreeGroupsAndLimitGroups (pull request #2221 at 62ac341)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `99d8c59`. The one finding of the previous review is repaired: §11.4b's forward clause again lets the `Y`-reconstruction words depend on `V`, as IFT Theorem 8(2) states it and as the README on `main` has it, and the fixed words stay in the backward clause only. The three corrections to the description and the format note are also made, and the repair introduced no new problem. There are no small corrections and no format notes; the description's six questions and the status of §10.9 are left for the human reviewers.

## Previous findings

- R01 — repaired: "Every `F`-solution `(U,V)` has a graphical cut solution `α` in some member `i` and reconstruction words `P_{i,V}(M_i)` with `U=Q_i(α)`, `V=P_{i,V}(α)`"; the paragraph of §11.4b is word for word that of `main`, and the description no longer has the item, the summary sentence or the question about it.
- C01 — repaired: the description now says that #2205's present head contains `main` and its own overview, that the READMEs conflict only in the opening overview, and which overview is kept in either merge order (checked: one conflict region, before `## How to read the build`).
- C02 — repaired: the description counts 13 headline theorems, names `coordGroup_iso_iff_wordMap_iso`, and states the new overview and the move of the scope and supplier-contract sections.
- C03 — repaired: the description names the nine other open pull requests that change the folder and says that whichever side merges later is rebased and re-applies only its own changes.
- N01 — repaired: the seven `Dependencies` paragraphs (Layers 1, 3, 4, 5, 7, 9, 11) read "specified below"; `## Exact supplier contracts` follows Layer 11.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §11.4b forward clause, words `P_{i,V}` depending on `V` | `S=[y,x]`, `(U,V)=(a,a^k)`, all `k∈ℤ` | `P_{i,V}` = the constant word `a^k` gives `V=P_{i,V}(α)` for every `k`; the instance that refuted the fixed-word form is admitted | holds; equals IFT Theorem 8(2) | none |
| §11.4b backward clause, fixed `P_i` | `S=[y,x]`, one-piece member, `Q=m`, `P=m^q` | `[m^q, m]=1` for every value of `m`, cancelling or not | holds; equals IFT Theorem 8(3) | none |
| §11.4c inequation case (cites §11.4b) | reading of its reconstruction paragraph | uses witnesses retained "throughout reconstruction"; nowhere evaluates fixed backward words at forward solutions | independent of the withdrawn clause | none |
| §11.4b against `main` | paragraph at head vs `origin/main` | identical; §§11.4b–11.4c differ from `main` in three places only (a code-span fix, `L = JK`, pp. 134–135) | no item of the record changed | none |

The rows for the untouched statements stand as in the previous review, of `99d8c59`.

- Source locators checked against the text: 1 (IFT Theorem 8, clauses 2 and 3, printed p. 62, IFT line 2893–2903; the proof's fixed transfer of bases is on p. 63).
- Library declarations opened at the pins: none this round (the diff changes no Lean statement and no library citation).
- Cross-roadmap citations resolved: none in the changed passages.
- The seeded sample (§§1.6, 1.7, 2.1, 2.3, 4.8, 4.11, 5.6, 6.7, 7.1, 7.7, 7.9, 8.8, 10.5, 11.5, 11.7) does not fall in the changed passages; §11.5's *Needs* line cites §11.4b, whose statement is checked above.
- Elaboration: 13 `sorry` warnings (lines 42, 48, 57, 80, 87, 109, 130, 146, 164, 171, 204, 295, 306), nothing else; `Suggested.lean` is unchanged since `99d8c59`.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`. No file outside the folder differs from `origin/main`; the change since `99d8c59` is 8 lines of the README replaced.
- The description against this head: `Suggested.lean` of #2205's head differs from this one only in `rank_coprod` (two lines); the three-way merge of the READMEs on `d31b59b` has one conflict region, in the overview; `d31b59b` is an ancestor of this head.
- Overlap check: read SurfaceTopology, GraphsOfSpaces, RandomGraphs, SequentCalculusAndCutElimination; nothing shared. No id cited here is dropped by an open pull request and no id of this roadmap is dropped.
- Source independence: changed passages only; 1 passage compared with 1 source (IFT Theorem 8), none shared (longest common run four words, a standard phrase); largest share IFT, 59 of about 390 bracketed citations; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the headlines are Makanin's decidability of equations (1982, 1984), Merzljakov's theorem, the Kharlampovich–Myasnikov and Sela theory of limit groups and Makanin–Razborov diagrams (1998, 2001), and the implicit function theorem of Kharlampovich–Myasnikov (2005), prerequisites of their work on Tarski's problems; README overview and IFT §1.

## Not verifiable

- The description's statement that the eight tree-wide revisions (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) carry one copy of this README and conflict with this head only in the §2.1 API list: their heads were not among the materials of this review.
- The description's statements about open Tau Ceti pull requests and Lean counterexamples compiled there: not among the materials of this review.

## Source issues

- **Gap** in IFT at Theorem 8(2)–(3), p. 62, and its proof, p. 63: the source writes the reconstruction words for `Y` with a subscript `V` in both clauses and justifies fixed words only for clause 3; it should say that in clause 2 the words depend on the solution; affects the proof.

## For the human reviewers

- **Scope.** README §10.9 says that no listed source proves its statements: JSJ Theorem 3.23 and KM06 Theorem 32 state decidability over a limit group without proof and attribute it to an unpublished 2002 preprint.
- **Open questions.** The description ends with six questions for the maintainers (§§6.5, 7.1, 7.2, 7.10, 10.9, 11.4) and lists five corrections to §§7.4, 7.5, 7.10 and 10.1a that it does not make.
