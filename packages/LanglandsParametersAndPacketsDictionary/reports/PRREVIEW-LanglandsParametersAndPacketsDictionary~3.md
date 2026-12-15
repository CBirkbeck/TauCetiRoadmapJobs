# Review of LanglandsParametersAndPacketsDictionary (pull request #6318 at cf3b7d7)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. The previous finding is repaired: the continuation of the Asai L-functions, their nonvanishing on `Re(s) = 1` and the pole dichotomy are now a target of §7.2, with the Eisenstein series, intertwining operators and their regularity on the unitary axis cited from AutomorphicSpectralTheory, and AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 keeps only the Asai factors and the factorization; the route and the orders at `s = 1` were recomputed and hold. Two small corrections, neither blocking (the local steps of the route in §7.2 carry no locator; one sentence of the description). One point is left for the human reviewers.

## C01 — The local steps of the route for (i) in §7.2 have no locator, and the theorems the cited paragraph rests on are not in the References

An implementer of (i) meets three local statements that the route asserts and that no cited section states: that the constant term on vectors spherical outside S is `L^S(s, μ, As)/L^S(s + 1, μ, As)` times local operators; that the Jacquet integral of the spherical vector at `v ∉ S` is `L_v(s + 1, μ, As)^{−1}` times the spherical Whittaker value; and that "at a place of S some section has a nonzero integral at any given s" (lines 1104–1119). AutomorphicSpectralTheory §2.5 gives the factorization of the global operator with an Euler-product scalar, not its identification with Asai factors on a unitary group; its §2.16 computes spherical scalars only for everywhere-unramified `GLₙ` over function fields; AutomorphicLFunctionsAndLocalFactors §AL.3.4.2 is about `GL_n`. The third statement is also used on the line `Re(s) = 0`, outside the convergence chamber in which the route unfolds the coefficient, so it presupposes that the local integrals at S continue holomorphically there, which the route does not say. The source cited for (i), Flicker's paragraph after the Theorem on p. 297, proves none of this: it refers to Theorems 4.1 and 5.1 of a paper of Shahidi (flicker-twisted-tensors lines 129–132), which the README names only as "Shahidi's argument" and does not list.

These are steps of a target this roadmap owns, and the statement (i) is the published one (Mok, p. 36, also takes the nonvanishing from Shahidi), so nothing stated is unsupported. Smallest change: say in the route that the two unramified computations and the holomorphy and nonvanishing of the local integrals at the places of S (at a section supported in the open cell) are proved as part of this target, and add Shahidi's paper to the References with the two theorem numbers Flicker gives.

## C02 — The description says nothing else changes in the supplier folders, but a reference entry is added

The description says of the two supplier additions: "each is a new section at the end of a layer, cited from this roadmap, and nothing else in those folders changes". The head also appends an entry for Mok's memoir to the References of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md` (its last line). The right text: "… and nothing else in those folders changes except a reference entry for Mok added to the References of AutomorphicLFunctionsAndLocalFactors".

## Deferred findings

- D01 — stands
- D02 — resolved: the merge-order block now reads "No open pull request must merge before this one" and lists #3027 only among pull requests changing shared folders.

## Previous findings

- R01 — repaired: §7.2 now states "(i) both `L^S(s, μ, As^±)` continue meromorphically to ℂ and have no zero on the line `Re(s) = 1`" with *Needs:* AutomorphicSpectralTheory §§1.2–1.15a, 2.4, 2.5; §AL.4.1.3 keeps the factorization only (see C01).
- C01 — not repaired: deferred (D01)
- C02 — not repaired: deferred (D02); the block has since changed and D02 is resolved.
- C03 — repaired: the description says "`Suggested.lean` declares nothing" and "succeeds with no warnings".
- C04 — repaired: the five References entries end "the page numbers cited are those of the arXiv version"; §AL.4.1.3 cites Mok by "arXiv 1206.0882v5".
- C05 — repaired: §4.1 cites "(1.1), p. 1, p. 2, (1.2), p. 3, and §5.4, p. 41".
- C06 — repaired: §7.2 cites "Definitions 2.4.3 and 2.4.5, pp. 23–24, and, for `Ψ₂`, Definition 2.4.7, p. 25".
- N01 — repaired: §1.4 has "Proposition 10.4, p. 50"; §1.2 has "§5.1, pp. 28–29".
- N02 — repaired: §1.6 says "the superscript denotes the kernel of the norm `N_{E/F}` on `Hom(μ_n, Z)`".

## Verified sound

