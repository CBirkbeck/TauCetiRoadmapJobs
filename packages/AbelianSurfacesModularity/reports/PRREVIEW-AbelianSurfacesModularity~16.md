# Review of AbelianSurfacesModularity (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `b1afaa5`. The change replaces the declared ShimuraVarieties contract on prime-to-level monodromy with a citation of ShimuraVarieties §8.24, in the *Needs:* line of §4.8 and in the supplier contracts. §8.24 exists at this head and gives what §4.8 uses (g = 2, N = 3, ℓ = 2, degree 720 = |S₆|), and the dependency check, the build and the §4.8 locators all hold. No finding, so the change is accepted; there are two small corrections (one on the new contract sentence, one on untouched text), no format notes, and nothing for a human to decide.

## C01 — The new contract sentence for ShimuraVarieties §8.24 leaves out the fixed pairing value ζ′ and the field ℚ(ζ, ζ′) that the cover is defined over

A reader who takes the sentence at face value for ℓ ≥ 3 may think the cover of the chart over ℚ(ζ) has group Sp_(2g)(𝔽_ℓ). It does not: without a fixed value ζ′ it is a GSp_(2g)(𝔽_ℓ)-torsor with ℓ − 1 geometric components. In the supplier contracts (line 1220), the sentence says that "adjoining symplectic level ℓ with prime ℓ not dividing N gives a geometrically connected cover with group Sp_(2g)(𝔽_ℓ)". §8.24 states this for the scheme of level-ℓ structures with Weil-pairing value a fixed primitive ζ′, as a cover of the chart base-changed to ℚ(ζ, ζ′). Its third Check computes the two geometric components at ℓ = 3 when ζ′ is not fixed. Section 4.8 uses only ℓ = 2, where ζ′ = −1 lies in ℚ, so no stated result is affected. The fix could be to write "adjoining symplectic level-ℓ structures with fixed Weil-pairing value ζ′ gives, over ℚ(ζ, ζ′), a geometrically connected cover with group Sp_(2g)(𝔽_ℓ)".

## C02 — Untouched text: the README cites sources by line numbers of a private text extraction (195 locators, in every layer and in the References)

These numbers point at nothing in the published or arXiv text, so a reader cannot use them. For example, in §4.8 the README cites "BCGP25 Definition 9.2.1 and following paragraphs, p.192, line 8856". In the extraction of BCGP25 arXiv v1, line 8856 is the line where Definition 9.2.1 begins. The sentence opening the References ("Line locators use the numbered legal extractions…") confirms what they are. Every such locator already has its theorem or section number, and usually its printed page, so a separate pull request could simply drop the "line N" and "lines N–M" parts and that sentence. This pull request does not touch these passages.

## Verified sound

| Statement | Instances tried | Values computed (README / supplier or source) | Result | Change |
|---|---|---|---|---|
| §4.8 *Needs:* now cites ShimuraVarieties §8.24 (changed) | g=2, N=3, ℓ=2 | 2∤3; ζ′=−1∈ℚ; \|Sp₄(𝔽₂)\|=2⁴·3·15=720=6!=\|S₆\|; [S₆:S₅(b)]=6 = deg P→B in §4.8 | provides the connectedness §4.8 uses | none |
| Contract sentence for §8.24 (changed) | g=1,N=3,ℓ=2; g=2,N=4,ℓ=2; g=2,N=4,ℓ=3 | Γ(3)↠SL₂(𝔽₂) (CRT), degree 6; ℓ∣N splits into 720 copies (excluded); ℓ=3: Sp₄(𝔽₃) order 51840 connected, GSp₄ version 2 components | true with ζ′ fixed over ℚ(ζ,ζ′) | C01 |
| §8.24 first assertion as consumed (chart connected) | N=3 | φ(3)=2 fibres of w₃ ↔ 2 components of M₃⊗ℂ; agrees with §8.24's own "two geometric pairing components" example | holds | none |
| §4.8 marked Torelli locus (sampled, affected) | BCGP21 Def 10.2.2, Prop 10.2.3, Lemma 10.2.4; BCGP25 Def 9.2.1, Cor 9.3.6 proof | S₆≅PSp₄(𝔽₂) cover, S₅ point stabiliser, printed pp.269–271 ✓; Def 9.2.1 p.192 ✓; Kisin open ball → dense Mw₂, p.202 ✓; similitude ε⁻¹ = README multiplier ε̄⁻¹ | locators and hypotheses agree | C02 (line numbers) |
| §4.8 Checks touched by the cover | branch points; differentials; degrees | (x²+1)(x²+2)(x²+3): roots ±i,±i√2,±i√3, 0 real; 1, x, x² times (dx/y)² independent; 720/120=6; [S₅(b):1]=120 | all true | none |
| Headline theorems (§0.3, Layer 3, §4.10, §§5.2–5.3, Layer 6, §§7.1–7.3, §8.1, §§9.3–9.4) | Suggested.lean at base and head | 0 declarations at both; docstring lists the 8 headline groups as not statable; diff changes 0 Lean lines | unchanged | none |

