# Review of StableHomotopyKTheory (pull request #7227 at e432348)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `1089c02`. Accepted: the one new section, §7.36 (π₄S = π₅S = 0 and π₆S ≅ ℤ/2 for GeneralizedCohomology's sphere spectrum), is correct as stated. I recomputed its 2-primary Adams argument and its odd-primary Adams–Novikov argument bidegree by bidegree. I read its three Ravenel locators in the text, and its five supplier citations resolve on `main` to sections that state what it uses. There are no findings, small corrections or format notes. One point is left for the human reviewers: HomotopySpheres §§9.2–9.3 and ArithmeticKTheory §7.5 (odd primes, stem four only) are both on `main` and later in the merge order, and they already state these stems. §7.36 therefore becomes their earliest statement.

## Previous findings

The previous report read pull request #6704, whose subject is §4.24a. The change here does not touch it.

- R01 (deferred as D01), the ownership of the Hurewicz-kernel bound against BernoulliBoundsForClassGroupEigenspaces 9.8 (a): not applicable. §4.24a is absent both at the merge base and at this head: no line of this README mentions "4.24a".
- N01, the Cartan exposé 11 entry of the References: not applicable. The entry belongs to the same §4.24a and is in neither text.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §7.36: π₄S=0, π₅S=0, π₆S≅ℤ/2 | stems 4, 5, 6 against Ravenel's p. 3 table and Cor. 3.2.12 (2-components) | table: 0, 0, ℤ/(2); Cor. 3.2.12: 0, 0, ℤ/(2); odd parts 0 (rows below) | agrees |
| p=2: E₂ in stems 4–7 | all (s,t) with t−s∈{4,…,7}; Ext⁰ is nonzero only at t=0 | stems 4, 5: zero; stem 6: only h₂² at (2,8); stem 7: h₃ tower, s=1…4, nothing at s=0 | agrees with Thm 3.2.11 |
| p=2: no differential touches stem 6 | dᵣ from (2,8); dᵣ from (s,s+7), s≥1, r≥2 | out: lands in stem 5, zero; in: filtration s+r≥3 of stem 6, zero; d₂(h₃)∈(3,9)=0 | E∞ stem 6 has order 2 |
| odd p: sparseness bound t≥qs, q∣t | p=3 (q=4) with s=1,2,3; p=5 (q=8) with s=1 | p=3: s=1 gives t∈{5,6,7}, none divisible by 4; s=2 gives (2,8) only; s=3 needs stem ≥9; p=5: stem ≥7 | only (2,8) at p=3 |
| odd p: zero line s=0 | p=3: BP₄=ℤ_(3)v₁, BP₅=BP₆=0; p≥5: BP_t=0 for t≤6 | η_R(cv₁)−cv₁=3ct₁≠0 for c≠0, since BP_*BP is torsion-free | E₂^(0,t)=0 for t=4,5,6 |
| p=3: bidegree (2,8) | C^(2,8)=ℤ_(3)[t₁\|t₁]; C^(1,8)=ℤ_(3){v₁t₁, t₁²} | d[t₁²]=−2[t₁\|t₁]; −½∈ℤ_(3), so the generator is a coboundary | E₂^(2,8)=0 (α₁²=0 at odd p) |
| Combine step | f.g. A, all A_(p)=0; f.g. A₆, A₆_(p)=0 for odd p, A₆⊗ℤ₂=ℤ/2 | A=0; A₆⊗ℚ=0, so A₆ is a finite 2-group equal to A₆⊗ℤ₂=ℤ/2; ℤ/3 would survive at 3 | agrees |
| Check: h₂² is not hit | h₃∈(1,8); d₂:(s,t)↦(s+2,t+1) | target (3,9): stem 6, filtration 3, E₂ zero | true |
| Check: p=2, stem 2 | C^(2,4)=ℤ_(2)[t₁\|t₁]; coboundaries of t₁² and v₁t₁; C^(3,4)=0 (t≥2s) | image 2ℤ_(2)[t₁\|t₁], so E₂^(2,4)=ℤ/2; (0,2) killed by 2t₁≠0; (1,3) has odd t | stem-2 E₂=ℤ/2=π₂S; true |
| Cobar sign convention | ArithmeticKTheory §7.5: d[γ]=−[Δγ−γ⊗1−1⊗γ] | gives d[t₁²]=−2[t₁\|t₁], the −½ of §7.36 | conventions agree |
| Ravenel locators | table after Def. 1.1.6; Thm 3.2.11; Cor. 3.2.12 | printed pp. 3; 72 (table p. 73); 74, read from the page heads of the author's edition | correct |
| Added supplier paragraph (README 2886) | BordismFormalGroups F3.1, F4.3, F4.4 on `main` | F3.1: BP, Hazewinkel generators, η_R(v₁)=v₁+pt₁; F4.3: ANSS with normalized cobar; F4.4: convergence to X_(p), strong-convergence criteria | true |
| Added consumer sentence (README 2787) | SurgeryTheory §3.4 at this head | uses π₄ˢ, π₅ˢ, π₆ˢ for π_i(G/O), i=4,5,6; G/PL through its §3.3 for i≤4 | true |
| Added Dependencies sentence (README 2783) | against §7.36's *Needs:* line | the same five citations: B4.2, F3.1, F4.3, F4.4, G3.9, plus §7.1 | agrees |
| Added reference (README 2907) | the PDF on Ravenel's own page | second edition (the preface names the AMS retypesetting, 17 years after the first); printed page numbers as cited | true |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.36 | TangentialBordism B4.2 | yes, `### 4.2 … (B4.2)` on `main` | yes | Ext_A E₂-page; strong convergence for bounded-below spectra; π_*⊗ℤ₂ under finite generation; "their degreewise finite generation", S included |
| §7.36 | BordismFormalGroups F3.1 | yes, `### 3.1 … (F3.1)` | yes | BP_*=ℤ_(p)[v₁,…], BP_*BP=BP_*[t₁,…], Hazewinkel generators; η_R(v₁)=v₁+pt₁ in its Check (Ravenel A2.1.27) |
| §7.36 | BordismFormalGroups F4.3 | yes, `### 4.3 … (F4.3)` | yes | normalized cobar complex; ANSS with E₂=Ext_(BP_*BP)(BP_*,BP_*X) |
| §7.36 | BordismFormalGroups F4.4 | yes, `### 4.4 … (F4.4)` | yes | convergence to X_(p) for bounded-below X; strong-convergence criteria |
| §7.36 | GeneralizedCohomology G3.9 | yes, `### 3.9 … (G3.9)` | yes | π_n E_(p)=π_n E⊗ℤ_(p); listed in this README's contracts (G3.4, G3.7–G3.9) |
| §7.36 | §7.1 (own) | yes | yes | π₂S=ℤ/2, used by the second Check only |

