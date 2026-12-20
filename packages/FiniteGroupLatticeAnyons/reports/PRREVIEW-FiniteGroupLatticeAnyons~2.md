# Review of FiniteGroupLatticeAnyons (pull request #6729 at b21bf6d)

**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The one finding of the previous review is repaired: section 3.1 now takes τ as the element `|G|⁻¹Σ_h F^(h,1)` of the ribbon algebra, and the integral identity it states follows from Kitaev's (25). The three small corrections and the format note are repaired too, and the repairs introduce nothing new; there are no small corrections and no format notes. One point about the sources is left for the human reviewers.

## Previous findings

- R01 — repaired: 3.1 reads "the dual element τ=|G|⁻¹Σ_hF^(h,1) of the ribbon algebra (as a functional on the local algebra, τ(D_(h,g))=|G|⁻¹δ_(g,1)), their integral identities, including F^(h,g)τ=τF^(h,g)=δ_(g,1)τ".
- C01 — repaired: both theorems are proved (`simp`) and their docstrings and the module docstring call them convention checks for 4.2; the Check of 4.2 names them as its general form.
- C02 — repaired: the module docstring names the headlines of 1.1, 3.1, 3.2 and 4.2 and the missing carriers of each; the scope paragraph says the same.
- C03 — repaired: 4.2 cites `TauCeti.BraidGroup`, `TauCeti.BraidWordGroup` and `TauCeti.BraidWordGroup.toBraidMulEquiv` (all at the pin); 2.1 and 3.2 no longer list matrix coefficients under Mathlib, and 3.2 needs §2.1.
- N01 — repaired: namespace `TauCetiRoadmap.FiniteGroupLatticeAnyons`; every declaration has a docstring; the Check of 4.2 names all five declarations.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.1 τ as an element, integral identity | general G from (25); G = C₂ | `F^(h,g)·Σ_k F^(k,1) = δ_(g,1)Σ_k F^(hk,1)`, so both products are `δ_(g,1)τ`; `τ² = τ`; C₂: `F^(1,s)τ = 0`, `F^(s,1)τ = τ` | agrees with [K] (47)–(48), coefficients `N⁻¹δ_(1,g)`, `e_(h,g) = δ_(g,1)` | none |
| 4.1 `R_K⁻¹R_K = 1` by substitution | general G | `(Σ_h B_h⊗A_(h⁻¹))(Σ_k B_k⊗A_k) = Σ_h B_h⊗A_(h⁻¹)A_h = Σ_h B_h⊗1 = 1` | agrees; [K] footnote 19 offers exactly this substitution | none |
| 4.2 `magneticBraid`, product check | (a,b); S₃ with a=(01), b=(02) | `(aba⁻¹,a)`, product `ab`; S₃: `((12),(01))` by `decide` on the built module | agrees with [K] (58) | none |
| 4.2 `magneticBraid_yangBaxter` | (a,b,c) by hand | both sides `(abcb⁻¹a⁻¹, aba⁻¹, a)` | agrees; proof uses `propext` only | none |
| 4.2 *Needs:* braid group | pin | `TauCeti.BraidGroup n := ArtinGroup (CoxeterMatrix.A (n − 1))`; `toBraidMulEquiv : BraidWordGroup n ≃* BraidGroup n` | exists as cited | none |

The rows for untouched statements stand as in the previous review, of `d9e233c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | HopfBraidingAndDoubles §§0.1–0.2, 3.1–3.2 | yes (main) | yes | only the Mathlib part of the line changed |
| 4.1 | HopfBraidingAndDoubles §§1.1–1.2, 3.1–3.2 | yes (main) | yes | citation unchanged; the added sentence rests on [K] (39) |
| 4.2 | QuantumFoundations §2.1 | yes (main) | yes | effects, POVMs and outcome laws |

- Source locators checked against the text: [K] (25), (39)–(40) with footnote 19, (47)–(48), (58) (K lines 751, 852–854, 878, 895–897, 1047).
- Library declarations opened at the pin: `TauCeti.BraidGroup` (`TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean`), `TauCeti.BraidWordGroup`, `TauCeti.BraidWordGroup.toBraidMulEquiv` (`TauCeti/KnotTheory/BraidWord/Group.lean`).
- Cross-roadmap citations resolved: 3 in changed sections, all on main.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no warning and no `sorry` (both checks are proved); no `set_option`; `#check` of the theorems shows no lost binder. Nothing changes outside the folder.
- The pull request's title and description agree with this head (the two proved checks, the unstated headlines, `propext` only).

Overlap check: read TopologicalQuantumOrderAndSpectralStability, TopologicalQuantumComputationAndBraidUniversality, HopfBraidingAndDoubles; the two open roadmaps name this one as owner of the lattice model and consume it; the abstract double, its centre equivalence and R-matrix dictionary are owned by HopfBraidingAndDoubles and cited here; nothing has two owners.

Source independence: changed passages only: 3 passages compared with 1 source ([K]), none shared; largest share K, 10 of 10 Source lines; the diff adds, removes and reorders no layer, so the contents were not compared again (independent in the previous review).

Research link: The targets are the constructions of Kitaev's quantum double model (Kitaev 1997), read at the README's Source lines; the open roadmap TopologicalQuantumOrderAndSpectralStability uses its toric-code case for a stability theorem, per that roadmap's README.

Scope: mainstream mathematics — mathematical physics with theorems on finite-dimensional operators; headline source Kitaev, Annals of Physics 303 (2003) 2–30 (journal reference read on the arXiv record of quant-ph/9707021); centre and double notions in EGNO, AMS 2015 (as the README cites it); no cited author matches the pull request's author; built on Tau Ceti's local spin algebras and Mathlib's centre.

## Not verifiable

- [K2] Appendix E and [EGNO] §§7.14, 8.5, 8.27.13: not opened in this round; no changed passage cites them.

## Source issues

- **Misprint** in K at §5.1, the sentence after (23), p. 15: the source says the centralizer element is `q_v (q_(gvg⁻¹))⁻¹ g`; it should be `(q_(gvg⁻¹))⁻¹ g q_v` (for S₃, u=(12), v=(13), g=(12) the printed word is (13), outside the centralizer); affects nothing.
- **Gap** in K at (40), footnote 19, p. 20: the source says its geometric argument for `R̄R=1` is not rigorous and offers direct substitution of (39); it should be read as the direct computation; affects the proof.

## For the human reviewers

- Sources: every layer cites one source, [K] (arXiv quant-ph/9707021, Annals of Physics 303); its §5.1 describes itself as general arguments with details to verify. The README cites no second refereed treatment of the ribbon and sector theorems.
