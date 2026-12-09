# Review of TriangulineVarietyAndItsLocalModel (pull request #4867 at ad68709)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 22 changed lines since `a0d9a08`. The 11 changed lines, which replace a declared supplier gap with citations of the new CompletedCohomologyAndLocalGlobalCompatibility §5.11, were checked against that section at this head, against BHS17 and BHS19, and against the seeded targets 7.4 and 8.6 where the change touches them; the automatic checks, the dependency check and the elaboration were also run. One finding: §5.11 states the trianguline variety only for odd p, while this roadmap includes p = 2, so the change leaves the p = 2 case of Layers 7–8 without a supplier and adds two sentences that are false at p = 2. There are two small corrections, no format notes and nothing for a human to decide; the previous review raised no finding, so there was nothing to re-check.

## R01 (P1) — Section 5.11 supplies the trianguline variety only for odd p, so the change leaves the case p = 2, which this roadmap includes, without a supplier

The Conventions (line 29) and the opening overview include p = 2 ("the cases p=2,3 are included"). The change repoints six needs lines (§§7.1, 7.4, 8.2, 8.3, 8.4, 8.6; lines 803, 853, 913, 941, 963, 999) and the Dependencies of Layers 7 and 8 (lines 883, 1061) from the declared contract gap:unrestricted-trianguline-variety to §§5.2a, 5.11. Every one of these targets uses the reduced, equidimensional X_tri(r̄) with its dense smooth regular locus. Through them, the local-model theorem, normality, flatness, the companion criterion and the Layer 9 cycles depend on it too. At p = 2 that input now has no provider, and the contract that covered it no longer appears anywhere in the README.

Here is the evidence. At this head, CompletedCohomologyAndLocalGlobalCompatibility §5.11 begins "Let p be odd" and ends by saying that the case p = 2 is not stated there. Its consumer paragraph says the same about this roadmap's Layers 7–8. Its source, BHS17, fixes p > 2 in its Notations (p. 5). BHS19 Corollary 3.7.8 (p. 370), the source of §7.4, takes equidimensionality from BHS17 §2.2. Even so, the supplier paragraph (line 2235) now says "Section 5.11 supplies the unrestricted local statement used here: for every finite K/ℚₚ". The scope bullet (line 2155) says the form "used here (every finite K, …) is" §5.11. Both are false for K = ℚ₂. No other roadmap at this head states X_tri(r̄). The pull request's description also says that the case p = 2 has no supplier.

The smallest repair keeps §5.11 for odd p and keeps the contract for p = 2:
- in line 2235, write "Section 5.11 supplies, for odd p, …";
- after it, restore "What CompletedCohomologyAndLocalGlobalCompatibility must provide (gap:unrestricted-trianguline-variety): the statement of §5.11 for p = 2";
- in line 2155, write "§5.11 for odd p, and for p = 2 the contract gap:unrestricted-trianguline-variety below";
- in the six needs lines and the two Dependencies paragraphs, add "(gap:unrestricted-trianguline-variety for p = 2)" after "§§5.2a, 5.11".

Alternatively, the author could restrict Layers 7–9 to odd p in the Conventions. That is the range of BHS17, on which BHS19 §3.7 rests, and lines 2155 and 2235 would then need only "for odd p". With either repair, the description's paragraph on contracts closed for less than they asked would say which was chosen.

## C01 — The changed supplier paragraph keeps "BHS17 line 298", a line number of a text extraction that no reader has

The locator in line 2235 ends with "BHS17 line 298". "Definition 2.4 and Théorème 2.6, pp. 8–9" already locates the statement in the linked author copy (Definition 2.4 is on p. 8, Théorème 2.6 on pp. 8–9). The fix is to delete "; BHS17 line 298".

## C02 — Untouched text: in `README.md`, the locators of Layers 0–13 and the Mathlib contract give line numbers of text extractions and of library files

