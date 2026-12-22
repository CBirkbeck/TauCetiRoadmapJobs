# Review of ReductiveGroupsPartII (pull request #7669 at 0be2277)
**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `5f649e2`, and a reading of the title and description against this head. The three small corrections of the previous review are repaired as asked, and the repairs introduce nothing wrong: the added needs exist in ReductiveGroups and state what RG2.5.3 uses, the added library names are at the pin, and the corrected field agrees with Buzzard–Gee. There is no finding, so the verdict is accepted. One small correction (the fingerprint record the description itself announces is not in the pull request) and one format note remain, neither blocking; nothing is left for a human to decide.

## C01 — The three fingerprint changes are still unclassified, and the description attributes them to the wrong edit

The description says that a record file classifying Layer RG2.5, RG2.5.1 and RG2.5.2 as `editorial` "is needed before merge"; the pull request has none, so the three transitions are unclassified and the fingerprint check will hold the merge. I compared the three units at the merge base and at this head: the layer's opening narrows one exclusion of scope and its Dependencies paragraph gains the needs of the new section RG2.5.3; no hypothesis or conclusion of RG2.5.1 or RG2.5.2 changes, so `editorial` is the right kind for all three. The repair is the record file, written with `tauceti-roadmap fingerprints --pr 7669 --kinds FILE`.

The same paragraph says "These two edits change the fingerprints of three existing units", meaning the two rewordings of the z-extension exclusion. One of those is in Scope and ownership, which lies outside the layer. The edits inside Layer RG2.5 are the layer's opening and its Dependencies paragraph, and the latter also re-fingerprints the layer's sections. "The edits to the opening and the Dependencies paragraph of Layer RG2.5 change the fingerprints of …" would be accurate.

## N01 — The Check labels of RG2.5.3 are in code font, so they read as Lean declarations

Labels such as `twistingElement_gl_n`, `canonicalExtension_pgl_3` and `cGroup_pgl_2` are declared nowhere. Italics, which the layer already uses for *finiteLGroup_F2* and *transpose_antiHom*, would mark them as names of Checks. (Carried from the previous review; unchanged at this head.)

## Questions for the author

- [Springer] 2.15 is cited as "(a), p. 11" and "(b) and (e), pp. 10–11" in RG2.5.3, while *dual-isogenies-and-products* puts (b), (e) and (f) on p. 11. If (a) is on p. 11, then (b) and (e), which follow it, cannot begin on p. 10. Which page is right? What stopped me: no legal copy of the article was found. (Carried; the text is unchanged.)

## Previous findings

The previous review raised no finding; its three small corrections are accounted for here.

- C01 — repaired: both exclusions now read "for an arbitrary z-extension … the dual embedding `Ĝ ↪ Ĝ̃` as a morphism of `ℤ`-group schemes (RG2.5.3 constructs it for the canonical `G_m`-extension)".
- C02 — repaired: the *Needs:* line of *twisting-element* names "ReductiveGroups §§3.3, 4.2, 6.1 and 7.2"; the Dependencies paragraph names §§3.3, 4.2, 6.1, 9D.1 and 9D.5 and the six declarations on `2ρ` and `2ρ^∨`.
- C03 — repaired: "([Buzzard–Gee], Proposition 5.3.3 and its proof, pp. 32–33, over `ℚ̄`".
- N01 — not repaired: written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| *twisting-element* (3), whose *Needs:* line changed | `GL_2`, `SL_2` | `GL_2`: `G_der = SL_2`, `G/G_der = G_m` by `det`; characters orthogonal to `(1,−1)` are `c(1,1) = det^c`. `SL_2`: only `0` | holds; route uses §3.3 (quotient) and §6.1 (`G_der`) | none |
| Scope clause: RG2.5.3 constructs `Ĝ ↪ Ĝ̃` for the canonical extension | `PGL_2` | canonical extension `GL_2 → PGL_2`; `Ĝ = SL_2`, `Ĝ̃ = (SL_2 × G_m)/μ_2 = GL_2` by `(g,z) ↦ zg`; `d = det`, kernel `SL_2` | holds, by *dual-of-canonical-extension* (3)–(4) | none |
| Scope clause: arbitrary z-extensions stay excluded | `GL_2 → PGL_2` as a z-extension; a z-extension with kernel a norm torus | the first is the canonical one, so covered; the second has induced-torus kernel not `G_m`, so no part of RG2.5.3 applies | the narrowed exclusion is consistent with RG2.1 and RG2.5.3 | none |
| Field of Buzzard–Gee Proposition 5.3.3 | the paper's §2 | README `ℚ̄` / source: L-groups taken over the algebraic closure of `ℚ` (`BuzzardGee` lines 162, 169), no other field at line 1573 | agrees | none |

