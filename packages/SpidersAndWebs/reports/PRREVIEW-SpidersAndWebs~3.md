# Review of SpidersAndWebs (pull request #4036 at 32c71a6)

**Verdict:** needs changes

**Summary.** Six findings need changes. Each can be fixed by editing the sentence where it occurs. Three are in definitions:
- A self-dual generating object in the presentations of §0.3 comes with no relation making its self-duality symmetric. As a result the Temperley–Lieb Check of §0.3 is false, and the self-dual spiders of Layers 7–8 present larger categories than intended.
- The `G₂` spider is declared over `ℤ[q^(±1/2)]`, yet one of its rules divides by `q² − 1 + q⁻²` and `q + 1 + q⁻¹`.
- Layer 8 omits one of the two vertex generators that its own associativity relation uses.

The other three:
- §3.1's value of the pivotal twist for `n = 2` contradicts §3.1's own Check; the dimensions force the twist to be trivial.
- §2.3 attributes to Elias's Proposition 2.16 a normal form that the proposition does not state, and §3.2's spanning route needs the form it does state.
- One negative-control value in §1.2 is miscomputed.

There are also nine small corrections and two format notes. Nothing is left for a human to decide.

## R01 (P2) — A self-dual generating object has a free self-duality, so the presentations of §0.3 are larger than the categories they are meant to present

An implementer who follows §0.3 gets presented categories in which a self-dual object has an extra automorphism. This breaks the Temperley–Lieb Check of §0.3. It also breaks the spiders of Layers 7 and 8, whose objects are all self-dual. In §0.3 (lines 158–159) a self-dual object is "declared self-dual, by a generating isomorphism to their dual", with no further relation.

For such an object, `θ = φ⁻¹ ∘ φ^∨ ∘ j_X` is an automorphism of `X` on which no relation acts. The interpretation in finite-dimensional `ℚ`-vector spaces with `X ↦ ℚ²` and `φ ↦` the form `B = [[1, 1], [0, 1]]` respects the presentation of the first Check (lines 185–187), taking `δ` equal to the loop value of this interpretation. It sends `θ` to `B⁻¹Bᵀ = [[0, −1], [1, 1]]`, which is not a scalar. In `TL(ℚ, δ)`, however, `End(of 1)` is `ℚ` (one planar matching, TemperleyLieb §3.1). So the presented category is not equivalent to `TL(R, δ)`.

The second Check (lines 188–189) misses the same extra morphisms. In the free pivotal category, `End X` contains `𝟙_X` beside every closed diagram, including the closed loops. With `2 • 𝟙_X = 0` it is therefore an infinite `𝔽₂`-vector space, not `ℤ/2`. Its conclusion, `End X ⊗ ℚ = 0`, stays true.

The sources assume the missing relation:
- Kuperberg and Sikora–Westbury work with unoriented edges, in which the rotation `θ` is the identity.
- Bodish–Elias–Rose–Tatham remove duals from the pictures only for objects with Frobenius–Schur indicator one, which they call naturally self-dual (BERT line 286–291).

Repair:
- In §0.3, give each self-dual generator a sign `ε ∈ {±1}` and the relation `φ^∨ ∘ j_X = ε φ`. Layers 7 and 8 and the Temperley–Lieb Check use `ε = 1`.
- In the second Check, write "`End X` is a nonzero `𝔽₂`-vector space, so `End X ⊗ ℚ = 0`".

## R02 (P2) — `Γ_n` is pivotal for `g` itself, not for a twist of `g`; the value given for `n = 2` contradicts §3.1's own Check

As written, the pivotal structure in the main theorems (§§3.3 and 4.1, "pivotal" equivalences) is left open, and the open part is given a wrong value. §3.1 (lines 437–440) says the preserved structure is that of `g`, "possibly twisted by a character … Determining that character is part of this target; for `n = 2` it is `λ ↦ (−1)^⟨λ,h⟩`".

A pivotal functor preserves dimensions:
- In the spider the oriented `k`-circle is `[n choose k]` (Cautis–Kamnitzer–Morrison (2.11); §2.2).
- §3.1's own Check computes the `g`-dimension of `Λ^k` as `[n choose k]`.
- Twisting `g` by a character `χ` multiplies `dim Λ^k` by `χ(ω_k)` and `dim (Λ^k)*` by `χ(ω_k)⁻¹`.

