# Review of BMWAlgebras (pull request #7188 at af6150d)
**Verdict:** needs changes

**Summary.** Changes are needed. The main mathematical problem is that the reversed tangle relation `e_i g_{i±1} g_i = e_i e_{i±1}` does not follow from the other relations. So the claims in 1.1 and 3.3 that Morton–Wassermann's shorter list defines the same algebra are false, and so is the presentation of the Brauer algebra by the list given in 4.1. The other three findings:

- Layer 8.2's headline is SchurWeyl §9.3's symplectic tensor theorem, and the open SchurWeyl revision declares it verbatim.
- The Lean cellularity statement leaves free the cell poset and the anti-involution, both of which the README fixes.
- Doty's algebras in 7.3 rest on the cell structure of the canonical basis of `U̇`, which no cited section provides.

There are also seven small corrections and two format notes. Nothing is left for a human to decide.

## R01 (P1) — The shorter relation lists do not present `BW_n` or `B_n(δ)`, so 1.1, 3.3 and 4.1 assert false identifications

**Why it matters.** An implementer who follows 3.3 would try to prove something false: that Morton–Wassermann's list, or Hu's, defines the same algebra as 1.1. And 4.1's "universal property … by Brauer's generators and relations" fails for the list printed there. The text in question:

- 1.1, line 117: "Layer 3.3 proves that it defines the same algebra".
- 3.3, lines 272–275: Morton–Wassermann prove Theorem 4.6 "for their presentation … This also proves that the two presentations define the same algebra".
- 4.1, lines 292–293 and 305–306: a list of Brauer's relations that omits `e_i s_{i±1} s_i = e_i e_{i±1}`.

**How I know.** Take `S = ℤ` with `λ = 1`, `z = 0`, `δ = 1` and `n = 3`. Every relation then has the form word = word, so the presented algebra is the monoid algebra of the presented monoid.

- **Shorter list.** This is Morton–Wassermann §2.1 (p. 4), Hu's Definition 3.1, and 4.1's list; at `n = 3` there are no distant pairs. Knuth–Bendix completion in shortlex order gives 24 normal forms. The right action of the generators on those 24 forms satisfies every listed relation, yet `e_1 g_2 g_1` and `e_1 e_2` act differently.
- **With the reversed relation added.** The monoid has 15 = 5!! elements, the Brauer monoid.

So at these parameters the shorter list presents a free ℤ-module of rank 24, not 15. Since presentations commute with base change, the surjection from Morton–Wassermann's algebra onto `BW_3(Λ)` is not injective.

Morton–Wassermann's proof of Theorem 4.6 in fact uses the omitted relations:

- p. 23: "f_{k−1} and e_{2k−1} commute";
- p. 25: `e_1 g_2 g_1 = g_2 g_1 e_2`;
- p. 26: `BW_k` commutes with `e_i`, `g_i`;
- p. 29: distant `e_i g_j = g_j e_i`;
- p. 32: `e_{2k−1}e_{2k} = e_{2k−1}g_{2k}g_{2k−1}`.

Their argument is therefore a proof for the presentation of 1.1.

**Smallest fix.**
- **3.3:** Replace the last two sentences with: "Morton–Wassermann's proof of Theorem 4.6 (§§5–6) uses the distant commutations and `e_i g_{i±1} g_i = e_i e_{i±1}`, which their §2.1 list omits, so it proves Theorem 4.6 for the presentation of 1.1."
- **1.1:** Replace "Layer 3.3 proves that it defines the same algebra" with a statement that the shorter list defines a larger algebra.
- **4.1:** Add `e_i s_{i±1} s_i = e_i e_{i±1}` to the list.
- **New Check:** At `n = 3`, `λ = 1`, `z = 0`, `δ = 1`, the list without the reversed relation presents a monoid of 24 elements, with `e_1 g_2 g_1 ≠ e_1 e_2`.

## R02 (P2) — Layer 8.2's headline is SchurWeyl §9.3's theorem, so it has two owners

**Why it matters.** The same theorem would be planned, stated and proved twice. Two `Suggested.lean` files would carry it.

