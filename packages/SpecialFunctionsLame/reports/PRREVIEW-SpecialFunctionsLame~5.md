# Review of SpecialFunctionsLame (pull request #10862 at bf5a224)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 5 changed lines since `ab18e07`. The corrected item of 1.1 is true as now stated (I recomputed the local expansion, the indicial equation and the two excluded cases), its supplier citation holds, and the one later use, in 5.3, is unaffected. One finding remains, on the bookkeeping and not on the mathematics: the fingerprint-change record classifies the change as `editorial`, but the change alters a hypothesis and reverses the conclusion at `ν = 0, −1`, so it is `strengthened`. There are two small corrections and no format notes; nothing new is left for a human to decide.

## R01 (P2) — The fingerprint-change record calls the change to 1.1 `editorial`, but the change alters the hypothesis of a stated result and its conclusion at `ν = 0, −1`

An `editorial` entry carries forward any completion recorded against the earlier text; that is right only when what must be proved is unchanged. Here it is not. On `main` the third item of 1.1 asserts, for every `ν`, regular singular points at `2pK + (2q + 1)iK′` with exponents `−ν`, `ν + 1`. At this head the same item assumes `ν(ν + 1) ≠ 0` and, under the same "Prove:", states the opposite conclusion for the two excluded values: "For `ν = 0` and `ν = −1` it is `w″ + h w = 0`, which has no singular points." At `ν = 0` the old text requires a regular singular point with exponents `{0, 1}` at `iK′`; the new text requires that `iK′` is an ordinary point. That is a changed hypothesis and a changed conclusion, not a rewording, a renumbered citation or a typo, which are the repository's examples of `editorial`. The record's note, "nothing more is required", overlooks the new sentence on the excluded cases.

The correction itself is right and should stay as written. The smallest repair is in `goals/fingerprint-changes/w23-lame-singular-points.toml`, which has not landed and can still be changed in this pull request: set `kind = "strengthened"` for `SpecialFunctionsLame.1.1`, and let the note say that the item gained the hypothesis `ν(ν + 1) ≠ 0` and the statement for `ν = 0, −1`.

## C01 — The description places the later use of 1.1 in Layer 3; it is in 5.3, in Layer 5

The description says: "The later use of 1.1, in the argument on coexistence in Layer 3, concerns non-integral `ν`". The argument that cites the singular points of 1.1 is step (i) of the route to 29.3.6 in 5.3 Coexistence (README line 788), which is in Layer 5; Layer 3 does not use them. The conclusion drawn is correct: step (i) assumes `ν ∉ ℤ`, so `ν(ν + 1) ≠ 0` there. The sentence would be right as "in the argument on coexistence in 5.3".

## C02 — The locator "(DLMF §29.2(i))" in the changed item covers the location and regularity of the singular points, not the exponents

A reader who opens DLMF §29.2(i) for the exponents `−ν` and `ν + 1` does not find them: the subsection says that 29.2.1 has regular singularities at `2pK + (2q + 1)iK′` and that solutions in general branch there, and gives no exponents. The exponents are derived in the README's own paragraph below the item ("so the indicial equation is `ρ(ρ − 1) = ν(ν + 1)`"), which is correct. This was so on `main` as well; since the sentence is rewritten here, it would be clearer to put the locator after "`p, q ∈ ℤ`" and to say that the exponents come from the indicial equation below.

## Questions for the author

None.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1, singular points for `ν(ν + 1) ≠ 0` | `z = iK′ + u`; `ν = 1.5`, `ν = 2`, `ν = −2` | `sn(iK′ + u) = 1/(k sn u)`, so `k² sn² = u⁻² + (1 + k²)/3 + O(u²)`; indicial roots `ν + 1`, `−ν`: `{2.5, −1.5}`, `{3, −2}`, `{−1, 2}` | true; double pole of the coefficient, regular | none |
| 1.1, "no other singular points" | poles of `sn` from SpecialFunctionsJacobiElliptic 2.3 | poles of `sn` exactly at zeros of `θ_n`: `2mK + (2n + 1)iK′`; coefficient holomorphic elsewhere | true | none |
| 1.1, excluded cases | `ν = 0`, `ν = −1` | `ν(ν + 1) = 0` in both; coefficient is the constant `h`, entire; indicial roots would be `{0, 1}`, those of an ordinary point | true; these are all roots of `ν(ν + 1) = 0` | none |
| 1.1 on `main` at `ν = 0` (for R01) | `ν = 0` | old text: regular singular point at `iK′`; head: no singular point | conclusion reversed | R01 |
| 5.3 step (i), which cites 1.1 | `ν ∉ ℤ`; `ν = 0.5` | hypothesis `ν ∉ ℤ` gives `ν(ν + 1) ≠ 0`; local monodromy eigenvalues `e^{∓2πiν}`, at `0.5`: `−1, −1` | consistent with the restricted item | none (C01 on the description) |
| 3.2 negative control at `ν = −1` | `ν = −1`, `m = 0` | `ν(ν + 1) = 0`, `a⁰ = 0`, constant eigenfunction | consistent with the new sentence | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SpecialFunctionsJacobiElliptic 2.3 | yes, on `main` ("2.3 Zeros, poles and residues") | yes: poles of `sn` at `2mK + (2n + 1)iK′`, simple, residue `k⁻¹` at `iK′` | gives the double pole of `k² sn²` with leading coefficient `1` |

- Previous findings: the previous review of this folder was an acceptance with no finding and no small correction; nothing to repair.
- Source locators checked against the text: 1 (DLMF §29.2(i), read on the NIST site); seeded sample: of its targets only 1.1 has a changed passage, and 5.3 is the one affected passage.
- Library declarations opened: none needed; the change touches no Lean declaration and the item has no Lean counterpart.
- Cross-roadmap citations resolved: 1 (table above).
- Dependency check: `depcheck: 150 roadmaps, 1056 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ab18e07f724e (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (22); no declaration added, removed or restated, so the earlier one-tactic probe stands.
- Record against `main`: 6 layers at the merge base, none removed, retitled or added; no heading changed; no file changed outside the folder other than the pull request's own fingerprint-change record.
- Filed text: none found.

Overlap check: read SpecialFunctionsHeun, SpecialFunctionsMathieu, SpecialFunctionsSpheroidal; nothing shared (the change adds no object; Heun 2.4 states the Heun form of Lamé's equation and not its singular points in the `z`-plane; the one other open pull request that touches this roadmap merges cleanly with this one).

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
