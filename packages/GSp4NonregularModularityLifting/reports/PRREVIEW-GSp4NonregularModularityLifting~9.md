# Review of GSp4NonregularModularityLifting (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review of 150 changed lines since `4276caa`: the README drops its 81 locators into a numbered text extraction and, in seven places, puts a theorem, section, equation or printed page where only a line number stood. I read each of the seven replacements in P12, CG20 and BCGP25 at its locator and all are right; no statement, *Needs:* line or Lean declaration changed, and the pull request's title and description agree with this head. No finding remains in this folder; two earlier points are deferred to AutomorphicGaloisRepresentationsPartII. One small correction on untouched text is carried over, not blocking, and there is no format note. One question about BCGP25's publication status is left to the human reviewers.

## Deferred findings

- D01 — stands
- D02 — stands

## C01 — Untouched text: Exact supplier contracts, the 19 "What … must provide" paragraphs (lines 1514–1640)

These contracts are on `main`, and sections of this README rest on them: the monodromy clause of §2.9 cites "SmoothRepresentationsOfLocalGroups SR.4.5 (the pure-monodromy uniqueness contract)" (line 1628), which SR.4.5 does not state at this head, so that clause is as conditional as §2.6. In a separate change each contract would be stated in its supplier as a new section at the end of the layer whose subject it is, and cited; for the pure-monodromy uniqueness of BCGP25 Remark 1.8.20, the end of ArithmeticGaloisRepresentations Layer 2, whose §2.6 defines purity of Weil–Deligne representations, is a natural place.

## Previous findings

- C01 (19 inherited contracts) — not repaired: untouched text, "What SmoothRepresentationsOfLocalGroups must provide (the refinement-line contract)" and 18 more; carried as C01 above.
- C02 (§2.5 and the regular-weight input over F⁺) — not repaired: deferred (D02)
- C03 ("<source> line N" locators) — repaired: none is left; for example §7.3 now reads "CG20 prints Theorem 7.11 with p−2>a (p.853); its proof uses only the section's standing bound p>a−2 (§7.2, p.851)", and the References no longer mention an extraction.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: "P12 §3.2 and Theorem 3.4, p.13; Definition 5.3, p.20" | P12 lines 639–668 and 976–988; κ=(k₁,k₂), a=k−3 | §3.2: iκ=(0,−a₂−1,−a₁−2,−w)=(0,2−k₂,1−k₁,3−k₁−k₂); Thm 3.4 diagonal χ^(−a₂−1) etc., printed p.13; Def. 5.3 λr\|Ip=χ^(−ir), printed p.20 | locators and both sign prescriptions as the README says; κ=(2,2) gives (0,0,−1,−1) | none |
| §7.3 remark: "Theorem 7.11 with p−2>a (p.853) … standing bound p>a−2 (§7.2, p.851)" | CG20 lines 1986–1998, 2056–2058; article page n is printed 800+n | Thm 7.11 on page 53 states p−2>a; §7.2 on page 51 assumes p>a−2 twice; a even, p odd, p−1>a ⇒ a≤p−3<p−2 (p=7: a≤4<5) | as stated | none |
| §8.3 Check: image SL₂(𝔽_p)²⋊ℤ/2 "(proof of Example 4.11, p.819)" | CG20 lines 730–757; p=5 | proof of Example 4.11 on page 19 gives that image over ℚ(ζ_{p^m}); order 2·120²=28800 against \|Sp₄(𝔽₅)\|=9360000 | locator right, proper subgroup | none |
| §11.3 route: "BCGP25 equation (7.5.6) and Lemma 7.5.8, p.176" | BCGP25 lines 8085–8098 | (7.5.6) is the E-dimension of (M/q′M)[1/p] for q′ the kernel of RS→O; Lemma 7.5.8 states dimension 1; both under the running head of p.176 | locator right; O-valued-point case as the README says | none |
| SmoothRepresentationsOfLocalGroups refinement-line contract: "especially p.177" | BCGP25 pages 176–177 | Lemma 7.5.8 begins p.176; its proof runs onto p.177, where Proposition 7.5.10 begins | right | none |
| Seeded sample, locators left after the edit | labels located in the texts | CG20: §6.3 840–841, §6.4 844, Rem. 6.5 837, Thm 6.13 841, Thm 7.2 847, Ass. 7.7–Lem. 7.9 851, Thm 5.1 822, Prop. 8.9 861, Thm 8.13 864, Lem. 8.15–8.17 867–868, Prop. 8.25 876, Thm 9.1 878; P20 Thm 5.3.1 p.25; P12 Thm 7.1 p.36, Thm 7.2 and §7.3 p.37; BCGP25 Prop. 7.5.1 174, Lem. 7.5.2 and Prop. 7.5.3 175, Def. 7.5.7 176, Prop. 7.5.10 177, Thm 7.5.11 179, Thm 4.12.4 113, Rem. 4.12.5–6 114, Thm 5.7.14 134, Thm 6.3.4 148 | every page lies in the range the README gives | none |
| Deferred D01, D02 | AutomorphicGaloisRepresentationsPartII at this head against `main` | folder identical to `main`; "Ordinary `GSp₄` triangular shape" (AG2.6.40) still under CG Proposition 6.8(4), over ℚ | both stand | none |

