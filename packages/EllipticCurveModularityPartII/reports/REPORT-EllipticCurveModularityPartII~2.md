Triage (claude) of REPORT-EllipticCurveModularityPartII~2 at ece7efb
Verdict: confirmed

## Evidence

What the roadmap asserts (`TauCetiRoadmap/EllipticCurveModularityPartII/README.md` at `ece7efb`; the passages are unchanged from the commit the reporter read):

- §5.6 (`deletion_level_full_two_realization`), locator: Bennett–Siksek, §2, Theorem 4, p. 360, is "stated there with the majorant H_K of §1.8"; third check of §5.6: "ℓ>H_K(11)=169, the threshold of the source statement".
- §1.8, locator: Bennett–Siksek, §2, p. 360, "definitions of F, G and H" are cited "for the majorants written here F_K, G_K and H_K", where §1.8 defines F_K=(μ(N)/6+1)^(2g⁺(N)), G_K=(μ(lcm(N,4))/6+1)², H_K=max(F_K,G_K), without square roots.
- Summary, second theorem: "at level 11, H♯ is 13 + 4√3, where Bennett and Siksek's statement has 169".

So the roadmap says, three times, that the functions F, G, H of Bennett–Siksek carry no square root and that their Theorem 4 has threshold 169 at level 11.

What I checked myself, in the source:

1. The published paper, the file recorded for `BS2020` in `packages/EllipticCurveModularityPartII/sources.toml` (I refetched it from the recorded URL; its sha256 equals the recorded one). In the worker's extraction, `BS2020` lines 220–233 (printed p. 360) read as F(n) = (μ(n)/6 + 1)^(2g₀⁺(n)), G(n) = (μ(lcm(n,4))/6 + 1)², with no radical. This is an artefact of the text layer: between the opening bracket and μ the extraction has an unmapped character (it comes out as a no-break space), in both F and G.
2. The page content stream of printed p. 360, decoded by hand. In each of F and G, after the large opening bracket, one glyph of the extension font (the same font that supplies the large brackets of equation (5)) is set, of width exactly 1 em; immediately at its right edge and at its top a horizontal rule is drawn above the numerator (length 23.997 pt in F, 59.755 pt in G); the fraction bar lies below it, starts 1.2 pt further right and is 2.4 pt shorter (21.606 pt and 57.364 pt); "+ 1" is set to the right of the end of the upper rule. A glyph with a rule attached at its top, spanning the fraction with the standard side margins, is a radical sign with its vinculum: the page prints F(n) = (√(μ(n)/6) + 1)^(2g₀⁺(n)) and G(n) = (√(μ(lcm(n,4))/6) + 1)², the square root covering the fraction only. H(n) = max(F(n), G(n)) follows (`BS2020` line 233), and Theorem 4 is stated with ℓ > H(M₀) (`BS2020` lines 235–239).
3. The TeX source of arXiv:1709.01022v1, §2, the display before the theorem labelled Kraus: `\left(\sqrt{\frac{\mu(n)}{6}} +1\right)^{2 g_0^+(n)}` and `\left(\sqrt{\frac{\mu(\lcm(n,4))}{6}}+1 \right)^2`, then H(n)=max(F(n),G(n)). It agrees with item 2.

Consequence: the F, G, H of Bennett–Siksek, §2, p. 360, are the roadmap's F♯, G♯, H♯ (§§1.5–1.7), not F_K, G_K, H_K. At level 11 their H is 13+4√3, not 169, and their Theorem 4 has the same threshold as §5.6; the only difference of statement that remains is that the source assumes E[ℓ] irreducible (through "with notation as in Theorem 3"). The three passages above are false as attributions.

What is not affected (checked): `TauCetiRoadmap/EllipticCurveModularityPartII/Suggested.lean` pins `deletion_level_full_two_realization` with `sharpH`, and its docstring cites Theorem 4 without saying which threshold the source uses; no declaration there names a majorant. The inequalities of §1.8 (F♯≤F_K, G♯≤G_K, H♯≤H_K at N>0) and its numerical checks are true whatever their attribution. `TauCetiRoadmap/ErdosProgressionPowers/README.md` uses F_K, G_K, H_K through the contract EC.2 as numerical majorants only; that use stays valid.

Taken from the reporter and not relied on: its reading of the drawing commands (redone independently above, with the same result). I did not open Kraus's paper; the attribution of F♯, G♯, H♯ to Kraus, equations (7)–(9), is left as the roadmap has it and is consistent with Bennett–Siksek calling their Theorem 4 Kraus's Théorème 4.

The report's effect "blocked" is not borne out by the statements: no hypothesis or conclusion changes. This does not alter the verdict on the text.

## Correction

All in `TauCetiRoadmap/EllipticCurveModularityPartII/README.md`; no change to `Suggested.lean`, to any statement, pin, inequality or check value.

- Layer 1, §1.8, locator of the target. The sharp thresholds F♯, G♯, H♯ are cited to Kraus, equations (7)–(9), pp. 1143–1144, and also to Bennett–Siksek, §2, p. 360, whose F, G and H are these same functions. The majorants F_K, G_K, H_K are the roadmap's own auxiliary functions, obtained by dropping the square root; they carry no source locator. The target (the three inequalities at N>0) and the three checks stay as they are.
- Layer 5, §5.6, locator of `deletion_level_full_two_realization`. Bennett–Siksek, §2, Theorem 4, p. 360, is stated there with the same threshold, their H being H♯, and with irreducibility of E[ℓ] assumed; the Kraus route citation stays. The statement itself is unchanged: what the roadmap adds to the source is that irreducibility and ℓ≥5 are derived (§5.4 and H♯≥4), not a sharper threshold.
- Layer 5, §5.6, third check. Keep the first sentence (ℓ=7, 11, 13, 17, 19 exceed F♯(11) but not H♯(11)). Restate the second as: ℓ=23 satisfies ℓ>H♯(11) but not ℓ>H_K(11)=169, so the theorem is strictly stronger than its form under the majorant of §1.8. The words "the threshold of the source statement" go.
- Summary, paragraph on the second theorem, last sentence. Restate as: these are Kraus's thresholds, as Bennett and Siksek state them; at level 11, H♯ is 13+4√3, where the square-root-free majorant of §1.8 gives 169.
