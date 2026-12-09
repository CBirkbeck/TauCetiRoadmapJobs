# Review of SelmerIwasawaCohomologyPartII (pull request #4856 at dcd4f41)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `6efc72c`. Accepted with no finding. The change replaces gap hermitian-local-global on AdelicAlgebraicGroups by a citation of HermitianFormsAndLattices §§3.1–3.2 and 3.4 on `main`; those sections were read and do state the Hasse principle, the existence theorem with prescribed local invariants and the coherence criterion that §2.1 needs, and the edge creates no cycle. The folder is identical to the head the previous review read, so its two small corrections and one format note on untouched text stand, none blocking; one point of board bookkeeping is left for the human reviewers.

## C01 — The description does not say that this roadmap's gap is closed by a roadmap other than its declared supplier

The description says "54 gap declarations become ordinary citations: 49 of the new units and 5 of sections that `main` already had", and names neither the five nor SelmerIwasawaCohomologyPartII. A reader takes every closed gap to be met by its declared supplier. Here it is not: the contract "### From TauCetiRoadmap.AdelicAlgebraicGroups" is deleted and a new supplier, HermitianFormsAndLattices (part of RiemannHypothesisForDirichletLFunctions), is cited in the *Needs:* line of §2.1, in the dependencies of Layer 2, in Scope and ownership and in the supplier contracts (README lines 137, 262, 800, 988–990). The new units of AdelicAlgebraicGroups in this pull request (§§2.8, 3.9, 4.15) have no hermitian content.

One bullet would complete it: "In SelmerIwasawaCohomologyPartII, gap hermitian-local-global, declared on AdelicAlgebraicGroups, becomes a citation of HermitianFormsAndLattices §§3.1–3.2 and 3.4 on `main`; AdelicAlgebraicGroups is no longer a supplier of that roadmap."

## C02 — The new contract paragraph places the definite/indefinite switch in ltxzz §§3.4 and 5.1, which do not contain it

The contract at line 990 says the switch is "used in ltxzz §§3.2, 3.4 and 5.1". A reader who opens those sections does not find it: §3.2 has only Definition 3.2.1, the two kinds of standard space (ltxzz line 1159); §3.4 is on unitary abelian schemes (from ltxzz line 1328); §5.1 fixes the special inert prime and the CM data (from ltxzz line 2591). The paper invokes the Hasse principle for hermitian spaces in exactly three places: Remark 4.2.5 (p. 38, ltxzz line 1772), the existence of a definite uniformization datum after Definition 4.4.1 (p. 44, ltxzz line 2014) and of an indefinite one after Definition 5.2.6 (p. 58, ltxzz line 2735); the datum of §2.1 takes the last (§6.1, p. 107, ltxzz line 5188).

"used in ltxzz Definitions 4.4.1 and 5.2.6 (with Definition 3.2.1 for the two kinds of standard space)" would point to the right places.

## N01 — Untouched text: 169 locators across the README (95 lines) cite lines of a text extraction that a reader does not have

Examples are "ltxzz line 5136" in §2.1 and "ltxzz line 196" in Scope and ownership. A reader holding the arXiv or published version cannot resolve them. Most stand beside a theorem, definition or section number, so dropping the line numbers, or giving the printed page, loses nothing. For a separate pull request.

## Previous findings

The previous review, of this same folder text at an earlier head of this pull request, had no finding.