So `Γ_n` can be pivotal for `gχ` only when `χ(ω_k) = 1` for all `k`, that is, when `χ` is trivial. For `n = 2` the stated character would give `dim Λ¹ = −[2]`, while `Γ₂` sends the oriented circle to `[2]`.

The character `(−1)^⟨λ,h⟩` of QuantumGroupsAtRootsOfUnity 10.2 belongs to the functor out of `TL(k, −[2]_q)`, whose loop is `−[2]`. That is the composite of §4.3, not `Γ₂`: the functor `TL(R, −δ) ⥤ Sp_R(SL₂)` of §2.4 is monoidal but not pivotal, since it sends the loop `−δ` of TL to the oriented circle `δ` of the spider.

Repair: state in §3.1 that `Γ_n` is pivotal for `g`, and remove "possibly twisted … part of this target". The `n = 2` twist would sit naturally in §4.3, where it relates TL's pivotal structure to `g`.

## R03 (P2) — §2.3 attributes an `F`-before-`E` normal form to Elias's Proposition 2.16; that proposition is the inward–outward decomposition, which §3.2's spanning route needs

The input that §3.2 takes from §2.3 is not the statement that §2.3 provides. §2.3 (lines 400–401) asks for ladders "in which all `F` rungs precede all `E` rungs (Elias, Proposition 2.16)".

What Elias actually states:
- Elias classifies a rung as outward when its labels move apart within `[0, n]`, and inward in the opposite case. An IO ladder is an inward ladder above an outward ladder, and Proposition 2.16 says that IO ladders span `Fund⁺` (Elias lines 1036–1098).
- Outward is not the `E`/`F` distinction. In his Example 2.12, both `(2,4) → (1,5)` (an `F` rung) and `(2,4) → (5,1)` (an `E^(3)` rung) are outward (Elias lines 1044–1063).
- Definition 2.20 and Claims 2.21–2.22, which §3.2 cites, "Assume Proposition 2.16" in this form, with the middle weight of an IO ladder taken in the `sl_n` dominance order (Elias lines 1158–1187).

The `F`-before-`E` statement is true: it follows from the triangular decomposition of `U̇` carried along the ladder relations. But it gives no middle weight to filter by.

Repair: state Elias's form in §2.3, namely that every morphism of `Sp⁺` is a combination of outward ladders followed by inward ladders, with rungs classified as in his §2.3. If the `F`-before-`E` form is also wanted, give it its own locator.

## R04 (P2) — The `G₂` spider cannot be defined over `ℤ[q^(1/2), q^(−1/2)]` with the rules cited, because rule `S₈` has denominators

As written, the `G₂` presentation is not a family of relations over its stated ring. §7.1 (line 710) defines all three spiders "over `ℤ[q^(1/2), q^(−1/2)]`", with the `G₂` rules `S₁–S₈` of Sikora–Westbury's Definition 7.1. Rule `S₈` (SikoraWestbury line 988), which is also the last relation of Kuperberg's (4) (Kuperberg line 635), has the coefficients `1/(q² − 1 + q⁻²)` and `1/(q + 1 + q⁻¹)`. Neither denominator is a unit of `ℤ[q^(±1/2)]`, whose units are `±q^(k/2)`. §7.2 already works over rings in which these two elements are invertible.

Repair: define the `G₂` spider over `ℤ[q^(±1)][(q² − 1 + q⁻²)⁻¹, (q + 1 + q⁻¹)⁻¹]`, keeping the `A₂` and `B₂` spiders over the stated ring.

## R05 (P2) — Layer 8 lists one family of trivalent vertices, but the associativity relation it lists needs a second family

As written, the presentation of `Web(sp_2n)` is not that of Bodish–Elias–Rose–Tatham, and the relation list cannot be written with the generators given. Layer 8 (lines 774–776) has "generating morphisms the trivalent vertices `1 ⊗ k → k + 1`" and lists associativity among the relations.

Their Definition 1.1 (BERT lines 23–31) has two families of generators, `1 ⊗ k → k + 1` and `k ⊗ 1 → k + 1` for `1 ≤ k ≤ n − 1`. Its associativity relation (1.2d) equates two composites `1 ⊗ k ⊗ 1 → k + 2`, and each passes through a vertex of the second family. Planar rotation keeps the cyclic order of the three edges, so for `k ≥ 2` the second vertex is not a rotation of the first.

