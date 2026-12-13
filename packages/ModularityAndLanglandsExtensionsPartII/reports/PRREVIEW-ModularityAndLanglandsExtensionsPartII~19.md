# Review of ModularityAndLanglandsExtensionsPartII (pull request #5289 at b9c2d6d)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 86 lines changed since `82c8fb4`, which replace two supplier contracts by arguments in §§9.5–9.7 and 12.6. The odd-`p` selection of Taylor–Wiles primes in §9.5 and the dyadic transitivity argument of §9.7 are correct, and every supplier section they cite states what is used. One finding: the new dyadic selection in §9.6 takes the auxiliary Frobenius elements in `G_{KF̃_n}`, and then the scalar class of the quadratic character of `K/F` is never detected, so the count `g = 2q + 1` of Lemma 2.9 fails unless `K ⊂ F̃_n`. There are also one small correction and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — With the auxiliary primes split in `K`, the dyadic Taylor–Wiles sets of §9.6 leave a third class undetected, so the surjection from `2q + 1` variables is not obtained

The new proof sketch of §9.6 (lines 463–468) takes the sets of GlobalGaloisDeformations §§5.3–5.4 with each Frobenius chosen in `G_{KF̃_n}`, and justifies this only by the existence of elements of the right projective image there. An implementer who follows it cannot reach statement (2) of Lemma 2.9 (lines 452–456), and the dimension count of §9.7 that gives `R^{loc}[[X]] ≅ R′_∞` rests on exactly that `g`.

The computation. Let `χ_K : G_F → 𝔽_2 ⊂ k` be the character of `K/F`. Since `K/F` is unramified at every finite place (reduction (11) of §9.1), `χ_K · 1` is a class in `H¹(F_S/F, ad r̄)`; it is non-zero there because `ad r̄` is uniserial in characteristic two, so `(ad r̄/Z)^{G_F} = 0`. It vanishes at every place split in `K`, hence at every place of a Taylor–Wiles datum of §9.3. The two classes that §5.4 there leaves over are those inflated from `Gal(F_n/F)`, `F_n = F(μ_{2ⁿ})`; `χ_K` is independent of them unless `K ⊂ F_n`, which (11) does not give (for `F = ℚ(√21)`, `K = F(√−3)` is unramified at all finite places, while `F(i)`, `F(√2)`, `F(√−2)` all ramify at `2`). So `h¹_{Q-split}(S, ad r̄) ≥ 3`, and the Greenberg–Wiles formula, which with the value `2` gives (4) of §5.4, gives a relative tangent space of `R′^□_Q` over `R^{loc}` of dimension `h¹_{Q-split} + 2|Q| − 1 ≥ 2q + 2`. No surjection from `R^{loc}[[X_1, …, X_{2q+1}]]` exists. Lowering `|Q|` by one does not help: `γ` drops with it and `dim R^{loc}[[X]] = dim W_∞ + γ + 1`. The odd case of §9.5 has no such class, because `H⁰(PSL_2(𝔽_{p^a}), ad⁰) = 0`. The source is silent here: the proof of Lemma 2.9 (nt21b p. 19) refers to Khare–Wintenberger's lemma, whose primes are not asked to split in any `K`.

The smallest change I see: for `p = 2`, strengthen reduction (11) of §9.1 so that `K ⊂ F(μ_{2^∞})`, for instance `K = F(√−1)` after a soluble base change making `−1` a square in `F_v` for every `v ∈ S` (then `F(√−1)/F` is unramified everywhere and `S` splits); then `KF̃_n = F̃_n`, every place of `Q_n` splits in `K`, and the counts of §5.4 apply unchanged. The sketch should then also say how detection survives the stronger eigenvalue condition: for `σ` with `Proj r̄(σ)` the image of `diag(t, t^{−1})` and `τ` in the kernel of `ad r̄` over `F̃_n`, `φ(τσ) = φ(τ) + φ(σ)`, and the span of the `φ(τ)` is a non-zero submodule, so it contains the scalars, which meet `(σ − 1) ad r̄` in `0`. If another route is preferred (a different count with `χ_K` as a third residual class), §§9.6–9.7 would have to carry it through the dimension argument.

## C01 — Untouched text: two supplier gaps that `main` already had are still declared

The supplier contracts under GlobalGaloisDeformations (line 2516, used in §12.3) and CompletedCohomologyAndLocalGlobalCompatibility (line 2657, used in §6.9) still describe the tensor Taylor–Wiles prime selection of Newton–Thorne 2026 §4 and the Steinberg-detection inputs of Thorne 2024 only as what a supplier "must provide". No roadmap states them, so an implementer of §§6.9, 12.3 and 12.6 has nothing to cite.

The repair is the one this pull request applies elsewhere: state each as a new section at the end of the layer its contract names and cite it, or state it here if it is special to this roadmap (as §§9.5–9.6 now do for the symmetric-power case). The text predates this pull request; a separate one may do it.

