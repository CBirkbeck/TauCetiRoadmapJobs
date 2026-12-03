# Review of TurningPointsAndUniformAiryExpansions (pull request #3471 at 304c654)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 37 lines changed since `873e640`; the four small corrections of the previous review are all repaired, the new sentences were recomputed or read against DLMF §2.4(v) and are true, and no statement of `Suggested.lean` changed. There is no small correction and no format note. Olver's, Wong's and Hall's books still could not be read legally, so their locators and the comparison of the arrangement with Olver's contents remain with the human reviewers.

## Questions for the author

- In 1.3 the README says Olver gives the suprema `μ₁ = μ₂ = 1`, approached at `−∞`. The values computed in the previous review (`0.999976` and `0.999988` on `[−30, 8]`) are consistent with that. Does Olver state the value `1` or only a bound? I could not read p. 397.

## Previous findings

The previous review had no finding; its four small corrections, at this head:

- C01 — repaired: "The pinned Tau Ceti has none of the Airy functions, the Liouville–Green theorem, the cubic normal form or Bleistein's method; the routes cite them through the roadmaps that own them" (README lines 815–818); confirmed at the pin.
- C02 — repaired: "the negative roots are unbounded below. Taking that root instead of `c` fails: `Ai(a₁) = 0` at `a₁ = −2.33811` between them, and `Bi/Ai = −1.81306…` at `x = −2`" (lines 187–189); recomputed.
- C03 — repaired: "for real `g`, the location of the zeros of the real solutions when `λ⁻¹ (exp(λ 𝒱(H)/u) − 1) < 1/2`" (Summary, line 19).
- C04 — repaired: 8.3, 8.4 and the docstring of `airyRayIntegral_uniform_expansion` now give Wong's (4.31)–(4.34) for the `Ai′` term and the expansion, and DLMF 2.4.17–2.4.20 for the normal form and the constant-amplitude term, with 2.4.21 as the substitution.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Check, negative control on `airyCrossing` (changed) | 60-digit Maclaurin series of `Ai`, `Bi` at `−2`, `a₁`, both roots, `−2.82`, `−2.83` | `Ai(−2) = 0.2274074282`, `Bi(−2) = −0.4123025880`, ratio `−1.8130568`; `Ai(−2.33810741) = −2·10⁻¹⁵`; `Ai = Bi = −0.3068183336` at `−2.8233287157561` | holds; `a₁` lies between the two roots | none |
| 1.1 `airyCrossing_spec` (cited by the changed Check) | same series at `c` | `Ai(c) = Bi(c) = 0.4464837697` at `c = −0.3660463280805`; `Bi/Ai = 1.0113` at `−2.82`, `0.9777` at `−2.83` | holds; the earlier wording "`< 1` immediately to its right" would have been false, the new one is not | none |
| 8.3 `airyRayIntegral_uniform_expansion`, citation (changed) | DLMF §2.4(v) at its text | 2.4.18 cubic normal form; 2.4.20 integral with amplitude `f(α, w)`; sentence after 2.4.20 replaces `f` by a constant; 2.4.21 is `w = z^{−1/3} v − a` | README and docstring agree with DLMF | none |
| 8.4 coalescing saddles, citation (changed) | same passage; `n = 1` truncation of 8.3 | `2πi (x^{−1/3} a₀ Ai − x^{−2/3} b₀ Ai′)`: the `a₀` term is the constant-amplitude one, the `b₀` term is not in DLMF | attribution correct | none |
| Scope bullet on Tau Ceti (changed) | search of the pinned Tau Ceti `2fd255d` for Airy, Liouville–Green, cubic normal form, Bleistein | no file under `TauCeti/Analysis/SpecialFunctions/`, `Analysis/ODE/` or `Analysis/Asymptotics/`; `Analysis/ODE/Wronskian.lean` present; the only "Liouville" hits are Diophantine | sentence true at the pin | none |

The rows for the untouched statements stand as in the previous review, of `873e640`.

- Source locators checked against the text: 5 DLMF equation numbers (2.4.17–2.4.21) and the sentence after 2.4.20, `dlmf24` lines 759–946; all agree.
- Library declarations opened at the pin: `TauCeti.wronskian_eq_of_hasDerivAt` and the three Mathlib declarations pinned by the file's `#check` lines, all elaborated.
- Cross-roadmap citations resolved: AsymptoticExpansions §§7.1–7.2, 7.3 on main (the changed scope bullet's neighbour); none found unresolved.
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings and no other message; the diff changes one docstring and no signature.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Pull request text: the description's counts, pins, supplier list and its paragraph on Tau Ceti work after the pin agree with the head; the changed scope bullet now says the same.

Overlap check: read SpecialFunctionsAiry, AsymptoticExpansions, SpecialFunctionsBessel (main and its open revision), SpecialFunctionsStruve, and the open AnalyticCombinatoricsSingularityAnalysis and FractionalCalculusAndMittagLeffler as in the previous review; one shared object, Volterra integral equations, owner AsymptoticExpansions §10.1, of which 3.1 here is the variant with integrable coefficients; nothing else shared, and the change adds none.

Source independence: changed passages only; 4 passages compared with 1 source (DLMF §2.4(v)), none shared beyond equation numbers; largest share Olver, about 41 of 60 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it. The diff adds, removes or reorders no layer.

Research link: Olver's turning-point theory with error bounds (Olver 1974/1997), the Chester–Friedman–Ursell method (1957) and Bleistein's expansion (1967); prerequisites of the large-order uniform expansions of Bessel and parabolic cylinder functions (DLMF §10.20, §12.10). Rests on the README's references and downstream consumers and on DLMF §§2.4(v), 2.8(iii).

## Not verifiable

- Every locator into Olver, *Asymptotics and Special Functions* (Chapters 6, 9, 11, 13): no legal copy.
- Every locator into Wong, *Asymptotic Approximations of Integrals*, Chapter VII, including (4.31)–(4.34) named in the changed passages: no legal copy.
- Hall, Theorem 15.8, pp. 320–321: paywalled.
- The printed page 48 of the NIST Handbook: the online DLMF carries no page numbers; the equation numbers were checked.

## Source issues

- none

## For the human reviewers

- Not tested: Olver's book carries about 41 of the README's 60 locators and could not be read, so neither the wording nor the arrangement was compared with it.
- Arrangement, from the README's own locators: Layers 1, 3, 4, 5 cite Olver Ch. 11 §§2, 3, 6, 7 in that order and Layers 6, 7 cite Ch. 13 §7, §§8–9; Layers 4–7 are mutually independent, so their order is not forced.
- Licence: the README credits lean-CKMA (the pull request author's project, Apache 2.0) for design ideas and says nothing there is formalized; that repository was not opened.
