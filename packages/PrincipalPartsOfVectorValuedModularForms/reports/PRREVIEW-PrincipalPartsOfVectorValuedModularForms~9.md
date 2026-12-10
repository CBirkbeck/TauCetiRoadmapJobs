# Review of PrincipalPartsOfVectorValuedModularForms (pull request #5004 at 26d34e1)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change adds Layer 4 (bounded preimages `W_N=P_λ⁻¹(Q_N)`, the exact sequence `0→K→W_N→R_N→0`, kernel-separating positive coefficients, the integer-shift transport to a bijective Λ, and the table of qualified finite comparisons); every identity in it was recomputed on small instances and holds, its citations of VectorValuedModularFunctions and ModularCovariantDifferentialEquations resolve at their open heads and say what the text says, and its Gannon locators are where it puts them. Both remarks of the previous review are repaired. Two small corrections and two format notes remain, none blocking; the sketch status of Gannon's Theorems 3.2 and 3.3 and the unread analytic existence sources are left to the human reviewers.

## C01 — §4.3 places two new files in an "existing" location that does not exist, and the module table does not list them

The source-qualification paragraph of §4.3 (line 801) says the proposed files `BoundedPrincipalParts.lean` and `AugmentedCoordinates.lean` go "under the existing principal-parts location". The pinned Tau Ceti has no `TauCeti/NumberTheory/ModularForms/PrincipalParts/` directory, and the README itself says (lines 806–808) that the names under it "designate planned files, not existing modules". The table of proposed modules that follows (lines 810–820) has nine rows and neither new file, so an implementer does not see their predecessors there. Write "under the proposed principal-parts location" and add the two rows: the bounded-preimage file after `IndexBasic` (it consumes the finite kernel only, as §4.3 says), the augmentation file after it and `Basic`.

## C02 — The sentence on a positive lower cutoff in §4.1 refers to a case the same paragraph excludes

§4.1 (lines 703–709) fixes `N_i≥0`, so the cutoff `−N_i` in the λ-gauge is never positive, and then says "A positive lower cutoff also imposes the corresponding finitely many zero conditions at nonnegative indices." A reader cannot tell which cutoff is meant. The case arises only after the transport to Λ three paragraphs later, where the cutoff is `ℓ_i−N_i` and can be positive (trivial rank one, Λ=0, λ=1, N=0: the cutoff is 1 and the condition is the vanishing constant term). Either say "after a change of gauge" in the sentence, or move it to the paragraph on Λ, which already states it.

## N01 — The status column of the §4.3 table records a state of the moment

Seven rows read "OPEN". Every target of a roadmap is unproved until the library proves it, so the word carries no information now and is wrong once any row is proved; the qualifications after it ("consumes finite kernel, not the explicit index formula", "no explicit cutoff or numeric rank supplied") are the content and can stand alone.

## N02 — The supplier contracts do not name the sections Layer 4 cites

Layer 4 cites VectorValuedModularFunctions §2.1 and §§4.1–4.2 and ModularCovariantDifferentialEquations Layer 4 (and §§2.2, 3.1 again); `## Exact supplier contracts` names VectorValuedModularFunctions §§1.1–1.2 only and ModularCovariantDifferentialEquations not at all. One paragraph there, saying that these sections are cited as separately qualified comparisons and what is assumed of each, would let a reader find every supplier in one place.

## Previous findings

