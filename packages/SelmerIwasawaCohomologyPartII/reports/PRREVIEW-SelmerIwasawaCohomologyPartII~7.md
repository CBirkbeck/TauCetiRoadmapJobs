# Review of SelmerIwasawaCohomologyPartII (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `6efc72c`. Accepted with no finding. The change withdraws gap hermitian-local-global on AdelicAlgebraicGroups and cites HermitianFormsAndLattices §§3.1–3.2 and 3.4 on `main` instead. Those sections state Landherr's Hasse principle, the existence theorem with prescribed local invariants and the coherence criterion, for every quadratic extension of number fields. That covers the indefinite uniformization datum that §2.1 bundles, and it creates no cycle. There are two small corrections and one format note on untouched text, none blocking, and one point of board bookkeeping for the human reviewers.

## C01 — The description does not say that this roadmap changes supplier: the gap declared on AdelicAlgebraicGroups is closed by a roadmap other than its declared supplier

The description counts "53 gap declarations become ordinary citations: 49 of the new units and 4 of sections that `main` already had" but names neither the four nor SelmerIwasawaCohomologyPartII. A reader would therefore take every closed gap to be met by its declared supplier. Here it is not: the contract "### From TauCetiRoadmap.AdelicAlgebraicGroups" (gap hermitian-local-global) is deleted, and a new supplier, "### From TauCetiRoadmap.RiemannHypothesisForDirichletLFunctions.HermitianFormsAndLattices", is cited in §2.1, in the dependencies of Layer 2 and in Scope and ownership (README lines 137, 262, 800, 988–990). AdelicAlgebraicGroups gains no hermitian unit in this pull request; its new units are §§2.8, 3.9 and 4.15.

Adding one bullet would make the description complete: "In SelmerIwasawaCohomologyPartII, gap hermitian-local-global, declared on AdelicAlgebraicGroups, becomes a citation of HermitianFormsAndLattices §§3.1–3.2 and 3.4 (part of RiemannHypothesisForDirichletLFunctions, on `main`), which state Landherr's Hasse principle, the existence theorem and the coherence criterion. AdelicAlgebraicGroups is no longer a supplier of that roadmap." Listing the other three citations of sections already on `main` would complete the count.

## C02 — The new contract paragraph places the definite/indefinite switch in ltxzz §§3.4 and 5.1, which do not contain it

The paragraph at line 990 says the switch is "used in ltxzz §§3.2, 3.4 and 5.1". A reader who opens those sections will not find it:

- §3.2 contains only Definition 3.2.1, the two kinds of standard space (ltxzz line 1159).
- §3.4 treats unitary abelian schemes.
- §5.1 fixes the CM type, the rank-one skew-hermitian space W₀ and ϖ (ltxzz lines 2591–2605).

The switch is where ltxzz invokes "the Hasse principle for hermitian spaces": the existence of a definite uniformization datum in Definition 4.4.1 (pp. 43–44, ltxzz line 2014) and of an indefinite one in Definition 5.2.6 (p. 58, ltxzz line 2735). Remark 4.2.5 (p. 38, ltxzz line 1772) uses the isometry half. The datum of §2.1 takes the indefinite one from ltxzz §6.1 (p. 107, ltxzz line 5188).

Reading "used in ltxzz Definitions 4.4.1 and 5.2.6 (with Definition 3.2.1 for the two kinds of standard space)" would point to the right places.

## N01 — Untouched text: about two hundred locators across the README cite source lines that only the worker's text extraction has

Examples are "ltxzz line 5136" in §2.1 and "ltxzz line 1259" in Conventions, about 200 occurrences on 98 lines. A reader holding arXiv v3 or the published article cannot resolve them. Most already sit beside a theorem, definition or section number, so dropping the line numbers, or replacing them with printed pages, loses nothing. This is for a separate pull request.

## Previous findings

The previous review was of the pull request that added this roadmap; it had no finding.

