# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #9941 at e1bce95)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `c622521`. The henselianity statement, its polynomial construction, both Checks and the supplier interfaces were checked; no blocking finding remains. Accepted with three small corrections and no format notes: incomplete supplier and consumer lists, a supplier-section numbering collision, and an inherited stale overview. No additional decision is requested of the human reviewers.

## C01 — The supplier and consumer lists omit the edges introduced by §RD.3.56

A reader starting from the lists cannot discover the new section's inputs or its consumer. In `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/README.md`, the supplier introduction says “the targets that use it are listed after it” (line 14393), but the AdicSpacesPartIV entries (lines 14621–14647) omit §F1.19, the SchemeAndStackFoundations §0.14 entries (lines 14816–14818) omit RD.3.56, and `From Tau Ceti` omits the root criterion. The consumer list (line 14077) omits AbelianDualityAndLiftingPartII, whose README §3.5(d), line 624, explicitly uses RD.3.56.

Add entries for AdicSpacesPartIV §F1.19 and `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add`, append RD.3.56 to the relevant §0.14 entries, and add the consumer's §3.5(d). These are permitted additions to the existing lists. Previous C01: not repaired at this unchanged head.

## C02 — The second addition of AdicSpacesPartIV §F1.19 must be renumbered with its citations

The three citations in §RD.3.56 would name different mathematics if the other addition took this number first. Pull request #9802 adds “F1.19 algebraic and weakly complete Čech cochains on projective schemes over dagger-finite rings” in `TauCetiRoadmap/AdicSpacesPartIV/README.md`, line 6445; this pull request adds “F1.19 weak completeness relative to a subring”, line 6444. The second to merge renumbers its addition and its citations. The description already places #9802 first; the citations here at lines 6629, 6640 and 6657 must follow this pull request's new number on rebase. Previous C02: the collision remains, with its intended order recorded.

## C03 — Untouched text: the Layer RD.3 overview in README.md names an earlier ending

