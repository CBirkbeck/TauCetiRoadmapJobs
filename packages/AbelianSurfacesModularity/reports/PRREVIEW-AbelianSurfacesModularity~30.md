# Review of AbelianSurfacesModularity (pull request #4629 at f4a0a3a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `ff785d3` (0 lines), so this round read the pull request's title and description against the head and ran the checks again. There is no finding. One sentence of the description does not hold for this folder (C01), the ten supplier gaps inherited from `main` are listed once (C02), and the two format notes of the previous review stand; none blocks. One scope fact is left for the human reviewers.

## C01 — The description's rule for citations does not hold in this folder, and no entry says so

The description says: "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise". There is no entry for AbelianSurfacesModularity, so a reader expects every such citation here to name a section. Against `main` the pull request changes two lines of this README, both in §7.1: the weight sentence (line 843) and the *Needs:* paragraph (line 856) now cite AutomorphicGaloisRepresentationsPartII §AG2.0.4 and §AG2.P.2. The other citations of the same two sections stay layer citations although they name the section's title or object: the supplier contract (line 1196) cites "AG2.0, The l-adic character of an algebraic Hecke character, its Hodge–Tate numbers and its weight" and "AG2.P, Finite-coefficient periods, descent and geometric comparison"; §7.1 cites "AG2.P" for the de Rham property (line 841) and "AG2.0" for the matching at places not above p (line 843) and in its last Check (line 854).

An entry of the kind the description gives the other roadmaps would be right: "AbelianSurfacesModularity: no layer is divided. §7.1's weight sentence and *Needs:* paragraph cite AutomorphicGaloisRepresentationsPartII §AG2.0.4 and §AG2.P.2. Its other citations of AG2.0 and AG2.P stay layer citations, among them those that name the titles of those two sections in the supplier contract." Alternatively make those citations name the sections (N01), and the sentence is true as it stands.

## C02 — Untouched text: the supplier contracts carry ten supplier gaps inherited from `main`

Ten paragraphs of the supplier contracts (lines 1081, 1083, 1085, 1118, 1124, 1152, 1154, 1160, 1174 and 1180) say what a supplier "must provide" under a gap slug, for example `gap:dyadic-selfdual-polarized-lift` for AbelianSchemesAndArithmeticModuli, so the routes that rest on them cite statements no roadmap makes. They are on `main`; this pull request neither touches nor relies on them. The repair, for a separate pull request: state each as a new section at the end of the supplier layer whose subject it is (or in this roadmap, where it is special to it) and cite that section.

## N01 — §7.1 and the supplier contract cite the layers AG2.0 and AG2.P for facts that §AG2.0.4 and §AG2.P.2 state

Lines 841, 843 (second citation), 854, 1056, 1072 and 1196 cite "AG2.0" or "AG2.P" where the *Needs:* paragraph of §7.1 names §AG2.0.4 and §AG2.P.2. Every one resolves; writing the section ids there would make the contracts name what the *Needs:* paragraph names.

## N02 — Untouched text: line-number locators in Layers 7–9, the library contracts and the References

Thirty lines give a line of a text extraction or a line number after a library file (for example "§10.2, pp. 213–214, line 9896" in §7.1, and "`Mathlib/LinearAlgebra/SymplecticGroup.lean` (lines 58 and 101)"). A reader of the arXiv version cannot resolve the first kind, and the second drifts with the next commit. Keep the theorem, the printed page, the declaration and the file; drop the line numbers.

## Previous findings

The previous report, of `ff785d3`, had no finding (no R-numbered remark). Its non-blocking remarks, at this head:

- C01 (ten inherited gaps) — not repaired: the ten "must provide" paragraphs stand at lines 1081–1180; C02 above.
- N01 (mixed layer and section citations) — not repaired: "AG2.P" at line 841, "AG2.0" at lines 843, 854, 1056, 1072, 1196; N01 above.
- N02 (line-number locators) — not repaired: thirty lines still carry them; N02 above.

## Supplier citations of the changed section