**How I know.** SchurWeyl §9.3 on main owns the symplectic first fundamental theorem: "its symplectic analogue with `B_k(−2l)` … Dipper–Doty–Hu … Theorem 1.4 over every infinite field", for `Matrix.symplecticGroup (Fin l) K`. The open SchurWeyl revision #7178 declares `symplectic_centralizer_eq_range_brauerActionSymp (K) [Field K] [Infinite K] (l k : ℕ)`. Its conclusion, `Subalgebra.centralizer K (Set.range ((TauCeti.stdSymplecticRep K l).tensorPower k)) = (TauCeti.brauerActionSymp K l k).range`, is the same as that of `centralizer_symplecticGroup_eq_range_brauerActionSymp` (`Suggested.lean` lines 226–229), up to variable names. The README itself calls 8.2 "the symplectic half of SchurWeyl §9.3" (line 465). SchurWeyl is on main, so it is the earlier owner.

**Smallest fix.** Cite SchurWeyl §9.3 for the group statement over infinite fields, and keep here what SchurWeyl does not own. That is 8.1, Hu's Corollary 1.6 over every commutative ring through the hyperalgebra, with 8.2's route turned into a remark that 8.1 recovers SchurWeyl's theorem. Drop the `Suggested.lean` declaration, or replace it with a sentence in the module docstring naming SchurWeyl §9.3 as the owner. The Check of 8.2 can stay as a Check of 8.1.

## R03 (P2) — `exists_cellularBasis` asserts only some cellular structure, not the one 5.1 fixes, although that one can be stated at the pins

**Why it matters.** A consumer needs cell modules indexed by the pairs `(μ, l)` with the anti-involution `∗`, for example to restrict cell modules (Corollary 6.17) or to compare with the Brauer algebra. The Lean statement provides neither. Lines 216–218 quantify `∃ (P : Type) (_ : Preorder P) (M : P → Type) …` and leave the anti-involution of the cellular basis free.

**How I know.** The following statement elaborates against the pins, with Tau Ceti's scoped dominance order (`TauCeti.DominanceOrder`) and Mathlib's lexicographic sigma order (`Σₗ`):

```lean
open scoped TauCeti.DominanceOrder in
theorem exists_cellularBasis' (q : Sˣ) (hz : algebraMap GenericRing S z = q - ↑q⁻¹) :
    ∃ (M : (Σₗ l : Fin (n / 2 + 1), (n - 2 * (l : ℕ)).Partition)ᵒᵈ → Type)
      (_ : ∀ μ, Fintype (M μ))
      (c : TauCeti.CellularBasis S (TauCetiRoadmap.BMWAlgebras.BMWAlgebra S n) M),
      ∀ i, c.antiInvolution (BMWAlgebra.g i) = MulOpposite.op (BMWAlgebra.g i) ∧
        c.antiInvolution (BMWAlgebra.e i) = MulOpposite.op (BMWAlgebra.e i) := sorry
```

The order dual matches `TauCeti.TypeAHeckeAlgebra.murphyCellularBasis`, where the cells below `p` span the lower ideal. Enyang–Goodman's `⊵` puts larger `l` higher (§6.2.1).

**Smallest fix.** State the cell poset and the anti-involution as above, or as close to it as the author prefers, and drop "The README pins …" from the docstring.

## R04 (P2) — The definition of Doty's `S_A(π)` in 7.3 uses a structure of the canonical basis of `U̇` that no cited section provides

**Why it matters.** 7.3 defines `S_A(π)` as "the quotient of `U̇_A` by the `A`-span of the canonical basis elements of `U̇` attached to dominant weights outside `π`" (lines 405–408). That needs two facts: a partition of the canonical basis of `U̇` by dominant weights, and that the span of the parts outside a saturated `π` is a two-sided ideal. Without the second, the quotient is not an algebra.

**How I know.** 7.3 cites QuantumGroupsAtRootsOfUnity 6.3. That section includes the canonical basis of `U̇` only as an ingredient of the filtration theorem: "These are part of this target". It states neither the partition nor the ideal property. QuantumEnvelopingAlgebras 5.3 has `U̇_A` but no canonical basis. No other roadmap on main or in the open pull requests mentions these ideals or generalized `q`-Schur algebras.

**Smallest fix.** State the partition and the ideal property as a new section at the end of QuantumGroupsAtRootsOfUnity Layer 6 in this pull request, in that roadmap's generality, and cite it from 7.3. Or state them as a target of 7.3 with Lusztig's or Doty's locator.

## C01 — The route of 1.2 through the rank of 3.3 does not give injectivity, and the forward dependency on 3.3 is not needed

Line 148–149 reads "injectivity on the quotient is the rank count of Layer 3.3". The rank of `BW_n` says nothing about the rank of the ideal generated by the `e_i`.

