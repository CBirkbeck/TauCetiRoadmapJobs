# Review of ShimuraVarietiesPartII (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `37fb632`: accepted, with no finding, no small correction and no format note. The three citations of the smooth charts through rational points now name AlgebraicModuliForArithmeticGeometry §7.10.5, which is where that unit stands at this head and states what §6.3 uses; Scope and ownership no longer gives the descent theorem of §0.6 a second home, and the description now names the two further theorems of §0.6. Nothing is left for a human to decide.

## Deferred findings

- D01 — resolved: the branch has merged main, whose §7.10.3 is Picard flatness; the unit used here is §7.10.5 at this head and all three citations name it.

## Previous findings

- C01 of the previous report — repaired: the closing sentence of the first paragraph of Scope and ownership is gone; the paragraph ends "…with their Frobenius classes in Conj(G) (Layer 7)." and §0.6 is the one owner.
- C02 of the previous report — repaired: the description now reads "and the semistable case by Faltings's comparison and descent and closed-point faithfulness for convergent isocrystals that its proof uses; the References gain Faltings 2002 and Ogus 1984."

## Verified sound

| Statement | Instances tried | Roadmap side | Source / supplier / computed side | Result |
|---|---|---|---|---|
| §6.3 curves over the original residue field (its *Needs:* line changed) | read against KZ Corollary 5.2.7 and the proof of Proposition 5.3.5; 𝒳=Spec k; 𝒳=BG, G smooth over F_q; chart Spec Q(√2)→Spec Q | curve C/F_q smooth, geometrically connected, c∈C(F_q) over x, dense open into a higher stratum; presentation keeps F_q | `KZ` lines 2322–2350 (pp.52–53): same statement, chart with an F_q-point, then the same-field curve; lines 2411–2412 (p.54) top stratum. Spec k: Y=Spec k. BG: Y=Spec F_q. Q(√2): no Q-point, §7.10.5 gives Y=Spec Q | agrees; the supplier's "a chart fixed in advance need not have a k-point" is the right caution |
| Supplier contract for §7.10.5 (line 1460) | hypotheses compared clause by clause | quasi-separated, locally of finite type over k, x∈𝒳(k); affine Y smooth over 𝒳 with a k-point over x; Y smooth over k when 𝒳 is | §7.10.5 at this head: k any field, 𝒳 quasi-separated, affine Y, y∈Y(k), f(y)≅x, Y smooth over k when 𝒳 is | contract is a special case of the unit; hypotheses cover the use with k=F_q |

The rows for statements the change does not touch stand as in the previous review, of `37fb632`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 | AlgebraicModuliForArithmeticGeometry §7.10.5 | yes | yes | "Smooth charts through rational points": quasi-separated stack over any field, affine smooth chart with a rational point over the given one |
| §6.3 | GeometricSatakeAndFusionPartII §§3.1, 7.6, 7.9 and 5.5 | yes | yes | unchanged citations; headings rechecked at this head (canonical models, general normal minuscule models, irreducible special fibres, same-residue-field curve theorem) |
| §6.3 | LefschetzPencilsAndVanishingCyclesPartII §2.4 | yes | yes | unchanged citation; "The same-field curve through a smooth rational point" |
| Layer 6 Dependencies | AlgebraicModuliForArithmeticGeometry §7.10.5 | yes | yes | as for §6.3 |
| Layer 6 Dependencies | GeometricSatakeAndFusion Layer GS0; GeometricSatakeAndFusionPartII §§3.1, 7.6, 7.9, 5.5; ReductiveGroupsPartII §RG2.3; LefschetzPencilsAndVanishingCyclesPartII §2.4 | yes | yes | unchanged citations; headings rechecked at this head |
| Supplier contracts | AlgebraicModuliForArithmeticGeometry §7.10.5 | yes | yes | the contract sentence matches the unit; the supplier's list of consumers names this roadmap for §7.10.5 |

- Source locators checked against the text: 3, all of the seeded target "6.3 Curves over the original residue field", the only sampled target in the changed passages. KZ Proposition 5.2.3 (p.49, `KZ` line 2169), Corollary 5.2.7 (pp.52–53, lines 2322–2350), proof of Proposition 5.3.5 (p.54, lines 2395–2412); the page markers of the extraction agree with the printed pages.
- Library declarations opened at the pin: none; the change names none.
- Cross-roadmap citations resolved: 10 sections in 5 roadmaps (the table above). No other roadmap folder of this head cites §7.10.4 or §7.10.5 of AlgebraicModuliForArithmeticGeometry under a stale number; no citation of this README is unresolved.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Dependency check: `depcheck: 24 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Change against `main`: no heading, layer or Lean declaration removed (0 of 8 layer ids lacking or retitled). The files changed outside the folder since `37fb632` come from the merge of main into the branch; against main the pull request changes only its own roadmap folders.
- Pull request text: the description's paragraph on this folder names §7.10.5 and §7.10.4 as this head has them, and its sentence on §0.6 matches the head; the title is unchanged and still describes the change.
- Overlaps: one other open pull request changes this roadmap's folder and merges cleanly with this one; no id cited here is dropped by an open pull request, and none is defined only by an open revision.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, ReductiveGroupsPartIII; nothing shared in the changed passages.

Source independence: changed passages only; 1 passage (the statement of §6.3, whose *Needs:* line changed) compared with 1 source (KZ), none shared; largest share KZ, as in the previous review; contents not compared, no layer added, removed or reordered.

Research link: §4.13 is the Tate comparison of Kisin–Madapusi Pera–Shin (HT Corollary 2.1.9, 2021), whose stable centralizers ReductiveGroupsPartIII §3.9 supplies; it feeds the ℓ-independence theorem of Kisin–Zhou (KZ Theorem 5.1.4, 2024), §7.6 here. Rests on the README Summary and HT §2.1.

## Not verifiable

- Ogus 1984, Theorems 4.1 and 4.6 (untouched by this change): the text is behind a paywall and is cited by its locator, as in the previous review.

Automatic checks set aside as false positives: a run of the checks by hand reports the pull request's other roadmap folders as changes outside the folder; they are the pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- none