In `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/README.md`, lines 5120–5121, the overview says the layer “ends with Kummer isocrystals and the counterexample to full faithfulness without Frobenius”. Already on the base, §§RD.3.54–RD.3.55 follow those topics; this head also appends §RD.3.56. A separate revision can update the guide to include dense-open convergence, the consecutive-slope bound and henselianity of weakly complete rings. Previous C03: not repaired; the inherited wording does not block this supplier addition.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| RD.3.56, arbitrary natural `p` | `p = 0`; `p = 1` | At 0, the sum is `x₀` and ideal is 0; at 1, separatedness forces `A = 0`. Both pairs are henselian. | Holds; none |
| RD.3.56, positive-characteristic coefficients | `A = 𝔽₂[ε]/ε²`, `p = 2` | `pA = 0`; every sum is `x₀`; `Tⁿ(T−1)` has root 1. | Holds, including nonreduced rings; none |
| RD.3.56, torsion and composite `p` | `(A,p) = (ℤ/4,2), (ℤ/9,3), (ℤ/16,4)` | For `T(T−1)+p`, roots 3,7 give 8,45; for `T²(T−1)+4(1+T)`, root 9 gives 688. All vanish modulo 4,9,16. | Roots lie in `1+pA`; none |
| Hypotheses, relation to RD.3.38(1) | `S = ℤ_p[t]`, `A = S†` | `Σ pᵐtᵐ = (1−pt)⁻¹` lies in `S†`; polynomial degrees `m ≤ m+1`. Uniformiser and integer are both `p`. | Correct specialisation; none |
| Step 1, change of subring | `C` contains the image of `ℤ`; also `C=A` | An integer linear combination is a `C`-combination; for `C=A`, `s={1}` allows every sequence, recovering full adic completeness. | Correct implication; none |
| Step 1, radical and root criterion | `a ∈ A`; correction polynomial `q=ΣpbᵢTⁱ` | `(1−pa)Σ_{j<N}(pa)ʲ = 1−(pa)ᴺ`; `deg q≤n`, coefficients in `pA`, and `T−1=pU`. | Exactly the pinned criterion's inputs; none |
| Step 2, substitution | `n=2`, `c=b₀+b₁+b₂`, `d=b₁+2b₂` | `f(1+pU)=p[c+(1+pd)U+p((2+pb₂)U²+pU³)]`; lowest `U`-degree 2, highest 3, coefficient `b`-degree ≤1. | Identity holds without cancellation in `A`; none |
| Step 3, degree induction | A term with `k≤n+1` factors and index sum `≤m` | Degree `≤1+(n+1)m+k≤(n+1)(m+1)+1`; for `n=2`, `u₁=dc−2c²` has degree 2 against bound 4. | Bound holds; none |
| Step 3, coefficient recursion and uniqueness | `n=2`, `b=(1,0,0)` | `u₀,…,u₄=(-1,-2,-7,-30,-143)`; coefficients through `P⁴` of `U+1+2PU²+P²U³` are `(0,0,0,0,0)`. | Each next coefficient is determined by earlier ones; none |
| Step 4, finite generating set | `deg_b u_m≤(n+1)m+1` | Grouping a monomial into blocks of length `n+1` uses at most `m+1` factors from `s`, exactly the linear-growth allowance. | Finite set works uniformly in `m`; none |
| Step 4, evaluation and separatedness | Partial sums modulo `pᴺ` | Polynomial residual belongs to every `pᴺA`; their intersection is 0, so residual is 0 and `f(1+pU)=p·0=0`. | No nonzerodivisor assumption needed; none |
| First Check | `n=1`, `c=b₀+b₁`, `d=b₁` | `f(1+pU)=p[c+(1+pd)U+pU²]`; `u₁=dc−c²=−b₀²−b₀b₁`, degree `2≤3`. | Correct sign and bound; none |
| Second Check | `A=ℤ_(5)`, `f=T²+1`, residual root 2 | `f(2)=5`, `f′(2)=4`; no rational square equals `−1`. Radical is `5A`, but no lifted root exists. | Correct negative control; none |
| Smooth-lifting consequence | `A=ℤ/4`, `p=2`, smooth algebra `A[X]` | Sending `X` to 1 or 3 gives the same reduction 1 modulo 2; both are lifts. | Existence, without an unintended uniqueness claim; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| RD.3.56 | AdicSpacesPartIV §F1.19 | Yes, same pull request, README line 6444 | Yes: relative linear growth, existence of sums, separatedness, and `p` in the Jacobson radical | General commutative rings and every natural `p`; numbering collision C02 |
| RD.3.56 | SchemeAndStackFoundations §0.14 | Yes, on main and at this head, README line 1445 | Yes: a smooth algebra's section modulo a henselian ideal lifts | The smooth-lifting clause is at lines 1479–1481; no Noetherian hypothesis |
| RD.3.56 | Tau Ceti `TauCeti.henselianRing_of_forall_exists_isRoot_X_pow_mul_X_sub_one_add` | Yes, `TauCeti/RingTheory/Henselian/RootCriterion.lean:90` | Yes: radical containment and the specified roots imply `HenselianRing R I` | `n≥1`, `natDegree q≤n`, all coefficients in `I`, root in `1+I` |

- Preservation: removing exactly the 41 inserted lines recovers the merge-base README byte for byte; all 8 layers and existing units remain, with no prior mention reserving RD.3.56. Lean and metadata are unchanged; `core = true`; no changed path lies outside the five authorised folders.
- Earlier review: 0 findings to repair; its three corrections were independently checked above. The source sample intersects the addition in its Lemma; there are 0 external source locators or unverified-source flags in that addition.
- Pinned declarations opened: 3, the root criterion at `TauCeti/RingTheory/Henselian/RootCriterion.lean:90`, `HenselianRing` at `Mathlib/RingTheory/Henselian.lean:80`, and `IsAdicComplete.henselianRing` there at line 153; the last requires full adic completeness, unlike this addition.
- Ownership searches: main, open heads and board packages searched by weak-completeness/henselianity objects; pinned dagger files have no henselianity theorem. RD.3.38 owns the finite-type DVR case; RD.3.56 extends it to arbitrary relatively weakly complete rings, while AdicSpacesPartIV owns the relative completeness notion.
- Source comparison: Arabia-CMH §3.2, Definition 3.2.1 and Theorem 3.2.2, printed pp. 634–635, read for the weak-completion specialisation and wording; it does not state the new general henselianity theorem. The added proof derives that theorem from the resolved inputs.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independent elaboration of `Suggested.lean` exited 0 with 14 `sorry` warnings only; the 18 supplied elaborated signatures were read, and the change introduces or modifies no Lean declaration or binder.
- Pull-request prose: “new sections at the end of a layer” and “nothing else in those folders changes” agree with this folder's diff; no removed target, renamed layer, new supplier roadmap or other change to this folder is concealed.
- Filed text: none found.

