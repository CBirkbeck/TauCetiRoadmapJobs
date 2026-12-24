# Review of HigherHidaAndColemanTheory (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 74 lines changed in the folder since `1fc077c`. All of them come from merging `main` (`PROGRESS.md`, `STATUS.md` and the `core = true` line of `metadata.toml`); `README.md` and `Suggested.lean` are as the previous review read them. The pull request's own change in this folder is still the citation of AdicCoefficientsAndComparisons §§L2.3, L2.7, L2.8 in the *Needs:* line of §2.2 and in the Layer 2 Dependencies, and those three sections stand at this head with the statements §2.2 uses. There are no findings; one small correction (the ten supplier gaps inherited from `main`) and one format note, both on untouched text and neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, Exact supplier contracts and the *Needs:* lines that cite them: ten supplier gaps from `main` are still stated as contracts on other roadmaps

The README on `main` asks its suppliers for ten statements that none of them makes: `gap:solid-localization-kernel` and `gap:discrete-adic-solid-comparison` (SolidAnalyticRings), `gap:coherent-correspondences` and `gap:abelian-subcanonical-vanishing` (AutomorphicBundlesPartII), `gap:siegel-ordinary-igusa` and `gap:klingen-height-one-igusa` (HodgeTateAndCanonicalSubgroups), `gap:abelian-affinoid-basis` (PerfectoidShimuraVarieties), `gap:projective-banach-cohomology` (AdicSpacesPartIII), `gap:banach-support-duality` (AdicSpacesPartIV) and `gap:klingen-lci-model` (ShimuraCompactifications). The targets that cite them rest on statements no roadmap makes. This pull request did not add them: the changed Layer 2 Dependencies line (line 273) carries three of them over unchanged. In a separate pull request, state each one in its supplier as a new section at the end of the layer the contract names and cite that section, or state it here when it is special to this roadmap.

## N01 — Untouched text: `README.md`, "From TauCetiRoadmap.AdicCoefficientsAndComparisons" (lines 1495–1497) names the three sections by slug only

§2.2 and the Layer 2 Dependencies cite §§L2.3, L2.7, L2.8, while the supplier contract lists `L2/strict-from-dense`, `L2/cartier-boundary-cofinal` and `L2/vector-bundle-extension-cofinal`. Both forms resolve, since each supplier heading carries its id and its slug; writing the id before each slug in the contract would let a reader match it to the *Needs:* line without opening the supplier.

## Previous findings

- none: the previous report (of `1fc077c`) had no finding. Its small correction and its format note concern text this pull request did not write; that text is unchanged, and they stand as C01 and N01 above.

## Verified sound

| Statement | Instances tried | Values computed (one side / other side) | Result | Change |
| --- | --- | --- | --- | --- |
| §2.2 route, strictness of blow-up maps ← AdicCoefficientsAndComparisons §L2.3 (cited by the changed *Needs:* line) | Y=𝔸¹_𝔽₂ ⊂ ℙ¹; Ȳ′=ℙ¹ ⊔ Spec 𝔽₂, extra point ↦ 0 | dense source Ȳ′=ℙ¹: g⁻¹(Y)=Y, strict. Non-dense Ȳ′: g⁻¹(Y)=𝔸¹ ⊔ pt ≠ Y, not strict; L2.3 assumes density | agrees | none |
| Hypotheses of §2.2(3),(4) against §§L2.7, L2.8 at this head | S=Spec ℤ/p^s, s=1, 2 | §2.2: noetherian affine S, no reducedness. L2.7, L2.8: noetherian affine S, f separated of finite type; L2.8 rank locally constant | covered | none |
| Supplier text under the cited ids, `1fc077c` against this head | L2.3, L2.7, L2.8 | statement paragraphs changed: 0; lines added between the sections by the supplier's own repairs do not enter the three statements | same sections | none |

