# Report: TARGET-ApproximateCommutationInRankedRingsPartIII (board issue #46344)

**Verdict: `part-ii`, name ApproximateCommutationInRankedRingsPartIII, Base ApproximateCommutationInRankedRings.** This is
Part III of a filed family of three:
- Part I (#46124) was triaged `design`, and its design #47901 is blocked.
- Part II (#46269) was triaged `part-ii` with Base Part I. Its brief is on the board; it has no design yet.
- This part consumes both and restates neither.

The brief is `packages/ApproximateCommutationInRankedRingsPartIII/target.md`. Its points:
- ten constraints C1–C10;
- four general targets:
  - G1, the dimension of U_Π and the sign of η for every solution (item 1.6);
  - G2, §§1, 3, 4 over any finite vertex type V and slot type C, the filed items being the instance V = Fin 3,
    C = {0, 1};
  - G3, the counting step 4.3 (and 2.3) over every von Neumann regular ring with a pseudo-rank function (item 4.8);
  - G4, the quality bound in dimensions (item 4.7);
- no addition requested of any supplier.

I read the whole filed text (§§1–5 and the five other fields), Part I's and Part II's filed texts and briefs, and the
board issue bodies of every open target and design (saved to scratch, read as data).

## Searches

Tools used:
- `roadmaps grep -i --fixed` (main and every open roadmap pull request);
- direct greps of the board's `packages/*/filed.md` and `target.md`;
- the 258 board issue bodies listed in the brief, fetched read-only with `gh issue view` into scratch and grepped;
- the board package index (empty: no package under review), the open-pull-request index and the merge order;
- the pinned Mathlib and Tau Ceti.

**Phrases through `roadmaps grep`** (main and all open heads):
- `ApproximateCommutation`, `pseudo-rank`, `renamed cop`, `system of renamings`, `localised idempotent`,
  `positional notation`, `uniqueness of digits`, `injOn_weight_pow`, `ranked ring`: no match anywhere.
- `Fitting decomposition`: PadicFamilies (lines 139, 2959, 2969), CrystallineLocalGlobalCompatibilityCM (line 1667),
  HigherHidaAndColemanTheory (line 173) and SmoothRepresentationsOfLocalGroups (lines 5307, 5436). All are module-level
  decompositions under Artinian and Noetherian hypotheses, the Mathlib statement that filed §5 compares. None is M1's
  limit version, and no item of this part rests on either.
- `finFunctionFinEquiv`: RankTestsAndBlockApproximation (open pull request #7661, lines 630, 647, 948), for digit
  strings over a field. It is a citation of the same Mathlib equivalence, not a statement this part needs.
- `almost commut`, `approximately commut`: AmenableTracesOnCStarAlgebras (lines 20, 1779), CStarAlgebras (lines 37,
  1467), FactorRigidity (lines 378–380) and CStarClassification (line 212). These are finite-rank projections and
  operator algebras, another setting.
- `quality bound` (with `-i --fixed`) matched only "equality bound…" in unrelated READMEs.

**Pinned libraries.**
- No gluing lemma for two permutations agreeing with given ones on two disjoint finite sets exists in Mathlib or Tau
  Ceti. I grepped `Perm.exists|exists_perm|extendSubtype|InjOn.*Perm|EqOn .*Perm`. The hits are
  `Equiv.Perm.exists_extending_pair` (`Logic/Equiv/Fintype.lean` line 156), `Perm.exists_map_finset_eq` (line 165),
  `extendSubtype` and its lemmas, and list or cycle lemmas. So 1.3(c) stays a route step through
  `exists_extending_pair`, as filed.
- There is no pseudo-rank function, localised idempotent, square or solution in either library. They come from the
  bases.

**Name.** `ApproximateCommutationInRankedRingsPartIII` occurs in no roadmap on main or at an open head. The board holds
only this package, and the merge order and the open-pull-request index do not name it. The suggested name is free.

## Board (merge and duplicate check)

I compared the target with every open target and design listed in the brief, by object and by the collection files each
restates. I grepped all 258 issue bodies for `C08/Approx|RADCOM/C08|pseudo-rank|ranked ring|localised
idempotent|renamed cop|Stock\b`. The hits:
- **ApproximateCommutationInRankedRingsPartII** (#46269) and **ApproximateCommutationInRankedRings** (#47901) are the
  suppliers.
  - Part II's brief names this entry its consumer and lists the exact items cited here (its C1).
  - Part I's brief lists them too (its C1), except 2.1(a), (b).
  - Part I restates C08/Approx Ring … Tune, Part II restates Input … Solve, and this part restates Stock, Test and
    Quality.
- **ProjectionValuedMeasuresOnRankedRings Parts I–II** (#47861, #47868) supply Part I. Their briefs list this entry as a
  consumer of 1.1(a) through Part I.
- **StabilityOfCocyclesOnExchangeableArrays** (#47852) restates C08/Split. No shared object; it names this family as a
  co-supplier of the later cocycle roadmap.
- **GlobalAndLocalRegistersPartIV** (#43015), **PointInsertionForFlagsPartIII** (#46194) and
  **InterpolationByReferenceFlagsPartVII** (#46490) matched only on other files named Stock: EllipticRank/FQ/Forge/Stock,
  MW/Rotor/Stock and RC/Rich/Stock.
- A grep of every board `filed.md` and `target.md` for `CommTask|Contest\.input|Template\.exists_template|plays_test|
  LowComm` finds only Parts II and III. So no board item restates the application files (Comm, Template, Scene,
  Decision, Achieve).
- A grep for M1's §12.6, Definition 12.11 and (12.9) finds only this family. VerticalFluxReduction matched on M2's
  Definition 12.6, another manuscript.

None plans these objects, so the verdict is neither merge nor duplicate.

## Part I items

Every Part I item the filing cites exists in Part I's filed text with the letters used here:
- 1.1(a)–(c), 1.2(d);
- 2.1(a)–(c), 2.2, 2.3(a), (c), (d), 2.4(a)–(e), (h), 2.5(a);
- 3.1(b), (c), 3.2;
- 6.4;
- 8.1, 8.4(a);
- 10.1 with (4), 10.3, 10.4, 10.5, 10.6(b), 10.7.

I read each statement, and each says what this filing uses:
- **3.1(c).** It takes a finite s ⊆ ℕ, a finite index type I and a finite t disjoint from s, and gives permutations σ_i
  fixing s with the σ_i(t) pairwise disjoint and disjoint from s ∪ t. With s = ∅ and t = Z_A ∪ side this is 1.1(a),
  and also the filed Check's remark that each π_θ(Z_A ∪ side) avoids Z_A ∪ side. It needs I finite, which is why G2
  takes V and C finite.
- **3.1(b).** Injections into ℕ∖s are related by a permutation fixing s. This is the collection's route to 1.3(c)
  (`Colors.merge` through `Colors.extend`), as the filed Check says: u fixes σ(s₁) and carries σ on t to τ, and π = u∘σ.
- **6.4.** The clauses listed in the route of 1.5 are exactly 6.4's: side finite, core ∩ side = ∅, y ∈ side, the
  three support clauses, rk A, rk r > 0, σ fixing core with σ(side) disjoint from core ∪ side, and the rank bound on
  V = AR ∩ rR ∩ (ρ_σ r)R.
- **10.4.** With a, a′, b, b′, u, v taken as k⟨x⟩, k⟨r⟩, k⟨y⟩, k⟨s⟩, k⟨u⟩, k⟨v⟩, its conclusion is exactly
  dist(k⟨u⟩, value(tup(l))) ≤ ε, with the order of factors of 2.2's value.
- **10.1(4) and 10.6(b).** ρ + 80n⁵ρ ≤ ε and ξ ≤ ρ (L ≠ ∅) close 4.5.
- **2.3(c), 2.4(b), (d).** They give the remark 4.6 (G4). 2.3(d) and 1.1(b) give G1(b).

Part I's brief, in its C1, omits 2.1(a), (b), which the Needs line of §4 uses. The brief here says so (C2). 1.5 and 6.6
are named only.

## Part II items

Every Part II item the filing cites exists in Part II's filed text: 1.2, 1.2(c), 1.3(b), 2.1, 4.1, 4.2, 4.3(b), (c),
5.1, 5.2(a), (e), (f), 7.3, 8.1, 8.2 with (5), (6), (8), (14), (15), 8.7 and §9. I read each:
- **4.1.** It gives A⋈B with U_(A⋈B) = U_A ∩ U_B, dim U_(A⋈B) = rk p_B·dim U_A, and
  rk_(U_(A⋈B))(f) = rk p_B·rk_(U_A)(f) for f supported off Z_B. These are exactly the two equalities 1.4 uses with
  A = A_Θ and B = A_(T∖Θ). The empty product (∅, 1) is a localised idempotent, since 1 is supported in every set and
  rk 1 = 1.
- **4.2.** It involves A only through Z_A and U_A (s(I) ⊆ Z_A, pairs away from Z_A, cost on U_A, dim U_A), as 1.3(b)'s
  route says. 4.3(b), (c) are the two steps of 1.3(b).
- **5.1, at (i, j) = (j, j).** For the square (A_Π, s_v, s_u, pin_Λ) it gives exactly the eight measures listed in 4.1:
  P⟨x⟩ = p_(s_v(j), y_v), …, P⟨v⟩ = p_(y_(c,0), y_(c,1)).
- **5.2(a), (e), (f).** These are separation with the action of the measures, agreement via label(i, j) (with i good
  and (i, j) an arc, under bi-invariance), and the total (1 − ξ)·dim U_A for good i, j and L ≠ ∅. They are what 4.4
  and 4.5 use. (j, j) is an arc by Part I 8.4(a); j is good by 8.2(6).
- **8.1.** The integral against a measure acts on an ideal fixed by one atom as the value there, also after left
  multiplication by p_A when U ⊆ U_A. digit_q(x, y) is supported in any set containing x, y, and renames to
  digit_q(σx, σy). This gives 4.4(b) and the renaming step of 1.5(a).
- **8.2(5), (6), (8), (14), (15)** are as used: s(j) ∈ Z_A, j good, dist(x, z_q(x)) ≤ ε/10, the 6.4 relation, and the
  bound 20ρ on V₀ = U_A ∩ rR.
- **§9** is a prose paragraph on how the application forms an input. Part II's brief keeps it (its C7). Filed §5 cites
  it only for that input, so Part II's Risk R4 (whether Part III needs a statement there) is settled: it does not.

4.5's Check ("an input already forces L ≠ ∅") is Part II's general target 1.4(a) (its G1).

## Suppliers checked where they stand

**Mathlib** (pinned):
- `finFunctionFinEquiv` (`Algebra/BigOperators/Fin.lean` line 577) is (Fin n → Fin m) ≃ Fin (m^n).
  `finFunctionFinEquiv_apply` (line 607) gives the value Σ_i f(i)·m^i.
- `Fintype.card_fun` (`Data/Fintype/BigOperators.lean` line 202) is card(α → β) = card β ^ card α.
- `Fintype.sum_option` is the additive form of `Fintype.prod_option` (same file, line 105).
- `Equiv.Perm.exists_extending_pair` (`Logic/Equiv/Fintype.lean` line 156): for injections f, g of a finite type α
  into β, some permutation σ of β has σ(f a) = g a.
- `Finset.le_sum_of_subadditive` is the additive form of `Finset.le_prod_of_submultiplicative`
  (`Algebra/Order/BigOperators/Group/Finset.lean` lines 99–107). Its hypotheses are f(0) ≤ 0 and subadditivity.
- `Finset.sum_le_sum` (same file, documented at line 131).
- `Finset.sum_fiberwise` is the additive form of `Finset.prod_fiberwise` (`Algebra/BigOperators/Group/Finset/Basic.lean`
  line 288, with the target type finite).
- `Nat.cast_commute` (`Data/Nat/Cast/Commute.lean` line 46).
- `Finset.noncommProd` (`Data/Finset/NoncommProd.lean` line 248) and `Equiv.arrowCongr` (`Logic/Equiv/Defs.lean`
  line 453), for C3 and C7.
- The Fitting lemmas `LinearMap.eventually_isCompl_ker_pow_range_pow` and `LinearMap.isCompl_iSup_ker_pow_iInf_range_pow`
  (`RingTheory/Artinian/Module.lean` lines 308, 317) sit in a section with `[IsArtinian R M]` (line 288) and ask
  `[IsNoetherian R M]`. So "Artinian and Noetherian" in filed §5 is right.

**Tau Ceti** (pinned): `Finsupp.injOn_weight_pow` (`TauCeti/Data/Finsupp/Weight.lean` line 534) states that, for all
m, B, the weight i ↦ B^i is injective on {d : Fin m →₀ ℕ : ∀ i, d i < B}. Its proof goes through
`finFunctionFinEquiv`. So filed 2.1 is right, and its whole content (bijection and count) is Mathlib's equivalence
transported along e (C7).

**RankAndOrderOfVanishing** (open pull request #7620, merge order line 61, read with `roadmaps show`; scratch copy):
- Its items run 1.1–6.3, with no §1(b), §9 or §10(b). The filed citation "RankAndOrderOfVanishing §§1(b), 9, 10(b)
  (in why)" is stale, and the brief drops it (C8).
- Its rank equality is 6.3(b), given the joint statements 5.3 and 5.4. It cites nothing in this family, so there is no
  direct edge.

**ProjectionValuedMeasuresOnRankedRings**: through Part I only; its brief (line 289) names this entry.

No supplier addition is requested by the filing. "Owned elsewhere" names only statements that exist where it says:
Parts I and II at the items above, the Tau Ceti lemma and the three Mathlib facts.

## The source library and its locators

All files were fetched at commit 25d68c0 through the sources service:
- Stock is recorded in the package manifest (key OAI26lib).
- Test, Quality, Template, Scene, Decision and Achieve went to scratch manifests.
- Comm, Solve, Shadow and Web were already in the cache.

In every extraction, file line N is extraction line N + 4. Stock, Test and Quality contain no `sorry`, `admit` or
`axiom`. Their imports are: Stock imports Solve (and `Mathlib.Tactic.DeriveFintype`); Test imports Stock (and
`Mathlib.Tactic.Ring`); Quality imports Test (and `Mathlib.Tactic.Linarith`). This is as filed.

**Every filed locator was checked** (file line → declaration):
- **§1, Stock.**
  - 15 `Colors.merge`, 26 `Vertex`, 28–31 `Wing`, 33–36 `Tile`, 47–49 `Solution.palette`.
  - 52–54 `Stock` (fields place, apart), 56 `Solution.stock`, 65–66 `Solution.B`.
  - 71 `zone`, 73–75 `tile`, 77/82/83 `sub`, `sep`, `cw`, 85–90 `pair_exists`, `pair`.
  - 98 `pin`, 100/102/106 `pin_in`, `pin_inj`, `pin_out`, 113 `cuts`, 115 `area`, 124 `assembled`.
  - 138/140 `all`, `U`, 145/148/150 `le_U`, `sub_tile`, `pin_outside`, 153 `site`, 155 `nice`, 173 `region`.
  - 177–179 `amplify`, 194 `D`, 196–197 `D_on`, 203/206 `ren_r`, `ren_A`, 209 `model`, 211–212 `error`.
  - 226–228 `pair_twice` (private), 243–244 `star`.
- **§2, Test.**
  - 15 `Key`, 17–18 `card_pin`, `card_key`, 20–23 `weights`.
  - 50 `Grid.wt`, 52 `Grid.Tuple`, 54 `inhabited_tuple`, 56–58 `Grid.code`, 60 `size_tuple`, 63–65 `Grid.value`,
    67 `Grid.encode`.
  - 107–108 `out.sum_le`, 113–115 `Grid.cm_left`, 122–123 `out.cm_zero`.
- **§3, Test.**
  - 71–75 `Layout` (v, u, ne, c), 80–82 `src`, 84–88 `w`, 90/96/99 `inj`, `same`, `apart`.
  - 136 `connector`, 138–140 `digit`, 142 `test`, 144–162 private (`pairZone`, `connector_on`, `other`,
    `connector_comm`), 164–165 `digit_low`, 186–187 `test_low`.
- **§4, Quality.**
  - 20–25 `read_group` (private), 48–50 `Solution.tuple`, 52–53 `Grid.ball`.
  - 58–60 `sq`, 62 `joint`, 64 `joint_sub`, 66–67 `cap`, 69–70 `cap_joint`, 81–83 `modelDigit`, 85–86
    `modelDigit_joint`, 98 `modelTest`, 100–101 `model_joint`.
  - 109–110 `test_error`, 119–120 `score`, 124–126 `fiber` (private), 137–138 `quality`.
  - Shadow 100–102 is `Square.pick`, the first sentence of 4.4's route. Web 47 is `self`, (j, j) an arc.
- **§5.**
  - Solve 195–211: the `variable` line (195) with `[Bi K] [Nonempty L] [HasCodes R]`, `Plan.solve` (197) and
    `Input.solve` (207). The range starts at the variables of `Input.solve` and includes `Plan.solve`; this is harmless.
  - Comm 13–34 is `comm`. Line 24 supplies `g.Tuple`, `g.code`, `g.value`; lines 26–34 write η = 25r, apply
    `Input.solve` at r, take `s.stock` and `Template.exists_template`, and use `T.low`, `T.low_rev`, `T.reads`.
  - Template 16–18 (section variables), 94–116 (`Contest.point`, `Template`), 145–175 (`Template.exists_template`).
  - Scene 41–86 (`root` … `root_pair`), 95–114 (`plays_pair`, `root_cut`, …, `fin_cut`), 153–189 (`node_cut` …
    `pair_cut`).
  - Decision 52–84 (`connector`, `digit`, `test`, `near_plays`, `far_plays`), 110–153 (`connector_base` … `l₂`),
    165–181 (`low_pair`, `low`, `low_rev`).
  - Achieve 31–44 (`cap`, `plays_cap`), 46–81 (`ratio` … `reads`).

Witnesses (extraction labels):
- **Stock.** OAI26lib line 19 (`Colors.merge`); line 56 (`structure Stock`, with `K L I : Type` at line 44 and
  `R : Type*` at line 46); line 181 (`amplify`); line 215 (`error`, bound `20*g.ρ * mass P.U`); line 247 (`star`,
  bound `η * mass P.U`).
- **Test.** Line 24 (`weights`, by induction on the position set); line 67 (`Grid.value`); line 168 (`digit_low`,
  with `hη : 0 ≤ η`); line 190 (`test_low`, bound `(25*η) * mass P.U`).
- **Quality.** Line 24 (`read_group`, `J : Type`); line 113 (`test_error`, `4*(20*g.ρ)`); line 141 (`quality`, under
  `[Bi K]` at line 126 and `[Nonempty L]`, bound `(1 - g.ε) * mass P.U ≤ ∑ j, P.score a j`).
- **Decision.** Lines 156–157: `l₁ = ⟨0,2,_,false⟩`, `l₂ = ⟨1,2,_,true⟩`. Line 150: `reverse` swaps v and u. So the
  filed layouts (0, 2, 0), (1, 2, 1), (2, 0, 0), (2, 1, 1) are right.
- **Achieve.** Line 73 (`value_score`: score = length of kernel ⊓ image times a positive ratio); line 80 (`reads`).
- **Comm.** Lines 30–31 (η = 25r) and line 33 (`M.input.solve hr`).

**M1 (OAI26BSD).** Printed pages equal page positions. The running heads read are OAI26BSD lines 38635 (769), 38683
(770) and 38732 (771).
- §12.6 starts at line 38663 (p. 769), and Definition 12.11 is at line 38666 (p. 769).
- The path of four links T′₁ ← A₁ → H ← A₂ → T′₂ is at line 38688 (p. 770). The commutation of tests with disjoint
  additional objects, by disjoint factors, a repeated vertex or the two-block calculation of §12.5, is at lines
  38689–38692.
- The rational combination with powers of a large integer is at lines 38693–38696. The Fitting-type limit
  decomposition in mass distance is at lines 38697–38709. (12.9), R₁₂ = l₁⁻¹m₁m₂⁻¹l₂, is at line 38713 (p. 770).
- At most N⁵ groups and the loss of at most 4N⁵ times the largest relative rank are at lines 38726–38729 (p. 770),
  continuing to p. 771.
- §12.7 starts at line 38742 (p. 771) with the joint law of the tests on all ordered pairs of distinct vertices of a
  finite set (G2's Why).

Every sentence of filed §5's comparison agrees with these pages:
- 2.2's value inserts z_(ϑ∗) between the second and third factors of (12.9), m₁ and m₂⁻¹, under x ↔ l₁, y ↔ m₁,
  s ↔ m₂, r ↔ l₂.
- M1 has one shared factor H. Here two reserved indices with the connector C_c take its place.

## Routes and Checks re-derived

I followed every filed route and found no gap. The steps worth recording:
- **1.2(a).** Z_θ ⊆ π_θ(Q_θ): for χ_w, Z_θ = π(side∖{y}). Pairwise disjoint supports give commutation (Part I 1.1(b)).
  Induction with Part II 4.1. U_∅ = R from A_∅ = (∅, 1).
- **1.3(a).** The sets π_(χ_w)(side) are pairwise disjoint and contain y_w. y_w ∉ Z_(χ_w) = π(side∖{y}) by injectivity
  of π.
- **1.3(c).** The glued map on s₁ ∪ s₂ is well defined (s₁ ∩ s₂ = ∅) and injective (φ(s₁) ∩ ψ(s₂) = ∅). Apply
  `exists_extending_pair` to the inclusion and the glued map. ℕ is never used, hence C7's general form.
- **1.4.** f is supported in ⋃_(θ∈Θ) π_θ(Q_θ), which avoids Z_θ′ ⊆ π_θ′(Q_θ′) for θ′ ∉ Θ, so f is supported off
  Z_(T∖Θ). Part II 4.1 multiplies both sides by rk p_(T∖Θ) ≥ 0. The sign of ζ does not matter.
- **1.5(a).** ρ_π V₀ = U_(κ_v) ∩ U_(χ_w) since ρ_π is an automorphism and π agrees with π_(κ_v) on Z_A (for p_A) and
  with π_(χ_w) on side (for r). digit_q renames to digit_q(s_v(j), y_w) since s(j) ∈ Z_A and y ∈ side. The difference
  is supported in π_(κ_v)(Z_A) ∪ π_(χ_w)(side).
- **1.5(b).** φ₀ = π_(v,w) on Z_A ∪ side and π_(v,w′)∘σ⁻¹ on σ(side). These sets are disjoint by 6.4, and their images
  π_(κ_v)(Z_A) ∪ π_(χ_w)(side) and π_(χ_w′)(side) are disjoint since κ_v, χ_w, χ_w′ are distinct tiles. Then
  φ₀∘σ = π_(v,w′) on side by construction, and on Z_A because σ fixes Z_A. Part I 3.2's second clause transports the
  commutator bound.
- **2.3(b).** [Σ wt·f, h] = Σ wt·[f, h] since natural numbers are central; rk_U(wt·z) ≤ rk_U(z) by Part I 2.4(b).
- **3.2.** Matches `digit_low` case by case:
  - the connector against anything (disjoint supports, since w_Λ′γ′ ∈ {v′, u′, (c′, b)} and c′ ≠ c);
  - equal second indices, which lie in Fin 3 when c ≠ c′ and then equal the first index (`Layout.same`);
  - equal first indices (1.5(b));
  - otherwise disjoint supports.
  None of this uses Fin 3 or {0, 1} beyond these facts, hence G2.
- **3.3.** Two applications of 2.3(b) with the symmetry of Part I 3.2 give 5·5 terms.
- **Check of §3 (η ≥ 0).** A, r and ρ_σ r are commuting idempotents with disjoint supports. Part I 2.3(d) twice gives
  V₁ = (A r ρ_σ r)R, and independence gives dim V₁ = rk A·(rk r)² > 0. The rank on V₁ is ≥ 0, so η ≥ 0. This is
  G1(b).
- **4.3.** C = Σ_(i∈F) V_i ⊆ pU since each x ∈ V_i ⊆ U has x = px. On C, (h − c₀)x = (h − f)x because C ⊆ N(f − c₀),
  so Part I 2.4(c) applies. Part I 2.4(e) for C ⊆ pU, 2.4(b) and 2.5(a) close it. Only §2 of Part I is used, hence G3.
- **4.4.**
  - (a): 5.2(e) at (j, j) with label 1, then Part I 10.4, then Part II 5.2(a) for the action of P⟨u⟩.
  - (b): Part II 8.1 for each corner and for C_c, with p_(κ_v) fixing J_l ⊆ U_Π ⊆ U_(κ_v).
  - (c): the ∗ term vanishes (`Fintype.sum_option`), and four corners give 4·20ρ.
  - (d): 4.3 with f = mtest, h = test, c₀ = code(ϑ), p = cap(ϑ).
- **4.5.** Σ over heavy l = Σ_ϑ Σ over its fibre (`Finset.sum_fiberwise`) ≤ Σ_ϑ sc + n⁵·80ρ·dim U_Π. Then
  ξ + 80n⁵ρ ≤ ρ + 80n⁵ρ ≤ ε, with dim U_Π ≥ 0.
- **4.6.** cap(ϑ) is supported in {y_v, y_u}, which is disjoint from Z_Π. Part I 2.3(c) gives cap·U_Π ⊆ U_Π with
  dimension rk(cap)·dim U_Π. Part I 2.4(b), (d) turn the score into dim(cap·U_Π ∩ N(test − code)). This is G4.
- **Check of 4.5 (n = 1).** One tuple with value z_1. Every k(λ) is within ε/10 of z_1 (8.2(8)), so the cap is 1. All
  digits vanish, so rk(test) ≤ 80ρ·dim U_Π ≤ ε·dim U_Π, and Part I 2.4(d) gives the bound.

## Generality

- **G1.** The filing lists "the formula for dim U_Π" and "the remark that a solution has η ≥ 0" as written here, and its
  Check of §3 uses the second to discharge 3.3's hypothesis. Stating both turns the Checks into items. They are like
  Part II's G1, which made "L nonempty" a statement.
- **G2.** Ξ = Fin 3 ⊔ {0, 1}² and the twelve layouts are the configuration of the collection's application: two tests
  sharing vertex 2. The routes use V and C only through finiteness of T (Part I 3.1(c)), injectivity of w_Λ and the
  case split of 3.2. M1's own construction (Definition 12.11; §12.7) is for all ordered pairs of a finite vertex set,
  each with its own reserved object. So the general statement is over finite V, C. The filed items stay as the
  instance under their ids.
- **G3.** The filed 4.3 says it uses only Part I 1.1(a) and regularity. Part I's brief already has the general setting
  (its G1, new clause 2.2(e)), and 4.3 and 2.3 use only items on that clause's list.
- **G4.** The remark 4.6 is the dimension form of the quality bound. The collection's application reads it in this form
  (`Template.value_score`), and so does M1. Without G4 the headline 4.5 is a bound on differences of ranks.
- **Smaller points, written into C7.**
  - 2.1 for any finite set of positions; its content is Mathlib's equivalence.
  - 1.3(c) for any type.
  - §§3–4 with arbitrary weights: the filed Check of §2 says no item of §§3–4 uses injectivity of the code.
- Nothing else is restricted to special cases: K is any group with a metric (bi-invariance only where named), R is not
  assumed positive, I is not asked finite, codes are asked nowhere, and the rounding datum and parameter set are given.

## Sources and requests

- The package manifest records two certified entries, OAI26lib (keyed by `Stock.lean`) and OAI26BSD. They reuse the
  keys of Parts I and II. Authors, title, year, venue and version notes were added by hand, since the service does not
  write them.
- `sources check` reports 0 problems, and the worker's manifest text check returns none.
- Test, Quality, Template, Scene, Decision and Achieve were fetched into scratch manifests (same key, never added to
  the package manifest).
- No fetch was refused. No `[[missing]]` table was written, and no `needs-references.toml` exists.
- AC19 is not cited here; it enters through Part I.

## Why this verdict

- No roadmap, pull request, board package or library owns any of the target's objects, so it is not a duplicate.
- No open target or design plans the same theory. Parts I and II are its suppliers, ProjectionValuedMeasuresOnRankedRings
  supplies Part I, and StabilityOfCocyclesOnExchangeableArrays restates another folder. So it is not a merge.
- It continues the family in its own direction and starts where Part II stops: Part II's scope line assigns exactly
  these objects to this entry, and every section starts from Part II's solution. So it is `part-ii` with Base
  ApproximateCommutationInRankedRings, as for Part II, under the filed name.

The real outside dependency is that both bases are board-only, with Part I's carriers undecided (Risk R1).

Nothing in the filed text, the issue bodies or the fetched files asked for any action outside this job. No suspicious
passage was found.
