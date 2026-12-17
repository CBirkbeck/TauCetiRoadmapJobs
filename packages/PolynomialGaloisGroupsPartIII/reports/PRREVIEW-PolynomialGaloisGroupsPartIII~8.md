# Review of PolynomialGaloisGroupsPartIII (pull request #7045 at a2d7ead)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2055 changed lines since `7b4b437`. It is accepted with no findings. The repair since `9e1c800` is correct at the pin: each `*In Tau Ceti:*` line of 3.1–3.3 and 4.1–4.3 names a declaration that exists with the stated hypotheses, and 1.3, 2.1, the Tau Ceti contract and the docstring now describe the pinned degree-six family. Section 3.4 and Layers 5 to 7 were recomputed on instances, the Milne, Conrad and Sutherland locators were read again, and the thirteen `sorry` targets elaborate and survive a one-tactic probe. One small correction and two format notes remain, none blocking. The human reviewers have the licence of lean-POLY and the place of 3.4 to decide.

## C01 — Untouched text: the pinned Tau Ceti realises 1.1, 1.2 and the degree-six rows of 1.3, but those items name no declaration, and `Suggested.lean` defines a second `TransitiveSubgroupClass`

A reader of the record takes 1.1 and 1.2 for open work, and an implementer of 1.4 meets two carriers for the same classes. At the pin, `TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Classes.lean` has `TauCeti.TransitiveSubgroupClass α` (the orbits of conjugation that contain a transitive subgroup, as in 1.1), with `TransitiveSubgroupClass.isPretransitive_of_mk_eq`, `congr`, `congr_eq_congr`, `reference_bijective` (for `1 ≤ n ≤ 5`), `TauCeti.natCard_transitiveSubgroupClass_fin` and `natCard_transitiveSubgroupClass_fin_zero`: the three API bullets and the `n = 0` Check of 1.1. `Descent.lean` in the same directory has `TauCeti.exists_map_conj_mem_of_isPretransitive`, the criterion of 1.2. `Basic.lean` has `numTransitiveGroups_six` and `referenceSubgroup_six_five`, and `Primitive.lean`, `Solvable.lean` and `Parity.lean` have the degree-six columns (`TransitiveGroupLabel.isPreprimitive_iff_label_six` and its two companions).

None of this lies in what the pull request changes, so it is for a separate one: an `*In Tau Ceti:*` line under 1.1, 1.2 and 1.3, every statement kept, and `card_transitiveSubgroupClass` stated on `TauCeti.TransitiveSubgroupClass (Fin (k + 1))` in place of the local definition (`Suggested.lean` line 124).

## N01 — Besides its targets, the added part of `Suggested.lean` has seventeen proved API statements

Among them `lagrangeResolvent_apply`, which unfolds the definition, and the three `IsSplittingField` extension statements. The file is for headline theorems; the README already describes these as API of 3.4, 5.1, 6.1, 6.3 and 7.1, so they could stay there only. They are true and came over unchanged with the carried sections.

## N02 — Some locators name lines of a text extraction or of a library file, which a reader cannot resolve

The Tau Ceti contract gives "`Primitive.lean`, line 114", "`Solvable.lean`, line 142" and "`Parity.lean`, line 37" (README lines 1595–1598); at the pin the three theorems stand at lines 134, 161 and 44, and the numbers move with every commit. The declaration's name and file suffice. In untouched text, README lines 332, 403, 478–498, 653, 733, 758 and the References give places such as "`milne-fields` line 3409" beside the theorem and page; the theorem number and printed page suffice there too.

## Previous findings

- none: the previous report (of `9e1c800`) raised no finding. Its small correction on 3.1–3.3 and 4.1–4.3 is repaired: each item keeps its statement and gains its line, for example "*In Tau Ceti:* `Subgroup.nonempty_fixedField_algEquiv_iff_exists_map_conj_eq` (for finite subgroups of the automorphism group of a normal extension)", and the seven restatements left `Suggested.lean`. Its small correction on the degree-six family is repaired: 1.3 now reads "stay restricted to `n ≤ 5`, as they are at the pinned Tau Ceti", 2.1 "for `f.natDegree ≥ 7`", the contract "`0, 1, 1, 2, 5, 5, 16` in degrees `0` to `6`, then `0`". Its two format notes stand as N01 and N02.

## Verified sound

