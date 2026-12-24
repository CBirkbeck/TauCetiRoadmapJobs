Triage (claude) of REPORT-SpecialFunctionsTheta~3 at 48a0805
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SpecialFunctionsTheta/README.md`, Layer 6, target
6.6 (README lines 803–807), defines `φ_{m,n}(z|τ) = cₙ θₘ(z|τ)/(cₘ θₙ(z|τ))` for `m ≠ n` in
`{1, 2, 3, 4}`, with `c₁ = θ₁′(0|τ)` and `cⱼ = θⱼ(0|τ)` for `j = 2, 3, 4`, and says that these
twelve functions "are the Jacobi elliptic functions of `u = zθ₃²(0|τ)` with modulus `k`". Read
with the definition just given, this asserts `φ_{m,n}(z|τ) = pq(zθ₃²(0|τ), k)` for all twelve
pairs, where `1, 2, 3, 4` correspond to Glaisher's letters `s, c, d, n`. The anchor is on main at
README line 805, unchanged from the commit the reporter read. `Suggested.lean` pins nothing for
6.6.

**Checked by hand: the assertion fails for the six pairs with an index `1`.** Write
`A = θ₃²(0|τ)` and `z = u/A`. The Jacobi functions as theta quotients (Whittaker–Watson §21.61;
DLMF 22.2.4–22.2.6, with `ζ = πu/(2K) = u/A`) are

- `sn u = (θ₃(0)/θ₂(0)) · θ₁(z)/θ₄(z)`,
- `cn u = (θ₄(0)/θ₂(0)) · θ₂(z)/θ₄(z)`,
- `dn u = (θ₄(0)/θ₃(0)) · θ₃(z)/θ₄(z)`.

From the roadmap's definition, `φ_{2,4} = θ₄(0)θ₂(z)/(θ₂(0)θ₄(z)) = cn u` and
`φ_{3,4} = θ₄(0)θ₃(z)/(θ₃(0)θ₄(z)) = dn u`, so the pairs without the index `1` are right. But

    φ_{1,4}(z|τ) = θ₄(0) θ₁(z) / (θ₁′(0) θ₄(z)) = θ₁(z) / (θ₂(0) θ₃(0) θ₄(z)) = sn(u)/A,

using `θ₁′(0|τ) = θ₂(0|τ)θ₃(0|τ)θ₄(0|τ)`, which is the roadmap's own target 4.3 (README line
495). The reason is the normalisation: `φ_{1,n}(z) ~ z` as `z → 0`, while `sn u ~ u = Az`. In
general, with `a₁ = A` and `a₂ = a₃ = a₄ = 1`,

    pq(Az, k) = (a_m/a_n) · φ_{m,n}(z|τ),

so `sq(Az) = A φ_{1,n}(z)` and `ps(Az) = A⁻¹ φ_{m,1}(z)` for `m, n ∈ {2, 3, 4}`, and
`pq(Az) = φ_{m,n}(z)` only when neither index is `1`.

**The roadmap contradicts itself.** The second check of 6.6 (README line 814) is
`φ_{4,1}(π/2|i) = θ₃²(0|i) = 1.18034…`. I verified it from the definition:
`θ₄(π/2) = θ₃(0)`, `θ₁(π/2) = θ₂(0)`, so `φ_{4,1}(π/2|τ) = θ₂θ₃θ₄·θ₃/(θ₄·θ₂) = θ₃²(0|τ)`. Under
the anchor's reading it would be `ns(u)` at `u = (π/2)θ₃²(0|i) = K`, and `ns(K) = 1 ≠ 1.18034…`.
So the check is right and the sentence is wrong; the correction keeps the definition and the
checks.

**Read in the pinned Tau Ceti (rev of `lake-manifest.json`).**
`TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Neville.lean`, lines 87–100: `nevilleTheta`
has `θ_s(u|τ) = θ₃²(0|τ) θ₁(ζ|τ)/θ₁′(0|τ)` and `θ_p(u|τ) = θⱼ(ζ|τ)/θⱼ(0|τ)` for `p = c, d, n`,
with `ζ = u/θ₃²(0|τ)`, and `jacobiGlaisherTau p q τ u = nevilleTheta p τ u / nevilleTheta q τ u`.
Dividing gives `jacobiGlaisherTau p q τ (Az) = (a_p/a_q) φ_{p,q}(z|τ)` directly, the same factor
as above. So against the Jacobi functions Tau Ceti already has, the anchor's statement is false
whenever exactly one index is `1`.

**From the reporter (data, not relied on for the verdict).** The linked pull request states the
same factor and the same counterexample at `τ = i`, `z = π/2`, `(p, q) = (n, s)`, and names
theorems `jacobiGlaisherTau_jacobiThetaThree_zero_sq_mul` and `combinedTheta_n_s_pi_div_two`;
those declarations are newer than the pin and I did not elaborate them. The verdict rests on the
computation above and on the pinned definitions.

Not a convention choice: the constants `cⱼ` are fixed in the same sentence (and by DLMF
20.11.6–20.11.8, which the item cites), and with them the identification without a factor is
false. Right in substance (the `φ_{m,n}` are the Jacobi functions up to a constant), imprecise as
written.

## Correction

Layer 6, target 6.6, first item of `TauCetiRoadmap/SpecialFunctionsTheta/README.md` (README
lines 803–807): keep the definition of `φ_{m,n}` and its constants, and replace the clause "which
are the Jacobi elliptic functions of `u = zθ₃²(0|τ)` with modulus `k`" by the identification with
its factor. In substance:

- One definition covers the twelve functions. With `A = θ₃²(0|τ)`, `a₁ = A` and
  `a₂ = a₃ = a₄ = 1`, and the indices `1, 2, 3, 4` read as Glaisher's letters `s, c, d, n`, the
  Jacobi elliptic function `pq` of modulus `k` satisfies `pq(Az) = (aₘ/aₙ) φ_{m,n}(z|τ)` for
  `0 < τ.im`: `φ_{m,n}` is `pq(Az)` when `m, n ∈ {2, 3, 4}`, `φ_{1,n}(z|τ) = A⁻¹ · sq(Az)` and
  `φ_{m,1}(z|τ) = A · ps(Az)`. In Tau Ceti's terms the right side is
  `jacobiGlaisherTau p q τ (Az)`.

The citations of the item stay. The relations of the second item (DLMF 20.11.9) and the four
checks are unaffected: the check `φ_{4,1}(π/2|i) = θ₃²(0|i)` is the case `ns(K) = 1` of the
corrected statement. No other layer and no line of `Suggested.lean` changes. README line 59 and
line 993 ("`sn`, `cn`, `dn` … theta quotients built here") remain true, since they do not claim
the normalisation of 6.6.
