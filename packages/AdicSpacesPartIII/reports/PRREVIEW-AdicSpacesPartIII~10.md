# Review of AdicSpacesPartIII (pull request #5277 at beb795b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 37 changed lines since `9c39f15`. I checked the new §R2.12 and the added consumer sentence against de Jong's Lemma 7.1.9 and Conrad's Theorem 2.3.1, computed its four Checks, and ran the dependency check and the elaboration. Every sentence of §R2.12 is true, but two findings need changes: clause (2) concerns irreducible components and normalizations of rigid spaces, which nothing upstream defines and which AdicSpacesPartV, a consumer of this roadmap, owns, so the clause belongs there; and both clauses are cut down to complete local rings, the consumer's case, though both sources prove them for every (flat) object of `FS_R`. Three small corrections concern the coordination with #5304 (another §R2.12, and clause (1) as its §R2.14) and the description, which omits this folder; there are no format notes and nothing for a human to decide.

## R01 (P2) — Clause (2) of §R2.12 is about irreducible components and normalizations of rigid spaces, which neither this roadmap nor its suppliers define; AdicSpacesPartV owns them and consumes this roadmap, so the clause belongs there

As written, an implementer of clause (2) has no definition of "the irreducible components of `(Spf A)^rig`" to prove a theorem about. The one definition in the repository cannot be cited from §R2.12 without a cycle. Clause (2) (README lines 8057–8063) says that the irreducible components of `(Spf A)^rig`, "with their reduced structures, are the images under the normalization map" of the generic fibres of the components of `Spf Ã`. Its *Needs:* line (lines 8064–8066) lists only §R2.9's functor and two F0 units.

The affinoid notion (minimal primes of an affinoid algebra, RigidAnalyticGeometry §1.2) does not reach these spaces: `(Spf R[[x]])^rig` is the open disc, which is not quasi-compact. The global notion is needed: Conrad's images of the connected components of the normalization. In this README, irreducible components of a rigid space occur only in §R2.12. AdicSpacesPartII uses them only through RigidAnalyticGeometry §8.1's comparison for analytified schemes. The global normalization of a rigid space and its irreducible components are AdicSpacesPartV §1.1 (*rigid-normalization*) and §1.4 (*irreducible-components*). AdicSpacesPartV in turn cites this roadmap's R2.4–R2.5, R3.6 and R3.9 (its README lines 125, 574 and 594). The clause also uses two facts it does not cite: complete local rings are excellent, and so the normalization `Ã` is finite over `A` (SchemeAndStackFoundations §§0.20–0.21).

The smallest repair is as follows:

- State clause (2) in AdicSpacesPartV, as a new section at the end of its Layer 1 (after §1.8).
- Have it cite §§1.1 and 1.4 there, this roadmap's §R2.9 for the functor, and SchemeAndStackFoundations §§0.20–0.21 for the finiteness of `Ã`.
- Keep clause (1) in §R2.12 and drop "and irreducible components" from its title.
- Point CompletedCohomologyAndLocalGlobalCompatibilityPartII's use of the components (its §§5.2 and 6.1 and its supplier contracts) at the new section. AdicSpacesPartV is on `main` and comes before that roadmap in the merge order.

## R02 (P2) — §R2.12 is stated only for complete local rings, the consumer's case, although both of its sources prove it in more generality

A unit of a foundations roadmap stated in one consumer's special case cannot be cited for the same facts about other objects of `FS_R`. The next consumer then has to restate de Jong's lemma, and one roadmap on `main` already does.

- **Clause (1).** De Jong's Lemma 7.1.9 (p. 78) holds for every affine object `Spf A` of `FS_O`, in the setting fixed at the start of his §7.1: `A` noetherian and adic, and `A/I` finitely generated over the residue field for the largest ideal of definition `I`.
- **Clause (2).** Conrad's Theorem 2.3.1 holds for every nonempty `R`-flat object of `FS_R`, affine or not.
- **What §R2.12 says.** It restricts both clauses to "a complete local noetherian `R`-algebra whose residue field is finite over `κ`" (line 8050). That is the wording of the consumer's request.
- **The roadmap on `main` that needs more.** AdicSpacesPartIV's *coefficient-sheaf-faithfully-flat-cover* applies Lemma 7.1.9 to `A₀ ⊗̂ R`, for instance `𝒪_K⟨Y⟩[[T]]`. That ring is not local: `(ϖ, Y, T)` and `(ϖ, Y − 1, T)` are distinct maximal ideals. AdicSpacesPartIV cites de Jong directly because this roadmap has no such section, and §R2.12 as written could not serve it.

The smallest repair has three parts:

