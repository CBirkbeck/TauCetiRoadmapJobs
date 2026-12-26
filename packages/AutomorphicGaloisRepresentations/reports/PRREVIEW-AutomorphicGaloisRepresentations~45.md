# Review of AutomorphicGaloisRepresentations (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `26b4db1`, whose review had no finding; this round reads the pull request's title and description against the head. Against `main` the pull request changes only the `*Needs:*` lines of §§0.7 and 3.14 and one supplier-contract label, and the title and the description's bullet on this roadmap say exactly that; the two sections of AutomorphicLFunctionsAndLocalFactors that §3.14 cites exist at this head and state what is used. One small correction on untouched text, carried from the previous review and not blocking; nothing is left for a human to decide.

## C01 — Untouched text: the Layer 3 Dependencies paragraph lists three suppliers' sections without a section sign

`README.md`, `### Dependencies` of Layer 3 (line 2004), unchanged from `main`: "HilbertModularVarietiesAndShimuraCurves R18.2, R18.4–R18.5; GL2AutomorphicRepresentationsAndTransfer R16.3, R17.3–R17.5; … AutomorphicGaloisRepresentationsPartII AG2.0 and AG2.P". After a roadmap's bare name, the ids after the first (`R18.4`, `R17.3`, `AG2.P`) carry no sign of their own, so the tools that build the merge order from these paragraphs may read them as this roadmap's own and drop the supplier edge. The sections exist and are cited correctly on the `*Needs:*` lines of Layer 3. Writing "HilbertModularVarietiesAndShimuraCurves §§R18.2, R18.4–R18.5", "GL2AutomorphicRepresentationsAndTransfer §§R16.3, R17.3–R17.5" and "AutomorphicGaloisRepresentationsPartII §§AG2.0 and AG2.P" removes the doubt. This is for a separate pull request; this one did not write the paragraph.

## Previous findings

- none: the previous report (of `26b4db1`) had no finding. Its C01, on untouched text, is not taken up and is written again above as C01 (the paragraph reads as before).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes ("Continuation and the Rankin–Selberg pole criterion") | yes: for unitary cuspidal `π_n, π_m` over a number field the completed `Λ(s,π_n×π_m)` is entire if `n≠m` (here `n=2`, `m=1`) | the pull request's own citation; heading and statement read again at this head |
| §3.14 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes ("Rankin–Selberg nonvanishing on the boundary") | yes: `L^S(s,π₁×π₂)` has no zeros on `Re(s)≥1`, simple poles only at `1+it` with `π₂≅π₁∨⊗|det|^(−it)`; for `n=m=1` this is the Hecke-character value used | the pull request's own citation; read again at this head |
| §0.7 | §3.10 (own section, moved to the front of the line) | yes ("The unrestricted Hilbert constructor") | yes: the tensor identification | no cycle: the section check reports 0 findings |

The other citations of §§0.7 and 3.14 are unchanged from `main` and stand as tabled in the earlier reviews.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.14 pole argument, against §§AL.3.6.1 and AL.3.6.3 as they read at this head | `a₁=a₂`, `θ₁=θ₂`; `a₁−a₂=1`; `a₁=a₂`, `θ₁≠θ₂` | right side at `s=1`: `ζ_F^S(s)²`, order 2; `ζ_F^S(s)·L^S(θ,2)`, `L^S(θ,2)≠0`, order 1; `ζ_F^S(s)·L^S(θ,1)`, `L^S(θ,1)≠0` (θ≠`|·|^(−it)`), order 1. Left side entire (`n=2≠m=1`) | contradiction in each case, as stated | none |
| §3.14 removed Euler factors | `θ(ϖ_v)=1`, `q_v=2`, `t=1` | `1−2^(−1)=1/2≠0`; in general `|θ(ϖ_v)q_v^(−t)|≤1/2<1` | every removed factor nonzero, as stated | none |

The rows for untouched statements stand as in the previous review, of `26b4db1`.

- Change since `26b4db1`: 0 lines in the folder (same head). Against the merge base: 4 lines in, 4 out, in `README.md` only; 0 headings and 0 Lean declarations removed, added or restated; no layer removed, retitled or added. `metadata.toml` has `core = true`.
- Source locators checked against the text: none new (no locator added or changed; no seeded-sample target lies in a changed passage).
- Library declarations opened: none (no Lean and no library citation changed).
- Cross-roadmap citations resolved: 2 (the rows above), headings and statements read at this head.
- Dependency check: `depcheck: 160 roadmaps, 860 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960`. The worker's automatic checks all passed at this head; the supplier-gap check reports nothing.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicGaloisRepresentations/Suggested.lean`: one warning, `declaration uses sorry` (line 89), no error.
- Pull request text, read in full as quoted for this round: the title ("Tighten up automorphic-forms citations") and the bullet "Make the §3.10 prerequisite explicit in `AutomorphicGaloisRepresentations` §0.7 and cite the Rankin–Selberg pole criterion and boundary nonvanishing in §3.14" agree with the head: the changed passages are those two `*Needs:*` lines and the supplier-contract label that follows the §3.14 citation. The opening sentence (whole-layer citations narrowed to sections) describes the §3.14 change: `AutomorphicLFunctionsAndLocalFactors:AL.3` became §§AL.3.6.1 and AL.3.6.3, and this README keeps no whole-layer citation of that roadmap. No section, headline or declaration is removed and no supplier added or dropped, so nothing is left unstated. The merge-order paragraphs name other open pull requests; none of their conflicts with this one lies in this folder.
- Filed text: none found.

Overlap check: the change adds no section, target or object, so nothing new can be shared; PadicFamilies, ClassicalSerreModularity and SerreWeightAndLevelOptimisation were not re-read for scope. No open pull request conflicts with this head in this folder; no id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; 0 passages changed since `26b4db1`, so none compared; largest share of locators not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: the layers build the Galois representations of Hilbert modular forms and their local–global compatibility, irreducibility and Ramanujan bounds, as in Carayol (1986), Saito (2009), Blasius (2006) and Skinner (2009); this rests on the README's sources.

Scope: mainstream mathematics — the change adds no section, target or source; headline sources as the README gives them include Carayol, Ann. Sci. École Norm. Sup. (4) 19 (1986), venue read from the Numdam article identifier and the printed running heads; other venues not re-verified in this review of a change.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record gives for this roadmap were not checked.
- Skinner, Remark, p. 256 (cited in §3.14): the text is not in the sources cache; the statement it supports is unchanged from `main`.

## Source issues

- none

## For the human reviewers

- none