- none: the previous report, of `76a2395`, had no finding (R). Its other remarks at this head:
- C01 (previous) — repaired: the description now reads "Current-head hosted CI … passed for `26d34e1…`. It checks elaboration, not those mathematical proofs"; the build check of the pull request at this head shows a pass.
- N01 (previous) — repaired: §1.2d now reads "already supplied by FuchsianOrbifolds §§6.2–6.4 and Tau Ceti. In `TauCeti.ModularGroup`, …"; the commit hash is gone, the declaration names and files remain.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §4.1 exact sequence and `dim W_N=dim K+dim R_N≤dim K+Σ(N_i+1)` | trivial ρ, k=0, d=1: (λ,N)=(−1,1), (1,0); d=2, λ=(1,−1), N=(0,0) | (−1,1): K=ℂ, W_N=span{1,J,J²}, 3=1+2, R_N=Q_N. (1,0): K=0, W_N=0, R_N=0⊊Q_N (dim 1). d=2: W_N={(0,aJ+b)}, 2=1+1≤1+2 | holds; image can be proper, as the text says |
| §4.1 `dim Q_N=Σ_i(N_i+1)` | d=2, N=(0,3); N=(0,0) | 1+4=5; 1+1=2 | holds; index 0 is counted |
| §4.1 "Constants belong to ker P_(−1)" | F=1, λ=−1 | 1=q⁻¹·q¹: only gauge coefficient is a(1)=1, so P_(−1)(1)=0 | true; agrees with the Check of §1.1 and Gannon p. 11 |
| §4.1 augmentation: finite A separating K, key (P_λ, coeff_A) injective | trivial ρ, k=0, λ=−1; A={1} and A={2} | K=constants; A={1}: matrix (1), rank 1, key injective on ℂ[J]; A={2}: constant has coefficient 0, not separating | holds; the full-column-rank condition is needed |
| §4.1 conversion `a^λ_i(n)=a^Λ_i(n+ℓ_i)`, bound `u<ℓ_i−N_i` | Λ=0; λ=−1 (ℓ=−1), N=1; λ=1 (ℓ=1), N=0 | F=1: a^Λ(0)=1=a^λ(1) ✓. ℓ=−1: zero for u<−2. ℓ=1: zero for u<1, the extra condition at u=0 | holds; same sign convention as §2.4 (λ=Λ+diag ℓ) |
| §4.1 no uniform pole bound | `J^m`, trivial ρ, k=0, λ=0 | leading term q^(−m); needs N≥m for every m | true |
| §4.2 scalar row: `B=((k+12m)·index).toNat/12`, indices `−mL≤ℓ≤B−mL` | L=1, k=0: m=0 and m=1 | m=0: B=0, ℓ=0 only (constant). m=1: K=12, B=1, −1≤ℓ≤0: a+bJ is fixed by its q⁻¹ and q⁰ coefficients | agrees with VectorValuedModularFunctions §4.2 and its Check |
| §4.2 zero row | U_k=0 | only F=0; empty index sets; a normalization a(n)=1 has no solution | consistent with Conventions |

The rows for the remaining statements stand as in the previous review, of `76a2395`: the diff changes no other statement, and `Suggested.lean` is unchanged.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.1 | VectorValuedModularFunctions §§2.2/3.2 | yes, open head | yes | §2.2: actual-nonpositive key including actual exponent zero; §3.2: the exponent-zero vector kills the invariant constant; §2.2 itself sends general weight to an injective coefficient map or a bijective P_λ |
| §4.2, §4.3 | VectorValuedModularFunctions §§4.1–4.2 | yes, open head | yes | §4.1: Γ(N)≤Γ with ρ trivial on it, all-cusp bounds, m with K=k+12m≥0; §4.2: B=(K·I).toNat/12, interval −m·w∞≤ℓ≤B−m·w∞, w∞=N |
| §4.2, §4.3 | ModularCovariantDifferentialEquations Layer 4 | yes, open head | yes | two holomorphic solutions of the exact equation on a connected regular domain with equal initial jets agree; a matched finite prefix proves nothing |
| §4.2 | ModularCovariantDifferentialEquations §§2.2/3.1 | yes, open head | yes | §2.2: rank s of the actual value span, not the ambient dimension |
| §4.3 | VectorValuedModularFunctions §2.1 | yes, open head | yes | the Laurent sum determines the function (the analytic separation used) |
| §4.3 | QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | yes, main | yes | same citation as §1.1, checked in the earlier reviews |

