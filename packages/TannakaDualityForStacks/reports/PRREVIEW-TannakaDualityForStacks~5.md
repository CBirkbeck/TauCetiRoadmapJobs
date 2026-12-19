# Review of TannakaDualityForStacks (pull request #7182 at 73338cf)
**Verdict:** accepted

**Summary.** Accepted: the one small correction of the previous review is repaired, the supplier contract now listing SchemeAndStackFoundations §5.7 for the Check of §0.4, and the roadmap is marked core, which is right for a roadmap in algebraic geometry. No finding and no small correction remains; the two format notes of the previous review stand unchanged and do not block. Nothing beyond the usual approval is left for a human to decide.

## N01 — §4.2 cites EnhancedDerivedSheaves §E5:abstract.3 for a lax structure that section names only as "relative adjunctions"

The section lists relative adjunctions (HA §7.3.2) among what it takes over, and does not spell out that the right adjoint of a symmetric monoidal functor is lax symmetric monoidal. Line 585 would read "(the relative adjunctions of EnhancedDerivedSheaves §E5:abstract.3)", so that a reader finds the item.

## N02 — The presentability argument of §4.1 asks for more than it needs, and its Needs line omits the algebraic spaces it uses

Line 564 lifts points along the atlas "after an étale cover", which needs étale-local sections of smooth surjections; lifting after a smooth cover is tautological (base change the atlas) and is all that QuasicoherentSheavesOnPrestacks §6.2 asks, a smooth cover being an fpqc cover. The Needs line (line 569) could also name SchemeAndStackFoundations §§1.3–1.10 and 1.19 for the algebraic spaces and the smooth atlas.

## Previous findings

- C01 — repaired: "§4.8 and §4.10 (coherent formal modules and Grothendieck's existence theorem), §5.7 (the resolution property of a scheme, for a Check of §0.4 only)" under "From SchemeAndStackFoundations".
- N01 — not repaired: "it is lax symmetric monoidal (EnhancedDerivedSheaves §E5:abstract.3)", unchanged; written again above as N01.
- N02 — not repaired: "as every point of `X` lifts along it after an étale cover", and the Needs line of §4.1 unchanged; written again above as N02.

The previous review had no finding (R) to account for.

## Verified sound

| statement | instances tried | values computed (README side / supplier or computed side) | result | change |
|---|---|---|---|---|
| Check of §0.4 that the changed contract line cites (resolution property against SchemeAndStackFoundations §5.7) | `Spec ℤ` with `⊕_ℕ ℤ`; `Spec A` with a finitely presented `M`; the empty scheme | README: every quasi-coherent sheaf a quotient of a direct sum of finite locally free ones / §5.7: every finitely presented module a quotient of one finite locally free. `⊕_ℕ ℤ` is no quotient of one `ℤ^n` (not finitely generated) but is a sum of copies of `ℤ`; `A^n ↠ M`; empty: both vacuous | the two agree on quasi-compact quasi-separated schemes, as the Check says; the contract line describes §5.7 truly | none |

The rows for the statements this change does not touch stand as in the previous review, of `ffcffb8`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, "From SchemeAndStackFoundations" (for the Check of §0.4) | SchemeAndStackFoundations §5.7 | yes, main and this head (`### 5.7 Coherent and perfect classes`) | yes | defines *Chow.HasResolutionProperty X*: every finitely presented module sheaf a quotient of a finite locally free one; used by a Check only, no target rests on it |

