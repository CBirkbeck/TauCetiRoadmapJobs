# Review of AlgebraicCobordismAndDegreeFormulas (pull request #7211 at 9b45194)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the accepted review of ef89d56, and the title and description accurately describe its addition, targets and supplier. There are no findings, small corrections or format notes. The earlier limitation on checking Levine–Morel remains for human reviewers, and the metadata point remains deferred.

## Deferred findings

- D01 — stands

## Questions for the author

- The earlier question remains: does the higher degree formula cited in §3.3 carry number 4.4.24 in the cited Levine–Morel edition? The previous review noted Haesemeyer–Weibel's reference to 4.4.23 before Theorem 8.12; Levine–Morel remains unread.

## Previous findings

- R01 — repaired: §4.1 retains AlgebraicTopology §6.3 for the fundamental class and TangentialBordism §3.4 for the boundary identity, with the complex orientation specified. Both supplier sections still provide these inputs.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.3 fixed point equivalence, named in the description | ℓ=3, n=1; X=G×ℂℙ², Y=G×(ℂℙ¹×ℂℙ¹), with G translating its factor | Fixed sets: ∅, ∅. s₂(X)=3(9−6)=9; s₂(Y)=3(8−8)=0. Thus t₂,₁(X)=0=t₂,₁(Y); both s₂ values divisible by 9. | holds for these free holomorphic actions | none |

The rows for untouched statements stand as in the previous review, of ef89d56.

- Change: 0 folder lines since ef89d56; no changed section, target, source or signature. The description correctly calls this a new roadmap, names §§4.1–4.3 and its supplier; the outside-scope diff is empty.
- Source locators newly checked: 0; the seeded sample contains no changed passage. Library declarations newly opened: 0; the prior signature and one-tactic assessments stand.
- Supplier sections reread: MotivicHomotopyAndCobordismDictionary §§0.1–0.3 and 1.1 at #6633, AlgebraicTopology §6.3 and TangentialBordism §3.4 on main; the cited constructions and boundary identity remain present.
- Elaborated signatures inspected: 8, unchanged; the five theorem signatures retain their prime and positive-height hypotheses and the stated grading conditions.
- All worker automatic checks passed, including the targeted build, dependency, section and supplier-gap checks. Independent `lake env lean` elaboration passed with exactly five `sorry` warnings.
- Dependency rerun: `depcheck: 67 roadmaps, 243 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section rerun: `sections: 0 finding(s) against 18206f1ca23f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; it resolved the open supplier at #6633, head 40a30eb.
- Filed text: none found.

Overlap check: read MotivicHomotopyAndCobordismDictionary, BordismFormalGroups, StringOrientation and VirtualFundamentalClassPartII scopes. Oriented theories, their formal group laws and the construction of Ω_* remain owned by the dictionary; the Lazard ring and height ideals by Tau Ceti and BordismFormalGroups. The prior ownership assessment stands; no changed target creates overlap.

Source independence: changed passages only: 0 changed roadmap passages, 0 new source comparisons; largest share remains Levine–Morel, about 75 of about 141 locators, whose text and table of contents were not read. No layer was added, removed or reordered; the earlier arrangement assessment stands.

Research link: Layers 3–4 are the degree formulas and the fixed-point theorem that Haesemeyer–Weibel (2019, Chapter 8) use in their Theorem 10.12 and Proposition 10.14 to show that norm varieties are `ν_{n−1}`-varieties, in the proof of the norm residue theorem of Rost and Voevodsky; this rests on the opening of their Chapter 8 and on the README.

Scope: mainstream mathematics — headline targets in Levine–Morel (Springer Monographs in Mathematics, 2007), Haesemeyer–Weibel (Annals of Mathematics Studies 200, Princeton, 2019), Levine–Pandharipande (Invent. Math. 176, 2009), Merkurjev (Contemp. Math. 300, 2002), tom Dieck (Topology 9, 1970), as verified earlier; the diff adds only Miller's lecture notes, a locator for a repair.

The Scope line is retained verbatim from ef89d56; this round adds no source or target.

## Not verifiable

- Levine–Morel, *Algebraic Cobordism* (Springer, 2007): the earlier search found only paywalled access; the sampled locators remain unchecked. No changed passage depends on a new locator.
- The earlier unread sources remain unread: tom Dieck's two 1970 papers, Floyd 1971, Quillen 1971, Milnor–Stasheff, Ravenel and Landweber 1970; none occurs in changed roadmap text.

## Source issues

- none

## For the human reviewers

- Not tested: Levine–Morel, *Algebraic Cobordism* (about 75 of about 141 locators, the largest share) could not be read legally; wording and arrangement were not checked against its text or its table of contents.
