# Review of PurityForFlatCohomology (pull request #5331 at b4576c7)

**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `5797591`, and a reading of the title and description against this head. The previous review had no finding; its three small corrections on §3.8 and on the *Needs* lines of §§3.4 and 3.6 are repaired, and the new fourth item of §3.8 (invariance of `A` modulo `(a_1^n, …, a_r^n)` under henselization) is true, its exponent `m = r(n − 1) + 1` is the right one, and its route closes from PrismaticCohomologyPartIII §6.34 and a pinned Tau Ceti declaration. The title and description agree with the head. Accepted with one small correction (three supplier gaps inherited from `main`) and one format note, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: three supplier gaps inherited from `main` remain in Exact supplier contracts

`gap:ci-defect-additivity` (line 721), `gap:regular-tower-tilt` (line 801) and `gap:prismatic-dieudonne-perfectoid` (line 820) are still "must provide" contracts, addressed to DerivedDeRhamCohomology §0.21, PerfectoidQuotientsPartII §Q10.1 and PrismaticCohomologyPartII Layer 4, so three statements that Layers 5 and 6 use have no owner yet. A separate pull request would state each in its supplier as a new section at the end of the layer named and cite it, or state it here where it is special to this roadmap.

## N01 — The overview does not mention §§3.8–3.9

The Layer 3 row of the layer table (line 28) and the Layer 3 sentence of "How to read the build" list what the layer delivers without the animated henselization and the convergence along towers. A few words in each would do.

## Previous findings

The previous report, of `5797591`, had no finding (R). Its small corrections and format note:

- C01 (first locator of §3.8) — repaired: "([CS24], for `I = pπ_0(A)`, proofs of Lemma 5.4.2, p. 64, Theorem 5.5.2, p. 69, and Lemma 5.6.5, p. 74, with Proposition 5.2.4, p. 54) … the first item is in the proof of [CS24] Proposition 5.2.4, and the others are derived here".
- C02 (§§3.4, 3.6 do not cite §3.8) — repaired: line 1574 reads "§§0.3, 2.1, 3.2, 3.3, 3.8", line 1629 "§§3.2, 3.4, 3.5, 3.8"; §3.8 needs only §3.2 inside the layer, so no cycle.
- C03 (invariance modulo powers of `I` unstated) — repaired: fourth item "Reduction modulo powers of `I`" with its route, `TauCeti.Henselization.quotient_pow_bijective` added to the *Needs* line and to the Tau Ceti contracts.
- C04 (three inherited supplier gaps) — not repaired: written again as C01 above.
- N01 (overview omits §§3.8–3.9) — not repaired: written again as N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.8 item 4, `A/^L(a^n) ≅ A^{h(I)}/^L(a^n)` | `A=ℤ`, `I=(5)`, `n=1`; `I=π_0A`, `a_1=1`; `I=0`, `r=0` and `a_1=0` | `ℤ/5 → ℤ^h/5` bijective; `0 ≅ 0`; `A ≅ A`, and `A⊕A[1]` on both sides since `A^{h(0)}=A` | holds | none |
| §3.8 item 4, exponent `m = r(n−1)+1` | `r=2`, `n=2`: `m=3` against `m=2`; `r=0`; `n=1` | `a³, a²b, ab², b³ ∈ (a², b²)`; `ab ∉ (a², b²)` in `ℤ[a,b]`, so `m=2` fails; `m=1` in both edge cases | pigeonhole bound correct and sharp | none |
| §3.8 item 4, route | `A=ℤ_(5)⊗^L_{ℤ_(5)[t]}ℤ_(5)`, `I=(5)`, `n=1` | `π_1(A/^L5)` is an `𝔽_5`-module `M`; `M ⊗ ℤ_(5)^h = M ⊗_{𝔽_5} ℤ_(5)^h/5 = M` | iso on every `π_i`; flatness of `A^{h(I)}` from item 2 is what §6.34 needs | none |
| §3.8 item 4 vs Tau Ceti | `quotient_pow_bijective (n : ℕ)` | `Function.Bijective (reducedMap (I ^ n) (algebra I))`, every ideal, every `n` including 0 | states what the route and the contract line say | none |
| §3.8 locators | Lemma 5.4.2 p. 64; Thm 5.5.2 p. 69; Cor. 5.5.3 p. 70; Lemma 5.6.5 p. 74; Prop. 5.2.4 p. 54 | each proof names the animated `p`-henselization "via Proposition 5.2.4"; proof of 5.5.3 opens with invariance modulo powers of `p` | all support the sentences citing them | none |
| §§3.4, 3.6 *Needs* | lines 1574, 1629 | §3.8 listed in both; §3.4 route uses `p`-henselizations, §3.6 states `A ↦ RΓ(A^{h(p)}, G)` | correct | none |

The rows for untouched statements stand as in the previous review, of `5797591`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.8 (item 4) | PrismaticCohomologyPartIII §6.34 | yes, added by this pull request | yes: "Homotopy of tensor products" for flat `M` and connective `N` | |
| §3.4 | PurityForFlatCohomology §3.8 | yes | yes: the `p`-henselization and, by item 4, no change modulo powers of `p` | own section |
| §3.6 | PurityForFlatCohomology §3.8 | yes | yes: `A^{h(p)}`; item 4 is the opening step of the source's proof | own section |

- Source locators checked against the text: 5 places in CS24 (lines 2256–2258, 2610 and 2672–2673, 2893–2902, 2939–2945, 3081–3089; pages 54, 64, 69, 70, 74). The seeded sample has no target in the changed passages (§§3.5 and 3.9 are unchanged since `5797591`).
- Library declarations opened at the Tau Ceti pin: 1 (`TauCeti.Henselization.quotient_pow_bijective`, `TauCeti/RingTheory/Henselization/Quotient.lean`).
- Cross-roadmap citations resolved: PrismaticCohomologyPartIII §6.34 at this head; FlatCohomologyOfHenselianAndCompleteRings cites §3.8 in its §1.4 *Needs* line and §3.9 in its §§1.3, 3.2, as the Downstream sentence says.
- Title and description against the head: 21 units = 7 + 8 + 4 + 2; 20 distinct gap tokens in FlatCohomologyOfHenselianAndCompleteRings at the merge base, 0 at the head; 5 README files changed against the merge base and nothing else; the 13 removed lines of this folder are the Scope, Downstream and two *Needs* sentences the description lists; its account of the §3.8 locators and of the items derived in the unit matches the README. No sentence contradicted, no change unstated.
- Record: no layer, heading or id of the README at the merge base is removed or retitled; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 15 `sorry` warnings and nothing else.
- Automatic checks: all passed.

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings, LocalPurity and SchemeAndStackFoundations; the animated henselization and the tower convergence are owned here and imported by FlatCohomologyOfHenselianAndCompleteRings; the henselization of a pair is owned by SchemeAndStackFoundations §0.12 and cited here; nothing else shared. The one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 3 passages (the §3.8 locator sentence, the fourth item, its route) compared with 1 source (CS24), none shared: the source gives the fact in one clause and no argument; largest share CS24, 135 of about 290 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: §§3.8–3.9 are inputs of Česnavičius–Scholze (2024), *Purity for flat cohomology*, for `p`-adic continuity, excision and hyperdescent of flat cohomology of animated rings (Corollary 5.2.7, Lemmas 5.4.2, 5.6.5), on which their purity theorems for complete intersections rest; from the README summary and the CS24 text read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