- Source locators checked against the text this round: none; the change adds no locator and no statement, and no target of the seeded sample falls in the changed lines.
- Supplier text opened: SchemeAndStackFoundations §5.7 at this head (the definition of the resolution property and its three Checks: `Spec A`, the empty scheme, `ℙ¹_k`), consistent with the Check of §0.4.
- Cross-roadmap citations resolved: 1 for the changed line; in addition the eleven citations of QuasicoherentSheavesOnPrestacks (§§2.3, 2.4, 2.5, 3.4, 5.3, 5.4, 6.2, 6.4, 8.1, 8.2) were resolved again against the headings of that roadmap at the head of its open pull request, all present.
- Dependency check: `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: eleven lines of the form `UNRESOLVED: TauCetiRoadmap/TannakaDualityForStacks/README.md:569: QuasicoherentSheavesOnPrestacks §2.4: no roadmap has that name` (lines 569, 599, 618, 632), and nothing else: no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Set aside, see below.
- Elaboration: `Suggested.lean`, unchanged since `042160b`, elaborates with five `sorry` warnings (lines 86, 95, 102, 123, 135) and nothing else.
- `metadata.toml`: `topic = "math.AG"`, `core = true`; the roadmap builds algebraic geometry (Tannaka duality for algebraic stacks), so the key is right.
- Changes outside the folder: only the SchemeAndStackFoundations §1.33 addition (29 added lines), unchanged since `ffcffb8`. Title and description read against this head: no sentence contradicted; "rests on SchemeAndStackFoundations Layers 0, 1 and 4" stays true of the targets, §5.7 serving a Check only, as the contract now says.

Overlap check: read QuasicoherentSheavesOnPrestacks, TannakianCategories, SchemeAndStackFoundations, StackPointsAndResidualGerbes; shared objects and owners as in the previous review, the change adding no object. The second pull request that adds a §1.33 to SchemeAndStackFoundations is named in the description, with the citations that follow a renumbering.

Source independence: changed passages only; 1 passage (the added clause of the supplier contract) compared with 0 sources, it citing none; largest share HR, 40 of the 97 locators counted in the previous reviews; arrangement not compared again, the change adding, removing and reordering no layer.

Research link: Layers 1–3 state the Tannaka duality theorems of Brandenburg–Chirvasitu 2014, Lurie 2004 and Hall–Rydh 2019, which Hall–Rydh use for algebraicity of Hom-stacks and Alper–Hall–Rydh for local quotient structure (HR §1, read). Layer 4 states Bhatt 2016 and Bhatt–Halpern-Leistner 2017, used for algebraization of adic points (BHL §1, read).

Scope: mainstream mathematics — headline targets are stated in J. Algebra 399 (2014) 675–692 [BC], Algebra & Number Theory 13 (2019) 1633–1675 [HR], Camb. J. Math. 4 (2016) 403–461 [Bhatt] and Adv. Math. 316 (2017) 576–612 [BHL]; Lurie's preprint theorem is restated as BHL Theorem 1.1. Venues verified in Crossref; no source author matches the pull request's author.

## Not verifiable

- Lurie, DAG VIII, Proposition 3.3.11 and Theorem 3.4.2 (§§4.3–4.4): read only through BHL's citations of them.
- Hall–Rydh, *Algebraic groups and compact generation…*, Proposition 2.6(i) (§0.4): read only through HR's citation.
- Brandenburg's thesis, Proposition 4.7.5 (§0.2): read only through HR's citation.
- The published numbering of BC, Bhatt, BHL and HR: the README cites the arXiv versions, which were read.

Automatic checks set aside as false positives: the check that every cited section resolves reported the eleven citations of QuasicoherentSheavesOnPrestacks in the Needs lines of §§4.1, 4.2 and 4.4 as naming no roadmap; it looked on main only, while that roadmap is a new folder of an open pull request that precedes this roadmap in the merge order and that the description names as a dependency, and every cited section exists at its head.

## Source issues

- **Misprint** in BHL at Corollary 3.14 (p. 14): the source writes the functors from compact objects to perfect complexes with the symbol for colimit-preserving functors; it should be the symbol for functors preserving finite colimits, as in its proof; affects nothing.
- **Misprint** in BHL at the proof of Lemma 3.13 (p. 13): the source cites a result of [HP14] with an unresolved locator printed as a question mark; it should name the statement that the connective truncated category is the Ind-completion of its almost perfect objects; affects the proof.

## For the human reviewers

- none