- Downstream use: not run in full (review of a change). The one clause the change re-sources is geometric connectedness of B(2)(ρ̄)→B(ρ̄) with group S₆ in §4.8. It is provided by ShimuraVarieties §8.24 at g=2, N=3, ℓ=2, ζ′=−1, base-changed to F̄; geometric connectedness passes to the twist.
- Record: 10 layers at the merge base and at this head; 0 headings or layer ids removed, retitled or added; 0 Lean declarations changed. The one item removed is the contract text of `gap:siegel-prime-to-level-monodromy`, now a citation.
- Source locators checked against the text: 6 (BCGP21 Definition 10.2.2 and the paragraph after it, p.269; Proposition 10.2.3, p.270; Lemma 10.2.4, pp.270–271; BCGP25 Definition 9.2.1, p.192; proof of Corollary 9.3.6, p.202).
- Cross-roadmap citations resolved: 12, namely ShimuraVarieties §§1.2, 5.0, 8.24 (head) and the inputs of §8.24, ShimuraVarieties §§0.5, 0.6, AdelicAlgebraicGroups §4.2, ReductiveGroups §9B.5, AbelianSchemesAndArithmeticModuli §§A3.5, A3.7, A3.8, ComplexComparisonPartII §C4.5 (main). ShimuraVarieties is line 114 of the merge order; this roadmap is line 437.
- Other open pull requests that edit this README (#4628, #4629, #4856): none has a hunk at the two changed lines (575, 1220), so the heads do not conflict in this folder.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII (scope and ownership). None states Siegel prime-to-level monodromy or odd-theta moduli. AbelianSchemesAndArithmeticModuli A3.8 has full level with no symplectic condition and no monodromy statement. Owner of the re-sourced object: ShimuraVarieties §8.24 alone; nothing shared.
- Dependency check: `depcheck: 34 roadmaps, 185 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all substance and form checks pass. `lake env lean` on Suggested.lean: exit 0, no messages (the file declares nothing, so there are no `sorry` warnings); the `#check @name` comparison has nothing to compare.

Source independence: changed passages only. 2 changed passages and the 3 §4.8 passages whose locators were checked were compared with 2 sources (BCGP21, BCGP25); no wording is shared beyond forced terms. Largest share BCGP25, 172 of 201 source citations (a roadmap of that article's theorems). Arrangement not compared: no layer added, removed or reordered.

Research link: the headline targets are Theorems A and B and the bad-reduction-at-2 theorem of Boxer–Calegari–Gee–Pilloni 2025 (modularity of abelian surfaces over ℚ). §4.8 is the odd-theta moduli of Boxer–Calegari–Gee–Pilloni 2021 §10.2 used for the 2–3 switch. Rests on the README Summary, BCGP25 §9.2 and BCGP21 §10.2.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap under review (so that no file elsewhere in the repository slips in unreviewed), when run without the list of roadmap folders this pull request carries, flagged the 22 other roadmap folders it adds or revises; each of them is one of this pull request's own roadmaps with a review of its own, so none is a change outside it.

## Source issues

- **Misprint** in BCGP25 at §9.2, after Definition 9.2.1, p.192: the source cites BCGP21 "Thm 10.2.3" for P(ρ) being smooth and rational; it should cite BCGP21 Proposition 10.2.3 (untwisted P over ℚ) together with Lemma 10.2.4 (rationality of the twist P(ρ)); affects nothing.

## For the human reviewers

- none