- Source locators checked against the text: 7, all in Gannon2013. §3.2 opens at line 444; equation (23) at line 454; Theorem 3.2(a),(b) at lines 458–467; Proposition 3.1 at line 557; §3.3 and Theorem 3.3 at lines 574, 586; Definition 3.1 with (40) at line 744; the triangular-basis step of the proof of Theorem 3.5 at lines 1006–1013 (what §4.3 calls the coefficient-pivot argument).
- Library at the pin: no `TauCeti/NumberTheory/ModularForms/PrincipalParts/` directory (C01); no declaration is newly cited.
- The pull request's text against the head: title, five paragraphs and the depends-on block read. The second and third paragraphs state the new Layer 4 and its contents; "Suggested.lean and metadata are unchanged" agrees with the diff (README only, 116 insertions, 2 deletions); the block lists both open suppliers. No sentence is contradicted by the head.
- Dependency check: `depcheck: 33 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: eight `sorry` warnings, no error; no `set_option`, no admitted data. Nothing changed outside the folder.
- Padding probe and `#check` comparison: not rerun, no Lean statement changed. Layer 4 adds no headline; its targets are conditional linear algebra and are rightly absent from `Suggested.lean`.

Overlap check: read VectorValuedModularFunctions, ModularCovariantDifferentialEquations, ModularRepresentationCertificates, CertifiedModularFunctionComputation (open) and ModularFormsPartII (main); nothing shared. The bounded preimage, its exact sequence and the general-weight kernel-separating key are stated only here; VectorValuedModularFunctions §2.2 owns the unitary weight-zero key and refers general weight to this roadmap's P_λ, and CertifiedModularFunctionComputation names this roadmap as not a prerequisite. No other open pull request changes this folder.

Source independence: changed passages only: 5 passages compared with 1 source (the kernel paragraph, the augmentation paragraph, the `J^m` paragraph and the Λ-transport paragraph of §4.1 and the source qualification of §4.3, against Gannon2013 pp. 10–11, 13, 17, 22–23), none shared; largest share Gannon2013, about 23 of 25 locators; the diff adds a layer, so the contents were compared again with Gannon2013 §§3.1–3.7: Layer 4 corresponds to no section of it, independent.

Research link: The targets are Theorems 3.1–3.3 and 3.5 of Gannon (2013), extending Bantay–Gannon (2007); Gannon p.23 compares the duality with Borcherds's obstruction theorem and Skoruppa's dimension formula. Rests on the source as read and on the README's references.

## Not verifiable

- Röhrl, Bolibruch, Kimura, Levelt (Gannon's [30], [7, 8], [16], [20]): not read; §§1.2a–1.2b were checked against Gannon's proof of Theorem 3.1 only (unchanged since the previous review).
- Bantay–Gannon, in preparation (Gannon's [6]): unpublished; the complete proofs of Theorems 3.2 and 3.3, on which §4.1's finite kernel rests, could not be read.
- "Adds independently reviewed mathematical coverage specifications" and "addresses review 7576818210" in the description: the reviews they name were not opened; the sentences describe the pull request's history, not the folder.

## Source issues

- **Error** in Gannon2013 at the proof of Theorem 3.1, p.10: the source says the monodromy at z=0 and z=1 has order 2 and 3; it should be order 3 at z=0 and 2 at z=1 for z=J/1728; affects the proof.
- **Misprint** in Gannon2013 at the proof of Theorem 3.1, p.10: the source defines the final matrix with the unnormalised J and the factor J−1; it should use J/1728 and J/1728−1 (or J−1728); affects the proof.
- **Misprint** in Gannon2013 at the proof of Proposition 3.4, p.22: the source says the derivative of J has a simple pole at i; it should be a simple zero, as the displayed formula shows; affects nothing.

## For the human reviewers

- Scope: the main source is an arXiv preprint (Gannon2013) whose proofs of Theorems 3.2 and 3.3 are sketches referring to a paper "in preparation"; the README says so in its References and plans the full proofs itself.
- Scope: the new Layer 4 states no source theorem; §4.3 says its implications are "conditional finite-dimensional linear algebra targets derived here", with Gannon cited for the inputs only.
- Not tested: the analytic existence inputs of §§1.2a–1.2b rest on Röhrl, Bolibruch, Kimura and Levelt, none of which was read by this review; the README lists them as external proof obligations.
- Merge order: the README consumes two roadmaps that are still open pull requests, VectorValuedModularFunctions and ModularCovariantDifferentialEquations; the description's depends-on block lists both.
- Licence: the README's closing line and the description credit language-model assistance in drafting; no reused material or adapted formalisation was found.
