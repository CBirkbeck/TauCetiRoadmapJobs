# Repair report: FIX-DESIGN-HyperkahlerAndQuaternionKahlerGeometryDictionary~3

Review settled: REV-DESIGN-HyperkahlerAndQuaternionKahlerGeometryDictionary~2 (1 finding F01,
2 small corrections C01–C02, 1 format note N01). Files edited: `design/README.md` and
`design/plan.json`. `sources.toml` needed no change: the one new locator, SZ24 (3.5), is in a
source the manifest already records for §5.2. This is a design, so there is no `Suggested.lean`
and no elaboration or `#check` pass applies.

## F01 (P2) — applied

§5.2, last sentence: "the affine monodromy lies in iℝ² ⋊ SL(2, ℝ) (SZ24, Remark 3.10)" →
monodromy (z, w) ↦ P(z, w) + (a, b), P ∈ SL(2, ℝ), (a, b) ∈ ℂ² (SZ24, (3.5)). Re(a, b) is the
affine translation in (x, −y), and (a, b) is imaginary exactly when that translation vanishes
(C_β). Added: a note on the Remark 3.10 slip and the flat-cylinder negative Check. plan.json:
locator, test `cylinder_monodromy`.

## Evidence for F01

- The claim is right. Take the flat cylinder ℂ/ℤ with ω = dx ∧ dy and the trivial ∇, and the
  conjugate pair z = x + iy, w = iz (Re w = −y). Going once around the generator gives
  (z, w) ↦ (z + 1, w + i): the linear part is the identity and the translation is (1, i) ∉ iℝ².
  Another pair (z′, w′) = P(z, w) + c has translation P(1, i) (the constant c cancels because the
  linear part is the identity). Its real part is the first column of P, which is never zero for
  P invertible.
- Where the source goes wrong: SZ24 line 566 gives the affine structure monodromy in ℝ² ⋊ SL(2; ℝ),
  and SZ24 (3.5) (lines 587–605) writes the monodromy of (z, w) with a general translation vector
  (c₁, c₂). Remark 3.10 (line 581) then says √−1ℝ² ⋊ SL(2; ℝ). Taking real parts in (3.5) gives
  (x̃, −ỹ) = P(x, −y) + Re(c₁, c₂). So the real part of the translation is the affine
  translation, which is not zero in general.
- The repaired sentence also holds on a second instance, C_β: the continuation is a rotation and
  has no translation. The rotation fixes the vertex, where Re z = Re w = 0.
- Pattern search: "3.10", "monodromy" and "iℝ" occur nowhere else in the README. The C_β Check in
  §5.2 already shows a rotation with no translation, which agrees with the new sentence. The
  locator in plan.json was the only other place that carried the false claim.

## C01 (small correction) — applied

§4.4: "the connection θ₀ descended from ℍ has curvature ∗d((k − 2)/|x|)" → θ₀ is 1/n on the
generator qi/n, so the connection is nθ₀ (−nθ₀ for the reversed circle), with curvature
±n·∗d(1/(2|x|)) = ∗d((k − 2)/|x|), and R_j pulls ±nθ₀ to its negative. plan.json
`exists_involution` updated. Recomputed in the table below.

## C02 (small correction) — applied

g_𝔹 → g_ℍ𝔹 for the quaternionic ball, in 7 places: §6.2 statement and Check, the planned
RealSemisimpleLieGroups §5.8 statement, plan.json `m_one` and gap detail. §5.8 gained one
sentence: g_ℍ𝔹 is the quaternionic form of ½·g_𝔹 of §5.7 and restricts to it on ℂ^m, with complex
lines of curvature −4 against −2 (Hum26 (2.27)).

## N01 (format note) — applied

References: "not read, " was dropped from the five entries HKLR87, Sal82, Bes87, Nak99 and AH88.
The introductory sentence of the References already says how these works are used.

## Checks run

**Dependency check** (gate, exact output, exit status 0):

    candidate: HyperkahlerAndQuaternionKahlerGeometryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 146 edges, 0 problem(s)

There is no UPWARD or CYCLE line, and the edge count is the same as in the review.

**Plan validator** (`validate_plan` of the design lane): `[]`. 8 layers, 25 targets, 109 tests
(108 before, plus `cylinder_monodromy`), 1 gap (1 for suppliers).

