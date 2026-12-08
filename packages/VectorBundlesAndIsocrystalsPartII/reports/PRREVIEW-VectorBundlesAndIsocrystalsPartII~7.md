# Review of VectorBundlesAndIsocrystalsPartII (pull request #4656 at 4d010d0)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 23 lines changed since `30a5c54`. The change hands §0.8 of this roadmap, an item of the README on main (the canonical lift `K̄ → B_dR⁺` over the general base, the density of its image, and five Checks), to PadicPeriodRings §3.1 and leaves a one-sentence citation under the heading; the mathematics cited is stated in §3.1 at the same generality and the citations resolve, but an item of a roadmap on main is not handed to another roadmap without a decision of the human reviewers, and one of its Checks is lost altogether. That is the one finding. There are one small correction and two format notes, none blocking; whether the handover stands is left to the human reviewers.

## R01 (P1) — §0.8 no longer states its target: the lift of `K̄`, the density theorem and the five Checks that main has there are replaced by a citation of PadicPeriodRings §3.1

The README on main owns, in §0.8, the construction of `ι : K̄ → B_dR⁺` as the unique `K`-algebra map with `θ ∘ ι` the inclusion, its `G_K`-equivariance, the density of its image for the inverse limit of the Banach quotient topologies (with locators Colmez12 Lemme 1.3 and Théorème 3.1, CN25 Proposition 2.13(ii)), and five Checks. At this head §0.8 (line 168) reads "Use the canonical `G_K`-equivariant lift … and Colmez's theorem that its image is dense …, both supplied by PadicPeriodRings §3.1", with `*Needs:* PadicPeriodRings §3.1` and no Check; the Colmez12 reference is removed. A roadmap on main is a record: an item keeps its id, its statement and its Checks, and the decision recorded for this pull request covers the new section numbers of PadicPeriodRings, not a transfer of this roadmap's items to it.

What I verified: PadicPeriodRings §3.1 at this head does state the lift (as the unique `K₀`-algebra lift, which is the same map), its equivariance and the density for general `K`, and carries four of the five Checks (the two roots of `X² − p`; density modulo `ker θ`; `K` closed in `C`; the class in `J/J²`). The fifth Check of main, that the algebra condition is needed for uniqueness (a ring map `ℚ_p → B_dR⁺` lifting the inclusion that moves one element of a transcendence basis by `t`), is in neither README at this head. CstConjectureForDaggerVarieties is repointed in this pull request from §§0.8–0.9 to PadicPeriodRings §3.1 and §0.9, so no citation dangles either way.

The smallest repair that needs no decision: restore §0.8 as at `30a5c54` (statement, locators, `*Needs:*`, the five Checks, the Colmez12 reference), and let PadicPeriodRings §3.1 keep only what it had there, so that the density has one owner. If the density is to live in PadicPeriodRings instead, which the direction of supply allows, that is a transfer of an item of main and needs the human reviewers' decision; in that case the fifth Check should travel to §3.1 with the rest.

## C01 — The description does not say that the density of algebraic constants moves from this roadmap's §0.8 to PadicPeriodRings §3.1

The description says of §3.1 only that "The full algebraic-closure lift `K̄→B_dR⁺`, including uniqueness, finite-extension compatibility and Galois equivariance, is supplied in §3.1". At this head §3.1 also proves Colmez's density theorem, and VectorBundlesAndIsocrystalsPartII §0.8 loses its construction, its locators and its Checks. A reader of the description must know of it. A sentence that would be right: "§3.1 also owns the density of `K̄` in `B_dR⁺` for general `K`, formerly VectorBundlesAndIsocrystalsPartII §0.8, which now cites it; CstConjectureForDaggerVarieties is repointed accordingly."

## N01 — The new sentence of §0.8 writes `B_dR^+` and `C_K`, where the rest of this README writes `B_dR⁺` and `C`

Line 168 is the only place in the README with either spelling; the Conventions name the completed field `C`.

## N02 — The `*Needs:*` line of §3.5 still lists PadicPeriodRings §§3.1–3.3, 5.1–5.6, 7.1–7.4, though the bounded-denominator lemma uses only `O_C{Y, Z}` and a binomial valuation

Carried from the previous review (untouched text). The line would be exact without the PadicPeriodRings item; the `*Needs:*` line of §0.7 (line 158) still names PadicPeriodRings twice.

## Previous findings

The previous report (of `30a5c54`) had no finding (no R01); its one format note is accounted for here.

- N01 — not repaired: line 585 reads "*Needs:* §3.1; LocallyAnalyticDistributions §0.0; PadicPeriodRings §§3.1–3.3, 5.1–5.6, 7.1–7.4." Written again as N02.

## Verified sound

The diff changes one statement (§0.8) and the lines that cite it.