Repair: add "and `k ⊗ 1 → k + 1`, for `1 ≤ k ≤ n − 1`".

## R06 (P2) — The negative control in the second Check of §1.2 is miscomputed

The Check of §1.2 (lines 272–273) says that with the opposite sign convention in `M'` the composite "would be the non-symmetric polynomial `Σ_U q^(2ℓ(U, S∖U))`".

With the exponent `+ℓ(U, S∖U)` in `M'`, each term of `M ∘ M'` is `(−1)^(kl)(−q)^(ℓ(U,S∖U) + ℓ(S∖U,U)) = (−1)^(kl)(−q)^(kl) = q^(kl)`, so `M ∘ M' = choose (k+l) k · q^(kl) · id`. For `k = l = 1` and `S = {1, 2}` this gives `2q`, where the Check claims `1 + q²`. The main claim `M ∘ M' = [k+l choose k]` is right: here it gives `q⁻¹ + q`, as in Cautis–Kamnitzer–Morrison's verification of (2.4) (CKM lines 579–597).

Repair: "would be `choose (k+l) k · q^(kl)`, which is not invariant under `q ↦ q⁻¹`".

## C01 — TemperleyLieb Layer 8 is cited as the owner of the classical corollaries at `δ = ±2`, but that layer disclaims them

The citations are in §4.3 (lines 561–562), the Scope (lines 857–858) and the supplier contracts (line 938). TemperleyLieb's Layer 8, at its open head, says that the Rumer–Teller–Weyl basis, Clebsch–Gordan and the `Rep(SL₂)`, `Rep(GL₂)` and `Rep(PGL₂)` statements belong to the roadmap that owns the comparison with tilting modules. QuantumGroupsAtRootsOfUnity 10.2 places them in its 10.3–10.7.

Pointing these citations to QuantumGroupsAtRootsOfUnity 10.3–10.7, already a supplier, also removes the only citation that only the TemperleyLieb revision defines.

## C02 — TwoKacMoodyAlgebras is listed as a supplier although nothing depends on it

It appears in Layer 5's Dependencies (lines 653–654) and has its own supplier subsection (lines 962–965), which itself says that nothing in this roadmap depends on it. Keeping it in the Scope's "Owned elsewhere" and in the prose of §5.4, and dropping it from those two places, would stop the roadmap waiting on that open roadmap.

## C03 — In §7.3, `Rep_q(G)` should be `Rep_(t³)(G)`

Layer 7's `q` is Kuperberg's, which is the square of QuantumGroupsAtRootsOfUnity's `q` (Conventions; Bodish–Elias–Rose–Tatham compare Kuperberg's `Web_q` with representations of `U_√q`, BERT line 389). With `t⁶ = q`, the target of the functor (line 746) is therefore `Rep_(t³)(G)`.

## C04 — Sikora–Westbury's `A₂` statements are for webs with crossings, over rings containing `q^(±1/6)`

§7.2 (lines 728–730) states them for the crossingless spider over rings with `q^(1/2)`. In Sikora–Westbury §5, rules `S₅` and `S₆` resolve crossings with coefficients in `q^(±1/6)`, and `S₇` lives in an annulus (SikoraWestbury lines 713–765).

A sentence saying that in the disk without crossings only `S₁–S₄` apply, and that their overlaps involve only `q^(±1/2)`, would make the stated ring hypothesis follow from Corollary 5.1.

## C05 — Elias proves his clasp conjecture for `n ≤ 4`; it is not "verified only by computer"

The Scope (lines 866–867) says it is "verified only by computer for `n ≤ 4`". Elias says he proves the formula for `n ≤ 4` (abstract, Elias line 12) and that Conjecture 3.16 holds for `n ≤ 4` by his formulas (Elias line 2453). Write "proved by Elias for `n ≤ 4`, open beyond".

## C06 — The names `AltSp`, `SymSp` and `SuSp` are not Tubbenhauer–Vaz–Wedrich's

In the arXiv version cited, the categories are `N-Web_g`, `N-Web_r` and `N-Web_gr` (Definitions 2.5 and 2.7, TVW lines 453–470). Either use these names in §§6.1–6.2 (lines 665, 674–676) or say that the other names are this roadmap's.

