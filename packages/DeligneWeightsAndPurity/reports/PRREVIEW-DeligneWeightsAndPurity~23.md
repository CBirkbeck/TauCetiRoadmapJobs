# Review of DeligneWeightsAndPurity (pull request #9893 at 17cf8a3)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 15 changed lines since `10d011f`. Accepted: the arithmetic-Frobenius trace and eigenvalue statements, their proof route and Checks, the relevant source sample, supplier citations and consumer interface were checked, and the automatic checks and elaboration pass. Two small corrections remain in the dependency lists, neither blocking; there are no format notes or outstanding questions for human reviewers.

## C01 — The layer's dependency summary omits the trace-formula supplier used by §4.8

A reader scheduling Layer DWP.4 from its Dependencies paragraph misses the final input to the added section. In `TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, line 1003, the paragraph ends with “§§1.10 and 7.10 for the applications of §4.4”; §4.8's trace formula instead comes from InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3, which its own needs line correctly names. Append “§4.3 and InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 for §4.8.” Previous C01: not repaired; the omission remains nonblocking because the section-level dependency is present.

## C02 — The needs list does not explicitly identify the existing transpose result and rational realization used by the route

The direct inputs would be clearer without asking the reader to recover them through other dependencies. In `TauCetiRoadmap/DeligneWeightsAndPurity/README.md`, line 986, “`g^*` on `Hⁱ` is the transpose of `q^(−d)·Φ^*` on `H^(2d−i)`” is §0.16(i), with the two cohomological degrees as the paired spaces and multiplier `q^(−d)`. EtaleCohomologyFoundations §F.2.2, line 880, states the field-extension comparison with torsion stalks; passage to rational coefficients uses §F.4.5, line 1653. Add §0.16 and EtaleCohomologyFoundations §F.4.5 to the needs list at line 995. Previous C02: not repaired; both inputs exist, and rational realization is already a transitive prerequisite through §§F.5, F.6 and F.10.2b, so this is not a supplier gap.

## Verified sound

The previous report contained no blocking findings. Its two small corrections are checked above against the unchanged passages. No target, source or section has changed since that review; its Scope line is carried below.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §4.8 trace; Check 1 | `ℙ¹/𝔽₂` | `1 + 1/2 = 3/2`; `#ℙ¹(𝔽₂)/2 = 3/2` | pass | none |
| §4.8 trace | `ℙ²/𝔽₂`; `ℙ¹ × ℙ¹/𝔽₂` | `1+1/2+1/4 = 7/4`; `7/4`. Product: `1+2/2+1/4 = 9/4`; `9/4` | pass | none |
| §4.8 trace; Check 2 | `E: y²+xy=x³+x²+1` over `𝔽₂` | `#E=2`, `a=1`, `αβ=2`; `1−(1/α+1/β)+1/2 = 1`; `#E/2=1` | pass | none |
| §4.8 eigenvalue clause | `H²(ℙ¹)`; `H¹(E)` | `abs(1/2)=2⁻¹`; `abs(1/α)=abs(1/β)=2^(−1/2)` | pass | none |
| §4.8 Check 3, zero dimension | `Spec 𝔽₄/𝔽₂` | Swap matrix: trace `0`, eigenvalues `±1`; point count `0`; both moduli `1=2⁰` | pass | none |
| §4.8 Check 3, disconnected | `ℙ¹ ⊔ ℙ¹` over `𝔽₂` | Top cohomology rank `2`; trace `2+2/2=3`; point count divided by `2` is `6/2=3` | pass | none |
| §4.8, components permuted | `ℙ¹_(𝔽₄)` viewed over `𝔽₂` | `H⁰`: swap; `H²`: half-swap; traces `0,0`; `#X₀(𝔽₂)/2=0` | pass | none |
| §4.8, boundary cases | Empty scheme; `Spec 𝔽₂` | Empty: `0=0/2^d`, no eigenvalues; point: `1=1/2⁰`, eigenvalue modulus `1` | pass | none |
| §4.8, pure-dimension hypothesis | `Spec 𝔽₂ ⊔ ℙ¹/𝔽₂` | Trace `2+1/2=5/2`; using `d=1` would give point count `4/2=2` | excluded correctly | none |
| §4.8, projectivity hypothesis | `𝔾_m/𝔽₃` | Ordinary cohomology eigenvalues `1,1`: trace `0`; point count divided by `3` is `2/3` | excluded correctly | none |
| §4.8, wrong Frobenius; Check 1 | Geometric Frobenius on `ℙ¹/𝔽₂` | Trace `1+2=3`, whereas the asserted arithmetic value is `3/2` | Check distinguishes | none |
| §4.8, extension to `Ω` | `ℙ¹`, `k̄ ⊂ Ω` | Degree `0,2` dimensions `1,1` over either field; arithmetic eigenvalues `1,1/2` on both sides | pass | none |
| §4.8, scheme-map identity | Affine tensor `x ⊗ a` | `Φ^#g^#(x⊗a)=x^q⊗a^q=g^#Φ^#(x⊗a)=F_X^#(x⊗a)` | pass | none |
| §4.8, inverse action | `H²(ℙ¹/𝔽₂)` | `g^*Φ^*=(1/2)·2=1=F_X^*`; inverse eigenvalue is `1/2` | pass | none |
| §4.8, twist and trace map | `μ_(ℓⁿ)`; top cohomology of two projective lines | `τ(ζ)=ζ^q`; twist `−d` scales by `q^(−d)`; trace sends `(u,v)` to `u+v`, with the same scaling | pass | none |
| §4.8, perfect pairing and transpose | `ℙ¹/𝔽₂`, degrees `0,2` | Pairing matrix `[1]`; `tr(g^* on H⁰)=1=(1/2)tr(Φ^* on H²)` | pass | C02: cite input |
| §4.8, alternating sum | `E/𝔽₂`, `d=1` | Arithmetic trace `1`; geometric trace `1−1+2=2`; `2⁻¹·2=1`; parity `i≡2−i mod 2` | pass | C01: list supplier |
| §0.16(i), input identified by C02 | `B(x,y)=xy`, `F=2`, `F′=3`, `c=6` | `B(2x,3y)=6xy`; transpose scalar `6/2=3` | pass | cite from §4.8 |
| §4.3, applicable seeded target | `ℙ¹/𝔽₂`; the elliptic curve above | Geometric degree-two root `2=2^(2/2)`; degree-one roots have modulus `√2=2^(1/2)` | pass | none |
| Consumer §3.8(a), arith | `ℙ¹/𝔽₂`, `i=2` | `abs(1/2)²=1/4=2⁻²`; sum through degree `2` equals `3/2` | pass | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.8 | EtaleCohomologyFoundations §F.2.2 | yes, main, line 876 | yes, separably closed field-extension invariance | finite coefficients; realization as in C02 |
| 4.8 | EtaleCohomologyFoundations §F.5 | yes, main, line 1922 | yes, proper duality, including adic realization | smooth projective schemes meet its domain |
| 4.8 | EtaleCohomologyFoundations §F.6 | yes, main, line 2004 | yes, smooth purity and higher-dimensional Poincaré duality | includes compatibility with arbitrary base change |
| 4.8 | EtaleCohomologyFoundations §F.10.2 | yes, main, line 1398 | yes, absolute/geometric/arithmetic Frobenius comparisons | constant coefficients retain their canonical identification |
| 4.8 | EtaleCohomologyFoundations §F.10.2b | yes, main, line 1788 | yes, adic realization and twist compatibility | supplies the rational Frobenius comparison |
| 4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, main, line 196 | yes, rational constructible trace formula | take constant coefficients, `r=1`; properness identifies `H_c` with `H` |