The rows of the previous review for the untouched statements of RG2.5.3 stand as in that review, of `5f649e2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.5.3 (*twisting-element*) | ReductiveGroups §3.3 | yes, on `main` | yes: quotients `G/H` by normal closed subgroups | added by the repair |
| RG2.5.3 (*twisting-element*) | ReductiveGroups §4.2 | yes | yes: diagonalizable groups and groups of multiplicative type, characters with Galois action | |
| RG2.5.3 (*twisting-element*) | ReductiveGroups §6.1 | yes | yes: the derived group `G_der`, the centre, central isogenies | added by the repair |
| RG2.5.3 (*twisting-element*) | ReductiveGroups §7.2 | yes | yes: root datum and Weyl group, absolute root datum | |
| Layer RG2.5 Dependencies | ReductiveGroups §§3.3, 4.2, 6.1 | yes | yes, as above | added by the repair |
| Layer RG2.5 Dependencies | ReductiveGroups §9D.1 | yes | yes: `M ↦ D_S(M)` fully faithful over a connected base | added by the repair |
| Layer RG2.5 Dependencies | ReductiveGroups §9D.5 | yes | yes: central isogenies, simply connected and adjoint forms | added by the repair |

- Source locators: 1 read again in the text (Buzzard–Gee, §2 and Proposition 5.3.3, for the field). No target of the seeded sample falls in the changed passages.
- Library declarations opened at the pin (names and files): `TauCeti.twoWeylVector`, `TauCeti.coroot'_twoWeylVector`, `TauCeti.smul_twoWeylVector_sub_twoWeylVector`, `TauCeti.smul_two_smul_sub_twoWeylVector_of_forall_coroot'_eq_one` in `TauCeti/LinearAlgebra/RootSystem/Weyl/Vector.lean`; `RootPairing.twoWeylCocharacter`, `RootPairing.charPoints_comp_cocharPoints_twoWeylCocharacter` in `TauCeti/Algebra/AlgebraicGroup/SplitTorus/RootDatum/TwoWeylCocharacter.lean` (namespace `RootPairing`, as the README writes them). Each is cited in the body of RG2.5.3.
- Cross-roadmap citations resolved: 7, all on `main`. No id the README cites is dropped by an open pull request.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 83 roadmaps, 327 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`. Citation-sign check: `signs: 0 problem(s)`.
- Elaboration: `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean`, untouched by the change, gives 11 `sorry` warnings and no error. Nothing outside the folder changes; no layer or item is removed or renumbered.
- Fingerprints: 3 transitions (Layer RG2.5, RG2.5.1, RG2.5.2), all unclassified, no record file; read at the merge base and at the head, all three editorial (C01).
- Title and description read against the head: the title names the one added heading; the description's account of the section, its Checks, the bookkeeping and the repaired exclusions agrees with the diff against `main` (one heading added, no Lean declaration touched); pull requests #7667 and #7668 are closed and #7670 is open, as it says. One inaccuracy, in C01.
- Filed text: none found.

Overlap check: read ReductiveGroupsPartIII, AdelicAlgebraicGroups, HeckeStacksAndLocalShtukasPartII and ReductiveGroups; nothing shared by the changed passages (the C-group elsewhere is only SmoothRepresentationsOfLocalGroups SR.4.2, the special case RG2.5.3 names).

Source independence: changed passages only; 3 changed passages compared with 1 source ([Buzzard–Gee]), none shared; no layer added, removed or reordered, so contents not compared again.

Research link: RG2.5.3 states the twisting elements, canonical extension and C-group of Buzzard–Gee (2014), §§5.2–5.3, in which they formulate their conjecture attaching Galois representations to C-algebraic automorphic representations. SmoothRepresentationsOfLocalGroups SR.4.2 uses the same quotient for the canonical Satake isomorphism. This rests on the README and on Buzzard–Gee, which I read.

Scope: mainstream mathematics — the added notions and results are Buzzard–Gee, LMS Lecture Note Series 414 (CUP, 2014), 135–187, venue as the README gives it (the arXiv record has no journal reference; the publisher's page was not reached); the authors are not the pull request's author; field: algebraic groups and the Langlands programme.

## Not verifiable

- [Springer] 2.15 (a), and (b) and (e): no legal copy; untouched by this change.
- The published venue of Buzzard–Gee: taken from the README; the publisher's page was not read.
- The description's statement that every definition needed for `GL_n` is on `main` concerns other roadmaps and was not checked.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
