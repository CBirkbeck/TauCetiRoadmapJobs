# Review of LanglandsParametersAndPacketsDictionary (pull request #7670 at 89a29d6)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 14 lines changed since `e3411f0`. The previous report had no finding, and its two small corrections and three format notes are all answered at this head; the one new mathematical sentence (the comparison of L-algebraicity of a parameter with that of a Harish-Chandra module) was checked against Buzzard–Gee §2.3 and holds. No finding, no small correction, one format note; nothing is left for a human to decide.

## N01 — The new References entry gives the arXiv version only

The other entries name the published venue beside the arXiv version. This one could add: in *Automorphic Forms and Galois Representations*, vol. 1, Cambridge University Press (2014), 135–187. The page numbers 12–13 are those of arXiv v3, as the entry implies.

## Previous findings

The previous report had no finding (R-numbered); its other remarks, for the record:

- C01 — repaired: the other pull request that added the same class as §3.1b is closed; no open pull request changes this roadmap, and the description says so.
- C02 — repaired: `## References` now opens with "K. Buzzard and T. Gee … arXiv:1009.0785v3, Definition 2.3.1 and Lemma 2.3.2, pp. 12–13".
- N01 — repaired: Layer 3's Dependencies ends "Section 3.4 also uses ReductiveGroupsPartII §§RG2.0a.3 and RG2.5.1 and ReductiveGroups §§3.3, 4.2, 4.3 and 7.1"; the Tau Ceti contracts name the three splitting formulas.
- N02 — repaired: the `*Needs:*` line of §3.4 and the contracts name `TauCeti.ClassFieldTheory.WeilGroupReal.j_sq` and `…j_mul_includeComplex_mul_inv_j`.
- N03 — repaired: §3.4 now says "the first exponent represents the infinitesimal character and the Weil generator transports it to the second", pointing to AutomorphicFormsOnReductiveGroups §5.1.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.4, new sentence: the Weil generator transports the first exponent to the second | `r(z) = λ(z) μ(z̄)`, `J = r(j)`; `GL₂` Check with `A = diag(x,y)`, `J = [[0,−1],[1,0]]` | `J A(x,y) J⁻¹ = A(y,x)` at `(x,1)`: `J λ(x) J⁻¹ = μ(x)`; `GL₂`: `J·diag(x,1)·J⁻¹ = diag(1,x)`. Source: `λ_σ(z) r(j) = r(j) λ_τ(z)` (`buzzard-gee` line 598) | holds | none |
| §3.4, new sentence: agreement of the two integrality tests | `GL₁`: `‖·‖^s`, `s = 1` and `s = 1/2` | parameter side: `A(x,y) = (xy)^s` algebraic iff `s ∈ ℤ`; module side (AutomorphicFormsOnReductiveGroups §5.1): infinitesimal character `s ∈ X*(T) = ℤ` iff `s ∈ ℤ`. `s = 1`: both yes; `s = 1/2`: both no. General: `λ − μ` integral, so `λ` integral iff `μ` is (source lines 566–572) | holds | none |
| `WeilGroupReal.j_sq` | statement at the pin | `j ^ 2 = includeComplex (-1)`: the `j² = −1` §3.4 uses | matches | none |
| `WeilGroupReal.j_mul_includeComplex_mul_inv_j` | statement at the pin | `j * includeComplex z * j⁻¹ = includeComplex (star z)`: the `j z j⁻¹ = z̄` §3.4 uses | matches | none |
| References entry: Definition 2.3.1 and Lemma 2.3.2, pp. 12–13 of v3 | `buzzard-gee` lines 5, 546, 578, 591, 595 | header `arXiv:1009.0785v3`; Definition 2.3.1 and the Lemma's statement begin under running head 12; the statement ends and the proof stands under running head 13 | correct | none |