The rows for the untouched statements stand as in the previous review, of `4276caa`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| contracts, line 1626 | SmoothRepresentationsOfLocalGroups SR.4.5 (refinement-line contract) | section yes; the contract only in this README | no | inherited from `main`; C01 |
| contracts, line 1634 | OrdinaryAutomorphicFormsAndModularityLiftingPartII §§1.3, 2.1–2.2, 3.1–3.2, 4.7–4.8 | yes, all seven headings | yes: near adequacy, dyadic ordinary Hecke algebra and Hida theory, the ordinary global problem and dimension bound, finiteness and dyadic reduced R=T | only the locator changed |
| contracts, line 1638 | OrdinaryAutomorphicFormsAndModularityLiftingPartII §§5.2, 5.4–5.6, 6.3–6.4 | yes, all six headings | yes: GSp₄-reasonableness, seed data, selected problems, Hida–Hecke representation, symplectic reduced R=T and finiteness | only the locator changed |
| contracts, line 1646 | OrdinaryAutomorphicFormsAndModularityLiftingPartII §1.2 | yes | yes: Thorne's complex and the dyadic dual Selmer group | only the locator changed |
| contracts, line 1653 | PotentialAutomorphyInfrastructurePartII, "Strong residual oddness at a real place (p = 2)" | yes | yes: the same definition for perfect k of characteristic 2, n even, F imaginary CM | only the locator changed |

- Source locators checked against the text: 7 replaced locators (P12 §3.2, Theorem 3.4, Definition 5.3; CG20 Theorem 7.11, §7.2, proof of Example 4.11; BCGP25 (7.5.6) with Lemma 7.5.8) and 30 labels of the seeded sample and the contract lines, in CG20, P20, P12 and BCGP25. The other 68 edits delete a line number beside a theorem and page that stay.
- Cross-roadmap citations resolved at this head: 16 sections in three suppliers (table above), and AG2.6.39–AG2.6.42 of AutomorphicGaloisRepresentationsPartII for the deferred points.
- Record: 12 layers at the merge base, 12 at the head, none retitled; one heading added against `main` (§2.9), none removed; since `4276caa` no heading, *Needs:* line or statement changed.
- Automatic checks: the worker's all passed (19 supplier contracts inherited from `main`, noted once as C01). `lake env lean` on the unchanged `Suggested.lean`: no output, exit 0; it has no named declaration, so there is no signature to compare and no one-tactic probe to run. Dependency check: `depcheck: 36 roadmaps, 171 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Title and description, read in full: "In GSp4NonregularModularityLifting, besides §2.9 and its list entries, source locators cite theorems and printed pages, not extraction line numbers" is what the folder's change against `main` shows (one heading added, no layer or declaration changed); the table of new units lists §2.9; "README files (51) and seven Lean files" matches the 51 README files and 7 Lean files the pull request changes. Nothing the head contradicts, nothing about this folder left unstated.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, PadicFamiliesPartII, AutomorphicBundlesPartII, AbelianSurfacesModularity, GL2ModularityLiftingPartII, AlgebraicModularFormsAndSerreWeightsPartII; nothing shared. No id this README cites is dropped by an open pull request, and this pull request drops none; the three other open pull requests that touch the tree do not conflict in this folder.
- Source independence: changed passages only; 7 passages (the replaced locators and the sentences that carry them) compared with 3 sources (P12, CG20, BCGP25), none shared; largest share CG20, as in the previous review; contents not compared again, since no layer is added, removed or reordered.
- Research link: §2.9 is the local–global compatibility at p for ordinary weight-two GSp₄ representations that Boxer–Calegari–Gee–Pilloni (2025, Theorem 1.8.17, Remarks 1.8.15 and 1.8.20) use for modularity of abelian surfaces; the headlines are those of Calegari–Geraghty (2020), Pilloni (2012) and BCGP (2025). Rests on the README Summary and BCGP25 §1.8.

## Not verifiable

- none

## Source issues

- **Misprint** in BCGP25 at Remark 1.8.15, p. 13: the source says the twisting character carries the inverse absolute value of ρν^(−3/2) and is unit-valued; it should carry the absolute value itself (|p| = p⁻¹), which alone is unit-valued and reproduces (1.8.14); affects nothing.

## For the human reviewers

- **Scope/licence.** §2.9 rests on BCGP25, as do the Layer 10–11 headlines; the README's References cite it as arXiv:2502.20645v1 with no journal reference, so whether it is refereed was not settled here.