The inverse is immediate instead. `TauCeti.TypeAHeckeAlgebra.lift`, which the Needs line already lists, applies to the images of the `g_i` in `BW_n(S)/⟨e_i⟩`. Modulo the `e_i` these satisfy `T_mul_self`, the braid relations and distant commutation.

Fix: say so, and drop 3.3 from the Needs line of 1.2.

## C02 — 2.1 re-proves a writhe fact that GeometricTopology 4.6.1 already states

2.1, lines 171–172, says the writhe changes by a multiple of 4 under reversal of a set of components. GeometricTopology 4.6.1 states the sharper fact that reversing exactly `S` changes the writhe by `−4C_S`.

Fix: cite it there, through the comparison of 2.1, instead of proving it again.

## C03 — The relation check in 4.1 re-plans part of SchurWeyl §9.1

SchurWeyl §9.1 on main asks to prove that `s_i` and `e_i` satisfy Brauer's relations, including the two-pair relations and distant commutation, and that they generate. It calls this "the generator presentation". 4.1 plans the same checks from the same diagram identities (lines 294–301) and lists "Brauer's presentation of `TauCeti.BrauerAlgebra`" as owned here.

Fix: cite §9.1 for the relations and for generation. In the Scope table, say that 4.1 adds what §9.1 does not state: that the relations suffice (the universal property), obtained from 3.3.

## C04 — 8.2 cites a declaration name that only an open SchurWeyl revision defines

`symplectic_centralizer_eq_range_brauerActionSymp` (line 466) exists only at the head of the SchurWeyl revision #7178. SchurWeyl's `Suggested.lean` on main does not declare it, and the description does not name that revision.

Fix: cite SchurWeyl §9.3 by section, or name the revision as a dependency. R02's repair may remove the sentence anyway.

## C05 — The properties listed after "Hu's Corollaries 3.7–3.11 and Lemma 3.12" in 7.1 are not what those results state

Lines 382–385 list properties that are Oehms's results as Hu recalls them in §3 and at the start of §5: duality with `A^{sy}`, base change, cellular and quasi-hereditary. Hu's Corollaries 3.7–3.11 and Lemma 3.12 state other things:

- `π_C` is injective on `A^{sy}_K(2m, n)`, and `Ã^{sy}_A(2m)` is free and stable under base change;
- `∇_K(λ)` has a simple socle;
- the Peter–Weyl comodule decomposition;
- a basis of `∇^r(λ) ⊗ ∇(λ)`;
- a triangularity lemma.

These are what 7.2 uses.

Fix: say which is which.

## C06 — Hu's Lemma 2.1 gives only that `V_A` is stable under `U_A`

In 6.1 (line 361), the identification `V_A = U_A · v_1 = V_A(ε_1)` needs one more step. The divided powers `f_i` and `f_m` carry `v_1` to `±v_j` for every `j` (Hu §2, the action formulas). Add that step, or cite it as such.

## C07 — `GenericRing.lam_inv_sub_lam` restates the defining relation of the carrier

It does not close with one tactic, but it asks an implementer only to identify the inverse of the unit `T 1` with `T (−1)` in the quotient. If it is meant as a sanity check that `lam`, `z` and `δ` carry the README's convention, say so in its docstring. Otherwise move it to the README as a Check of 0.1.

## N01 — Some backticked names are not declarations

- `lift` and `hom_ext` (1.1, line 120) are backticked but not declared in `Suggested.lean`. Write them as proposed names in prose.
- `T_mul_self` (1.2, line 148) lacks its namespace: `TauCeti.TypeAHeckeAlgebra.T_mul_self`.

## N02 — Headings 7.2–7.4 carry Hu's theorem numbers

The headings of 7.2, 7.3 and 7.4 include Hu's theorem numbers. Headings naming the mathematics alone would read better, keeping the numbers as locators in the text.

## Questions for the author