The rows of the previous review, of `e3411f0`, for the untouched statements of §3.4 (uniqueness of `A`, `J² = A(−1,−1)`, `α² = 1`, the change of sign of `i`, the three Checks) stand as there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 | ReductiveGroupsPartII §RG2.0a.3 | yes, on main | yes | the Deligne torus and its complex splitting |
| §3.4 | ReductiveGroupsPartII §RG2.5.1 | yes, on main | yes | the dual group and its Galois action |
| §3.4 | ReductiveGroupsPartII §RG2.5.2 | yes, on main | yes | the L-group |
| §3.4 | ReductiveGroups §3.3 | yes, on main | yes | quotients |
| §3.4 | ReductiveGroups §4.2 | yes, on main | yes | diagonalizable groups and their quotients |
| §3.4 | ReductiveGroups §4.3 | yes, on main | yes | tori |
| §3.4 | ReductiveGroups §7.1 | yes, on main | yes | maximal tori |
| §3.4 (prose, not a need) | AutomorphicFormsOnReductiveGroups §5.1 | yes, on main | yes | defines `IsLAlgebraic` by the infinitesimal character lying in `X*(T)` |
| §3.4 (prose, a consumer) | GaloisParametersForLAlgebraicRepresentations §§4.1, 4.2, 7.3 | yes, in this pull request | yes | §4.1 takes the infinitesimal character from the first exponent; §4.2 uses `α_φ`; §7.3 compares with packets |

- Source locators checked against the text: 2 (Buzzard–Gee v3, Definition 2.3.1 and Lemma 2.3.2 with its proof, printed pp. 12–13); of the seeded sample only §3.4 falls in the change.
- Library declarations opened at the pin: `TauCeti.ClassFieldTheory.WeilGroupReal.j`, `j_sq`, `j_mul_includeComplex_mul_inv_j` (`TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Basic.lean`); `TauCeti.DeligneTorus.complexSplitting_real`, `complexSplitting_diagonal`, `complexSplitting_mu` (`TauCeti/Algebra/AlgebraicGroup/DeligneTorus/Splitting.lean`).
- Cross-roadmap citations resolved: 9 of 9 (table above). The mention of GaloisParametersForLAlgebraicRepresentations stands in prose outside the `*Needs:*` line, as a consumer; no supplier edge to a roadmap that is not on main.
- Fingerprints: 5 units recorded `editorial` (Layer 3 and its units 3.1, 3.2, 1.13, 3.3). Against main the only changed old line is the layer's Dependencies paragraph, which gains a sentence about §3.4; no statement, hypothesis or need of those units changes. `editorial` is right.
- Automatic checks: all passed. Dependency check: `depcheck: 66 roadmaps, 243 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on `Suggested.lean`: no error, no warning; the file declares nothing and is unchanged since `e3411f0`.
- Pull request text against the head: "The dictionary now cites the real Weil identities and Buzzard–Gee v3, and explains the comparison of the two algebraicity tests", "changes five fingerprints editorially" and the closing of the overlapping pull request all agree with the head; no change outside the two roadmap folders and the record file. `metadata.toml` has `core = true`.
- Overlap check: read LocalLanglandsCorrespondenceForG2, GanGrossPrasadUnitaryGroups, EndoscopicTransferAndUnitaryTraceComparison, TwistedAutomorphicDescents; nothing shared. AutomorphicFormsOnReductiveGroups §5.1 owns L-algebraicity of representations, §3.4 that of parameters, and §3.4 now points to it.
- Filed text: none found.

Source independence: 3 passages compared with 1 source (changed passages only), none shared; largest share among the changed passages buzzard-gee, 2 of 2 locators; contents not compared (no layer added, removed or reordered).

Research link: §3.4 is the involution of Buzzard–Gee (2014), Lemma 2.3.2, which enters their Conjecture 3.2.1 on Galois representations attached to L-algebraic automorphic representations as the image of complex conjugation; rests on the source as read (§§2.3, 3.2) and the README's §3.4.

Scope: mainstream mathematics — the added section is Definition 2.3.1 and Lemma 2.3.2 of Buzzard–Gee, *Automorphic Forms and Galois Representations* vol. 1, Cambridge University Press 2014, pp. 135–187, verified on the publisher's page; the pull request's author is a coauthor, and the statement is in that refereed volume.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
