# Review of AbelianSurfacesModularity (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `b1afaa5`. The change turns the declared ShimuraVarieties contract on prime-to-level symplectic monodromy into a citation of ShimuraVarieties §8.24, in the *Needs:* line of §4.8 and in the supplier contracts; §8.24 is in this pull request at this head and proves what §4.8 uses (g = 2, N = 3, ℓ = 2, a connected cover of degree 720 = |S₆|). The previous review of this same head had no finding to repair; I rechecked the supplier section, the §4.8 locators, the dependency check and the elaboration, and found no finding. Accepted, with two small corrections (one on the new contract sentence, one on untouched text), no format note, and nothing left for a human to decide.

## C01 — The new contract sentence for ShimuraVarieties §8.24 omits the fixed pairing value ζ′ and the field ℚ(ζ, ζ′) over which the cover has group Sp_(2g)(𝔽_ℓ)

Read literally for ℓ ≥ 3, the sentence in the supplier contracts (line 1220), "adjoining symplectic level ℓ with prime ℓ not dividing N gives a geometrically connected cover with group Sp_(2g)(𝔽_ℓ)", suggests the level-ℓ cover of the chart over ℚ(ζ) has that group. §8.24 states it for the scheme of level-ℓ structures whose Weil-pairing value is a fixed primitive ℓ-th root ζ′, over the chart base-changed to ℚ(ζ, ζ′); its third Check records that without fixing ζ′ one has a GSp_(2g)(𝔽_ℓ)-torsor with ℓ − 1 geometric components (two at ℓ = 3). Section 4.8 uses only ℓ = 2, where ζ′ = −1 is rational and the two readings agree, so no stated result changes. The sentence would be exact as "adjoining symplectic level-ℓ structures with fixed Weil-pairing value ζ′ gives, over ℚ(ζ, ζ′), a geometrically connected cover with group Sp_(2g)(𝔽_ℓ)".

## C02 — Untouched text: README.md cites sources by line numbers of a private text extraction (195 line locators, in every layer and in the References)

A reader holding the published or arXiv text cannot use these numbers. For example §4.8 cites "BCGP25 Definition 9.2.1 and following paragraphs, p.192, line 8856"; 8856 is the line of the extraction at which Definition 9.2.1 begins, and the opening sentence of the References ("Line locators use the numbered legal extractions…") says as much. Each such locator already carries its theorem or section number and usually its printed page, so a separate pull request can drop the "line N" and "lines N–M" parts and that sentence. This pull request does not touch these passages.

## Verified sound

| Statement | Instances tried | Values computed (README / supplier or source) | Result | Change |
|---|---|---|---|---|
| §4.8 *Needs:* cites ShimuraVarieties §8.24 (changed) | g=2, N=3, ℓ=2 | 2∤3; ζ′=−1∈ℚ; \|Sp₄(𝔽₂)\|=2⁴·3·15=720=6!; §4.8 says group S₆, degree 720; 720/120=6=deg P→B | §8.24 gives the connectedness §4.8 uses | none |
| Contract sentence for §8.24 (changed) | g=1,N=3,ℓ=2; g=2,N=3,ℓ=3 (ℓ∣N); g=2,N=4,ℓ=3 | \|SL₂(𝔽₂)\|=6 connected; ℓ∣N: 51840 disjoint copies, excluded by hypothesis; ℓ=3: Sp₄(𝔽₃) connected only with ζ′ fixed, else ℓ−1=2 components | true with ζ′ fixed over ℚ(ζ,ζ′) | C01 |
| "connected fixed-pairing chart" of the contract vs §8.24 first assertion | N=3 | φ(3)=2 pairing fibres ↔ 2 components of M₃⊗ℂ, each fibre one component | holds | none |
| §4.8 marked Torelli locus (seeded sample, affected) | BCGP25 Def. 9.2.1; proof of Cor. 9.3.6; BCGP21 Def. 10.2.2, Prop. 10.2.3, Lemma 10.2.4 | similitude ε⁻¹ = README multiplier ε̄⁻¹; S₆≅PSp₄(𝔽₂) cover, S₅ fixing a point; open immersion, dense; p.192, p.202, pp.269–270 printed | locators and hypotheses agree | C02 (line numbers only) |
| §4.8 Checks on the cover | degrees; branch points; differentials | 720/120=6; trivial subgroup 120 over P; roots ±i, ±i√2, ±i√3: 6 distinct, 0 real; s², st, t² span the 3-dimensional H⁰(ω²) | true | none |
| Headline theorems (§0.3, Layer 3, §4.10, §§5.2–5.3, Layer 6, §8.1, §§7.1–7.3, §§9.3–9.4) | Suggested.lean at merge base and head | 0 declarations at both; module docstring names all eight groups as not statable with the missing carriers; 0 Lean lines changed | unchanged | none |

