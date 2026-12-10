# Review of QuasicoherentSheavesOnPrestacks (pull request #2450 at 3a2488b)

**Verdict:** accepted

**Summary.** Accepted: the two small corrections of the previous review are repaired and nothing new was found. The two labels of ReductiveGroups §3A.8 now carry that section's title, and the description of the pull request, read sentence by sentence against this head, describes the new roadmap and the revisions of SchemeAndStackFoundations and ReductiveGroups as they are. There is no finding, no small correction and no format note; one licence observation is left for the human reviewers.

## Previous findings

- C01 — repaired: the description now says the pull request "rewords the existing passages of each that those sections bear on", lists them, and calls §3A.8 "homogeneous spaces of affine groups … smooth or not"; each listed passage is in the diff against main.
- C02 — repaired: Scope and ownership (line 832) and the contract "From TauCetiRoadmap.ReductiveGroups" (line 954) read "homogeneous spaces of affine groups as orbits in projective space", the title of §3A.8 at this head.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| 8.4 contract, `GL_n/H` by ReductiveGroups §3A.8 (relabelled passage) | `μ_p ⊂ GL₁`, char p; `H = 1`; `H = GL_n`; `μ_p ⊂ μ_{p²}` (G not smooth) | `V = k ⊕ k`, weights 0 and p, `m = (1,1)`: line fixed iff `t^p = 1`; orbit `{[1:s], s ≠ 0} ≅ G_m`, `O(1)` trivial, ample on an affine. `V = M_n ⊕ k`, `m = (1,1)`: stabilizer 1, orbit ≅ `GL_n`. Trivial V: a point. `μ_{p²}/μ_p ≅ μ_p`, finite | holds; §3A.8 is stated for every affine G of finite type, "smooth or not", so the new label is the section's | none |
| 8.6 `not_preservesCoproducts_trivial` (unchanged; cited by the description) | `p = 0`; `Γ = 1`; `Γ = ℤ/2`, `k = 𝔽₂` | `Nat.card Γ ≥ 1`, so `0 ∤ card Γ`; prime `p ∤ 1`: both excluded. `H^n(ℤ/2; 𝔽₂) = 𝔽₂ ≠ 0` for all n, so `k` is not perfect over `k[Γ]` | holds; elaborated type keeps `Field`, `Finite`, `CharP k p`, `p ∣ Nat.card Γ` | none |

The rows for the untouched statements stand as in the previous review, of `ca60629`.

- Incremental re-review of the 4 lines changed since `ca60629`: two lines of the README, each dropping the word "smooth" from the label of ReductiveGroups §3A.8. No layer, section, statement or Lean declaration is added, removed or restated.
- Source locators: the diff adds none. Of the seeded sample only 8.4 touches a changed passage; its locator BZFN Corollary 3.22 was read again (BZFN line 1200; the proof's quasi-projectivity of `GL_n/G` at line 1206) and supports the contract as written.
- Library declarations opened at the pin: `TauCeti.HopfIdeal.exists_fppfHomogeneousQuotient_iso_projectiveOrbitPoints` (TauCeti/Algebra/AlgebraicGroup/Representation/ProjectiveOrbit/Quotient.lean), named in the changed contract line.
- Cross-roadmap citations resolved: ReductiveGroups §3A.8 at this head (title, hypotheses "any field", "smooth or not", `H` cut out by a Hopf ideal, the `GLₙ` case and the linearized ample `O(1)`); SchemeAndStackFoundations §§1.26 and 1.27 at this head, against the description.
- The pull request's text: every sentence of the description on the three folders was compared with the diff against main. For SchemeAndStackFoundations: §1.26 and §1.27 at the end of Layer 1, the SGA 1 reference, the contract declarations, the scope sentence gained and the one dropped. For ReductiveGroups: §3A.8, the contract additions, the reworded orbit paragraphs in Scope and ownership, the contracts and Layer 3A, §3A.6 "over every field `k` and with no smoothness hypothesis", the sentence of How to read the build, the list of Layer 3A's targets, the Dependencies of Layers 3A and 7, the Borel and parabolic items, the Downstream consumers sentences. All agree with the head. The folder has the three files the description names, and one Lean declaration.
- Automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 140 edges, 0 problem(s)`, no UPWARD or CYCLE line. Outside the three folders of the pull request the diff against main is empty.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuasicoherentSheavesOnPrestacks/Suggested.lean` gives the `sorry` of `not_preservesCoproducts_trivial` as the only warning. The file is unchanged since `ca60629`, so the one-tactic probes and the headline list of the earlier reviews stand.

Overlap check: read EnhancedDerivedSheaves, AnalyticStacks and FunctorOfPoints (main); nothing shared — as in the previous review, FunctorOfPoints owns the ordinary module families on set-valued functors, AnalyticStacks consumes the animated `QCoh`, and `D∞`, `QuasicoherentDerived` and descendable descent stay with EnhancedDerivedSheaves, cited. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only — 2 passages compared (the two relabelled lines), which name a section of another roadmap and rest on no source text, none shared with a source; the arrangement was not compared again, no layer being added, removed or reordered; largest share SAG, 68 of about 213 locators, contents independent as found in the earlier review.

Research link: Layers 2–6 are the quasi-coherent sheaf theory of Lurie (SAG, 2018) and Gaitsgory–Rozenblyum (2017); Layer 8 states the perfect stacks of Ben-Zvi–Francis–Nadler (2010) and the non-compactness phenomena of Hall–Rydh and Hall–Neeman–Rydh; AnalyticStacks consumes the animated theory. It rests on the README's sources, which were read.

## Not verifiable

- The description's count of earlier review rounds ("1 independent review round and 2 red-team rounds") is a statement about the process, not about the change, and was not checked.

## Source issues

- **Gap** in BZFN at Corollary 3.22, p. 24: the source says, without argument, that the map from the quotient to the classifying stack is quasi-projective; it should cite effective descent of schemes with a relatively ample linearized module, torsors not being Zariski-locally trivial; affects the proof.

## For the human reviewers

- Licence: SAG (68 of about 213 locators) and HA (37) are author-posted PDFs of unpublished books; the title page of SAG (SAG line 5) reads "Under Construction". GR-I, BZFN, HR-perf and HTT are published.
