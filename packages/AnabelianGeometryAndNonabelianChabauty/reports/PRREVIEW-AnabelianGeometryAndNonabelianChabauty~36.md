# Review of AnabelianGeometryAndNonabelianChabauty (pull request #6684 at 99eaadc)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 4 changed lines since `05dde72`. The two changed lines of §3.9 were read with the section they cite (DecompositionGroupsOfNumberFields §1.3, added by this pull request) and with that roadmap's own suppliers. The added sentence is true mathematics, but the new supplier citation closes a loop of three roadmaps (this one, DecompositionGroupsOfNumberFields, LocalAnabelianGeometry), so no merge order puts every supplier first: one finding (P2). There is one format note in untouched text and nothing for a human to decide.

## R01 (P2) — The new supplier citation of DecompositionGroupsOfNumberFields §1.3 makes this roadmap a consumer of a roadmap that consumes it

With the new item in the `Use` line of "Centre-freeness needed for geometric conjugacy" (§3.9, `README.md` line 6315) the three roadmaps supply each other in a circle, so none of them can be placed after all of its suppliers:

- this roadmap, §3.9, now uses DecompositionGroupsOfNumberFields §1.3;
- DecompositionGroupsOfNumberFields uses LocalAnabelianGeometry §§2.1–2.3 (its §3.2 and §4.2, `*Needs:*` at lines 513 and 589, and its contract "From LocalAnabelianGeometry", line 701);
- LocalAnabelianGeometry, on `main`, uses this roadmap's §3.5 for `Z(G_K) = 1` (its §5.5, `*Needs:*` at line 747, the Dependencies of its Layer 5 at line 804, and its contract "From AnabelianGeometryAndNonabelianChabauty", line 970).

Before this change the only edge among the three was LocalAnabelianGeometry → this roadmap. Section by section nothing is circular (§1.3 there rests on its Layers 0–1 only, and §3.5 here does not use §3.9), but supply between roadmaps has one direction, and here it has none.

The citation is not needed by the statement. Line 6419 records that every number field is sub-p-adic, so `Z(G_K) = 1` for a number field is already the sub-p-adic case of this section, proved from §3.5 and the punctured elliptic curve. The smallest repair is therefore to take the item "DecompositionGroupsOfNumberFields §1.3 (centre-freeness for number fields)" out of the `Use` line and the sentence "For a number field K, centre-freeness of `G_K` is … §1.3, through F. K. Schmidt's theorem on decomposition groups, with no curves." out of the paragraph above it, which returns the folder to `main`; the relation between the two proofs can stay where DecompositionGroupsOfNumberFields already records it, in its scope section (its lines 641–642, reworded to say that §3.9 here proves the sub-p-adic case by another route). If the citation is to stay, the loop has to be opened on another edge, by moving ownership: for instance the local centre-freeness that LocalAnabelianGeometry takes from §3.5 here would have to live in a roadmap that none of the three supplies.

## N01 — Untouched text: code spans in §4.6 and the supplier contracts take in prose words

Line 6703 of `README.md` has the code spans "`subgroup H¹_g(G_F,V)`" and "`H¹_g at`", and line 9035 has "`subgroup H¹_g`". Moving "subgroup" and "at" outside the backticks fixes them. For a separate pull request.

## Previous findings