Downstream use: SurgeryTheory §3.4, π_i(G/O) for i=4,5,6. It has 3 clauses, and §7.36 provides each: π₄ˢ=0, π₅ˢ=0 and π₆ˢ=ℤ/2, all for GeneralizedCohomology's S.

- Ownership of the object of §7.36. HomotopySpheres §§9.2–9.3 (merge order 55) and ArithmeticKTheory §7.5 `sphereStemFour_odd` (157) state these stems on `main`. This roadmap is at 23, so it may cite neither: that would be an upward edge, and HomotopySpheres is also barred as a supplier. The notion therefore moves down to §7.36, which is the owner by the order.
- Source locators checked against the text: 3 (Ravenel p. 3; Thm 3.2.11, pp. 72–73; Cor. 3.2.12, p. 74), plus Prop. 4.4.2 (p. 130), read for wording. The text came from the author's page through the sources service and was not recorded in any manifest.
- Cross-roadmap citations resolved: the 5 of §7.36 on `main`. I also read SurgeryTheory §§3.4 and 11.1–11.2 at this head and, for overlap, HomotopySpheres §§9.2–9.3, ArithmeticKTheory §7.5, StringOrientation S2.3, TangentialBordism 8.3 (B3.3) and EllipticCohomology E4.S.
- Record: nothing is removed or retitled against `1089c02`. The diff adds one heading and five lines, and grows two old list lines at their ends. There is no change outside this folder and SurgeryTheory.
- Automatic checks: the worker's run passed every check. Dependency check: `depcheck: 52 roadmaps, 182 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 1089c0262fd1 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/StableHomotopyKTheory/Suggested.lean` gives exactly 11 `sorry` warnings and nothing else. The pull request does not change the file, and Layer 7 has no declaration in it.
- Pull request text: I read the paragraph on this roadmap against the diff. §7.36's place, sources and consumer agree with the head. So do "a sentence each in its Layer 7 Dependencies and its downstream consumers", the supplier paragraph, the reference and "no existing section is changed", and so does §§11.1–11.2's use of §3.4.
- Overlaps: #2772 merges cleanly. #3027 adds §4.24a to this README in other hunks, and the tool reports its conflicts only outside this folder. No other pull request adds id 7.36.

Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory and AlgebraicTopology, the closest roadmaps on main and open: none states a stem beyond those this README already cites. For §7.36's object, the owner by the order is StableHomotopyKTheory. HomotopySpheres §§9.2–9.3 and ArithmeticKTheory §7.5 (later) also state it. StringOrientation S2.3 has the values only as a Check, and TangentialBordism 8.3 computes Ext through stem 5 inside its own route.

