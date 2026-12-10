# Review of ArithmeticKTheory (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 80 lines changed since `a6f7a80` (35 of them in the README, the rest generated status files), of the new StableHomotopyKTheory §7.35 that the README now cites, and of the pull request's title and description against this head. Accepted, with no finding: the homotopy-orbit spectral sequence that §3.5 asked StableHomotopyKTheory to provide is now a section of that roadmap which states what §3.5 uses, and §6.9 of GeometryOfNumbersAndQuadraticArithmetic is named in §3.5 and in Layer 3's Dependencies. One carried format note and one question on the description's count do not block. Nothing is left for a human to decide.

## N01 — Untouched text: a section label of another roadmap is set in code font

In "From TauCetiRoadmap.EtaleCohomologyFoundations" (line 4803), `VanishingCycles.etaleTateTwists` is the label of EtaleCohomologyFoundations F.0.3, not a declaration of a Lean file or of a pinned library; in code font a reader searches for a declaration and finds none. Plain text would do.

## Questions for the author

- The title and the opening paragraph say that 60 gap declarations are closed (52 and eight more). Comparing the READMEs at the merge base with this head, 59 distinct `gap:` slugs disappear from the roadmaps that declared them, or 67 counted once per declaring roadmap (eight slugs were declared by two roadmaps). Does the 60 include ArithmeticKTheory's homotopy-orbit declaration, closed since the last head? I could not tell which way of counting the description uses, so I could not check the number.

## Previous findings

- The review of `a6f7a80` had no finding (no R-numbered remark). Its C01 (the homotopy-orbit contract asked of StableHomotopyKTheory Layer 7) is repaired: "Section 7.35 supplies, for a finite group G acting on a spectrum E … the natural strongly convergent spectral sequence", and §3.5 cites §7.35; no `gap:` token or "must provide" remains in the README. Its C02 is repaired: §3.5's first *Needs:* line and Layer 3's Dependencies now name §6.9. Its N01 is not repaired and is repeated as N01.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.5 (first *Needs:* line) | GeometryOfNumbersAndQuadraticArithmetic §6.9 | yes, "Localisation for Dedekind rings", on `main` | yes: 6.9.2 the Verdier quotient `Perf(R)→Perf(R_S)`, 6.9.3 the symmetric fibre sequence, no 2-unit assumption | the L-form follows with §6.8a's `stableLVerdierLocalization`, which §3.5 also cites |
| §3.5 (first *Needs:* line) | HermitianKTheoryOfPoincareCategories §§4.4, 7.1–7.5 and 8.1–8.2 | yes, on `main`: §4.4 "Low-degree L-groups: quadratic comparison, Witt groups and formations", §§7.1–7.4 headings and the bold label 7.5 "The Dedekind case", §§8.1–8.2 | yes: the quadratic-to-genuine comparison in degrees n ≤ 2m−3, the comparison ranges with the Dedekind case, and the classical symmetric and quadratic fibre sequences `K_hC₂ → GW_cl → L` | unchanged by this diff, on a line the diff changes; that roadmap's folder is not touched by this pull request |
| §3.5 (route and second *Needs:* line) | StableHomotopyKTheory §7.35 | yes, added by this pull request at the end of Layer 7 | yes: `H_p(G;π_q E) ⇒ π_(p+q)(E_hG)`, strongly convergent, natural; bounded below: filtration 0≤p≤n−b, edge isomorphism from coinvariants | at G=C₂, b=0 this is the former contract word for word |
| Layer 3 Dependencies | StableHomotopyKTheory §7.35 | yes | yes, as above | |
| Layer 3 Dependencies | GeometryOfNumbersAndQuadraticArithmetic §6.9 | yes | yes, as above | the other sections of the sentence stand as in the review of `a6f7a80` |
| Scope and ownership | StableHomotopyKTheory §7.35 | yes | yes: owner of the spectral sequence for finite-group actions | |
| Supplier paragraph, StableHomotopyKTheory | StableHomotopyKTheory §7.35 | yes | yes: each clause of the paragraph (coefficients the actual G-modules, p,q≥0, 0≤p≤n, π₀ coinvariants) is in §7.35 | |
| Supplier paragraph, StableHomotopyKTheory | BordismFormalGroups F6.5 | yes, "Local group actions and completion comparisons", on `main` | yes: projective BG-diagrams of spectra for finite G, homotopy orbits | |
| Supplier paragraph, StableHomotopyKTheory | GeometryOfNumbersAndQuadraticArithmetic §6.1a | yes | yes: `C2Spectrum` and `spectrumHomotopyOrbits` are "the C₂ specializations of BordismFormalGroups F6.5's" colimit | so §7.35's E_hG at G=C₂ is §3.5's orbit carrier |