| Statement | Instances | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `*In Tau Ceti:*` of 3.1, 3.2 | pinned signatures | `[CharZero F]`, finite Galois `E/F`, `ι : E →ₐ[F] AlgebraicClosure F`; all-roots form for any `q` | equal to the README statements | none |
| `*In Tau Ceti:*` of 3.3 | pinned signatures; `X⁵−X−1` over `𝔽₅` | `(5 : F) ≠ 0`, monic, irreducible, degree 5, no separability hypothesis; bracket `(1)(−2) − (−1)(−3) = −5 = 0` in `𝔽₅` | as the line says | none |
| `*In Tau Ceti:*` of 4.1–4.3 | pinned signatures | 4.1: `[IsGalois ℚ E]`, `H.AlmostConjugate K`, every `n`; 4.2: `[Normal K L]`, `[Finite H] [Finite H']`; 4.3: `K L : Type`, `IsEmpty (K ≃+* L)` | as the lines say | none |
| 1.3 and contract (changed) | pin, degrees 5, 6, 7 | `numTransitiveGroups 6 = 16`; `= 0` for `6 < n`; columns take `n ≤ 5`; unrestricted at `6T6` (`j = 5`): `n ≠ 4` true, group imprimitive | text agrees with the pin | none |
| 3.4 Cardano | expansion; resolvent form | `X³ − 3uvX − (u³+v³)`; `u+v = (2α₀−α₁−α₂)/3 = α₀`; `ω²u+ωv = (−α₀+2α₁−α₂)/3 = α₁` | holds | none |
| 3.4 `exists_cardano` | `u ≠ 0`; `u = 0` | `v³ = −p³/(27t) = t'`, `t + t' = −q`; `t = 0 ⇒ p = 0`, `v³ = −q` | holds for `3 ≠ 0` | none |
| 3.4 Ferrari | general; `X⁴−10X²+1` | constant term `(p/2+u)² − q²/(8u) = r` ⇔ `8u³+8pu²+(2p²−8r)u−q² = 0`; `∏(α₀+αⱼ) = e₃ = −c`; cubic `X³−20X²+96X`, roots `0, 8, 12` | holds | none |
| 3.4 Check on the resolvent cubic | shift `X ↦ X + b` | `(Y+b)³ − b(Y+b)² − 4d(Y+b) + 4bd − c² = Y³ + 2bY² + (b²−4d)Y − c²` | holds | none |
| 5.1 inversion | `ℚ(i)(β)`, `β⁴ = 2`; any `σ`; `n = 0` | `(−i,β) = 4β`, `(i,β) = 0`, `(i,β³) = 4β³`; `∑_η η^{k−r} = n·[k = r]` for `|k−r| < n`; `n = 0`: no `r < 0` | holds | none |
| 5.2 generation | same field | `σ(r) = ζ⁻¹r`, `r = 4β`, `r⁴ = 512`; `n` distinct conjugates | holds | none |
| 5.4 inclusions | `n = 2` over `ℚ`; `B = ⟨2,9⟩`, `B' = ⟨2⟩` | `Δ = ⟨B₂, b⟩`: `[L:F] = [Δ:F^{×n}] = [B₂:F^{×n}]`; control: `ℚ(√2) ⊆ ℚ(√2)`, `9 ∉ ⟨2⟩` | holds; `F^{×n} ⊆ B'` needed | none |
| 5.4 image | infinite `L` | exponent `0` of an unbounded group does not divide `n ≥ 1` | both directions consistent | none |
| 5.5 Galois group | `B = ⟨2,3⟩ℚ^{×2}`; `ℚ(∛2, ω)/ℚ` | `#Hom = 4 = #V₄`; without `ω`: degree 6, `Hom` trivial | holds | none |
| 6.1 Check | `ℚ(√2)`, `X² − √2` | `(i·2^{1/4})² = −√2`; `ℚ(i·2^{1/4})` of degree 4 over `ℚ`, so `i ∉` it | holds | none |
| 6.2 degree bound | `f = 0`; `X³−2`; `(X²−s)(X²−t)` over `𝔽₂(s,t)` | `1 ∣ 0!`; `6 ∣ 6`; `4 ∣ 24`; `k!(n−k)! ∣ n!` | holds without separability | none |
| 6.3, 6.4 | `n = 0, 1, 2`; characteristic 2 | `n ≤ 1`: degree `1`; `n = 2`: derivative `a₁ ≠ 0`, separable; `Xⁿ + t` Eisenstein at `t`; `n = 0`: polynomial `1`, excluded by `1 ≤ n` | holds | none |
| 7.1 | `P` = odd | odd `n ≤ N` over `π(N)` unbounded; excluded by `hP` | hypothesis needed | none |
| 7.2 Checks | the 2262 primes below 20000, recounted | `X²+1`: 0.4973, 0.5022; `X³−2`: 0.1627, 0.5022, 0.3342; `X³−3X+1`: 0.3302, 0.6693; `X⁴−10X²+1`: 0.2431, 0.7560 | agree with the README to three places | none |
| 7.2 statement | `f = 1` | trivial group, empty cycle type; every prime has empty factor degrees: density 1 at `λ = 0` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | PolynomialGaloisGroups Layer 3, Layer 6 | yes (`Completed/PolynomialGaloisGroups/README.md`) | yes | discriminant test, labels of cubics; Layer 4 in a Check |
| 4.3 | PolynomialGaloisGroups Layer 9 | yes (`Completed/PolynomialGaloisGroups/README.md`) | yes | the full-symmetric predicate and a monic `f ∈ ℤ[X]` of every degree `n ≥ 1`, irreducible over `ℚ`, with group `Sₙ`; used at `n = 16`; the *Needs* line itself is unchanged |
| 7.2 | NumberFieldArithmetic §3.10 | yes (`Completed/NumberFieldArithmetic/README.md`) | yes | arbitrary monic `f`, `p ∤ disc f` |
| 7.2, Scope | Chebotarev Layer 14 | yes | yes | natural density |
| 5.1, Scope | ClassicalArithmeticCompletion 7.71 | yes | yes | resolvent, equivariance, trace; named, not used |
| 6.4, Scope | ArithmeticDynamics 5.59, 5.42 | yes | yes | `d ≥ 2`, `(d, char k) ≠ (2, 2)`; not used |
| 6.3, Scope | ReflectionInvariantTheory 2.4 | yes | yes | named, not used |
| Scope | InverseGaloisAndArithmeticFundamentalGroups IG.2.4, IG.2.6 | yes | yes | not used |
| Scope | PolynomialsOverFiniteFields 6.1 | yes, at this head | yes | its Scope points to 7.2 here |
| Scope | SymmetricPolynomialsAndBinaryForms Layers 1, 3 | yes | yes | not used |
| Scope | Multiquadratic Layer 0 | yes | yes | degree `2ⁿ`, group `(ℤ/2)ⁿ` |

