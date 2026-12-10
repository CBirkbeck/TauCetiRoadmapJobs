# Review of PurityForFlatCohomology (pull request #5331 at 5797591)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 137 changed lines since `1345a6e`. The two new sections, the henselization of an animated ring along an ideal of its `π_0` (§3.8) and convergence of flat cohomology along towers that agree with `A` through degree `n` (§3.9), are true as stated: every Check was recomputed, both routes are complete from the cited sections of PrismaticCohomologyPartIII, SchemeAndStackFoundations and Tau Ceti, §3.9 matches its source, and the scope, contract and consumer sentences agree with the sections and with the consumer's *Needs* lines. Accepted with four small corrections, none blocking: the source locator of §3.8 names a claim about something else; §§3.4 and 3.6 use the `p`-henselization without citing §3.8; §3.8 omits the invariance modulo `I` that its users need; and three supplier gaps inherited from `main` remain. There is also one format note and one question for the author about the direction of supply with PrismaticCohomologyPartIII §6.0. Nothing is left for a human to decide.

## C01 — The source locator of §3.8 names a claim that is not about the animated henselization, and the source states neither the homotopy formula nor the universal property

A reader who opens [CS24] at Claim 5.3.5.3 to check §3.8 (README line 1654) finds a hyperdescent statement for `A′ ↦ RΓ((A′)^h_p, G)`. That claim comes after the proof of Theorem 5.3.5 has reduced to 0-truncated `A`, so it concerns `p`-henselizations of ordinary rings. The source names the animated `p`-henselization only as the one "defined via Proposition 5.2.4", in the proofs of Lemma 5.4.2 (p. 64), Corollary 5.5.3 (p. 70) and Lemma 5.6.5 (p. 74). The first item of §3.8, that maps out of étale algebras are discrete, is in the proof of Proposition 5.2.4 (p. 54). The homotopy formula and the universal property appear nowhere in the source. §3.8's own route proves them from the cited sections, so no result is left unsupported.

The fix would replace "Claim 5.3.5.3, p. 59" by "proofs of Lemma 5.4.2, p. 64, and Corollary 5.5.3, p. 70", keep the other two locators, and add a clause saying that the first item is the source's (proof of Proposition 5.2.4) while the second and third are derived here.

## C02 — §§3.4 and 3.6 use the `p`-henselization that §3.8 now constructs, but their *Needs* lines do not cite it

§3.8 says that for `I = pπ_0(A)` it is "the `p`-henselization written `A^{h(p)}` in §3.6" (line 1667). The *Needs* line of §3.6 (line 1627) does not list §3.8, and neither does that of §3.4 (line 1571), whose route passes to `p`-henselizations at line 1568. So an implementer of those sections is not sent to the construction. Adding §3.8 to both *Needs* lines creates no cycle, because within the layer §3.8 needs only §3.2.

## C03 — §3.8 does not state that the henselization leaves `A` unchanged modulo powers of `I`, which every use of it needs

Three uses depend on this fact:
- §3.4's route says `p`-henselizations "do not change `RΓ_{p=0}`" by principal excision (line 1568), and principal excision needs `A/^L p ≅ A^{h(p)}/^L p`.
- The source's proof of Corollary 5.5.3, which is §3.6, opens with the same fact ([CS24] p. 70).
- FlatCohomologyOfHenselianAndCompleteRings §1.4 uses it through excision.

No section states it, but it follows from §3.8. For `I = (a_1, …, a_r)`, flatness (PrismaticCohomologyPartIII §6.34, homotopy of tensor products) gives `π_i(A^{h(I)} ⊗^L_A A/^L(a_1^n, …, a_r^n)) ≅ π_i(A/^L(a_1^n, …, a_r^n)) ⊗_{π_0(A)} π_0(A)^h`. These homotopy groups are `π_0(A)/(a_1^n, …, a_r^n)`-modules, and `π_0(A)/I^m → π_0(A)^h/I^m π_0(A)^h` is bijective (Tau Ceti `TauCeti.Henselization.quotient_pow_bijective`).

A fourth item would close this: for finitely generated `I = (a_1, …, a_r)`, the map `A → A^{h(I)}` induces `A/^L(a_1^n, …, a_r^n) ≅ A^{h(I)}/^L(a_1^n, …, a_r^n)` for every `n ≥ 1`. It would come with this route and with the Tau Ceti lemma added to the *Needs* line.

