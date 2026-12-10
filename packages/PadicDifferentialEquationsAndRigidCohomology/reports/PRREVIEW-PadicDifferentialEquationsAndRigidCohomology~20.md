# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4880 at c6b0513)

**Verdict:** accepted

**Summary.** An incremental re-review of the 17 lines changed since `8ee6911`. The one finding of the previous review is repaired: NoncommutativeAndEquivariantIwasawa §F.6.2 now owns the local monodromy theorems over perfect residue fields with overconvergent Frobenius, its §F.6.3 no longer needs this roadmap's §RD.2.33, and the proof sketch, the three *Needs:* lines, the scope paragraph and the supplier contract here say the same domain. No finding remains. Three small corrections, none blocking: the theorem statements of §§RD.2.31–RD.2.33 and the overview still describe the supplier's domain as finite extensions of `ℚ_p`; eight citations still quote the supplier's former section titles; the description does not state this folder's change. Nothing is left for a human to decide.

## C01 — The statements of §§RD.2.31–RD.2.33 and the overview still give the supplier's domain as finite extensions of `ℚ_p`, while the proof sketch and the *Needs:* lines beside them now say perfect residue fields

A reader of §RD.2.31 is told two different things about where the supplier's theorem is consumed. The statement says "When `K` is a finite extension of `ℚ_p` (so `k` is finite) and `φ` is overconvergent, the theorem … is NoncommutativeAndEquivariantIwasawa §F.6.2's quasi-unipotence theorem; the proof consumes it on that domain" (line 4503); the proof sketch seven lines below says "For perfect `k` and overconvergent `φ`, take the conclusion from NoncommutativeAndEquivariantIwasawa §F.6.2" (line 4513). The same clause stands in §RD.2.32 (line 4536) and §RD.2.33 (line 4556), whose *Needs:* lines now read "over perfect residue fields with overconvergent Frobenius", and the overview says the supplier provides "the local monodromy theorem for `K` finite over `ℚ_p` and an overconvergent lift" (lines 52–53). The scope paragraph promises that "every target that restricts to the supplier says so" (line 14145). Nothing here is false (the finite case is a subcase of the perfect one), but the clauses describe the supplier as it was before this change: at this head §F.6.2 proves these theorems "on perfect-residue fields with overconvergent lifts" (`TauCetiRoadmap/NoncommutativeAndEquivariantIwasawa/README.md`, lines 3977 and 3997).

The smallest change: in the three statements replace "When `K` is a finite extension of `ℚ_p` (so `k` is finite)" by "When `k` is perfect", and "extends it to arbitrary `k`" by "extends it to imperfect `k`"; in the overview replace "for `K` finite over `ℚ_p` and an overconvergent lift" by "for perfect residue fields and an overconvergent lift" and "to general `K` and imperfect residue fields" by "to general Frobenius lifts and imperfect residue fields".

## C02 — Eight citations still quote the supplier's two sections under titles they no longer carry

A reader who searches the supplier for the quoted title finds nothing. The supplier contract for §F.6.2 now has the title as it is ("Field slopes and local monodromy", line 14596), but the *Needs:* lines of §RD.2.7, §RD.2.31, §RD.2.32 and §RD.2.33 (lines 3843, 4523, 4545, 4568) still quote "§F.6.2 *Slope and local-monodromy prefix*", and lines 191, 4184, 4341 and 14595 still quote "§F.6.1 *Field Robba and étale prefix*". The headings at this head are "F.6.1 Field Robba and étale realization" and "F.6.2 Field slopes and local monodromy" (`TauCetiRoadmap/NoncommutativeAndEquivariantIwasawa/README.md`, lines 3952 and 3975). Quote the headings as they are, or drop the italic titles and keep the numbers with their parenthetical descriptions.

## C03 — The description does not say that the stages of §F.6 became §§F.6.1–F.6.4, that this folder's citations were renumbered, or that §F.6.2 now covers perfect residue fields

The description speaks of "NoncommutativeAndEquivariantIwasawa §F.6" as a whole and names local monodromy nowhere. A reader of this folder needs three facts it leaves out: the numbered stages 1–4 of §F.6 on `main` are now the sections §F.6.1–§F.6.4; this folder's change against `main` (69 lines, no heading and no `Suggested.lean` declaration touched) renumbers its citations to match; and §F.6.2 now proves quasi-unipotent, finite-étale and logarithmic local monodromy over perfect residue fields with overconvergent Frobenius, so that §§RD.2.31–RD.2.33 here consume that case and keep imperfect residue fields and general Frobenius lifts. A sentence such as "The stages of §F.6 become §§F.6.1–F.6.4, and §F.6.2 states the local monodromy theorems over perfect residue fields; PadicDifferentialEquationsAndRigidCohomology §§RD.2.31–RD.2.33 cite the new numbers and consume that case" would cover them.

## Previous findings

- R01 — repaired: supplier §F.6.3 now reads "Use the logarithmic local monodromy theorem over perfect residue fields from §F.6.2" with *Needs:* "§§F.6.1–F.6.2; PadicPeriodRings §§2.5, 5.5–5.6, 6.1–6.3, 7.3"; no *Needs:* line of that roadmap names this one. The repair leaves the statements' restriction clauses behind (C01).
- C01 — partly repaired: the supplier contract at line 14596 now quotes "Field slopes and local monodromy"; the other eight italic titles are unchanged. Written again as C02.
- C02 — not repaired: the description still names "§F.6" only; the supplier edge it was asked to mention is gone with R01. Written again as C03, with the new domain of §F.6.2.

