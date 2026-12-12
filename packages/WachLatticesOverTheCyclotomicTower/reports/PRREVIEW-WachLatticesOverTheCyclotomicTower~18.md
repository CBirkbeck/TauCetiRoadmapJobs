# Review of WachLatticesOverTheCyclotomicTower (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/WachLatticesOverTheCyclotomicTower/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 27 lines changed since `7b5fe43` found no finding. Both small corrections of the previous review are repaired: the two pointers to a non-existent Layer 8 of PhiGammaModulesAndIwasawaCohomology now name its Layer 6 and §§6.4–6.6, and the origin label of 6.4 now attributes the heights of `N(T)` and the saturation, sums and exact sequences to Berger (2004) with locators that I read in the source. The change also repoints every citation of PadicPeriodRings from §§4.1–4.3 (the divided-power envelope) to the sections that do define `B_dR`, `B_cris`, the period functors and crystalline representations, which is correct. One format note is carried over; two facts are left for the human reviewers.

## N01 — The reference entries for Caruso–Liu and Gee–Liu–Savitt name the journal without volume and pages, unlike the other entries

In the References (lines 998–999). The Gee–Liu–Savitt entry also has no year of publication: the "2012" in it and in the label of 6.11 (line 883) is the year of the arXiv preprint.

## Previous findings

- The previous review had no findings (P1 or P2). Its small corrections and format note:
- C01 — repaired: line 7 "whose Layer 6, which it continues, also states Berger's comparison over the open disc, …"; line 950 "§§0.1, 1.0, 2.2, 2.4, 2.5, 3.1, 3.4, 3.5, 3.6, 6.0, 6.1 and 6.4–6.6".
- C02 — repaired: lines 41–46 keep "particular to this proof" for the reduction, (1)–(4), and add to "Adapted from" the heights of `N(T)` (Définition III.4.1) and the saturation, sums and exact sequences (Proposition III.4.2, Lemme II.1.3).
- N01 — not repaired: lines 998–999 are unchanged; written again above.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 6.4 label: heights of `N(T)` from Berger-Wach-2004 Définition III.4.1, "opposite sign", "one bound" | `F = ℚ_p`, `T = ℤ_p(1)`: Berger's weight `1 ∈ [0;1]`; here weight `−1`, `a = 1`, `b = 0` | `N = π⁻¹eA⁺`; Berger: `φ(πN) ⊂ πN`, quotient killed by `q¹`; here `φ^*N = q⁻¹N ⊂ q^{−a}N`, `q^bN = N ⊂ φ^*N`: same inclusions | holds |
| 6.4 label: (5) from Proposition III.4.2 with Lemme II.1.3 | sublattice `T′ ⊂ T` of one `V` | `N(T′) = N(V) ∩ D(T′) = N(T) ∩ D(T′)`; III.4.2 states exactness and the inclusion-respecting bijection on lattices (source lines 742–746, 429) | holds |
| Citation PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3 for crystalline representations | old §§4.1–4.3 against new sections, read at this head | §4.1–4.3: divided-power envelope only; §3.1 `B_dR`, §5.1 `B_cris`, §6.1 `D_cris`, `D_dR`, §7.1 fixed fields `K₀`, `K`, §7.3 `IsCrystalline` by `α_cris` bijective | holds; old citation was wrong |
| Overview line 7 and Dependencies line 950 | PhiGammaModulesAndIwasawaCohomology headings at this head | Layers 0–7; Layer 6 "specialized Wach interfaces" holds §§6.0–6.6; no Layer 8 | holds |

The rows for the untouched statements (6.4–6.11 and the four headlines) stand as in the previous review, of `7b5fe43`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (line 15) | PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.3 | yes | yes | `B_dR`, `B_cris`, `D_cris`/`D_dR`, the crystalline and de Rham predicates |
| 6.4 `*Needs:*` (line 215) | PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3 | yes | yes | §7.1 adds the fixed fields, §7.2 regularity |
| 6.4 `*Needs:*` (line 215) | PhiGammaModulesAndIwasawaCohomology §§6.4, 6.6 | yes | yes | statements unchanged since `7b5fe43`; only their own needs lines were repointed |
| 6.4 `*Needs:*` (line 215) | PadicHodgeTheory §1.5 | yes | yes | unchanged, as in the previous review |
| 6.9 `*Needs:*` (line 701) | PhiGammaModulesAndIwasawaCohomology §§3.4, 3.6 | yes | yes | §3.6 opens by invoking the comparison `RΓ_cont(G_K,T) ≃ C_{φ,Γ_K}(D(T))` for finite p-primary `T`, stated in its §3.4.1 (Herr, Théorème 2.1); §3.4 fixes the p-primary torsion convention; the citation itself is unchanged since `7b5fe43` |
| 6.9 `*Needs:*` (line 702) | PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3 | yes | yes | crystalline representations |
| Dependencies (line 950) | PhiGammaModulesAndIwasawaCohomology §§6.0, 6.1, 6.4–6.6; PadicPeriodRings as above | yes | yes | — |
| Scope (line 962), supplier contract (line 972) | PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3 | yes | yes | §6.1 carries the filtrations of the invariant modules |

