# Review of AutomorphicGaloisRepresentations (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `b41d2ab`, whose review had no finding. The folder is byte-for-byte what that review read; against `main` the pull request still changes only the `*Needs:*` lines of §§0.7 and 3.14 and one supplier-contract label, and the two sections of AutomorphicLFunctionsAndLocalFactors that §3.14 now cites exist at this head and state what is used. The title and description agree with this head for this roadmap. One small correction on untouched text, carried from the previous review and not blocking; nothing is left for a human to decide.

## C01 — Untouched text: the Layer 3 Dependencies paragraph lists three suppliers' sections without a section sign

`README.md`, `### Dependencies` of Layer 3 (line 2004), unchanged from `main`: "HilbertModularVarietiesAndShimuraCurves R18.2, R18.4–R18.5; GL2AutomorphicRepresentationsAndTransfer R16.3, R17.3–R17.5; … AutomorphicGaloisRepresentationsPartII AG2.0 and AG2.P". After a roadmap's bare name, the ids after the first (`R18.4`, `R17.3`, `AG2.P`) carry no sign of their own, so the tools that build the merge order from these paragraphs may read them as this roadmap's own and drop the supplier edge. The sections exist and are cited correctly on the `*Needs:*` lines of Layer 3. Writing "HilbertModularVarietiesAndShimuraCurves §§R18.2, R18.4–R18.5", "GL2AutomorphicRepresentationsAndTransfer §§R16.3, R17.3–R17.5" and "AutomorphicGaloisRepresentationsPartII §§AG2.0 and AG2.P" removes the doubt. This is for a separate pull request; this one did not write the paragraph.

## Previous findings

- none: the previous report (of `b41d2ab`) had no finding. Its C01, on untouched text, is not taken up and is written again above as C01 (the paragraph reads as before).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes ("Continuation and the Rankin–Selberg pole criterion") | yes: for unitary cuspidal `π_n, π_m` over a number field, `Λ(s,π_n×π_m)` is entire if `n≠m` (here `n=2`, `m=1`); simple poles at `iσ`, `1+iσ` for `n=m` | the pull request's own citation; heading and statement read again at this head |
| §3.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes ("Rankin–Selberg nonvanishing on the boundary") | yes: `L^S(s,π₁×π₂)` has no zeros on `Re(s)≥1`, simple poles only at `1+it` with `π₂≅π₁∨⊗|det|^(−it)`; for `n=m=1` this is the Hecke-character value used | the pull request's own citation; read again at this head |
| §0.7 | §3.10 (own section, moved to the front of the line) | yes ("The unrestricted Hilbert constructor") | yes: the tensor identification | no cycle: the section check reports 0 findings |

The other citations of §§0.4, 0.7, 1.5a, 3.14 and 4.2 stand as tabled in the previous review; none of those suppliers changed since `b41d2ab`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.14 pole argument, against §§AL.3.6.1 and AL.3.6.3 as they read at this head | `a₁=a₂`, `θ₁=θ₂`; `a₁−a₂=1`; `a₁=a₂`, `θ₁≠θ₂` | right side: `ζ_F^S(s)²`, pole of order 2 at 1; `ζ_F^S(s)·L^S(θ,2)`, `L^S(θ,2)≠0`, order 1; `ζ_F^S(s)·L^S(θ,1)`, `L^S(θ,1)≠0`, order 1. Left side entire (`n=2≠m=1`) | contradiction in each case, as stated | none |
| AL.3.6.1 Check for `n=m=1` | `π₁=1`, `π₂=|·|^(2i)` | `Γ_ℝ(s+2i)ζ(s+2i)`: poles where `s+2i∈{0,1}`, i.e. `−2i` and `1−2i`; `σ=−2` gives `iσ`, `1+iσ` | agrees with the pole criterion | none |

The rows for untouched statements stand as in the previous review, of `b41d2ab`.

- Change since `b41d2ab`: 0 lines in the folder (the diff of the two heads restricted to the folder is empty). Against the merge base: 4 lines in, 4 out, in `README.md` only; 0 headings and 0 Lean declarations removed, added or restated; no layer removed, retitled or added. `metadata.toml` has `core = true`.
- Source locators checked against the text: none new (no locator added or changed; no seeded-sample target lies in a changed passage).
- Library declarations opened: none (no Lean and no library citation changed).
- Cross-roadmap citations resolved: 2 (the rows above), headings and statements read at this head; the supplier's README did not change since `b41d2ab`.
- Dependency check: `depcheck: 154 roadmaps, 819 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960`. The worker's automatic checks all passed at this head; the supplier-gap check reports nothing.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicGaloisRepresentations/Suggested.lean`: one warning, `declaration uses sorry` (line 89), no error.
- Pull request text: the title ("Tighten up automorphic-forms citations") and the bullet on this roadmap ("Make the §3.10 prerequisite explicit in `AutomorphicGaloisRepresentations` §0.7 and cite the Rankin–Selberg pole criterion and boundary nonvanishing in §3.14") agree with the head: the three changed passages are exactly those (the supplier-contract label of AutomorphicLFunctionsAndLocalFactors follows the §3.14 citation). No section, headline or declaration is removed and no supplier added or dropped. The merge-order paragraph names the open pull requests whose heads conflict with this one; none of the conflicts is in this folder.
- Filed text: none found.

Overlap check: the change adds no section, target or object, so nothing new can be shared; PadicFamilies, ClassicalSerreModularity and SerreWeightAndLevelOptimisation were not re-read for scope. No open pull request conflicts with this head in this folder; no id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; 0 passages changed since `b41d2ab`, so none compared; largest share of locators not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: the layers build the Galois representations of Hilbert modular forms and their local–global compatibility, irreducibility and Ramanujan bounds, as in Carayol (1986), Saito (2009), Blasius (2006) and Skinner (2009); this rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources as the README gives them include Carayol, Ann. Sci. École Norm. Sup. (4) 19 (1986), venue read from the Numdam article identifier and the printed running heads; other venues not re-verified in this review of a change.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record gives for this roadmap were not checked.
- Skinner, Remark, p. 256 (cited in §3.14): the text is not in the sources cache; the statement it supports is unchanged since the previous review.

## Source issues

- none

## For the human reviewers

- none
