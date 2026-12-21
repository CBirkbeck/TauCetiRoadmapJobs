# Review of AbelianSurfacesModularity (pull request #7284 at c72263e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `0aacbae`. The four changed lines complete the narrowing of the AutomorphicLFunctionsAndLocalFactors citations to §§AL.2.4.1, AL.3.7.2, AL.4.2.1 and AL.4.2.3; each cited section exists at this head and on main and states what §§0.1, 0.3 and 7.3 use, so the roadmap is accepted. One small correction and one format note remain, neither blocking, and nothing is left for a human to decide.

## C01 — The route of §0.3 still cites the layer AL.2

In the route of §0.3 (line 93) the sentence "all finite factors and the conductors agree, and AL.2 gives the analytic conclusion" names the whole layer AL.2 without its roadmap, while the Needs line of §0.3 (line 103), the scope paragraph (line 1088) and the supplier contract (line 1195) now all cite §AL.2.4.1. A reader following the route is sent to the layer "Godement–Jacquet standard functions", which also holds the GL₂ newvector and Maass units that §0.3 does not use.

The unit meant is AL.2.4.1: it gives the completed function with `Λ(s,π)=ε(s,π)Λ(1−s,π∨)`, entire for `n≥2`, which is conclusion (3) at n = 4. Writing "AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 gives the analytic conclusion" would bring the route into agreement with the other three places.

## N01 — Untouched text: `README.md`, References, extraction line numbers

The BCGP21, ZARHIN00, FKRS12, WHITMORE22 and THORNE17 entries of the References, and a few locators in Layer 9 (for example "p. 219, line 10159" in §9.1), give line numbers of a text extraction that a reader of the arXiv or published version cannot find. The theorem numbers and printed pages beside them suffice; the line numbers could go in a separate pull request.

## Previous findings

The previous report had no finding. Its other remarks:

