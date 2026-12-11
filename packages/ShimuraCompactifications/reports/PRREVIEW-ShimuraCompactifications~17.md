# Review of ShimuraCompactifications (pull request #4856 at 90c0e11)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `e022175`. The one finding of the previous review is repaired: the three list lines of §7.36 now cite PadicHodgeTheory §8.5, the section that states the absolute Hodge tensors under the de Rham comparison, and the description agrees with them. The space in §7.36(e) is now named `U_1(ℝ)(−1)`, as in 1.6. No finding remains; one small correction is carried over (not blocking), there is no format note, and nothing is left for a human to decide.

## C01 — §7.35 is the Siegel case of the multichain PEL moduli that PELModuliPartII on `main` asks of this roadmap

Carried over unchanged from the previous reviews. PELModuliPartII on `main` still declares `gap:bad-prime-projectivity` on ShimuraCompactifications for PEL moduli with polarized lattice multichains at bad primes, and the route of §7.35 does not use that the order is `ℤ`. Stated for a PEL datum with a self-dual periodic multichain of `O_B`-lattices, with the Siegel statement as its first Check, the unit would serve both consumers. Offered, not required.

## Previous findings

- R01 — repaired: the *Needs:* line of §7.36 and the Layer 7 Dependencies sentence read "PadicHodgeTheory §§0.5 and 8.5", and the supplier-contract entry "§8.5 (absolute Hodge tensors under the de Rham comparison, …)"; the route already cited §8.5.
- C01 (description gave two numbers for the PadicHodgeTheory section) — repaired: the description now reads "(ShimuraCompactifications, §§0.5 and 8.5, §CR.5.3 and §RG2.1.1, for §7.36, …)", consistent with its sentence on §8.5.
- C02 (multichain generality of §7.35) — not repaired; stands as C01 above (not blocking).
- N01 ("the cone space of `Φ`") — repaired: "whose intersection with the space `U_1(ℝ)(−1)` of `Φ` (1.1 and 1.6) is `σ`"; 1.1 defines `U_1` and 1.6 places `C(X⁰,P_1)` in `U_1(ℝ)(−1)`.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.36 *Needs:*, Dependencies sentence and contract entry: PadicHodgeTheory §8.5 | headings and text of PadicHodgeTheory at this head | §8.4 = relative crystalline comparison over `W(κ)`; §8.5 = absolute Hodge tensors, `1⊗t_p ↦ 1⊗t_dR`, `K` complete discretely valued, characteristic 0, perfect residue field | all four citations in the README (route, *Needs:*, Dependencies, contract) name §8.5; entry's description matches §8.5's title and hypotheses | none |
| 7.36(e), cones `σ′` with `σ′ ∩ U_1(ℝ)(−1) = σ` | Hilbert modular `Res GL₂ ⊂ GSp_{2d}`: `U_1(ℝ)=ℝ^d` diagonal in `U_1′(ℝ)=Sym²(ℝ^d)`; `G=GSp` (identity embedding) | diagonal `diag(a_i)` is positive definite iff all `a_i>0`: positive-definite cone meets `U_1(ℝ)(−1)` in the totally positive cone, the cone of 1.6. Identity: `σ′∩U_1′=σ′`, `Σ=Σ′` | the named space is the one 1.6 puts the cone in; statement consistent | none |
| 8.55 (the one Lean statement; file untouched) | elaboration at this head | one `sorry` warning, line 42; no other message | unchanged | none |

The rows of the previous review for the untouched statements (the route of 7.36(e), 7.35, 7.36(a)–(d), the ReductiveGroupsPartII entry) stand as in the previous review, of `e022175`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.36 | PadicHodgeTheory §0.5 | yes | yes: semistable periods `B_st` | heading "0.5 Maximal periods, logarithms and semistable periods" |
| 7.36 | PadicHodgeTheory §8.5 (*Needs:*, Dependencies, contract entry, route) | yes (added by this pull request) | yes: the de Rham comparison carries `t_p` to `t_dR` over complete discretely valued `K` of characteristic 0 with perfect residue field, which covers `K/K₀` with `K₀=W(𝔽̄_p)[1/p]` | read in full at this head; its four lines changed since `e022175` leave statement and hypotheses as they were |
| 7.36 | the other citations of the changed *Needs:* line (PELModuli M2.8; ShimuraVarieties §P.1, §7.0i, 8.1; NeronModelsAndSemistableAbelianVarieties 3.13–3.14, §5.3; CrystallineCohomology §CR.5.3; AbelianSchemesAndArithmeticModuli §A4.CR.7.2; AdicSpacesPartIII §R2.9; ReductiveGroupsPartII §RG2.1.1; AlgebraicModuliForArithmeticGeometry Layer 6; SchemeAndStackFoundations §§1.1, 1.8, Layer 4) | yes | yes | text of these citations unchanged; rows of the previous review stand |

- Source locators checked against the text: none new; the diff adds no source locator.
- Cross-roadmap citations resolved at this head: PadicHodgeTheory §§0.5, 8.4, 8.5 by heading, §8.5 read in full; internal references 1.1 and 1.6 read.
- Library declarations opened: none; the diff touches no Lean statement and no library name.
- The pull request's text, read from the live description: the table of new units lists "ShimuraCompactifications | §7.35, §7.36" and "PadicHodgeTheory | §8.5"; the supplier sentence names §§0.5 and 8.5; no sentence contradicts this head.
- Record: the diff removes or retitles no heading, layer or item; four lines replaced in place.
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Elaboration of `Suggested.lean`: one `sorry` warning (line 42), nothing else.
- Seeded sample: none of its fifteen targets (0.17, 0.19, 2.1, 2.4, 2.10, 6.15, 6.16, 7.1, 7.10, 8.8, 8.22, 8.24, 8.34, 8.57, 8.58) lies in a changed passage.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties and HodgeTateAndCanonicalSubgroups (scope, as in the previous review), and by object PadicHodgeTheory. Absolute Hodge tensors under the de Rham comparison: PadicHodgeTheory §8.5, cited here. Nothing else is shared by the changed passages; no id this README cites is dropped by an open pull request, and no open pull request conflicts in this folder.

Source independence: changed passages only; the 4 changed lines are a section number in three list lines and the name of a space, with no prose taken from a source (0 passages to compare, 0 shared). Largest share of the README's locators: Pink; contents not compared, since the change adds, removes and reorders no layer.

Research link: §7.35 is the chain-level Siegel moduli scheme in which Kisin–Pappas–Zhou (2026, Theorem 7.1.8) form parahoric Hodge-type models; §7.36 is Madapusi Pera's (2019) compactification of normalized Hodge-type models, with its local theorem and component corollary, used by ShimuraVarietiesPartII for irreducible special fibres. Rests on the README and on MP19 pp. 3, 57–63 and 73.

## Not verifiable

- The fifteen targets of the seeded sample lie in untouched text; none falls in the changed passages, and their locators were not opened in this review of the change.

## Source issues

- **Misprint** in MP19 at Proposition 1.3.5(1), p. 14: the source says the weight-one step of the log Dieudonné crystal is the Dieudonné crystal of the semi-abelian part; it should be that the quotient by the weight-zero step is, as A.1.10 uses it; affects nothing.

## For the human reviewers

- none
