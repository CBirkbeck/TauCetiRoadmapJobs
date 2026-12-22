# Review of ModularityAndLanglandsExtensions (pull request #7284 at b41d2ab)
**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `7ae4c71`. The false supplier edge of §3.4 and the loop §3.4 → §3.17 → §3.8 → §3.4 are both gone: the pole dichotomy stays in §3.4, and Arthur's generic-transfer characterization is now §3.17a, after the multiplicity formula. No finding remains. Two small corrections follow from the split and there is one format note, none blocking; nothing is left for a human to decide.

## C01 — The proof route of §3.4 no longer names what gives `ω_π=1` and even rank for symplectic type

§3.4 still states that symplectic type forces even N and `ω_π=1` (line 1394 and two bullets), and §§3.8 and 3.17a need the second claim: a symplectic-type `π` is a parameter for `SO_{N+1}` only if its determinant condition holds. The shortened route, "the simple pole of the self Rankin–Selberg product, the square factorization and boundary nonvanishing", proves only that exactly one of the two poles occurs. The step through Arthur's theorem, which could have covered the rest, has moved to §3.17a, which itself rests on §3.4.

The missing input is already cited in §3.3. Belt's Theorem 6.2 says that `L^S(s,π,∧²)` is entire in odd rank. His Theorem 5.2 says that in even rank it is entire when `ω_π` is nontrivial on the ideles of norm one. Self-duality gives `ω_π²=1`, so an `ω_π` trivial on norm-one ideles is `|·|^{iτ}` with `2τ=0`, hence trivial. One sentence added to the route is enough: "Even rank and `ω_π=1` for symplectic type follow from the holomorphy of the exterior-square L-function in odd rank, and in even rank when `ω_π≠1` (Belt, Theorems 6.2 and 5.2, as in §3.3)."

## C02 — LevelOneAutomorphicFormsForClassicalGroups §1.8 cites §3.4 for a statement that uses the part now in §3.17a

That section proves that a regular self-dual `π` is symplectic when its motivic weight is odd and orthogonal when it is even, "derived from Arthur's classification", and its `*Needs:*` line gives "ModularityAndLanglandsExtensions §§3.4 and 3.33 for the two premised assertions" (its README, line 342). The passage from the pole at 1 to a parameter in the symplectic or orthogonal group is the transfer characterization, which §3.4 no longer contains, so the generated graph loses that prerequisite. Changing the citation to "§§3.4, 3.17a and 3.33" restores it. If this pull request is not to touch that folder, a line in the description would tell its maintainers.

## N01 — The abbreviation "SR §SR.5.2" on the `*Needs:*` line of §3.8 is not read as a citation

Line 1509 was edited here, but the repository's needs reader finds only §3.4 and the two AutomorphicLFunctionsAndLocalFactors sections on it. Writing "SmoothRepresentationsOfLocalGroups §SR.5.2", as §3.17 now does for §SR.2.2, records the dependence.

## Previous findings

- R01 — repaired: §3.4 now reads "*Needs:* §3.3; AutomorphicLFunctionsAndLocalFactors §§AL.3.3.1, AL.3.6.1 and AL.4.1.1."; no citation of Ngô's support theorem is read from it.
- C01 — repaired: the transfer equivalence is §3.17a, "*Needs:* §§3.4 and 3.17; EndoscopicTransferAndUnitaryTraceComparison §11.0h"; §3.4 no longer needs §3.17.

## Verified sound

