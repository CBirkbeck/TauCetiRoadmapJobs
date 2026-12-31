# Review of BraidedFusionWittAndCores (pull request #6418 at b49b31c)

**Verdict:** accepted

**Summary.** Accepted: the folder is byte-identical to the head the previous review accepted, and the pull request's title and description, read against this head, say nothing about this roadmap or about the integration with main that the head contradicts. The sections of BraidedFusionAndModularData that this roadmap cites (§§0.1–0.2, 1.2, 2.3, 3.1, 4.1–4.2) are untouched by the merge, which changes only that roadmap's opening, its new §1.5, §4.6, one contract sentence and one reference. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous report (of `c41f2cf`) had no finding, no small correction and no format note.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1–1.2 FPdim(C_A)=FPdim(C)/FPdim(A), FPdim(C_A^loc)=FPdim(C)/FPdim(A)² (cite BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.3, 4.2) | C=Z(Vec_ℤ/2), A=𝟙⊕e; A=𝟙; centralizer formula of the supplier's §4.2 on D=⟨e⟩ | A=𝟙⊕e: 4/2=2 (C_A≃Vec_ℤ/2), 4/4=1, Z(C_A) of dimension 4=4·1. A=𝟙: 4, 4, Z(C)=16=4·4. D′=D, 2·2=4=FPdim(C) | holds on both sides | none |

The rows for the other statements stand as in the previous review, of `c41f2cf`: the folder's diff is empty.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 3.2, 4.1 | BraidedFusionAndModularData §§0.1–0.2, 1.2, 2.3, 3.1, 4.1–4.2 | yes (this pull request) | yes | none of these sections is touched between `c41f2cf` and this head; the new §1.5 and the rewritten §4.6 are not cited here |

- Change since `c41f2cf`: 0 lines in the folder. Among the pull request's ten folders, the README and `Suggested.lean` of BraidedFusionAndModularData and the fingerprint record changed; the remaining differences are generated progress and status files that came with main. Outside the ten folders and the record file, nothing differs from main.
- Title and description read against this head. The merge base with main is `c6754b48d`, as stated. BraidedFusionAndModularData: the opening names §1.5 and keeps the Layer 4 sentence; the [DGNO] entry keeps Proposition 3.7 and §3 and gains Lemma 3.31; §4.6's *Needs:* line names §1.5 and its text consumes the isomorphism of §1.5 without building a second; `Suggested.lean` has the separate namespaces `Invertible`, `GeneralField` (nine admitted statements) and `CategoricalCharacters`. Fingerprint record: 28 section entries (26 editorial, 2 strengthened) and one editorial roadmap entry for 18 sections, 46 transitions in all, as described. For this roadmap: the description says the pull request adds it; `metadata.toml` has `core = true`; §4.3 consumes FusionArithmeticAndLifting §§0.1–0.3 and BasedRingsAndFusionGradings §3.3; the Check of §4.1 keeps the Rep(G)→Vec control with Γ=1; `Suggested.lean` states no theorem and its docstring names the missing carriers. The description has no generated summary block.
- Core key: `topic = "math.QA"`, `core = true`; correct for a roadmap that builds algebra.
- Dependency check: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`; no upward or cyclic edge. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message; it has no declaration, so there is no signature to compare and nothing to probe for padding.
- Seeded sample: no target of it lies in a changed passage; all eleven stand as verified in the earlier reviews. No source locator was read again this round.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read WeaklyGroupTheoreticalBraidImages, WeaklyGroupTheoreticalCompositionSeries, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard (and FiniteQuadraticModuleWittTheory, FusionArithmeticAndLifting) as in the previous reviews; the lists name the same roadmaps and the folder's text is unchanged. Arithmetic Witt quotient and metric-group dictionary: FiniteQuadraticModuleWittTheory; Ising fusion category: ConcreteFusionCategories, its braidings and central charge: here (§3.2); core classification and pointed core of a centre: here (§4.3); closure of weak group-theoreticalness: FusionArithmeticAndLifting §0.2.

Source independence: changed passages only; the folder's diff is empty, so 0 passages compared; largest share DMNO, as counted in the earlier reviews; no layer was added, removed or reordered, so the contents were not compared again.

Research link: Layers 0–3 are the Witt group of Davydov–Müger–Nikshych–Ostrik (2013) with the product classification of Davydov–Nikshych–Ostrik (2013); Layer 4 is the core of Drinfeld–Gelaki–Nikshych–Ostrik (2010), with Natale's (2017) classification of weakly group-theoretical cores, used by Green–Nikshych (2019) for braid group images. Rests on the README's References and those texts.

Scope: mainstream mathematics — fusion categories: Davydov–Müger–Nikshych–Ostrik, J. reine angew. Math. 2013; Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. 16 (2010); Davydov–Nikshych–Ostrik, Selecta Math. 19 (2013); Natale, Internat. J. Math. 29 (2018); Green–Nikshych, J. Algebra Appl. 20; venues read from Crossref and arXiv records. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's statement that the repository's hosted jobs pass at this head (the validation of the roadmap text, the check that every section's stated needs resolve without a cycle, and the compilation of the Lean file): the hosted results were not read, so that sentence of the description is unconfirmed; the same three checks, run locally at this head, pass.
- The part of the description after the quoted text's cut: not read against the head.

## Source issues

- none

## For the human reviewers

- none