About ninety locators end with a source name and a line number, for example "BHS19 line 2641" in §7.1 (line 799) and "NT21 line 261" in the Conventions. The Mathlib contract (line 2171) gives "Mathlib/LinearAlgebra/Prod.lean, line 95" after `LinearMap.prod`. A reader cannot resolve the first kind, and the second drifts with every Mathlib commit. The theorem and page numbers next to them are enough. A separate pull request would delete the line numbers, keeping each declaration's name and file.

## Questions for the author

- Do you know a published proof of BHS17 Théorème 2.6 at p = 2? If so, citing it would let the supplier extend §5.11, and R01 could be settled without narrowing this roadmap. What stopped me: BHS17 fixes p > 2 in its Notations for the whole paper. Its proof of Théorème 2.6 (§2.2, pp. 9–12) does not say where the assumption is used, and no other source in this roadmap's manifest treats p = 2.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Supplier paragraph, line 2235 (changed): §5.11 supplies X_tri for every finite K/ℚₚ | K=ℚ₂, n=2; K=ℚ₃, n=2 | README: both supplied. §5.11: "Let p be odd"; BHS17 Notations p. 5: p>2. ℚ₃ agrees; ℚ₂ README yes, supplier no | false at p=2 | R01 |
| Line 2235 dimensions: dim X_tri=n²+dn(n+1)/2, ω′ relative dim n²+dn(n−1)/2−n | (n,d)=(1,1),(2,1),(2,2),(3,1) | dim X_tri 2,7,10,15; dim Tⁿ 2,4,6,6; difference 0,3,4,9 = formula 1+0−1, 4+1−2, 4+2−2, 9+3−3 | agree; BHS17 (2.1): π rel. dim n, κ rel. dim n²+dn(n−1)/2 | none |
| Scope bullet, line 2155 (changed): unrestricted form for every finite K is §5.11 | K=ℚ₂ | bullet: supplied; §5.11 and its consumer paragraph: p=2 not stated | false at p=2 | R01 |
| Line 2233 (changed): §5.2a keeps §5.1's hypotheses, no smoothness of ω′ | §5.2a at this head | supplier text retains globalisation, adequacy, local-type, projectivity, coefficient-field hypotheses; no ω′ smoothness stated | agrees | none |
| §7.4 local-model theorem (seeded; needs changed) | (n,d)=(2,1),(2,2),(1,2) | left dim X_tri+dn²: 7+4, 10+8, 3+2; right dn²+(n²+dn(n+1)/2): 4+7, 8+10, 2+3; both 11, 18, 5 | agrees; BHS19 Cor. 3.7.8 p. 370, (3.33) p. 371; proof uses BHS17 §2.2 | R01 at p=2 |
| §8.6 refined crystabelline space (seeded; needs changed) | n=1 trivial τ; K unramified quadratic, n=1, k=0 | ι(r)=(r,z^k unr(φ)); frame torsor dim 1+2=3, period map rel. dim 1=n²; Res G_m dim 2 ≠ 1 | agrees; BHSsmooth17 pp. 8–12, BHS19 pp. 376–377, HartlHellmann pp. 43–45 | R01 at p=2 |
| §8.3 prefix bound (needs changed) | d=2, e=1, n=2, weights (0,2), prefix valuation −3 | gap −2 > −3; slope with w=s: −3 ≥ −4; prefix bound ≥0 excludes −3, using equidimensional X_tri | Check consistent; uses §5.11 | R01 at p=2 |
| §8.2 accumulation Check (needs changed) | p=2, a−b=1, m=3; p=3, m=3 | weights (a+8,b−8): gap 17, 2-adic distance 1/8; p=3: gap 1+108=109, 3-adic distance 1/27 | agrees | none |
| §8.4 accumulation (needs changed) | p=3, a−b=1, C=100 | gap a−b+2(p−1)p^m: m=2 gives 37 ≤ 100, m=3 gives 109 > 100 | agrees | R01 at p=2 |
| §7.1 unique localized flag (needs changed) | n=1; n=2 with δ₁=δ₂ | n=1: one flag; δ₁=δ₂: ratio 1 algebraic, excluded from T₀ⁿ, two lines e₁, e₂ | agrees; BHS19 Prop. 3.7.1 p. 365 | R01 at p=2 |