- C01 — repaired: the Needs line of §0.3 now reads "AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 (global standard L-function)", the unit's own title, with a section sign.
- C02 — partly repaired: the contract now reads "Consume §AL.2.4.1 for the global standard L-function"; the route of §0.3 still says "AL.2 gives the analytic conclusion" (C01 above).
- N01 — not repaired: the References still carry extraction line numbers (N01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.3 (sampled): `Λ(s)=±Λ(2−s)`, entire, via §AL.2.4.1 | n=4 against the unit's n≥2 clause; shift of variable; n=1 control | AL.2.4.1: `Λ(s,π)=εΛ(1−s,π∨)`, entire for n≥2; n=4 ≥ 2. Π⊗\|det\|⁻¹ unitary, s−1/2 ↔ 1−(s−1/2) gives s ↔ 2−s; fixed point 1 | supports conclusion (3); n=1 trivial character has a pole and is excluded by n=4 | none |
| Scope paragraph (line 1088): four ids against "analytic continuation, isobaric uniqueness and exterior transfers" | each id against its heading at head and on main | AL.2.4.1 global standard L-function (continuation); AL.3.7.2 isobaric strong multiplicity one; AL.4.2.1 transport of parameter comparisons; AL.4.2.3 exterior-power factors | three subjects, four units, all matched | none |
| Contract from AutomorphicLFunctionsAndLocalFactors (line 1195) | ids against headings; titles quoted | "§AL.3.7.2 Strong multiplicity one for isobaric sums" and "Exterior-power factors after an established transfer" are the units' titles verbatim | holds | none |
| Contract from AutomorphicFormsOnReductiveGroups (line 1219): archimedean factors of §AL.2.4.1 | does AL.2.4.1 carry the archimedean factors | `Λ(s,π)=∏_v L(s,π_v)` over all places; its n=1 Check computes `Γ_ℝ(s)ζ(s)` and notes that dropping the archimedean factor loses the pole at 0 | holds; for H¹(A): h^(1,0)=h^(0,1)=2 gives Γ_ℂ(s)² | none |
| Route of §0.3 (line 93) | "AL.2" against the layer's units | layer AL.2 holds AL.2.1, AL.2.2, AL.2.4, AL.2.6; only AL.2.4.1 is used | C01 | small correction |

The rows of the previous review for untouched statements stand as in the previous review, of `0aacbae`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1 | yes, head and main | yes: completed standard function over all places, functional equation, entire for n≥2 | changed since `0aacbae` (title and sign) |
| §0.3 | GSp4NonregularModularityLifting §§2.5–2.6 and 2.9 | yes | attachment, pure monodromy, compatibility at p | unchanged |
| §0.3 | EndoscopicTransferAndUnitaryTraceComparison §11.1 | yes | GSp₄–GL₄ transfer for general type | unchanged |
| §0.3 | NeronModelsAndSemistableAbelianVarieties §§5.0a–5.6 and 6.10 | yes | compatible system of an abelian variety | unchanged |
| §0.3 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes | isogeny theorem layer | unchanged |
| §0.3 | AutomorphicFormsOnReductiveGroups §§2.3–2.7 | yes | real induction and archimedean parameters | unchanged |
| §0.3 | ModularityAndLanglandsExtensions §§3.9, 3.26 and 3.28 | yes | general type, classification, reducibility outside it | unchanged |
| §0.3 | ArithmeticGaloisRepresentations §5.3 | yes | recognition on a dense set of Frobenius elements | unchanged |

- Source locators checked against the text: none new; the statement of the sampled §0.3 and its seven BCGP25 locators are unchanged since `0aacbae`, where all held. The other fourteen sampled targets lie outside the changed passages.
- Library declarations opened: none; the change touches no library name.
- Cross-roadmap citations resolved: the four ids AL.2.4.1, AL.3.7.2, AL.4.2.1, AL.4.2.3 found under the same headings at this head and on main; AL.2.4.1 read in full at this head. The supplier's own change since `0aacbae` (new Needs items and dependency sentences) alters none of the four units' statements.
- Record: no layer, heading or Lean declaration removed, renumbered or retitled; against main the folder changes 8 lines each way, all in `README.md`.
- Fingerprint changes: units 0.1, 0.3 and 7.3 are recorded as editorial and read so; each change replaces a layer citation by the unit of that layer the statement used, with no hypothesis or conclusion changed, so editorial is the right kind.
- Dependency check: `depcheck: 55 roadmaps, 217 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed on this head, the targeted build included. `Suggested.lean` is unchanged and states no declaration; it elaborates with no output, so the one-tactic probe has nothing to test.
- Pull request text: the title and the first bullet describe this folder's change (whole-layer citations of AL.2–AL.4 replaced by specific results); the other bullets concern other folders. No file changes outside the pull request's own roadmap folders and its fingerprint record.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting, ModularityAndLanglandsExtensionsPartII; nothing shared (the global standard L-function, isobaric strong multiplicity one and the exterior-power factors are owned by AutomorphicLFunctionsAndLocalFactors). The other open pull request that touches files of this pull request conflicts in other folders only, and the description states the order of the two.

Source independence: changed passages only: 4 passages compared with 1 source (BCGP25 §§1.8.22–1.8.26), none shared (the changed text is citations); largest share BCGP25, 174 of 213 source mentions; contents not compared, since the diff adds, removes or reorders no layer.

Research link: The roadmap plans the modularity theorems for abelian surfaces over ℚ of Boxer–Calegari–Gee–Pilloni (2025), building on their potential modularity paper (2021) and on the genus-2 Sato–Tate classification of Fité–Kedlaya–Rotger–Sutherland (2012); README statement of purpose and BCGP25 §1.1.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Headline sources: BCGP25 (arXiv 2502.20645v1, read; preprint) with BCGP21 (arXiv 1812.09269v3, read; cited by the README as the 2021 potential-modularity paper); venues not re-verified at publishers in this review of a change. No cited author matches the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