## C07 — Most declarations of `Suggested.lean` are padding rather than acceptance tests

As the docstring correctly says, no headline theorem is statable at the pins, and none of the following is one:
- `IsNBounded` is used by no statement.
- `Point`, `Gen` and `Gen.source`/`target`/`Valid` set up generator data that nothing in the file uses.
- The four examples (lines 171–174) compute small values by `rfl` and `decide`.
- `card_minusculePath_two` is the first Check of §1.4.

The examples and the generator data would sit better as the Check of §2.1, which already says the same thing. `card_minusculePath_two` could stay, marked as a sanity check (its docstring already calls it a Check). `IsNBounded` could go, or be used.

## C08 — §9.4 cites Proposition 7.11 for full faithfulness of the Hecke functor, which that proposition does not cover

§9.4 (lines 828–830) cites Proposition 7.11 for "the functors from them" being fully faithful. Proposition 7.11 covers `ψ_k` and the functors out of the `q`-Brauer category. For the Hecke category, Sartori–Tubbenhauer cite Tubbenhauer–Vaz–Wedrich, Lemma 2.25 (SartoriTubbenhauer lines 2671–2678); add that locator.

## C09 — The crossing of §5.5 should name its source word

The ladder of lines 629–632 starts with an `E^(b)` rung and ends with an `F^(a)` rung, with `b − a = k − l`. It goes from `(l, k)` to `(k, l)`; read from `(k, l)`, it would end at `(2k − l, 2l − k)`. This matches the mirror of Cautis–Kamnitzer–Morrison's `F^(b)`-then-`E^(a)` ladder from `(k, l)` (Lemma 6.1.1, Corollary 6.2.3). Writing "the crossing `(l, k) → (k, l)`" removes the ambiguity.

## N01 — The README and the Lean file name different things

The README puts `deltaBinomial` and `FGPHopfModuleCat` in backticks (lines 193, 222, 280), but `Suggested.lean` does not declare them. Conversely, `IsNBounded`, `MinusculePath`, `card_minusculePath_two`, `Gen` and the four theorems about `tensorIdealSpan` are not named in the README.

## N02 — The module docstring of `Suggested.lean` needs rewording

