# Review of LanglandsParametersAndPacketsDictionary (pull request #6318 at 1d8a5d9)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both small corrections of the previous review are repaired: the route for (i) in §7.2 now locates its local steps in Shahidi's paper and says which computations the target itself proves, Shahidi is in the References, and the description names the two list lines added to the supplier folders. The new locators were read in Shahidi's text and are right, and the title and description agree with this head. One small correction, not blocking (a hypothesis of Shahidi's archimedean proposition that the route does not name); one point is left for the human reviewers.

## C01 — Shahidi's Proposition 3.2 is stated for a "fine" representation, a hypothesis the route in §7.2 does not name

In the route for (i) (§7.2, line 1117) the properties of the local integral at a place of S are located at "Shahidi, Propositions 3.1 and 3.2, pp. 332–333". Proposition 3.1 (nonarchimedean, any connected reductive group) gives them as written. Proposition 3.2 (archimedean) assumes the group quasi-split and the inducing representation fine (shahidi-certain-l-functions lines 1152, 1175–1179), and Theorems 4.1 and 5.1 carry the same assumption at every archimedean place. Both hold here: the unitary group in `2m` variables is quasi-split, and Shahidi notes after Theorem 4.1, p. 344, that a unitary local component of a cuspidal representation of a general linear group is fine (line 1538). So nothing stated is affected; an implementer reading Proposition 3.2 meets a hypothesis the route does not mention. The route would be complete with a clause such as "(at an archimedean place `μ_v`, being unitary, is fine in Shahidi's sense, p. 344)".

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: §7.2 now reads "Shahidi, *On certain L-functions*, Theorem 5.1 and its proof, pp. 351–352, stated there for split groups" and "Propositions 3.1 and 3.2, pp. 332–333", with the computations "proved as part of this target"; Shahidi is in the References.
- C02 — repaired: the description now says "nothing else in those folders changes except a reference entry for Mok … and a sentence added to the ReductiveGroups supplier contract"; both lines are what the head adds.

## Verified sound

| target | README claim | other side (computed, or source read) | verdict |
|---|---|---|---|
| §7.2 (i), nonvanishing (changed route) | coefficient is `L^S(s+1, μ, As)^{−1}` times local integrals, holomorphic in s and nonzero for some section; regularity at `Re(s) = 0` gives `L^S(1+it) ≠ 0` | zero of order k at `1+it` ⇒ `L^S(s+1)^{−1}` has a pole of order k at `it`; local product holomorphic, nonzero there ⇒ pole of the coefficient; contradiction. Shahidi p. 352: `∏_{v∈S} W_v(e)·∏_j L^S(1+a_js)^{−1}`, here one factor, `a = 1` | agrees |
| §7.2 (i), instance `m = 1`, μ trivial | both Asai functions nonzero on `Re(s) = 1` | `As⁺ = ζ_F^S`, `As⁻ = L^S(s, ω_{E/F})`: both nonzero on the line, pole at 1 for `As⁺` only; product `ζ_E^S`, simple pole | agrees |
| Shahidi, Theorem 5.1, pp. 351–352 | nonvanishing of `∏_j L^S(1 + a_j t i, π, r_j)`, by the holomorphy of the Eisenstein series on the imaginary axis; split groups | lines 1733–1789: statement on printed p. 351, proof to p. 352; §1.2 and §4 opening: G splits over ℚ | agrees |
| Shahidi, Theorem 4.1, p. 344 | Flicker refers to it for the continuation | line 1521–1533 (printed 344); Flicker p. 297 (lines 129–132): Theorem 4.1 for continuation and functional equation, Theorem 5.1 for no zero on `Re s = 1` | agrees |
| Shahidi, Propositions 3.1, 3.2, pp. 332–333 | local Whittaker integral entire in the parameter, nonzero for some section | lines 1144–1151 (p. 332, nonarchimedean: convergent, entire, nonzero for some f); 1175–1179 (p. 333, archimedean, π fine: entire) | agrees; see C01 |
| References entry | Amer. J. Math. 103 (1981), 297–355 | first page of the text: volume 103, issue 2, 297–355 | agrees |