The previous report (of pull request #3027 at `382c87f`) had no finding and no small correction.

- Its N01 (code spans) — not repaired, in untouched text: the spans stand, now at lines 6703 and 9035. N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Added sentence of §3.9: `Z(G_K) = 1` for a number field K, by DecompositionGroupsOfNumberFields §1.3 | `Ω = K̄` (algebraically closed, so solvably closed, Galois over K); `Ω = ℚ^ab`; `Ω = K` | `K̄`: hypotheses of §1.3 hold, centre trivial. `ℚ^ab`: group abelian, centre everything, but not solvably closed. `Ω = K`: a number field has cyclic extensions, not solvably closed, excluded | True; §1.3 covers the use | none to the mathematics; R01 on the supply |
| §1.3 there, proof of injectivity of `G(Ω/k) → Aut(G(Ω/K))` | g centralizing `G(Ω/K)`; primes `P ≠ P'` | `g G_P(Ω/K) g⁻¹ = G_{gP}(Ω/K) = G_P(Ω/K)`, infinite, so `G_{gP} ∩ G_P ≠ 1`, `gP = P`; then `g ∈ G_P ∩ G_{P'} = 1` | Derivation from §1.2 holds; two primes exist over 2 and 3 | none |
| §3.9 statement (untouched): conjugator has trivial image in `G_K` | base `S₃`, trivial source; abelian base with identity extension | `S₃`: every element conjugates the unique map, images nontrivial (surjectivity needed). Abelian: every element fixes the identity map (centre-freeness needed) | Both Checks true, unaffected by the change | none |
| Supply among the three roadmaps | edges read from the `*Needs:*` lines and contracts | this roadmap → DGNF (§3.9, new); DGNF → LocalAnabelianGeometry (§§3.2, 4.2); LocalAnabelianGeometry → this roadmap (§5.5) | A 3-cycle of roadmaps; no section-level cycle | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.9 (Centre-freeness needed for geometric conjugacy) | DecompositionGroupsOfNumberFields §1.3 | yes, at this head (line 310; the roadmap is added by this pull request) | yes | trivial centre of `G(Ω/k)` for solvably closed Galois `Ω/k`, with `Z(G_k) = 1` named; closes a loop through LocalAnabelianGeometry (R01) |
| §3.9 (Centre-freeness needed for geometric conjugacy) | EtaleCohomologyFoundations §F.0.A2 | yes, line 569 | yes | the arithmetic fundamental-group sequence; citation unchanged |

- Changed passages: one sentence added to a proof paragraph and one item added to a `Use` line, both in §3.9; no source locator added or changed, no heading, layer or Lean declaration added or removed (8 layers at the merge base, 8 at the head).
- Seeded sample: none of the fifteen targets lies in the changed passages or is affected by them; they stand as previously reviewed.
- Cross-roadmap citations resolved: 2 (table above), plus the supplier contracts and `*Needs:*` lines of DecompositionGroupsOfNumberFields (22 needs lines) and of LocalAnabelianGeometry (lines 36, 743–748, 804, 889, 970–973) read for the direction of supply.
- Library: no declaration on the centre of an absolute Galois group in the pinned Mathlib or Tau Ceti (searched `center` with `absoluteGaloisGroup`); nothing to cite instead.
- Dependency check for this roadmap: `depcheck: 38 roadmaps, 161 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. It follows this roadmap's own edges; the loop of R01 was found by reading the suppliers' contracts. DecompositionGroupsOfNumberFields is not in the merge order yet (not a defect).
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (61:8); the file is unchanged and its three elaborated types are those of the previous review.
- Pull request text: its one statement about this folder (§3.9 now cites §1.3 for `Z(G_K) = 1` of a number field, a route with no curves) agrees with the head.
- Open pull requests: four others change this roadmap and each merges cleanly with this head; no id this README cites is dropped or defined only by an open revision.

Overlap check: read InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology, PadicHodgeTheory (closest on main and open by vocabulary; the list by results is empty), and DecompositionGroupsOfNumberFields and LocalAnabelianGeometry for the changed citation. Centre-freeness of `G_K`: p-adic, finitely generated over `ℚ_p` and sub-p-adic fields are this roadmap's (§§3.5, 3.9); the number-field route through F. K. Schmidt's theorem is DecompositionGroupsOfNumberFields §1.3, which its scope section says. Nothing else shared.

Source independence: changed passages only: 1 added sentence and 1 added citation item, neither with a source locator; 0 passages stood beside a source, none shared. Largest share of locators in the whole README is kim2005 (136 of 522, as counted in the last full review). No layer is added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2 and 4–6 develop the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Hom and Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999), whose centre-freeness lemma the change touches. Rests on the README and its sources.

## Not verifiable

- NSW 12.1.5–12.1.6, cited by DecompositionGroupsOfNumberFields §1.3 and not by this folder: the book was not read; the statement used was checked by the derivation from its §1.2 instead.

## Source issues

- none

## For the human reviewers

- none
