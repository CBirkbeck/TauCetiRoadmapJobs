# Review of StableHomotopyKTheory (pull request #7227 at e432348)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 24 changed lines since `1089c02`. Changes are needed, for one reason of citation form and none of mathematics: the new §7.36 (π₄S = π₅S = 0, π₆S ≅ ℤ/2) is correct as stated, its 2-primary and odd-primary arguments recomputed bidegree by bidegree, its three Ravenel locators read in the text and its five supplier citations resolved on `main`. The one finding (P2) is that the two lines the change adds for §7.36's needs write BordismFormalGroups' sections as a bare list, and the Dependencies sentence attaches this roadmap's own §7.1 to GeneralizedCohomology, so the tools that build the merge order misread them. There is one small correction (the same list form in untouched text) and no format note; one point of ownership is left for the human reviewers.

## R01 (P2) — The lines added for §7.36 cite BordismFormalGroups' sections as a bare list, and the Dependencies sentence gives this roadmap's §7.1 to GeneralizedCohomology

The merge order is built mechanically from the `*Needs:*` lines and the Dependencies paragraphs. In the `*Needs:*` line of §7.36 (README line 2775) and in the sentence the change appends to Layer 7's Dependencies (line 2783), the citation reads "BordismFormalGroups F3.1, F4.3 and F4.4": a list after a bare opener. The citation reader takes F4.3 and F4.4 as implicit list members with no sign of their own, the form in which it drops an id whenever this roadmap has a section of that number, with no warning. I ran the reader and the sign check on this head: both lines are reported, with the repair "BordismFormalGroups §§F3.1, F4.3 and F4.4". The same reader, on line 2783, reads "GeneralizedCohomology G3.9 and §7.1" as two sections of GeneralizedCohomology, G3.9 and 7.1; GeneralizedCohomology has Layers 1 to 5 and no section 7.1, and the §7.1 meant is this roadmap's Moore-spectra section.

The smallest change: on line 2775, `*Needs:* §7.1, TangentialBordism §B4.2, BordismFormalGroups §§F3.1, F4.3 and F4.4, GeneralizedCohomology §G3.9.`; in the sentence of line 2783, put the own section first and sign the list: "Section 7.36 uses §7.1, TangentialBordism §B4.2's mod-2 Adams spectral sequence, BordismFormalGroups §§F3.1, F4.3 and F4.4 for the Adams–Novikov spectral sequence at odd primes, and GeneralizedCohomology §G3.9." Nothing else on either line needs to change.

## C01 — Untouched text: `README.md`, 39 older needs and Dependencies lines write supplier sections as bare lists

