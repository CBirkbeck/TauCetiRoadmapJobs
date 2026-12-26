# Review of QuantumEnvelopingAlgebras (pull request #8040 at a3a30c2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `afdb92c`. Both corrections to §5.4 were recomputed and are right: on the degrees `α₂, α₁, 2α₁ + α₂` the `G₂` kernel at `𝓁 = 4` has the braiding matrix of `A₃` at `ζ⁻¹` (as Lentner2014 Theorem 5.4 and step vi) of its proof say), and the `C_n` quotient for `B_n` at `𝓁 = 4` is braided exactly for `n ≥ 3` (Lentner2014 Theorem 6.1 and Lemma 2.5). The head is the one the previous review read; it had no findings to repair, and its two small corrections stand. There are no findings, two small corrections (the root numbering behind the new `B_n` parenthesis; extraction-line locators in untouched text) and no format notes; nothing is left for a human beyond the final approval.

## C01 — The new parenthesis on the `C_n` quotient names `α₁` and `α₂` without saying they are the long roots, while the README's own `B₂` has `α₁` short

In the coverage paragraph of §5.4 (line 1077), "where `E_(α₁)` and `E_(α₂)` braid by `ζ^(−2) = −1`" is a witness for the braiding of the quotient only when `α₁`, `α₂` are adjacent long simple roots: then `ℓ = 2/gcd(2, 2) = 1`, both `E`'s survive in the quotient, and `(α₁, α₂) = −2`. That is Lentner's numbering (`α_n` short). The README fixes no numbering for `B_n`, and its `B₂` Checks in 0.1, 2.1 and 5.1 use `d = (1, 2)`, that is `α₁` short. A reader who continues that convention to `B₃` finds `E_(α₁)` in the kernel (`ℓ = 2`) and the pair `α₁, α₂` pairing to `−2` across a short and a long root, which says nothing about the quotient.

The statement "braided for `n ≥ 3`" is right under every numbering. The smallest change would be to name the roots by length: "where two adjacent long simple roots `αᵢ`, `αⱼ` have `ℓ = 1` and `E_(αᵢ)`, `E_(αⱼ)` braid by `ζ^(−2) = −1`".

## C02 — Untouched text: README, throughout (over fifty lines): sources are located by line numbers of a text extraction

The paragraph this change edits cites "Lentner2014 Theorem 6.1 (line 1116)" and "Theorem 5.4 (line 106)" (§5.4, lines 1054–1055); the bullets of §5.4 cite "Lentner2014 line 1162", and its Checks "(line 1130)" and "(line 1129)". A reader holding the arXiv or the published text has no "line 1116". In a separate pull request, drop "(line N)" where a theorem number stands beside it and replace a bare "line N" by the theorem, the row of the table, or the printed page (the remark closing the proof of Theorem 6.1 for line 1162). This pull request adds no such locator.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.4: `G₂` (normalized) at `𝓁 = 4`: kernel `u_(ζ⁻¹)(A₃)⁺` | `(α₁,α₁)=2`, `(α₂,α₂)=6`, `(α₁,α₂)=−3`, `ζ=±i`; degrees `α₂, α₁, 2α₁+α₂` | self: `ζ⁶, ζ², ζ^(8−12+6)=ζ²`, all `−1`; neighbours `ζ^(−3)=ζ`, `ζ^(4−3)=ζ`; ends `ζ^(−6+6)=1`. `A₃` at `ζ⁻¹`: `−1`, `ζ`, `1` | equal; Lentner2014 lines 1045–1071 | none |
| 5.4: "not `u_ζ(A₃)⁺`" | `A₃` at `ζ` | neighbours `ζ⁻¹ = −ζ ≠ ζ`; products `q_ij q_ji = −1` on both sides, so same Cartan type, different braided structure | true | none |
| 5.4: "neighbours braid by `ζ^(−3) = ζ`" | both neighbouring pairs | exponents `−3` and `+1`; `ζ^(−3) = ζ¹` since `ζ⁴ = 1` | true for both pairs | none |
| pull request text: "the two agree as algebras" | bar involution of the integral form | `v ↦ v⁻¹` fixes generators and Serre relations, so specialising at `ζ⁻¹` equals bar then specialising at `ζ`: a `ℂ`-algebra isomorphism | true | none |
| 5.4: dimension of the `G₂` kernel at `𝓁 = 4` | `ℓ = (2/gcd(2,1), 2/gcd(2,3))` | `(2,2)`: all 6 roots, `2⁶`; `A₃` with all self-braidings `−1`: `2^6` | agree; Lentner2014 line 1088 | none |
| 5.4: `C_n` quotient (from `B_n`, `𝓁 = 4`) braided for `n ≥ 3` | `B₃`, adjacent long roots | `ℓ_long = 2/gcd(2,2) = 1`, `ℓ_short = 2`; `ζ^(−2) = −1`; self `ζ⁴ = 1` | braided; table row line 1130 says `n ≥ 3` | C01 |
| same, `n = 2` | `B₂`: generators `E_long`, `E_short^(2)` | `(α_l, 2α_s) = −4`, `ζ^(−4) = 1`; self `ζ⁴ = 1`, `ζ⁸ = 1` | unbraided, as `n ≥ 3` requires and as the `B₂` Check says | none |
| 5.4: quotient `B_n` (from `C_n`) unmarked | `ℓ_short = 2`, `ℓ_long = 1` | `(2αᵢ,2αⱼ) = −4`, `(2α_(n−1), α_n) = −4`: both `1` | unbraided; line 1132 "no" | none |
| 5.4: `F₄` quotient braided | adjacent long roots, `d = 2` | `ℓ = 1`, `ζ^(−2) = −1` | braided; line 1134 "yes" | none |
| 5.4: `G₂` quotient braided at `𝓁 = 6` only | `L = 3`, `ℓ = (3,1)` | `(3α₁, α₂) = −9`: `ζ^(−9) = 1` at `𝓁 = 3`, `−1` at `𝓁 = 6` | true; line 1136 | none |
| 5.4: `G₂` at `𝓁 = 4`, quotient unmarked | `ℓ = (2,2)` | `(2α₁,2α₂) = −12`, `ζ^(−12) = 1`; self `ζ⁸`, `ζ²⁴` = 1 | unbraided; line 1137 "no" | none |
| 5.1 (rested on): `ℓᵢ = L/gcd(L, dᵢ)` against Lentner's `𝓁/gcd(𝓁, 2dᵢ)` | `B_n`, `G₂` at `𝓁 = 4` | `B_n`: `2 = 4/2`, `1 = 4/4`; `G₂`: `2 = 4/2`, `2 = 4/gcd(4,6)` | agree (Definition 2.3, line 192) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | KacMoody §0.1 | yes, on main | yes | "every symmetrizer of an indecomposable `A` is a positive rational multiple of any other", used for `d = c · d_norm` |
| 5.4 | HopfologicalAlgebra Layer 7 §7.3 | yes, on main | yes | bicharacter-braided graded ambient, Yetter–Drinfeld modules, finite diagonal Nichols algebras, bosonization |

