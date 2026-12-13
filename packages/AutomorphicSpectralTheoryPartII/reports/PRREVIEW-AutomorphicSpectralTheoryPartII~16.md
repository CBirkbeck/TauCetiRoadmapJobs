# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `90aa369`, so this round reads the pull request's title and description against this head and rechecks the supplier sections the folder cites. Accepted, with no finding: the description's paragraph on this roadmap now names all nine contracts that become citations and the seven that stay, and each of its sentences about this folder holds at the head. There is no small correction; two format notes on untouched text are carried over, and nothing is left for the human reviewers.

## N01 — Untouched text: the Summary (line 3) and the route of §2.1 (line 492) say the roadmap follows a source

"it follows Beuzart-Plessis, Chaudouard and Zydor" and "Follow Lemma 2.4.3.1". Possible rewordings: "uses the weighted spaces of Beuzart-Plessis, Chaudouard and Zydor" and "Use the argument of Lemma 2.4.3.1".

## N02 — Untouched text: Scope and ownership (line 1563) gives ModularCurvesPartII §1.4a the bold title **Lattice sigma function**

At this head that section is headed "Sigma, quasi-periods and the oriented Legendre relation". Use that title or drop the bold.

## Previous findings

The review of `90aa369` had no finding (no R-numbered point). Its other remarks:

- C01 (the description named four of the nine contracts closed here) — repaired: the paragraph now reads "nine contracts become citations of new units", lists all nine with §§3.9, 4.15, 2.10 and 2.12–2.14, and says "Seven contracts stay declared, as on `main`."
- N01, N02 — not repaired (the folder is unchanged); written again above.
- C03 of an earlier review (seven contracts inherited from `main`) — not repaired: deferred (D01).

## Deferred findings

- D01 — stands

## Verified sound

**Adversarial table.** The diff changes no statement; the rows are for statements the description makes about this folder and for a section the unchanged text cites.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| AdelicAlgebraicGroups §3.1 (cited by §§2.1–2.4): the Cartan involution fixing `K_v` stabilises the maximal split torus | GL₂(ℝ), K=n(x)O(2)n(−x), diagonal torus T | n(−x)·diag(a,b)·n(x)=[[a,x(a−b)],[0,b]]; orthogonal iff x(a−b)=0 and a,b=±1: x≠0 gives T∩K={±1}, x=0 gives {±1}² | the condition excludes x≠0, admits x=0, as described | none |
| Description: "nine contracts become citations of new units … Seven contracts stay declared" | gap labels and "must provide" paragraphs in the folder's diff against `main` and at the head | removed: 9 labels, 9 paragraphs (4 → AdelicAlgebraicGroups §3.9, 1 → §4.15, 4 → AutomorphicFormsOnReductiveGroups §§2.10, 2.12, 2.13, 2.14); at head: 7 labels, 7 paragraphs; added: 0 | equal | none |
| Description: "for §3.9, Scope and ownership cite the units" | Scope and ownership, AdelicAlgebraicGroups sentence, against `main` | `main`: "§§2.1–2.3, 3.1 and 3.4–3.6"; head: "§§2.1–2.3, 3.1, 3.4–3.6 and 3.9 … and the fibre and volume estimates on parabolic quotients" | true | none |
| Description: pins "Tau Ceti `f98bd9c`, Mathlib `9a422c5`" | README line 1577 and `lake-manifest.json` | f98bd9c3c208…, 9a422c5b432b… in both | equal | none |
| Title and first paragraph: "113"; "95 gap declarations become ordinary citations: 84 … and 11"; "18 declarations closed by statements of the consumer"; "README files (51) and seven Lean files" | the description's own arithmetic; the pull request's diff against its merge base | 84+11=95; 95+18=113; 58 files changed: 51 `README.md`, 7 `Suggested.lean`, nothing else | consistent | none |

The rows for untouched statements stand as in the previous review, of `90aa369`.

- Seeded sample: no target falls in a changed passage (there is none); no source locator was reread this round.
- Supplier sections resolved at this head: AdelicAlgebraicGroups §3.1, §3.9 with its targets parabolic-quotient-height, -fibres, -deep-separation, -volumes, and §4.15 levi-central-character-lattice. That folder changed since `90aa369` only through the merge of `main`; inside §§3.1, 3.9 and 4.15 the change is the rewriting of its own back-references from `AA.3.1`-style ids to `§3.1`-style ones (13 hunks read word by word), no statement touched. AutomorphicFormsOnReductiveGroups §§2.10, 2.12, 2.13, 2.14 (unchanged since `90aa369`); AutomorphicSpectralTheory §1.1 (heading at line 807; the 22 lines that folder changed since `90aa369` are citation ids in other sections).
- No changed section cites another roadmap, so there is no citation table this round.
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: three `declaration uses sorry` warnings (lines 95, 108, 118), nothing else.
- Against `main`: 96 lines of the README (36 insertions, 60 deletions); no heading, layer or Lean declaration removed, renamed or added.
- Title and description: read as quoted, up to the cut. Sentences about this folder: the first bullet's reference to AdelicAlgebraicGroups §3.1 and the paragraph on this roadmap; none is contradicted by the head. The paragraph does not single out the new citation of AutomorphicSpectralTheory §1.1 in §3.1 (a section on `main` of a roadmap that was already a supplier): not a supplier change, no remark.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared (their scopes were read in the earlier full review; this round reread only the sections this folder cites, and the folder's own text is unchanged). #4628 and #4629 change this roadmap; their conflicts with this pull request lie in other folders' READMEs, not in this one, and #5417 merges cleanly. The ids that several pull requests add to one supplier (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; the folder has none, so 0 passages compared; largest share bplzz, 47 of 91 locators; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- The description's counts of new units and roadmaps for the whole pull request (85 units in 26 suppliers, 27 consumers) and its paragraphs on the other roadmaps were not recounted here; only the arithmetic of the totals, the file counts and the sentences about this folder were.
- The description after the cut of the quoted text was not read this round.

## Source issues

- none

## For the human reviewers

- none