**Citation resolver**: one lead, "RealSemisimpleLieGroups §5.8: RealSemisimpleLieGroups has no 5.8
(checked main, #5417)". This is the planned supplier addition, unchanged from before. I checked
the open pull request it names: it is a metadata change to many roadmaps and does not touch
Layer 5 of RealSemisimpleLieGroups, whose last section there is still §5.7. No Lean name is
reported missing.

**Suggested.lean / `#check` pass**: does not apply at the design stage (there is no Lean file).

**Gate failures listed in the brief**: none.

## Adversarial pass (changed or added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.2 monodromy of a conjugate pair (new) | flat cylinder ℂ/ℤ; C_β; C_(1/2) with the pair centred at p ≠ vertex | cylinder: (z, w) ↦ (z + 1, w + i), Re(1, i) = (1, 0) = holonomy translation of (x, −y) ↦ (x + 1, −y); C_β: (cos·z + sin·w, −sin·z + cos·w), translation 0, vertex at Re z = Re w = 0; shifted C_(1/2): z ↦ −z + 2p, translation 2p with Re 2p = translation of x ↦ −x + 2Re p | true; the old iℝ² claim fails on the cylinder | F01 |
| §5.2 other pairs on the cylinder | P = id, P = (0, −1; 1, 0), P = (2, 0; 0, ½) | P(1, i) = (1, i), (−i, 1), (2, i/2): real parts (1, 0), (0, 1), (2, 0), never 0 | no pair has an imaginary translation | Check added |
| §5.2 sign convention of P in dimension one | S = diag(1, −1), Q ∈ Sp(2, ℝ) | (x̃, −ỹ) = SQS(x, −y) + St; det SQS = det Q = 1, and SJS = −J gives (SQS)ᵀJ(SQS) = J | P ∈ SL(2, ℝ) = Sp(2, ℝ) | none |
| §4.4 connection of the D_k quotient | k = 3 (n = 2), k = 1 (n = 2), k = 0 (n = 4) | generator qi/n, θ₀(qi/n) = 1/n; k = 3: +2·∗d(1/(2abs(x))) = ∗d(1/abs(x)) = ∗d((3 − 2)/abs(x)); k = 1, reversed: −2·∗d(1/(2abs(x))) = ∗d(−1/abs(x)); k = 0, reversed: −4·∗d(1/(2abs(x))) = ∗d(−2/abs(x)); A_(2k−5) potential c + (2k − 4)/(2abs(x)) = c + (k − 2)/abs(x) | true with nθ₀; θ₀ alone gives curvature ∗d(1/(2abs(x))) | C01 |
| §4.4 R_j on ±nθ₀ | q = 1 | (R_j*θ₀)_q(v) = V⟨qjij⁻¹, v⟩ = −V⟨qi, v⟩ since jij⁻¹ = −i; V(qj) = V(q) | R_j*(±nθ₀) = ∓nθ₀ | wording |
| §4.4 Chern numbers | k = 3, k = 1 | standard bundle −1, quotient by μ_n: −n; reversed: +n; 4 − 2k = −2 (k = 3), +2 (k = 1) | matches the case split | none |
| RSLG §5.8 normalisation of g_ℍ𝔹 | m = 1 restricted to ℂ; §5.7 n = 1 | ½·g_𝔹 = abs(dw)²/(1 − abs(w)²)², curvature 2·(−2) = −4; g_ℍ𝔹 restricted to x ∈ ℂ: same formula; Killing: 4(n + 1)·(½g_𝔹) = 2(n + 1)g_𝔹 as in §5.7, and 8(m + 2)g_ℍ𝔹 from B(Y_v, Y_v) = 4(m + 2)·2abs(v)² | consistent with §5.7 | C02 |
| §6.2 m = 1 Check (renamed) | x real 4-ball | g_ℍ𝔹 = abs(dx)²/(1 − abs(x)²)² = ¼·4abs(dx)²/(1 − abs(x)²)², curvature 4·(−1) = −4 | true | symbol only |

## For the maintainer

- No name another roadmap cites has changed. The symbol g_ℍ𝔹 is prose, not a Lean name. When
  the package stage writes the RealSemisimpleLieGroups §5.8 unit, it should use g_ℍ𝔹 and keep the
  normalisation sentence, so that it does not clash with §5.7's g_𝔹.
- The design's single gap (RealSemisimpleLieGroups §5.8) is unchanged apart from the symbol. No
  supplier addition is written at the design stage.
- No new construction was added, so ownership against open pull requests did not need a new
  search. The review's duplication audit stands.
- SZ24 Remark 3.10 has the slip F01 found. The README now says so in §5.2, next to the general
  form taken from SZ24 (3.5).
- No suspicious instruction was found in the review text.
