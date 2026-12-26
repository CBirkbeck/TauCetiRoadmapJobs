# Review of CategoricalOperatorAlgebras (pull request #8038 at fde8722)
**Verdict:** accepted

**Summary.** An incremental re-review at the head the previous review read: the folder has not changed, and this round reads the pull request's title and description against it. The description now states the conflict with the open change that adds "CA2d. Automatic unitarity of braidings", which settles the previous small correction, and every sentence of it that bears on this folder agrees with the head. No finding. There are two small corrections (one on the title, one in untouched text) and two format notes (one in untouched text), none blocking; nothing is left for a human to decide.

## C01 — The title names PivotalSpherical alone, and the pull request also adds a section to CategoricalOperatorAlgebras

The title reads "add the twist formula for indicators and generated subcategories to PivotalSpherical". The change also adds `### CA2e. Unitary structure on generated subcategories` to `TauCetiRoadmap/CategoricalOperatorAlgebras/README.md` (50 lines added, with a sentence in the Examples of CA2 and one in the PivotalSpherical supplier entry), as the description's first sentence and third bullet say. A reader of the list of pull requests does not learn that this roadmap is revised. A title that would be right: "add the twist formula for indicators and generated subcategories to PivotalSpherical, and their unitary structure to CategoricalOperatorAlgebras".

## C02 — Untouched text: the module docstring of `Suggested.lean` says Tau Ceti has no dagger category or C*-category, and CA2e cites both from the pin

`TauCetiRoadmap/CategoricalOperatorAlgebras/Suggested.lean`, lines 17–18, says that neither library "has a dagger category, C*-category or W*-category". The pinned Tau Ceti has `TauCeti.DaggerMonoidalCategory` and `TauCeti.DaggerTensorFunctor` and a C*-category with its full subcategories, and the needs line of CA2e lists five such declarations. The W* part of the sentence is still right and no headline becomes statable. A separate pull request could restrict the sentence to W*-categories and to what each headline still lacks.

## N01 — Untouched text: three citations of OperatorKTheory use a label its headings do not carry

`TauCetiRoadmap/CategoricalOperatorAlgebras/README.md` cites "OperatorKTheory K2.3" at lines 1242, 1243 and 1318. That roadmap has the layer `K2` and the section `### 2.3`, so `OperatorKTheory §2.3` is the form its headings carry. For a separate pull request.

## N02 — The Dependencies paragraph of CA2 does not name what CA2e adds

The paragraph (lines 674–685) covers §9.2 through "PivotalSpherical Layers 0–6 and 9" but not the five Tau Ceti declarations of CA2e's needs line. A clause "and, for CA2e, the C*-category and dagger monoidal declarations of its needs line" would complete it.

## Previous findings

