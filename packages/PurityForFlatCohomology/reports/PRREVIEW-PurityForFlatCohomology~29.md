# Review of PurityForFlatCohomology (pull request #5331 at 5797591)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 137 changed lines since `1345a6e`. The two new sections, the henselization of an animated ring along an ideal of its `π_0` (§3.8) and the convergence of flat cohomology along towers that agree with `A` through degree `n` (§3.9), were checked in full: both statements hold, all six Checks were recomputed and are true, both routes close from the cited sections of PrismaticCohomologyPartIII, SchemeAndStackFoundations, EnhancedDerivedSheaves and the pinned Tau Ceti, and the scope, contract and consumer sentences agree with those sections and with the consumer's *Needs* lines. The head is the one the earlier review read, which had no finding; its remarks stand unchanged. Accepted with four small corrections and one format note, none blocking: §3.8's first source locator points at a claim about something else, §§3.4 and 3.6 use the `p`-henselization without citing §3.8, §3.8 leaves unstated the invariance modulo `I` that its users rely on, and three supplier gaps inherited from `main` remain. One question for the author concerns the direction of supply with PrismaticCohomologyPartIII §6.0; nothing is left for a human to decide.

## C01 — The first source locator of §3.8 names a claim that is not about the animated henselization, and the source states neither the homotopy formula nor the universal property

A reader who opens [CS24] at Claim 5.3.5.3, p. 59, to check §3.8 (README line 1654) finds a hyperdescent statement for `A′ ↦ RΓ((A′)^h_p, G)`, placed after the proof of Theorem 5.3.5 has reduced to 0-truncated `A` (CS24 lines 2457–2461): it concerns `p`-henselizations of ordinary rings. The animated `p`-henselization appears in the source only as the one "defined via Proposition 5.2.4", in the proofs of Lemma 5.4.2 (p. 64), Theorem 5.5.2 (p. 69) and Lemma 5.6.5 (p. 74). The first item of §3.8, discreteness of maps out of étale algebras, is in the proof of Proposition 5.2.4 (p. 54), by a different argument (Postnikov induction and the vanishing cotangent complex). The homotopy formula and the universal property are nowhere in the source; §3.8's own route proves them from the cited sections, so nothing is unsupported.

The fix would replace "Claim 5.3.5.3, p. 59" by "proofs of Lemma 5.4.2, p. 64, and Theorem 5.5.2, p. 69", keep the other two locators, and say in a clause that the first item is the source's (proof of Proposition 5.2.4) while the second and third are derived here.

## C02 — §§3.4 and 3.6 use the `p`-henselization that §3.8 now constructs, but their *Needs* lines do not cite it

§3.8 says that for `I = pπ_0(A)` it is "the `p`-henselization written `A^{h(p)}` in §3.6" (line 1667). The route of §3.4 passes to `p`-henselizations (line 1568) and the statement of §3.6 is about `A ↦ RΓ(A^{h(p)}, G)` (line 1624), yet neither *Needs* line (lines 1571 and 1627) lists §3.8, so an implementer of those sections is not sent to the construction. Adding §3.8 to both creates no cycle: inside the layer §3.8 needs only §3.2. The description of the pull request already notes this and leaves it; it is a two-token change.

## C03 — §3.8 does not state that the henselization leaves `A` unchanged modulo powers of `I`, which each of its uses needs

§3.4's route says `p`-henselizations "do not change `RΓ_{p=0}`" by principal excision (line 1568), and excision along `(p)` compares `A` and `A^{h(p)}` only once `A/^L p ≅ A^{h(p)}/^L p` is known; the source opens the proof of Corollary 5.5.3 (§3.6 here) with exactly this fact ([CS24] p. 70); FlatCohomologyOfHenselianAndCompleteRings §1.4 uses it through excision. No section states it.

It follows from §3.8 in two lines. For `I = (a_1, …, a_r)`, flatness of `A^{h(I)}` and the tensor formula of PrismaticCohomologyPartIII §6.34 give `π_i(A^{h(I)} ⊗^L_A A/^L(a_1^n, …, a_r^n)) ≅ π_i(A/^L(a_1^n, …, a_r^n)) ⊗_{π_0(A)} π_0(A)^h`; these `π_i` are modules over `π_0(A)/(a_1^n, …, a_r^n)`, which `I^{rn}` kills, and `π_0(A)/I^m → π_0(A)^h/I^m π_0(A)^h` is bijective (Tau Ceti `TauCeti.Henselization.quotient_pow_bijective`, `TauCeti/RingTheory/Henselization/Quotient.lean`). A fourth item would close it: for finitely generated `I = (a_1, …, a_r)` and every `n ≥ 1`, `A → A^{h(I)}` induces `A/^L(a_1^n, …, a_r^n) ≅ A^{h(I)}/^L(a_1^n, …, a_r^n)`, with that declaration added to the *Needs* line.

