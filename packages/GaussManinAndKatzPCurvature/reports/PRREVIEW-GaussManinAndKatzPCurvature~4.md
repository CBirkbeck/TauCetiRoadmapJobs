# Review of GaussManinAndKatzPCurvature (pull request #5711 at 5bfe8bd)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The folder is unchanged since the previous review, and this round read the pull request's title and description against the head: every sentence of them agrees with the roadmap, and two things the change does are left unstated. There are three small corrections (one carried over, two about the description), none blocking, and three points remain for the human reviewers.

## C01 — SchemeAndStackFoundations §2.18 is listed in the *Needs* line of §0.1, which does not use what the contract cites it for

Carried over unchanged. The supplier contract says "Use §2.18 for the projection formula and Tor-independent base change on the `𝒪_X`-linear graded pieces" (line 1060), and the only *Needs* line naming §2.18 is that of §0.1 (line 181), the exterior de Rham DGA of a ring map and of a scheme morphism, whose statements use neither. An implementer of §0.1 is held behind derived categories of quasi-coherent complexes for nothing. The citation would move to the *Needs* line of the section that uses the projection formula on the graded pieces `R^qπ_*Ω^j` (§3.1 or §4.1), or be dropped from §0.1.

## C02 — The description does not say that the PCurvature edit removes K3Surfaces from its downstream consumers

The description says of `TauCetiRoadmap/PCurvature/README.md` only that "*Downstream consumers* now names this roadmap". The change also deletes the sentence there that named K3Surfaces §0.2 as a user of the restricted `p`-power of §0.3, and K3Surfaces is on main and cites PCurvature §§0.2–0.3 (its README, lines 101–112). A reader of the description would not expect a consumer to disappear from the list. Either say so in the description ("and no longer lists K3Surfaces §0.2"), or, better, keep K3Surfaces in that paragraph beside the new sentence. The same edit moves the Research-context citation of Katz 1970 from "Theorem 5.10 and §§6–7" to the local monodromy theorem of §14; the description covers this only by "hand the nilpotence … to it", and one clause naming the new citation would make it exact.

## C03 — The description names six of the roadmap's nine supplier roadmaps and leaves out three

The *Boundaries* paragraph names DerivedDeRhamCohomology, CrystallineCohomology, FormalConnectionsOpers, PCurvature, ComplexComparisonPartII and PELModuli (and AbelianSchemesAndArithmeticModuli, which is compared with, not consumed). `## Exact supplier contracts` has three more: EnhancedDerivedSheaves (§§0.1–0.3, §E1.4: the derived module-sheaf carriers behind §0.0), SchemeAndStackFoundations (Frobenius, direct images, base change, spreading out: §§0.8, 0.9, 0.29, 2.1–2.2, 2.5, 2.6, 2.18, 4.9, 4.12) and JacobianChallenge (§§C.1–C.2: coherent higher direct images and cohomology and base change). A reader deciding the merge order from the description would miss them. One sentence listing the three, with what each supplies, would complete it.

## Previous findings