## C04 — Untouched text: three supplier gaps inherited from `main` remain in Exact supplier contracts

`gap:ci-defect-additivity` (line 719), `gap:regular-tower-tilt` (line 799) and `gap:prismatic-dieudonne-perfectoid` (line 818) are still "must provide" contracts. They are addressed to DerivedDeRhamCohomology §0.21, PerfectoidQuotientsPartII §Q10.1 and PrismaticCohomologyPartII Layer 4. A separate pull request would state each one in its supplier, as a new section at the end of the layer named, and cite it; where the statement is special to this roadmap, it would be stated here instead.

## N01 — The overview does not mention §§3.8–3.9

The Layer 3 row of the layer table (line 28) and the sentence on Layer 3 in "How to read the build" (line 854) list what the layer delivers but omit the animated henselization and the convergence along towers, which the consumer imports. A few words in each would fix this.

## Questions for the author

- CS24 proves Theorem 5.3.5 and Lemma 5.4.2 using Corollary 5.2.7 (pp. 59 and 65) and the animated `p`-henselization (p. 64), that is, §§3.9 and 3.8 here. Proposition 5.2.4 and Theorem 5.2.6, which are §3.2 on `main`, enter the same proofs. Those two results are PrismaticCohomologyPartIII §6.0's `pContinuity` and `excision`, which Layer 3 consumes.
  - With these inputs owned here, §6.0 can follow its source only through a roadmap later in the merge order. FlatCohomologyOfHenselianAndCompleteRings records this dependence (its README line 444 at this head).
  - Is a route for §6.0 that avoids them intended, or should these inputs move down to PrismaticCohomologyPartIII, next to its §§6.34–6.35?
  - What stopped me: §6.0 and §3.2 are untouched by this change, and the division between the two roadmaps is a design decision.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.8, maps out of étale `E` | `A=B=ℤ`, `E=ℤ[1/2]`; `A=𝔽_p`, `E=𝔽_p×𝔽_p`, `B=𝔽_p⊕𝔽_p[1]` | `Map=∅=Hom(ℤ[1/2],ℤ)`; `Map` = two points = `Hom(𝔽_p², 𝔽_p)` although `B` is not discrete | holds | none |
| §3.8, homotopy | `I=0`; `I=π_0A`; `A=ℤ_(5)⊗^L_{ℤ_(5)[t]}ℤ_(5)`, `I=(5)` | `A^h=A`; `A^h=0`; `Tor_1=(t)/(t²)≅ℤ_(5)`, so `π_0=π_1=ℤ_(5)^h` | holds; Checks 1, 3 true | none |
| §3.8, universal property | `A=ℤ`, `I=(5)`: `B=ℤ_5`, `B=ℤ`; `I=π_0A`, `B=0` | one map `ℤ^h→ℤ_5`; `Map(ℤ^h,ℤ)=∅` (`T²+1` has root `2` mod 5, `2·2=4≠0`), `Jac(ℤ)=0`; `Map(0,0)` a point | holds; Check 4 true | none |
| §3.8 Check 2 (`I=π_0A`) | neighbourhood condition `0→0`; terminal zero ring | every étale `E_0` qualifies; colimit `0`; `(S,S)` henselian only if `S=0` | true | none |
| §3.8, mod-`I` invariance (absent) | `A/^L(a^n)` vs `A^{h}/^L(a^n)` | `π_i` are `π_0A/(a^n)`-modules; `quotient_pow_bijective` gives iso; used CS24 p. 70 | derivable, unstated | C03 |
| §3.8 locator | Claim 5.3.5.3 p. 59; Lemma 5.6.5 proof p. 74; Prop. 5.2.4 proof p. 54 | claim is 0-truncated descent; 5.6.5 names construction; 5.2.4 proof gives item 1 only | partly supports | C01 |
| §3.9 statement | `A_n=τ_{≤n}A`; `A=0`; Check 1; Check 2 | Postnikov case; `0=0`; `H^{−1}`: `0` vs `𝔽_p` (fails at `n=1`); `lim=lim¹=0` for `j≥1`, `H^0=𝔽_p` | holds; Checks true | none |
| §3.9 route | diagonal in `(ℕ×ℕ)^op` | `{k ≥ max(m,n)}` nonempty, connected, so cofinal; `τ_{≤n}A≅τ_{≤n}A_n` compatible with transitions | correct | none |
| §3.9 locator | CS24 Cor. 5.2.7, p. 56 | same hypotheses: tower of animated `A`-algebras, `τ_{≤n}A ≅ τ_{≤n}A_n` | matches | none |
| Tau Ceti contract `existsUnique_lift`, `eq_lift` | hypotheses at pin | `I.map (algebraMap R S) ≤ J`, `[HenselianRing S J]`; unique map carries extended ideal into `J` | true | none |
| Consumer sentences (§3.8 in its §1.4; §3.9 in its §§1.3, 3.2) | FlatCohomologyOfHenselianAndCompleteRings *Needs* lines 86, 99, 333 | all three cite as stated | true | none |
| §§3.4, 3.6 *Needs* | lines 1571, 1627 | §3.8 absent; no cycle if added | missing | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.8 | PrismaticCohomologyPartIII §6.34 | yes, added by this pull request | yes: flatness, homotopy of tensor products, base change | |
| §3.8 | PrismaticCohomologyPartIII §6.35 | yes, added by this pull request | yes: étale objects are flat with étale `π_0` | |
| §3.8 | SchemeAndStackFoundations §0.12 | yes, on `main` | yes: colimit of étale neighbourhoods, universal among henselian pairs | |
| §3.8 | EnhancedDerivedSheaves E5:animation | yes, on `main` | yes: animated rings, sifted colimits | |
| §3.8 | Tau Ceti `TauCeti.Henselization.algebra`, `.henselian`, `.indEtale`, `.existsUnique_lift`, `.eq_lift`, `TauCeti.Algebra.IndEtale.flat` | yes, at pin | yes | Algebra.lean:43, Henselian.lean:154, IndEtale.lean:47, Lift.lean:106, 126, Etale/IndEtale.lean:135 |
| §3.9 | PrismaticCohomologyPartIII §6.35 | yes, added by this pull request | yes: `RΓ_fppf` of animated algebras; `𝔾_a(T)=T` (Checks) | |
| §3.9 | EnhancedDerivedSheaves E5:animation | yes, on `main` | yes: truncations of animated rings | |