- State clause (1) for every affine object `Spf A` of `FS_R`: `A` a noetherian adic `R`-algebra with `ϖ` in its largest ideal of definition `I` and `A/I` finitely generated over `κ`.
- State clause (2), wherever R01 puts it, for every nonempty `R`-flat object of `FS_R` and its normalization.
- Keep the complete local ring as a Check: it satisfies the hypotheses with `I = 𝔪_A`.

The word "nonzero", redundant for a local ring, then becomes Conrad's non-emptiness. C02 explains how this repair meets #5304, which already states clause (1) in this generality.

## C01 — Two open pull requests add a §R2.12 to this roadmap

This pull request adds §R2.12 (points and components of generic fibres), and #5304 adds a §R2.12 on formal models with reduced special fibre. The second to merge renumbers its addition and its citations.

## C02 — Clause (1) restates in a special case what #5304 adds as §R2.14, and the description sets no order between the two pull requests

#5304 adds this roadmap's §R2.14 (*affine-berthelot-rig-points*): de Jong's Lemma 7.1.9 for every noetherian adic `R`-algebra whose reduction is finitely generated. Both pull requests also add a sentence under Downstream consumers naming CompletedCohomologyAndLocalGlobalCompatibilityPartII §§5.2 and 6.1, here for §R2.12 and there for §R2.14. The two conflict in this README, and the description names no order between them, although it does so for #3403 in SelmerIwasawaCohomology. Once both merge, the roadmap would state Lemma 7.1.9 twice and name two sections for one use.

The repair is to name the order in the description. The second to merge then cites the other's section for clause (1) and keeps a single consumer sentence. #5304's change to this folder has already been reviewed, so rebasing this pull request on it would be the smaller change: clause (1) becomes a citation of §R2.14.

## C03 — The description does not mention AdicSpacesPartIII

The table of new units ("24 new units in 11 supplier roadmaps") has no row for §R2.12. The head also contradicts the sentence "CompletedCohomologyAndLocalGlobalCompatibilityPartII keeps eight other declarations, which stand in passages this pull request does not change": at this head that README has no gap token left, and `gap:berthelot-points-components` has become citations of AdicSpacesPartIII §R2.12 in its §§5.2 and 6.1 and its contracts. The repair is to add the row "AdicSpacesPartIII | §R2.12 | CompletedCohomologyAndLocalGlobalCompatibilityPartII", update the counts, and replace the sentence on the eight declarations with what the head does.

## Verified sound

Previous findings: the previous report on this folder reviewed #5304, a different change. It made no finding, and its one small correction concerned that pull request's description, so it does not apply here.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §R2.12(1) points | `A = R` | `R[1/ϖ] = k`, one maximal ideal; `(Spf R)^rig = Sp k`, one point | holds | none |
| §R2.12(1), Check 1 | `A = R[[x]]` | `(x − ϖ)` maximal, point `x = ϖ` inside the open disc; `x − 1` a unit, no point at 1; both completions at 0 are `k[[x]]` | holds | none |
| §R2.12(1), Check 2 | `A = R[[x]]/(x²)` | `A[1/ϖ] = k ⊕ kx = k[x]/(x²)`, one maximal ideal; rigid local ring `k[x]/(x²)` | holds; nilpotent kept | none |
| §R2.12(1), non-flat | `A = κ` | `A[1/ϖ] = 0`; generic fibre empty | holds without flatness, as in de Jong | none |
| §R2.12(1) generality | `A = 𝒪_K⟨Y⟩[[T]]` (AdicSpacesPartIV) | not local: `(ϖ,Y,T) ≠ (ϖ,Y−1,T)`; `A/I = κ[Y]` finitely generated, so de Jong applies, §R2.12 does not | narrower than source | R02 |
| §R2.12(2), Check 3 | `A = R[[x,y]]/(xy)` | torsion free (`ϖ` prime, does not divide `xy`); minimal primes `(x)`, `(y)`; `Ã = R[[y]] × R[[x]]`; two discs meeting at 0 | holds | none |
| §R2.12(2), odd `p` | `ℤ_p[[x,y]]/(y² − x²(1+x))` | `√(1+x) ∈ ℤ_p[[x]]`; two minimal primes; components `y = ±x√(1+x)` meet only at `x = 0` | holds | none |
| §R2.12(2), `p = 2` | `ℤ_2[[x,y]]/(y² − x²(1+x))` | `x`-coefficient of `√(1+x)` is `1/2`, so a domain; `Ã = ℤ_2[[u]]`, `y/x = 1+u`; `u = 0, −2` lie over the origin | holds: one component, normalization 2-to-1 at 0 | none |
| §R2.12(2) flatness, Check 4 | `A = R[[x]]/(ϖx)` | `A[1/ϖ] = k`, one point; `Ã = R × κ[[x]]`; images `{pt, ∅} ≠ {pt}` | fails without flatness; Check true | none |
| §R2.12 "nonzero" | any local `A` | local rings are nonzero by definition | redundant | in R02 |
| §R2.12(2) provider | `(Spf R[[x]])^rig` | open disc, not quasi-compact, so the affinoid notion does not apply; global notion only AdicSpacesPartV §1.4 | no provider upstream | R01 |
| Consumer sentence, lines 11706–11707 | the consumer's *Needs:* lines | §5.2 (its line 343) and §6.1 (its line 399) cite AdicSpacesPartIII §R2.12 | true | none |
| Signature leads (untouched) | `#check @` on two R2.1 theorems | `[Huber.IsCompleteRankOneBase O ϖ]` present in both elaborated types | display artefact | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R2.12 | §R2.9 *berthelot-type-rig-functor-nonnoetherian-base* (this roadmap) | yes, line 6774 | yes: `X^rig` on `FS_C` with `C = R`; the open disc for Check 1 | internal |
| §R2.12 | F0 *locally-noetherian-formal-scheme*, *formal-spectrum* | yes, lines 806 and 377 | yes | internal |
| §R2.12(2) | irreducible components and normalization of rigid spaces (uncited) | only AdicSpacesPartV §§1.1, 1.4 (lines 181, 256) | — | R01 |
| §R2.12(2) | excellence of complete local rings, finiteness of `Ã` (uncited) | SchemeAndStackFoundations §§0.20–0.21 | yes | R01 |
| Downstream consumers (lines 11706–11707) | CompletedCohomologyAndLocalGlobalCompatibilityPartII §§5.2, 6.1 | yes | uses §R2.12 for points and components | true |