- **The orthogonal half (Scope).** For odd `N`, `O_N = SO_N × {±1}` and `−I` acts trivially on `V^{⊗2n}`. So there is no determinant-twisted invariant, and the obstruction given does not arise. Is "Hu's argument has no type `B`/`D` analogue with the Brauer algebra as the commutant" meant for type `D` only? I could not settle whether an integral type `B` analogue is known.
- **5.1 at `q = 1`.** Is the claim that the BMW Murphy basis specializes to Enyang–Goodman's Brauer basis (§6.3) your comparison of their formulas (6.2) with §6.3.1? Enyang–Goodman do not state it, and I did not check the branching factors of their Theorem 5.7 at `q = 1`.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.1 `e_m` well defined | `m = 1`, general `m`, `q = 1` | `(q−q⁻¹)Σ_{−m}^{m} q^{2i} = q^{2m+1} − q^{−2m−1}`; `e_1(δ) = −q²−q⁻²`, `−2` at `q = 1`; `e_m(δ)` at `q = 1` = `−2m` | holds | none |
| 0.1 `isDomain` route | residue of `c` mod `z` | `c = z + λ⁻¹ − λ ≡ λ⁻¹ − λ ≢ 0`, so `zδ − c` primitive, prime | holds | none |
| 1.1 presentation vs EG Def 6.1, Lean `Rel` | `λ = ζ⁻¹`, `z = q − q⁻¹` | EG relation becomes `λ⁻¹ − λ = z(δ−1)`; EG (7) gives `g e = λe`, `e g' e = λ⁻¹e`; 14 Lean constructors match | holds | none |
| 1.1/3.3/4.1 shorter lists | `n = 3`, `λ = 1`, `z = 0`, `δ = 1` | MW/Hu/4.1 list: 24 normal forms, `e₁g₂g₁ ≠ e₁e₂`; with reverse: 15 | fails | R01 |
| 1.1 sign twist `ι` | generators | `(−g)e = −λe = λ′e`; `e(−g)e = −λ⁻¹e = λ′⁻¹e`; skein sign `−z = z′` | holds | none |
| 1.2 Hecke quotient (headline) | `n = 0, 1, 2` | mod `e`: `g² = zg + 1` = `T_mul_self`; `n ≤ 1`: `S ≅ S`, kernel 0 | holds | C01 |
| 2.1 writhe under reversal | one, two components | change `−4 lk(C, rest)`; GT 4.6.1 states `−4C_S` | holds | C02 |
| 2.2 curls in `φ` | `G_iE_i`, `E_iG_{i+1}E_i` | one strand down, one up, so −1, gives `λ`; both up, so +1, gives `λ⁻¹`; MW p. 7 prints `λ⁻¹` for `G_iE_i` | holds | source issue |
| 2.3 Dubrovnik from `L` | same / two components at the crossing | `ε(K₋) = −ε`, `ε(K₀) = iε`, `ε(K∞) = −iε` in both cases; curl `i(−iλ⁻¹) = λ⁻¹`; circle `−d = δ` | holds | none |
| 2.3 Checks | `ε(G₁)`, positive Hopf link | `λ⁻¹δ − λδ = z(δ²−δ)`; both sides `δ² + z²δ(δ−1)`, prefactor `(−1)³i² = 1` | holds | none |
| 3.2 Theorem 4.2 | `e(D(ε(T_cT_d)))` | `δ^r`, `r = n` iff `d = c̄`: one `δⁿ` per row and column | holds | none |
| 3.3 freeness (headline) | `n = 0, 2, 3` | `|BrauerDiagram 0| = 1`, `BW_0 = S`; 3 = 3!!; 15 = 5!! | holds | none |
| 4.1 Brauer at `λ = 1, z = 0` | relations, rank | `g² = 1`, `e s_{i±1} e = e`; surjection between free modules of rank `(2n−1)!!` is bijective | holds (Lean) | R01 (list) |
| 4.2 sign-twisted | `n = 2`; char 2 | `(−s₁)e₁ = −e₁ = λe₁`; `e(−s)e = −e = λ⁻¹e`; char 2: `−s = s`, agrees with 4.1 | holds | none |
| 5.1 cellular (headline) | `n = 2` | cells `((2),0)`, `((1,1),0)`, `(∅,1)`, one path each, 3 = 3!!; pinned Lean statement elaborates | holds; Lean weaker | R03 |
| 6.1 action at `q = 1` | `γ′` on `v_k⊗v_l` | `β′ = Σ E_ij⊗E_ji` (flip); `γ′ = δ_{k,l′}ε_l Σε_i v_i⊗v_{i′}` (left or right action); `γ′² = Σ ε_iε_{i′}·γ′ = −2mγ′` | holds | C06 |
| 7.1 Hu Cor 3.7–3.11, Lemma 3.12 | text | Cor 3.7 (`π_C` iso, freeness), 3.9 (socle), 3.10–3.11 (comodules), 3.12 (triangular) | locator mismatch | C05 |
| 7.2 Hu Theorem 1.4 | locators | Thm 4.18, Lemma 2.3, Def 4.1 = Kashiwara (7.2.1); proof ends §4 | holds | none |
| 7.3 Doty `S(π)` | QGRU 6.1–6.4, QEA 5.3 | no partition of the canonical basis of `U̇` by dominant weights, no ideal statement | gap | R04 |
| 7.4 Hu Theorem 1.5 | locators | Thm 5.5 (`m ≥ n` faithful), [21] = Du–Parshall–Scott Lemma 4.4(c), Lemma 6.5 = Dipper–Doty–Hu Cor 4.5 | holds | none |
| 8.1 forms and generators | `k ≤ m` | `(v_k, v_{k′}) = ε_{k′} = −1 = J(inl k, inr k)`; cup `Σ ε_i v_i⊗v_{i′}` = cup of `−J`; `β′` = action of `−s_i` | holds | none |
| 8.2 headline | `m = 1, n = 2`; `m = 0`; `n = 0` | `1 + s₁ + e₁ = 0` on all four basis tensors; image dim 2 = `End_{SL₂}(K²⊗K²)`; `m = 0`: both 0; `n = 0`: both `K` | holds; duplicate | R02 |
| Scope, orthogonal half | `N` odd | `−I ∈ O_N`, det −1, acts by +1 on `V^{⊗2n}`: no det-twisted invariant | unclear | question |