- Elaboration of `TauCetiRoadmap/PolynomialGaloisGroupsPartIII/Suggested.lean`: exit 0, 13 `declaration uses sorry` warnings and no other; no `set_option`, no definition with a `sorry` body.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`) on a copy: none of the 13 targets closes. The 13 signatures were read against their README statements; no binder is lost.
- Dependency check: `depcheck: 39 roadmaps, 125 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Source locators read at the text: 11 — milne-fields Prop. 2.7 p. 29 (line 1218, `≤ n!` only), Prop. 5.27 p. 74 (3267, Dedekind route 3273), Thm 5.30 pp. 75–76 (3339), Rem. 5.32 p. 76 (3393), Thm 5.34 p. 77 (3409), Thm 5.38 p. 79 (3522), Cor. 5.39 p. 80 (3529), Thm 5.40 pp. 80–81 (3562), footnote 6 p. 81 (3610); conrad-splitting-fields Thm 3.1 p. 3 (line 120); sutherland-arith-equiv lines 22–30 and 252–256.
- Library declarations opened at the pin: the eleven of the new `*In Tau Ceti:*` lines, `numTransitiveGroups_eq_zero_of_six_lt`, `referenceSubgroup_six_five`, the three column theorems, the declarations of C01, and the Archive's `Theorems100.cubic_eq_zero_iff`, `quartic_eq_zero_iff` and `AbelRuffini.gal_Phi`.
- The record: the README at the merge base has 863 lines, 22 of which change; no layer, section or item is removed or renumbered; Layers 5–7 and 3.4 are new ids.
- Pull request text against the head: 841 unchanged lines (6 + 16 changed), 11 → 23 sections, 12 + 17 + 2 + 4 declarations, 13 warnings, the seven removed restatements and three imports, the citation in PolynomialsOverFiniteFields: all hold; no change of the folder is left unstated.
- Outside the folder: the removal of the three files of SolvingPolynomialEquationsByRadicals, decided by the human reviewers; the seeded targets 1.1 and 1.3 rest on Tau Ceti and on Conway–Hulpke–McKay Table 2, read in earlier rounds and unchanged.

Downstream use: 7.2, density of factorization patterns, 6 clauses: monic `f ∈ ℤ[X]`, separable over `ℚ` → Mathlib; primes `p ≤ N` → 7.1; `f mod p` separable with pattern `λ` → Tau Ceti `Polynomial.factorDegrees`; `Gal(f/ℚ)` on the complex roots → Mathlib `Polynomial.Gal.galActionHom`; cycle type → Tau Ceti `Equiv.Perm.fullCycleType`; density → Tau Ceti's Chebotarev theorem with NumberFieldArithmetic §3.10.

