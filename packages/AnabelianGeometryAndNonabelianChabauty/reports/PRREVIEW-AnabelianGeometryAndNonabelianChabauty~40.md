# Review of AnabelianGeometryAndNonabelianChabauty (pull request #6704 at 2e1b24c)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the review of `907b156`, so this round reads the pull request's title and description against the head. The title's count (19 sections in twelve roadmaps, citations changed in three more, two `Suggested.lean` docstrings) and the description's account of this roadmap (§2.0a, the §0.31 hypothesis sentence, the three locators, the new supplier CombinatoricsOfWords) agree with the head, and so does its paragraph on the thirteen roadmaps whose text differs from #3027, which I compared file by file. Accepted, with no finding, no small correction and one format note that asks for nothing; nothing is left for a human to decide.

## N01 — §2.0a is added by this pull request and by #3027

Both pull requests add §2.0a to this roadmap, and their heads differ in this README (the definition of Lyndon words, the sources line, the `*Needs:*` line, the ownership sentence and the supplier contract): the second to merge renumbers its addition and its citations. The description already settles the order (once this part merges and `main` is merged into #3027, #3027 no longer carries these files), so nothing is asked here.

## Previous findings

- The review of `907b156` had no finding. Its format note N01 is written again above; the description still carries the sentence that settles it.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.0a Radford's theorem (the statement the description's Anabelian bullet describes) | 𝔄 = {a<b}, degrees 1, 2, 3; 𝔄 = {a} in characteristic 2 | Lyndon words: a, b; ab; aab, abb. Polynomial monomials: 2, 3+1 = 4 = 2², 4+2+2 = 8 = 2³. Char 2: `a⧢a = 2aa = 0` | holds; characteristic zero needed | none |
| Title and opening count | sections per roadmap against the diff with `main` | 5 + 3 + 2 + 9×1 = 19 in 12 roadmaps; 3 more with citations only; 15 folders, 17 files, 2 `Suggested.lean` | as the title says | none |
| "unchanged from #3027, except in thirteen roadmaps" | each of the 15 READMEs against #3027's head | differing: 14 (the 13 named, and KatoEulerSystems by `main`'s lines only, which the "four READMEs" sentence covers); ArithmeticGaloisDuality identical | as the description says | none |

The rows of the previous review for untouched statements stand as in that review, of `907b156`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.0a (unchanged; re-resolved) | CombinatoricsOfWords §2.1 | yes, on `main` (README lines 148–150) | yes: `IsLyndon w`, nonempty and smaller than every proper nonempty suffix | `main` has not changed either folder since the merge base |

- The description against the head, this roadmap: §2.0a with CombinatoricsOfWords §2.1 and Hoffman's Theorem 2.2; the (H22)/(H20)/(H25) sentence of §0.31; Kim 2005 pp. 4–7 and 9; Balakrishnan–Dogra II §§3.2–3.3; Stacks Tag 0F1P in §7.3. All present at the head (README lines 2719–2730, 4486–4503, 8680, 8988, 9089–9092).
- The description against the head, the other folders: every difference from #3027 in the 15 READMEs and the two `Suggested.lean` files was read against the paragraph that lists them; each is described, and the four READMEs said to carry `main`'s changes do (IntegralIwasawaTheory §§4.6 and 12.7, KatoEulerSystems 4.10, PadicFamilies §5.15, DeformationAndDerivedPatchingAlgebra §§4.8–4.9).
- Changes outside the pull request's own folders: none. The head merges with `main` without conflict.
- Record: the head has the same layers as the merge base; no heading or id removed; four headings added.
- Automatic checks: all passed. Dependency check: `depcheck: 40 roadmaps, 154 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 61; the file is unchanged, so its three signatures stand.
- Seeded sample: no sampled target lies in changed text (the folder did not change); none was re-read.

Overlap check: read InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology, PadicHodgeTheory; nothing shared with the changed text. Lyndon words: owner CombinatoricsOfWords (on `main`), cited here. #5417 merges cleanly; #3027 adds the same §2.0a (N01).

Source independence: changed passages only; the folder did not change since `907b156`, so no passage was compared in this round (the previous review compared 6 passages with 4 sources, none shared). Largest share kim2005, 136 of 522 reference citations. Contents not compared (no layer added, removed or reordered).

Research link: Layer 0's nonabelian cohomology and Layer 2's shuffle coordinates carry Kim's Chabauty–Kim method (Kim 2005, 2009) and quadratic Chabauty (Balakrishnan–Dogra 2021; Balakrishnan–Dogra–Müller–Tuitman–Vonk 2019); Radford's theorem (1979) gives polynomial coordinates. Rests on the README summary and kim2005 §1.

Scope: mainstream mathematics — Tamagawa, Compositio Math. 109 (1997); Kim, Publ. RIMS 45 (2009); Balakrishnan–Dogra–Müller–Tuitman–Vonk, Annals of Math. 189 (2019), each read from the article's own first page; Mochizuki, Invent. Math. 138 (1999) and Kim, Invent. Math. 161 (2005) as the README gives them (author copy and arXiv read). No cited work is the pull request author's.

## Not verifiable

- Radford, *A natural ring basis for the shuffle algebra*, J. Algebra 58 (1979): recorded as uncertified, not read. §2.0a gives no locator in it; the previous review checked the statement against Hoffman's Theorem 2.2.

## Source issues

- none

## For the human reviewers

- none