- C01 (previous): no longer applicable. It concerned the merge-order blocks of that pull request's description, and that pull request has merged.
- C02 (previous): repaired. The sentence of gap native-shimura (line 912) now asks for "the same isomorphisms for the blowup Q of §2.6 here of the product of two almost self-dual models (ltxzz Lemma 5.11.2)".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.1 *Needs:* HermitianFormsAndLattices §§3.1–3.2, 3.4 (new) | ltxzz §6.1, p. 107 (line 5188): datum includes indefinite uniformization datum of Definition 5.2.6 | existence of V′ follows from HFL §3.2; its uniqueness from §3.1 | supplied | none |
| Switch witness, N=2 | F=ℚ(i), F⁺=ℚ, p=3, V°=⟨1,1⟩ | ε: ∞ −1, 2 −1, 3 +1, product 1; V′=⟨1,−3⟩: ∞ +1, 2 −1, 3 −1, product 1, signature (1,1) | coherent, standard indefinite | none |
| Negative control | same V°, change only τ∞ to (1,1) | product (+1)(−1)(+1) = −1 | incoherent, as HFL §3.4 Check | none |
| Degenerate rank N=1 | V°=⟨1⟩, V′=⟨−3⟩ over ℚ(i) | ε_∞ −1; ε_3=η₃(−3)=−1; ε_2=(−3,−1)₂=+1; product 1 | coherent (README needs N≥2 anyway) | none |
| Contract: §3.1 Hasse classification | ℚ(i)/ℚ: ⟨1,1⟩, ⟨1,2⟩, ⟨1,3⟩ | 2=N(1+i): isometric, both (2,0); η₃(3)=−1: ⟨1,3⟩ differs at 3 | HFL §3.1 covers every quadratic extension of number fields, CM included | none |
| Contract: §3.2 existence iff product formula | ℚ(√−3)/ℚ, n=2 | ⟨1,2⟩ nontrivial at 2 and 3, product 1; d₂ alone nontrivial gives product −1, no space | matches HFL §3.2 | none |
| Contract: §3.4 coherence criterion | ∏ε(V_v)=1; real ε=(−1)^(n(n−1)/2+q) (HFL §2.4) | change at τ∞ and at p flips two factors, product kept | switch supplied | none |
| Contract locator "ltxzz §§3.2, 3.4 and 5.1" | ltxzz lines 1157–1162, §3.4 from 1328, 2591–2605; "Hasse principle" at 1772, 2014, 2735 | only §3.2 relevant (Def. 3.2.1); switch in Defs 4.4.1 (pp. 43–44), 5.2.6 (p. 58) | locator off | C02 |
| Scope sentence (line 800) | HFL scope paragraph; AdelicAlgebraicGroups at this head | HFL says 3.1–3.2 meet this roadmap's request; AdelicAlgebraicGroups new units 2.8, 3.9, 4.15 have no hermitian content | single owner | none |
| Layer 2 Dependencies (line 262) | against §2.1 *Needs:* and §§2.2–2.6 *Needs:* | same replacement; no other Layer 2 section cited the gap | consistent | none |
| §2.1 statement (seeded target) | ltxzz §6.1, Notation 6.1.3, printed pp. 106–107 | P1–P6 at lines 5166–5179; ideals m, n at 5195–5202; V° non-split on Σ⁺lr in even rank | agrees | none |
| Headlines §§8.1, 8.2, 8.4 | merge-base text against head | unchanged; declared gaps in the README 19 → 18 | unaffected | none |
| Previous C02 | line 912 at head | product blowup Q of §2.6 now named | repaired | none |