- C01 (previous): not repaired. The description's counts now read 54 and 5, but it still names neither this roadmap nor its change of supplier; raised again as C01.
- C02 (previous): not repaired; line 990 is unchanged; raised again as C02.
- N01 (previous): untouched text, unchanged; kept as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.1 *Needs:* HermitianFormsAndLattices §§3.1–3.2, 3.4 (changed) | ltxzz §6.1 p. 107 (line 5188): datum contains the indefinite uniformization datum of Definition 5.2.6 | existence of V′ from §3.2 (prescribed d_v, signatures), uniqueness from §3.1 | supplied | none |
| Switch witness, N=2 | F=ℚ(i), F⁺=ℚ, p=3; V°=⟨1,1⟩, V′=⟨1,−3⟩ | η(det V′): ∞ (−1)^1=−1; 3: v₃(−3) odd, inert, −1; 2: (−3,−1)₂=+1; product +1; V° all +1 | V′ exists, differs from V° exactly at ∞ and 3 | none |
| Negative control | change V° only at ∞ to (1,1) | product (−1)(+1)(+1) = −1 | no global space, as the §3.4 Check | none |
| General switch, rank N, CM F/F⁺ | signature (N,0)→(N−1,1) at τ∞, class changed at inert p | η_τ∞: +1→−1; η_p flips; two sign changes, product stays +1 | §3.2 criterion holds for every N≥1 | none |
| §3.2 versus §3.4 conventions | ε = η((−1)^(n(n−1)/2) det) against η(det) | ∏_v η_v((−1)^(n(n−1)/2)) = 1 for a global element | the two product criteria agree | none |
| Contract: "for CM F/F⁺" against supplier generality | supplier: any quadratic extension of number fields; n≥1 | CM: every real place of F⁺ inert, so every signature is prescribed | CM case included | none |
| Contract: §3.1 Hasse classification | ℚ(i)/ℚ: ⟨1,1⟩, ⟨1,2⟩, ⟨1,3⟩ | 2=N(1+i): isometric; v₃(3)=1 with 3 inert: ⟨1,3⟩ differs at 3 | matches supplier Check | none |
| Contract locator "ltxzz §§3.2, 3.4 and 5.1" | ltxzz lines 1157–1162, 1328, 2591; "Hasse" at 1772, 2014, 2735 only | switch at Definitions 4.4.1 (p. 44) and 5.2.6 (p. 58) | locator off | C02 |
| Scope sentence, line 800 | supplier's scope paragraph; AdelicAlgebraicGroups at this head | supplier says §§3.1–3.2 meet this roadmap's request; no hermitian classification unit in AdelicAlgebraicGroups | single owner | none |
| Layer 2 Dependencies, line 262 | gap occurrences at merge base: lines 137, 262, 800, 990, 994 | all five replaced or deleted at head; 0 left | consistent | none |
| Seeded targets §§1.5, 2.2, 2.4, 2.5, 4.1–8.4 | diff hunks at lines 137, 262, 800, 988 | none of their statements or *Needs:* lines is in a hunk, none cited the gap | untouched, unaffected | none |
| Headlines §§8.1, 8.2, 8.4 | merge base against head | text identical; gaps declared in README 19 → 18 | unaffected | none |

- Source locators read against the text: 6 (ltxzz Definition 3.2.1, §3.4 opening, §5.1, Remark 4.2.5, Definitions 4.4.1 and 5.2.6, §6.1 p. 107).
- Library declarations opened: none; the changed text names none and `Suggested.lean` declares none.
- Cross-roadmap citations resolved: HermitianFormsAndLattices §§2.4, 3.1, 3.2, 3.4 on `main` (the file at this head is identical to `main`'s); AdelicAlgebraicGroups at this head; PELModuliPartII on `main`, which cites the same §3.2 for the same datum.
- Dependency check output: `depcheck: 48 roadmaps, 198 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new supplier is on `main`; its only mention of this roadmap is in its scope paragraph, not a needs line.
- Record: the 8 layers of the merge base are all present with their titles; the one removed heading is a supplier-contract subsection whose content the new contract restates.
- Automatic checks: all pass; nothing outside the pull request's own roadmap folders changed.
- Elaboration of `Suggested.lean`: exit 0, no output. The file is unchanged and declares nothing, so the `#check` comparison and the one-tactic probe have no subject; its docstring names each headline with the carrier it lacks.
- Downstream use: not rerun (review of a change). The one clause touched, existence of the indefinite uniformization datum in §2.1, has provider HermitianFormsAndLattices §3.2 (uniqueness §3.1, criterion §3.4).

Overlap check: read IgusaVarietiesAndTorsionConcentrationPartII, PELModuliPartII, PotentialAutomorphyInfrastructurePartII (the third list is empty); the one shared object the change touches, Landherr's Hasse principle and existence theorem for hermitian spaces, is owned by HermitianFormsAndLattices §§3.1–3.2 and cited by both this roadmap and PELModuliPartII; nothing else shared.

Source independence: changed passages only; 3 passages (contract paragraph, Scope sentence, *Needs:* entry) compared with 2 texts (ltxzz at Definitions 3.2.1, 4.4.1, 5.2.6; HermitianFormsAndLattices Layer 3), none shared beyond standard terms; largest share ltxzz; no layer added, removed or reordered, so contents not compared.

Research link: Layers 5–8 state the two explicit reciprocity laws and the rank-zero and rank-one theorems of Liu–Tian–Xiao–Zhang–Zhu (arXiv 2019, published 2022) toward the Beilinson–Bloch–Kato conjecture for Rankin–Selberg motives; the changed citation supplies Landherr's theorem behind their uniformization data. Rests on the README's references and ltxzz as read.

## Not verifiable

- Whether the 18 gaps still declared will be met is a contract on the suppliers, not certified here.
- The numbering of ltxzz Definitions 4.4.1 and 5.2.6 in the published version was not compared; the arXiv text was read.

## Source issues

- none

## For the human reviewers

- The board's plan for this package lists 21 gaps; the README at this head declares 18. hermitian-local-global (closed here), rigid-r-equals-t and eventual-rigidity (both on GlobalGaloisDeformations) are no longer declared, so announcements of them are obsolete.
