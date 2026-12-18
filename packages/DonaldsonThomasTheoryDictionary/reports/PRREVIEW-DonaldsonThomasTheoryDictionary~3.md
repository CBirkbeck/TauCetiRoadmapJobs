# Review of DonaldsonThomasTheoryDictionary (pull request #6898 at 5bc8f57)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the review of `d76d56b`; this round read the title and description against the head, and re-read the two supplier sections whose text moved (EtaleHomotopyTypes §5.4, MixedHodgeModulesAndIrregularHodgeTheory 1.6), which still state what 3.1–3.3 and 4.5 use. There are two small corrections, both to the description (its generated merge-order block still contradicts the dependencies paragraph; the added SchemeAndStackFoundations §5.14 is never named), and one format note carried over. Two ownership questions are left for the human reviewers.

## C01 — The merge-order block says nothing must merge first, while the dependencies paragraph above it says two pull requests do

A reader deciding when this can merge reads, in the description's prose, "Two of them are not on main: open pull requests add them, and both merge before this one", and a few lines below, in the generated `merge-order` block, "No open pull request must merge before this one; **this pull request** (#6898) can merge as soon as it is approved." The prose is the true one: 4.1, 4.5 and 7.2 take QuasicoherentSheavesOnPrestacks §§1.1, 1.2, 1.4, 2.1 and 7.4, and the agreement Check of 5.1 takes MinimalModelProgramDictionary §7.3; neither folder is under `TauCetiRoadmap/` on main, and each is added by an open pull request (#2450 and #6482), where the cited sections exist.

The previous review asked for both places to be corrected; the prose now is, the block is not. The `merge-order` block should list #2450 and #6482 before this pull request, so that its first sentence reads, for instance, "#2450 and #6482 must merge before this one."

## C02 — The description never names SchemeAndStackFoundations §5.14

The paragraph on supplier additions describes EtaleHomotopyTypes §5.4 and MixedHodgeModulesAndIrregularHodgeTheory 1.6 and 1.7 in detail, and the next paragraph names SchemeAndStackFoundations §1.33. The pull request adds a second section to SchemeAndStackFoundations, §5.14 (Segre classes of cones and of closed subschemes, at the end of Layer 5), which 0.2 cites for the local Euler obstruction and the supplier contracts list; a reader of the description does not learn of it.

A sentence that would be right, after the one on EtaleHomotopyTypes: "SchemeAndStackFoundations gains §1.33, good moduli spaces, at the end of Layer 1 (cited by 4.2, 5.4, 7.1 and 8.2), and §5.14, Segre classes of cones and of closed subschemes, at the end of Layer 5 (cited by 0.2); none of that roadmap's own lists changes."

## N01 — One unwrapped line in 5.4

In the "Semistable loci" bullet of 5.4 (line 1191) the end of the sentence on ν_(b,w) and the start of the sentence on Gieseker stability share one line, longer than its neighbours; rewrap it with the rest of the bullet.

## Previous findings

- C01 — partly repaired: the description now has "Two of them are not on main: open pull requests add them, and both merge before this one"; its merge-order block still says "No open pull request must merge before this one". Written again as C01.
- N01 — not repaired: line 1191 of the README is as it was (the folder has no changed line). Written again as N01.

## Verified sound

| target | tested | values computed | result |
|---|---|---|---|
| 4.5, realisation through EtaleHomotopyTypes §5.4 (supplier Checks reworded) | atlas pt → B𝔾_m; the supplier's new non-separated Check | Čech degree n is (ℂ^×)ⁿ, realisation Bℂ^× = ℂP^∞, H² = ℚ; doubled line: hocolim(ℂ ← ℂ^× → ℂ) = ΣS¹ = S²; φ₁, φ₂ both vanish at both origins, sum 0 ≠ 1 | holds |
| 3.2 on analytic spaces through MixedHodgeModulesAndIrregularHodgeTheory 1.6 (adjunction sentence reworded) | f = z² on the disc, n = 1 | supplier: pφ_f(Λ[1]) = Λ at 0, monodromy −1; README headline: (−1)¹ = −1, twisted monodromy +1 | agree |
| Headline in Lean: `sSections_map_eq_span_idempotents` (2.1) | elaborated at this head | hypotheses `IsAlgClosed K`, `CharZero K`, `CommRing A`, `Algebra K A`, `I : Ideal A`, as the README's affine form | holds |