No section changed since `ff785d3`. The two citations the pull request changes against `main` were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes (heading at line 433 of that README; the folder is unchanged by this pull request) | yes | States a_τ+a_τ′=wt(χ) when τ, τ′ restrict to c-conjugate embeddings of F₀ (c=id if totally real), wt even then, and matching at every v∤l under geometric reciprocity. |
| §7.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.2 | yes (heading at line 115) | yes | Finite-coefficient periods and descent: the de Rham property after restriction and on images of idempotents, as the previous review read it. |

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §7.1, weight sentence: K₀ totally real gives 2a_τ=wt(ψ), wt even, via §AG2.0.4 | K totally real quartic; K=ℚ(2^(1/4)), K₀=ℚ(√2); ψ=‖·‖_K | Totally real: τ′=τ, c=id, 2a_τ=wt at 4 embeddings. ℚ(2^(1/4)): real pair shares √2↦√2, so a₁+a₂=wt and 2a₁=wt; complex pair likewise; all a=wt/2. ‖·‖: a=−1, wt=−2 | true | none |
| §7.1, last Check: quartic CM, exponents 0 and 1 on each conjugate pair | K quartic CM, K₀=K, c complex conjugation | a_τ+a_τ̄=0+1=1=wt, odd, and a_τ≠wt/2: not parallel, so not finite order times a norm power | true | none |
| §7.1, matching at w∤p cited "AG2.0" | ψ=‖·‖_ℚ, ℓ≠p | §AG2.0.4 gives r=ε_p; ε_p(Frob_ℓ^geom)=ℓ⁻¹=‖ℓ‖_ℓ at a uniformizer | true; the fact lies in §AG2.0.4 | N01 (form) |

The rows of the previous review for untouched statements stand as in that review, of `ff785d3`.

- Source locators checked against the text: 0 new. The folder is unchanged, so none of the 15 seeded targets (0.2, 1.4, 1.5, 2.1, 2.5, 3.1, 3.2, 4.10, 4.11, 4.12, 5.2, 6.6, 7.1, 7.3, 9.2) falls in a changed passage; they were not checked again.
- Cross-roadmap citations resolved: 2 (the rows above), in AutomorphicGaloisRepresentationsPartII as it is at this head, which equals `main`.
- Library declarations opened: 0 new; `Suggested.lean` has no declaration.
- Record against the merge base `66d1f26`: 10 layers, none removed, retitled or added; headings 0 removed, 0 added; Lean declarations 0 removed, 0 added; 2 insertions and 2 deletions, all in §7.1.
- Supplier order: `depcheck: 29 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass; the only note is the bare `import Mathlib`, which is form and not raised. Elaborating `Suggested.lean` at this head gives no output and exit code 0; the file has no declaration, `sorry` or `set_option`, so no signature comparison or one-tactic probe applies.
- Pull request text: title and description read against this head. "against `main` it changes 87 READMEs" holds (87 `README.md` files; the pull request also changes two `Suggested.lean` files, in CurvesOverFiniteFields and StringOrientation, which belong to those folders' reviews). The sentence on citations is C01. The description has no summary block; its shared-folders paragraph names #4856 and #5417 for this folder with the rule that the second to merge is rebased.
- Overlaps: #4856 conflicts with this pull request only in ExcursionOperatorsAndSpectralActionPartII and IgusaVarietiesAndTorsionConcentrationPartII, outside this folder; #5417 merges cleanly. No id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids.

Downstream use: not repeated; incremental re-review, and no statement changed.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared. Since `ff785d3` the folder adds no object.

Source independence: changed passages only; 0 passages changed since `ff785d3`, so none compared. Largest share of locators BCGP25, as in earlier reviews; no layer added, removed or reordered, so the contents were not compared again.

Research link: §7.1 states Boxer–Calegari–Gee–Pilloni (2025), Lemma 10.2.5, the potentially abelian case of their modularity theorems for abelian surfaces over ℚ; Layer 6 states their main theorems, built on their 2021 potential modularity paper. Rests on the README and on BCGP25 §10.2 as the previous review read it.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text; none is cited by a passage this pull request changes.

## Source issues

- **Misprint** in BCGP25 at the proof of Lemma 10.2.5, case b=2, p. 213: the source says det(V_i) is a restriction to a group written G_G of a character of G_ℚ; it should be G_F, F the quadratic field K_i; affects nothing.
- **Gap** in BCGP25 at the proof of Lemma 10.2.5, case b=4, p. 214: the source asserts that the induction of χ from G_K to G_E is cuspidal without a reason; it should note that χ differs from its σ-conjugate because ρ is irreducible; affects the proof.

## For the human reviewers

- Scope: BCGP25, the source with the largest share of the locators, is cited as arXiv v1 (2025), a preprint; the README's References (line 1244 onward) give no journal publication for it.
