# Review of AutomorphicGaloisRepresentationsPartII (pull request #3925 at 4fe18be)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 684 changed lines since `46866d3`. The checks covered every rewritten heading and dependency line against the README at the merge base, the nine rewritten citations of other roadmaps' layers, and the seeded sample (§AG2.6.23 and §AG2.6.24) against AHTW, Hevesi and ACC+. The 144 ids are unique and consecutive in each layer, no title changed, every `§AG2.k.m` cited is a heading, each one names the section its old short name meant, and the section-level graph has no cycle. There is no finding. There are four small corrections: §AG2.6.2's rewritten dependency line still omits the `AG2.2` datum its statement uses; a supplier pointer in §AG2.1b.1 names no section; the description undercounts the layer references narrowed to sections; and one untouched page locator is off. There are two format notes on untouched text. The humans have two scope facts to read, one of them updated since the last review.

## C01 — The rewritten dependency line of §AG2.6.2 still omits §AG2.2.1, whose transfer datum its statement uses

The purpose of the change is that a roadmap can import one section with exactly what it needs. Someone who imports §AG2.6.2 alone does not get the packet and coefficient it is stated with. The statement (line 1969) takes "the `ST/END` transfer datum selected for `σ=π^∨` and `ξ_σ` of AG2.2, including its `GL₁/norm` corrections". That is the recipe of §AG2.2.1 (line 1056), whose degrees `k−1−a_{σ,τ,k} = a_{π,τ,m+1−k}+k−1` are what produce the multiset `HT_τ={a_{π,τ,i}+n−i}` that §AG2.6.2 asserts. The new line (1975) lists §§AG2.1a.1–AG2.1a.4, §AG2.0.6 and §AG2.P.2. None of these reaches any `AG2.2` section even transitively, whereas §AG2.5.9 and §AG2.6.6, which use the same adapter, reach §AG2.2.1 through §AG2.3.1. The omission was already in the base line, but this pull request rewrote that line from its text. Adding `§AG2.2.1 (Shin-regular geometric existence)` to the line creates no cycle: §AG2.2.1 needs only §§AG2.0.10, AG2.0.11 and AG2.1b.6, and none of them depends on `AG2.6`.

## C02 — §AG2.1b.1 cites `SmoothRepresentationsOfLocalGroups SR.0 / derived-extension`, which names no section

This line (965) is one the pull request rewrites, and the description lists the pointer as left for the author. SmoothRepresentationsOfLocalGroups on main has no label `derived-extension`. Its Layer SR.0 is the basic smooth category. The smooth `Ext^n_G` that §AG2.1b.1's Mantovan functor uses ("smooth derived Ext") is defined in §SR.0d.1, under the label *derived-smooth-category*. Would `SmoothRepresentationsOfLocalGroups §SR.0d.1 (derived category of smooth representations and its Ext)` serve? That roadmap is on main and earlier in the merge order.

## C03 — The description says two whole-layer needs were narrowed to sections; six places were, and one adds a section

"Two needs of a whole layer whose text says which sections are meant name those sections (AG2.6.2, AG2.6.24)." Four `Dependencies` subsections are narrowed in the same way:

- Layer AG2.1a: "the coefficient dictionary of AG2.0" becomes §AG2.0.11.
- Layer AG2.2: "the unrestricted constituents constructed in AG2.3" becomes §AG2.3.1.
- Layer AG2.3: "the particular AG2.6 Hodge comparison" becomes "§AG2.6.5 and, through it, … §AG2.6.4". This one names a section the old sentence did not.
- Layer AG2.6: "the quantitative and bounded targets stated in this layer" becomes §§AG2.6.20–AG2.6.22 and §AG2.6.24.

Each narrowing is right: §AG2.3.14 needs §AG2.6.5, and §AG2.6.5 needs §AG2.6.4. The sentence would read correctly as "Six layer references whose text says which sections are meant now name those sections: the needs of AG2.6.2 and AG2.6.24, and the Dependencies of Layers AG2.1a, AG2.2, AG2.3 (which now also names §AG2.6.5) and AG2.6".