- Source locators checked against the text: 7 places in CS24 (pp. 54, 56, 59, 64, 65, 70, 74; lines 2256–2270, 2345–2352, 2444–2472, 2673, 2711, 2943, 3089).
- Library declarations opened at the Tau Ceti pin: 8 (the six above, `TauCeti.Henselization.lift`, `TauCeti.Henselization.quotient_pow_bijective` at Quotient.lean:37).
- Cross-roadmap citations resolved: 7 citations in the changed sections, 3 consumer *Needs* lines, 3 contract entries; no duplicate of §3.8 or §3.9 on `main` or at any open head (searched by object).
- Record: no layer, heading or id of the README at `1345a6e` removed or retitled; two headings added; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 15 `sorry` warnings and nothing else.
- Automatic checks: all passed; the bare `import Mathlib` note is form and not raised.
- Downstream use: FlatCohomologyOfHenselianAndCompleteRings §1.4, 4 clauses: animated `p`-henselization → §3.8; `π_0` henselian along `p` → §3.8 item 2; completed `π_0` still henselian → PrismaticCohomologyPartIII §6.38 with SchemeAndStackFoundations §0.14; equivalence modulo `p` for excision → derivable from §3.8, not stated (C03).

Overlap check: read FlatCohomologyOfHenselianAndCompleteRings, LocalPurity and PerfectoidQuotientsPartII on `main`, and LocalPurity and SchemeAndStackFoundations at their open heads. The animated henselization and the tower convergence are owned here and imported by FlatCohomologyOfHenselianAndCompleteRings §§1.3, 1.4 and 3.2. The henselization of a pair is owned by SchemeAndStackFoundations §0.12 and cited here. PerfectoidQuotientsPartII uses only Tau Ceti's henselization of ordinary rings. Nothing else is shared.

Source independence: changed passages only; 8 passages (§3.8 set-up, its three items, its route, its Checks; §3.9 statement, route, Checks; the contract entries) compared with 1 source (CS24), none sharing more than five consecutive words; largest share CS24, 135 of 253 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: §§3.8–3.9 are inputs to Česnavičius–Scholze's (2024) `p`-adic continuity, excision and complete continuity for flat cohomology of animated rings (CS24 pp. 56–74). Their purity theorems for complete intersections and regular local rings rest on these, as does the consumer's work on torsors over henselian and complete rings. This rests on the README summary and the CS24 text read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
