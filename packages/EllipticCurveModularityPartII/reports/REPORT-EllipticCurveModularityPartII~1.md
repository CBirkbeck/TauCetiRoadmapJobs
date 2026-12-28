Triage (claude) of REPORT-EllipticCurveModularityPartII~1 at ece7efb
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/EllipticCurveModularityPartII/README.md` at `ece7efb` defines, in §1.8, F_K(N) = (μ(N)/6 + 1)^(2g⁺(N)), G_K(N) = (μ(lcm(N,4))/6 + 1)² and H_K = max(F_K, G_K), with no square root, and cites "[BS], §2, p. 360, definitions of F, G and H" for them. So it asserts that the functions F, G, H of Bennett–Siksek are the ones without square roots. The same attribution is repeated in three more places of the same file:

- Summary, second-theorem paragraph: "at level 11, H♯ is 13 + 4√3, where Bennett and Siksek's statement has 169";
- §5.6, citation of `deletion_level_full_two_realization`: BS Theorem 4 is "stated there with the majorant H_K of §1.8";
- §5.6, Checks, third bullet: "ℓ>H_K(11)=169, the threshold of the source statement".

The anchor is present verbatim on main, so the report is not stale.

**What the source says (checked myself, both versions).**

- Published version, the manifest's `BS2020` (Annals of Mathematics 191 (2020)); the file I fetched has the sha256 recorded in `packages/EllipticCurveModularityPartII/sources.toml`. On printed p. 360 the text layer gives "( μ(n) 6 + 1 )^{2g₀⁺(n)}" with a blank where a glyph is lost, which is how the square root can be missed. I inflated the page's content stream and read the drawing operators of the display after "Define". In F: after the large opening parenthesis comes one glyph of the font Yhcmex (the extension font of the `yhmath` package, which supplies large radicals), then a horizontal rule of width 23.997 at height 567.861, then the numerator μ(n) at height 555.669, then a second rule of width 21.606 at height 551.017, then the denominator 6, then "+ 1" starting at x ≈ 235.1, to the right of the end of the upper rule (208.681 + 23.997 = 232.678). A plain fraction has one rule; here there are two, the upper one lying above the numerator and spanning the whole fraction: it is the bar of a radical, and "+ 1" is outside it. G has the same structure (Yhcmex glyph, upper rule of width 59.755 over μ(lcm(n,4)), fraction rule of width 57.364, "+ 1" after). So the published p. 360 reads F(n) = (√(μ(n)/6) + 1)^(2g₀⁺(n)), G(n) = (√(μ(lcm(n,4))/6) + 1)², H(n) = max(F(n), G(n)).
- arXiv:1709.01022v1: I read the TeX source. It has `\sqrt{\frac{\mu(n)}{6}} +1` inside the bracket raised to `2 g_0^+(n)` for F, and `\sqrt{\frac{\mu(\lcm(n,4))}{6}}+1` squared for G. The text layer of the arXiv PDF also shows the radical sign.

Both versions agree with each other and with the roadmap's own F♯, G♯, H♯ (§§1.5–1.7, Kraus's equations (7)–(9)). Bennett–Siksek introduce Theorem 4 as Kraus's Théorème 4, with ℓ > H(M₀) for this H.

**Consequence at level 11 (recomputed).** μ(11) = 12, g⁺(11) = 1, μ(44) = 72, so the source's F(11) = (√2 + 1)² = 3 + 2√2 and G(11) = H(11) = (√12 + 1)² = 13 + 4√3 ≈ 19.93. The value 169 = (12 + 1)² is the roadmap's G_K(11), not a value in the source. The two sentences that attribute 169 to Bennett–Siksek's statement are therefore false.

**Scope.** The error is one of attribution only. The definitions of F♯, G♯, H♯, the inequalities of §1.8 (F♯ ≤ F_K etc. for N > 0, which are true), the numerical checks, and the statements of §§3.4 and 5.6 are unaffected. `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean` does not mention the majorants or 169; its docstring of `deletion_level_full_two_realization` cites Bennett–Siksek Theorem 4 without the false claim, so no pin changes. The remaining difference between §5.6 and the source's Theorem 4 is real and stays: the source assumes irreducibility of E[ℓ] (through the notation of its Theorem 3), which §5.6 derives.

**Taken from the reporter.** Nothing beyond the pointer to p. 360 and to the arXiv version; every reading above is my own. I did not read the linked library pull request; the verdict does not depend on it.

## Correction

All in `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`; no item is deleted, no target or pin changes.

1. **Layer 1, §1.8 (Sharp thresholds and numerical majorants), citation.** The statement stays. The citation should say: Kraus, equations (7)–(9), pp. 1143–1144, and [BS], §2, p. 360, definitions of F, G and H, both for F♯, G♯ and H♯; F_K, G_K and H_K are this roadmap's own numerical majorants, obtained by dropping the square roots, and have no source locator.

2. **Layer 5, §5.6, citation of `deletion_level_full_two_realization`.** Replace "stated there with the majorant H_K of §1.8 and with irreducibility of E[ℓ] assumed" by: stated there with the same threshold H♯ and with irreducibility of E[ℓ] assumed. The only strengthening over the source statement is then the removal of the irreducibility hypothesis (by §5.4).

3. **Layer 5, §5.6, Checks, third bullet.** The first sentence stays. The second should no longer call 169 the threshold of the source statement: ℓ = 23 satisfies ℓ > H♯(11) ≈ 19.93, which is also the source's threshold, but not ℓ > H_K(11) = 169, the threshold of the majorant of §1.8; so a statement under the majorant would lose the primes 23 ≤ ℓ < 169 at this level.

4. **Summary, second-theorem paragraph, last sentence.** Replace "These are Kraus's thresholds: at level 11, H♯ is 13 + 4√3, where Bennett and Siksek's statement has 169" by: these are Kraus's thresholds, which Bennett and Siksek restate; at level 11, H♯ is 13 + 4√3, where the majorant without square roots (§1.8) is 169.

The sentence in the scope section ("The sharp square-root thresholds ... differ from the numerical majorants without square roots") attributes nothing to the source and needs no change.
