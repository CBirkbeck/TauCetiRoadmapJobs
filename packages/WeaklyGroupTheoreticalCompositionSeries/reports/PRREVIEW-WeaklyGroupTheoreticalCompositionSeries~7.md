# Review of WeaklyGroupTheoreticalCompositionSeries (pull request #6976 at dcb0b56)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The one finding of the previous review is repaired (section 0.4 no longer builds a composition series through §0.3, so the two sections can be scheduled in order), and so is its small correction (section 3.3 now lists the closure supplier it uses). The repair introduced no new problem; there are no small corrections and no format notes. The only matter for a human is the merge dependency on the two open suppliers.

## Previous findings

- R01 — repaired: section 0.4 now ends its closure paragraph "These witnesses supply the common smaller category of §2.1."; its `*Needs:*` line names no section of this roadmap, and §2.1 (which lists §§0.2–0.4) takes the series from §0.3.
- C01 — repaired: the `*Needs:*` line of 3.3 opens "FusionArithmeticAndLifting §0.2; §§2.2–2.3; …", and the supplier contract reads "Consumed by §§0.1–0.4, 2.2–2.3, 3.1 and 3.3."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.4 closure paragraph and its place in the order of sections | needs of 0.2, 0.3, 0.4, 2.1 read at this head | 0.4: no own section; 0.2: §0.4; 0.3: §§0.1–0.2, 0.4; 2.1: §§0.2–0.4, 1.1–1.4; order 0.1, 0.4, 0.2, 0.3, 2.1 exists | acyclic; no use of §0.3 left in 0.4 | none |
| 0.4 existence of `D₀` (ENO Prop 2.9), unchanged statement the changed sentence cites | `G=1` | `D₀=C`, `C′=C`, `(E′)_G=Z(C)` | true | none |
| 2.1 takes the series of `D₀` from §0.3 | `C=Vec_{ℤ/6}`, `G=ℤ/3`, `L=ℤ/2` | `J=Rep(ℤ/6)`, `D₀=Vect`, `r=0`, both series of length 2 | true; 2.1 lists §0.3 | none |
| 3.3 product additivity and centre doubling, with the closure it needs | `Vec_{ℤ/2} ⊠ Vec_{ℤ/3}`; `Z(Vec_{ℤ/2})` | `Vec_{ℤ/6}`: `{ℤ/2}+{ℤ/3}`; pointed on `(ℤ/2)²`: `{ℤ/2,ℤ/2}`, `2·1=2` | true; both categories weakly group-theoretical by the supplier now listed | none |

The rows for the untouched statements stand as in the previous review, of `aa399cc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | FusionArithmeticAndLifting §0.2 | yes, open head | yes | closure under fusion subcategories and Morita invariance |
| 0.4 | TensorMoritaAndCentres §§2.2, 3.1–3.3; TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2; FusionExtensionsAndBrauerPicard §2.1; BraidedFusionAndModularData §0.1 | yes | yes | line unchanged since the previous review |
| 3.3 | FusionArithmeticAndLifting §0.2 | yes, open head | yes | "closed under tensor products, opposites, centres, fusion subcategories and dominant tensor images" |
| 3.3 | PivotalSpherical §§6.4, 11.1–11.4; TensorMoritaAndCentres §§3.1–3.3; QuasiHopfAlgebrasAndTwists §4.2 | yes | yes | unchanged since the previous review |

- Source locators checked this round: none new; the changed passages add no locator. The seeded sample falls in them only at 0.4 and 3.3, whose locators (ENO Proposition 2.9, Theorem 1.3; Natale §5.4, Corollaries 5.5–5.6) were read in the previous review and are unchanged.
- Cross-roadmap citations resolved: the one new citation (3.3 → FusionArithmeticAndLifting §0.2), read at the head of the open pull request that adds that roadmap (831061e); the contract bullet agrees with the `*Needs:*` lines of 0.1–0.4, 2.2, 2.3, 3.1 and 3.3.
- Dependency check: `depcheck: 90 roadmaps, 369 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the two open suppliers read at their heads (FusionArithmeticAndLifting at 831061e, ExactSequencesOfTensorCategories at f606d02). Citation-sign check: 0 problems. The automatic checks all passed.
- Elaboration of `Suggested.lean` (unchanged since the previous review): no error, no warning, no `sorry`.
- Fingerprints: no unit of the folder changes fingerprint. No file changed outside the folder.
- The pull request's text: "the §0.3/§0.4 loop is broken and §3.3 lists its closure supplier" and "this repair changes only README.md" agree with the head; no sentence is contradicted by it.
- Filed text: none found.

Overlap check: read FusionArithmeticAndLifting, ExactSequencesOfTensorCategories, BraidedFusionWittAndCores, WeaklyGroupTheoreticalBraidImages, FiniteGroupDoubleSubcategories, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization (as in the previous review; the change adds no object); shared: extension towers and the predicates with closure, owner FusionArithmeticAndLifting §§0.1–0.2; normal tensor functors and Hopf exact sequences, owner ExactSequencesOfTensorCategories; finite-dimensional Hopf-module category, owner Tau Ceti and QuantumGroups §8.5; all consumed here.

Source independence: changed passages only: 2 passages (the closing sentence of the closure paragraph of 0.4, the `*Needs:*` line of 3.3) compared with 2 sources (ENO, Natale), none shared; largest share Natale (arXiv:1506.00250), 21 of about 37 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: the headline is Natale's Jordan–Hölder theorem (Math. Z. 283, 2016) for the weakly group-theoretical categories of Etingof–Nikshych–Ostrik (Adv. Math. 226, 2011); its factors give a necessary condition for braided equivalence of twisted doubles. Rests on the source, §§1 and 5.

Scope: mainstream mathematics — headline targets are in S. Natale, Mathematische Zeitschrift 283 (2016), 367–379 (venue read from Crossref this round, DOI 10.1007/s00209-015-1601-x; text read on arXiv); notions from Etingof–Nikshych–Ostrik, Adv. Math. 226 (2011), per the source's bibliography. No cited author is the pull request's author. No carrier at the pins; suppliers are roadmaps on main and two open ones.

## Filed text

Filed text: none found.

## Not verifiable

- The 3-cocycle identity for the Kac cocycle of 0.6 was not computed in general (as in the previous review; untouched).
- The results Natale's proofs import from Drinfeld–Gelaki–Nikshych–Ostrik and Müger were read only as she quotes them (untouched).
- The numbering of the published versions against the arXiv versions cited was not compared.
- The description's count of 13 citations unresolved against main alone was not recomputed.

## Source issues

- none

## For the human reviewers

- The two suppliers FusionArithmeticAndLifting and ExactSequencesOfTensorCategories are open pull requests of the same author; this roadmap names them on its `*Needs:*` lines and cannot merge before both (the description's dependency block).
