# Review of SpecialFunctionsSpheroidal (pull request #3535 at 8a0e6c7)

**Verdict:** accepted

**Summary.** Accepted: the change replaces three local copies (`𝗃_n`, `𝗒_n`, Euler's integral) by Tau Ceti's definitions, whose bodies at the pin are the same, and cites Tau Ceti's Abel identity for the three Wronskian arguments, where I checked that each equation is in the Sturm–Liouville form the library theorem needs with the `p` the README names. The remaining format note of the previous review (the `*Needs:*` lines of 6.3 and 6.4) is repaired and no repair introduced a problem. One format note, not blocking; the point for the human reviewers is unchanged.

## N01 — Abel's identity is cited by its file only

In 2.4, 3.1, 6.3, the scope section and the supplier contracts, the identity is named by `TauCeti/Analysis/ODE/Wronskian.lean`, a file that holds seven theorems. The one used is `TauCeti.mul_wronskian_eq_of_sturmLiouville` (constancy of `p (f g′ − f′ g)` on an open preconnected set); naming it, as the other Tau Ceti contracts name theirs, would let a reader find it at once.

## Previous findings

- N01 — repaired: 6.3 now ends "*Needs:* SpecialFunctionsBessel 3.2; Tau Ceti `TauCeti/Analysis/ODE/Wronskian.lean` (Abel's identity); 6.1 and 6.4", and 6.4 "*Needs:* SpecialFunctionsBessel 3.2; 4.5 and 6.1"; the chain 6.3 → 6.4 → 6.1, 4.5 has no back edge.
- Question on Falloon–Abbott–Wang (5) — answered in the text: the References now say "Equation numbers and pages are those of the journal version; the arXiv preprint math-ph/0212051 numbers its equations differently". The journal version remains unread (below).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1 (a), Abel for the factor equation with `p = (1 − z²)^{m+1}` (changed) | factor equation of 2.2 times `(1 − z²)^m`; `m = 0` | `p′ = −2(m+1)z(1 − z²)^m`, the first-order coefficient; `q = (λ − m(m+1) + γ²(1 − z²))(1 − z²)^m`; `m = 0`: `p = 1 − z²`, Legendre form; `p(1) = 0` | matches `mul_wronskian_eq_of_sturmLiouville` on `V = ℂ`; constant is `0` | none |
| 2.4 eigenvalue functions `F_j` (changed) | domain of the two solutions | disc `|z| < 1` lies inside `|z − 1| < 2`, so `V` is the unit disc, open and convex; `0 ∈ V` | constancy holds on `V`; `F_j` is the value at `0` | none |
| 6.3 `𝒲{S^{m(1)}_n, S^{m(2)}_n} = 1/(γ(z² − 1))` (route changed) | 30.2.1 as `((1 − z²)w′)′ + q w = 0`; limit `z → ∞` | `p = 1 − z²`, `p′ = −2z`; `{|z| > 1}` open, connected; `𝒲_z{𝗃_n(γz), 𝗒_n(γz)} = γ·(γz)⁻² = 1/(γz²)`, so `(z² − 1)𝒲 → 1/γ` | agrees with the statement | none |
| Radial `ψ^{(j)}_k` over Tau Ceti's `𝗃_k`, `𝗒_k` (changed) | bodies at the pin against the removed copies and SpecialFunctionsBessel on main; `n = 0` | `(√π/2)(z/2)ⁿ 𝐅₀(n + 3/2)(−(z/2)²)` and `(−1)^{n+1}(√π/2)(z/2)^{−n−1} 𝐅₀(½ − n)(−(z/2)²)` in all three; pin proves `𝗃₀ = sin z/z`, `𝗒₀ = −cos z/z`; same `zpow` junk at `0` | same object | none |
| `IsEulerContinuation` over `Complex.eulerIntegral` (changed) | body at the pin against the removed copy and SpecialFunctionsLegendre on main | `(Γ(b)Γ(c − b))⁻¹ ∫₀¹ t^{b−1}(1 − t)^{c−b−1}(1 − zt)^{−a} dt` in all three, same order of factors | same object | none |

The rows for the untouched statements stand as in the previous review, of `b6962eb`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, radial functions | SpecialFunctionsBessel Conventions, 3.1 | yes, on main | yes: the four definitions and 10.47.1–10.47.17 | bodies equal Tau Ceti's |
| 2.4 | AsymptoticExpansions §10.3 | yes, on main | yes: regular singularities | unchanged citation |
| 3.1 | SpecialFunctionsLegendre 1.4, 2.1, 2.4 | yes, on main | yes: recurrences, polynomials, orthogonality | unchanged citation |
| 3.1 | SpecialFunctionsMathieu Conventions | yes, on main | yes: `nthLeast` with the same recursion | unchanged citation |
| 3.1 | AsymptoticExpansions §10.3 | yes, on main | yes | unchanged citation |
| 6.1 | SpecialFunctionsBessel 3.1, 3.2 | yes, on main | yes: 10.49.2–10.49.13, 10.51.1–10.51.6 | |
| 6.3 | SpecialFunctionsBessel 3.2 | yes, on main | yes: `𝒲{𝗃_n, 𝗒_n} = z⁻²` (10.50.1) | |
| 6.4 | SpecialFunctionsBessel 3.2 | yes, on main | yes: the finite sums | |
| supplier contracts | SpecialFunctionsLegendre 1.1 | yes, on main | yes: `ferrersP` over a local `eulerIntegral` with Tau Ceti's body | |

- Source locators checked against the text: none new in the change; the sampled sections 2.4, 6.1, 6.3 and 6.4 fall in it through routes and `*Needs:*` lines only, checked above against the library and the suppliers.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.mul_wronskian_eq_of_sturmLiouville` and `TauCeti.hasDerivAt_mul_wronskian_of_sturmLiouville` (`TauCeti/Analysis/ODE/Wronskian.lean`), `Complex.sphericalBesselJ`, `Complex.sphericalBesselY` with `sphericalBesselJ_zero_eq_sin_div`, `sphericalBesselY_zero_eq_neg_cos_div` (`TauCeti/Analysis/SpecialFunctions/Bessel/Spherical.lean`), `Complex.eulerIntegral` (`TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Basic.lean`). Tau Ceti at the pin has no spherical Hankel function, no Ferrers function and no `nthLeast`, so the remaining local copies duplicate nothing there.
- Cross-roadmap citations resolved: 9 (table above), all on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SpecialFunctionsSpheroidal/Suggested.lean` gives 31 `sorry` warnings and the output of the thirteen `#check` lines, no error; no `set_option`; elaborated types of the touched declarations compared with the README (the two Hankel functions `ℕ → ℂ → ℂ`, `IsEulerContinuation`, `integral_exp_mul_ferrersP`): no binder lost, nothing changed.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the roadmap folder against the base.
- Pull request text: read against this head; it names the three Tau Ceti definitions, Abel's identity, the two new imports, the pins (Lean 4.37.0-rc1, Mathlib `9a422c5`, Tau Ceti `f98bd9c`, as in the manifest) and the counts (31 admitted theorems, 2 proved checks, 19 owned definitions, 6 local copies: 58 declarations); nothing contradicted or unstated.

Overlap check: read SpecialFunctionsMathieu, SpecialFunctionsLegendre, SpecialFunctionsLame, SpecialFunctionsBessel (as in the previous review; the change moves three definitions to Tau Ceti and touches no owned object); nothing shared.

Source independence: changed passages only; 6 passages compared with 1 source (DLMF §§30.2, 30.11) and the library file's docstrings, none shared beyond formulas; largest share DLMF, about 70 of 115 locators; the diff adds, removes or reorders no layer, so the contents comparison stands: independent. Osipov–Rokhlin–Xiao, Kristensson, Lebedev, Temme and Courant–Hilbert could not be read.

Research link: Layer 7 is the Slepian–Pollak time–band limiting theory in the form of Osipov–Rokhlin–Xiao (2013); Layers 2–6 are the Meixner–Schäfke theory as in DLMF Chapter 30 (Volkmer) and Falloon–Abbott–Wang (2003). Rests on the README's sources and DLMF §§30.11, 30.15.

## Not verifiable

- Osipov–Rokhlin–Xiao (Springer, 2013): paywalled; its theorem, equation and page locators unchecked, as in the previous reviews.
- Kristensson (Springer, 2010) §§8.6.2–8.6.3; Lebedev §8.6; Temme §10.2.5; Courant–Hilbert Vol. I Ch. IV §8.3: no legal copy read.
- Falloon–Abbott–Wang, journal version: paywalled; only arXiv v1 was read (in the earlier review), so the new sentence that the README's equation numbers and pages are the journal's, and that (5) there has the wrong denominator, is unchecked.

Automatic checks set aside as false positives: the section comment "Library declarations consumed" at the end of `Suggested.lean` was reported as a header with no declaration under it; it is followed by thirteen `#check` lines that pin library declarations, which the form rules allow.

## Source issues

- **Error** in DLMF at 30.11.6, §30.11(iii): the source says the error term for `j = 1, 2` is of order `z⁻²` times the exponential of `|Im z|`; it should be the exponential of `|Im(γz)|`, since `ψ_n^{(3,4)}(γz)` have that size; affects a stated result.
- **Gap** in DLMF at 30.8.7–30.8.8, §30.8(i): the source says the two coefficient ratios have the stated limits as `k → ∞` with no condition on `γ²`; it should be for `γ² ≠ 0`, since at `γ² = 0` the coefficients and `A_k` vanish; affects a stated result.
- **Gap** in DLMF at 30.11.4, §30.11(i): the source says the sums `A^{±m}_n(γ²)` are nonzero without argument; it should be supported by a proof or reference (for `A^{−m}_n` the value of the entire factor at `1` gives one); affects the proof.

## For the human reviewers

- Licence: the description says much of DLMF Chapter 30 is formalised in the author's own repository `bjbraams/lean-DLMF` (`DLMF/Spheroidal/`, Apache 2.0) and that no code is copied; `TauCetiRoadmap/SpecialFunctionsSpheroidal/Suggested.lean` was not compared with that repository.
