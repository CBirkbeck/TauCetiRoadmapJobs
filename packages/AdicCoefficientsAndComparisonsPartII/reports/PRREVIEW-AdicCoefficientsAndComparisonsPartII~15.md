# Review of AdicCoefficientsAndComparisonsPartII (pull request #6668 at b9f91cb)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `8768789`, and a reading of the title and description against this head. The one changed sentence, in the route of §1.6, is correct: it now says where the open U of §0.6 (i) comes from and which source gives flatness and which finite presentation, and it agrees with Stacks 052A and with the step of temkin17 it restates. No finding; one small correction (the description's entry for this roadmap leaves out the §1.6 edit and the move of the §0.6 route) and one format note carried from the previous review. Nothing is left for a human to decide.

## C01 — The description's entry for this roadmap does not say that the route of §0.6 leaves this README, nor what changes in §1.6

The entry reads "`AdicCoefficientsAndComparisonsPartII` §0.6 keeps its id and heading and takes both statements from §4.12a, so the theorem is stated in one place." That is true of this head, but a reader of the description alone does not learn three things the change does in this folder: the proof route and the worked example of §0.6 no longer stand here (they are in SchemeAndStackFoundations §4.12a, whose third Check is the example); the *Needs:* line of §0.6 shrinks to §4.12a alone; and §1.6, which the description names only among the "sections edited", has a reworded route step and a new *Needs:* item, SchemeAndStackFoundations §4.12. The sentence before it, "The statements, route and locators (Stacks 0815, 081R) are those of the adic roadmap's §0.6", is likewise true only of §0.6 as it is on main, since at this head §0.6 has no route.

Text that would be right, in place of the entry: "`AdicCoefficientsAndComparisonsPartII` §0.6 keeps its id, heading and locators and takes both statements from §4.12a; its proof route and example now stand in §4.12a and its *Needs:* line cites §4.12a alone. The route of §1.6 applies §0.6 (i) over a nonempty affine open of the integral base and cites SchemeAndStackFoundations §4.12 (flatness) and Stacks 052A (finite presentation); its *Needs:* line gains §4.12." And "those of the adic roadmap's §0.6 on main" in the sentence before.

## N01 — The Dependencies paragraph of Layer PA.0 keeps an item that only the former route of §0.6 cited

The paragraph (line 343) still lists "SchemeAndStackFoundations §0.9, noetherian approximation and finite-presentation descent" as an item of its own. No *Needs:* line of the layer cites it in that form at this head (§0.9 is still covered by the range §§0.9, 0.16–0.21, and §4.12a by the range §§4.11–4.20). Dropping the item, or naming §4.12a in its place, would make the paragraph match the *Needs:* lines.

## Previous findings

The previous review, of `8768789`, had no finding (no R01); its two non-blocking remarks are accounted for here.

- C01 of the previous review — repaired: "§PA.0.6 (i), with U a nonempty affine open of the integral X_i, hence quasi-compact and dense, over which Y_j → X_i is flat and of finite presentation: SchemeAndStackFoundations §4.12 for flatness, Stacks 052A for finite presentation" (line 484).
- N01 of the previous review — not repaired: line 343 is unchanged; written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.6 route, flattening step (line 484) against §0.6 (i), SchemeAndStackFoundations §4.12 and Stacks 052A | Clause comparison | §0.6 (i) needs: base qcqs, U qc open, f finite type qs, flat + lfp over U. Route supplies: X_i qcqs integral, U affine (qc), 052A: flat and fp over a dense open | All four hypotheses supplied | None |
| Same step, "nonempty affine open … hence quasi-compact and dense" | X_i integral; X_i = Spec V, V a valuation ring with non-finitely-generated maximal ideal m, U = D(a), 0 ≠ a ∈ m | Integral ⇒ irreducible ⇒ every nonempty open dense; affine ⇒ qc. D(a) = Spec V[1/a] nonempty since a not nilpotent | True | None |
| Same step, finite presentation needed only over U | V as above (rank 1), Y = Spec V/m, U = Spec Frac V | V/m finite type, not fp over V (m not f.g.). Y_U = ∅: flat, fp. Blow-up of (a) = identity; strict transform = V/m modulo a-power torsion = 0: flat, fp | §0.6 (i) applies and concludes as stated; total transform is not fp | None |
| Same step, Y = Spec V[x]/(ax), U = D(a) | V any domain, 0 ≠ a non-unit | Y_U = Spec V[1/a][x]/(x) ≅ U. Centre (a) invertible, blow-up identity; strict transform V[x]/(x) = V, flat fp; V[x]/(ax) has a-torsion, not flat | Agrees with the route's conclusion "then f is flat of finite presentation" | None |
| §1.6 against temkin17 proof of Lemma 3.1.6 | Step comparison (temkin17 lines 744–750, printed p. 115) | Source: Raynaud–Gruson via Stacks 081R, f not of finite presentation, flat and fp over a nonempty open by 052A. README: §0.6 (i) (= 081R), same open, same two properties | Agree | None |

