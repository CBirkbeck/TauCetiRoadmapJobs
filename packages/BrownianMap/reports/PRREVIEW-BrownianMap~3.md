# Review of BrownianMap (pull request #7914 at d1bbbe8)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, since PositiveLabelledTrees is now in the tree and `Suggested.lean` elaborates at this head with `sorry` as its only warning. The three locators added since (U Proposition 3.2 (i)–(iii) in §2.3, G Lemma 5.1 with (10) in §4.2, U Proposition 3.2 (iv) in §5.1) were read at their places and each supports the sentence that cites it. There are no small corrections and three format notes carried from before, none blocking; nothing is left for a human to decide.

## N01 — Mathematics is still written with TeX delimiters throughout

The README uses `$…$` and `$$…$$` on almost every line (lines 3–5, 60–66, 223–227). The house style is Unicode with ASCII in code spans, and an indented code block for a display. The three sentences added at this head are written the same way.

## N02 — The Lean file states the whole proof route, not only the headline theorems

Of the 42 sorried theorems about five are the results the roadmap exists for (`existsUnique_brownianMapLaw`, `identification`, `tendsto_distances`, `tendsto_rootedQuad_brownianMap`, `tendsto_rootedQuad_gh`); the others are steps of the proof, with long definitions that no headline needs. The author may prefer to keep them; the README carries each as a target either way. The module docstring would also name the headline theorems and say that all are statable at the pins.

## N03 — The header imports other roadmaps' Lean files

Lines 2–4 of `TauCetiRoadmap/BrownianMap/Suggested.lean` import the Lean files of BrownianSnake, GromovHausdorffProkhorov and PositiveLabelledTrees. The house rule asks for Mathlib and `TauCeti.*` modules only; `labelScale`, `PointedQuad`, `GHPSpace`, `positiveLaw`, `RootedQuad` and `forgetMark` are declared nowhere else, so there is nothing smaller to import today.

## Previous findings

- R01 — repaired: `TauCetiRoadmap/PositiveLabelledTrees/Suggested.lean` is in the tree at this head (main is merged); line 4, `import TauCetiRoadmap.PositiveLabelledTrees.Suggested`, resolves, and the file elaborates with 42 `sorry` warnings and no other message.
- C01 — repaired: §2.3 "For the bound D̃ ≤ d_Z and the two identities, see U Proposition 3.2(i)–(iii)"; §4.2 "Prove `visit_bound` (G Lemma 5.1, (10))"; §5.1 "disjoint interiors (U Proposition 3.2(iv))". Each read at its place.
- N01 — not repaired: TeX delimiters remain; N01 above.
- N02 — not repaired: the Lean file is unchanged; N02 above.
- N03 — not repaired: the header is unchanged; N03 above.

## Supplier citations

The sections whose text changed at this head are 2.3, 4.2 and 5.1. All suppliers are now on main and in the tree at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | BrownianSnake §§4.1, 5.2 | yes, main | yes | interpolated pair; joint contour and label limit |
| 2.3 | BrownianSnakeExcursions §6.1 | yes, main | yes | increase points and minimum labels; unique minimum time `s_*` |
| 2.3 | ContinuumRandomTrees §§4.3–4.4 | yes, main | yes | normalized excursion; Brownian tree |
| 2.3 | SkorokhodSpace §2.2 | yes, main | yes | almost sure realisation |
| 4.2 | PositiveLabelledTrees §§1.1, 2.3–2.4, 3.1, 3.3 | yes, main | yes | headings present; folder unchanged in content from the open head read before |
| 4.2 | BrownianSnake §§2.4, 6.1 | yes, main | yes | |
| 4.2 | BrownianSnakeExcursions §§5.3, 6.1 | yes, main | yes | crossing a level in an arbitrary subtree |
| 5.1 | BrownianSnakeExcursions §6.1 | yes, main | yes | used for the full support of `Δ` and Lemma 2.1 of U (increase points) |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.3 `limit_bounds`, new locator U Prop 3.2 (i)–(iii) | `s=t`; `t=s_*`; `s=0` | README `d_Z(s,t)=Z_s+Z_t−2·min_[s∧t,s∨t] Z` equals the right side of (i); `s=t`: 0; `t=s_*`: `Z_s+Δ`, equal to (iii), bound tight; (ii) at 0: `0=0` | supported | none |
| 4.2 `visit_bound`, new locator G Lemma 5.1, (10) | hypotheses side by side | G: `u₀∈]0,U/2[`, `δ∈]0,u₀/2[`, `η>0`, `u∈[u₀,U[`, `v∈]u,U]`, `α>0`, window `[η/2,e_u]`, drop on `[u−δ,u]`, bound `CαP(visit)`; README identical, `g` for `e` | matches (10) | none |
| 5.1 limiting boundary geodesics, new locator U Prop 3.2 (iv) | `t=0`, `t=Δ`, `0≤t≤t'≤Δ` | ends: both paths at `p̃(0)=p̃(1)` and `p̃(s_*)`; (i) at first hits: `−t−t'+2t'=t'−t`; total `D̃(0,s_*)=Δ` by (iii) with `Z_0=0`, so equality; distinct on `(0,Δ)` | supported; U's proof uses Prop 3.1 and Lemma 2.1, as the README's "§3.3 and the no-increase lemma" | none |

