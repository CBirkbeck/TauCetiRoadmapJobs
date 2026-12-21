# Review of CertifiedModularFunctionComputation (pull request #6929 at bc026de)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 44 lines changed since `b018e2a`. The change puts the source locators of §4.7 and of the two matching bibliography entries back and sharpens them; I read each new locator in the two arXiv texts at the cited versions and all hold. The three remarks of the previous review are repaired, no finding remains, there are no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

The previous report had no finding (R); its three non-blocking remarks are accounted for here.

- C01 — repaired: "arXiv:0712.0573v2, Appendix A.1, equations (A.1)–(A.5), printed pp. 41–42"; "Definition 1 (p. 3) and Appendix A Corollary 2 (p. 13)"; "Appendix B Theorem 8 (p. 13)". The "proposed source … unverified" sentences are gone.
- C02 — repaired: the fingerprint record's entry for this roadmap now says `editorial`, with the note that locators are restored and proof targets unchanged; §4.7 has the same hypotheses and conclusions as on `main`.
- N01 — repaired: no sentence of §4.7 or of "Sources and provenance" describes the state of a reading or instructs the implementer.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.7 Bessel branch, locator "Appendix A.1, equations (A.1)–(A.5), printed pp. 41–42" | Manschot–Moore v2, pages printed 40–42 | A.1 heading on p. 40; (A.1)–(A.5) all on the page printed 41; the remark declining a nontrivial-multiplier bound at `w=0` on p. 42 | holds | none |
| §4.7 Bessel branch, coefficient identity against (A.3) at `w=0` | `p_j=F_ν(n)`, `u_j=|n−Δ_ν|`, `t=m−Δ_μ` | exponent `(1−w)/2=1/2`, index `1−w=1`, argument `(4π/c)sqrt(t u)` on both sides | agrees | none |
| §4.7 zeta split, "Definition 1 (p. 3)" | Whalen v2, page printed 3 | definition of a normal multiplier system: finite image in `U(d)`, consistency condition, diagonal on translations; footer number 3 | holds | none |
| §4.7 zeta split, "Appendix A Corollary 2 (p. 13)", `Kl(1)=O(n)` at fixed polar frequency | Whalen v2, page printed 13 | Corollary 2: for fixed `m`, the value at `s=1` is `O(n)`; an `O`, so no explicit `Z₀,j` | holds; README's "supplies no explicit certified `Z₀,j`" is right | none |
| §4.7 zeta split, "Appendix B Theorem 8 (p. 13) gives locally uniform convergence for Re(w)≤0 and strict polar frequency 0>nh∈ℤ+μ_i" | Whalen v2, Theorem 8 | hypotheses read: normal representation of weight `w`, `Re(w) ≤ 0`, `0 > nh ∈ ℤ+μ_i`; conclusion: locally uniform convergence to a holomorphic function | holds, hypotheses as written | none |
| §4.7 linear Kloosterman bound, unitary multiplier | `c=1,2,6`: `φ(c)=1,1,2` | `|K(c,n)| ≤ φ(c) ≤ c`; same remark in Manschot–Moore after (A.5), p. 42 | agrees | none |

The rows for untouched statements stand as in the previous review, of `b018e2a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.7 | CertifiedFourierApproximation §§1.1–1.3 | yes, on `main` | yes: absolute upper bounds only | `*Needs:*` line untouched by the change |
| 4.7 | FiniteLinearConstraintCertificates (candidate inclusion, named in prose) | yes, on `main` | yes: a one-way inclusion | untouched by the change |

- Source locators checked against the text: 8 (Manschot–Moore A.1 heading, (A.1), (A.3), (A.4), (A.5), the bound discussion; Whalen Definition 1, Corollary 2, Theorem 8 with its hypotheses), all holding, printed page numbers read from the pages' own footers. `MM07 lines 1659–1750`; `Wha14 lines 100–113, 510–524`.
- Seeded sample: of the sampled targets only 4.7 falls in the changed passages; checked above.
- Library declarations: none touched by the change; `Suggested.lean` is identical to `main`'s.
- Cross-roadmap citations resolved: 2 (above); ModularDataClassificationCertificates cites §4.7 by its id, which stands.
- Record of the README on `main`: 4 layers, no heading or item removed, retitled or renumbered; against `main` the folder differs in 15 lines, all in three source sentences of §4.7 and two bibliography entries.
- Dependency check: `depcheck: 64 roadmaps, 230 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against df213dda2089`.
- Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else; 3 declarations, elaborated types as the README states them.
- Nothing changes outside this folder other than the pull request's other roadmap folder and its two fingerprint records. Fingerprint: one unit, 4.7, recorded `editorial`; read at `main` and at this head, the hypotheses and conclusions are the same. Pull request text: its sentences on this roadmap ("editorial restoration of its precise original-source locators and limitations"; the Manschot–Moore and Whalen locators; "1 editorial and 22 strengthened") agree with the head.

Overlap check: read PrincipalPartsOfVectorValuedModularForms, FiniteLinearConstraintCertificates, CertifiedFourierApproximation (on `main`) and the ownership paragraph on VertexOperatorAlgebrasAndTensorCategories; nothing shared in the changed passages. The other open pull request that changes this roadmap, the pin bump, merges cleanly with this head.

Source independence: 5 passages compared with 2 sources (changed passages only), none shared (the longest common run is the formula `0>nh∈ℤ+μ_i`, which the mathematics forces); arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: the README's sources: Hejhal's method as formulated by Berghaus–Monien–Radchenko (2022) for the collocation layers, with Magnusson–Raum (2022) as the algebraic alternative; the coefficient branches of §4.7 use the Rademacher expansions of Manschot–Moore (2007) and Whalen (2014). Rests on the README and on the two texts read.

Scope: mainstream mathematics — the change adds no section, target or source. Sources: Magnusson–Raum, Math. Comp. 92 (2023), 2861–2891 (journal page); Manschot–Moore, Commun. Number Theory Phys. 4 (2010), 103–159 (arXiv journal reference); Berghaus–Monien–Radchenko and Whalen read as arXiv preprints. No cited author is the pull request's author.

## Not verifiable

- none

Automatic checks set aside as false positives: the scan for process words flags "catalogue" twice in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem"); both are the ordinary mathematical word for a complete list, in text the change does not touch.

## Source issues

- none

## For the human reviewers

- none