- The previous report (of `fde8722`) had no finding (no R-numbered remark). Its other remarks:
- C01 (description silent on the open change adding CA2d to this folder) — repaired: "That pull request also adds a section CA2d (automatic unitarity of braidings) to CategoricalOperatorAlgebras after CA2b, where this one adds CA2e, so the two conflict in that README".
- C02 (docstring of `Suggested.lean`) — not repaired, untouched text: C02 here.
- N01 (OperatorKTheory K2.3) — not repaired, untouched text: N01 here.
- N02 (Dependencies of CA2) — not repaired: N02 here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| CA2e (the statement the description's third bullet cites): ⟨X⟩ is unitary fusion iff finitely many simple classes occur in words in X, X∨; then tensor powers of X contain them | `Hilb(ℤ/4)`, X=δ_2; `Hilb(ℤ)`, X=δ_1 | ℤ/4: δ_2∨=δ_2, words give δ_0, δ_2: 2 simples, dimension 1, both in powers δ_2, δ_2². ℤ: words give all δ_n, infinitely many; powers give n≥1 only, δ_(−1) absent | sound; agrees with the description's "`Vec_ℤ` shows that the finiteness hypothesis is needed" | none |
| Description: "numbered CA2e" because another open change adds CA2c and CA2d; a third adds a CA2d after CA2b | headings of the layer CA2 at the three open heads and at this head | this head: CA2a, CA2b, CA2e; one open head: CA2a, CA2b, CA2c, CA2d; another: CA2a, CA2b, CA2d (automatic unitarity of braidings); a third adds no CA2 section | true | none |
| Description: "No existing statement changes" (this folder) | the 3 deleted lines of the folder's change against the merge base | 1 in the Examples paragraph of CA2 (a sentence appended), 2 in the PivotalSpherical supplier entry (a sentence on §9.2 inserted, text reflowed); no statement line touched | true | none |

The rows for the untouched statements stand as in the previous review, of `fde8722`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CA2e | PivotalSpherical §9.2 | yes, at this head (added by this pull request, `### 9.2 The fusion subcategory generated by an object`) | yes: ⟨X⟩, its simples, duals from tensor powers, restricted pivotal structure, functoriality for fully faithful `k`-linear monoidal functors | unchanged since the previous review |

- Change since `fde8722`: none in the folder (0 lines); no file changed outside the pull request's two folders and its two record files. No layer, item or id removed or renamed against the merge base (one heading added, no Lean declaration changed).
- Pull request text: title and description read against the head. First sentence (three sections, two roadmaps), the bullets on PivotalSpherical 9.2 and CA2e, the two bullets on the open pull requests and "No existing statement changes" agree with the head; the one remark is C01. No section is removed or renumbered and no supplier is added or dropped (PivotalSpherical was a supplier at the merge base).
- Sources: no changed passage, so no locator to check; the seeded sample named no target.
- Cross-roadmap citations: 1 resolved (table); the three "OperatorKTheory K2.3" citations are N01.
- Checks, run again at this head: `depcheck: 156 roadmaps, 824 edges, 0 problem(s)`; `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`. The automatic checks all passed. `lake env lean` on `Suggested.lean` exits 0 with no output; the file declares nothing, so there is no statement to probe.
- Fingerprints: one unit of this folder, CA2, changes fingerprint (`ea4c1f693910` → `0d8b4ed75606`); the pull request's record gives that transition the kind `strengthened`, which is right (a section was added), and the check on the merge counts it so (1 strengthened, 0 unclassified, 0 problems). `metadata.toml`: `core = true`, math.OA.
- Filed text: none found.

Overlap check: read Subfactors, PivotalSpherical, QuantumGroups; nothing shared: PivotalSpherical §9.2 owns ⟨X⟩ and is cited; nothing changed since `fde8722`.

Source independence: changed passages only. The folder has no changed passage since `fde8722`, so 0 passages were compared with 0 sources and no source has a share; no layer was added, removed or reordered, so the arrangement was not compared.

Research link: CA2e is the unitary form of the subcategory generated by an object. Henriques–Penneys–Tener (2023, §1) define finite depth by it, and CA10 rests on that definition. Its algebraic part is the generated fusion subcategory of Etingof–Gelaki–Nikshych–Ostrik (2015), through PivotalSpherical §9.2. This rests on the README and the sources read.

Scope: mainstream mathematics — CA2e is the unitary generated fusion subcategory: Penneys, Higher Structures 4 (2020), for unitary tensor categories (venue from the pinned Tau Ceti citation; arXiv lists none); EGNO, *Tensor Categories*, AMS (2015), for generated subcategories; Henriques–Penneys–Tener (preprint) use it. The pull request's author wrote none.

## Not verifiable

- The description's sentence that §0.2 of the roadmap "Constructive tensor endomorphism localizations" constructs the generated subcategory of a fusion category: that roadmap's text was not opened in this round; the sentence is unchanged since the previous review, and only the sentence on CA2d was checked at that head.
- The journal venues of Penneys (1808.00323) and Henriques–Penneys–Tener (2307.13822): the arXiv records list no journal reference.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