- Source locators read against the text: ltxzz §6.1 with Notation 6.1.3 (pp. 106–107), Definition 3.2.1 (p. 26), Remark 4.2.5 (p. 38), Definition 4.4.1 (pp. 43–44), Definition 5.2.6 (p. 58), and §§3.4 and 5.1 in full for the switch. Of the seeded sample only §2.1 falls in changed text, through its *Needs:* line; the other fourteen targets are untouched and unaffected.
- Cross-roadmap citations resolved: HermitianFormsAndLattices §§2.4, 3.1, 3.2 and 3.4 on `main` (identical at this head); AdelicAlgebraicGroups at this head; PELModuliPartII on `main`, which cites HermitianFormsAndLattices §3.2 for the same existence in ltxzz Definition 5.2.6. No library declaration is named by the changed text.
- Dependency check: `depcheck: 48 roadmaps, 198 edges, 0 problem(s)`, with no UPWARD or CYCLE line. HermitianFormsAndLattices is on `main`, as a roadmap on `main` requires. The suppliers of its §§3.1, 3.2 and 3.4 do not cite this roadmap; they are its Layers 0–2, GlobalQuadraticForms, ClassFieldTheory, GlobalNumberFields, GeometryOfNumbersAndQuadraticArithmetic, QuadraticFormInvariants, ReductiveGroupsPartII RG2.0a, ReductiveGroups and MetaplecticAutomorphicForms §3.2a.
- Record: the 8 layers at the merge base are all kept with their titles, and the README has no section tags. The removed text is the AdelicAlgebraicGroups contract, whose content the new contract states again.
- Automatic checks: all pass on this head, and nothing outside the pull request's own folders changed.
- Elaboration of `Suggested.lean` at the pins: exit 0, no output. The file is unchanged and declares nothing, so no `#check` comparison or one-tactic probe applies; each headline is named in the docstring with the carrier it lacks.
- Downstream use: not rerun, since this is a review of the change. The one clause the change touches is the existence of the indefinite uniformization datum in §2.1, supplied by HermitianFormsAndLattices §3.2, with uniqueness from §3.1 and the criterion of §3.4.
- Pull request text against the head: no sentence is contradicted; the gap is C01.

Overlap check: read IgusaVarietiesAndTorsionConcentrationPartII (on `main` and at its open heads), PELModuliPartII and PotentialAutomorphyInfrastructurePartII (on `main`); the third list is empty. The object the change touches is Landherr's Hasse principle and existence theorem for hermitian spaces. Its owner is HermitianFormsAndLattices §§3.1–3.2, cited here and by PELModuliPartII. IgusaVarietiesAndTorsionConcentrationPartII uses the Hasse principle only in a Check, and PotentialAutomorphyInfrastructurePartII does not state it. Nothing else is shared with the change.

Source independence: changed passages only. Three passages (the contract paragraph, the Scope sentence and the *Needs:* entry) were compared with ltxzz (Definitions 3.2.1, 4.4.1 and 5.2.6) and with HermitianFormsAndLattices Layer 3; nothing is shared beyond standard terms. The largest share of source citations is ltxzz, with 264 of 315 source-id mentions. The diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 5–8 are the two explicit reciprocity laws and the rank-zero and rank-one theorems of Liu–Tian–Xiao–Zhang–Zhu (2022; arXiv v3 Theorems 7.2.8, 7.3.4, 8.2.2, 8.3.2), cases of the Beilinson–Bloch–Kato conjecture for Rankin–Selberg motives. The changed citation supplies the Landherr theorem behind their uniformization data. This rests on the README's references and ltxzz as read.

## Not verifiable

- Whether the 18 declared gaps will be fulfilled is a contract on the suppliers and is not certified here.
- The numbering of ltxzz Definitions 4.4.1 and 5.2.6 in the published version was not compared; the README cites arXiv v3, which was read.

## Source issues

- none

## For the human reviewers

- The board's plan for this package still lists three gaps that the README at this head no longer declares: hermitian-local-global on AdelicAlgebraicGroups, and rigid-r-equals-t and eventual-rigidity on GlobalGaloisDeformations. The README now declares 18 gaps, so an announcement of these three on a supplier's job is obsolete.
