# Review of GeometricSatakeAndFusionPartII (pull request #4856 at be1e029)

**Verdict:** accepted

**Summary.** An incremental re-review of the 138 lines changed since `49e29ba`. The one finding of the previous review is repaired: §8.6 is now stated for a finite extension of `ℚ_p`, the case its supplier section constructs, and §8.5 for a local field of characteristic zero, the case of its source and of the section that supplies the quasi-split inner form. The notation of §7.9 now agrees with the section it cites, and the replaced locators check against the texts. No finding remains; there are three small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The README still declares 31 supplier gaps inherited from `main`

Carried unchanged: the README has 32 distinct `gap:` labels, one of them the placeholder `gap:name` of the Conventions. This pull request is not asked to close the rest. The repair for each, in a separate pull request, is to state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or to state it in this roadmap when it is special to it.

## C02 — The description does not say that this folder gains §7.9 and a theorem in `Suggested.lean`

Against `main` the folder adds §7.9 (irreducibility of the geometric special fibre of the normal local model at very special level, for minuscule μ) and one declaration, `flat_standardChainScheme_hom` (flatness of the standard `GL` lattice-chain incidence model of §2.5 over every complete discrete valuation ring with perfect residue field), with the import of `TauCeti.AlgebraicGeometry.LocalModel.StandardChain`. The description's passages on this folder speak of the removed contracts and of §§8.5–8.6 only. Two sentences saying so would make it complete. Its sentence "Each says where it belongs" would now read "Each says that this roadmap owns it and where its place is".

## C03 — This head and pull request #4628 change the same *Needs:* lines differently

Carried: the *Needs:* lines of §2.5 and §7.5 are changed here and, in another way, by #4628 (which writes "Layers D11a–D11c" for "DiamondsAndVStacksPartII D11" there), and the two heads still conflict in this README; #4629, #4186, #4189 and #4349 carry the same lines. The description states no order; whichever merges second is rebased on the other.

## N01 — From Layer 6 to the supplier contracts, 48 lines of the README still give locators by line number in a text extraction (for example "GL line 78 and GL line 418" in the Examples of Layer 7), which no reader can resolve; the theorem numbers and printed pages beside them already locate the statements. Layers 0–5 no longer have any.

## Previous findings

- R01 — repaired: §8.6 reads "Let F be a finite extension of ℚ_p with residue field k", with AGLR's wider generality cited (§6.2, p. 35); §8.5 reads "any nonarchimedean local field of characteristic zero, as in HAI14 and EndoscopicTransferAndUnitaryTraceComparison §1.6".

