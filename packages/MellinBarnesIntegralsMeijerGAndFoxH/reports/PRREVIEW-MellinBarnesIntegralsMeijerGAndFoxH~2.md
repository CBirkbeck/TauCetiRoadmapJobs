# Review of MellinBarnesIntegralsMeijerGAndFoxH (pull request #5882 at 8ce675e)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. The negative control of the residue formula (3.2) now prints the value the described variant has, and the Downstream consumers section now says that 4.1 covers real argument only and lists the sector version under Beyond. Every changed number was recomputed and agrees, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction and one format note, neither blocking. The printed books remain unreadable, and the claims about the two prior formalizations are left to the human reviewers.

## C01 — The two bullets of "Prior formalization" now read as if they disagreed about Barnes's second lemma

The lean-SFIT bullet (README lines 725–726) says that Barnes's second lemma is "proved from lean-DLMF's contour evaluation without `sorry`", where "without `sorry`" is defined as `#print axioms` listing no `sorryAx`. The lean-DLMF bullet, which this change leaves as it was (README lines 744–745), still says of "Barnes's second lemma on a line and on the contour" that its "files or closures contain `sorry`". A proof that depends on a declaration whose axiom closure contains `sorryAx` cannot itself be free of it, so a reader cannot tell which sentence to believe. Both can be true only if the `sorry` in those lean-DLMF files sits in declarations other than the contour evaluation that lean-SFIT uses. I could not read either repository.

Smallest change: in the lean-DLMF bullet, say which it is, for example that the files under `DLMF/Gamma/Integrals/` contain sorried declarations but that the contour evaluation of the second lemma itself depends on none of them.

## N01 — The route of 1.3 says "non-zero when …, and it is never zero" in one sentence

In the route of 1.3 (README lines 178–182) the repaired sentence keeps the old case distinction ("non-zero when the family of left poles of `b` has imaginary part other than `η`") and then adds that the quantity is never zero. The second clause makes the first redundant; the sentence would read more easily as: `Im b + βη` is fixed and non-zero, since if it vanished every pole of that family would have imaginary part `η`, which the hypothesis excludes.

## Previous findings

- R01 — repaired: "with argument `e^w` in place of `(−1)^{p−m−n} e^w`, and nothing else changed, the first value becomes `0.78211 − 0.99258i`"; recomputed `0.782110883 − 0.992576241i`.
- R02 — repaired: "4.1 and its route supply them for real argument `x → 0⁺` … Meinardus' theorem also needs the expansion for complex `τ → 0` uniformly in a sector … so that input is not supplied here"; Beyond has the matching bullet.
- C01 (earlier) — repaired: the route of 1.3 now says that `Im b + βη = 0` is excluded by the hypothesis (see N01 for the wording).
- C02 (earlier) — repaired: the control is `f(x) = max(1 − x, 0)`, which is continuous; values recomputed below.
- C03 (earlier) — repaired: Scope says of §7.2 "stated there, not restated here, and no section here uses them", and the description lists it as a boundary, not a supplier.
- N01, N02 (earlier) — repaired: the Layer 2 comment of `Suggested.lean` no longer names Barnes's second lemma; the `#check` lines stand under the module docstring without a section comment.
- First question (earlier) — settled by the new locator: 4.1 now cites §12.2.2.1, (12.110)–(12.114) for the `ζ(s) F(s)` representation, which matches the equation numbers (2.110)–(2.114) of §2.2.1 in the 1995 text; that text ends §2.2 at (2.160), so a later subsection 12.2.2.6 beginning at (12.161) is consistent with it.

## Verified sound

Adversarial table (values recomputed in double precision with an independent Lanczos `Γ`; trapezoid rule on lines, step `0.01`):

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 3.2 residue formula, negative control | `G^{2,1}_{2,3}` of 1.1 at `w = log 0.7 + 0.3i`; `ζ = −e^w` and `ζ = +e^w` | correct sign `0.036856179179188 − 0.152852095025974i`; line `c = 0.05`: `0.036856179179185 − 0.152852095025974i`; wrong sign `0.782110883 − 0.992576241i` | true; control as printed | none |
| 3.5 Barnes's second lemma, reworded control | `a = 0.7, b = 0.4, c = 0.9+0.2i, d = 0.6`, line `−0.2`; `e` and `e + 0.3` | balanced: `2.33868151021583 − 0.77387171920742i` both sides; `e + 0.3`: integral `1.834067 − 0.660461i`, formula with `Γ(e−a)Γ(e−b)Γ(e−c)`: `1.492761 − 0.611270i` | true; control as printed | none |
| 4.1 Euler–Maclaurin form, tent control | `f = max(1 − x, 0)`, `x = 1/10, 1/40`; transform by hand | sum `4.5`, `19.5` = `(M−1)/2`; `x⁻¹∫f − f₀/2 = (M−1)/2`; `A₀ζ(−1)x = x/12`; error `−0.0083333`, `−0.0020833`; `∫₀¹(1−x)x^{s−1} = 1/(s(s+1))` | control true; fails only the decay hypothesis | none |
| 1.3 Rule 2, repaired route | pole `s = −(b+k)/β` with `Im b + βη = 0` | `Im s = −Im b/β = η`; `Re s = −(Re b + k)/β → −∞`, so infinitely many with `Re s ≤ σ` | route true | N01 (wording) |
| Downstream sentence on Meinardus | `log ∏ (1 − e^{−nx})^{−aₙ}` | `Σₙ Σ_k (aₙ/k) e^{−knx}`, transform `Γ(s) D(s) ζ(s+1)`; `Γ` decays like `e^{−π|τ|/2}`, `π/2 > θ₀`; Mathlib `mellinInv` takes `x : ℝ` | true | none |
| Scope sentence on §7.2 | `ₚF_q` integral after `s ↦ −s` | kernel has `m = 1`, `n = p`: `G^{1,p}_{p,q+1}`; no `*Needs:*` line cites §7.2 | true | none |

