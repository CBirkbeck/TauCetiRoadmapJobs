# Review of QuantumEnvelopingAlgebras (pull request #8040 at a3a30c2)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `afdb92c`. Both corrections to §5.4 are right. I recomputed the braiding of the `G₂` kernel at `𝓁 = 4` on the degrees `α₂, α₁, 2α₁ + α₂`. It is that of `A₃` at `ζ⁻¹`, it matches Lentner2014 Theorem 5.4 and its proof, and it is not isomorphic, as a braided vector space, to the braiding of `A₃` at `ζ`. The `C_n` quotient for `B_n` at `𝓁 = 4` is braided exactly when `n ≥ 3`, which matches Lentner2014 Theorem 6.1 and Lemma 2.5. There are no findings, two small corrections (the numbering behind the new `B_n` parenthesis, and line-number locators in untouched text) and no format notes. Nothing is left for a human to decide beyond the final approval.

## C01 — The new parenthesis on the `C_n` quotient does not say that `α₁` and `α₂` are long, and the README's own `B₂` numbers `α₁` short

In §5.4 (line 1077), "where `E_(α₁)` and `E_(α₂)` braid by `ζ^(−2) = −1`" witnesses the braiding of the quotient only if `α₁` and `α₂` are adjacent long simple roots. In that case `ℓ = 4/gcd(4, 4) = 1`, so `E_(α₁)` and `E_(α₂)` map to generators of `U(g(𝓁))⁺`. That is Lentner's numbering, with `α_n` short. The README never fixes a numbering for `B_n`, and its `B₂` Checks (0.1, 5.1, 5.4) take `d = (1, 2)`, with `α₁` short.

A reader who numbers `B₃` that way finds `E_(α₁)` in the kernel (`ℓ_short = 2`), so the stated pair tells them nothing about the quotient; with that numbering the witnessing pair is `α₂, α₃`. A smaller wording would do: "where the adjacent long simple roots `α₁`, `α₂` (`α_n` short) have `ℓ = 1` and `E_(α₁)`, `E_(α₂)` braid by `ζ^(−2) = −1`".

## C02 — Untouched text: README, throughout (64 lines): sources are cited by line numbers of a text extraction

For example, the paragraph this change edits cites "Lentner2014 Theorem 6.1 (line 1116)" and "Theorem 5.4 (line 106)" (§5.4, lines 1054–1055). 5.3 cites "Lentner2014 line 1110" (line 976) and 5.1 cites "McGerty2006 line 335" (line 868). A reader holding the arXiv or published text cannot find a "line 1116". In a separate pull request, drop "(line N)" wherever a theorem number stands beside it, and replace a bare "line N" with the theorem, section or printed page (Lentner2014's remark on Lusztig1993 Theorem 35.1.9 is in the opening of §6, p. 25). This change adds none of these locators.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.4: `G₂` (normalized) at `𝓁 = 4`, kernel is `u_(ζ⁻¹)(A₃)⁺` | `d = (1,3)`, `(α₁,α₂) = −3`, `ζ = ±i`; degrees `α₂, α₁, 2α₁+α₂` | `χ` diagonal `ζ⁶, ζ², ζ²` = −1; neighbours `ζ⁻³ = ζ`, `ζ¹ = ζ`; ends `ζ⁰ = 1`. `A₃` at `ζ⁻¹`: −1, `ζ`, 1 | true; agrees with Lentner2014 lines 1049–1065 | none |
| 5.4: "not `u_ζ(A₃)⁺`" | braided-vector-space isomorphism | `A₃` at `ζ`: neighbours `ζ⁻¹ = −ζ`. `c(v⊗v) = −v⊗v` only on basis lines, so any isomorphism is monomial and would need `ζ = ζ⁻¹` | true (`ζ ≠ ζ⁻¹`) | none |
| 5.4: dimension of the `G₂` kernel at `𝓁 = 4` | `ℓ = (4/gcd(4,2), 4/gcd(4,6))` | `ℓ = (2,2)`, so all 6 roots and `2⁶`; `A₃` at order-2 diagonal gives `2^|Φ⁺(A₃)| = 2⁶` | consistent with Lentner2014 line 1088 | none |
| 5.4: `C_n` quotient braided for `n ≥ 3` (`B_n`, `𝓁 = 4`) | `B₃`, long `α₁, α₂` | `ℓ_long = 1`, `ℓ_short = 2`; `χ(α₁,α₂) = ζ^(−2) = −1` | braided; Lentner2014 line 1130 says `n ≥ 3` | C01 (numbering) |
| same, degenerate `n = 2` | `B₂`, `𝓁 = 4`, generators `E_long`, `E_short^(2)` | `χ(α_l, 2α_s) = ζ^(−4) = 1`; self `ζ⁴ = 1`, `ζ⁸ = 1` | unbraided, as "`n ≥ 3`" and the `B₂` Check say | none |
| 5.4: `C_n` at `𝓁 = 4`, quotient `B_n` not marked braided | `ℓ_short = 2`, `ℓ_long = 1` | `χ(2αᵢ,2αⱼ) = ζ^(−4) = 1`; `χ(2α_(n−1), α_n) = ζ^(−4) = 1`; self `ζ⁸`, `ζ⁴` = 1 | unbraided; Lentner2014 line 1132 says "no" | none |
| 5.4: `F₄` at `𝓁 = 4` braided | long `α₁, α₂`, `d = 2` | `ℓ = 1`; `χ = ζ^(−2) = −1` | braided; line 1134 says "yes" | none |
| 5.4: `G₂` quotient braided at `𝓁 = 6` only | `ℓ = (3,1)` | `χ(3α₁,α₂) = ζ^(−9)`: `−1` at `𝓁 = 6`, `1` at `𝓁 = 3`; self `ζ¹⁸`, `ζ⁶` = 1 | true; line 1136 says "`𝓁 = 6`" | none |
| 5.4: `G₂` at `𝓁 = 4`, quotient not marked braided | `ℓ = (2,2)` | `χ(2α₁,2α₂) = ζ^(−12) = 1`; self `ζ⁸`, `ζ²⁴` = 1 | unbraided; line 1137 says "no" | none |
| 5.1 (sampled, rested on): `ℓᵢ = L/gcd(L, dᵢ)` against Lentner's `𝓁/gcd(𝓁, 2dᵢ)` | `G₂` and `B_n` at `𝓁 = 4` (`L = 2`) | `G₂`: `(2,2)` both ways; `B_n`: short `2 = 4/2`, long `1 = 4/4` | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | KacMoody §0.1 | yes, on main | yes | every symmetrizer of an indecomposable datum is a positive rational multiple of any other; used for `d = c · d_norm` |
| 5.4 | HopfologicalAlgebra Layer 7 §7.3 | yes, on main | yes | bicharacter-braided graded ambient, Yetter–Drinfeld modules, finite diagonal Nichols algebras and bosonization, which is the ambient of the sequence |

- Source locators checked against the text (14): Lentner2014 Theorem 5.4 (lines 106–114, 882–890), its remark and proof vi) (lines 891–901, 1045–1071), Theorem 6.1 (line 1116) and its rows at lines 1129, 1130, 1132, 1134–1137, line 1162, Definition 2.3 (line 192), Lemma 2.5 (lines 215–250), the normalization (line 168); McGerty2006 lines 335–339 and 343.
- Seeded sample: none of the 15 sampled targets lies in the changed passage. 5.1, on which the changed text rests, was checked (McGerty2006 lines 335–343, Lentner2014 Definition 2.3).
- Merge base against head: 9 layers, none removed or retitled; no heading and no Lean declaration changed; no file outside the folder except the pull request's own fingerprint record.
- Cross-roadmap: two supplier citations resolved on main (table above). No roadmap on main cites §5.4. The other open revision of this roadmap touches only §3.2 and merges cleanly.
- Automatic checks: every check passed. Dependency check: "depcheck: 86 roadmaps, 343 edges, 0 problem(s)". Section check: "sections: 0 finding(s) against afdb92ce547f".
- Elaboration of `Suggested.lean` (unchanged by the pull request): 16 `sorry` warnings, no errors, no other warnings.
- Fingerprint: §5.4 is recorded `strengthened` and the check reads it so. That is right: the braided structure of the `G₂` kernel and the braided marking of the `C_n` quotient change what must be proved.
- Filed text: none found. `metadata.toml` has `core = true` (math.RT).