It calls its contents "headline acceptance signatures" although they are Layer 0–2 infrastructure. It also carries process wording ("so that contributors and reviewers converge…", "`sorry` is allowed in this human-owned roadmap library") and writes `Fund_R(SL_n)` where the README has `FundRep_R(SL_n)`.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.2 universal property (`tensorIdealSpan_le_kerIdeal_iff`) | `F` strong monoidal, `F f = 0`, `W ◁ f` | `F(W◁f) = μ⁻¹(FW ◁ F 0)μ = μ⁻¹F(W◁0)μ = 0`; needs no `MonoidalPreadditive D` | true | none |
| 0.2 explicit description (`tensorIdealSpan_hom_eq`) | whisker `W″ ◁ (a ≫ (W◁s▷W′) ≫ b)` | equals associator-conjugate of `(W″⊗W)◁s▷W′`; sums need `MonoidalPreadditive C`, in scope | true | none |
| 0.2 Check | discrete `ℕ`, `n ◁ (2•𝟙₀)` | `= 2•𝟙ₙ`; ideal `2ℤ` on each `End n`, zero elsewhere | true | none |
| 0.3 Check 1 | `ℚ²`, `φ = [[1,1],[0,1]]` | `θ ↦ [[0,−1],[1,1]]` non-scalar; `End(of 1)` in `TL(ℚ,δ)` is `ℚ` | false | R01 |
| 0.3 Check 2 | `End X`, relation `2•𝟙_X = 0` | contains `𝟙_X` beside each closed diagram: infinite over `𝔽₂`; `⊗ ℚ = 0` | value false | R01 |
| 0.4 Check | `ℤ[ℤ/2]`: sign module; trivial `ℤ/2` | `ℤ` free of rank 1; `ℤ/2` torsion, not projective | true | none |
| 1.1 Checks | `[4 choose 2]`, `[−1 choose 2]` | `(δ²−2)(δ²−1)` → `q⁴+q²+2+q⁻²+q⁻⁴`; `(−1)(−[2])/[2] = 1 = signedGaussian(−1,2)` | true | none |
| 1.2 Check 1 | `n = 2`, `E` and `F` on `x₁⊗x₂ − q x₂⊗x₁` | `E`: `q − q = 0`; `F`: `q − q = 0`; `p₁ = −q·cap`: `(−q)(−q⁻¹) = 1` | true | none |
| 1.2 Check 2 | `k = l = 1`, `S = {1,2}` | `M∘M′ = q⁻¹+q`; flipped sign gives `2q`; Check says `1+q²` | control false | R06 |
| 1.3 tilting | `Λ^k` minuscule | `Λ^k = Δ(ω_k) = ∇(ω_k)`; QuantumGroupsAtRootsOfUnity 4.2, 4.3, 8.2 present at its head | true | none |
| 1.4 Checks | `n=3`, `w=(1,1,1)`; `n=2`, `m=2` | ballot words 111,112,121,123 → `1,2,1`, `1+4+1=6`; Dyck paths of length 4: `2 = catalan 2` | true | none |
| 1.5 Hom ranks | Elias proof of Theorem 2.58 | free of rank #`{(e,f) : w_e = y_f}` via `Hom(Δ,∇)`, `Ext¹ = 0`; README same | supported (source sketches) | none |
| 2.2 Check | `n = 2, 3` | `[2 choose 1] = δ`; `[3] = δ² − 1` = CKM (2.11) | true | none |
| 2.3 Proposition 2.16 | Elias Example 2.12 | outward: `(2,4)→(1,5)` (`F`) and `(2,4)→(5,1)` (`E^(3)`) | misattributed | R03 |
| 3.1 `n = 2` twist | `dim Λ¹` for `g`, `g·(−1)^⟨λ,h⟩` | `Γ₂(circle) = [2] = dim_g`; twisted gives `−[2]` | false | R02 |
| 3.2 freeness | `δ ↦ v+v⁻¹` | injective `ℤ[δ] → A`; independence over `A` pulls back | true | none |
| 3.3 headline | Elias Theorem 2.58 | any `ℤ[q,q⁻¹]`-algebra, equivalence onto tensor products of `V_ωa ⊗ k`; README same | true | none |
| 4.1 headline, `n = 2` | QuantumGroupsAtRootsOfUnity 10.2 | `Karoubi(Mat_ TL(k,−[2]))` ≌ `Tilt_q(SL₂)` for every `q`, consistent | true | none |
| 5.1 `n`-bounded | `(3,−1)`, `n = 2` | not in `[0,2]²`, killed; CKM §4.1 `0 ≤ kᵢ ≤ n` = `IsNBounded` | true | none |
| 5.2 skew Howe | CKM Theorem 4.2.2 (1)–(4) | four clauses match; flatness/Koszulity from Berenstein–Zwicknagl 2.33, 2.28 in proof | true | none |
| 5.4 Check | `(FE)² 1₍₁,₁₎` | `EF1₍₂,₀₎ = [2]1₍₂,₀₎` (target `(3,−1)` killed) → `[2]FE`; `(−e₁)² = [2](−e₁)` | true | none |
| 5.5 Check | `n = 2`, `k = l = 1` | `s(id + q⁻¹e) = s + s⁻¹e`; trivial summand `s − s⁻¹(s²+s⁻²) = −s⁻³` = CKM `−q^(−1−1/n)` | true | none |
| 6.2 Check | `N = 1` | green `[1 choose 2] = 0`; red `[2 choose 2] = 1 = dim S²(1-dim)` | true | none |
| 7.1 `A₂`, `B₂` | Kuperberg §4, SW §§5–6 | circle `q+1+q⁻¹`, bigon `−(q^½+q^−½)`; `B₂` 1-circle `−(q²+q+q⁻¹+q⁻²)` | true | none |
| 7.1 `G₂` ring | SW `S₈`, Kuperberg (4) | coefficients `1/(q²−1+q⁻²)`, `1/(q+1+q⁻¹)` outside `ℤ[q^±½]` | ill-defined | R04 |
| 7.2 confluence | SW Cor. 5.1–5.2, Thm 6.2, Thm 7.2 | hypotheses `q^±1/6` (crossings), `q` unit, `q²−1+q⁻²` and `q+1+q⁻¹` units | `A₂` ring differs | C04 |
| 7.3 Checks | `G₂` qdim, `v² = q_K` | `(2ρ,μ) ∈ {0,±2,±8,±10}` → `q_K^(0,±1,±4,±5)`; `7` at `q = 1` | true | none |
| 8 Check | `n = 1` | `−[1][4]/[2] = −(q²+q⁻²)` = BERT Prop. 2.5 | true | none |
| 8 generators | BERT (1.1), (1.2d) | two families `1⊗k→k+1`, `k⊗1→k+1`; (1.2d) uses the second | omitted | R05 |
| 9.1 coideal | `Bᵢ = Fᵢ − Kᵢ⁻¹Eᵢ`, our `Δ` | `Δ(Bᵢ) = Bᵢ⊗Kᵢ⁻¹ + 1⊗Bᵢ` → right coideal; ST's `Δ` gives left | true | none |
| 9.3 Howe pairs | ST Theorem A | ext `(so_n,so_2k)`, sym `(so_n,U̇ sp_2k)`, ext `(sp_n,sp_2k)`, sym `(sp_n,U̇ so_2k)` = README | true | none |
| 9.4 `q`-Brauer | ST Defs 7.8–7.9, Prop. 7.11 | `ψ_k` iso and Brauer functors fully faithful; Hecke functor from TVW Lemma 2.25 | mostly | C08 |
| 2.1 Check / `Gen.Valid` | `n = 3`, merge `(1,2)`, tag `1` | `1+2 = 3 > n−1 = 2` invalid; tag target `(2, ↓)` | true | none |
| `card_minusculePath_two` | `m = 0, 1, 2` | `1, 1, 2` ballot paths = `catalan 0,1,2` | true (mirrors Check) | C07 |