## N01 — The proof sketches of 9.2 (line 272) and 12.2 (line 1208) still point to "FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.4, supplier contracts" for the surjection `L ↠ A²`, while their *Needs:* lines name §R07.4.43. Naming §R07.4.43 at the claim would take the reader straight to the statement.

## N02 — In the sketch of 9.6 (lines 465–467) the letter `n` is the degree of the symmetric power in "`2^a − 1 ≥ n`" and the level of the Kummer extension in "`KF̃_n`" one clause later. Writing the level as the supplier's index under another letter (say `F̃_m`, `m > n₀`) would separate them.

## Previous findings

The previous report, of `82c8fb4`, had no finding (no R-numbered remark). Its two non-blocking remarks:

- C01 — partly repaired: the formal-torus contract is gone (stated in §§9.6–9.7) and the Taylor–Wiles contract is narrowed to the tensor case; lines 2516 and 2657 still open "What … must provide". Written again as C01; the repair of the symmetric-power part introduced R01.
- N01 — not repaired: lines 272 and 1208 still read "(FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.4, supplier contracts)". Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §9.5 sketch: `H¹(Gal(L(ζ_{p^N})/F), ad⁰ r̄(1)) = 0`, `L ⊇ K` | normal `H = PSL_2(𝔽_{p^a})`, quotient soluble of order possibly divisible by `p` | `H⁰(H, ad⁰) = 0` kills `H¹(G/H, ·)`; `H¹(H, ad⁰) = 0` for `p^a ≠ 5`; twist trivial on perfect `H` | true; both vanishings needed, both cited |
| §9.5: order of `α/β = t^{±2}` | `p^a = 7, n = 3`; `p^a = 9, n = 4`; `p^a = 7, n = 4` | orders `3 ≥ 3`; `4 ≥ 4`; `3 < 4` but `7 > 2·4 − 1` fails, excluded | true: `p^a` odd `> 2n − 1` gives `(p^a − 1)/2 ≥ n` |
| §9.5: replacing `σ` by `τσ` | `τ ∈ G_{L(ζ_{p^N})}` | `τ` trivial on `ad⁰ r̄(1)`; `φ(τσ) = φ(τ) + φ(σ)`; `(σ − 1)` has rank `2 < 3`; span of `φ(τ)` is everything | true; `τσ ∈ G_{K(ζ_{p^N})}`, same projective image |
| §9.6 sketch: order of `t²` at `p = 2` | `2^a = 8, n = 4`; `2^a = 8, n = 5` | `7 ≥ 4`; `8 > 9` fails, excluded | true: `2^a ≥ 2n` gives `2^a − 1 ≥ n` |
| §9.6 sketch: dyadic sets with Frobenius in `G_{KF̃_n}` keep `g = 2q + 1` | `K ⊄ F_n` (`F = ℚ(√21)`, `K = F(√−3)`); `K = F(√−1)` | residual `3` against `2`; tangent dimension `2q + 2` against `2q + 1`; with `K ⊂ F_n` residual `2` | fails unless `K ⊂ F̃_n`: R01 |
| §9.6 sketch: twisting actions as decorations | `{±1}^γ` on a finite ring or module of size `≤ K` | at most `(K^K)^{2^γ}` actions; `γ` independent of `N` | finite at each cutoff; pigeonhole of §§5.2–5.3 applies |
| §9.7 dyadic: transitivity on components | `γ = 1`, `ℤ₂[[x]]/(x² + 2x)` over `ℤ₂` | generic fibre `ℚ₂ × ℚ₂`, swapped by `x ↦ −2 − x`; two components, one orbit | true; flat over a domain, minimal primes are the generic fibre |
| Title: "Close 52 declared supplier gaps" | bullets of the description | `35 + 2 + 4 + 6 + 4 + 1 = 52` | agrees |
| Description: this roadmap's bullet | head | formal-torus contract absent; Taylor–Wiles contract names nt26 §4 only; third token at lines 187, 2657 | agrees |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `82c8fb4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.5 (sketch, *Needs:*) | GlobalGaloisDeformations §5.6 | yes, `main` | yes | detecting classes in a finite Galois quotient, congruences and ordered eigenvalues encoded there, exactly `q ≥ dim H` primes |
| §9.5 (sketch, *Needs:*) | ArithmeticGaloisRepresentations §7.7 | yes, `main` | yes | `H⁰ = H¹ = 0` for `SL₂(F)`, `ad⁰`, odd characteristic, `#F ≠ 5`; extension of scalars in the same section |
| §9.5 (sketch, *Needs:*) | ArithmeticGaloisDuality §R02.2.2 | yes, `main` | yes | inflation–restriction for profinite `G`, closed normal `H` |
| §9.5 (*Needs:*, unchanged items) | GL2ModularityLifting Layers 2–3; DeformationAndDerivedPatchingAlgebra §5.6; Chebotarev Layer 10 | yes | yes | as in the previous reviews |
| §9.6 (sketch, *Needs:*) | GlobalGaloisDeformations §§5.3–5.4 | yes, `main` | not for primes split in `K` | (2) gives distinct eigenvalues and (3) residual `2` for primes split in `F̃_n` only: R01 |
| §9.6 (sketch, *Needs:*) | DeformationAndDerivedPatchingAlgebra §§5.2–5.4 | yes, at this head | yes | finite decorated classes, diagonal extraction, limit actions; the extra decorations are argued in §9.6 itself |
| §9.6 (*Needs:*, unchanged items) | GL2ModularityLifting §§6.1, 6.6, 6.7; GlobalGaloisDeformations §§4.6, 4.11; ArithmeticGaloisDuality §R02.3.5 | yes | yes | as in the previous reviews |
| §9.7 (sketch, *Needs:*) | GlobalGaloisDeformations §4.11 | yes, `main` | yes | `T[2]`-torsor, finite flat of degree `2^γ` over the invariants |
| §9.7 (sketch, *Needs:*) | DeformationAndDerivedPatchingAlgebra §6.1 | yes, at this head | yes | a semilinear group action stabilizes annihilator and support |
| §12.6 (sketch, *Needs:*) | DeformationAndDerivedPatchingAlgebra §§5.2–5.4, 5.6 | yes, at this head | yes | through §9.6 |
| Layers 9, 12 Dependencies; supplier contracts | the sections above | yes | yes | each line names only sections the layers use |