Scope: mainstream mathematics — the one added section, §3.17a, restates content moved out of §3.4: Arthur, Theorem 1.5.3 (AMS Colloquium Publications 61, 2013; venue as the README's reference gives it, not re-verified). No other target or source is added; the remaining headlines are those on `main`.

Source independence: changed passages only — 5 passages (the build-order sentence, the definition and route of §3.4, the `*Needs:*` lines, §3.17a) compared with 1 source, Belt, none shared; Arthur's manuscript could not be read; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap states Langlands functoriality and potential automorphy results (Kim 2003; Kim–Shahidi 2002; Barnet-Lamb–Gee–Geraghty–Taylor 2014; Boxer–Calegari–Gee–Newton–Thorne) and the Sato–Tate theorem for non-CM elliptic curves over ℚ; this rests on the README's summary and reference list, as in the previous review.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII (scope sections, as in the previous review, not reopened); nothing shared: §3.17a is content this roadmap already owned in §3.4, and EndoscopicTransferAndUnitaryTraceComparison §11.0h states the multiplicity formula, not the pole characterization.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.4 types as poles of `∧²`, `Sym²`, "respectively" | N=1, `χ²=1`; N=2, `ω_π=1` | N=1: `∧²=0`, `Sym²=1`: orthogonal. N=2: `∧²π=1`: symplectic | agrees with its Checks | none |
| §3.4 exactly one pole | orders `(a,b)`, `a,b≤0`, `a+b=−1` | `(−1,0)` or `(0,−1)` only | true | none |
| §3.4 symplectic type gives `ω_π=1`, N even | N odd; N=2n, `ω_π` quadratic; `ω_π=∣·∣^{iτ}` | odd: entire; quadratic nontrivial: entire; `ω²=1` gives `τ=0` | true, route silent | C01 |
| §3.17a, symplectic case | N=2, `ω_π=1`; dihedral `AI(θ)`, `θ∣=η` | source `SO₃≅PGL₂`; `ω=η·η=1`, symplectic | true | none |
| §3.17a, orthogonal, N even | N=2, `AI(θ)`, `θ∣=1`; N=4, `π₁⊠π₂`, `ω₁ω₂=1` | N=2: `ω=η_{E/F}`, source `SO₂` of E. N=4: `ω=(ω₁ω₂)²=1`, split `SO₄` | true | none |
| §3.17a, orthogonal, N odd | N=1; N=3, `Ad(π)⊗η` | N=1: `Sp₀` trivial, `ω=χ`. N=3: `ω=η³=η`, source `Sp₂=SL₂` | true; `ω_π≠1` allowed | none |
| Order of proof 3.3, 3.4, 3.8, 3.17, 3.17a | the `*Needs:*` lines as the repository reads them | 3.4→3.3; 3.8→3.4; 3.17→3.8; 3.17a→3.4, 3.17 | no cycle | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7ae4c71`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.1 | yes | yes | finite-place pair factors under normalized induction |
| 3.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.1 | yes | yes | simple pole at 1 of the self pair |
| 3.4 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1 | yes | yes | unramified factor of `∧²`, `Sym²` |
| 3.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | strong multiplicity one for isobaric sums |
| 3.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | nonvanishing on `Re s≥1` |
| 3.8 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes | heading present, content as in the previous review; abbreviation not read by the tools (N01) |
| 3.17 | EndoscopicTransferAndUnitaryTraceComparison §11.0g | yes | yes | local packets and pairings |
| 3.17 | EndoscopicTransferAndUnitaryTraceComparison §11.0h | yes | yes | multiplicity formula, `m_ψ∈{1,2}` |
| 3.17 | SmoothRepresentationsOfLocalGroups §SR.2.2 | yes | yes | contains *parabolic-induction*, the normalized functor |
| 3.17a | EndoscopicTransferAndUnitaryTraceComparison §11.0h | yes | yes | classification used with §§3.8 and 3.17: a generic parameter of one block |

- Source locators checked against the text: 2 (Belt, Theorems 5.2 and 6.2, pp. 41 and 45). No sampled target lies in the changed passages.
- Supplier sections opened at this head: 8, plus the heading of §SR.5.2.
- Library declarations opened: none; `Suggested.lean` is unchanged since `7ae4c71` (3 declarations).
- Citations read with the repository's own reader: 14 on the four changed `*Needs:*` lines, all resolved to the intended section.
- Dependency check: `depcheck: 74 roadmaps, 304 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960`. The worker's automatic checks all passed.
- Elaboration of `Suggested.lean`: one `sorry` warning, nothing else.
- Pull request text: its sentence on §§3.4 and 3.17a matches this head; record at the merge base: 6 layers, none removed or retitled.
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record file were not checked.
- Arthur, §1.5, Theorem 1.5.3 (pp. 47–48 of the 2011 manuscript), cited by §§3.4 and 3.17a: no legal copy found (the Clay archive address tried returns "not found"). The locator is carried over from `main`.
- The locators of the sampled targets were not reopened: all lie in text this change does not touch.

## Source issues

- none

## For the human reviewers

- none