The rows for the untouched statements stand as in the previous review, of `2b0df0f`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | ZerosOfLFunctions §1.2 | yes, main | yes | Stirling on the sector |
| 3.5 | SpecialFunctionsHypergeometric §4.2 | yes, main | yes | unit argument (Gauss's sum) |
| 3.5 | SpecialFunctionsHypergeometric §6.3 | yes, main | yes | Mellin–Barnes integrals |
| 4.1 | AsymptoticExpansions §8.2 | yes, main | yes | real `x → 0+`, as the new Beyond bullet says |
| 4.1 | AsymptoticExpansions §8.3 | yes, main | yes | continued Mellin transforms |

- Source locators checked against the text: 1 (Bertrand–Bertrand–Ovarlez §2.2.1, (2.110)–(2.114) of the 1995 HAL text, lines 846–880, for the new locator §12.2.2.1, (12.110)–(12.114)); the printed page 12-11 was not readable.
- Library declarations opened at the pins: Mathlib `mellinInv` (`Mathlib/Analysis/MellinTransform.lean`, argument `x : ℝ`).
- Cross-roadmap citations resolved: 5 `*Needs:*` citations (table) and 6 in changed prose (PartitionFunctionAsymptotics, Meinardus under its Beyond; SpecialFunctionsGeneralizedHypergeometric §7.2; SpecialFunctionsAppell, Downstream; AsymptoticExpansions §8.2; MellinTransformOnWeightedSpaces §§3.2, 6.1, 8.2 at its open head).
- Automatic checks: all passed at this head; no file outside the folder differs from the base.
- Dependency check: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/MellinBarnesIntegralsMeijerGAndFoxH/Suggested.lean` gives 16 `declaration uses sorry` warnings and no other; the change to the file moves the `#check` lines and edits one comment, and changes no statement.
- Pull request text: title and description read against this head; the supplier list, the boundary paragraph on §7.2, the consumer paragraph and the counts (16 headlines, 16 `sorry`) agree with it.

Overlap check: read MellinTransformOnWeightedSpaces, SpecialFunctionsGeneralizedHypergeometric, SpecialFunctionsGamma, SpecialFunctionsHypergeometric and KontorovichLebedevTransform (open, new since the previous review; it names neither the Meijer nor the Fox function); nothing shared. Owners as in the previous review: Müntz's formula MellinTransformOnWeightedSpaces §6.1, the `ₚF_q` Mellin–Barnes integrals SpecialFunctionsGeneralizedHypergeometric §7.2, the line shift AsymptoticExpansions §8.2, Barnes's second lemma here.

Source independence: changed passages only; 2 passages compared with 1 source (the 1995 HAL text of Bertrand–Bertrand–Ovarlez), none shared; largest share Paris–Kaminski, about 22 of about 57 locators, text and table of contents not readable; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: the Meijer `G` and Fox `H` functions are the kernels of the transform theory of Yakubovich–Luchko (1994) and the objects of the Mellin–Barnes asymptotics of Paris–Kaminski (2001); the harmonic-sum expansion, for real argument, is part of the input PartitionFunctionAsymptotics names for Meinardus' theorem. Rests on the README's references and consumers.

## Not verifiable

- Bertrand–Bertrand–Ovarlez in Poularikas, 3rd ed.: the page 12-11 of the new locator and §12.2.2.6, (12.161)–(12.165), pp. 12-16–12-17; only the 1995 text on HAL was readable, which has (2.110)–(2.114) and stops before (2.161).
- Paris–Kaminski, Prudnikov–Brychkov–Marichev, Yakubovich–Luchko, Brychkov–Marichev–Savischenko: every locator, and the misprint noted in 3.5 (Paris–Kaminski p. 104), as in the previous review; no legal copy found.
- The changed claims about lean-SFIT at `33d8c89` (Barnes's first and second lemmas and the `Dirichlet.lean` declarations free of `sorryAx`): the repositories were not available to read.

## Source issues

- none

## For the human reviewers

- Not tested: Paris–Kaminski (largest share, about 22 of 57 locators) and the other four printed sources could not be read; wording and arrangement were compared only with DLMF and the 1995 HAL text of the Poularikas chapter.
- Licence: the README's "Prior formalization" names lean-SFIT (`33d8c89`) and lean-DLMF (`6f46232b`) as holding the same definitions and, since this change, Barnes's second lemma without `sorry`; I read neither repository, so whether `Suggested.lean` is adapted from them, and their licence, is open.
- Scope: three of the five printed sources are tables or handbooks (Prudnikov–Brychkov–Marichev, Brychkov–Marichev–Savischenko, Poularikas); the theorems' proofs rest on Paris–Kaminski and on the supplier roadmaps.