The rows for untouched statements stand as in the previous review, of `cf3b7d7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | ModularityAndLanglandsExtensions §3.4 | on main | yes: symplectic and orthogonal type of a self-dual cuspidal representation | — |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | added here | yes: Asai factors, partial products, the factorization | — |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.2 | on main | yes: absolute convergence of partial Euler products beyond an eigenvalue bound | — |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | on main | yes: `q^{−1/2} < \|α_i\| < q^{1/2}` at unramified places of a unitary cusp form | — |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.4.2 | on main | yes: genericity of cuspidal π of `GL_n` and the Whittaker factorization | `GL_n` only, as used |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3 | on main | yes: simple pole of `L^S(s, π×π^∨)` at 1; no zeros on `Re(s) ≥ 1` | — |
| 7.2 | AutomorphicSpectralTheory §§1.2–1.15a | on main | yes: Eisenstein series in the convergence chamber through their continuation | — |
| 7.2 | AutomorphicSpectralTheory §2.4 | on main | yes: "On `i𝔞_P*` both families are regular", unitary discrete inducing data | — |
| 7.2 | AutomorphicSpectralTheory §2.5 | on main | yes: local–global factorization of the intertwining operators | the Asai value of the scalar is §7.2's own step, now said so |
| AL.4.1.3 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.1.2, AL.3.2.3, AL.3.3.8 | on main | yes: unramified Euler factor, convergence, Rankin–Selberg local factor, Satake bound | AL.3.2.3 and AL.3.3.8 added to the needs line since `cf3b7d7` |
| AL.4.1.3 | ReductiveGroupsPartII §RG2.5.2 | on main | yes, as in the previous review | — |
| 9D.10 | SchemeAndStackFoundations §§1.13–1.16 | on main | yes: group spaces, torsors and their classes, contracted products and twisting | — |
| 9D.10 | SchemeAndStackFoundations §2.3 | on main | yes: `connecting` and `exact_sequence`, `1 → A(C) → B(C) → Q(C) → H¹(A) → H¹(B) → H¹(Q)` exact as pointed sets | cited since `cf3b7d7`; the route's last step uses it |
| 9D.10 | ModularCurves §0.5 | on main | yes, as in the previous review | — |

- Source locators checked against the text: 5 in the changed passages (Shahidi, Theorems 4.1 and 5.1, Propositions 3.1 and 3.2, the journal pages; printed pages read from the running heads) and Flicker p. 297 again for what it refers to.
- Cross-roadmap citations resolved: 14 rows above, all on main or added by this pull request; AutomorphicSpectralTheory and ModularityAndLanglandsExtensions precede this roadmap in the merge order.
- Changes outside the folder since `cf3b7d7`: the needs line of the new §AL.4.1.3 (two more sections of the same roadmap), the needs line of the new §9D.10 and one sentence in the ReductiveGroups supplier contract for SchemeAndStackFoundations; no old line changed. Against main the pull request changes only the roadmap folder and the two supplier READMEs (22 and 69 added lines).
- Description checked against the head: the folder's three files; `Suggested.lean` declaring nothing with three headlines in its docstring; the two supplier additions and the two extra list lines; AutomorphicSpectralTheory §§1.2–1.15a, 2.4, 2.5 as in the needs line of §7.2; a §9D.10 in #3027 (there "Unitary groups of Hermitian spaces") and a §AL.4.2.5 on signed Asai factors in #4856, both read at their heads. Nothing contradicted, nothing a reader must know left out.
- Lean: `Suggested.lean` unchanged, declares nothing, elaborates with no error and no warning; no statement for the one-tactic probe or the signature comparison.
- Dependency check: `depcheck: 28 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: run again at this head, all passed.
- Seeded sample: none of its targets (§§0.1–6.2) lies in the changed passages; they stand as read in the earlier reviews.

Overlap check: read LocalLanglandsCorrespondenceForG2, EndoscopicTransferAndUnitaryTraceComparison, GanGrossPrasadUnitaryGroups (scopes as read in the review of `cf3b7d7`; the change adds locators and a reference, no object); nothing shared.

Source independence: changed passages only; 3 passages compared with 2 sources (the two changed sentences of the route of §7.2 and the References entry, with Shahidi pp. 332–333, 344, 351–352 and Flicker p. 297), none shared; largest share kaletha-rigid, about 35 of 114 page locators, as counted in the previous review; contents compared with kaletha-rigid there: independent; no layer added, removed or reordered.

Research link: the vocabulary is that of Kaletha's rigid inner forms (2016) and rigid inner forms vs isocrystals (2018), Kottwitz's B(G) (2014), and the endoscopic classifications of Arthur (2013) and Mok (2015); the README names Hansen–Kaletha–Weinstein (2022), Lust–Stevens (2020) and Jiang–Zhang (2020) as the results later roadmaps would state with it. Rests on the README and the sources read.

## Not verifiable

- Borel, *Automorphic L-functions*, and Arthur's monograph §1.4: as in the previous review; no changed passage rests on them.
- Shahidi's text is an OCR of a scan: the displayed formula of Theorem 4.1 is not legible in it; the statement was read from the surrounding text and from Flicker's description of it.

## Source issues

- none

## For the human reviewers

- ReductiveGroups §9D.10 (added here) states over any field what EndoscopicTransferAndUnitaryTraceComparison §1.6 on main states in characteristic 0 (classes in `H¹(F, G_ad)`, the quasi-split inner form); this README's Scope section calls §1.6 a special case.