- Source locators checked against the text: Morton–Wassermann 22 (§§2.1–2.3, Propositions 2.1, 2.2, 3.1–3.3, 4.1, 4.5, Theorems 2.3, 2.5, 2.6, 2.9–2.11, 4.2, 4.3, 4.6, Corollary 4.4, §§5–6); Enyang–Goodman 9 (Definition 6.1, §6.2, §6.2.1, Theorems 6.4, 6.15, 6.19, Corollary 6.17, §6.3); Hu 24 (Theorems 1.2–1.5, Corollaries 1.6, 1.7, 3.7–3.11, Lemmas 2.1, 2.3, 3.12, 6.1, 6.3, 6.5, Definitions 3.1, 4.1, Theorems 4.18, 5.5, 5.19, 6.6, Corollary 4.20, Lemma 5.3, Corollary 5.4, bibliography); Sartori–Tubbenhauer §7B.
- Library declarations opened at the pins:
  - `TauCeti.TypeAHeckeAlgebra.{T, T_mul_self, lift}` (`TauCeti/Algebra/TypeAHeckeAlgebra/Finite.lean`);
  - `murphyCellularBasis` (`…/Young/Murphy/Cellular.lean`);
  - `CellularBasis` with fields `basis`, `antiInvolution` (`TauCeti/Algebra/Cellular/Basic.lean`); `CellularBasis.baseChange`; `CellModule`;
  - `BrauerAlgebra.{basis, lift, of_mul_of, finrank_eq_doubleFactorial}`; `adjoin_insert_of_capCup_range_of_permToBrauer`; the five `TauCeti.Combinatorics.Brauer.Relations` identities;
  - `brauerActionSymp`, whose cups use `−J` and whose permutations carry a sign (`…/BrauerGenerators/Symplectic/Action.lean`);
  - `range_brauerActionSymp_le_centralizer`, and `range_brauerActionSymp_two_eq_centralizer` (the two-strand case only, so no duplication);
  - `JFin`, `Symplectic.groupScheme`, `stdSymplecticRep`, `symplecticCupCapAt`, `symplecticPermTensorAction`;
  - `Nat.Partition.Dominates` and the scoped `TauCeti.DominanceOrder`.