- C01 (the previous report's only remark; it had no finding) — not repaired: line 181 still reads "DerivedDeRhamCohomology §§2.12, 2.19–2.21; SchemeAndStackFoundations §2.18."; written again as C01 above.

## Verified sound

Incremental re-review of 0 changed lines since `5bfe8bd`; the diff changes no statement, so the rows are for statements the pull request's text cites.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Description: "graded conjugate `p`-curvature equals minus the Frobenius pullback of the Higgs field" against §5.2 and Convention 6 | the sign's source, Hochschild's identity §0.4(3), at `p = 2` general `x`; `p = 3`, `x = t`, `D = d/dt` | `p=2`: `D(xDx) − xD²x = (Dx)² = −(Dx)²`; `p=3`: `D²(t²) − 0 = 2`, `−(Dt)³ = −1 = 2` in `𝔽_3` | description, Summary (line 5), Convention 6 (line 90) and §5.2 (line 895) all carry `−1` in every degree | none |
| Description and PCurvature text: nilpotence of Gauss–Manin `p`-curvature is "Katz 1970, Corollary 7.5" | §4.3(4), line 792 | README attributes the bound to [Kat70, Corollary 7.5]; PCurvature *Out of scope* gives the same locator | agree | none |
| Description: "23 sections", three files | count of `### k.n` headings; folder listing | 23 headings (0.0–0.4, 1.1–1.3, 2.1–2.4, 3.1–3.4, 4.1–4.4, 5.1–5.3); `README.md`, `metadata.toml`, `Suggested.lean` | agree | none |
| Description: boundaries paragraph | each clause against *Scope and ownership* (lines 988–1023) | §C5.2 shared and §C5.3 cited (lines 1008–1012); PELModuli §M2.10 (1013–1016); §A4.3 retained (1017–1019); Provenance cites `StacksFrontier`, "not a dependency" (line 974) | every clause agrees | C03 (three suppliers unnamed) |
| Description: PCurvature edit | diff of the PCurvature README against the merge base | adds the consumer sentence and the hand-over; keeps Katz 1972 Theorem 5.1 as research; also deletes the K3Surfaces §0.2 sentence | stated clauses true; one deletion unstated | C02 |

The rows of the previous reviews for the roadmap's statements stand as in the previous review, of `5bfe8bd`.

No section changed, so there is no changed section citing another roadmap and no citation table.

- Source locators checked against the text: none new (no passage changed); the seeded sample falls on no changed passage.
- Library declarations opened at the pin: none new.
- Cross-roadmap citations resolved: K3Surfaces on main cites PCurvature §§0.2–0.3 (for C02); the ten `From …` supplier folders exist on main; the tools report no citation found nowhere.
- Dependency check: `depcheck: 27 roadmaps, 119 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` elaborates with no message (exit 0); it declares nothing, so the one-tactic and `#check` passes had nothing to run on. The four headlines (§2.2(3), §3.2, §4.3(4), §5.2) are named in its docstring as not statable.
- Changes outside the folder: the PCurvature README only, which is this pull request's own and has its own review.
- Overlap check: read PCurvature, CrystallineCohomology, ComplexComparisonPartII; `p`-curvature and the `p`-th power identities are PCurvature's and cited, affine connection carriers are CrystallineCohomology's and cited, the relative Hodge theorem is ComplexComparisonPartII §C5.3's and cited; nothing else shared. No open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only; 0 passages changed, so none compared; largest share Kat72, 69 of 125 in-text citations, as counted before; no layer added, removed or reordered, so the arrangement stands as compared before: independent.
- Research link: Layer 5 is Katz's theorem (Katz 1972, Theorem 3.2) and its use in his proof of the Grothendieck conjecture for Picard–Fuchs equations (§5); Lam–Litt 2025 (Theorem 4.2.1) and Barz 2026 restate and extend it; Layer 4 gives Wedhorn's de Rham `F`-zips. Rests on the README and on Kat72, LL25, Bar26 as read in an earlier review.

## Not verifiable

- [KO68], [Wed08], [DI87, Theorem 1.2], [Kat70Err], [Stx]: as in the previous reviews (no legal readable copy, or not opened); nothing changed that rests on them.
- The description's "95 dependency edges" and the passing of the repository's own scripts: the scripts were not run here.

Automatic checks set aside as false positives: the 466 reports of TeX-style subscripts and superscripts outside code are inside inline code spans that wrap over a line end.

## Source issues

- **Error** in Kat72 at Theorem 3.2, p. 40 (and Theorem 3.3, p. 44): the source says the lower arrow is `(−1)^{b+1}` times the Kodaira–Spencer cup product; it should be `−1` times the graded Gauss–Manin map for every `b`, as (3.4.1.5), (3.4.2.4) and (3.5.0.3) give; affects a stated result.
- **Error** in Kat70 at (5.3.0) and (5.4.0), p. 192: the source says the correction term of `(gD)^p` is `+g·D^{p−1}(g^{p−1})·D`; it should carry a minus sign, as `p = 3`, `g = x`, `D = d/dx` shows (`xD` against `−xD`); affects a stated result.

## For the human reviewers

- **Licence.** The `F`-zip definition, the definition of "ordinary" and the de Rham `F`-zip of §4.4(2) agree formula for formula with Ren26 Definitions 3.1–3.2 and Example 3.3; the README attributes them to Wed08, which could not be read.
- **Licence.** The link for [Wed08] in the References is a copy on the page of the volume's editor, not the author's; the links for [Kat72] and [Kat70Err] are on a page whose address shows only the author's initials.
- **Licence.** The Provenance section maps §2.2, §3.1 and §3.2 to AI-written code of AxiomMath's Apache-2.0 *Stacks Project in Lean*; `Suggested.lean` declares nothing, so nothing is adapted.