| Statement | Instances tried | Computed value | Comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §0.8 at head: canonical `G_K`-equivariant lift `K̄ → B_dR⁺`, cited to PadicPeriodRings §3.1 | K=ℚ_p, x=√p; K₀-algebra versus K-algebra lift; plain ring map | X²−p: two simple roots in C, two Hensel lifts, θ-clause selects one. K₀-lift restricted to K is the K-embedding by uniqueness. Ring map moving a transcendence-basis element by t also lifts | §3.1: "unique `K₀`-algebra lift" with theta identity, equivariance, finite-extension compatibility | Same map as main's K-algebra lift; the non-uniqueness Check without an algebra condition is absent from both READMEs | R01 |
| §0.8 at head: density of `ι(K̄)` in `B_dR⁺`, cited to PadicPeriodRings §3.1 | modulo `ker θ`; K in place of K̄; modulo `J²` | mod J: K̄ dense in C by definition; K complete, closed in C, not dense; mod J²: a nonzero class of `J/J²` has residue 0, so residue density is insufficient | §3.1 density paragraph, general K, inverse limit of p-adic Banach quotients; CN25 Prop. 2.13(ii) for arbitrary K (CN25 line 493); Colmez12 Thm 3.1, printed p. 117 (Colmez12 line 294) | Supplier states it at this README's generality and topology | R01 (ownership only) |
| §0.9 `*Needs:*` now PadicPeriodRings §3.1 in place of §0.8 | route step "a map on `C(j)`, j≠0, kills the dense `K̄`"; j=0 | j=1, x∈K̄ fixed by an open subgroup: f(x) lies in `H⁰(G_L, C(1)) = 0`; density extends to C. j=0 gives K | density from §3.1; twist invariants from PadicPeriodRings §2.8 | Route inputs all named on the line | none |
| Scope bullet and supplier contract (lines 1142, 1198): "§3.1 supplies the canonical lift of `K̄` and its density" | read against §3.1 | §3.1 has the constant embedding of K, the lift of K̄ and the density paragraph | as cited | Agree; the PadicHodgeTheory §0.3 lift is no longer cited here, and PadicHodgeTheory at this head itself takes the lift from PadicPeriodRings §3.1 | none |

The rows of the previous review, of `30a5c54`, stand for every untouched statement.

- Sample: of the fifteen sampled targets only 0.8 lies in a changed passage; its content was read in PadicPeriodRings §3.1 and against CN25 Proposition 2.13(ii) (CN25 line 493) and Colmez12 Théorème 3.1 (Colmez12 line 294). The README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §3.1 (lines 168, 170, 183, 1142, 1198); PadicHodgeTheory §4.4; CstConjectureForDaggerVarieties, which cites PadicPeriodRings §3.1 and this roadmap's §0.9 at this head and §§0.8–0.9 on main.
- Record: layers 0–6 and all headings as at the merge base; item §0.8 reduced to a citation (R01); nothing else removed.
- Dependency check: `depcheck: 49 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line. The declared gap gap:G-HOM is unchanged; any acceptance remains conditional on it.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean` (unchanged): two `sorry` warnings (lines 62, 83), nothing else; the three elaborated signatures have no lost binder.
- Changes outside the roadmap folders the pull request owns: none.
- Pull request text: read in full against this head; one omission (C01), no sentence contradicted by this folder.

Overlap check: read PadicPeriodRings, PadicHodgeTheory, VectorBundlesAndIsocrystals (each at this head) and CstConjectureForDaggerVarieties (main and this head); the lift of `K̄` and its density are shared with PadicPeriodRings §3.1, which this head makes the owner (R01); nothing else shared. No other open pull request changes this roadmap and no cited id is dropped.

Source independence: changed passages only; 1 passage (the new sentence of §0.8) compared with 2 sources (CN25 Proposition 2.13, Colmez12 Théorème 3.1), none shared; no layer added, removed or reordered, so the contents comparison of the earlier review (largest share CN25) stands: independent.

Research link: Layers 0–1 are Fontaine's theory of almost `C_p`-representations (Fontaine, 2003); Layers 2–6 are the Topological Vector Spaces, quasi-Banach–Colmez spaces and period-valued height of Colmez–Nizioł (2025), used for their `C_st`-conjecture; README Summary and sources Fontaine03, CN25.

## Not verifiable

- The item numeral of the density statement in Colmez12 Théorème 3.1: the text is an OCR of a scan and prints the numeral unreliably; the statement was read on printed p. 117. This README no longer cites it.

## Source issues

- none

## For the human reviewers

- The decision on PadicPeriodRings numbering was applied to the citations. It does not name the transfer of §0.8 (lift of `K̄`, Colmez density, Checks) from this roadmap on main to PadicPeriodRings §3.1 (README line 168); R01 stands unless you allow it.