## C04 — Untouched text: in the sources of §AG2.6.23 (line 2869), "Lemma 5.4.12 and the following paragraph, p.97" should be pp.97–98

In the AHTW v1 PDF, Lemma 5.4.12 begins on p.97. Its proof runs onto p.98, and the paragraph after it, which assembles the corollary from Shin base change and ACC+ Theorem 2.3.3, is on p.98. The repair is "pp.97–98". The line is untouched by this pull request and belongs to a separate one.

## N01 — Untouched text: after "Throughout this target," the next word is lowercased even when it is a name

The sentences at lines 963 ("mantovan’s"), 1064 ("shin"), 1375 and 1900 ("cH"), 1469 and 1479 ("hLTT"), and 1973 ("aG2.1a") should read Mantovan’s, Shin, CH, HLTT and AG2.1a.

## N02 — Untouched text: "LanglandsParameterStacks LP1.7–LP1.8 and LP4.1–LP4.3" (lines 2393, 2396, 2463, 4029–4030) uses a prefix that roadmap's headings do not carry

On main they are §§1.7–1.8 and 4.1–4.3, and their subjects (the quotient stack of §1.8, the good-filtration layer 4) match the use. Writing `LanglandsParameterStacks §§1.7–1.8 and 4.1–4.3` would let the citation resolve.

<details><summary>What was checked</summary>

- The previous review had no findings, so there was nothing to re-check. Its two remarks on untouched text stand: one is C04, the other is N02.
- Automatic checks on this head all pass. The dependency check reports no upward or cyclic supplier. `Suggested.lean` is unchanged and elaborates with `sorry` as its only warning.
- Nothing outside the roadmap folder changed.
- Not verifiable: the printed pages of ACC+ (pp.935–938). The service did not accept the author copy the bibliography links, and the arXiv version (checked for the theorem numbers and statements) has its own pagination.

</details>

## Verified sound

