# Review of AutomorphicGaloisRepresentationsPartII (pull request #3925 at 4fe18be)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 684 changed lines since `46866d3`. The checks covered every rewritten heading and dependency line against the README at the merge base, the nine rewritten citations of other roadmaps' layers, the seeded sample (§AG2.6.23 and §AG2.6.24) against AHTW, Hevesi and ACC+, and the other open pull requests that edit this README. The 144 ids are unique and consecutive in each layer, no title changed, every `§AG2.k.m` cited is a heading, each names the section its old short name meant, and the section-level graph has no cycle. There is no finding. There are five small corrections, one of them new: #4172 moves five of these sections to other layers and adds one, so the ids given here depend on which of the two merges first, and the description states no order. There are two format notes on untouched text, and two scope facts for the humans.

## C01 — #4172 moves five of these sections to other layers, so the ids assigned here depend on the merge order, which the description does not state

The ids number each section by its place in its layer. #4172 ("Order sections whose stated needs formed a cycle"), and the five pull requests whose heads carry the same README (#4186, #4189, #4349, #4355, #4396), move five sections of this roadmap to another layer and add one:

- §AG2.P.6 (`GSp₄` construction) moves to Layer AG2.6.
- §AG2.2.4 (Caraiani–Scholze discrete normalization) moves to Layer AG2.3.
- §AG2.3.14 (common realization field) moves to Layer AG2.6.
- §AG2.6.2 (geometric comparison) moves to Layer AG2.1a.
- §AG2.6.4 (Hodge comparison by descent) moves to Layer AG2.3.
- A new section, "Algebraic-character tensor of compatible data", is added to Layer AG2.0.

The two heads conflict in this README. If this pull request merges first, the ids are fixed on main and #4172 must either leave a section in a layer its id does not name (§AG2.P.6 inside Layer AG2.6) or renumber. If #4172 merges first, the ids here are recomputed: with §AG2.6.2 and §AG2.6.4 gone from Layer AG2.6, every `AG2.6.k` with `k≥3` changes.

Rebasing this pull request on #4172 and rerunning the script costs least, since nothing cites a dotted id yet. The description's "Depends on: none" would then name #4172; if the other order is intended, a sentence saying so and how the moved sections keep their ids would serve.

## C02 — The rewritten dependency line of §AG2.6.2 still omits §AG2.2.1, whose transfer datum its statement uses

The purpose of the change is that a roadmap can import one section with exactly what it needs, and whoever imports §AG2.6.2 alone does not get the packet and coefficient it is stated with. The statement (line 1969) takes "the `ST/END` transfer datum selected for `σ=π^∨` and `ξ_σ` of AG2.2, including its `GL₁/norm` corrections". That is the recipe of §AG2.2.1 (line 1056), whose degrees `k−1−a_{σ,τ,k} = a_{π,τ,m+1−k}+k−1` produce the multiset `HT_τ={a_{π,τ,i}+n−i}` that §AG2.6.2 asserts: for `m=2`, `a_π=(1,0)` both give `{2,0}`.