The same form stands in text the pull request did not write, for example the `*Needs:*` line of §7.35 (line 2758, "GeneralizedCohomology G2.3–G2.6 and G3.4", where the reader drops G3.4) and line 2627 ("GeneralizedCohomology G3.4 and G3.7"); the sign check lists 39 such places between lines 488 and 2758. This is for a separate pull request (`GeneralizedCohomology §§G2.3–G2.6 and G3.4`, and so on); a repair of this review leaves that text alone.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §7.36: π₄S=0, π₅S=0, π₆S≅ℤ/2 | stems 4, 5, 6 in Ravenel's table p. 3 and Cor. 3.2.12 | p. 3: 0, 0, ℤ/(2); Cor. 3.2.12 (2-components): 0, 0, ℤ/(2); odd parts 0 (rows below) | agrees |
| p=2: differentials at stem 6 | dᵣ:(s,t)→(s+r,t+r−1) from h₂² at (2,8); from (s,s+7), s≥1, r≥2 | out: stem 5, zero; in: filtration s+r≥3 of stem 6, zero (only h₂² at s=2; Ext⁰ only at t=0) | E∞ stem 6 of order 2 |
| odd p: sparseness, q=2p−2 | (q−1)s≤6: p=3 gives s≤2; p=5 gives 7s≤6, none | p=3, s=1: t∈{5,6,7}, none ≡0 mod 4; s=2: t∈{6,7,8}, only t=8 | only (2,8) at p=3 |
| odd p: line s=0 | BP_t, t=4,5,6: p=3 BP₄=ℤ_(3)v₁; p≥5 all zero | η_R(cv₁)−cv₁=3ct₁≠0 for c≠0 (F3.1: η_R(v₁)=v₁+pt₁) | E₂^(0,t)=0 |
| p=3: bidegree (2,8) | reduced cochains ℤ_(3)[t₁\|t₁]; Δ(t₁²)=t₁²⊗1+2t₁⊗t₁+1⊗t₁² | d[t₁²]=∓2[t₁\|t₁]; ½∈ℤ_(3) | E₂^(2,8)=0 |
| Combine | f.g. A with all A_(p)=0; f.g. A₆ with A₆_(p)=0, p odd, A₆⊗ℤ₂=ℤ/2 | A=0; A₆ finite 2-group = its 2-completion ℤ/2 | agrees |
| Check 1: h₂² is not hit | d₂(h₃), h₃ at (1,8) | target (3,9): stem 6, filtration 3, zero | true |
| Check 2: p=2, stem 2 | C^(1,4)=ℤ_(2){v₁t₁,t₁²}; C^(2,4)=ℤ_(2)[t₁\|t₁]; C^(3,4)=0 since t≥2s | d[t₁²]=∓2[t₁\|t₁], d[v₁t₁]=2[t₁\|t₁] from η_R(v₁)=v₁+2t₁; (0,2): 2t₁≠0; (1,3): odd t | E₂ stem 2 = ℤ/2 = π₂S of §7.1; true |
| Ravenel locators | table after Def. 1.1.6; Thm 3.2.11; Cor. 3.2.12 | printed p. 3 (Ravenel2004 lines 473–487); pp. 72–73 (lines 3739–3746); p. 74 (lines 3764–3771) | correct |
| Added supplier paragraph (line 2886) | BordismFormalGroups F3.1, F4.3, F4.4 on `main` | BP with Hazewinkel generators; ANSS with normalized cobar complex; convergence and strong-convergence criteria | true |
| Added consumer sentence (line 2787) | SurgeryTheory §3.4 at this head | cites §7.36 for π₄ˢ=π₅ˢ=0, π₆ˢ=ℤ/2 in π_i(G/O), i≤6; G/PL via its §3.3 | true |
| Added Dependencies sentence (line 2783) | against §7.36's needs line | same six items; form misread (R01) | true in content |
| Added reference (line 2907) | the file on Ravenel's own page | the cited edition, printed page numbers as cited | true |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.36 | TangentialBordism B4.2 | yes, `### 4.2 … (B4.2)` on `main` | yes | Ext_A E₂ page, dᵣ of bidegree (r,r−1), strong convergence, π_*X⊗ℤ₂ under finite generation, "this covers S", degreewise finite generation |
| §7.36 | BordismFormalGroups F3.1 | yes, `### 3.1 … (F3.1)` | yes | BP_*=ℤ_(p)[v₁,…], BP_*BP=BP_*[t₁,…], Hazewinkel generators, η_R(v₁)=v₁+pt₁ |
| §7.36 | BordismFormalGroups F4.3 | yes, `### 4.3 … (F4.3)` | yes | normalized cobar complex; E₂=Ext_(BP_*BP)(BP_*,BP_*X) |
| §7.36 | BordismFormalGroups F4.4 | yes, `### 4.4 … (F4.4)` | yes | convergence to X_(p) for bounded-below X, strong-convergence criteria |
| §7.36 | GeneralizedCohomology G3.9 | yes, `### 3.9 … (G3.9)` | yes | π_n E_(p)=π_n E⊗ℤ_(p) without connectivity restrictions |
| §7.36 | §7.1 (own) | yes | yes | π₂S=ℤ/2, used by the second Check |

Downstream use: SurgeryTheory §3.4, π_i(G/O) for i=4,5,6, 3 clauses: π₄ˢ=0 → §7.36; π₅ˢ=0 → §7.36; π₆ˢ=ℤ/2 → §7.36, all for GeneralizedCohomology's S.