- Cross-roadmap citations resolved on main: GeometricTopology 4.2 and 4.6.1; DiagrammaticCoherence 1.1, 1.5 and 6.1; QuantumEnvelopingAlgebras 1.1–1.2, 3.1, 3.3, 4.1 and 5.3; QuantumGroupsAtRootsOfUnity 1.1–1.5, 1.8, 2.2, 6.1–6.4 and 8.1–8.2; ReductiveGroups §§9B.1, 9B.5 and 10A.2; SchurWeyl §§9.1 and 9.3; SpidersAndWebs §9.4.
- Automatic checks: every check passed. The dependency check printed `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning. A scratch file with `#check @name` for every theorem and generator confirmed each elaborated type against its README statement; no binder is lost, and nothing changed. The one-tactic probe (`simp`, `rfl`, `exact`, `infer_instance`) closed none of `lam_inv_sub_lam` and `isDomain`.
- Downstream use: freeness `nonempty_basis_brauerDiagram`, 4 clauses: `S` a commutative `Λ`-algebra → 0.1 `GenericRing`; `BW_n(S)` → 1.1 `BMWAlgebra`; index set → Tau Ceti `TauCeti.BrauerDiagram`; basis → Mathlib `Module.Basis`. Route: 3.3 ← 3.1–3.2 ← 2.1–2.3 ← DiagrammaticCoherence 1.1, 1.5, 6.1 and GeometricTopology 4.2, 4.6.1.
- Downstream use: cellularity 5.1, 5 clauses: unit `q` with `z = q − q⁻¹` → Lean `hz`; `BW_n(S)` → 1.1; cell poset `Ŵ_n` → none in Lean (statable from `TauCeti.DominanceOrder` and `Σₗ`; R03); anti-involution `∗` → 1.1 API, not in Lean (R03); cellular basis → `TauCeti.CellularBasis`.
- Downstream use: Hu's Theorem 1.5 (7.4), 5 clauses: `K` → commutative `A`-algebra; `BW_n(K)_m` → 1.1 through `e_m` (0.1); `V_K^{⊗n}` with the action → 6.1; `U_K(sp₂ₘ)` → QuantumEnvelopingAlgebras 3.1; commutant equality → 7.1, 7.2, 5.1, QuantumGroupsAtRootsOfUnity 8.1–8.2. Doty's `S(π)` in 7.3 has no provider for its ideal (R04).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | DiagrammaticCoherence 1.1 | yes | yes | directed incidence data and gluing; 2.1 forgets orientation itself |
| 2.1 | DiagrammaticCoherence 1.5 | yes | yes | closed coupon-free comparison with GeometricTopology Layer 4, crossing-sign dictionary |
| 2.1 | DiagrammaticCoherence 6.1 | yes | yes | projection-regular isotopy: Reidemeister II, III, no I |
| 2.1 | GeometricTopology 4.2 | yes | yes | planar diagram carrier and Reidemeister theorem used by 4.6.1 |
| 2.3 | GeometricTopology 4.6.1 | yes | yes | `L(unknot) = 1`, skein, curl `+1 ↦ a`, `d`, split union, writhe `−4C_S` |
| 6.1 | QuantumEnvelopingAlgebras 1.1–1.2, 4.1 | yes | yes | `U_q` Hopf structure; `V_A(λ) = U_A v_λ` free |
| 6.1 | QuantumGroupsAtRootsOfUnity 1.1, 2.2 | yes | yes | type-1 modules; braiding (over a field containing `s`) |
| 7.2 | QuantumEnvelopingAlgebras 3.1, 4.1, 5.3 | yes | yes | `U_A`, `V_A(λ)`, `U̇_A` |
| 7.2 | QuantumGroupsAtRootsOfUnity 6.1–6.3 | yes | yes | based modules; canonical basis of `U̇` inside 6.3 |
| 7.3 | QuantumGroupsAtRootsOfUnity 6.3 | yes | no | no partition by dominant weights, no ideal (R04) |
| 7.4 | QuantumGroupsAtRootsOfUnity 1.3–1.5, 6.1–6.4, 8.1–8.2 | yes | yes | Weyl modules, base change, tilting closure |
| 8.1 | QuantumEnvelopingAlgebras 3.3 | yes | yes | Kostant form at `v = 1` |
| 8.2 | ReductiveGroups §9B.1 | yes | yes | big cell `U⁻ × T × U⁺ → G` |
| 8.2 | ReductiveGroups §9B.5 | yes | yes | `Sp₂ₘ` is `TauCeti.Symplectic.groupScheme` |
| 8.2 | ReductiveGroups §10A.2 | yes | yes | rational modules = `Dist(G)`-`T`-modules |
| 8.2 | QuantumGroupsAtRootsOfUnity 1.8 | yes | yes | `U_k` at `q = 1` through `Dist(G)` |

