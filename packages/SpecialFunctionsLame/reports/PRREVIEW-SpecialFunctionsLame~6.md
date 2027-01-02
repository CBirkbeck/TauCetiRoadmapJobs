# Review of SpecialFunctionsLame (pull request #10862 at 2988bad)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 5 lines changed since `bf5a224`. The one finding of the previous review is repaired (the change to 1.1 is now recorded as `strengthened`), and both small corrections are applied (the locator stands at the location of the singular points, and the description places the later use in 5.3). The reworded item of 1.1 is true as stated; I recomputed the indicial equation and the two excluded cases. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- R01 — repaired: `goals/fingerprint-changes/w23-lame-singular-points.toml` now has `kind = "strengthened"` for `SpecialFunctionsLame.1.1`, with a note naming the new hypothesis `ν(ν + 1) ≠ 0` and the statement for `ν = 0, −1`.
- C01 — repaired: the description now reads "The later use of 1.1, in the argument on coexistence in 5.3, concerns non-integral `ν`".
- C02 — repaired: "`2pK + (2q + 1)iK′`, `p, q ∈ ℤ` (DLMF §29.2(i)), and no other singular points; the exponents at each of them are `−ν` and `ν + 1`, from the indicial equation below."

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1, singular points and exponents for `ν(ν + 1) ≠ 0` | `z = iK′ + u`; `ν = 1.5`, `2`, `−2`, `−½` | `k² sn²(iK′ + u) = u⁻² + O(1)`; `ρ(ρ − 1) = ν(ν + 1)` gives `{2.5, −1.5}`, `{3, −2}`, `{−1, 2}`, `{½, ½}` | true; double pole with coefficient `ν(ν + 1) ≠ 0`, regular singular | none |
| 1.1, "no other singular points" | poles of `sn` from SpecialFunctionsJacobiElliptic 2.3 | `sn` has poles exactly at `2mK + (2n + 1)iK′`; `h − ν(ν + 1)k² sn²` holomorphic elsewhere | true | none |
| 1.1, excluded cases | `ν = 0`, `ν = −1` | `ν(ν + 1) = 0·1 = 0` and `(−1)·0 = 0`; equation `w″ + h w = 0`, constant coefficient, entire | true; the only roots of `ν(ν + 1) = 0` | none |
| 5.3 step (i), which cites 1.1 | `ν ∉ ℤ`; `ν = 0.5` | `ν(ν + 1) = 0.75 ≠ 0`; local monodromy eigenvalues `e^{∓2πiν} = −1, −1 ≠ 1` | consistent with the restricted item | none |

The rows for untouched statements stand as in the previous review, of `bf5a224`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SpecialFunctionsJacobiElliptic 2.3 | yes, on `main` ("2.3 Zeros, poles and residues") | yes: the poles of `sn` and their residues | unchanged by this round; gives the double pole of `k² sn²` with leading coefficient `1` |

- Source locators checked against the text: 1 (DLMF §29.2(i), read on the NIST site: regular singularities at `2pK + (2q + 1)iK′`, `p, q ∈ ℤ`; no exponents given, as the reworded item now says).
- Library declarations opened: none needed; the change touches no Lean declaration and the item has no Lean counterpart.
- Cross-roadmap citations resolved: 1 (table above).
- Dependency check: `depcheck: 160 roadmaps, 1122 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ab18e07f724e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (22), no error; the file is unchanged since `bf5a224`.
- Fingerprint changes: 1 unit (`SpecialFunctionsLame.1.1`), recorded and read as `strengthened`, which is right: the item gained a hypothesis and a statement for `ν = 0, −1`. No unit is recorded as `editorial`.
- Record against `main`: 6 layers at the merge base, none removed, retitled or added; no heading changed; nothing changed outside the folder other than the pull request's own fingerprint-change record. Title and description agree with the head.
- Filed text: none found.

Overlap check: read SpecialFunctionsHeun, SpecialFunctionsMathieu, SpecialFunctionsSpheroidal; nothing shared (the change adds no object; the one other open pull request that touches this roadmap merges cleanly with this one).

Source independence: changed passages only; 1 passage compared with 1 source (DLMF §29.2(i)), none shared beyond the formula for the points; largest share DLMF, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 states the finite-gap property of the Lamé potential `n(n + 1)℘`, the basic example of the algebro-geometric potentials of Gesztesy–Holden (2003); Layer 6 gives the harmonics Dassios (2012) uses for ellipsoidal boundary-value problems. Rests on the README's references and DLMF Chapter 29.

Scope: mainstream mathematics — the change adds no target and is a correction. Headlines are in DLMF Chapter 29 (Volkmer; NIST Handbook, Cambridge University Press 2010; §29.2 read on the NIST site) and Whittaker–Watson Ch. XXIII (Cambridge University Press 1927, venue as the README's references give it). No cited work is by the pull request's author.

## Not verifiable

- The printed page "p. 684" for DLMF §29.2(i): read on the NIST site, which shows no page numbers of the printed Handbook.
- Ronveaux Part A, §1.4, pp. 10–11, and Whittaker–Watson §23.4, p. 555, cited at the head of 1.1: not reopened; the changed item cites only DLMF.

Automatic checks set aside as false positives: the report that `lameHermitePoly` chooses its datum (untouched text; the polynomial is characterised as the monic solution of degree `n` of the product equation, and `lame_hermite` states its existence and uniqueness); the report of a section header with no declaration under it (the header "Library declarations consumed" is followed by `#check` lines pinning library declarations, which the form rules allow).

## Source issues

- **Error** in DLMF at §29.2(i), p. 684: the source says, for all admitted real `ν ≥ −½`, that Lamé's equation 29.2.1 has regular singularities at the points `2pK + (2q + 1)iK′`; it should be restricted to `ν ≠ 0`, since at `ν = 0` the coefficient is the constant `h`; affects nothing.

## For the human reviewers

- none
