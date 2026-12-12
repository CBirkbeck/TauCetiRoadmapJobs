# Review of VonNeumannAlgebras (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 86 lines changed since `6f088b9`. The pull request's own change in that span is one word: V9.IntegrableDiscreteSeries no longer assumes G second-countable, which repairs the previous small correction and makes the item agree with its source line, its supplier BanachAlgebras §7.2 and its consumer RowTowerAndRallisIdentities 5.2a; the other changed lines are `main`'s text, taken in by a merge, and the folder now differs from `main` only by the V9 item. There are no findings. One small correction (the layer's Schur orthogonality and formal degree, which the item uses "as defined above", do not say for which groups they are stated) and one format note carried from the previous review; neither blocks. One item is left for the human reviewers: Barnes (1980) has no legal copy.

## C01 — V9.IntegrableDiscreteSeries is now stated for every unimodular locally compact group, but the Schur orthogonality and formal degree it takes "from above" do not say for which groups Layer 9 states them

An implementer of the item needs Schur orthogonality and `d_π` for a unimodular group that need not be second-countable, and cannot tell from Layer 9 whether the layer supplies them there. The item (line 2538) says "`d_π` its formal degree for that Haar measure (as defined above)" and its *Needs:* line (2565) cites "Schur orthogonality for square-integrable representations and formal degree (above)". The text above (lines 2498–2507) introduces the only standing group as "a unimodular second-countable locally compact group" (in the definition of a lattice) and then says "For square-integrable irreducible unitary representations construct coefficient maps into L²(G), prove their Schur orthogonality, define formal degree", with no group hypothesis of its own. On `(ℤ/2)^ℝ`, compact and not second-countable, the item now applies (every character is integrable, `d_χ=1`), while the layer's opening, read with its standing hypothesis, does not define `d_χ`.

The orthogonality relations need no countability (the Checks of the layer already state them for every compact G), so the smallest repair is a clause in the layer's sentence at line 2505: "For square-integrable irreducible unitary representations of a unimodular locally compact group (second countability is not used) construct coefficient maps…".

## N01 — `*` denotes both convolution and the involution in the route

In the route of V9.IntegrableDiscreteSeries (lines 2552 and 2556), `e_π*=e_π` and `e_π*f**f*e_π` can be read in more than one way. Writing the involution as a superscript (`e_π^*=e_π`, `e_π * f^* * f * e_π`) would remove the ambiguity.

## Questions for the author

- Does Barnes state the range of `ρ(e_π)` for an arbitrary unitary representation ρ at Lemma 1, p. 233, as the locator says, with Proposition 1 on the earlier pp. 230–231? No legal copy of the paper could be read, so I could not tell which part of the statement is his and which is supplied by the route written here.

## Previous findings

- none: the previous review had no findings. Its C01 (second-countability) is repaired: line 2538 now reads "Let G be a unimodular locally compact group with a fixed Haar measure". Its N01 (two uses of `*`) is not repaired and is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| V9.IDS without second countability: `e_π*e_π=e_π` | `G=(ℤ/2)^ℝ`, normalized Haar, nontrivial character χ, `d_χ=1`, `e=conj χ=χ` | `(e*e)(x)=∫χ(y)χ(y⁻¹x)dy=χ(x)·∫1=χ(x)`; `e(x⁻¹)=χ(x)=conj e(x)` | holds | none |
| V9.IDS without second countability: range of `ρ(e_π)` | same G; ρ trivial; ρ=χ; ρ=χ' ≠ χ | trivial: `∫χ=0`, `Hom_G(χ,1)=0`; ρ=χ: `∫χ·χ=1`, range ℂ; χ': `∫χχ'=0` | holds | none |
| V9.IDS on an uncountable discrete group | G discrete abelian infinite, counting measure | a character has `∑|χ|²=∞`, so no π is square-integrable: statement empty, not false | holds | none |
| Generality of V9.IDS against its texts | README line 2549; BanachAlgebras §7.2; RowTowerAndRallisIdentities 5.2a | statement: unimodular locally compact; source line: "every unimodular locally compact group"; supplier: no countability; consumer: "for every unimodular locally compact group" | agree | none |
| Formal degree "as defined above" | Layer 9 opening, lines 2498–2507, on `(ℤ/2)^ℝ` | standing group there second-countable; item's group not; `d_χ=1` by the compact Check (line 2581) | hypothesis of the layer's sentence unstated | C01 |