- Source locators read at the text: nt21b proof of Lemma 2.7, printed p. 14 (`nt21b` lines 632–667); Lemma 2.9 and its proof, pp. 18–19 (lines 860–876); the patching paragraph, p. 19 (lines 877–907); `R^{loc}` an `𝒪`-flat domain, p. 7 (line 290); transitivity, p. 18 (lines 824–837); Taylor–Wiles data split in `K`, p. 8 (lines 338–344). kw09 Proposition 9.3 is cited by locator alone.
- Of the 15 seeded targets, 9.6 lies in the change (read as above; R01); 9.2 and 9.3 are cited by it and unchanged; the others are untouched.
- Cross-roadmap citations resolved: 11 rows above, on `main` or at this head.
- Dependency check: `depcheck: 36 roadmaps, 172 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean` (unchanged): exit 0; the only warnings are `declaration uses sorry` at lines 103 and 123. Four signatures, none lost a binder.
- Automatic checks: all passed; the two inherited gaps are C01.
- Record: no heading, layer or Lean declaration removed or added against the merge base; changes outside the pull request's own 24 folders: none.
- Overlaps: no cited id is dropped or defined only by an open revision; the other pull requests that touch this pull request's folders conflict in other folders only; the id three pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3; the second to merge renumbers its addition and its citations) is not cited here.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions; the objects the change touches (Chebotarev selection, dyadic Taylor–Wiles sets, decorated patching, the determinant torsor) are owned by GlobalGaloisDeformations §§4.11, 5.3–5.6 and DeformationAndDerivedPatchingAlgebra §§5.2–5.4, 6.1 and stated in none of the three; the symmetric-power Lemmas 2.7 and 2.9 are this roadmap's own; nothing shared.

Source independence: changed passages only. 3 passages (the sketches of §§9.5, 9.6 and the dyadic part of §9.7) compared with 1 source (nt21b pp. 14, 18, 19), none shared beyond formulas; largest share nt26, as on `main`; no layer is added, removed or reordered, so the contents were not compared again.

Research link: §§9.5–9.7 are Lemmas 2.7, 2.9 and Propositions 2.6, 2.8 of Newton–Thorne (2021, part II), the patching behind their symmetric power functoriality for holomorphic modular forms, extended to Hilbert modular forms by Newton–Thorne (2026), which Layers 13–14 state. Rests on nt21b and nt26 as read.

## Not verifiable

- The description beyond the point where its quotation is cut: not read, so its later paragraphs were not checked against this head.
- kw09 Lemma 5.10 and Proposition 9.3: settled as uncertified; the dyadic construction was read only as GlobalGaloisDeformations §§5.3–5.4 and ArithmeticGaloisDuality R02.6 restate it.
- Whether the published version of nt21b treats the splitting in `K` of the dyadic auxiliary primes differently from the cached text.

## Source issues

- **Gap** in nt21b at the proof of Lemma 2.9, printed p. 19: the source says the lemma is contained in Khare–Wintenberger's dyadic lemma up to the stronger eigenvalue condition; it should also treat the scalar class of `K/F`, undetected at places split in `K` unless `K ⊂ F(μ_{2^∞})`; affects the proof.

## For the human reviewers

- none