| Statement (head line) | Instance tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §AG2.6.24 inequality on `b⁺` (2879, Check 2922) | `F⁺=ℚ(√5)`, `F=ℚ(√5,i)`, `p=29` | `11²≡5`, `12²≡−1 (mod 29)`; F⁺: 2 places of degree 1 above 29; sum over `S_p(F⁺)−{a⁺,b⁺}` is `0`, `0>1` fails; F's 4 places: `2>1` | Check right; AHTW (5.2.3) sums over places of F⁺ (AHTW line 2989) |
| §AG2.6.24 condition on `S` (2880–2886, Check 2917) | printed AHTW Prop. 5.2.8(1) against ACC+ Thms 2.3.5/2.3.7 | AHTW `S_l(F)∩S≠∅` (line 2987); ACC+ no `l`-adic place in S (lines 1677, 1717); `Frob_l` = complex conjugation: `l` inert in imaginary quadratics, outside S | printed version unsatisfiable; the enlargement lemma gives the ACC+ alternative at every `v∉S` |
| §AG2.6.24 locators (2910) | AHTW v1 page markers | 5.2.6 line 2920 (p.74); 5.2.7 2949 (p.75); 5.2.8 2983 (p.76); 5.2.9 3007 (p.77); 5.2.10 3073 (p.78); 5.4.18 4134 (p.104), its proof ends p.107 | pp.74–78 and pp.104–107 right |
| §AG2.6.23 (b) weights (2824–2834) | `n=2`, `λ_τ=λ_{τc}=(0,−1)` | `ρ̃`: `{−λ_{τc,2}+3, −λ_{τc,1}+2, λ_{τ,1}+1, λ_{τ,2}}={4,2,1,−1}`; `ρ₁`: `{1,−1}`; AHTW 5.4.13(2)–(3) at lines 3926–3943 | strict, and agrees with the source |
| §AG2.6.23 (a) generality (2810–2817) | Hevesi Thm 4.27 against Remark 4.29 | 4.27: cuspidal RACSDC (Hevesi line 3168); 4.29: pre-unitary isobaric sums with LGC at `v` (line 3350) | README's "isobaric sum … pre-unitary at `v`" is supported |
| §AG2.6.23 locators (2867–2870) | Hevesi arXiv v2, printed folio = PDF page | Hevesi lines 3098 (p.67), 3168 (p.69), 3290 (p.71), 3191 (pp.69–70), 3350 (p.72); AHTW 5.4.12 3856 (p.97), next paragraph p.98; 5.4.13 3902 (pp.98–99) | right except C04 |
| §AG2.6.2 needs (C01; 1969, 1975) | §AG2.2.1 recipe, `m=2`, `a_π=(1,0)` | `a_σ=(0,−1)`; degrees `k−1−a_{σ,k}={0,2}`; §AG2.0.6 `HT={a_i+n−i}={2,0}`; transitive needs of §AG2.6.2 contain no `AG2.2` section | the HT formula rests on §AG2.2.1; the edge is missing |
| Layer AG2.1a Dependencies → §AG2.0.11 (951) | §AG2.0.11 at `ξ=ν^t` | `w=−2a₀−Σa=−2t`; `j_κ(k)=k−1−0−t`; the `(m_ξ,t_ξ,ε_ξ)` recipe named in AG2.1a's preamble is §AG2.0.11's | narrowing keeps the meaning |
| Layer AG2.3 Dependencies → §§AG2.6.5, AG2.6.4 (1387) | computed edges | §AG2.3.14 → {0.9, 3.1, 6.5, P.2}; §AG2.6.5 → {0.6, 6.4, P.2}; closure of §AG2.6.4 excludes §AG2.3.14 | "through it" is true; no cycle |
| Whole internal graph | 144 sections, 143 Needs paragraphs | 385 `§AG2.k.m` citations, 0 unresolved; strongly connected components with layer references expanded: none of size > 1 | no cycle |
| 375 short-name rewrites | each gloss against the base's `AG2.k: name` in the same hunk, and against the heading | every gloss is the base's name in the same layer; ambiguous ones read (e.g. "solvable-index induction" → 3.12, induction on `P(m)`; "decomposed genericity" → 7.7) | all name the intended section |
| Nine external layer citations (525, 556, 1066, 1076, 1306, 1712) | headings on main | GlobalNumberFields Layers 9, 10 (lines 508, 531); ClassFieldTheory Layer 11 (1406); SemisimpleAlgebras Layer 2 (212): each heading's title equals the new gloss | all resolve |
| §AG2.1b.1 supplier (C02; 965) | SmoothRepresentationsOfLocalGroups on main | SR.0 = basic API; `Ext^n_G` in §SR.0d.1 *derived-smooth-category*; no `derived-extension` label | pointer names no section |
| Headline `infinitelyManyDecomposedGenericPrimes` (unchanged) | `F=ℚ`, `k=𝔽₃`, `r` trivial, `n=2` | `p=2`: 1 prime over 2 = `finrank ℚ ℚ`, ratio `1≠2` in `𝔽̄₃`, witness; `p=7`: `7≡1`, ratio `1=p`, not a witness | agrees with the README Checks of §AG2.7.7 |
| Headline `hlttFactorSeparation` (unchanged) | `n=1`, `G=ℤ` discrete, `μ(1)=2`, `α=β=1`, `R m=diag(1,2^{m g})` | charpoly `(X−1)(X−2^{mg})` meets `hpoly`; `r₁=r₂=1` give `X−1`; keeping `μ^m` in `r₂` would make it depend on `m` | consistent |