- Downstream use: not run in full (a review of a change). The one clause re-sourced, geometric connectedness of the full-level-two cover B(2)(ρ̄)→B(ρ̄) with group S₆ in §4.8 → ShimuraVarieties §8.24 at g=2, N=3, ℓ=2, ζ′=−1, whose formation commutes with field extension (its third assertion).
- Record: 10 layers at the merge base and 10 at this head; no heading or id removed, retitled or added; the only text removed is the contract sentence of `gap:siegel-prime-to-level-monodromy`, replaced by the citation. No other mention of that contract remains in the README.
- Source locators checked against the text: 5 (BCGP25 Definition 9.2.1, p.192, BCGP25 line 8856; proof of Corollary 9.3.6, p.202, BCGP25 line 9380; BCGP21 Definition 10.2.2, p.269, BCGP21 line 12966; Proposition 10.2.3, p.270, line 12991; Lemma 10.2.4, p.270, line 13038).
- Cross-roadmap citations resolved: ShimuraVarieties §§1.2, 5.0 and 8.24 at this head (§8.24 added by this pull request; its own *Needs:* names §§0.5, 0.6, 5.0, AdelicAlgebraicGroups §4.2, ReductiveGroups §9B.5, AbelianSchemesAndArithmeticModuli §§A3.5, A3.7, ComplexComparisonPartII §C4.5). ShimuraVarieties is line 114 of the merge order, this roadmap line 437, and ShimuraVarieties is on `main`. ShimuraVarieties' consumer paragraph names §4.8 of this roadmap for §8.24.
- Other open pull requests (#4628, #4629, #4856) conflict with this one only in other folders; no stated order is needed for this folder.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII; nothing shared. The re-sourced object (prime-to-level monodromy of Siegel charts) has one owner, ShimuraVarieties §8.24.
- Dependency check: `depcheck: 34 roadmaps, 185 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass. `lake env lean` on Suggested.lean: exit 0, no message (no declarations, so no `sorry` warning and nothing for a `#check @name` comparison). Pull request text: the title and description agree with this folder's change (§8.24 listed as a new ShimuraVarieties unit; one contract here becomes a citation); nothing to correct.

Source independence: changed passages only: 2 changed passages and 3 passages of §4.8 compared with 2 sources (BCGP25, BCGP21), none shared beyond forced terms; largest share BCGP25, 172 of 201 source citations (a roadmap of that article's theorems); arrangement not compared, as no layer is added, removed or reordered.

Research link: the headline targets are the modularity theorems for abelian surfaces over ℚ of Boxer–Calegari–Gee–Pilloni 2025; §4.8 is the odd-theta moduli of Boxer–Calegari–Gee–Pilloni 2021, §10.2, used in the 2–3 switch. Rests on the README Summary and on BCGP25 §9.2 and BCGP21 §10.2 as read.

## Not verifiable

- none

## Source issues

- **Misprint** in BCGP25 at §9.2, paragraph after Definition 9.2.1, p.192: the source cites BCGP21 "Thm 10.2.3" for smoothness and rationality of the twisted space; it should be Proposition 10.2.3 together with Lemma 10.2.4, which treats the twist; affects nothing.

## For the human reviewers

- none