| target | README claim | other side (computed, or source read) | verdict |
|---|---|---|---|
| §7.2 (i), convergence (sample) | Asai Euler products converge absolutely on `Re(s) > 2` | inert: eigenvalues `±α_i`, `±√(α_iα_j)`, modulus `< q_w^{1/2} = q_v`; split: `\|a_ib_j\| < q_v^{1/2}·q_v^{1/2}`; exponent bound 1 gives `Re(s) > 1 + 1` | agrees |
| §7.2 (i), continuation | constant term `L^S(s)/L^S(s+1)` continues `L^S` strip by strip | `L^S(s) = r(s)·L^S(s+1)`, r meromorphic: known on `Re(s) > 2`, then `> 1`, `> 0`, …; abelian radical gives one factor only | agrees |
| §7.2 (i), nonvanishing | coefficient `L^S(s+1)^{−1}·∏_{v∈S}` regular on `Re(s) = 0` forces `L^S(1+it) ≠ 0` | a zero of order k at `1+it` gives a pole of order k of the coefficient unless every local product vanishes there; needs a nonvanishing local section (C01) | agrees |
| §7.2 (i), other sign | twist by χ with `χ\|_{𝔸_Fˣ} = ω_{E/F}` exchanges `As^±` | inert, `m = 1`, `α = 1`: `(1−X)^{−1} ↦ (1+X)^{−1}`; `α_iα_j ↦ (−1)²α_iα_j`; split: `χ_wχ_w̄(ϖ_v) = 1`, `A_w⊗A_w̄` kept | agrees |
| §7.2 (ii) | exactly one of `As^±` has a pole at 1, simple, independent of S | orders `a, b ≤ 0`, `a + b = −1`: `(−1, 0)` or `(0, −1)`; factor at `v ∉ S`: `\|βq_v^{−1}\| < 1`, finite and nonzero; Mok p. 36 (mok-unitary lines 1486–1500) | agrees |
| §7.2 names | conjugate orthogonal when `As⁺` has the pole | `m = 1`: `As⁺` gives `L^S(s, χ\|_{𝔸_Fˣ})`, pole iff `χ\|_{𝔸_Fˣ} = 1`; `As⁻` gives the twist by `ω_{E/F}`; Mok Thm 2.5.4(a): `η = 1` | agrees |
| §AL.4.1.3 (changed) | factorization place by place; Check with `α = (2,3)` | `(1−2X)(1+2X) = 1−4X²`, `(1−3X)(1+3X) = 1−9X²`, `(1−6X²)²`; both signs `(1−X)^{−1}` would give `(1−X)^{−2} ≠ (1−X²)^{−1}`; Mok (2.5.9), p. 35 (line 1474) | agrees |
| §1.6 second bullet (changed) | superscript is the kernel of the norm | wording now matches the Check under it, which computes with the kernel | agrees |

The rows for untouched statements stand as in the previous review, of `1664d81`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | on main | yes: `H¹(Γ, H)` of a discrete group as a pointed set, and the twisting bijection `b ↦ ba` | — |
| 1.2 | ReductiveGroups §9D.10 | added here | yes: inner twists over any field, classes in `H¹(F, G_ad)`, composition | D01 on its number |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §1.1 | on main | yes: nonabelian `H¹` and twisting | — |
| 1.4 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | on main | yes: local Tate–Nakayama for a torus split by a finite Galois extension, characteristic 0 | covers ℝ, as used |
| 1.4 | ReductiveGroupsPartII §RG2.1.5 | on main | yes: `π₁(G) = X_*(T)/Q^∨` with its Galois action | — |
| 1.4 | ReductiveGroups §4.3 | on main | yes: tori, `X*`, `X_*` and their perfect pairing | — |
| 1.6 | ArithmeticGaloisDuality §R02.1.2 | on main | yes: `0 → lim¹ H^{i−1} → Hⁱ(G, lim T_n) → lim Hⁱ → 0` for surjective transitions | — |
| 1.6 | ArithmeticGaloisDuality §R02.1.5 | on main | yes: continuous extensions of profinite G by abelian profinite M classified by `H²`, automorphisms by continuous cocycles | — |
| 1.6 | ArithmeticGaloisDuality §R02.4.2 | on main | yes: local Tate pairing, with real and complex places | — |
| 1.6 | ClassFieldTheory Layers 5 and 8 | on main | yes: local duality (Layer 5), local existence and the class-field correspondence (Layer 8) | — |
| 1.6 | ProfiniteCohomology Layer 7 | on main | yes: coinduced modules and Shapiro's lemma | — |
| 1.6 | ReductiveGroups §9D.1 | on main | yes: groups of multiplicative type, diagonalizable `D(M)` | — |
| 4.1 | ReductiveGroups §§3.1, 3.3, 3.5 | on main | yes: closed subgroups, normal subgroups and quotients, `G°` and `π₀(G)` | — |
| 4.1 | ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*) | on main | yes: centre of the dual group against `π₁`, dual groups of isogenies and products | — |
| 7.2 | ModularityAndLanglandsExtensions §3.4 | on main | yes: type by the pole of `∧²` or `Sym²`, exactly one | — |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.3 | added here | yes: Asai factors, partial products, factorization | — |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.2 | on main | yes: absolute convergence under a uniform eigenvalue bound | — |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | on main | yes: `q^{−1/2} < \|α_i\| < q^{1/2}` at unramified places of a unitary cusp form | — |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.4.2 | on main | yes: genericity of cuspidal π of `GL_n`, Whittaker factorization | `GL_n` only, as used |
| 7.2 | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3 | on main | yes: `L^S(s, π×π^∨)` has a simple pole at 1, no zeros on `Re(s) ≥ 1` | — |
| 7.2 | AutomorphicSpectralTheory §§1.2–1.15a | on main | yes: Eisenstein series, intertwining integrals, constant terms, continuation, connected reductive G over a number field | — |
| 7.2 | AutomorphicSpectralTheory §2.4 | on main | yes: "On `i𝔞_P*` both families are regular", unitary discrete data | K-finite sections |
| 7.2 | AutomorphicSpectralTheory §2.5 | on main | yes: `M = r·R`, r a continued Euler product, R a finite product on vectors spherical outside S | the value of r is §7.2's own step (C01) |
| AL.4.1.3 | AutomorphicLFunctionsAndLocalFactors §§AL.4.1.1, AL.4.1.2 | on main | yes | — |
| AL.4.1.3 | ReductiveGroupsPartII §RG2.5.2 (*dual-of-weil-restriction*) | on main | yes | — |