The rows of the previous review for untouched statements (the route identities on C₂, C₃ and S₃, the SL₂(ℝ) remark, the seeded locators of 13.1 and 13.2) stand as in the previous review, of `6f088b9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.2 | yes, on `main`, "7.2 Convolution and approximate identities" | yes: `(f*h)(x)=∫f(y)h(y⁻¹x)dμ(y)`, `f*(x)=c(x)·conj f(x⁻¹)`, "no standing second-countability" | covers the widened statement |
| V9.IntegrableDiscreteSeries | BanachAlgebras §7.3 A7.IntegratedRepresentations | yes, on `main` | yes: integrated operator of a uniformly bounded strongly continuous representation, multiplicativity for convolution on arbitrary locally compact Hausdorff groups, "intertwiner compatibility" | `ρ(f*)=ρ(f)*` is proved in the item's own route |
| V8.RegularL2 | BanachAlgebras §7.2 and §7.3 A7.RegularL2 | yes, on `main` (untouched by this pull request) | yes: A7.RegularL2 gives the unitaries `λ_xξ(y)=ξ(x⁻¹y)`, strong continuity, `‖λ(f)‖≤‖f‖₁`, `λ(f*)=λ(f)*`, `λ(u_U)ξ→ξ`, nondegeneracy and faithfulness for every G; §7.2 the convolution and the modular involution | passage untouched since `6f088b9` and identical to `main` |
| V8.RegularL2 | AmenableGroups Layer 7 | yes, on `main`: §7.2 "Measure-theoretic inputs", §7.3 "L¹ convolution and approximate identities" | yes: §7.2 states the σ-compact localization and continuity of translation on `L¹`; §7.3 chooses one kernel `h_U` per neighbourhood with `‖h ⋆ h_U − h‖₁ → 0` | untouched passage |
| V8.RegularL2 | BanachSpaceTheory B2 (James's criterion, in the paragraph on norm-continuous orbits in `M_*` that follows the item) | yes, §2.2 "James's theorem"; the pull request's additions to BanachSpaceTheory lie outside B1 and B2 | yes: a nonempty norm-closed bounded convex set on which every functional attains its real-part supremum is weakly compact, over ℝ and over a compatible 𝕜, which covers the closed convex hull in `M_*` | untouched passage |
| 13.2 | AmenableGroups Layers 5–7 | yes, on `main`: Layer 5 (§§5.1–5.5 Følner criteria for arbitrary discrete groups), Layer 6 (§6.1 the integers, §6.3 abelian groups), Layer 7 (locally compact Hausdorff groups, §7.5 the characterization) | yes: invariant means, discrete Følner theory, amenability of every abelian discrete group (so ℝ with the discrete topology) and locally compact amenability are stated there; the link's anchor is the Layer 5 heading | untouched passage; polynomial growth is proved in 13.2 itself |
| 13.2 | BanachSpaceTheory B1 | yes, B1 "Duality and weak topologies"; unchanged there by this pull request | yes: B1 gives "weak and weak-star continuity criteria by evaluation", which is what V13b.SpatialNorm uses to read the separating functional as evaluation at an element of A | untouched passage |

- The change since `6f088b9`: the pull request's own edit is the deletion of "second-countable" at README line 2538. The other changed lines (the tracial-state comparison in Layer 5, four `V5`/`V6` references rewritten as "Layer 5"/"Layer 6", `PROGRESS.md`, `STATUS.md`) are identical to `main`; the folder differs from `main` by the 44 lines of the V9 item only, and `Suggested.lean` is untouched.
- Library declarations opened at the pin for the merged-in sentence: `TauCeti.CStarAction.isKMSState_zero_iff` (`TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean`) and `PositiveContinuousLinearMap.ofReal_opNorm_eq_map_one` (`Mathlib/Analysis/CStarAlgebra/PositiveLinearFunctional.lean`): both exist.
- Cross-roadmap citations resolved: 7 (the table above); BanachAlgebras is on `main` and untouched by this pull request. One consumer of the item: RowTowerAndRallisIdentities 5.2a, whose wording now matches.
- Record: 14 layers at the merge base and at this head; no heading, labelled item or Lean declaration removed.
- Source locators checked against the text: 0 in the changed passage (Barnes 1980 has no legal copy); the seeded sample (13.1, 13.2) lies outside the change and stands as checked in the previous review. No locator is flagged unverified in the README.
- Automatic checks: all passed. Dependency check output: `depcheck: 38 roadmaps, 167 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/VonNeumannAlgebras/Suggested.lean` gave 33 `declaration uses sorry` warnings and nothing else. No statement of the file changed, so the one-tactic probe and the `#check` comparison were not repeated; the worker's elaborated signatures show no lost section binder.
- Pull request text: the description says each added section is "stated in the generality of its source"; with the repair this now holds of V9.IntegrableDiscreteSeries. Nothing in the title or description is contradicted by this folder's change.

Overlap check: read AmenableTracesOnCStarAlgebras (open heads and `main`), CStarAlgebras, FactorRigidity (on `main`); the results list was empty; nothing shared with the change: the projector of V9.IntegrableDiscreteSeries is owned here, `L¹(G)` and its integrated representations by BanachAlgebras §§7.2–7.3, which is cited, and the tracial-state predicate of AmenableTracesOnCStarAlgebras §1.1 is cited in `main`'s text.

Source independence: changed passages only; 1 changed passage (one word deleted from the statement of V9.IntegrableDiscreteSeries), 0 compared with its one source, Barnes 1980, whose text could not be read legally; no wording was added. No layer added, removed or reordered, so the arrangement was not compared. Largest share of the README's locators: anantharaman-popa, 38 of about 139 by a pattern count.

Research link: Layer 13 states the classification of injective factors (Connes; Haagerup 1987, 2016, uniqueness of the injective III₁ factor). The added projector (Barnes 1980), with Layer 9's formal degrees, is the general theorem behind RowTowerAndRallisIdentities 5.2a. Rests on the README's Summary and References and haagerup-2016 lines 49–52.

## Not verifiable

- Barnes 1980, Lemma 1 (p. 233) and Proposition 1 (pp. 230–231), cited in V9.IntegrableDiscreteSeries: no legal copy; the statement was checked by computation only.
- tomiyama-1957 Theorem 1, arveson-1969 Theorem 1.2.3 and the Takesaki locators of 13.1–13.2 (seeded sample, untouched text): not re-read; as in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: Barnes 1980 (Proc. Edinburgh Math. Soc. 23, 229–238, DOI 10.1017/S0013091500003114), the only source of V9.IntegrableDiscreteSeries (README lines 2538–2549), has no legal copy; its locators and the wording of the item were not compared with it.