Overlap check: read QuantumGroupsAtRootsOfUnity, KacMoodyPartII and KacMoody (main; their open revisions are revisions of these), and searched every open and main roadmap for Lentner's sequence and small quantum groups. QuantumGroupsAtRootsOfUnity leaves quantum Frobenius to this roadmap and consumes only 5.1 and 5.3 of Layer 5; nothing shared.

Source independence: changed passages only, 2 passages compared with 1 source (Lentner2014 §§5–6, Lemma 2.5), none shared; largest share of the README's locators McGerty2006, 22 of 104 key citations (Lentner2014 21); contents not compared (no layer added, removed or reordered).

Research link: §5.4 states Lentner's Frobenius sequence for Lusztig's divided-power quantum groups at every root of unity (Lentner 2016), which extends Lusztig's quantum Frobenius (Lusztig 1990, 1993) and McGerty's Hall-algebra construction (McGerty 2010) to the small orders they exclude. This rests on the README's Summary and Lentner2014 §1 and §6.

Scope: mainstream mathematics — a correction adding no target. Lentner, Commun. Contemp. Math. 18 (2016), no. 3, 1550040 (verified via Crossref); McGerty, Duke Math. J. 154 (2010) (Project Euclid record); Lusztig, Introduction to Quantum Groups, Birkhäuser 1993. No author matches the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- The published version of Lentner2014 (Commun. Contemp. Math. 18 (2016)) was not read; the numbering of Theorems 5.4 and 6.1 and of Lemma 2.5 was checked in arXiv v4 only.

## Source issues

- **Misprint** in Lentner2014 at Theorem 6.1, p. 25: the display gives every kernel as `u_q(g(0), Λ)⁺`, which in the exotic row (`G₂`, `𝓁 = 4`, `g(0) = A₃`) has the wrong parameter; it should be `u_(q̄)(A₃)⁺`, as Theorem 5.4 and its proof (p. 23) give; affects a stated result.
- **Misprint** in Lentner2014 at the proof of Theorem 6.1, p. 26: the exotic case is written `G₂, q = ±1`; it should be `q = ±i`; affects nothing.
- **Misprint** in Lentner2014 at the proof of Theorem 5.4, step c) ii), p. 24: the `G₂` orders are written as a cube root and a "sixth root of 2"; it should be a primitive sixth root of unity; affects nothing.

## For the human reviewers

- none