Source independence: changed passages only. I compared 7 passages (§7.36's statement, its p=2, odd-prime and combine paragraphs, its two Checks, and the supplier paragraph) with 2 sources: Ravenel (p. 3, Thm 3.2.11–Cor. 3.2.12, Prop. 4.4.2) and BordismFormalGroups F3.1 and F4.3–F4.4. They share nothing beyond the forced phrase "concentrated in degrees divisible by q" (Ravenel line 6675, four words). The largest share of locators is W IV (WeibelKbookIV), about 114 of some 330 locator mentions. Contents were not compared, since the change adds, removes or reorders no layer.

Research link: The README's own Summary and downstream-consumers line support this. §7.36 supplies the stems π₄ˢ=π₅ˢ=0 and π₆ˢ=ℤ/2 (Ravenel 2004, p. 3; Cor. 3.2.12) to SurgeryTheory §3.4's computation of π_i(G/O) and π_i(G/PL), the input to the surgery classification there. The roadmap itself builds the homotopy theory of Quillen's and Waldhausen's algebraic K-theory.

Scope: mainstream mathematics — the one addition, §7.36, is the classical computation of stems four to six, stated in Ravenel, *Complex cobordism and stable homotopy groups of spheres*, 2nd ed., AMS Chelsea Publishing 2004 (p. 3; Cor. 3.2.12), read in the author's edition, whose preface confirms the AMS second edition; Ravenel is not the pull request's author.

## Not verifiable

- The seeded sample (1.6, 1.14, 1.28, 1.29, 2.4, 2.19, 2.29, 3.11, 3.17, 4.13, 4.16, 5.6, 5.8, 7.12, 7.16) lies in text that the pull request neither changes nor affects. In a review of the change, its locators were not checked.
- The generator table of Ravenel's Theorem 3.2.11 (p. 73) is a chart whose text extraction is garbled. h₂² at (2,8), and zero in stems 4 and 5, rest on the theorem's text, Cor. 3.2.12's 2-components and my computation, not on a reading of the chart.

Automatic checks set aside as false positives: the elaborated-signature scan reports that 4 declarations of the unchanged `Suggested.lean` lost their `[Category.{v} C]` binders. The instances are present in the elaborated types, under renamed universe variables.

## Source issues

- **Misprint** in Ravenel, *Complex cobordism and stable homotopy groups of spheres* (2nd ed., author's edition) at Theorem 3.2.11, p. 72: the source says Ext over A_* has second argument the 2-local integers ℤ_(2); it should be ℤ/(2), as in Theorem 3.3.5(a); affects nothing.

## For the human reviewers

- After this merges, π₄ˢ=π₅ˢ=0 and π₆ˢ=ℤ/2 are stated on `main` by StableHomotopyKTheory §7.36 and HomotopySpheres §§9.2–9.3. The odd-primary π₄ is also stated by ArithmeticKTheory §7.5. The merge order makes §7.36 the owner; the later two would cite it in their own revisions.