The rows of the previous review for untouched statements stand as in that review, of `8768789`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.6 | SchemeAndStackFoundations §4.12, generic flatness | yes, on main and at this head (README line 7760; `generic_flatness` in its Suggested.lean) | yes for what it is now cited for: flatness over a dense open, S integral, f of finite type, no noetherian hypothesis | finite presentation is now attributed to Stacks 052A in the route |
| §1.6 | §0.6 (i) of this roadmap, hence SchemeAndStackFoundations §4.12a (i) | yes, at this head (README line 7792) | yes: qcqs base, qc open U, finite type and quasi-separated, flat and lfp over U | unchanged statement; route of §4.12a gained locators only |

- Source locators checked against the text: 2. Stacks Proposition 29.28.1 (052A) in the Stacks chapter on morphisms (text lines 2285–2292: S integral, f finite type, conclusion flat and of finite presentation over a dense open); temkin17 line 749 (proof of Lemma 3.1.6, p. 115).
- Seeded sample: none of the fifteen targets lies in the changed passage or depends on it (§1.6 is not among them); they stand as in the previous review.
- Library and supplier declarations opened: `Formal.generic_flatness` in TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean (`[IsIntegral S] [LocallyOfFiniteType f] [QuasiCompact f]`, conclusion flatness over a dense open). No Lean file of this folder changes.
- Cross-roadmap citations resolved: the 2 of the table; also the sentence about §0.6 in EtaleDualityAndPerverseSheavesPartII's Scope entry (line 1541) and the consumer lines of SchemeAndStackFoundations (lines 9933–9935), both true of §0.6 at this head.
- Changes outside the folder since `8768789`: EtaleDualityAndPerverseSheavesPartII (one Scope sentence) and SchemeAndStackFoundations §4.12a (locators added to its route: Stacks 04II, 080A, 080F, 080G, 080I). Both are folders of this pull request; §4.12a's statements (i) and (ii), which §0.6 takes, are unchanged. No path outside the four folders changes.
- Elaboration: `lake env lean` on TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean exits 0; the only warnings are the two `sorry` (lines 127, 137). The six elaborated signatures are those of the previous review.
- Automatic checks: all passed. Dependency check: `depcheck: 40 roadmaps, 156 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Pull request text, read against this head: the title names the SchemeAndStackFoundations addition, which is the change. Verified true: §4.12a has parts (i) and (ii), the comparison with §4.11, the deduction of §4.12's case, a route and five Checks; its route cites Stacks 04II, 080A, 080F, 080G, 080I; one sentence of §4.12 points to §4.12a; CrystallineCohomologyPartII cites §4.12a (i) in §1.5 (line 414) and in its contracts (line 1883) and names this roadmap nowhere; the EtaleDualityAndPerverseSheavesPartII sentence is as described; "No Lean file changes" holds. It revises a roadmap on main; in this folder no heading, layer, item id or Lean declaration is removed or renumbered and no supplier roadmap is added or dropped. What it leaves unstated is C01.

Overlap check: read LocalUniformization, ToroidalSemistableReduction, LogicAndDefinabilityInNumberTheoryPartII (main) and EtaleDualityAndPerverseSheavesPartII (this pull request); none states flattening. Flattening over quasi-compact quasi-separated bases has one owner, SchemeAndStackFoundations §4.12a, which §0.6 cites. The other open pull request changing this folder merges cleanly with this head.

Source independence: changed passages only: 1 passage (the flattening step in the route of §1.6) compared with 2 sources (temkin17 proof of Lemma 3.1.6; Stacks 052A), none shared beyond "flat and of finite presentation", which the mathematics forces; largest share temkin17, 46 of 120 keyed locators, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: the layers lead to Temkin's desingularization by p-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023); §0.6 is the Raynaud–Gruson flattening input of temkin17 Lemma 3.1.6 and ilo14 X Theorem 3.4. Rests on the README's summary and those two texts.

## Not verifiable

- none

Automatic checks set aside as false positives: the citation lookup reports the generic-étaleness predicate on alterations named in the SchemeAndStackFoundations contract (line 1684) as found nowhere; it is declared in that roadmap's own Suggested.lean (line 1259), which the lookup does not search.

## Source issues

- none

## For the human reviewers

- none