## C04 — Untouched text: three supplier gaps inherited from `main` remain in Exact supplier contracts of the README

`gap:ci-defect-additivity` (line 719), `gap:regular-tower-tilt` (line 799) and `gap:prismatic-dieudonne-perfectoid` (line 818) are still "must provide" contracts, addressed to DerivedDeRhamCohomology §0.21, PerfectoidQuotientsPartII §Q10.1 and PrismaticCohomologyPartII Layer 4. A separate pull request would state each in its supplier as a new section at the end of the layer named and cite it, or state it here where it is special to this roadmap.

## N01 — The overview does not mention §§3.8–3.9

The Layer 3 row of the layer table (line 28) and the Layer 3 sentence of "How to read the build" list what the layer delivers without the animated henselization and the convergence along towers, which the consumer imports. A few words in each would do.

## Questions for the author

- [CS24] proves Theorem 5.3.5 and Lemma 5.4.2 with Corollary 5.2.7 and the animated `p`-henselization (pp. 59, 64, 65), that is, with §§3.9 and 3.8 here; these two results are PrismaticCohomologyPartIII §6.0's `pContinuity` and `excision`, which Layer 3 consumes. With the inputs owned here, §6.0 can follow its source only through a roadmap that consumes it. Is another route for §6.0 intended, or should the two statements sit in PrismaticCohomologyPartIII next to its §§6.34–6.35? What stopped me: §6.0 states no route and cites neither section, so no cycle exists in the text, and the division between the two roadmaps is a design decision.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.8 item 1, maps out of étale `E` | `A=B=ℤ`, `E=ℤ[1/2]`; `A=𝔽_p`, `E=𝔽_p×𝔽_p`, `B=𝔽_p⊕𝔽_p[1]` | `Map=∅=Hom(ℤ[1/2],ℤ)`; two points `=Hom(𝔽_p²,𝔽_p)`, `B` not discrete | holds; route via `B⊗^L_A E` and §3.2 for `B` closes | none |
| §3.8 item 2, homotopy | `I=0`; `I=π_0A`; `A=ℤ_(5)⊗^L_{ℤ_(5)[t]}ℤ_(5)`, `I=(5)` | `A^h=A`; `A^h=0` (zero ring terminal neighbourhood); `Tor_1=ℤ_(5)`, so `π_0=π_1=ℤ_(5)^h` | holds; Checks 1–3 true | none |
| §3.8 item 3, universal property | `A=ℤ`, `I=(5)`, `B=ℤ_5` and `B=ℤ`; `I=π_0A`, `B=0` | one map to `ℤ_5`; `Map(ℤ^h,ℤ)=∅`: `2²+1≡0`, `2·2=4≢0 mod 5`, `Jac(ℤ)=0`; `Map(0,0)` a point | holds; Check 4 true | none |
| §3.8 item 3 vs Tau Ceti | `eq_lift`, `existsUnique_lift` hypotheses | `I.map (algebraMap R S) ≤ J`, `HenselianRing S J`; every `R`-algebra map equals `lift` | all maps, not only maps of pairs: one element | none |
| §3.8, invariance modulo `I` (absent) | `A/^L(a^n)` against `A^{h(I)}/^L(a^n)` | `π_i` killed by `I^{rn}`; `quotient_pow_bijective` gives the isomorphism | derivable, unstated | C03 |
| §3.8 locators | Claim 5.3.5.3 p. 59; Lemma 5.6.5 proof p. 74; Prop. 5.2.4 p. 54 | claim: 0-truncated hyperdescent; 5.6.5 names the construction; 5.2.4 proof gives item 1 | partly supports | C01 |
| §3.9 statement | `A_n=τ_{≤n}A`; Check 1 (`A=𝔽_p⊕𝔽_p[1]`, `A_n=𝔽_p`); Check 2 (`A_n=𝔽_p⊕𝔽_p[n+1]`) | Postnikov case; `H^{−1}`: `0` vs `𝔽_p`, hypothesis fails at `n=1`; `lim=lim¹=0` for `j≥1`, `H^0=𝔽_p`, `H^1=lim¹(id)=0` | holds; Checks true | none |
| §3.9 route | diagonal of `(ℕ×ℕ)^op` | `{k : k ≥ max(m,n)}` nonempty and connected, so cofinal; `τ_{≤n}A→τ_{≤n}A_n` compatible in `n` | correct | none |
| §3.9 locator | [CS24] Corollary 5.2.7, p. 56 | same hypotheses and conclusion (CS24 lines 2345–2348) | matches | none |
| Consumer sentences (§3.8 in its §1.4; §3.9 in its §§1.3, 3.2) | FlatCohomologyOfHenselianAndCompleteRings *Needs* lines 86, 99, 333 | §3.9, §3.8, §3.9 cited there | true | none |
| §§3.4, 3.6 *Needs* | lines 1571, 1627 | §3.8 absent from both; §3.8 needs only §3.2 | missing | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.8 | PrismaticCohomologyPartIII §6.34 | yes, added by this pull request | yes: flatness by `π_i`, tensor formula, base change | |
| §3.8 | PrismaticCohomologyPartIII §6.35 | yes, added by this pull request | yes: étale site = flat algebras with étale `π_0` | |
| §3.8 | SchemeAndStackFoundations §0.12 | yes, on `main` | yes: colimit of étale neighbourhoods, universal among henselian pairs | |
| §3.8 | EnhancedDerivedSheaves E5:animation | yes, on `main` | yes: animated rings, colimits, pushouts | |
| §3.9 | PrismaticCohomologyPartIII §6.35 | yes, added by this pull request | yes: `RΓ_fppf(T, G)`, and `𝔾_a(T) = T` in its Checks | |
| §3.9 | EnhancedDerivedSheaves E5:animation | yes, on `main` | yes: animated rings; truncations as in PrismaticCohomologyPartIII §6.40 | |

