# Review of AutomorphicPadicLFunctionsPartII (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `2722446`, so this round checked the pull request's title and description against this head, the two supplier sections the roadmap's change rests on (PeriodsAndSpecialValues §PS.1.9 and AutomorphicGaloisRepresentationsPartII §AG2.0.4) as they stand now, and the scope. The description's paragraph on this folder states every change the folder makes against main and nothing the head contradicts. There is no finding and no small correction; two format notes are carried, neither blocking. Nothing is left for a human to decide.

## N01 — Repeated entries in two Dependencies lines

The Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` more than once and PadicMeasuresIwasawaAlgebras as three items (§1.2, §2.1, §3.1). The Layer 5 Dependencies (line 874) list both "GlobalNumberFields Layers 9–10" and "GlobalNumberFields Layers 2, 7 and 9". Each could be one entry.

## N02 — Two locator slips in §6.1 and §7.3

§7.3 (line 1057) cites "(5.5.9)–(5.5.11), pp.71–72"; all three equations are on printed p. 72. §6.1 (line 884) cites "Propositions 5.4–5.6"; 5.5 is a Lemma: "Proposition 5.4, Lemma 5.5 and Proposition 5.6" would be exact.

## Previous findings

The previous review (this pull request at `2722446`) had no finding and no small correction. Its remarks against this head:

- N01 (repeated Dependencies entries) — not repaired: lines 874 and 1262 unchanged. Carried as N01.
- N02 (two locator slips) — not repaired: lines 884 and 1057 unchanged. Carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §5.9, line 854: 0 is critical for Res_(L/ℚ)M(χ), against PS.1.9 and PS.1.3 as they read at this head | general α≥1 on Σ, β≥0 on barΣ; L=E=ℚ(i), χ((λ))=λ⁻⁴; boundary β=0 | PS.1.9 type at σ∈Σ: (μ(σ),μ(c∘σ))=(−α_σ,β_(c∘σ)); PS.1.3: p<m≤q; −α_σ<0≤β. ℚ(i): (−4,0),(0,−4), critical −3..0, as PS.1.9's own Check says | Holds, also at β=0; none |
| §5.9 third Check (negative control) | χ′((λ))=barλ⁻⁴, Σ={σ} | μ′(σ)=0, so α=0 on Σ; type at σ is (0,−4), transposed pair (−4,0) sits at c∘σ, not on Σ: not critical for Σ | Consistent; none |
| Contract for §AG2.0.4 (line 1331): value χ(v) at arithmetic Frobenius is r_(p,ι)(χ)⁻¹ | PS.1.9's second interface bullet; M(N_ℚ) | §AG2.0.4 and PS.1.9: uniformizers ↦ geometric Frobenius, acting by χ(v); so arithmetic Frobenius ↦ χ(v) is the inverse. N_ℚ: geometric Frob_p ↦ p, ℚ(−1) | Same convention in both suppliers; none |

The rows for the statements this round does not touch stand as in the previous review, of `2722446`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.9 | PeriodsAndSpecialValues PS.1.9 | yes, at this head (the last unit of Layer PS.1) | yes | Hodge type (μ(σ), μ(c∘σ)); Res_(F/ℚ)M(χ) with Betti realization ⊕_σ H_σ; tensor, Tate-twist, finite-order and norm-pullback bullets |
| §5.9 | PeriodsAndSpecialValues PS.1.3 | yes | yes | "a real off-diagonal pair p < q allows exactly p < m ≤ q" |
| §5.9 | PeriodsAndSpecialValues PS.0.4 | yes | yes | Deligne's plus and minus periods |
| §8.3, Layer 8 Dependencies, Scope and ownership, supplier contract | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on main and at this head, under the title quoted | yes | the ℓ-adic character with geometric normalization of the Artin map |

- Change since `2722446`: 0 lines in the folder. PeriodsAndSpecialValues changed by 19 lines, each a relabelled citation of MotivesAndAlgebraicCycles (MC.2 → §§2.1–2.8) in *Needs:* and Dependencies lines; the statements of PS.0.4, PS.1.3 and PS.1.9 are as the previous review read them.
- Title and description against this head: the paragraph on this folder was read in full. "No layer is divided" (0 headings changed against main); the §AG2.0.4 citations are at lines 1202, 1262, 1285 and 1331; the PS.1.9 citations are at lines 854, 866, 874, 1289 and 1387, and the summary (line 13) names the supplier and states criticality as a consequence; no `gap:` token or "must provide" remains in the README; the description's account of §PS.1.9 (rank-one M(χ), geometric Frobenius by χ(v), Hodge types (μ(σ), μ(c∘σ)), the four comparison identities, restriction of scalars, the Dependencies and contract additions) matches PeriodsAndSpecialValues at this head. No section, headline or Lean declaration is removed; the one supplier section added is stated.
- Record against the merge base: 9 layers, none removed, retitled or added; 24 lines changed, all citations or the §5.9 passage.
- Seeded sample: no sampled target lies in a changed passage (nothing changed).
- Dependency check output: `depcheck: 41 roadmaps, 145 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration of `Suggested.lean` with `lake env lean`: only the two `sorry` warnings (lines 67 and 91). Automatic checks: all passed.
- Overlaps: one other open pull request changes this README and merges cleanly; no cited id is dropped anywhere; §PS.1.9 is added by this pull request alone.
- Scope evidence: BKO-2021's venue read from the article's own first pages (Annals of Mathematics 194 (2021), 943–966); the Kings–Sprang journal reference read on the arXiv record of 1912.03657.

Overlap check: read ModularIwasawaMainConjecturesPartII, NonordinaryCMSpecialValues, BeilinsonFlach; nothing shared. The first two consume this roadmap and BeilinsonFlach is disjoint; Hecke motives of algebraic Hecke characters are owned by PeriodsAndSpecialValues §PS.1.9 alone and cited here.

Source independence: changed passages only; nothing changed in the folder since `2722446`, so 0 passages were set beside a source; largest share KS-v4, 56 of 59 parenthesised source locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for p-ordinary CM types (Theorem 5.27). Rests on the README's references and on KS-v4 as read in an earlier review.

Scope: mainstream mathematics — number theory; headline targets are Kings–Sprang, Annals of Mathematics 202 (2025), 1–109 (journal reference read on the arXiv record); Katz's measure as in Hida–Tilouine, Ann. Sci. ENS 26 (1993) uses them; no cited author matches the pull request's author; builds on Mathlib's CM fields and measures.

## Not verifiable

- The description's counts for the whole pull request and its entries for the other folders were not recounted; only the title, the opening paragraphs and the paragraph on this folder were checked.
- The Hida–Tilouine venue is taken from the README's reference entry; its Numdam page was not opened this round.

## Source issues

- none

## For the human reviewers

- none