- Source locators checked: 2. De Jong's Lemma 7.1.9, printed p. 78 (deJ lines 2553–2560), with the setting of §7.1 (deJ lines 2427–2442). Conrad's Theorem 2.3.1 with its setting in §2.3 (Conrad-IC lines 755–761), read from the author's copy. None of the 15 targets of the seeded sample falls in a changed or affected passage.
- Library: `Suggested.lean` is unchanged by this pull request (0 lines), and §R2.12 adds no declaration. I elaborated `#check @` for two of the nine flagged theorems: the instance binder is present.
- Cross-roadmap citations resolved: 9. They are: CompletedCohomologyAndLocalGlobalCompatibilityPartII §§5.2 and 6.1 and its contracts (its lines 343, 399, 616–618); AdicSpacesPartV §§1.1 and 1.4 and its citations of this roadmap (its lines 125, 574, 594); AdicSpacesPartIV *coefficient-sheaf-faithfully-flat-cover* on `main`; SchemeAndStackFoundations §0.21; and #5304's §§R2.12–R2.14 of this README at its head.
- The record: no layer, heading or item of the merge base is removed or retitled, one heading is added, and the only old line that changes is line 11706, which grows at its end inside Downstream consumers.
- Automatic checks: every check passed on this head. The dependency check printed `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: 22 `sorry` warnings, no error, no other warning.
- Overlap check: I read AdicSpacesPartII, AdicSpacesPartIV, ClassicalAdicEtaleCohomology, AdicEtaleGeometry and AdicSpacesPartV on `main`, and this folder at #5304's head. Clause (1) is shared with this roadmap's §R2.14 at #5304 (one owner, AdicSpacesPartIII; C02). AdicSpacesPartV §1.4 owns the components that clause (2) uses (R01). AdicSpacesPartIV cites de Jong's lemma directly (R02). ClassicalAdicEtaleCohomology and AdicEtaleGeometry share nothing with §R2.12.
- Source independence: changed passages only. 2 passages compared with 2 sources (deJ, Conrad-IC); the longest shared run is three words ("functorial in A"), which the mathematics forces. Locators in the added text: deJ 1 and Conrad-IC 1. No layer is added, removed or reordered, so contents were not compared.
- Research link: §R2.12 restates de Jong (1995, Lemma 7.1.9) and Conrad (1999, Theorem 2.3.1). CompletedCohomologyAndLocalGlobalCompatibilityPartII §§5.2 and 6.1 use these generic-fibre facts for the density of crystalline and benign points in framed deformation spaces (Böckle–Iyengar–Paškūnas). The roadmap's headlines are Raynaud's and Kiehl's theorems and rigid GAGA (README summary; deJ and Conrad-IC read).

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