Dependency-check output: `depcheck: 170 roadmaps, 1191 edges, 0 problem(s)`.

Section-check output: `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`.

The unchanged headline targets are slope filtration, local monodromy, cohomological finiteness and duality, the trace formula and Weil II, Weil-factor comparisons, and the algebraic lifting and Quillen–Suslin targets named in the Lean docstring. This change adds a supporting lemma; it neither replaces a headline nor changes its acceptance signature. There is no new sorried declaration to subject to a one-tactic probe.

Downstream use: AbelianDualityAndLiftingPartII §3.5(d), 4 clauses: relative weak completeness and sums → AdicSpacesPartIV §F1.19; radical containment → §F1.19(a); henselianity of `(R,pR)` → RD.3.56; lifting smooth-algebra sections → SchemeAndStackFoundations §0.14. Its more general kernel contained in `radical(pR)` uses that same supplier's permanence under radicals and smaller ideals, which §3.5(d) explicitly cites.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII (main and #6810), PadicHodgeTheory (main and #4629, #6810, #6712, #3027), and CrystallineCohomology (main). None owns the general weak-completeness henselianity statement; this roadmap owns its existing RD.3.38 case and the added generalisation. AdicSpacesPartIV owns weak completeness; SchemeAndStackFoundations owns general henselian-pair theory. The other reported id collisions concern the separately reviewed folders. No cited id is dropped; #4629 has a stated earlier merge position, and #6810 and #9939 are reported compatible with this head.

Source independence: changed passages only; 7 passages (statement, hypotheses, four proof steps, Checks) compared with Arabia-CMH §3.2 and the pinned root-criterion statement, with no copied expression found. Largest external-source share in the changed text: none, 0 source locators; its references are to suppliers and the library. No layer is added, removed or reordered, so arrangement comparison is not triggered.

Research link: the README places the roadmap around Kedlaya's local monodromy, slope filtration, finiteness and p-adic Weil II. The addition supplies henselian lifting for weakly complete rings to AbelianDualityAndLiftingPartII §3.5(d); Arabia (2001), §3.2 and §3.4, connects its classical weak-completion specialisation with Monsky–Washnitzer cohomology.

Scope: mainstream mathematics — number theory; headline targets in Kedlaya, Ann. of Math. 160 (2004) and Compositio Math. 142 (2006), journal pages read earlier; added §RD.3.56 is unsourced, derived, generalising §RD.3.38(1) on Monsky–Washnitzer weak completions (Arabia, Comment. Math. Helv. 76 (2001) §3.2, read); no cited author is the pull request's author.

The Scope line is carried forward verbatim from the previous review: the head, sections, targets and sources have not changed since that review, and the maintainer's scope decision remains in force.

## Filed text

Filed text: none found.

## Not verifiable

- A refereed locator for RD.3.56 at its full generality is not supplied; its explicit derivation was checked instead, as permitted for supplier additions.
- Stacks 09XI and 0H74 were not independently opened; the pinned root criterion and the resolved SchemeAndStackFoundations §0.14 were checked as the actual inputs.
- The Kedlaya journal-page verification in the carried-forward Scope line belongs to the earlier review, not a new verification here.

## Source issues

- none

## For the human reviewers

- none