| Statement | Instance | Values computed (left side / right side) | Result |
| --- | --- | --- | --- |
| §7.35 as §3.5 cites it | C₂ trivial on Hℤ | E² one row: H_n(C₂;ℤ)=ℤ, ℤ/2, 0, ℤ/2 / π_n(Hℤ∧BC₂₊)=H_n(ℝP^∞;ℤ)=ℤ, ℤ/2, 0, ℤ/2 | holds |
| same, coefficients with the action | C₂ by sign on Hℤ | complex ℤ←(−2)—ℤ←(0)—ℤ: H₀=ℤ/2, H₁=0, H₂=ℤ/2 / §7.35's Check: ℤ/2, 0, ℤ/2, 0 | holds; trivial coefficients would give ℤ in degree 0 |
| §3.5: π_q E finitely generated ⇒ π_n(E_hC₂) finitely generated, E connective | E²_(p,q), p+q=n | p=0: coinvariants of a f.g. group, f.g.; p>0: H_p(C₂;M) killed by 2 and f.g., finite; n+1 graded pieces / claim: f.g. | holds |
| same, without connectivity | E=⋁_(k≥0)Σ^(−k)Hℤ, trivial action | π₀(E_hC₂) has pieces H_k(C₂;ℤ) for k=0 and all odd k: not f.g. / §3.5 assumes E connective | hypothesis needed and present |
| Supplier paragraph: π₀(E)_(C₂)→π₀(E_hC₂) an isomorphism | E=Hℤ, sign action | (ℤ)_(C₂)=ℤ/2 / H₀(C₂;ℤ⁻)=ℤ/2 | holds |
| Description's sentence on §7.35 against the head | G=C₂, b=0 | description: finite filtration and bottom edge isomorphism "when E is bounded below" / §7.35: 0≤p≤n−b, (π_bE)_G≅π_b(E_hG) | agrees |

Rows for the untouched statements stand as in the previous review, of `a6f7a80`.

- Folder diff since `a6f7a80`: 35 lines of `README.md` (§3.5's two *Needs:* lines and its route sentence, Layer 3's Dependencies, one sentence of Scope and ownership, the StableHomotopyKTheory supplier paragraph); `STATUS.md` and `PROGRESS.md` are generated and come with the merge of `main`. No statement, Check or Lean declaration of this folder changed; the fifteen seeded targets lie in unchanged text and were not re-read.
- Cross-roadmap citations resolved at this head: 9 (the first table). StableHomotopyKTheory, GeometryOfNumbersAndQuadraticArithmetic, HermitianKTheoryOfPoincareCategories and BordismFormalGroups are on `main`; the first three are earlier in the merge order.
- The supplier addition: StableHomotopyKTheory §7.35 stands after §7.34, before Layer 7's Examples, with a *Needs:* line; the Layer 7 Dependencies, the consumers paragraph and the supplier paragraph each gain one sentence naming what §7.35 uses or who uses it. Its own review covers the rest of it.
- Source locators checked: 1 (`hermitian`, proof of Corollary 2.3.18, `hermitian` lines 2250–2258: finite generation of the Grothendieck–Witt groups from Quillen's theorem and the homotopy-orbit spectral sequence). Library declarations opened: none (the change names none).
- The pull request's text: the sentences that bear on this folder (§7.35 in the table of new units; "ArithmeticKTheory §3.5, which asked for it for connective spectra with a C₂-action, applies it there"; §3.5's injection of Witt groups) agree with the head. The quoted description is cut; what follows the cut was not read.
- Dependency check: `depcheck: 33 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Automatic checks: all passed; the only note is the bare `import Mathlib` (form, not raised). Elaboration of `TauCetiRoadmap/ArithmeticKTheory/Suggested.lean`: `declaration uses sorry` at lines 67, 73, 98, 115, nothing else. No declaration changed, so the `#check @name` comparison was not rerun.
- Overlaps: no id cited here is dropped or defined only by an open revision; no other open pull request adds a §7.35 to StableHomotopyKTheory; the open pull requests that conflict with #4811 do so in other folders. Changes outside this folder all lie in the pull request's other folders.

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger, ArithmeticKTheoryPartII (closest by vocabulary; the list by results is empty); nothing shared. The homotopy-orbit spectral sequence has the single owner StableHomotopyKTheory §7.35; the signature theorem, GeometryOfNumbersAndQuadraticArithmetic §6.12.1.

Source independence: changed passages only; 2 passages (the rewritten supplier paragraph and §3.5's route sentence) compared with 1 source (`hermitian`, proof of Corollary 2.3.18), none shared; largest share of locators the K-book, as on `main`; arrangement not compared, since no layer is added, removed or reordered.

Research link: The changed text feeds §3.5's finite generation of L- and Grothendieck–Witt groups of number rings, after Calmès–Dotto–Harpaz–Hebestreit–Land–Moi–Nardin–Nikolaus–Steimle (2020), Corollaries 2.3.16–2.3.19, beside Quillen's finite generation and Borel's (1974) ranks of K-groups of rings of integers; README overview and `hermitian` pp. 47–48.

## Not verifiable

- The part of the description after the cut of the quoted text: not read.
- The description's count of 60 closed gap declarations: no stated way of counting to check it against (see the question).
- Milnor–Husemoller (1973), §4, Theorem 4.1, and Knebusch–Scharlau (1971), Lemma 1.4, which the proof of Corollary 2.3.16 cites: not in the cited sources and not read. The README cites Calmès et al., checked in an earlier review.

## Source issues

- none

## For the human reviewers

- none