Overlap check: read the scope of the following roadmaps.
- SchurWeyl (main and #7178): it shares the symplectic tensor commutant over infinite fields (owner SchurWeyl §9.3, R02) and the relations and generation of Brauer's generators (owner SchurWeyl §9.1, C03).
- SpidersAndWebs (main and #6755): it owns the `q`-Brauer category of §9.4, which is disjoint, as the README says.
- TemperleyLieb (main and #5417), QuantumTypeAWebs (#6767), DeligneInterpolationCategories (#6419), KnottedSurfaceMovies (main) and LinearityOfBraidAndArtinGroups (#7219): nothing shared.

The roadmaps named in the brief's list of open pull requests were searched by object (BMW, Kauffman tangle algebra, Dubrovnik, Brauer presentation, generalized `q`-Schur).

Source independence: 12 passages compared with 4 sources (Morton–Wassermann, Enyang–Goodman, Hu, Sartori–Tubbenhauer); none shares more than a formula, a name or a 7-word mathematical statement. The largest share is Hu, about 45 of about 90 locators (approximate count). Contents compared with Hu §§1–6: independent. Layers 0–5 have no counterpart in Hu, Layer 7 merges Hu §§5–6 in 7.4, and the order 6.1 → 7.1 → 7.2 → 7.3/7.4 is forced by their Needs lines.

Research link: Layers 3, 5 and 7 are Morton–Wassermann's basis theorem, Enyang–Goodman's (2017) Murphy cellular basis and Hu's (2011) integral type C Schur–Weyl duality; Layer 8 recovers Dipper–Doty–Hu (2008) at `q = 1`. This line rests on the README's sources and on Hu §1 as read.

Scope: mainstream mathematics — the headline targets are stated in Enyang–Goodman, Algebr. Represent. Theory 20 (2017) 71–121 (Theorems 6.4, 6.15), and Hu, Represent. Theory 15 (2011) 1–62 (Theorems 1.4, 1.5, Corollary 1.6). Morton–Wassermann is an unpublished arXiv preprint whose basis theorem Enyang–Goodman restate as Theorem 6.4. Venues were verified on Crossref and arXiv. No cited author is the pull request's author.

## Not verifiable

- Kauffman, *An invariant of regular isotopy* (1990): not opened; 2.3 relies on GeometricTopology 4.6.1 instead.
- Birman–Wenzl (1989) and Murakami (1987): cited for the original presentations only; not opened.
- Oehms 2006 Theorem 7.1, Kashiwara 1993 (7.2.1), Doty 2003, Du–Parshall–Scott 1998 Lemma 4.4(c), Dipper–Doty–Hu 2008 Corollary 4.5, and Enyang 2004: not opened. Their locators agree with Hu's citations [47], [34, (7.2.1)], [16], [21, Lemma 4.4(c)], [10, Corollary 4.5] and [22].
- Chari–Pressley (10.2.5) and Hayashi §4: not opened; they agree with Hu's [8, (10.2.5)] and [29, Section 4].
- Lusztig 1993, Chapters 25–29: not opened. R04 rests on what the cited roadmap sections state, not on a locator in the book.
- Xi (2000): cited without a locator; not opened.

## Source issues

- **Error** in MortonWassermann at §2.1, Definition (p. 4): the relation list omits the distant commutations of `e_i` with `g_j` and with `e_j`, and the reversed tangle relation `e_i g_{i±1} g_i = e_i e_{i±1}`. At `n = 3`, `λ = 1`, `z = 0`, `δ = 1` the list presents a monoid of 24 elements, not 15. It should include them, as Enyang–Goodman Definition 6.1 does, and §§5–6 use them. Affects a stated result.
- **Misprint** in MortonWassermann at §2.2, before Theorem 2.3 (p. 7): it says `G_iE_i = E_iG_i = λ⁻¹E_i` and `G_i⁻¹E_i = λE_i`. Relation (5) with `ϕ(g_i) = G_i` requires `λE_i` and `λ⁻¹E_i` respectively. Affects the proof.
- **Misprint** in MortonWassermann at Proposition 3.2 (p. 14): it gives `δ = 1 + (λ − λ⁻¹)/z`. The defining relation of `Λ` requires `δ = 1 + (λ⁻¹ − λ)/z`. Affects the proof.
- **Error** in Hu at Definition 3.1 (arXiv v3, p. 10): the list lacks the distant commutations involving `E_i` and the relation `E_iT_{i±1}T_i = E_iE_{i±1}`. With it, the remark after the definition that `B_n(r, x, z)` is free of rank `(2n−1)!!` fails (rank 24 at `n = 3`, `r = 1`, `z = 0`, `x = 1`). It should include them. Affects a stated result.

## For the human reviewers

- none
