# Review of MotivicSteenrodOperations (pull request #7211 at fd86bec)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both P2, neither about a stated theorem. Eight of the nine earlier findings are repaired and the mathematics of the new text (the skeletal spectral sequence, the nonvanishing of `βPⁿ`, the Nisnevich step of §5.3, the `ℓ = 2` case of §6.6) checks out. What remains: the definition of `ν_i`-varieties now has two owners, and the nonvanishing route of §6.6 takes the faithful action of the classical Steenrod algebra from a supplier section that does not state it for odd `ℓ`. There are two small corrections, no format notes, and nothing for a human to decide.

## R01 (P2) — `ν_i`-varieties are defined here and in NormVarietiesAndRostVarieties, and each roadmap says the other uses its definition

An implementer cannot tell which roadmap states the definition. §4.4 now defines them ("For `i ≥ 0`, a **`ν_i`-variety** is a smooth projective variety…", lines 893–897), the scope list claims them for Layer 4 (line 1780), and the consumer entry says of NormVarietiesAndRostVarieties "Its `ν_i`-varieties are those of §4.4" (line 1763). At the same head, NormVarietiesAndRostVarieties §0.2 defines them again and adds "This is the one definition of `ν_i`-varieties; MotivicSteenrodOperations §4.4 states its exactness theorem for them" (its README, lines 136–138); its consumer list says "MotivicSteenrodOperations §§4.4 and 4.5 are stated for the `ν_i`-varieties of §0.2" (line 1491). The two definitions agree, including `s_0(Y) = deg Y`. The supply cycle the earlier review reported is gone, since no `*Needs:*` line here cites that roadmap any more; only the second half of that repair is missing.

Smallest change: keep the definition here, which is the direction of supply. In NormVarietiesAndRostVarieties §0.2, replace the definition and the sentence "This is the one definition…" by a citation of MotivicSteenrodOperations §4.4, add §4.4 to that section's `*Needs:*` line and to its contract "From MotivicSteenrodOperations", and correct its consumer line 1491.

## R02 (P2) — The nonvanishing route of §6.6 takes the faithful action of `A_ℓ` on `H^*((Bℤ/ℓ)^N)` from BordismFormalGroups §2.2, which does not state it for odd `ℓ`

The comparison of the motivic and classical `P^i` under realization rests on this step: "the classical Steenrod algebra acts faithfully there (BordismFormalGroups §2.2)" (lines 1709–1710), and the contract lists "its faithful action on the cohomology of `(Bℤ/ℓ)^N`, used in §6.6" (lines 1876–1878). The difference of the two realized operations is an arbitrary element of `A_ℓ`, so faithfulness of the whole algebra is needed. BordismFormalGroups §2.2, on main, has the admissible basis (by the Serre–Cartan computation) and Milnor's theorem "through the action of A on the product of the degree-one (p=2) or degree-two (odd p) classes of (Bℤ/p)^n". For odd `p` that product is `y_1 ⋯ y_n`, and `β(y_1 ⋯ y_n) = 0`, so that action sees at most the reduced powers; nothing in the section gives faithfulness of `A_p` with `β` for odd `p`. The statement is true and classical; it has no provider.