## Verified sound

| Statement or passage | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.2.33 (logarithmic horizontal basis), perfect-residue case taken from supplier §F.6.2 | `k=𝔽̄_p`, `K=W(k)[1/p]` (perfect, not finite over `ℚ_p`), `φ(u)=u^q`; rank 2: `φe₁=e₁`, `φe₂=qe₂`, `∇e₁=0`, `∇e₂=e₁du/u` | `w₂=e₂−log(u)e₁`: `∇w₂=e₁du/u−e₁du/u=0`; `φw₂=qe₂−q·log(u)e₁=q·w₂`. Supplier Check gives basis `e₁, e₂−log(u)e₁`; `L=k((t))`, `m=0` | Equal; instance now inside the supplier's stated domain; none |
| §RD.2.31 proof sketch: "perfect `k` and overconvergent `φ`" against supplier §F.6.2 | Supplier hypotheses at head: `b=φ(u)∈R_C^int`, `b−u^q∈ϖ_C R_C^int`, `q=p^a`; "For perfect residue fields `k_C` …" | Supplier: horizontality, unit-root monodromy, quasi-unipotence, finite-étale and log basis for perfect `k_C`; consumer table "on perfect-residue fields with overconvergent lifts". Here: same two conditions | Agree; none |
| §RD.2.31 remaining cases: imperfect `k`, general lift | `k=𝔽_p(x)` imperfect: Kedlaya-LMT Theorem 1.1 allows finite separable `L` only "if `k` is perfect" (line 123), nearly separable otherwise | Statement here: "nearly finite separable if `k` is imperfect"; supplier claims nothing for imperfect `k`; steps 1–5 use §RD.2.30, §RD.1.44 | Consistent, one owner per case; none |
| Supply chain between the two roadmaps | *Needs:* of §F.6.1, §F.6.2, §F.6.3 at head; of §RD.2.7, §RD.2.31–2.33 here | §F.6.2 needs §F.6.1; §F.6.3 needs §§F.6.1–F.6.2 and PadicPeriodRings; this roadmap named there in 2 lines (consumer table 3997, scope 4407), 0 *Needs:* lines; order positions 32 < 130 | One direction; R01 repaired |
| Restriction clauses of §§RD.2.31–2.33 against their proof sketch | lines 4503, 4536, 4556, 52–53 against 4513, 4523, 4545, 4568 | Clauses: "finite extension of `ℚ_p`"; sketch and *Needs:*: "perfect `k`"; finite `k` ⊂ perfect `k`, so true but narrower | Out of date; C01 |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `8ee6911`.

- Change read: 17 lines of this folder's README (one proof-sketch sentence, three *Needs:* parentheticals, the scope paragraph, one supplier-contract line); no statement, heading, layer or `Suggested.lean` declaration changed.
- Cross-roadmap citations resolved at this head: NoncommutativeAndEquivariantIwasawa §F.6.1 (heading at line 3952), §F.6.2 (3975), §F.6.3 (3988, *Needs:* at 4002).
- Files changed outside the folder since `8ee6911`: five READMEs of other roadmap folders this pull request revises; besides the supplier's passages read above, no changed line names this roadmap or an `RD.` section. No change outside `TauCetiRoadmap/`.
- Source locators checked against the text: 1 (Kedlaya-LMT Theorem 1.1, perfect against imperfect `k`, line 123; Theorems 6.12 and 6.13 at lines 3277 and 3362). The seeded sample falls in no changed passage. Library declarations opened: 0 new.
- Record: 8 layers at the merge base and at the head; 0 headings and 0 Lean declarations removed, added or restated.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error, no other message.
- Dependency check output: "depcheck: 34 roadmaps, 175 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Other open pull requests conflict with this one only in other folders' files; none drops an id this README cites.

Overlap check: read NoncommutativeAndEquivariantIwasawa (§§F.6.1–F.6.3 at head), and PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory as in the previous review; the Robba and Amice carriers over discretely valued fields of characteristic 0, and the quasi-unipotent, finite-étale and logarithmic local monodromy theorems over perfect residue fields with overconvergent Frobenius, are owned by NoncommutativeAndEquivariantIwasawa §§F.6.1–F.6.2; the same theorems for imperfect residue fields and general Frobenius lifts are owned here (§§RD.2.31–RD.2.33).

Source independence: changed passages only; 6 changed passages compared with 1 source (Kedlaya-LMT at Theorems 1.1, 6.12, 6.13), none shared; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (local monodromy theorem 2001, finiteness of rigid cohomology 2002, p-adic Weil II 2002); §RD.2.33 is Theorem 6.13 of the 2001 paper, the form Berger uses to prove that de Rham representations are potentially semistable. Rests on the README and Kedlaya-LMT.

## Not verifiable

- André, *Filtrations de type Hasse-Arf et monodromie p-adique*, Théorème 0.1.1, cited beside Kedlaya in §RD.2.33: not among the texts held for this roadmap; no change alters a locator into it.

## Source issues

- **Misprint** in Kedlaya-LMT at Theorem 6.13, proof, printed p. 83: the source says the connection applied to the i-th basis vector is a sum over j<i of coefficients times the i-th vector; it should be times the j-th vector; affects nothing.
- **Misprint** in Kedlaya-LMT at Theorem 6.13, proof, printed p. 83: the source says to expand the connection of the j-th vector in the new basis with coefficients indexed by i; it should be the connection of the i-th vector; affects nothing.

## For the human reviewers

- none
