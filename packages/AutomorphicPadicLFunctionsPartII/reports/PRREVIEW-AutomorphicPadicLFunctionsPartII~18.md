# Review of AutomorphicPadicLFunctionsPartII (pull request #4629 at 2722446)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `279a23c`, and a check of the pull request's title and description against this head. The change makes §5.9 and the summary derive the criticality of Res_(L/ℚ)M(χ) at 0 from the Hodge types of PeriodsAndSpecialValues PS.1.9 and the criterion of PS.1.3, in place of assuming it; the derivation is correct, and the description states it. There is no finding and no small correction; two format notes are carried, neither blocking. Nothing is left for a human to decide.

## N01 — Repeated entries in two Dependencies lines

The Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` more than once and PadicMeasuresIwasawaAlgebras as three items (§1.2, §2.1, §3.1). The Layer 5 Dependencies (line 874) list both "GlobalNumberFields Layers 9–10" and "GlobalNumberFields Layers 2, 7 and 9". Each could be one entry.

## N02 — Untouched text: two locator slips in §6.1 and §7.3

§7.3 (line 1057) cites "(5.5.9)–(5.5.11), pp.71–72"; all three equations are on printed p. 72. §6.1 (line 884) cites "Propositions 5.4–5.6"; 5.5 is a Lemma: "Proposition 5.4, Lemma 5.5 and Proposition 5.6" would be exact.

## Previous findings

The previous review (this pull request at `279a23c`) had no finding. Its remarks against this head:

- C01 (criticality assumed in §5.9 although it follows) — repaired: line 854 reads "0 is critical for Res_(L/ℚ)M(χ): by PS.1.9 its Hodge types are (−α_σ,β_(conj∘σ)) for σ∈Σ and their transposes, and −α_σ<0≤β_(conj∘σ)"; line 13 and the description follow. No new problem.
- N01 (repeated Dependencies entries) — not repaired: lines 874 and 1262 unchanged. Carried as N01.
- N02 (two locator slips) — not repaired: lines 884 and 1057 unchanged. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §5.9, line 854: 0 is critical for Res M(χ) when χ is critical for Σ | general α≥1 on Σ, β≥0 on barΣ; L=E=ℚ(i), χ((λ))=λ⁻⁴; β=0 boundary | PS.1.9 type at σ∈Σ: (μ(σ),μ(c∘σ))=(−α_σ,β_cσ); PS.1.3: p<m≤q; −α_σ<0≤β_cσ. ℚ(i): (−4,0),(0,−4), critical −3..0 | Holds, also at β=0; none |
| §5.9: "and their transposes" exhausts the Hodge types | Σ lifted from a CM type of K (§0.1) | conj∘σ restricts to the conjugate on K, so Hom(L,ℂ)=Σ⊔conj∘Σ; at σ′=c∘σ type (β_cσ,−α_σ); no diagonal block since −α<β | Complete; none |
| §5.9 negative control (third Check) | χ′((λ))=barλ⁻⁴, Σ={σ} | μ′(σ)=0, so α=0 on Σ: not critical for Σ; the derivation's hypothesis α≥1 fails, as the Check says | Consistent with the new sentence; none |
| Summary, line 13: "0 is critical … because χ is critical" | definition of critical at line 7 | line 7: α≥1 on Σ, β≥0 on barΣ, the two inequalities the derivation uses | Same statement as §5.9; none |
| Opening of §5.9: "χ critical for Σ as in §5.8" | §5.8's hypothesis line | §5.8 assumes critical χ, μ=N*(β₀−α₀), α₀≥1, β₀≥0; pulled-back indices: α≥1, β≥0 | Hypotheses cover the use; none |

The rows for the statements this change does not touch stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.9 (changed sentence) | PeriodsAndSpecialValues PS.1.9 | yes, at this head | yes | first interface bullet: H_σ(M(χ))⊗ℂ has Hodge type (μ(σ), μ(c∘σ)); the Res bullet gives ⊕_σ H_σ |
| §5.9 (changed sentence) | PeriodsAndSpecialValues PS.1.3 | yes | yes | "a real off-diagonal pair p < q allows exactly p < m ≤ q" |
| §5.9 (unchanged clause of the changed line) | PeriodsAndSpecialValues PS.0.4 | yes | yes | plus period; as in the previous review |

- Change since `279a23c`: three README lines (summary line 13, the opening and the second paragraph of §5.9). No heading, layer, item, *Needs:* line, source locator or Lean declaration changed; against the base 24 lines, 0 layers removed, retitled or added.
- Stale text searched for: no sentence of the README or of the `Suggested.lean` docstring still calls criticality of the restricted motive an assumption (the contract paragraph for PeriodsAndSpecialValues says only what §5.9 takes).
- Seeded sample: none of the fifteen targets lies in a changed passage (§5.9 is not among them).
- Cross-roadmap citations resolved: 3 rows above; PeriodsAndSpecialValues did not change since `279a23c` and is earlier in the merge order.
- Dependency check output: `depcheck: 32 roadmaps, 132 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean` with `lake env lean`: only the two `sorry` warnings (lines 67 and 91). Automatic checks: all passed.
- Title and description against this head (the full paragraph for this folder was read in the pull request's live description): "no layer is divided" (0 headings changed); the four §AG2.0.4 citations are at lines 1202, 1262, 1285 and 1331; the §PS.1.9 citations stand in §5.9, its *Needs:*, Layer 5's Dependencies, Scope and ownership and the contract, and the summary names the supplier; the last sentence, that §5.9 "no longer assumes the criticality of the restricted motive" and derives it, is what lines 852–854 and 13 show. No section, headline or declaration is removed; no supplier is added or dropped.
- Overlaps: one other open pull request changes this README and merges cleanly; no cited id is dropped anywhere.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, BeilinsonFlach; nothing shared. The first two consume this roadmap and BeilinsonFlach is disjoint; Hecke motives of algebraic Hecke characters are owned by PeriodsAndSpecialValues §PS.1.9 alone and cited here.

Source independence: changed passages only; the changed sentences are a derivation from two supplier sections with no source wording, so 0 passages were set beside a source; largest share KS-v4, 56 of 59 parenthesised source locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for p-ordinary CM types (Theorem 5.27). Rests on the README's references and on KS-v4 as read in an earlier review.

## Not verifiable

- The description's counts for the whole pull request and its entries for the other folders were not recounted; only the title, the opening paragraphs and the paragraph on this folder were checked.

## Source issues

- none

## For the human reviewers

- none