Downstream use: FunctionFieldLeadingTermsPartIV §3.8(a), arith, 6 clauses: finite ground field → §4.8; smooth projective pure dimension → §4.8; arbitrary algebraically closed extension → §4.8 and EtaleCohomologyFoundations §F.2.2 through §F.4.5; the semilinear map over the identity → §4.8's `g`; alternating trace divided by `q^d` → §4.8, truncated using EtaleCohomologyFoundations §F.3.0; squared complex root modulus → §4.8's all-conjugates eigenvalue assertion. These suppliers cover the consumer's stated hypotheses.

The unchanged headlines are the abelian-variety Weil estimate, finite-field zeta rationality, smooth projective purity, direct-image weight bounds, geometric semisimplicity and hard Lefschetz. The addition changes neither their statements nor the five admitted Lean targets. Rational adic Frobenius cohomology needed for §4.8 remains unavailable at the pins; the module docstring's DWP.4 limitation applies. No new Lean declaration or stand-in was added.

- Source locators checked: WI Lemme (1.7), p. 276, and (2.3)–(2.6), pp. 281–282; WII Corollaire (3.3.9), p. 207; Lau Corollaire (4.1.3.1), p. 204. The latter was obtained legally through Numdam and is now verified. The other seeded targets are untouched and unaffected, except §0.16's pairing input checked above.
- Library declarations opened at the pins: `Scheme.ellAdicSheaf` and `Scheme.EllAdicCohomology`, `Mathlib/AlgebraicGeometry/Sites/ElladicCohomology.lean`, lines 62 and 74 (integral pro-étale cohomology); `TauCeti.smallEtaleGaloisAction`, `TauCeti/AlgebraicGeometry/Sites/Etale/Galois/Cohomology.lean`, line 74 (abelian-sheaf action). Neither is the rational finite-dimensional Frobenius module required here.
- Supplier citations resolved: all 6 in the table; also opened internal §§4.3 and 0.16 and the rational-realization input §F.4.5. No added list or contents lines require review.
- Record and scope: one insertion of 15 lines, no deletions or replacements; all 11 layers and existing items remain under their ids. §4.8 follows §4.7 before Examples. No fingerprint transition; `core = true`; no change outside the three authorized roadmap folders.
- Automatic checks: all passed at this head, including the targeted build and supplier-gap check. Independent dependency run: `depcheck: 168 roadmaps, 1157 edges, 0 problem(s)`. Independent section run: `sections: 0 finding(s) against 10d011f5fe4c (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` passes with exactly 5 `sorry` warnings. A scratch copy with `#check @...` for all 10 declarations also passes; needed theorem binders remain. `primitivePiece` needs no finite-dimensionality assumption to define a submodule; both Lefschetz theorems retain it. No signature changed.
- Pull-request prose: “new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes” accurately describes this folder. No target, declaration, supplier or existing section was removed or renumbered.
- Filed text: none found.