- Source locators opened and read in the text: about 90 (CKM about 26, Elias about 20, Kuperberg 6, Sikora–Westbury 10, BERT 6, Sartori–Tubbenhauer 12, TVW 10), all in the arXiv versions.
- Library declarations opened at the pins: Tau Ceti `MonoidalIdeal`, `MonoidalQuotient`, `toMonoidalQuotient`, `MorphismIdeal.lift`, `Functor.kerIdeal`, `PivotalCategory`, `FiniteHopfModuleCat` (with `unitEvalNatIso`), `qInt`, `qInt_add_inv_eq_laurentEval`, `quantumBinomial`, `CellularBasis`, `circlesCommuteAt_smul_id`, and the `Mat_`/`Karoubi` monoidal instances. Mathlib `CategoryTheory.Free` (no monoidal instance), `catalan`, `DyckWord.card_dyckWord_semilength_eq_catalan`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`.
- No generated tensor ideal, monoidal `Free R C` or quantum binomial in `δ` at the pins, so §§0.1, 0.2 and 1.1 duplicate nothing.
- Cross-roadmap citations resolved: QuantumEnvelopingAlgebras 0.1, 0.3, 1.1–1.2, 3.1–3.2, 4.1, 5.3; QuantumGroupsAtRootsOfUnity (open head) Conventions, 1.1–1.7, 2.2–2.3, 3.2, 4.2–4.3, 6.3–6.4, 8.1–8.4, 9.1–9.2, 10.2; TemperleyLieb §§2.5, 3.1, 3.1a, 3.5, 5.1, 7.1, 7.2 (main) and Layer 8 (open head); Foams 0.9; DiagrammaticCoherence §§0.1–0.3 and Layer 5; PivotalSpherical; TypeAHeckeAlgebras.
- Dependency check output: `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`. No UPWARD or CYCLE line, and no roadmap cites SpidersAndWebs.
- Elaboration: the file elaborates against the pinned libraries with only `sorry` warnings. A probe copy ran `#check @name` on every declaration: each type matches its README statement, `MonoidalPreadditive C` is in the two theorems that need it, and no binder was lost. One-tactic probes (`simp`, `decide`) close none of the three sorried theorems.
- Automatic checks on this head: all passed.
- Ownership against the 45 open roadmap pull requests whose heads were available was checked by object. KhovanovArcAlgebras' web algebras are foam-level, and EquivariantGlNLinkHomology's MOY evaluation comes from Foams/Robert–Wagner; neither is owned here.

