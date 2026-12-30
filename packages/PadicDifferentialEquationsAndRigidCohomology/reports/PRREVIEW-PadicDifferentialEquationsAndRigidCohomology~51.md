# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #4629 at 84b73bd)
**Verdict:** accepted

**Summary.** Accepted: the four changed lines repair both minor remarks from the previous review without changing a mathematical target. The cited Tau Ceti theorem has the required hypotheses, and the Nagata contract now agrees with its users' needs lines. No findings, small corrections or format notes remain; nothing new requires a human decision.

## Previous findings

The previous review of `5ec944d` had no blocking findings.

- C01 — repaired: the supplier contract at README line 14534 lists RD.3.1, RD.3.24, RD.4.10 and RD.4.12; each explicitly needs EtaleCohomologyFoundations §G.2. RD.3.23 takes its compactifications as given.
- N01 — repaired: step 1 of RD.7.11, README line 13650, names `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace`, whose finite-field, exponential-characteristic and ellipticity hypotheses cover this use.

## Verified sound

| Statement | Instances tried | Left-hand value | Right-hand value | Result; change |
| --- | --- | --- | --- | --- |
| RD.7.11 step 1: supersingular iff p divides the trace | y²=x³+x over 𝔽₃ | Hasse invariant [x²](x³+x)=0; supersingular | Affine counts (1,0,2); #E=4; a=3+1−4=0; 3∣0 | Both true; citation only |
| Same criterion, negative control | y²=x³+x over 𝔽₅ | Hasse invariant [x⁴](x³+x)²=2; ordinary | Affine counts (1,0,1,1,0); #E=4; a=5+1−4=2; 5∤2 | Both false; citation only |
| Nagata contract, EtaleCohomologyFoundations §G.2 | 𝔸¹ₖ → Spec k, compactified by 𝔸¹ₖ ⊂ ℙ¹ₖ | Separated=true; finite type=true; base qcqs=true | Open immersion=true; quasi-compact=true; ℙ¹ₖ proper=true; composite equals the structure map | Contract unchanged; direct-user list corrected |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| RD.7.11 | EllipticCurves §3.3 | yes, at this head | yes: supersingularity iff characteristic divides Frobenius trace over a finite field | Criterion also named and proved at the Tau Ceti pin; the main roadmap carries the same criterion |
| Supplier contract; RD.3.1 | EtaleCohomologyFoundations §G.2 | yes, on main | yes: compactification for separated finite-type morphisms to qcqs schemes | Direct need at README line 5145 |
| Supplier contract; RD.3.24 | EtaleCohomologyFoundations §G.2 | yes, on main | yes | Direct need at README line 5752 |
| Supplier contract; RD.4.10 | EtaleCohomologyFoundations §G.2 | yes, on main | yes | Direct need at README line 6908 |
| Supplier contract; RD.4.12 | EtaleCohomologyFoundations §G.2 | yes, on main | yes | Direct need at README line 6979 |

- Change reviewed: 2 insertions and 2 deletions since `5ec944d`; no section, target, source or Lean declaration added. Against merge base `47be388`, 15 insertions and 18 deletions, all in the README; no layer or item removed.
- Source locators checked against literary texts: 0; neither changed passage alters a literary locator or its mathematical claim. The seeded sample contributes no changed mathematical statement.
- Pinned declarations opened: `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`TauCeti/AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`, lines 92–93 and 150–152); `TauCeti.compactificationProperty` and `TauCeti.compactificationProperty_iff` (`TauCeti/AlgebraicGeometry/Compactification/Basic.lean`, lines 52–58).
- Cross-roadmap citations resolved: 5 rows above, covering 2 suppliers; RD.3.23's given-compactification theorem and its needs line also reread. `metadata.toml` has `core = true`.
- Automatic checks at this head: all passed, including the targeted build, dependency, section and supplier-gap checks. Direct elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean` passed with exactly 14 `sorry` warnings and no errors; no Lean statement changed.
- Independent dependency check: `depcheck: 167 roadmaps, 1182 edges, 0 problem(s)`. Independent section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Title and description remain accurate for this folder: they identify the Nagata supplier replacement and EllipticCurves §3.3 dependency. Recomputed PR totals: 91 READMEs, 15 Lean files and one classification record; all changes against main are in the folders and record assigned to this PR. The large intervening merge of main introduces no outside change attributable to this PR.
- Filed text: none found.

Overlap check: read the scopes of PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory on main; the changed passages retain Nagata compactification under EtaleCohomologyFoundations §G.2 and the trace criterion under EllipticCurves §3.3 and its pinned Tau Ceti declaration. No new ownership overlap; no cited id is dropped. The description provides the rebase rule for shared folders.

Source independence: changed passages only; 2 passages compared with their supplier statements and pinned library text, with no copied exposition or reused material. No literary-source locator was added or changed; locator shares were not recounted. No layer was added, removed or reordered, so arrangement was not reassessed.

Research link: The roadmap develops p-adic differential equations, rigid cohomology and p-adic weights around Kedlaya's local monodromy, slope filtration and finiteness theorems (2001–2005); §RD.7.11 is the elliptic case of its Frobenius slope statements, after Waterhouse (1969). Rests on the README and its source list.

Scope: mainstream mathematics — number theory; headline targets in Kedlaya, Ann. of Math. 160 (2004) (journal page read) and Compositio Math. 142 (2006) (publisher's copy found); Duke 134 (2006) for finiteness as the README gives it, arXiv text held; no cited author is the pull request's author; rests on Mathlib and Tau Ceti power-series and derivation API.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: no fingerprint report was available for this head; the record's kinds were not audited.
- Unchanged source limitations from the previous review stand: the Duke venue of Kedlaya's finiteness paper was not independently confirmed, and Waterhouse Theorem 4.1, p. 536, was not opened. Neither locator changed.

## Source issues

- none

## For the human reviewers

- none