Overlap check: read LefschetzPencilsAndVanishingCycles on main and #6810/#7211, EtaleDualityAndPerverseSheaves on main and #6792/#3027/#4629, WeightsInEtaleCohomology on main, and WeilConjectures §2.1 and its ownership section. Weights and absolute purity belong to DeligneWeightsAndPurity; the perverse extension belongs to EtaleDualityAndPerverseSheaves; pencils and nearby cycles belong to LefschetzPencilsAndVanishingCycles; arithmetic applications belong to WeightsInEtaleCohomology. WeilConjectures imports the pairing for its functional equation and does not state §4.8's arithmetic trace. Searches of main, open heads, board packages and pinned libraries found no competing owner of the added statement. The other changes to this folder, #6810 and #9167, contain no §4.8; #9167 adds §0.20. No dropped citation or conflicting addition affects this folder. The separate SchemeAndStackFoundations addition is outside this folder's review.

Source independence: changed passages only; 6 passages compared with WI and WII, with no copied expression or reused source material. The cited §4.3 was also compared with Lau. Largest share: WII, 147 of 222 linked source citations. The added route treats arithmetic pullback, arbitrary algebraically closed extensions and disconnected schemes in its own words. Arrangement comparison is inapplicable: no layer was added, removed or reordered.

Research link: Deligne's Weil I (1974), §§1–2, and Weil II (1980), (3.3.9), supply purity and the duality relation underlying §4.8. The consumer README uses its arithmetic form for FunctionFieldLeadingTermsPartIV §3.8's two main terms on the route to the function-field Birch–Swinnerton-Dyer formula. This rests on the sources and consumer text read here.

Scope: mainstream mathematics — §4.8 is the arithmetic-Frobenius form of Weil I (2.4)–(2.6) with §4.3 (Weil I (1.7), Weil II (3.3.9)); Weil I is Publ. Math. IHÉS 43 (1974), Weil II Publ. Math. IHÉS 52 (1980), verified from the Numdam texts; the pull request's author wrote neither.

## Filed text

Filed text: none found.

## Not verifiable

- none within the changed or affected passages.

## Source issues

- none

## For the human reviewers

- none