Downstream use: Elias's integral presentation theorem (§3.3), 7 clauses: commutative `A`-algebra `R` → Conventions; `Sp_R(SL_n)` → §2.1 via §0.3 (DiagrammaticCoherence §§0.1–0.3, Layer 5; TemperleyLieb §7.2); `FundRep_R(SL_n)` → §1.3 via §0.4 and QuantumEnvelopingAlgebras 3.2; `Λ^k_R` → §1.2 and QuantumEnvelopingAlgebras 4.1; `Γ_n` → §3.1; "pivotal" → no provider for which structure (R02); "equivalence" → §§1.5, 3.2 and Mathlib `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`.

Downstream use: the tilting equivalence (§4.1), 5 clauses: field `k`, `q ∈ kˣ` → Conventions; `Mat_` and `Karoubi` monoidal → Tau Ceti `CategoryTheory.Mat_.instMonoidalCategory`, `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`; `Sp_k(SL_n)` → §2.1; `Tilt_q(SL_n)` → QuantumGroupsAtRootsOfUnity Layer 8; equivalence → §3.3 with QuantumGroupsAtRootsOfUnity 8.1–8.2 (pivotal: R02).

Downstream use: quantum skew Howe duality (§5.4), 5 clauses: `U̇(gl_m)` over `ℚ(v)` → QuantumEnvelopingAlgebras 5.3; the `n`-bounded quotient → §5.1 with Tau Ceti `MorphismIdeal`; `Sp⁺` → §2.2; `Ψ^n_m` → §5.4 with rungs from §2.3; full faithfulness → §5.3 (CKM Theorem 4.4.1) and §3.3.

Overlap check: read TemperleyLieb (main and open head), QuantumGroupsAtRootsOfUnity, TwoKacMoodyAlgebras, EquivariantGlNLinkHomology, TensorProductAlgebrasAndKnotHomology, Foams, QuantumGroups. Shared objects and their owners:
- the `n = 2` comparison with tilting modules: QuantumGroupsAtRootsOfUnity 10.2, cited;
- the classical `δ = ±2` corollaries: QuantumGroupsAtRootsOfUnity 10.3–10.7, misattributed (C01);
- categorified skew Howe duality: TwoKacMoodyAlgebras, cited;
- the raw web syntax: Foams 0.9, cited.

Nothing is owned twice.

Source independence: 16 passages compared with 7 sources, none shared beyond forced phrases (the relation names of CKM §2.2, the irreducibility conditions of SW Cor. 5.2); largest share CKM, about 40 of roughly 110 source locators; contents compared with CKM: independent (CKM §§3, 5 are split across Layers 1–3, Layers 0, 4 and 6–9 have no CKM counterpart, Layer 3 follows Elias as the dependencies force).

Research link: Layers 2–5 are Cautis–Kamnitzer–Morrison's presentation theorem and skew Howe duality (2014) and Elias's light-ladder basis (2015). Layer 5 is the decategorified form of the categorified skew Howe duality planned in TwoKacMoodyAlgebras for colored link homology; README Summary and Layer 5, CKM §1.

## Not verifiable

- Doty 2003, Theorem 4.2; Berenstein–Zwicknagl, Propositions 2.28 and 2.33; Andersen–Stroppel–Tubbenhauer; Robert–Wagner, Theorem 3.30: not opened; they are cited only for steps inside CKM's and Elias's proofs, or in the Scope.
- Numbering in the published versions (Math. Ann., Comm. Math. Phys., Algebr. Geom. Topol., Trans. Amer. Math. Soc.) was not compared: the arXiv versions were read (CKM v4, Elias v1, Kuperberg v1, SW v1, BERT v1, ST v2, TVW v3).

## Source issues

- **Error** in Kuperberg at §4, relation (4), the `G₂` pentagon relation (p. 14 of the arXiv version): Sikora–Westbury §7 report that its signs are wrong (not recomputed here); it should be as Sikora–Westbury's rule `S₇`; affects a stated result; corrected in print at Sikora–Westbury, Definition 7.1, rule `S₇`.
- **Misprint** in SartoriTubbenhauer at Definition 7.9 (p. 38 of arXiv v2): the category is called the "q-Bauer" category; it should be the `q`-Brauer category; affects nothing.

## For the human reviewers

- none