The rows of the previous report for untouched statements stand as in the previous review, of `1fc077c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | AdicCoefficientsAndComparisons §L2.3 | this head, heading "L2.3 Strictness from a dense source" | yes: a map of compactifications with topologically dense source is strict, also over non-reduced schemes | strictness of each blow-up |
| §2.2 | AdicCoefficientsAndComparisons §L2.7 | this head, heading "L2.7 Compactifications with Cartier boundary" | yes: initial subcategory with strict refinements, noetherian affine S | route of (3) |
| §2.2 | AdicCoefficientsAndComparisons §L2.8 | this head, heading "L2.8 Compactifications to which a vector bundle extends" | yes: initial subcategory with strict refinements, locally constant rank | used in (4) |
| §2.2 | AutomorphicBundlesPartII §3.1 | `main` and this head (folder not changed by this pull request), "3.1 Cohomological correspondences" | yes | citation unchanged |
| §2.2 | AutomorphicBundlesPartII §3.10 | `main` and this head, "3.10 Contracted support filtrations" | yes | citation unchanged |

- Change since `1fc077c`: `README.md` 0 lines, `Suggested.lean` 0 lines; `PROGRESS.md` +34, `STATUS.md` +22/−17, `metadata.toml` +1 (`core = true`), all brought in by the merge of `main`. Against the merge base the folder differs in 4 lines of `README.md` only.
- Seeded sample: none of the fifteen targets lies in changed or affected text; none was reopened. No source locator lies in a changed passage.
- Cross-roadmap citations of the changed lines: the three changed ones and AutomorphicBundlesPartII §§3.1, 3.10 opened at this head (table above).
- Library declarations: none added or changed; `Suggested.lean` has one import and no declaration, so there is no `#check` comparison and no one-tactic probe.
- Automatic checks on this head: every text check passed. Dependency check: `depcheck: 118 roadmaps, 547 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: no error, no warning.
- Record: 9 layers at the merge base, 0 removed, 0 retitled, 0 headings changed. `metadata.toml` reads `topic = "math.NT"`, `core = true`, as on `main`.
- Pull request text: "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file" — counted 91, 15 and the one record file. This folder falls under "In the other changed READMEs only citations change", which the 4-line diff bears out; the description names the other open pull request that changes this folder and states that no order is fixed.
- Filed text: none found.

Overlap check: read PadicFamiliesPartII, AutomorphicBundlesPartII, OverconvergentAutomorphicForms; nothing shared. The compactification refinements are owned by AdicCoefficientsAndComparisons §§L2.3, L2.7, L2.8 and cited here.

Source independence: changed passages only: 2 passages compared with 1 source (BP-Hida §2.1, p. 7), none shared, both being lists of section citations; largest share BP-Coleman among the README's locators; contents not compared, since no layer is added, removed or reordered.

Research link: the headline targets are the main theorems of Boxer–Pilloni on higher Hida theory for Siegel modular forms (2026) and higher Coleman theory (2021), with Pilloni's singular-weight results (2020); the changed §2.2 is the compactification input of BP-Hida §2.1. Rests on the README's Summary and References and on BP-Hida p. 7.

Scope: mainstream mathematics — number theory. Boxer–Pilloni, Épijournal Géom. Algébrique 6 (2022), art. 16 (venue read on the article's first page); Boxer–Pilloni, Invent. Math. 244 (2026) and Pilloni, Duke Math. J. 169 (2020), venues as the README gives them with DOIs, the author copies read carrying none; Higher Coleman theory is a preprint beside these. No cited author is the pull request's author.

## Not verifiable

- The fingerprint report for this head could not be made, so the kinds that the pull request's record under `goals/fingerprint-changes/` gives for this roadmap's units were not checked.
- Humphreys-BGG (cited in §6.5) is recorded as uncertified and was not read; it lies outside the change.
- The journal venues of BP-Hida and Pilloni-Singular were not read on the publishers' pages; the author copies in hand print no venue.
- Ownership against open pull requests was checked through the overlap report and the checked-out heads, not against every open head.

## Source issues

- none

## For the human reviewers

- none