- Source locators checked against the text: 16 (AHTW 5.2.6, 5.2.7, 5.2.8, 5.2.9, 5.2.10, 5.4.12, 5.4.13, 5.4.18; Hevesi 4.25, 4.27 and its proof, 4.28, 4.29; ACC+ 2.3.3, 2.3.5, 2.3.7 and the remark after 2.3.5, by number and statement in arXiv v2).
- Cross-roadmap citations resolved: 10 in changed lines (GlobalNumberFields Layers 9–10; ClassFieldTheory Layer 11; SemisimpleAlgebras Layer 2; SmoothRepresentationsOfLocalGroups SR.0/SR.0d.1; LanglandsParameterStacks §§1.7–1.8, 4.1–4.3; EndoscopicTransferAndUnitaryTraceComparison §§6.24–6.29 and 13.1–13.4, 20 places, unchanged).
- Citations into this roadmap: none on main or in the 44 open heads checked out uses a dotted `AG2.k.m` id or a heading anchor of this README. PotentialAutomorphyInfrastructure, ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration, AutomorphicGaloisRepresentations, GaloisRepresentationsOfUnitaryEigenforms and BaseChangeAndGaloisRepresentationsForUnitaryGroups cite by layer id and title, and both are unchanged. The record keeps all 10 layers and all 144 items under their titles.
- Every changed line is a heading (144), a line of a `*Needs:*` paragraph (190), a line of a `Dependencies` subsection (5), the sentence of "How to read the build" (1) or the four ids of "Scope and ownership" (4). Apart from these, a token-level comparison finds no changed word. The four sections named in "Scope and ownership" (§§AG2.6.13–AG2.6.16) need only each other, as the paragraph says.
- Automatic checks: the full gate on this head gives every count 0 and OK. The dependency check with `--movable` gives `depcheck: 50 roadmaps, 277 edges, 0 problem(s)`: no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/Suggested.lean` gives `sorry` warnings at lines 42 and 89 and nothing else. The file is unchanged since the merge base, so the earlier `#check @name` comparison and one-tactic probe stand.
- Library declarations opened: none needed (no Lean declaration changed).
- Overlap check: read PotentialAutomorphyInfrastructure, ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration (main); GaloisRepresentationsOfUnitaryEigenforms, BaseChangeAndGaloisRepresentationsForUnitaryGroups, SelmerIwasawaCohomologyPartII, PadicFamilies (open). Nothing is shared: the first six cite this roadmap's layers as owner. PadicFamilies' Layer 2a is a general eigenvariety construction, while §AG2.3.3 takes its eigenvariety from LocallyAnalyticDistributions §§4.15–4.16 on main, so any second owner is the open roadmap's to settle. The change adds no object.

Source independence: changed passages only. 4 passages were compared (the "How to read" sentence, the "Scope" sentence with its four ids, and the statements of §AG2.6.23 and §AG2.6.24 cited by changed lines) with 3 sources (AHTW, Hevesi, ACC+); none is shared beyond formulas and standard names. The largest share is ACC+, 28 of 151 source parentheticals. No layer was added, removed or reordered, so the contents were not compared.

Research link: the roadmap constructs the Galois representations of regular algebraic cuspidal `GL_n` representations over CM and totally real fields and their local–global compatibility: Harris–Lan–Taylor–Thorne, Chenevier–Harris, Shin, Caraiani, Varma, ACC+ (2023), AHTW (2026). PotentialAutomorphyInfrastructure and ModularityAndLanglandsExtensions consume it. The line rests on the README's summary and bibliography and on AHTW §5.2.

## Not verifiable

- ACC+ printed pages 935–938 (cited as journal pagination of an author copy). The sources service refused the linked author copy, and arXiv:1812.09999v2 was read for the theorem numbers and statements only.

## Source issues

- **Misprint** in AHTW at Proposition 5.2.8, hypothesis (1), PDF page 76: the source asks that, for `v∉S` above `l`, `l` be unramified in F and S contain an `l`-adic place, or `l` split in an imaginary quadratic subfield; it should be that S contains no `l`-adic place, as in ACC+ Theorems 2.3.5 and 2.3.7; affects a stated result.
- **Misprint** in AHTW at Theorem 5.4.13, first hypothesis, PDF page 98: the same condition, with the same correction; affects a stated result.
- **Misprint** in AHTW at Lemma 5.4.18, first hypothesis, PDF page 104: the same condition, with the same correction; affects a stated result.

## For the human reviewers

- **Scope.** The comparisons at the coefficient prime in Layer AG2.6 rest on AHTW, arXiv:2607.11763v1 (July 2026), which the README calls an unrefereed preprint (`README.md` line 35 and its bibliography); 16 source parentheticals cite it.
- **Scope.** AutomorphicGaloisRepresentations, the GL₂/Hilbert roadmap this one is Part II of, is now on main. It cites this roadmap's Layer AG2.P as a supplier (its README lines 222, 1030, 1128), and this roadmap never names it.