- Source locators checked against the text: 6 in the changed passages (Mok (2.5.9) p. 35, the paragraph before Theorem 2.5.4 and Theorem 2.5.4(a) p. 36, Definition 2.4.7 p. 25; Flicker p. 297, Theorem and following paragraph); the four relocated locators of §§1.2, 1.4, 4.1 are those the previous review read.
- Supplier sections opened: 11 (the rows above), on main or in this pull request; AutomorphicSpectralTheory precedes this roadmap in the merge order and consumes nothing of it.
- Supplier additions: §AL.4.1.3 now needs only AL.4.1.1, AL.4.1.2 and RG2.5.2, which its statement uses; its source line gives a locator this README also gives; ReductiveGroups §9D.10 is unchanged since `1664d81`.
- Lean: `Suggested.lean` is unchanged, declares nothing, and elaborates with no error and no warning; no statement for the one-tactic probe.
- Dependency check: `depcheck: 26 roadmaps, 113 edges, 0 problem(s)`.
- Automatic checks of the worker: all passed at this head.
- Outside the roadmap folder the pull request changes only the two supplier READMEs (22 and 65 added lines, no old line changed).
- Seeded sample in the changed passages: §7.2 (rows above), §1.4 (page of Proposition 10.4).

Overlap check: read LocalLanglandsCorrespondenceForG2, EndoscopicTransferAndUnitaryTraceComparison and GanGrossPrasadUnitaryGroups on main; nothing shared has two owners. The sign of a conjugate self-dual cuspidal representation is stated nowhere else on main (ModularityAndLanglandsExtensions §3.4 owns the self-dual type only; AutomorphicSpectralTheory §2.8 uses an Asai factor as given data). The open versions in #4856, #5417 and #3027 were not available; ownership against them was not checked.

Source independence: changed passages only; 4 passages compared with 2 sources (the statement and the two routes of §7.2 with Flicker p. 297 and Mok pp. 35–36; §AL.4.1.3 with Mok p. 35), none shared; largest share kaletha-rigid, about 35 of 114 page locators; contents compared with kaletha-rigid in the previous review: independent; no layer added, removed or reordered.

Research link: the vocabulary is that of Kaletha's rigid inner forms (2016) and rigid inner forms vs isocrystals (2018), Kottwitz's B(G) (2014), and the endoscopic classifications of Arthur (2013) and Mok (2015); the README names Hansen–Kaletha–Weinstein (2022), Lust–Stevens (2020) and Jiang–Zhang (2020) as the results later roadmaps would state with it. Rests on the README and the sources read.

## Not verifiable

- Shahidi's paper to which Flicker's p. 297 refers (Theorems 4.1 and 5.1): not in the sources cache and not listed in the README, so not opened; C01 rests on Flicker's own reference to it.
- Borel, *Automorphic L-functions*, and Arthur's monograph §1.4: as in the previous review; no changed passage rests on them alone.
- #3027: no copy was available; its §9D.10 is known only from the list of ids that two pull requests add.

## Source issues

- **Error** in kaletha-rigid at Corollary 5.4, p. 34: the source says the left kernel of the pairing on H¹(u→W, Z→G) is trivial for every local field; it should be trivial for p-adic F or tori, and over ℝ equal to the image of H¹(ℝ, G_sc), as for SU(2) with Z = 1; affects a stated result.
- **Error** in kaletha-rigid-isocrystals at §4, p. 13: the source says the quotient of S_φ by the image of [S_φ ∩ Ĝ_sc]° differs from S_φ/[S_φ ∩ Ĝ_der]° when Z(G) is disconnected; it should be that they coincide, the two identity components having the same image; affects nothing.

## For the human reviewers

- ReductiveGroups §9D.10 (added here) states over any field what EndoscopicTransferAndUnitaryTraceComparison §1.6 on main states in characteristic 0 (classes in `H¹(F, G_ad)`, the quasi-split inner form); this README's Scope section calls §1.6 a special case.