- Previous review (same head): no findings; its small corrections C01 and C02 are not repaired (the head is unchanged) and are carried above.
- Source locators checked against the text (11): Lentner2014 Theorem 5.4 (lines 106–114 and 882–890), the remark after it (lines 891–901), proof step vi) (lines 1045–1071), line 1088, Theorem 6.1 (line 1116) and its rows at lines 1129–1137, line 1162, Definition 2.3 (line 192), Lemma 2.5 (lines 220–250), the normalization (line 168).
- Seeded sample: none of the 15 sampled targets lies in the changed or affected passage; 5.1, which the changed text uses, was checked on the instances above.
- Merge base against head: 9 layers, none removed or retitled; no heading and no Lean declaration changed; outside the folder only the pull request's own fingerprint record.
- Cross-roadmap: two supplier citations of §5.4 resolved on main (table above); no roadmap on main cites §5.4; the two other open pull requests that change this folder merge cleanly with this one.
- Automatic checks: all passed. Dependency check: "depcheck: 154 roadmaps, 775 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against afdb92ce547f (CYCLE, UNRESOLVED and HELD block)".
- Elaboration of `Suggested.lean` (unchanged by the pull request): 16 `sorry` warnings, no error, no other warning. `metadata.toml` has `core = true`.
- Fingerprint: §5.4 recorded `strengthened`, and read so; right, since the braided structure of the `G₂` kernel and the braided marking of the `C_n` quotient change what must be proved. Pull request text: title and description agree with the head.
- Filed text: none found.

Overlap check: read QuantumGroupsAtRootsOfUnity, KacMoodyPartII and GenericQuantumGroupTensorCategories (main); the open entries of the closest-roadmap lists are revisions of KacMoodyPartII; nothing shared: the half-algebra Frobenius sequence of §5.4 is owned here alone.

Source independence: changed passages only, 2 passages compared with 1 source (Lentner2014 Theorem 5.4 with its proof, Theorem 6.1 with Lemma 2.5), none shared; largest share of the README's locators McGerty2006 (not recounted: no locator added); contents not compared (no layer added, removed or reordered).

Research link: §5.4 states Lentner's Frobenius sequence for Lusztig's divided-power quantum groups at every root of unity (Lentner 2016), extending Lusztig's quantum Frobenius (Lusztig 1990, 1993) and McGerty's Hall-algebra construction (McGerty 2010) to the small orders those exclude; from the README's Summary and Lentner2014 §§1 and 6.

Scope: mainstream mathematics — a correction adding no target. Lentner, Commun. Contemp. Math. 18 (2016), no. 3, 1550040 (verified via Crossref); McGerty, Duke Math. J. 154 (2010) (Project Euclid record); Lusztig, Introduction to Quantum Groups, Birkhäuser 1993. No author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of Lentner2014 (Commun. Contemp. Math. 18 (2016)) was not read: the numbering of Theorems 5.4 and 6.1, Definition 2.3 and Lemma 2.5 was checked in the arXiv text only.

## Source issues

- **Misprint** in Lentner2014 at Theorem 6.1, p. 25: the display gives every kernel as the small quantum group of `g(0)` at `q`, also in the exotic row (`G₂`, `𝓁 = 4`, `A₃`); it should be at the conjugate root `q̄` there, as Theorem 5.4 states; affects a stated result.
- **Misprint** in Lentner2014 at the proof of Theorem 5.4, step c) ii), p. 24: the `G₂` orders are written as a cube root of 1 and a sixth root of 2; it should be a primitive sixth root of unity; affects nothing.

## For the human reviewers

- none