Downstream use: 6.4, Abel–Ruffini, 4 clauses: general polynomial → `genericPolynomial`; irreducible → `irreducible_genericPolynomial`; group `Sₙ` → 6.3, 6.1 and Tau Ceti `MvPolynomial.algebraicIndependent_esymm`; no radical root for `n ≥ 5` → Mathlib `solvableByRad`, `isSolvable_gal_of_irreducible`.

Overlap check: read PolynomialGaloisGroups, FiniteGroupInvariants, Multiquadratic and SolvingPolynomialEquationsByRadicals (removed at this head by decision); shared objects: the general resolvent, owner ClassicalArithmeticCompletion 7.71; the level-one group `S_d`, owner ArithmeticDynamics 5.59; multiquadratic fields, owner Multiquadratic; each cited here, nothing else shared. Two other open pull requests change this README (a pin bump and a marking of core roadmaps); both merge cleanly with this head, and no cited id is dropped.

Source independence: changed passages only; 11 passages compared with 3 sources (milne-fields, conrad-splitting-fields, sutherland-arith-equiv), none shared beyond what the mathematics forces; largest share of the changed locators Escofier, whose text and contents could not be read; contents compared with milne-fields Chapter 5: Layer 5 and 6.3–6.4 share its order, which the *Needs* lines force (5.2 → 5.3 → 5.4 → 5.5; 6.3 → 6.4), and 3.4, 6.1–6.2 and Layer 7 lie outside it: independent.

Research link: Layer 7 is Frobenius' density theorem, the polynomial form of Chebotarev's theorem (Stevenhagen–Lenstra 1996, as the README's References give it); Layer 5's Kummer correspondence is the field-theoretic form of the cohomological Kummer theory of the Local Galois groups roadmap (README Scope). Rests on the README.

Scope: mainstream mathematics — the headline targets are in Lang, *Algebra*, GTM 211, Springer 2002; Escofier, *Galois Theory*, GTM 204, Springer 2001; Stewart, *Galois Theory*, CRC 2015; and Stevenhagen–Lenstra, Math. Intelligencer 18(2) (1996). The venues of Lang, Escofier and Stevenhagen–Lenstra were verified through Crossref; Stewart's is as the README gives it.

## Not verifiable

- Stevenhagen–Lenstra, §3, Theorem of Frobenius, p. 11 (7.2): the linked preprint is on a page whose address names no author, so it was not accepted as an author's page; not read.
- Escofier §10.5–10.8 and §12.5.4 (3.4, 5.1, 5.2, 6.3, 6.4): paywalled (Springer).
- Lang V Thm 3.1, V Ex. 8, VI §2 Ex. 4, Thms 6.2, 8.1, 8.2 (5.2–5.5, 6.1–6.4): paywalled (Springer).
- Stewart §1.4, Lemma 9.5, Thms 9.6, 18.13, 18.15, 18.16 (3.4, 6.1, 6.3, 6.4), and with it the README's remark that the printed (1.12) has `2p − 8r`: paywalled (CRC Press). The coefficient `2p² − 8r` that the README uses was recomputed.
- Pohst–Zassenhaus p. 130 and Prasolov p. 218 (7.2): paywalled.

Automatic checks set aside as false positives: the check that nothing outside the roadmap folder changes flagged the three deleted files of SolvingPolynomialEquationsByRadicals (its README, `Suggested.lean` and `metadata.toml`); the human reviewers decided that removal.

## Source issues

- none

## For the human reviewers

- **Decision.** The dissolution of SolvingPolynomialEquationsByRadicals was applied as decided: its sections are carried with only ids and citations changed, its 5.1 is cited in 6.4, its 5.4 is dropped, and the folder is removed.
- **Licence.** lean-POLY (github.com/bjbraams/lean-POLY, commit `ee86ee8`, README *Prior formalization*) is called Apache-2.0 there; its licence file was not read. `Suggested.lean` shares declaration names with it, for example `cardano`, `ferrari_prod`, `kummerField_le_kummerField_iff`, `genericPolynomial`.
- **Scope.** The description asks whether 3.4 (Cardano, Ferrari) should stay. The Mathlib Archive has `Theorems100.cubic_eq_zero_iff` and `quartic_eq_zero_iff` under invertibility of 2 and 3; 3.4 states factorizations instead.
- **Not tested.** Escofier, the source with the largest share of the changed locators, could not be read, neither its text nor its contents page.