The rows for the statements the change does not touch stand as in the previous review, of `2d5b586`.

- Source locators checked against the text: 3 (U Proposition 3.2 (i)–(iii) and (iv), U line 1025–1033; G Lemma 5.1 and (10), G line 1172–1188).
- Library and supplier declarations opened: `code_oscillation`, `crossing_mass_subtrees` (`TauCetiRoadmap/BrownianSnakeExcursions/Suggested.lean`), `IsReconstruction.apply_eq_ancestralValue` (`TauCetiRoadmap/BrownianSnake/Suggested.lean`), each present at this head.
- Cross-roadmap citations resolved: 8 rows above; dependency check: `depcheck: 176 roadmaps, 1039 edges, 0 problem(s)`; section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).
- Elaboration of `TauCetiRoadmap/BrownianMap/Suggested.lean` at the head: exit 0, 42 `sorry` warnings, no other message. The Lean file is unchanged since `2d5b586`.
- Changes outside the folder against main: none. `metadata.toml` has `topic = "math.PR"` and `core = true`.
- The pull request's text against this head: "All suppliers are on `main`" holds (BrownianSnakeExcursions and PositiveLabelledTrees are in the tree); "reports only the 42 admitted theorem targets" recomputed; 22 sections counted (3+3+4+3+5+4). No sentence contradicted.
- Filed text: none found.
- Overlap check: read PositiveLabelledTrees, BrownianSnakeExcursions, BrownianSnake, RandomRecursiveTreesAndPreferentialAttachment, MarkovBranchingTrees, GrowthFragmentations, CriticalBranchingRandomWalks; nothing shared (a search of all open and main READMEs for the Brownian map finds it owned nowhere else; PlanarMaps excludes scaling limits of maps).

Source independence: changed passages only; 3 passages compared with 2 sources, none shared (each is a locator with a clause of the roadmap's own); largest share U, 29 of 40 locators; the arrangement is unchanged and was not compared again.

Research link: The headline is Le Gall (2013), Theorem 1.1 for quadrangulations, with the vertex measure added; §6.4 is the two-point identity (Corollary 7.3) that the same paper uses in its §8 for triangulations. Rests on the README's references and on U as read.

Scope: mainstream mathematics — probability; Le Gall, Ann. Probab. 41 (2013) 2880–2960 (printed on the text's first page), Invent. Math. 169 (2007) 621–670 and Acta Math. 205 (2010) 287–360 (U's reference list; the publisher's DOI on the arXiv record of the first); no cited work is the pull request author's; the lowest rung is roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- G was read in arXiv v2, as the README cites it; that Lemma 5.1 and (10) carry the same numbers in the Acta Mathematica printing was not compared.
- The description's count of 154 direct dependencies, and its separate Lean proofs and finite tests, are not in the pull request and were not checked.

Automatic checks set aside as false positives: the two code-font names reported as claimed and undeclared (the oscillation bound and the crossing-mass bound, in the supplier contracts) are declarations of BrownianSnakeExcursions' Lean file, cited as that supplier's and not claimed as this roadmap's.

## Source issues

- **Misprint** in U at §5, the choice of λ before the events `E_ℓ`, printed p. 43 of arXiv v2: the source says λ is chosen with `α₂+β₂ < (1+λ)^{1/4}(α₁+β₁)`, which already follows from `α₁+β₁ > α₂+β₂`; it should be `(1+λ)^{1/4}(α₂+β₂) < α₁+β₁`, the condition under which Lemma 4.3 is applied in the proof of Lemma 5.2; affects the proof.

## For the human reviewers

- none