- Source locators checked against the text: 7 places in CS24 (pp. 54, 56, 59, 64, 69, 70, 74; lines 2256–2270, 2345–2352, 2459–2461, 2673, 2902, 2943, 3089). The seeded sample has no target inside the changed or affected passages.
- Library declarations opened at the Tau Ceti pin: 7 (`TauCeti.Henselization.algebra` Algebra.lean:43, `.henselian` Henselian.lean:154, `.indEtale` IndEtale.lean:47, `.eq_lift` Lift.lean:106, `.existsUnique_lift` Lift.lean:126, `.quotient_pow_bijective` Quotient.lean:37, `TauCeti.Algebra.IndEtale.flat` Etale/IndEtale.lean:135).
- Cross-roadmap citations resolved: 6 in the changed sections, 3 consumer *Needs* lines, 2 contract entries; no other roadmap, on `main` or at an open head, states an animated henselization (searched by object).
- Record: no layer, heading or id of the README at `1345a6e` is removed or retitled; two headings added; `Suggested.lean` unchanged, so its 25 signatures are those already compared.
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 15 `sorry` warnings and nothing else.
- Automatic checks: all passed; nothing outside the pull request's five folders changes.
- Downstream use: FlatCohomologyOfHenselianAndCompleteRings §1.4, 4 clauses: animated `p`-henselization → §3.8; `π_0` henselian along `p` → §3.8 item 2; flatness of `A → A^{h(p)}` → §3.8 item 2 with PrismaticCohomologyPartIII §6.34; equivalence modulo `p` for excision → derivable from §3.8, not stated (C03).

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings, LocalPurity and PerfectoidQuotientsPartII on `main` and SchemeAndStackFoundations at its open heads; the animated henselization and the tower convergence are owned here and imported by FlatCohomologyOfHenselianAndCompleteRings; the henselization of a pair is owned by SchemeAndStackFoundations §0.12 and cited here; nothing else shared.

Source independence: changed passages only; 8 passages (§3.8 set-up, three items, route, Checks; §3.9 statement, route) compared with 1 source (CS24), none shared beyond what the mathematics forces; largest share CS24, 135 of about 290 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: §§3.8–3.9 are inputs of Česnavičius–Scholze (2024), *Purity for flat cohomology*, for `p`-adic continuity, excision and hyperdescent of flat cohomology of animated rings (Corollary 5.2.7, Lemmas 5.4.2, 5.6.5), on which their purity theorems for complete intersections rest; from the README summary and the CS24 text read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