Smallest change: make it a step of the nonvanishing target, proved here from what §2.2 does state. From the admissible basis, `P(x) = x`, `P(y) = y + y^ℓ`, `β x = y` and the Cartan formula, show that the admissible monomials act independently on products of the degree-one and degree-two classes of distinct factors of `(Bℤ/ℓ)^N` for `N` large (the argument of Milnor's paper and of Steenrod–Epstein, both in the References). Reword the contract line to what §2.2 supplies.

## C01 — The description's bullet for this roadmap omits the motivic degree theorem

The bullet lists reduced powers, the Steenrod algebra, the Milnor operations with their Margolis sequences, symmetric powers, §5.6 and the uniqueness of `βPⁿ`. The motivic degree theorem (§4.5), one of the three results the overview says the roadmap is for, is not there; nor is the definition of `ν_i`-varieties, which the bullet for NormVarietiesAndRostVarieties still lists as that roadmap's. Add "the motivic degree theorem" to the bullet, and name `ν_i`-varieties under whichever roadmap keeps them after R01.

## C02 — `metadata.toml` lacks `core = true`

The file has only `topic = "math.KT"`. The roadmap is algebra and topology (cohomology operations, motives), so by the filing rules of the repository's README on main it carries `core = true` after the topic; MotivesAndAlgebraicCycles on main has it. Without the key the roadmap is passed over by workers that choose among core roadmaps.

## Earlier findings

- R01 (the `ℙ^{ℓ−1}` Check of §4.2): repaired. "Here `v = 0`… A case with content: `ℓ = 2` and `Y` a conic without rational point"; the "In particular" sentence now reads "`c` is a unit modulo `ℓ` exactly when `s_d(Y)` is not divisible by `ℓ²`".
- R02 (`ℓ = 2` in §6.6): repaired. "`D_2 = H̃^{4n,2n}(K_n ∧ K_n, ℤ/2) = ℤ/2` on `α ∧ α = γ`, and `E_1^{r,4n+2-r} = 0` for `r ≥ 3`"; the Check is now the negative control `Sq⁵Sq²` at `n = 3`.
- R03 (Nisnevich step of §5.3): repaired. "`S^G(s_Q) = (/G)^* P(s_Q)`; for a `G`-local hensel scheme `T`, `(P s_Q)(T) = s_Q(T^{⊔m}/G)`"; Definition 14.26 and Lemma 14.28(2) moved into §5.3.
- R04 (second Adem relation): repaired. "and for `a ≤ ℓ b`".
- R05 (unowned inputs of §6.6): repaired in substance. The skeletal spectral sequence and the nonvanishing of `βPⁿ ∘ (mod ℓ)` are now targets with routes; one input of the new route is R02 above.
- R06 (Lemma 15.41 at `r = 1`): repaired. "for `r ≥ 2`, the part of scalar weight `1`… vanishes if `q < nℓ`, and if `q = nℓ` and `p < 2nℓ`".
- R07 (§1.1 ↔ §6.3): repaired. The finite-level ring statement is now in §6.3.
- R08 (Yoneda and bistable descriptions): repaired. §§0.1 and 0.2 cite UnstableMotivicHomotopyTheory §5.2 target 8 and §5.3 target 5.
- R09 (mutual supply with NormVarietiesAndRostVarieties): partly. The citation of its §0.2 is gone; the definition now has two owners (R01 above).
- C01 to C05, N01 to N03: applied. C06: the "layers following" sentence is gone; the degree theorem is still missing from the bullet (C01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 vanishing range, Checks | `H^{2,1} → H^{3,1}`; self-maps of `ℤ/ℓ` | `a_1 ∈ H^{1,0}(k) = 0`, `a_i` of weight `1−i < 0`; `ℓ^{ℓ−1}` pointed maps, `ℓ` additive | holds | none |
| 2.1 `P^i = D_{n−i}` | bidegree of `D_j`, `j = n−i` | `2nℓ − 2(n−i)(ℓ−1) = 2n + 2i(ℓ−1)`; weight `n + i(ℓ−1)` | holds | none |
| 2.2 instability (headline) | Voevodsky Lemma 9.8; `(2n,n)`, `i = n` | `n > p−q, n ≥ q` equals `q ≤ i, p < q+i`; `2n < 2n` fails, top power | matches source | none |
| 2.3 Cartan (headline) | `x = y = u` on `Bμ_2` | `Sq²(u²) = τv²` from both sides | holds | none |
| 2.4 second odd relation at `a = ℓb` | general `b`; first sum `t = b`, second sum `t ≤ b−1` | `C(0,0) = 1`, sign `(−1)^{(ℓ+1)b} = 1`; other binomials `C(m, m+j)` with `j ≥ 1` vanish: `P^{ℓb}βP^b = βP^{ℓb}P^b`, admissible | holds | none |
| 3.1 admissible basis (headline) | `P^{ℓb}βP^b`; `βP^{ℓb}P^b` | first needs `ℓb ≥ ℓb+1`, inadmissible; second `ℓb ≥ ℓb`, admissible | generation now supported | none |
| 3.2 dual relation, `ℓ = 2` (headline) | bidegrees | all four terms in `A_{2^{i+2}−2, 2^{i+1}−2}` | holds | none |
| 4.1 normal bundle | `Y = ℙ¹` | `[O(−1)] = 2 − [O(1)]`, `[N]+[T] = 3`, `s = 2`; `H̃^{2s,s}(T^{d+s}) = H^{−2d,−d}(k) = 0` | holds | none |
| 4.2 Check on `v` | `ℙ^{ℓ−1}`; conic without point, `ℓ = 2` | degree map onto `ℤ`, `v = 0`; image `2ℤ`, `v ≠ 0` mod 2, `s_1 = 2`, `c = 1` | holds | none |
| 4.4 Margolis exactness (headline) | `Q_i x = 0`; sign under `Q_i²` | `x = (−1)^p c^{-1} Q_iΦ(x)`; `(−1)^{p+1}cQ_ix + (−1)^p cQ_ix = 0` | holds | R01 (definition) |
| 4.5 degree theorem (headline) | vanishing used; `n = 0` | `p + 2d > q + d + dim X` iff `p > q`; `Hom(E, E) = R ≠ 0` at `d = 0` | holds | none |
| 5.1 Checks | `S^m(S⁰)` | `⊔_{i+j=m} pt`: `m+1` points; `S̃^m(S⁰) = S⁰` | holds | none |
| 5.3 Nisnevich step | `G = Σ_2`, `T = G × W` free orbit; Zariski square of `𝔸¹` | `T^{⊔2}/G = W ⊔ W`, `s_Q(W ⊔ W) = s_Q(W)²`; `{0,1}` in neither `S²(𝔸¹−0)` nor `S²(𝔸¹−1)` | holds | none |
| 5.5 parity, triangles (headline) | `R[n]`; `X = R` | swap `(−1)^n`; `R[1] → R[1] → S^ℓ_tr(R[1]) → R[2]` | holds | none |
| 5.6 Nakaoka, splitting lemma | `ℓ = 2`, `n = 2, 3`; dimension count | degrees `{4}`, `{5, 6}`, totals `n−1`; `(2a+b−1) + 1 = 2a+b`, connecting map `0` | holds | none |
| 6.2 scalar weight | weights `(0,1)`; `x^{ℓ−1}` | `φ(mx) = mφ(x)`, `φ(ℓx) = 0`: weight 1; `m^{ℓ−1} ∈ {0,1}`: weights `ℓ−1` and `0` | holds | none |
| 6.3 `S^ℓ_tr(𝕃ⁿ)` (headline) | summand count | `2(n−1) + 1 = 2n − 1`, the Nakaoka dimension for `S^{2n}` | holds | none |
| 6.4 Lemma 15.29, Künneth | `X = Spec k`; `K_n^{∧r}` | `H^{n,i−q}(k)`, `0` for `q > i`; weights `≥ nr` | matches source | none |
| 6.5 Lemma 15.39 | `m = ℓ`; `m = ℓ−1`; `ℓ = 2` | `s = 1`, `q ≥ n + (ℓ−1) > n`; `s = 0`, `q = n(ℓ−1)`; `s = 0`, `q ≥ n` with equality iff `m = 1` | matches source | none |
| 6.6 skeletal spectral sequence | `B_•K_n`, weight `nℓ` | `N_r = K_n^{∧r}`; `E_1^{r,s} = 0` for `nr > nℓ`; restriction maps isomorphisms above `r_0`, `lim¹ = 0` | holds | none |
| 6.6 uniqueness (headline) | total degree `2nℓ+2`, scalar weight 1 | `r ≥ 3`: `p = 2nℓ+2−r < 2nℓ`, zero; `r = 2`: `D_2`, kernel `⟨γ⟩` | holds | none |
| 6.6 `ℓ = 2` | `K_n ∧ K_n` in bidegree `(4n, 2n)`; `n = 3` | only `α ⊗ α` (`a, b ≥ 2n`, `a + b = 4n`); `Sq⁵Sq²`: `(7,3)+(7,3) = (14,6)`, excess `3 < 6` | holds | none |
| 6.6 nonvanishing, classical | `z = x_1x_2y_1^{n−1}` on `(Bℤ/ℓ)²`; `ℓ = 2` separately | `βz = y_1^nx_2 − x_1y_1^{n−1}y_2`; `βP^nβz = y_1^{nℓ}y_2 − y_1^{(n−1)ℓ+1}y_2^ℓ`; `ℓ = 2`: `w² = y_1^{2n}y_2 + y_1^{2n−1}y_2²` | holds | none |
| 6.6 nonvanishing, base change | scalar-weight-1 basis elements of `E_1^{1,2nℓ}` of weight `q < nℓ` | `d_1` lands in weight-1 part of `H̃^{*,q}(K_n^{∧2})`, zero; weight `nℓ`: constant coefficients | image of `d_1` in `D_2` independent of `k` | none |
| 6.6 nonvanishing, comparison of operations | difference `θ ∈ A_ℓ`; `y_1 ⋯ y_n` at odd `ℓ` | `β(y_1 ⋯ y_n) = 0`: degree-two classes do not detect `β` | supplier does not provide | R02 |
| Lean `linearIndependent_dualMonomial`, `span_range_dualMonomial` | any `H`, `τ`, `ρ`; zero ring | `τ`-degree: `τ_i²` has 2, other terms ≤ 1; monic, pairwise coprime leading terms; zero ring trivial | true, not padding | none |

Downstream use: Margolis exactness (§4.4, used by NormResidueIsomorphism §3.3), 8 clauses: perfect `k`, `ℓ ≠ char k` → Conventions; smooth `X` → Conventions; `Č(X)`, `Σ̃Č(X)` → §4.3; `H̃^{*,*}(−, ℤ/ℓ)` → UnstableMotivicHomotopyTheory §§5.2–5.3; `Q_i` → §3.3; `ν_i`-variety → §4.4 (also NormVarietiesAndRostVarieties §0.2: R01); `s_d` → AlgebraicCobordismAndDegreeFormulas §3.2; exactness → §4.4 via §§4.1–4.3.

Downstream use: motivic degree theorem (§4.5), 9 clauses: `ν_n`-variety → §4.4; `E = R_tr(Č(X))` → §4.3 and UnstableMotivicHomotopyTheory §5.1; `DM` → MotivesAndAlgebraicCycles §4.6; `α ∈ H^{p,q}(Č(X))` → UnstableMotivicHomotopyTheory §5.2; `Q_n` → §3.3; `π` → §4.3; `τ′` → §§4.1, 4.3; `M`, `λ`, `y` → hypotheses; conclusion → §4.5 via §§4.2, 4.4 and MotivesAndAlgebraicCycles §4.18.

Downstream use: uniqueness of `βPⁿ` (§6.6, used by NormResidueIsomorphism §5.2), 8 clauses: operations ↔ classes on `B_•K_n` → §6.1 and UnstableMotivicHomotopyTheory §5.2 target 8; condition 1 → §6.2; simplicial suspension → UnstableMotivicHomotopyTheory §5.3 target 3; `βPⁿ` → §§2.1–2.2; reduction mod `ℓ` → UnstableMotivicHomotopyTheory §5.3 target 6; vanishing of `E_1` terms → §§6.4–6.5; skeletal spectral sequence → §6.6 with Tau Ceti `CochainComplex.spectralSequence`; `βPⁿ ∘ red ≠ 0` → §6.6 nonvanishing (one input open: R02). The consumer applies the theorem to an operation on classes modulo `ℓ`; the pull request's current tip states that form in NormResidueIsomorphism §5.3, with the sentence that it belongs in Layer 6 here.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | UnstableMotivicHomotopyTheory §2.3 | yes | yes |  |
| 0.1 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 0.1 | UnstableMotivicHomotopyTheory §5.2 | yes | yes | target 8: bijection for `p ≥ q`, HW Lemma 13.2 |
| 0.1 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 0.1 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 0.1 | MotivesAndAlgebraicCycles §4.4 | yes | yes |  |
| 0.1 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 0.1 | MotivesAndAlgebraicCycles §4.12 | yes | yes |  |
| 0.2 | UnstableMotivicHomotopyTheory §4.1 | yes | yes |  |
| 0.2 | UnstableMotivicHomotopyTheory §5.2 | yes | yes |  |
| 0.2 | UnstableMotivicHomotopyTheory §5.3 | yes | yes | target 5: bistable operations as compatible classes |
| 0.2 | MotivesAndAlgebraicCycles §4.4 | yes | yes |  |
| 0.2 | BordismFormalGroups §2.2 | yes | yes | Serre–Cartan computation, owned there |
| 1.1 | UnstableMotivicHomotopyTheory §3.1 | yes | yes |  |
| 1.1 | UnstableMotivicHomotopyTheory §4.2 | yes | yes |  |
| 1.1 | UnstableMotivicHomotopyTheory §4.3 | yes | yes | targets 3 and 4: lens spaces and their cofibre sequence |
| 1.1 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 1.1 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 1.1 | MotivesAndAlgebraicCycles §4.4 | yes | yes |  |
| 1.1 | MotivesAndAlgebraicCycles §4.12 | yes | yes |  |
| 1.2 | UnstableMotivicHomotopyTheory §4.2 | yes | yes |  |
| 1.2 | UnstableMotivicHomotopyTheory §4.3 | yes | yes | `B_gm Σ_ℓ` and the map `B_gm μ_ℓ → B_gm Σ_ℓ` |
| 1.2 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 1.2 | UnstableMotivicHomotopyTheory §5.4 | yes | yes | Euler classes |
| 1.2 | MotivesAndAlgebraicCycles §4.2 | yes | yes | transfers along finite maps, for the two transfer arguments |
| 1.2 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 1.3 | UnstableMotivicHomotopyTheory §3.1 | yes | yes |  |
| 1.3 | UnstableMotivicHomotopyTheory §4.2 | yes | yes |  |
| 1.3 | UnstableMotivicHomotopyTheory §4.3 | yes | yes |  |
| 1.3 | UnstableMotivicHomotopyTheory §5.2 | yes | yes | target 6: the model `K_n` |
| 1.3 | UnstableMotivicHomotopyTheory §5.4 | yes | yes | Thom classes |
| 1.3 | MotivesAndAlgebraicCycles §4.1 | yes | yes | finite correspondences as cycles finite over the source |
| 1.3 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 3.1 | BordismFormalGroups §2.2 | yes | yes | `A_ℓ` with its admissible basis, used for odd `ℓ` |
| 4.1 | UnstableMotivicHomotopyTheory §2.3 | yes | yes |  |
| 4.1 | UnstableMotivicHomotopyTheory §3.1 | yes | yes |  |
| 4.1 | UnstableMotivicHomotopyTheory §3.2 | yes | yes | purity |
| 4.1 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 4.1 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 4.1 | UnstableMotivicHomotopyTheory §5.4 | yes | yes | target 5: Thom isomorphism |
| 4.1 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 4.1 | MotivesAndAlgebraicCycles §4.9 | yes | yes |  |
| 4.1 | MotivesAndAlgebraicCycles §4.12 | yes | yes |  |
| 4.1 | MotivesAndAlgebraicCycles §4.13 | yes | yes |  |
| 4.1 | MotivesAndAlgebraicCycles §4.17 | yes | yes | `H^{a,b}(X,R) ≃ CH^b(X, 2b−a; R)`, smooth `X`, perfect field |
| 4.1 | MotivesAndAlgebraicCycles §4.18 | yes | yes | duality |
| 4.2 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 4.2 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 4.2 | AlgebraicCobordismAndDegreeFormulas §3.2 | yes | yes | divisibility over every field (Merkurjev); `s_d(ℙ^d) = d+1` |
| 4.3 | UnstableMotivicHomotopyTheory §0.1 | yes | yes | global weak equivalences |
| 4.3 | UnstableMotivicHomotopyTheory §2.3 | yes | yes |  |
| 4.3 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 4.3 | UnstableMotivicHomotopyTheory §5.3 | yes | yes | long exact sequence of the cofibre `Σ̃Č(X)` |
| 4.3 | MotivesAndAlgebraicCycles §4.2 | yes | yes | presheaves with transfers, `R_tr`, tensor product |
| 4.3 | MotivesAndAlgebraicCycles §4.3 | yes | yes |  |
| 4.3 | MotivesAndAlgebraicCycles §4.4 | yes | yes | weight-one groups: `H^{1,1} = O^×`, `H^{2,1} = Pic` |
| 4.3 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 4.3 | SchemeAndStackFoundations §2.15 | yes | yes | étale cohomology of a field as Galois cohomology; Hochschild–Serre |
| 4.4 | UnstableMotivicHomotopyTheory §3.1 | yes | yes |  |
| 4.4 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 4.4 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 4.4 | AlgebraicCobordismAndDegreeFormulas §3.2 | yes | yes |  |
| 4.5 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 4.5 | UnstableMotivicHomotopyTheory §5.3 | yes | yes |  |
| 4.5 | UnstableMotivicHomotopyTheory §5.4 | yes | yes | Thom isomorphism |
| 4.5 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 4.5 | MotivesAndAlgebraicCycles §4.9 | yes | yes | cancellation over a perfect field |
| 4.5 | MotivesAndAlgebraicCycles §4.18 | yes | yes | `R_tr(Y)` dualizable for smooth projective `Y`, perfect field |
| 4.5 | AlgebraicCobordismAndDegreeFormulas §3.2 | yes | yes |  |
| 5.1 | UnstableMotivicHomotopyTheory §0.1 | yes | yes |  |
| 5.1 | UnstableMotivicHomotopyTheory §0.2 | yes | yes |  |
| 5.1 | UnstableMotivicHomotopyTheory §0.3 | yes | yes | radditive presheaves; `Norm/k` is an admissible category there |
| 5.2 | MotivesAndAlgebraicCycles §4.1 | yes | yes | the definition, read with normal sources |
| 5.2 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 5.2 | MotivesAndAlgebraicCycles §4.8a | yes | yes | finite relative cycles over a noetherian base, pullback and composition |
| 5.3 | UnstableMotivicHomotopyTheory §0.2 | yes | yes |  |
| 5.3 | UnstableMotivicHomotopyTheory §0.3 | yes | yes |  |
| 5.3 | UnstableMotivicHomotopyTheory §0.4 | yes | yes | targets 2 and 4: preimages; functors commuting with filtered colimits |
| 5.3 | UnstableMotivicHomotopyTheory §1.2 | yes | yes | target 7 |
| 5.3 | UnstableMotivicHomotopyTheory §2.1 | yes | yes | target 7 |
| 5.3 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 5.4 | UnstableMotivicHomotopyTheory §0.3 | yes | yes |  |
| 5.4 | UnstableMotivicHomotopyTheory §1.1 | yes | yes |  |
| 5.4 | UnstableMotivicHomotopyTheory §1.3 | yes | yes |  |
| 5.4 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 5.5 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 5.5 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 5.5 | MotivesAndAlgebraicCycles §4.9 | yes | yes |  |
| 5.6 | UnstableMotivicHomotopyTheory §0.4 | yes | yes |  |
| 5.6 | UnstableMotivicHomotopyTheory §0.5 | yes | yes | target 2: universal property of the localization |
| 5.6 | UnstableMotivicHomotopyTheory §1.2 | yes | yes |  |
| 5.6 | UnstableMotivicHomotopyTheory §2.1 | yes | yes |  |
| 5.6 | UnstableMotivicHomotopyTheory §5.1 | yes | yes | `u` forgets transfers |
| 5.6 | MotivesAndAlgebraicCycles §4.1 | yes | yes |  |
| 5.6 | MotivesAndAlgebraicCycles §4.4 | yes | yes |  |
| 5.6 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 5.6 | MotivesAndAlgebraicCycles §4.8a | yes | yes |  |
| 5.6 | MotivesAndAlgebraicCycles §4.9 | yes | yes |  |
| 5.6 | EtaleHomotopyTypes §5.2 | yes | yes | `Sing_an` of simplicial locally finite-type complex schemes |
| 6.1 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 6.1 | UnstableMotivicHomotopyTheory §5.2 | yes | yes | representability; target 6: `K_n` |
| 6.1 | MotivesAndAlgebraicCycles §4.1 | yes | yes |  |
| 6.1 | MotivesAndAlgebraicCycles §4.2 | yes | yes |  |
| 6.1 | MotivesAndAlgebraicCycles §4.8a | yes | yes |  |
| 6.3 | UnstableMotivicHomotopyTheory §3.1 | yes | yes |  |
| 6.3 | UnstableMotivicHomotopyTheory §4.3 | yes | yes |  |
| 6.3 | UnstableMotivicHomotopyTheory §5.1 | yes | yes |  |
| 6.3 | UnstableMotivicHomotopyTheory §5.4 | yes | yes |  |
| 6.3 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 6.3 | MotivesAndAlgebraicCycles §4.12 | yes | yes |  |
| 6.3 | MotivesAndAlgebraicCycles §4.13 | yes | yes |  |
| 6.4 | MotivesAndAlgebraicCycles §4.6 | yes | yes |  |
| 6.4 | MotivesAndAlgebraicCycles §4.9 | yes | yes | cancellation, which extends the Tate Hom groups to `R_tr(X)(q)[p]` |
| 6.4 | MotivesAndAlgebraicCycles §4.12 | yes | yes |  |
| 6.4 | MotivesAndAlgebraicCycles §4.19 | yes | yes | Hom groups between Tate objects, zero in negative weight |
| 6.6 | UnstableMotivicHomotopyTheory §5.3 | yes | yes | target 1: long exact sequences of cofibre sequences |
| 6.6 | BordismFormalGroups §2.2 | yes | partly | classical operations and admissible basis yes; faithful action on `(Bℤ/ℓ)^N` not for odd `ℓ` (R02) |

- Source locators checked against the text this round: 24 in HW (Definitions 1.17, 14.26, 15.7, 15.8; Construction 14.27; Lemmas 14.28, 14.31, 15.29, 15.39, 15.41, 15.43, 15.44; Theorems 13.18, 13.20, 14.34, 15.28, 15.38; Proposition 15.30; Construction 13.19, 15.42; (15.40); Examples 15.8.1, 15.8.2; the `ℓ = 2` proof of 15.38) and 6 in Voevodsky, *Reduced power operations* (Propositions 3.7, 3.8, Lemma 6.17, Theorem 9.4, Lemma 9.8, Theorem 10.3). The remaining sampled locators were checked in the earlier round against the same texts, which the head does not change.
- Library declarations opened at the pins: `CochainComplex.spectralSequence` (TauCeti/Algebra/Homology/SpectralSequence/Filtered/SpectralObject.lean), present.
- Cross-roadmap citations resolved: the 118 rows above, against main for MotivesAndAlgebraicCycles, BordismFormalGroups, SchemeAndStackFoundations and EtaleHomotopyTypes and against this head for UnstableMotivicHomotopyTheory and AlgebraicCobordismAndDegreeFormulas; the numbered targets cited (§0.4 targets 2 and 4, §0.5 target 2, §1.2 target 7, §2.1 target 7, §5.2 targets 6 and 8, §5.3 targets 1 and 5) are the same at the pull request's current tip.
- Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 64 and 68) and nothing else. `#check @name` for all six declarations shows `H`, `[CommRing H]`, `τ`, `ρ` in each type that uses them. One-tactic probe: `simp [dualMonomial]` makes no progress on either theorem.
- Automatic checks: all passed at this head.
- Overlap check: read MotivicHomotopyAndCobordismDictionary, MotivesAndAlgebraicCycles, StableHomotopyKTheoryPartII, BordismFormalGroups; the classical Steenrod algebra and the Serre–Cartan computation are shared with BordismFormalGroups, which owns them (§2.2) and is cited. Within this pull request, `ν_i`-varieties are shared with NormVarietiesAndRostVarieties (R01).

Source independence: 9 passages compared with 2 sources this round (§5.3 definition and Nisnevich step, §6.2, §6.4, §6.5 lemma, §6.6 statement, proof and the two new targets, against HW; §2.2 against Voevodsky), none shared beyond statements that can be written one way (the longest common run is 13 words, in the definition of a `G`-local hensel scheme); largest share HW, about 145 of about 225 locators; contents compared with HW in the earlier round: Layers 5–6 keep the order the `*Needs:*` lines force, with the roadmap's own cuts (§5.6, the skeletal spectral sequence and nonvanishing targets of §6.6): independent.

Research link: Layers 4 and 6 are the Margolis exactness, the motivic degree theorem and the uniqueness of `βPⁿ` that Voevodsky (*On motivic cohomology with ℤ/ℓ-coefficients*, 2011) and Haesemeyer–Weibel (2019) use to prove the norm residue theorem; this rests on the README's overview and on HW §§6.7, 13.6–13.7 and 15.8, which I read.

Scope: mainstream mathematics — headline targets are stated in Voevodsky, Publ. Math. IHÉS 98 (2003), and Haesemeyer–Weibel, Annals of Mathematics Studies 200, Princeton University Press 2019; venues verified in the earlier round (Numdam; DOI 10.23943/princeton/9780691191041). No cited author is the pull request's author.

## Not verifiable

- Suslin–Voevodsky, Invent. Math. 123 (1996), 5.16 and 6.8; Morel–Voevodsky §3.3; Voevodsky, *Motivic cohomology with ℤ/2-coefficients*, Theorem 2.11; Nakaoka 1957; Dold 1958; Whitehead X.2.2: not opened. The statements they back were checked against HW or by computation.
- Milnor 1958 and Steenrod–Epstein, for the faithful action of R02: not opened; the remark gives no locator into them.

## Source issues

- **Gap** in HaesemeyerWeibel2019 at Corollary 6.34, p. 91 of the authors' version: the source says the operation `φ_V` on classes modulo `ℓ` satisfies the hypotheses of Theorem 6.33; it should be a uniqueness theorem for operations on `H^{2b+1,b}(−, ℤ/ℓ)` (Voevodsky 2011, Theorem 2.1), since 6.33 is for integral classes; affects the proof.
- **Error** in HaesemeyerWeibel2019 at the proof of Theorem 15.38 for `ℓ = 2`, p. 259 of the authors' version: the source says `H̃^{4n,2n}(K_n)` and `H̃^{4n+2,2n}(B_•K_n)` are `ℤ/2`; it should allow more for `n ≥ 3` (`Sq⁴Sq²`, `Sq⁵Sq²`), the edge-map argument still giving the theorem; affects the proof.
- **Gap** in HaesemeyerWeibel2019 at Lemma 15.41, p. 259 of the authors' version: the source says the second vanishing clause holds with no condition on `r`; it should require `r ≥ 2` (`x ↦ {7,3}x̄` at `ℓ = 3` over `ℚ`, `r = 1`); affects nothing.

## For the human reviewers

- none