Of the other remarks of the previous report: C01, C02 and C03 are carried as C01–C03 (C02 extended by §7.9); N01 is repaired (§7.9 writes `t^(x(μ̄))`, `x∈W₀`, `μ̄∈X_*(T)_I`, and "p. 43", "p. 49"); N02 is partly repaired and carried as N01; N03 is repaired ("This roadmap owns these statements; their place is …" in §8.5, §8.6 and Scope and ownership); N04 is repaired ("p. 40").

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §8.6 centrality, as restated | `F/ℚ_p` finite against GeometricSatakeAndFusion §4.17; `F = ℚ̆_p` | §4.17 opens "Assume `E/ℚ_p` finite": `Ψ_𝒢` supplied; `ℚ̆_p` now excluded, though AGLR §6.2 covers it; consumers §§8.1, 8.3 use finite `F` | statement within its supplier; source generality cited correctly | none |
| §8.5, base field as restated | `F = F_r` of §8.4; `F = 𝔽_q((t))` | `F_r` finite unramified over a finite extension of `ℚ_p`: characteristic 0, covered; `𝔽_q((t))` excluded, as in HAI14 §2 ("p-adic field") and in §1.6 of the supplier | all five statements within source and suppliers | none |
| §7.9 route, as rewritten | `GL₂`, μ=(1,0), hyperspecial and Iwahori; conjugation by `x∈W_K` | `x t^(μ̄) x⁻¹ = t^(x(μ̄))` whatever the sign convention of `t^λ`; hyperspecial: `W_K=S₂` swaps `t^(1,0)`, `t^(0,1)`, one double coset; Iwahori: `W_K=1`, two maximal elements | agrees with both Checks and with RG2.4.3's `Adm(μ)={w ≤ t^(x(μ̄)), x∈W₀}` | none |
| §8.3 (sample; cites §8.6) | `F` in §8.3 against the new §8.6 | §8.3 takes `G/F` with `F` finite over `ℚ_p`; §8.6 now has exactly that base | dependency consistent | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | ReductiveGroupsPartII RG2.2, RG2.3 | yes, at this head | yes (buildings and the group action; parahoric and congruence group schemes) | untouched citation |
| §0.2 | ModularCurves §0.7 | yes, on `main` | yes (relative Grassmannian of a finite locally free module) | untouched citation |
| §0.3 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (relative roots and valued root data) | untouched citation |
| §0.4 | GeometricSatakeAndFusion GS0 §0.6, GS0 §0.32, GS4 §4.17, GS4 §4.18 | yes, on `main` | yes (generic Schubert bounds; integral parahoric ind-properness; integral local models and admissible special fibres; functoriality of integral local models) | untouched citation |
| §0.4 | DiamondsAndVStacksPartII §D10.9 | yes, on `main` | yes (v-closure of a sub-v-sheaf) | untouched citation |
| §0.5 | DiamondsAndVStacksPartII §D10.12, §D10.15 | yes, on `main` | yes (proper flat normal schemes recovered from their v-sheaves; uniqueness of models with prescribed v-sheaf) | untouched citation |
| §0.5 | SchemeAndStackFoundations §0.8, §0.30, §4.13 | yes, on `main` | yes (flatness over Dedekind bases; normal schemes; Serre's criterion) | untouched citation |
| §0.6 | ReductiveGroupsPartII RG2.3 | yes, at this head | yes (parahoric and congruence group schemes) | untouched citation |
| §1.1 | ReductiveGroupsPartII RG2.0a, RG2.3 | yes, at this head | yes (Weil restriction of group schemes; parahoric and congruence group schemes) | untouched citation |
| §1.2 | GeometricSatakeAndFusion GS0 §0.6 | yes, on `main` | yes (generic Schubert bounds) | untouched citation |
| §1.2 | SchemeAndStackFoundations §0.8 | yes, on `main` | yes (flatness over Dedekind bases) | untouched citation |
| §1.3 | GeometricSatakeAndFusion GS0 §0.29 | yes, on `main` | yes (equal-characteristic Schubert models) | untouched citation |
| §1.3 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (relative roots and valued root data) | untouched citation |
| §1.3 | SchemeAndStackFoundations §0.17, §0.30, §4.13 | yes, on `main` | yes (depth, Cohen–Macaulay and Serre conditions; normal schemes; Serre's criterion) | untouched citation |
| §1.4 | ReductiveGroupsPartII RG2.3 | yes, at this head | yes (parahoric and congruence group schemes) | untouched citation |
| §1.4 | SchemeAndStackFoundations §0.20, §0.21, §0.30 | yes, on `main` | yes (Nagata rings; excellent rings; normal schemes) | untouched citation |
| §1.5 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (relative roots and valued root data) | untouched citation |
| §1.6 | SchemeAndStackFoundations §0.8 | yes, on `main` | yes (flatness over Dedekind bases) | untouched citation |
| §1.6 | ModularCurves §0.7 | yes, on `main` | yes (relative Grassmannian of a finite locally free module) | untouched citation |
| §1.6 | GeometricSatakeAndFusion GS0 §0.32 | yes, on `main` | yes (integral parahoric ind-properness) | untouched citation |
| §2.1 | ReductiveGroupsPartII RG2.0a, RG2.2, RG2.3 | yes, at this head | yes (Weil restriction of group schemes; buildings and the group action; parahoric and congruence group schemes) | untouched citation |
| §2.2 | ReductiveGroupsPartII RG2.0a | yes, at this head | yes (Weil restriction of group schemes) | untouched citation |
| §2.2 | ReductiveGroups §10B | yes, on `main` | yes (induction, Weyl modules and simple heads) | untouched citation |
| §2.3 | ReductiveGroupsPartII RG2.0a | yes, at this head | yes (Weil restriction of group schemes) | untouched citation |
| §2.3 | SchemeAndStackFoundations §0.28 | yes, on `main` | yes (ideal sheaves and quotient comparison) | untouched citation |
| §2.3 | ModularCurves §0.7 | yes, on `main` | yes (relative Grassmannian of a finite locally free module) | untouched citation |
| §2.4 | ReductiveGroupsPartII RG2.3 | yes, at this head | yes (parahoric and congruence group schemes) | untouched citation |
| §2.4 | SchemeAndStackFoundations §1.1 | yes, on `main` | yes (descent) | untouched citation |
| §2.5 | ReductiveGroupsPartII RG2.3 | yes, at this head | yes (parahoric and congruence group schemes) | untouched citation |
| §2.5 | ModularCurves §0.7 | yes, on `main` | yes (relative Grassmannian of a finite locally free module) | untouched citation |
| §2.5 | GeometricSatakeAndFusion GS0 §0.29, GS0 §0.41 | yes, on `main` | yes (equal-characteristic Schubert models; Frobenius splitting of `SL_n` and `Sp_2n` Schubert models) | untouched citation |
| §2.5 | SchemeAndStackFoundations §0.8, §1.1 | yes, on `main` | yes (flatness over Dedekind bases; descent) | untouched citation |
| §2.6 | ReductiveGroupsPartII RG2.2, RG2.3 | yes, at this head | yes (buildings and the group action; parahoric and congruence group schemes) | untouched citation |
| §2.7 | ModularCurves §0.7 | yes, on `main` | yes (relative Grassmannian of a finite locally free module) | untouched citation |
| §2.8 | ReductiveGroupsPartII RG2.0a | yes, at this head | yes (Weil restriction of group schemes) | untouched citation |
| §3.1 | GeometricSatakeAndFusion GS0 §0.32 | yes, on `main` | yes (integral parahoric ind-properness) | untouched citation |
| §3.1 | DiamondsAndVStacksPartII §D10.15 | yes, on `main` | yes (uniqueness of models with prescribed v-sheaf) | untouched citation |
| §3.2 | DiamondsAndVStacksPartII §D10.12, §D10.15 | yes, on `main` | yes (proper flat normal schemes recovered from their v-sheaves; uniqueness of models with prescribed v-sheaf) | untouched citation |
| §3.2 | GeometricSatakeAndFusion GS0 §0.32 | yes, on `main` | yes (integral parahoric ind-properness) | untouched citation |
| §3.2 | SchemeAndStackFoundations §0.20, §0.21, §0.30 | yes, on `main` | yes (Nagata rings; excellent rings; normal schemes) | untouched citation |
| §3.2 | ModularCurves §0.7 | yes, on `main` | yes (relative Grassmannian of a finite locally free module) | untouched citation |
| §3.4 | GeometricSatakeAndFusion GS0 §0.29, GS0 §0.37, GS4 §4.17 | yes, on `main` | yes (equal-characteristic Schubert models; bounded admissible affine flag loci; integral local models and admissible special fibres) | untouched citation |
| §3.4 | ReductiveGroupsPartII RG2.4 | yes, at this head | yes (Iwahori–Weyl group, decompositions, admissible sets) | untouched citation |
| §3.5 | GeometricSatakeAndFusion GS0 §0.37, GS4 §4.17 | yes, on `main` | yes (bounded admissible affine flag loci; integral local models and admissible special fibres) | untouched citation |
| §3.5 | DiamondsAndVStacksPartII §D11.11, §D11.17, §D11.19 | yes, on `main` | yes (rich smelted kimberlites; flat π-adic kimberlites; proper π-adic prekimberlites) | untouched citation |
| §3.6 | DiamondsAndVStacksPartII §D10.13, §D11.18 | yes, on `main` | yes (full faithfulness on absolutely weakly normal schemes; specialization-triple theorem) | untouched citation |
| §3.6 | SchemeAndStackFoundations §0.26, §0.30, §1.1 | yes, on `main` | yes (weakly normal schemes; normal schemes; descent) | untouched citation |
| §3.6 | ReductiveGroupsPartII RG2.3 | yes, at this head | yes (parahoric and congruence group schemes) | untouched citation |
| §3.7 | GeometricSatakeAndFusion GS0 §0.37, GS4 §4.17 | yes, on `main` | yes (bounded admissible affine flag loci; integral local models and admissible special fibres) | untouched citation |
| §3.7 | ReductiveGroupsPartII RG2.1, RG2.3.1, RG2.4 | yes, at this head | yes (relative roots and valued root data; “Big-cell criteria” and “Quotients of group schemes over a DVR”, bold units there; Iwahori–Weyl group, decompositions, admissible sets) | untouched citation |
| §3.7 | DiamondsAndVStacksPartII §D10.13 | yes, on `main` | yes (full faithfulness on absolutely weakly normal schemes) | untouched citation |
| §3.7 | SchemeAndStackFoundations §1.1 | yes, on `main` | yes (descent) | untouched citation |
| §4.3 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (relative roots and valued root data) | untouched citation |
| §4.4 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (relative roots and valued root data) | untouched citation |
| §4.5 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (relative roots and valued root data) | untouched citation |
| §4.6 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (relative roots and valued root data) | untouched citation |
| §4.6 | ReductiveGroups §10B | yes, on `main` | yes (induction, Weyl modules and simple heads) | untouched citation |
| §4.6 | ModularCurves §0.7 | yes, on `main` | yes (relative Grassmannian of a finite locally free module) | untouched citation |
| §4.7 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (relative roots and valued root data) | untouched citation |
| §4.7 | ReductiveGroups §10B | yes, on `main` | yes (induction, Weyl modules and simple heads) | untouched citation |
| §4.9 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (relative roots and valued root data) | untouched citation |
| §4.9 | ReductiveGroups §10B | yes, on `main` | yes (induction, Weyl modules and simple heads) | untouched citation |
| §4.11 | GeometricSatakeAndFusion GS0 §0.29 | yes, on `main` | yes (equal-characteristic Schubert models) | untouched citation |
| §5.1 | RootSystemsPartII §4.3, §4.4 | yes, on `main` | yes (existential orbit-sum step; ambient cocharacters, central directions and torsion) | untouched citation |
| §5.1 | ReductiveGroupsPartII RG2.1, RG2.2 | yes, at this head | yes (relative roots and valued root data; buildings and the group action) | untouched citation |
| §5.2 | ReductiveGroupsPartII RG2.1 | yes, at this head | yes (relative roots and valued root data) | untouched citation |
| §5.3 | ReductiveGroupsPartII RG2.3 | yes, at this head | yes (parahoric and congruence group schemes) | untouched citation |
| §5.4 | ReductiveGroupsPartII RG2.3 | yes, at this head | yes (parahoric and congruence group schemes) | untouched citation |
| §5.5 | ReductiveGroupsPartII RG2.0a | yes, at this head | yes (Weil restriction of group schemes) | untouched citation |
| §8.4 | GeometricSatakeAndFusion GS4 §4.14, GS4 §4.16, GS4 §4.17 | yes, on `main` | yes (pinned dual identification; normalized integral Satake equivalence; integral local models and admissible special fibres) | untouched citation |
| §8.4 | ReductiveGroupsPartII RG2.5 | yes, at this head | yes (dual group and L-group) | untouched citation |
| §8.4 | SmoothRepresentationsOfLocalGroups §SR.4.1 | yes, at this head | yes (Satake transform and isomorphism) | untouched citation |
| §7.9 | ReductiveGroupsPartII RG2.4.3 | yes, at this head | yes (`t^λ` for `λ∈X_*(T)_I`; Hodge coweight `μ̄`; maximal elements of `Adm(μ)` are the `t^(x(μ̄))`, `x∈W₀`) | notation of §7.9 now the section's |
| §7.9 | ReductiveGroupsPartII RG2.3.4 | yes, at this head | yes (very special parahorics) | untouched citation |
| §7.9 | GeometricSatakeAndFusion GS4 §4.17; GS0 §0.37 | yes, on `main` | yes (integral local models and admissible special fibres; bounded admissible loci) | untouched citations |
| §7.9 | DiamondsAndVStacksPartII §D11.4 | yes, on `main` | yes, as in the previous review | untouched citation |
| §8.5 | SmoothRepresentationsOfLocalGroups §§SR.1.2, SR.2.2, SR.3.1, SR.3.4, SR.4.1, SR.4.2 | yes, at this head | yes; stated for every nonarchimedean local field, which covers characteristic zero | untouched citations |
| §8.5 | ReductiveGroupsPartII RG2.1.5, RG2.3.3, RG2.5.2 | yes, at this head | yes (Kottwitz homomorphism; parahoric group schemes; L-group) | untouched citations |
| §8.5 | EndoscopicTransferAndUnitaryTraceComparison §1.6 | yes, at this head | yes: characteristic zero, now the base of §8.5 | repairs R01 |
| §8.6 | GeometricSatakeAndFusion GS0 §§0.5, 0.32 | yes, on `main` | yes, for a local field `E`, now the base of §8.6 | repairs R01 |
| §8.6 | GeometricSatakeAndFusion GS2 §§2.4, 2.7 | yes, on `main` | yes (convolution; ULA preserved) | untouched citations |
| §8.6 | GeometricSatakeAndFusion GS4 §4.17 | yes, on `main` | yes: `E/ℚ_p` finite, now the base of §8.6 | repairs R01 |

In §§0.1–5.5 and §8.4 the diff only drops extraction-line locators; their supplier citations are untouched, each cited heading was opened again, and the gap items of their *Needs:* lines are C01's.

- Changed passages checked: every hunk of the diff (62 locator parentheses in Conventions, Layers 0–5, §8.4 and one contract; §7.9's statement, route and Checks; the openings of §8.5 and §8.6, the route locator of §8.6; the Scope sentence). No locator was lost: each parenthesis keeps its theorem, section or printed page.
- Source locators checked against the text: 6. The three places where a line number was the only locator and is replaced: SW Definition 21.6.8, pp. 200–201 (SW line 7685; printed "200" under SW line 7651); SW Definition 21.6.1, p. 199 (SW line 7622); KPZ §3.1.9, p. 17 (KPZ line 761, running head "Forum of Mathematics, Pi 17"). AGLR §6.2, p. 35 (AGLR line 1986: complete discretely valued `F/ℚ_p`, perfect residue field); AGLR Proposition 6.17 and its proof, p. 40 (AGLR line 2239–2279, ending before Conjecture 6.18 on the same page); HAI14 §2 (HAI14 line 153: a `p`-adic field). The seeded sample falls in the changed text only through dropped line numbers (§§0.1, 2.2, 3.2, 3.6, 4.1, 4.2, 4.5, 5.4, 5.5, 8.4), whose remaining locators were verified in earlier reviews, and through §8.3's dependency on §8.6.
- Cross-roadmap citations resolved: the 82 rows above; every cited heading exists at this head or on `main`.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. The automatic checks all passed.
- Elaboration of `Suggested.lean`: `sorry` the only warning; the file is unchanged since `49e29ba`. Against `main` the folder changes `README.md` and `Suggested.lean` alone; no layer or item is removed or renumbered.
- The pull request's text: its sentences on §§8.5–8.6 and on the two replaced contracts agree with the head, apart from C02.
- Overlap check: read GeometricSatakeAndFusion, ShimuraVarietiesPartII and DiamondsAndVStacksPartII; nothing shared (§§8.5–8.6 are stated nowhere else, and the README says this roadmap owns them). No open pull request drops an id this README cites; the ids two open pull requests both add are in other folders of this pull request.
- Source independence: changed passages only; 3 passages compared with 2 sources (the opening and the route of §8.6 against AGLR §6.2 and the proof of Proposition 6.17; the opening of §8.5 against HAI14 §2), none shared; largest share KPZ, as counted earlier; contents not compared again, since no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, KZ Theorem 4.4.4 and §5.2.1) use for the ordinary locus and Kottwitz–Rapoport strata, following Pappas–Zhu (2013). Its generality at every p rests on the Gleason–Lourenço normality theorem (GL 2024) of §7.6. This rests on the README and on KZ and PZ, as read in an earlier review.

## Not verifiable

- The count in the pull request's title (113 supplier gaps closed across all its folders) was not recounted.

## Source issues

- none

## For the human reviewers

- none