- Source locators checked against the text, 3: Berger-Wach-2004 Lemme II.1.3 (line 429), Définition III.4.1 and the sentence after it (lines 735–741), Proposition III.4.2 (lines 742–746). The seeded sample (6.4–6.11) falls in the changed passages only at the label and needs line of 6.4 and the needs line of 6.9.
- Library: `Suggested.lean` declares nothing; its one changed line is the same repointed citation in the module docstring. No signature to compare, no one-tactic probe to run.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3 (unchanged against main); PhiGammaModulesAndIwasawaCohomology Layer 6, §§6.0, 6.1, 6.4–6.6. No "Layer 8", "8.1", "8.3" or "§§4.1" remains in the README.
- Dependency check: `depcheck: 38 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `lake env lean` on `Suggested.lean`: no output, exit 0.
- Record: no heading or layer of the README at the merge base is removed or renamed; the changed lines are rewritten in place.
- The pull request's text: its sentences on this folder (PhiGammaModulesAndIwasawaCohomology gains §§6.4–6.6; 6.4 and 6.5 cite them in `*Corollary of:*` lines) agree with the head. The repointed section numbers add or drop no supplier and need no mention.
- Overlaps: no open pull request changes this roadmap, and none drops an id it cites; the ids listed as added twice belong to other folders of the pull request and are not cited here.

Overlap check: as in the previous review (read TriangulineVarietyAndItsLocalModel, SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies and PhiGammaModulesAndIwasawaCohomology); the change touches no ownership. Berger's comparison, the `Γ_F` action modulo `φ^{s−1}(q)` and Wach's criterion with one height bound: owner PhiGammaModulesAndIwasawaCohomology §§6.4–6.6, cited here. The criterion with labelled heights, 6.4 (8): owner this roadmap. The lattices at finite level: owner SelmerLengthBoundsAndLocalLifting, a consumer. Nothing else shared.

Source independence: changed passages only; 2 passages (the new sentences of the label of 6.4) compared with 1 source (Berger-Wach-2004), none shared beyond formulae and standard names; largest share [FormalProof], 52 of about 78 locators, text not read; contents not compared, since no layer is added, removed or reordered.

Research link: 6.4–6.11 extend Wach (1996), Berger (2004) and Herr (1998) to reduced Wach lattices with weights beyond `p`, with Caruso–Liu (2009) and Gee–Liu–Savitt (2012) as nearest results on Kisin modules; they supply SelmerLengthBoundsAndLocalLifting and CongruenceModulesOfThetaLifts in Alpöge's formal proof (2026). Rests on the README and the sources read.

## Not verifiable

- The `*Method of the formal proof:*` labels and the clause "which [FormalProof] has one level at a time" describe the Lean repository [FormalProof], which is not in the sources cache; unchanged since the previous review.
- Gee–Liu–Savitt is not in the sources cache; the description of it in the label of 6.11 was not read against it. No locator is cited.

Automatic checks set aside as false positives: when run again without the list of the pull request's other roadmap folders, the check for changes outside the folder reports those folders (AdelicAlgebraicGroups and the others); they are the pull request's own, each with its own review.

## Source issues

- none

## For the human reviewers

- Neither decision is exercised here: no section leaves this roadmap. 6.4 (6), 6.4 (8) and 6.5 (1) stay, with `*Corollary of:*` lines naming PhiGammaModulesAndIwasawaCohomology §§6.4–6.6, which do state those theorems.
- Scope: the labels mark the reductions of 6.4, and 6.8 and 6.9, as particular to the formal proof; their only source is [FormalProof], a Lean repository announced on 20 November 2026 ([Announcement]), not refereed (README lines 41, 515, 560).
- Not tested: [FormalProof] has the largest share of the locators and its text was not read, so wording was not compared against it.