The rows of the previous review for the untouched statements stand as in the previous review, of `d76d56b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | yes, at this head | yes | Hausdorff, finite-dimensional analytic spaces; perverse sheaves, duality |
| 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §1.6 | yes, at this head | yes | stack property of perverse sheaves, vanishing cycles |
| 4.5 | EtaleHomotopyTypes §5.4 | yes, at this head | yes | smooth surjections onto separated finite-type schemes; topological step for local sections |
| 4.1 | QuasicoherentSheavesOnPrestacks §§1.1, 1.2, 1.4, 2.1 | yes, at its open head | yes | not on main; see C01 |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1 | yes, at its open head | yes | not on main; see C01 |
| 7.2 | QuasicoherentSheavesOnPrestacks §7.4 | yes, at its open head | yes | not on main; see C01 |
| 5.1 | MinimalModelProgramDictionary §7.3 | yes, at its open head | yes | Check only; not on main; see C01 |

- Description against the head, sentence by sentence: the summary block's four headline statements and standing fields match the README's Summary; the lists of EtaleHomotopyTypes §5.4 (Layer 5 dependencies, CharacteristicClasses entry, Orbifolds and ComplexComparisonPartII sentences, consumer line) and of MixedHodgeModulesAndIrregularHodgeTheory 1.6–1.7 (dependencies, contracts, two references, consumer line) are as described; the citations of SchemeAndStackFoundations §1.33 are in 4.2, 5.4, 7.1, 8.2 and the supplier contracts (README lines 780, 1217, 1500, 1736, 2439), as stated; the other open pull request's §1.33 is on tensor products of quasi-coherent modules, as stated.
- Changes outside the folder since `d76d56b`: 16 lines of EtaleHomotopyTypes (two Checks of §5.4 and four list lines) and one sentence of MixedHodgeModulesAndIrregularHodgeTheory 1.6; both read. Outside the folder and the three supplier folders the pull request changes no path.
- Cross-roadmap citations resolved this round: 7 (the table above); the remaining rows stand as in the previous review.
- `Suggested.lean`: elaborates with `sorry` as the only warning.
- Automatic checks: all passed at this head; dependency check `depcheck: 42 roadmaps, 144 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Scope tests: field, algebraic geometry; personal mathematics, none of the 41 sources is by the pull request's author; fit, the lowest rung (2.1, on Mathlib's Kähler differentials) is stated in Lean at the pins. Kontsevich–Soibelman (2008) and Joyce (2021), which carry Layers 10 and 9, are arXiv preprints; their notions are also stated in the refereed Kontsevich–Soibelman, Commun. Number Theory Phys. 5 (2011) and Joyce–Song, Mem. Amer. Math. Soc. 217 (2012), both verified on Crossref.

Overlap check: read WeakStabilityConditions, BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, GeometricMotivicIntegration (scope only); tilts and slicings: BridgelandStability (cited); intrinsic normal cone: VirtualFundamentalClass (cited); Gieseker stability of pure sheaves and tilt stability on threefolds: this roadmap (WeakStabilityConditions leaves both to roadmaps not written; MinimalModelProgramDictionary §7.3 is the torsion-free case, cited). SchemeAndStackFoundations §1.33 is added both here and by the open TannakaDualityForStacks pull request: the second to merge renumbers its addition and its citations, as the description says.

Source independence: changed passages only; the folder has no changed passage, so no new comparison was made; the previous review's result stands (12 passages compared with 9 sources, none shared; largest share KS08, 41 of 369 locators; contents compared with KS08: independent).

Research link: The definitions are those in which Joyce–Song (2008) and Kontsevich–Soibelman (2008) state generalised and motivic DT invariants, Brav–Bussi–Dupont–Joyce–Szendrői (2012) the DT perverse sheaf, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) BPS sheaves, and Joyce (2021) vertex-algebra wall-crossing; from the README's sources, read at the sampled locators.

Scope: mainstream mathematics — headlines stated in Behrend, Ann. of Math. 170 (2009); Joyce, J. Differential Geom. 101 (2015); Brav–Bussi–Dupont–Joyce–Szendrői, J. Singul. 11 (2015); Bayer–Macrì–Toda, J. Algebraic Geom. 23 (2014); Feyzbakhsh–Thomas, Duke Math. J. 173 (2024); each venue verified on Crossref by DOI.

## Not verifiable

- none. Source locators were not opened again this round: the folder has no changed passage.

## Source issues

- none

## For the human reviewers

- Scope boundary: WeakStabilityConditions, on main, lines 448–450 of its README, leaves Gieseker stability to a planned SemistableSheaves and tilt stability to a planned GeometricStabilityConditions; this roadmap owns both (5.1, 5.2). The two ownership sentences are not aligned.
- Gieseker stability is stated twice at different generality: MinimalModelProgramDictionary §7.3 (#6482, torsion-free sheaves on normal projective varieties) and 5.1 here (pure sheaves on projective schemes), linked by an agreement Check. Whether that is one owner or two is yours to decide.