The new line (1975) lists §§AG2.1a.1–AG2.1a.4, §AG2.0.6 and §AG2.P.2, and their transitive needs contain no `AG2.2` section. The omission was already in the base line, but this pull request rewrote that line from its text. Adding `§AG2.2.1 (Shin-regular geometric existence)` creates no cycle at this head: §AG2.2.1 needs only §§AG2.0.10, AG2.0.11 and AG2.1b.6. (Under #4172 the section sits in Layer AG2.1a, where this edge points to a later layer; that is a point for the rebase of C01.)

## C03 — §AG2.1b.1 cites `SmoothRepresentationsOfLocalGroups SR.0 / derived-extension`, which names no section

This line (965) is one the pull request rewrites, and the description lists the pointer as left for the author. SmoothRepresentationsOfLocalGroups on main has no label `derived-extension`, and its Layer SR.0 is the basic smooth category. The smooth derived Ext that §AG2.1b.1's Mantovan functor uses is defined in §SR.0d.1, under the label *derived-smooth-category*. Would `SmoothRepresentationsOfLocalGroups §SR.0d.1 (derived category of smooth representations and its Ext)` serve?

## C04 — The description says two whole-layer needs were narrowed to sections; six places were, and one adds a section

"Two needs of a whole layer whose text says which sections are meant name those sections (AG2.6.2, AG2.6.24)." Four `Dependencies` subsections are narrowed in the same way:

- Layer AG2.1a: "the coefficient dictionary of AG2.0" becomes §AG2.0.11.
- Layer AG2.2: "the unrestricted constituents constructed in AG2.3" becomes §AG2.3.1.
- Layer AG2.3: "the particular AG2.6 Hodge comparison" becomes "§AG2.6.5 and, through it, … §AG2.6.4". This names a section the old sentence did not.
- Layer AG2.6: "the quantitative and bounded targets stated in this layer" becomes §§AG2.6.20–AG2.6.22 and §AG2.6.24.

Each narrowing is right (§AG2.3.14 needs §AG2.6.5, which needs §AG2.6.4). The sentence would be correct as "Six layer references whose text says which sections are meant now name those sections: the needs of AG2.6.2 and AG2.6.24, and the Dependencies of Layers AG2.1a, AG2.2, AG2.3 (which now also names §AG2.6.5) and AG2.6".

## C05 — Untouched text: in the sources of §AG2.6.23 (line 2869), "Lemma 5.4.12 and the following paragraph, p.97" should be pp.97–98

In the AHTW v1 PDF, Lemma 5.4.12 begins on p.97; its proof runs onto p.98, and the paragraph after it, which assembles the corollary from Shin base change and ACC+ Theorem 2.3.3, is on p.98. The line is untouched by this pull request and belongs to a separate one.

## N01 — Untouched text: after "Throughout this target," the next word is lowercased even when it is a name

Lines 963 ("mantovan’s"), 1064 ("shin"), 1375 and 1900 ("cH"), 1469 and 1479 ("hLTT") and 1973 ("aG2.1a") should read Mantovan’s, Shin, CH, HLTT and AG2.1a.

## N02 — Untouched text: "LanglandsParameterStacks LP1.7–LP1.8 and LP4.1–LP4.3" (lines 2393, 2396, 2463, 4029–4030) uses a prefix that roadmap's headings do not carry

On main they are §§1.7–1.8 and 4.1–4.3. Writing `LanglandsParameterStacks §§1.7–1.8 and 4.1–4.3` would let the citation resolve.

<details><summary>What was checked</summary>

- The previous review had no findings, so there was none to re-check. The head is the one it read; its four small corrections and two format notes stand unrepaired and are repeated above (C02–C05, N01, N02). C01 is new: the conflicting pull requests were opened since.
- Automatic checks on this head all pass. The dependency check reports no upward or cyclic supplier. `Suggested.lean` is unchanged and elaborates with `sorry` as its only warning.
- Nothing outside the roadmap folder changed.
- Not verifiable: the printed pages of ACC+ (pp.935–938); only the arXiv version, with its own pagination, was read.

</details>

## Verified sound

| Statement (head line) | Instance tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §AG2.6.24 inequality on `b⁺` (2879, Check 2922) | `F⁺=ℚ(√5)`, `F=ℚ(√5,i)`, `p=29` | `11²=121≡5`, `12²=144≡−1 (mod 29)`; F⁺ has 2 degree-1 places; sum over `S_p(F⁺)−{a⁺,b⁺}` is `0`; `0>1` fails; with F's 4 places `2>1` | Check right; AHTW (5.2.3) sums over places of F⁺ (AHTW line 2989) |
| §AG2.6.24 condition on `S` (2880–2886, Check 2917) | printed AHTW 5.2.8(1) against ACC+ 2.3.5, 2.3.7 | AHTW `S_l(F)∩S≠∅` (line 2987); ACC+ "S contains no `l`-adic places" (lines 1677, 1717); `Frob_l`=complex conjugation: `l` inert in every imaginary quadratic subfield | printed condition unsatisfiable for finite `S`; README's is ACC+'s |
| §AG2.6.24 constants (2892–2895) | AHTW Lemma 5.2.7 and proof of 5.2.9 | source: `N₁` depends on `n,F`; `N₂` on `n,F,a,λ,L`; `(T_n² p^{N₂} J_m)^{N₁}=0` (lines 2953–2959, 3034) | agrees |
| §AG2.6.24 locators (2910) | AHTW v1 page markers | 5.2.6 p.74; 5.2.7 p.75; 5.2.8 p.76; 5.2.9 p.77; 5.2.10 p.78; 5.4.18 p.104 (line 4134), proof ends p.107 | pp.74–78, pp.104–107 right |
| §AG2.6.23 (b) weights (2824–2834) | `n=2`, `λ_τ=λ_{τc}=(0,−1)` | `ρ̃`: `{−λ_{τc,2}+3, −λ_{τc,1}+2, λ_{τ,1}+1, λ_{τ,2}}={4,2,1,−1}`; `ρ₁`: `{1,−1}`; AHTW 5.4.13(2)–(3), lines 3926–3943 | strict; agrees with the source |
| §AG2.6.23 (a) flag and slopes (2812–2822, Check 2852) | `GL₂`, Borel, `j=1` | Hevesi 4.27: weight `λ_{n+1−1}+0=λ_{τ,2}`; 4.28: slope sum over `i=1` of `λ_{n+1−i}+i−1=λ_{τ,2}`; twist `|·|^{−(n₁+…+n_{j−1})}` (lines 3168–3200) | sub-character weight `λ_{τ,2}`, as the Check says |
| §AG2.6.23 (a) generality (2810–2813) | Hevesi 4.27 against Remark 4.29 | 4.27: cuspidal RACSDC (line 3168); 4.29: isobaric sums, pre-unitary at `v`, with LGC at `v` (line 3350) | README's wider class is supported |
| §AG2.6.23 locators (2867–2870) | Hevesi arXiv v2 (folio = PDF page), AHTW | Hevesi 4.25 p.67; 4.27 p.69, proof p.71; 4.28 pp.69–70; 4.29 p.72; AHTW 5.4.12 p.97, next paragraph p.98; 5.4.13 pp.98–99 | right except C05 |
| §AG2.6.2 needs (C02; 1969, 1975) | §AG2.2.1 recipe, `m=2`, `a_π=(1,0)` | `a_σ=(0,−1)`; degrees `k−1−a_{σ,k}={0,2}`; §AG2.0.6 `{a_i+n−i}={2,0}`; closure of §AG2.6.2's needs has no `AG2.2` section | the HT formula rests on §AG2.2.1; the edge is missing |
| Layer AG2.3 Dependencies → §§AG2.6.5, AG2.6.4 (1387) | computed edges | §AG2.3.14 → {0.9, 3.1, 6.5, P.2}; §AG2.6.5 → {0.6, 6.4, P.2}; closure of §AG2.6.4 excludes §AG2.3.14 | "through it" is true; no cycle |
| §AG2.6.24 needs → §§AG2.3.8, AG2.3.9 (2936) | titles in Layer AG2.3 | 3.8 S-general extension family; 3.9 effective patching for base changes; statement uses a cyclic CM base change and patching | narrowing keeps the meaning |
| Whole internal graph | 144 sections, 143 Needs paragraphs (§AG2.6.8 has none) | 533 dotted-id occurrences, 0 unresolved; 4 bare layer needs (6.25→AG2.4, 6.40 and 6.42→AG2.2, 7.15→AG2.5) expanded; strongly connected components of size > 1: none | no cycle |
| 375 short-name rewrites | head with ids folded back to `AG2.k: name`, diffed against the base | 157 distinct (id, gloss) pairs, each gloss read against its heading; ambiguous ones read in context ("solvable-index induction" → 3.12, "monodromy order" → 5.5, "decomposed genericity" → 7.7) | all name the intended section |
| Nine external layer citations | headings on main | GlobalNumberFields Layers 9, 10 (lines 508, 531); ClassFieldTheory Layer 11 (1406); SemisimpleAlgebras Layer 2 (212): each title equals the new gloss | all resolve |
| §AG2.1b.1 supplier (C03; 965) | SmoothRepresentationsOfLocalGroups on main | Layer SR.0 line 179; SR.0d.1 line 1273, label *derived-smooth-category* line 1288; no `derived-extension` | pointer names no section |
| Ids against #4172 (C01) | layer of each heading, base against #4172's head | 5 headings change layer (P.6→6, 2.4→3, 3.14→6, 6.2→1a, 6.4→3), 1 added in AG2.0; #4186, #4189, #4349, #4355, #4396 carry the identical README | ids depend on the merge order |
| Headline `infinitelyManyDecomposedGenericPrimes` (unchanged) | `F=ℚ`, `k=𝔽₃`, `r` trivial, `n=2` | `p=2`: ratio `1≠2` in `𝔽̄₃`, a witness; `p=7≡1`: ratio `1=p`, not one | agrees with the Checks of §AG2.7.7 |
| Headline `hlttFactorSeparation` (unchanged) | `n=1`, `G=ℤ`, `μ(1)=2`, `α=β=1`, `R m=diag(1,2^{mg})` | charpoly `(X−1)(X−2^{mg})` meets the hypothesis; `r₁=r₂=1` give `X−1` each | consistent |

- Source locators checked against the text: 16 (AHTW 5.2.6, 5.2.7, 5.2.8, 5.2.9, 5.2.10, 5.4.12, 5.4.13, 5.4.18; Hevesi 4.25, 4.27 and its proof, 4.28, 4.29; ACC+ 2.3.3, 2.3.5, 2.3.7 and the remark after 2.3.5, by number and statement in arXiv v2).
- Cross-roadmap citations resolved: 10 in changed lines (GlobalNumberFields Layers 9–10; ClassFieldTheory Layer 11; SemisimpleAlgebras Layer 2; SmoothRepresentationsOfLocalGroups SR.0/SR.0d.1; LanglandsParameterStacks §§1.7–1.8, 4.1–4.3; EndoscopicTransferAndUnitaryTraceComparison §§6.24–6.29 and 13.1–13.4, unchanged).
- Citations into this roadmap: 46 READMEs on main name it; none there or at an open head uses a dotted `AG2.k.m` id or a heading anchor of this README. They cite by layer id and title, both unchanged. The record keeps all 10 layers and all 144 items under their titles.
- Every changed line is a heading (144), a line of a `*Needs:*` paragraph or `Dependencies` subsection, the sentence of "How to read the build" or the four ids of "Scope and ownership". With ids folded back, the residual differences are the nine external forms, the four bare layer ids, twelve bare short names given ids, the six narrowings of C04 and re-wrapped lines. §§AG2.6.13–AG2.6.16 need only each other, as the scope paragraph says.
- Automatic checks: all pass on this head. The dependency check with `--movable` prints `depcheck: 51 roadmaps, 286 edges, 0 problem(s)`: no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/Suggested.lean` gives `sorry` warnings at lines 42 and 89 and nothing else. The file is unchanged since the merge base; the elaborated types of its 3 declarations were compared with the README statements and no binder is lost. The one-tactic probe was not rerun on the unchanged file.
- Library declarations opened: none needed (no Lean declaration changed).
- Overlap check: read PotentialAutomorphyInfrastructure, ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration, PotentialAutomorphyInfrastructurePartII (main) and this roadmap's README at the head of #4172 (shared by #4186, #4189, #4349, #4355, #4396); nothing shared. The roadmaps on main cite this roadmap's layers as owner, the change adds no object, and the open heads change this roadmap itself (C01).

Source independence: changed passages only. 4 passages compared (the "How to read" sentence, the "Scope" sentence with its four ids, and the statements of §AG2.6.23 and §AG2.6.24 cited by changed lines) with 3 sources (AHTW, Hevesi, ACC+), none shared beyond formulas and standard names; largest share ACC+, 28 of 151 source parentheticals; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap constructs the Galois representations of regular algebraic cuspidal `GL_n` representations over CM and totally real fields and their local–global compatibility: Harris–Lan–Taylor–Thorne, Chenevier–Harris, Shin, Caraiani, Varma, ACC+ (2023), AHTW (2026). PotentialAutomorphyInfrastructure and ModularityAndLanglandsExtensions consume it. Rests on the README's summary and bibliography and on AHTW §5.2.

## Not verifiable

- ACC+ printed pages 935–938 (journal pagination): arXiv:1812.09999v2 was read for the theorem numbers and statements only.

## Source issues

- **Misprint** in AHTW at Proposition 5.2.8, hypothesis (1), PDF page 76: the source asks that, for `v∉S` above `l`, `l` be unramified in F and S contain an `l`-adic place, or `l` split in an imaginary quadratic subfield; it should be that S contains no `l`-adic place, as in ACC+ Theorems 2.3.5 and 2.3.7; affects a stated result.
- **Misprint** in AHTW at Theorem 5.4.13, first hypothesis, PDF page 98: the same condition, with the same correction; affects a stated result.
- **Misprint** in AHTW at Lemma 5.4.18, first hypothesis, PDF page 104: the same condition, with the same correction; affects a stated result.

## For the human reviewers

- **Scope.** The comparisons at the coefficient prime in Layer AG2.6 rest on AHTW, arXiv:2607.11763v1 (July 2026), which the README calls an unrefereed preprint (`README.md` line 35 and its bibliography); 16 source parentheticals cite it.
- **Scope.** AutomorphicGaloisRepresentations, the GL₂/Hilbert roadmap this one is Part II of, is on main and cites this roadmap's Layer AG2.P as a supplier (its README lines 222, 1030, 1128); this roadmap never names it.