- Previous review (same head): it had no findings; its earlier R01 and N01 concern §4.24a, which neither the merge base nor this head contains. Its acceptance did not test how the added needs lines parse; R01 above is new.
- Source locators checked against the text: 3 (Ravenel p. 3; Thm 3.2.11, pp. 72–73; Cor. 3.2.12, p. 74). Of the seeded sample only 7.36 lies in changed text.
- Library at the pin: `TauCeti/AlgebraicTopology/StableHomotopy/StableStem.lean` defines `stableStem k` as a colimit of sphere homotopy groups and proves no value in degrees 4 to 6; nothing in Mathlib or Tau Ceti states §7.36. Layer 7 has no declaration in `Suggested.lean`, and the change adds none.
- Ownership: HomotopySpheres §§9.2–9.3 (merge order 58) and ArithmeticKTheory §7.5 (160, odd-primary π₄ only) state these stems on `main`; this roadmap is at 26 and may cite neither, so §7.36 is the earliest statement. No roadmap at or before 26 states them (StringOrientation has the values in a Check; BordismFormalGroups uses π₄S=0 in a Check).
- Record: nothing removed or retitled against `1089c02`; one heading added, two old list lines grown at their ends; no change outside this folder and SurgeryTheory.
- Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 1089c0262fd1 (CYCLE, UNRESOLVED and HELD block)`. Sign check: 41 places, 2 in added lines (R01), 39 in untouched text (C01).
- Elaboration: `lake env lean` on `TauCetiRoadmap/StableHomotopyKTheory/Suggested.lean` gives 11 `sorry` warnings and nothing else; the file is unchanged by the pull request.
- Pull request text: the paragraph on this roadmap agrees with the head (§7.36 at the end of Layer 7, its suppliers, Ravenel, SurgeryTheory §3.4, one sentence each in Dependencies and consumers, the supplier paragraph, the reference, no existing section changed). Overlaps: #2772 merges cleanly; #3027's conflicts lie in other folders; no other adder of id 7.36.

Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory, AlgebraicTopology; nothing shared. For §7.36's object the owner by the order is StableHomotopyKTheory (HomotopySpheres §§9.2–9.3 and ArithmeticKTheory §7.5, later, also state it).

Source independence: changed passages only; 7 passages (§7.36's statement, its three argument paragraphs, its two Checks, the supplier paragraph) compared with 2 sources (Ravenel p. 3 and Thm 3.2.11–Cor. 3.2.12; BordismFormalGroups F3.1, F4.3–F4.4), none shared; largest share WeibelKbookIV, not recounted; contents not compared, since the change adds, removes or reorders no layer.

Research link: §7.36 supplies the stems π₄ˢ=π₅ˢ=0, π₆ˢ=ℤ/2 (Ravenel 2004, p. 3 and Cor. 3.2.12) to SurgeryTheory §3.4's π_i(G/O) and π_i(G/PL), input to the surgery classification; the roadmap itself builds the homotopy theory of Quillen's and Waldhausen's K-theory. Rests on the README's consumers line and Ravenel's text.

Scope: mainstream mathematics — the one addition, §7.36, is the classical computation of stems four to six, stated in Ravenel, *Complex cobordism and stable homotopy groups of spheres*, 2nd ed., AMS Chelsea Publishing 2004 (p. 3; Cor. 3.2.12), read in the author's online edition; Ravenel is not the pull request's author.

## Not verifiable

- The seeded sample other than 7.36 (1.4, 1.23, 1.25, 1.31, 2.34, 3.1, 4.13, 4.19, 4.25, 5.4, 5.8, 7.24, 7.26, 7.34) lies in text the pull request neither changes nor affects; its locators were not checked in this review of the change.
- The generator chart of Ravenel's Theorem 3.2.11 (p. 73) does not survive text extraction; h₂² at (2,8) and the zeros in stems 4 and 5 rest on Cor. 3.2.12's 2-components and on the standard low-degree Ext computation, not on a reading of the chart.

Automatic checks set aside as false positives: the elaborated-signature scan reports that 4 declarations of the unchanged `Suggested.lean` lost section binders; the file is untouched by this change and the instances are present in the elaborated types under renamed universe variables.

## Source issues

- **Misprint** in Ravenel2004 at Theorem 3.2.11, p. 72: the source says the Ext groups over A_* have second argument the 2-local integers; it should be ℤ/(2), as the vector-space statement and Corollary 3.2.12 require; affects nothing.

## For the human reviewers

- After this merges, π₄ˢ=π₅ˢ=0 and π₆ˢ=ℤ/2 are stated on `main` by StableHomotopyKTheory §7.36 and by HomotopySpheres §§9.2–9.3 (odd-primary π₄ also by ArithmeticKTheory §7.5); the merge order makes §7.36 the owner, the later two would cite it.