- Source locators checked against the text: 14. These are BHS17 Notations p. 5, Definition 2.4 p. 8 and Théorème 2.6 pp. 8–9; BHS19 Proposition 3.7.1 p. 365, Corollary 3.7.8 p. 370, (3.33) p. 371, Theorem 4.2.3 p. 375, (4.2)–(4.5) p. 376 and Remark 4.2.4 p. 377 (its reference [19] is BHS17); BHSsmooth17 §2.2 pp. 8–12; and HartlHellmann Theorem 8.15 and Corollary 8.16 p. 43, Proposition 8.17 p. 44, (9.1) p. 45. The other seeded targets lie in untouched text that the change does not affect.
- Cross-roadmap citations resolved at this head: CompletedCohomologyAndLocalGlobalCompatibility §5.2a, §5.11 and its consumer paragraph. Of the roadmaps at this head, only that one states X_tri(r̄). The slug gap:unrestricted-trianguline-variety appears nowhere in the repository at this head. (Side note on the supplier, not this folder: its §5.11 locator gives BHS17 Definition 2.4 as p. 7, but it is on p. 8 of the author copy.)
- README at the merge base against this head: 13 layers in both, no heading changed, 11 lines changed, no layer or item removed.
- Two open tree-wide pull requests change this README only at line 1255, which this change leaves alone, so there is no conflict in this folder.
- Dependency check: `depcheck: 37 roadmaps, 178 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Gate rerun at ad68709: every check 0 except the outside-folder check. Elaboration with `lake env lean` exits 0 with no output. The namespace is empty, so the one-tactic probe and the `#check` comparison have nothing to check.
- Overlap check: read PadicHodgeParametersInLocallyAnalyticRepresentations (on main; it consumes Layers 10–12 here), PhiGammaModulesAndIwasawaCohomology (on main and at its open heads; it owns the Robba modules and character spaces, which are cited here) and PadicHodgeTheory (on main; it owns the period modules, which are cited here). The third list is empty. Nothing is shared, and X_tri belongs to CompletedCohomologyAndLocalGlobalCompatibility.
- Downstream use: §7.4 local-model theorem, 4 clauses: X_tri(r̄) reduced equidimensional → CompletedCohomologyAndLocalGlobalCompatibility §5.11 (p odd), none (p = 2); localized flag → §7.1; closed immersion into X_(r,F) → §7.2; incidence component X_w and Cartan maps → §§6.4, 6.7, 6.8 and SpringerResolutionAndCharacteristicCycles.

Source independence: 3 changed passages (lines 2155, 2233, 2235) compared with 1 source (BHS17 Definition 2.4 and Théorème 2.6), none shared (changed passages only); largest share BHS19, about 55 of 118 locators; contents not compared, since no layer was added, removed or reordered.

Research link: Layers 7–8 state Breuil–Hellmann–Schraen's local model of the trianguline variety (BHS19, 2019), built on the variety of BHS17 (2017). BHS use it for their classicality and companion-point results. This rests on the README overview and BHS19 §§3.7 and 4.1–4.2, which I read.

## Not verifiable

- Whether the proof of BHS17 Théorème 2.6 needs p > 2: the Notations fix p > 2 for the whole paper, and §2.2 does not say where the assumption is used.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review (it keeps unreviewed edits elsewhere in the repository from riding along) flagged, when I reran the automatic checks without the pull request's list of its own folders, the 30 other roadmap folders this pull request changes; each of those is the pull request's own and has a review of its own.

## Source issues

- none

## For the human reviewers

- none
