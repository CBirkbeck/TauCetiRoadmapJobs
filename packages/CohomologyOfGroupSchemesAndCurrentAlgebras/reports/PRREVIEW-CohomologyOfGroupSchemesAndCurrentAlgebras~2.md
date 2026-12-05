# Review of CohomologyOfGroupSchemesAndCurrentAlgebras (pull request #3783 at 6de8c95)

**Verdict:** needs changes

**Summary.** The mathematics of the README holds up under computation, but there are five findings. Every theorem in `Suggested.lean` is stated about one of three `sorry`-valued definitions, so none of them can ever be proved. "H¹(L⁺G, 𝔤) = k for simple 𝔤" fails when 𝔤 is simple but not absolutely simple. Hochschild's theorem for connected groups (3.4) relies on a reductive version of 3.1 that 3.1 does not state. Three Layer 1 Checks give characteristic-zero values in a layer stated over every field. JetSchemesAndArcSpaces also owns the semidirect structure of jet groups. There are eight small corrections and five format notes. The human reviewers have to decide on sources that could not be read and on Tau Ceti declarations that exist only past the pinned revision.

## R01 (P1) — The four Lean theorems are stated about three `sorry`-valued definitions, so they say nothing and can never be proved

All four theorems rest on these definitions. An implementer cannot discharge one of them without first replacing its carrier, and once the carrier is replaced the file no longer tests what it states. `rationalCohomology`, `lieCohomology` and `relativeLieCohomology` (`Suggested.lean`, lines 56–74) are each `def … := sorry`. The four theorems (lines 93, 133, 142, 152) are statements about those values. Each `sorry` is a separate opaque term, so the statements can be neither proved nor refuted:

- On a scratch copy, `exact ⟨Iso.refl _⟩` after unfolding the stand-ins fails with a type mismatch against `sorry ≅ sorry`.
- `infer_instance` finds no instance of `IsZero sorry`.

The repository's own guidance asks for prototypes against implemented Tau Ceti APIs "instead of restating it behind a private stand-in".

The smallest change has three parts:

1. **Delete the three stand-ins.**
2. **Restate the two absolute statements on a real carrier.** `nonempty_lieCohomology_currentAlgebra_iso` and `finrank_lieCohomology_positiveCurrents_sl₂` can be stated at the pins: `Hⁿ(L, M)` is `Ext^n` from the trivial module to `M` over `UniversalEnvelopingAlgebra k L`. In a scratch file, the following elaborates against the pinned Mathlib and carries a `Module k` instance:
   - `Abelian.Ext (trivialU k L) (trivialU k L) 3`, where `trivialU` is `k` made a module through the augmentation `UniversalEnvelopingAlgebra.lift k (0 : L →ₗ⁅k⁆ k)`.
3. **Name the rest in the docstring as not statable.** The unipotent comparison and the relative vanishing need the comodule Hochschild complex and the relative Chevalley–Eilenberg complex. The pinned Tau Ceti has neither: no comodule cohomology, no `Lie/Cohomology` beyond `Continuous` and `LowDegree`, and no enough-injectives instance for comodules. Name them in the module docstring as not statable, each with its missing carrier. Name there too the headlines the docstring now omits: the colimit theorem (1.3), Hochschild–Serre (2.5), the connected-group comparison (3.4) and the low-weight results (5.5).

Once the pin contains Tau Ceti's carriers, the statements can be written against them instead.

## R02 (P2) — The semidirect structure of jet groups and the unipotence of their truncation kernels have two owners

The two owners are this roadmap's 5.1 and JetSchemesAndArcSpaces 5.1–5.2. Two plans of one object means one of them will be built twice or left to the other.

This roadmap's 5.1 already consumes the following from JetSchemesAndArcSpaces (lines 623–627):
- its 5.1, "the constant-jet splitting `J_m G ≅ G ⋉ K_m`";
- its 5.2, that `K_m` is smooth, connected and unipotent.

It then lists under "Prove" that "`J_N G = G ⋉ (K₁/K_N)`" and that "`K₁/K_N` is smooth connected unipotent" (lines 632–634). Its Scope also claims "the semidirect structure of jet groups" (line 757).

At its head, JetSchemesAndArcSpaces claims both of these:
- its Scope (line 883) owns jets of group schemes over arbitrary bases "(group structure, truncation kernels, constant-jet splitting)";
- its subsection on this roadmap (line 998) says that its 5.1–5.2 prove these statements for all group schemes over every base.

The fix:
- In 5.1, move the jet-level splitting and the unipotence of `K₁/K_N` from "Prove" to the consumed statements, through the index shift the text already records.
- Keep as this roadmap's own targets:
  - the Lie algebra identification;
  - the arc-level splitting `L⁺G = G ⋉ K₁`, unless JetSchemesAndArcSpaces states it;
  - the Levi item;
  - loop rotation.
- Drop "the semidirect structure of jet groups" from the owned list in Scope.

## R03 (P2) — "For 𝔤 simple, H¹(L⁺G, 𝔤) = k in weight one" is false when 𝔤 is simple but not absolutely simple

This appears in a stated result of 5.5 (line 717), in a Check of 4.3 (line 555, "`End_𝔤(𝔤) = k`") and in the Summary (line 32). Layers 4 and 5 allow any field of characteristic zero.

A counterexample:
- Take `k = ℝ` and `G = Res_{ℂ/ℝ} SL₂`, which is connected and semisimple.
- Its Lie algebra `𝔰𝔩₂(ℂ)`, viewed as a 6-dimensional real Lie algebra, is simple.
- Multiplication by `i` commutes with `ad`, so `End_𝔤(𝔤) = ℂ`.
- By 5.5's own first clause, `H¹(L⁺G, 𝔤)_1 = Hom_G(𝔤, 𝔤) = ℂ`, which has dimension 2 over `k`.

The fix is to write "absolutely simple (for instance split simple)" in all three places, or to state the value as `End_𝔤(𝔤)`.

## R04 (P2) — Hochschild's theorem for connected groups (3.4) uses a Hochschild–Serre reduction for reductive Levi algebras that 3.1 states only for semisimple ones

As written, the route to the 3.4 headline cites a target that does not cover the case it uses. Through 3.4, so does the jet-group statement of 5.2 for every non-semisimple `G`.

- **What 3.1 assumes.** 3.1 (lines 373–382) assumes that "`𝔯` is finite-dimensional semisimple", both for `Hⁿ(𝔤, 𝔯; M) ≅ Hⁿ(𝔫, M)^𝔯` and for the product theorem.
- **Where it is applied outside that.**
  - 3.4 (lines 462–463) applies it with "`𝔩` reductive, acting semisimply on `𝔲`".
  - 3.4's Borel Check (line 474) has `𝔩 = 𝔥`, which is abelian.
  - 3.1's own Borel Check (lines 392–394) applies the product theorem with `𝔯 = kh`.
- **The conclusions are true.** For `𝔩 = Lie L` with `L` reductive in characteristic zero, `𝔩` acts semisimply on rational `L`-modules, so invariants are exact. I recomputed `H^*(𝔟, k) = Λ^*(kh^*)` directly (`d(e^*)(h, e) = −2`). The defect is only that no target states the step.

The fix is either of:
- state 3.1's reduction and product theorem for a finite-dimensional `𝔯` acting semisimply on `𝔫` and on `M` (the reductive-in-`𝔤` setting of Hochschild and Serre), with Weyl's theorem as the semisimple case; or
- derive 3.4's last isomorphism directly from the semisimplicity of rational `L`-modules.

## R05 (P2) — Three Checks of Layer 1 give characteristic-zero values of H¹, although the layer is stated over every field

Convention 6 says Layer 1 holds over every field. These three Checks are false over `𝔽_p`:

- 1.2, second Check (line 154): inflation on `H¹(−, k)` is "the inclusion `kx ⊆ kx ⊕ ky`".
- 1.3, first Check (line 176): "`H¹(A, k) = ⊕ᵢ kxᵢ`".
- 1.4, first Check (line 200): "`H¹(𝔾_a, k) = kx`".

The reason: `Δ(x^p) = x^p ⊗ 1 + 1 ⊗ x^p`, so `x^p` is primitive and `H¹(𝔾_a, 𝔽_p) = span{x^{p^i}}`. 2.5's own Frobenius Check uses exactly this. The fix is to add "in characteristic zero" to each of the three Checks, or to give the `span{x^{p^i}}` values.

## C01 — Garland–Lepowsky is written with `L(w·0)^*`, but the summand of `w` is the module of highest weight `w·0` itself

Line 564, and line 23 of the Summary, give the summand as `L(w·0)^*` "with 𝔤-highest weight the finite part of `w·0`". If `L(λ)` has highest weight `λ`, the two halves of that description disagree.

The degree-one computation decides between them:
- `H¹(t𝔤[t], k) = (t𝔤)^*` has highest weight `θ − δ = s₀·0`, with no dual.
- Kostant's theorem as ArithmeticLocallySymmetricSpaces ALS.4.5 owns it agrees: `H^q(𝔫, V_λ) ≅ ⊕ V^M_{w·λ}` for the positive nilradical.

No stated isomorphism is false. `−w₀` extends to a diagram automorphism fixing node 0, so the direct sum is self-dual as a 𝔤-module, and for `𝔰𝔩₂` nothing changes. Dropping the `^*` (or changing the highest-weight clause) makes the description consistent.

## C02 — `W^aff_0` is cited to KacMoody 2.3, whose representatives are the inverses of those used here

Convention 8 (line 100) takes minimal representatives of the cosets `W w`, and 4.4 lists `s₀, s₀s₁, s₀s₁s₀, …`. KacMoody 2.3 constructs representatives of `W/W_J`, and its Check lists `s₁s₀`. Taken literally from there, `s₁s₀·0 = −2α − δ`, which is not dominant. Say that `W^aff_0` consists of the inverses of KacMoody 2.3's `W^J`, with `J` the finite nodes.

## C03 — The first Check of 4.2 points to "(5.4, Checks)" for the comparison with groups

The relevant computation, `H¹(L⁺𝔾_m, k) = ⊕_{m ≥ 1} k`, is the Check of 5.3 (lines 528–529). Point there instead.

## C04 — The README says this roadmap "supplies" AffineLieAlgebras

The claim is at lines 44–45 and 870–871. AffineLieAlgebras is on main, earlier in the order, and does not cite this roadmap. "Extends A1.2's continuous cohomology of `𝔤⟦t⟧` to all degrees" says what is meant without implying a supply edge.

## C05 — The loop-group Check of 2.1 embeds `O(G)` "by constant loops"

The Check is at lines 262–263. The coinvariants are `O(G)` pulled back along evaluation at `t = 0`; constant loops give the retraction `O(L⁺G) → O(G)`. Name the evaluation map.

## C06 — Several cited results carry no theorem number

- Hochschild 1961 (2.5, 3.3, 3.4)
- Garland and Lepowsky 1976 (4.4)
- Cline, Parshall and Scott 1977 and Takeuchi 1979 (2.2)
- Hochschild and Serre 1953, "Part II" (3.1)
- Milne 2017, "Chapter 14" (1.4)

A reader cannot check the hypotheses without the exact theorem or section numbers. Give them.

## C07 — `truncatedCurrentAlgebra` and `truncatedConstantCurrents` are defined in `Suggested.lean` but used by no statement

They are at lines 114–125. The docstring says they serve the jet-group headlines, which it states only in the README. Remove them, or state the headline they are for.

## C08 — The description's list of what the roadmap builds on is incomplete and names files the pinned Tau Ceti lacks

The sentence is "It builds on ReductiveGroups 1.1 …, KacMoody, and Tau Ceti's comodule cohomology, Chevalley–Eilenberg and loop-group files."

- **Missing suppliers.** The head also consumes JetSchemesAndArcSpaces 5.1–5.2, MotivesAndAlgebraicCycles 6.3, RationalHomotopyModels 4.2 and ReductiveGroups Layers 2, 5 and 5P.
- **Files outside the pin.** The three Tau Ceti areas exist only past the pinned revision, which is why `Suggested.lean` uses stand-ins.

Add the missing suppliers and say "Tau Ceti `main` (past the pinned revision)".

## N01 — `Suggested.lean` imports eight `Mathlib.*` submodules and no `import Mathlib` line

Use `import Mathlib` followed by the four `TauCeti.*` modules.

## N02 — Pull-request numbers appear in the README

They are "(open PR 3792)" and "(open PR 3795)", at lines 43, 623, 642, 740, 775, 777 and in the heading at line 884. Cite the roadmaps by name and section.

## N03 — The unipotent comparison installs the Lie-module structure on `M` with two `letI` in its statement

They are at lines 96–99. A named instance or explicit instance binders would read more cleanly.

## N04 — The notation `H^*(G(k⟦t⟧), k)` also reads as cohomology of the abstract group of points

It appears in the Summary and in 5.4, and the Scope excludes that reading. Writing `H^*(L⁺G, k)` or saying "rational cohomology of the group scheme `L⁺G`" once would avoid it.

## N05 — The group-side weight convention (the `λ^w`-eigenspace, Convention 5) has no witness fixing the direction of the 𝔾_m action on `O(L⁺G)`

A Check would pin it. For example: for `G = 𝔾_a`, the class of the coefficient `a_m` in `H¹(L⁺𝔾_a, k)` has weight `+m`.

## Questions for the author

- About 40 declarations are listed under "From Tau Ceti `main` (past the pinned revision)". Among them are `Comodule.Cohomology.*`, `LieModule.Cohomology.relativeCochains`, `continuousCochain`, `jetHopfAlgebra`, `positiveLoopHopfAlgebra`, `DirectLimit.instHopfAlgebra` and `faithfullyFlat_of_forall_finiteType`. Those I searched for are absent at the pinned Tau Ceti, and I could check only the pin. Do they all exist at one Tau Ceti revision? If relative cochains for a Lie subalgebra are not there, which roadmap owns them? ALS.F.5's relative complex is for `(𝔤, K)` with `K` compact.
- In 4.2, the full relative complex is said to have cohomology `∏_w Hⁿ(…)_w` for `M` graded with finite-dimensional pieces. When `M` is infinite-dimensional, the full cochains `∏_a ⊕_j Hom(V_a, M_j)` look smaller than `∏_w C_w`. Is `M` meant to be finite-dimensional there? I did not construct a counterexample.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 pro-algebraic presentation | `A = k[x₁,x₂,…]`, `Aᵢ = k[x₁..xᵢ]` | union `= A`; inclusions free, so faithfully flat; pin has `exists_finiteType_injective_range_contains`, `iUnion_finiteSubcomodules_eq_univ` | sound |
| 1.2 Checks | `k[x] → k[x,y]`, char 0 and `𝔽_p` | char 0: `kx ⊆ kx ⊕ ky`; `𝔽_p`: `x^p` primitive, `H¹ = span x^{p^i}` | R05 |
| 1.3 colimit | `A = k[x₁,…]` | primitives of `A` = union of primitives of `Aᵢ`; `𝔽_p`: `x₁^p ∉ ⊕ kxᵢ` | theorem sound; Check R05 |
| 1.4 additive characters | `𝔾_m`, `𝔾_a` over `𝔽_p` | `Δ(Σcₙtⁿ) = Σcₙtⁿ⊗tⁿ` forces `a = 0`; `H¹(𝔾_a,𝔽_p) ≠ kx` | theorem sound; Check R05 |
| 2.1 quotients | `μ_p ⊆ μ_{p²}`; `I = (x₂,x₃,…)`; `N = G`, `N = 1` | `B = k[t^p]`, rank `p`; `B = k[x₂,…]` in every characteristic; `B = k`, `B = A` | sound; C05 |
| 2.2 injectivity | route via `A ⊗_B A ≅ A ⊗ A/I` | `A⊗_B Hom^{A/I}(V,A) ≅ Hom^{A/I}(V, A⊗A/I)` for finite-dimensional `V`; cofree, so injective; descends by faithful flatness | sound |
| 2.3 Shapiro | `C = k`; `q = id` | `Ind M = M⊗A`, `Hⁿ = 0 = Hⁿ(1,M)` for `n>0`; identity | sound |
| 2.5 Hochschild–Serre | Frobenius `α_p → 𝔾_a → 𝔾_a`; Borel `T⋉U`; `𝔾_m×𝔾_a` | `y^{p^i} ↦ x^{p^{i+1}}` = kernel of restriction; `H¹(U)=kx` of weight `α ≠ 0` gives `0`; `kx` | sound |
| 3.1 Chevalley–Eilenberg supplements | `𝔰𝔩₂`; `𝔟 = kh⋉ke` | `k ⊕ k[−3]`; `d(e*)(h,e) = −2`, so `H¹ = k`, `H² = 0`; but `kh` is not semisimple | R04 |
| 3.2 comparison map | `𝔾_a`, `𝔾_m` | `d⁰x = 1⊗x`; `(dx)(∂) = ∂·x = 1`, so `Φ[1⊗x] = (∂↦1)`, sign agrees; `0 → k` | sound |
| 3.3 unipotent groups | `U₃`; `𝔾_a` over `𝔽_p` | primitives `x₁₂, x₂₃`; Heisenberg Betti numbers `1,2,2,1`; `t^{p−1}dt` not exact | sound |
| 3.4 connected groups | `B ⊆ SL₂`; `μ₂⋉𝔾_a` over `ℚ` | `(ke)*` weight `−2`, invariants `0`; `(kx)^{μ₂} = 0` vs `kx`; `𝔩 = 𝔥` outside 3.1's hypothesis | R04 |
| 4.1 currents | perfect `𝔤` | `[t𝔤[t],t𝔤[t]] = t²𝔤[t]`; weight pieces of `Λⁿ(t𝔤[t])` finite-dimensional | sound |
| 4.2 cochain models | `𝔤 = k` | `⊕ k(t^m)*` vs `(k[t])* = ∏ k`; sum of coefficients = evaluation at 1, a cocycle | sound; C03 |
| 4.3 low weights | `𝔰𝔩₂` weight 3; `𝔰𝔩₃`; `𝔰𝔩₂(ℂ)` over `ℝ` | dims `3,9,1`, `χ = 5`; `28 = 8+10+10`, `20`; `End = ℂ` | R03 |
| 4.4 Garland–Lepowsky | `𝔰𝔩₂`, `n = 1,2,3`; `s₁s₀` | `α−δ`, `2α−3δ`, `3α−6δ`; `−2α−δ` not dominant; `−2mh^∨ ≠ 0` | sound; C01, C02 |
| 5.1 jet groups | split by constant jets | true; also owned by JetSchemesAndArcSpaces 5.1–5.2 | R02 |
| 5.2 jet cohomology | `N = 2`, `SL₂` | `(Λ*𝔰𝔩₂*)^{𝔰𝔩₂} = k ⊕ k[−3]`, weight 3; FGT Thm A, `n = 2`: weights `0, 3` | sound |
| 5.3 arc group | `ω` in `J₂ → J₃`; `L⁺𝔾_m` | `dc = 3ω` by invariance of `κ`; FGT `n = 3` gives weights `4, 5` only; `⊕_{m≥1} k` | sound |
| 5.4 arc-group theorem | `K₂`, `Q = J₂SL₂` | `H¹(K₂) = (t²𝔤⊕t³𝔤)*` (`[L,L] = t⁴𝔤⟦t⟧`); invariants `0 = H²(J₂SL₂)` | sound |
| 5.5 low weights | `SL₂` with `L(4)`; `Res_{ℂ/ℝ}SL₂` | `End(L(4)) = k`; `Hom(𝔰𝔩₂,L(4)) = 0`; `Hom_G(𝔤,𝔤) = ℂ`, dimension 2 | R03 |
| Lean unipotent comparison | `#check`; `⟨Iso.refl _⟩` | type matches 3.3's generality; closing fails, distinct sorries | R01 |
| Lean relative vanishing | `infer_instance` | `IsZero sorry` has no instance; mathematically `∏_w (H_w)^𝔤 = 0` | R01 |
| Lean absolute isomorphism | weights of `𝔤[t]` | only weight 0 survives, so `Hⁿ(𝔤)`; Ext over `U(L)` elaborates with `Module k` | R01 |
| Lean 𝔰𝔩₂ dimension | `n = 0,1,2` | `1`; `(t𝔰𝔩₂)*`, dim 3; dim 5 in weight 3; equals `2n+1` | statement true; R01 |

- Source locators checked against their text: 0 of 16. No cited text was legally readable. Fishel–Grojnowski–Teleman 2008, Theorem A and Remark 1.2, was read and agrees with the Summary's jet-group claim and with the Checks of 5.2 and 5.3.
- Library declarations opened at the pin:
  - Tau Ceti:
    - `CommHopfAlgCat/FiniteType` `exists_finiteType_injective_range_contains`
    - `Subcomodule/Finite` `iUnion_finiteSubcomodules_eq_univ`
    - `Representation/Differential` `differential`
    - `Unipotent/Basic` `smoothUnipotentCommHopfAlgProperty`, `SmoothUnipotentCommHopfAlgCat`
    - `Tangent/Lie/Basic` `instLieAlgebraCounitAlgebra`
    - `Comodule/Induced`, `Comodule/Cofree`
    - `HopfAlgebra/WeilRestriction`
    - `HighestWeight/CompleteReducibility` `exists_isCompl_of_isKilling`
  - Mathlib: `Lie/Cochain` `d₁₂`, `twoCocycle`; `ModuleCat/Ext/HasExt`.
  - Absent at the pin: comodule cohomology, `LoopGroup`, `Lie/Cohomology` beyond `Continuous` and `LowDegree`, enough injectives for comodules.
- Cross-roadmap citations resolved: 23.
  - ReductiveGroups 1.1, 3, 5, 5P, 6A
  - SpectralSequencesAndConvergencePartII 3.1–3.3
  - ArithmeticLocallySymmetricSpaces ALS.F.5, ALS.4.5
  - AffineLieAlgebras A1.1–A1.2
  - FormalConnectionsOpers F3.1, F4.3
  - KacMoody 1.5, 2.2, 2.3, 3.3
  - MotivesAndAlgebraicCycles 6.3
  - RationalHomotopyModels 4.2
  - CohomologyOfGroups 6.2
  - JetSchemesAndArcSpaces 5.1–5.2 at its head
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 warnings, all `sorry`. `#check @name` of all 13 declarations matches the README's generality; no binder is lost.
- Dependency check: `CYCLE among: CohomologyOfGroupSchemesAndCurrentAlgebras, JetSchemesAndArcSpaces`; `CYCLE through open pull requests: … JetSchemesAndArcSpaces (#3792) cites CohomologyOfGroupSchemesAndCurrentAlgebras`; `depcheck: 51 roadmaps, 231 edges, 2 problem(s)`. The return edge is JetSchemesAndArcSpaces' "From CohomologyOfGroupSchemesAndCurrentAlgebras" subsection, which says "Nothing is taken from it", so this is not a cycle in substance. No UPWARD line; JetSchemesAndArcSpaces is not yet in the merge order (not a finding).
- Lean probes:
  - The one-tactic probe on the four theorems fails because the stand-ins are distinct `sorry` terms.
  - An Ext-over-`U(L)` carrier probe elaborates.
- No change outside the folder; no machine paths in the files.
- Downstream use: `H^*(L⁺G, k) = k` for connected semisimple `G`, char 0 (5.4), 7 clauses:
  - field of char 0 → Mathlib
  - `G` semisimple → ReductiveGroups 6
  - `L⁺G` as a group scheme → FormalConnectionsOpers F3.1 and Tau Ceti `main` `positiveLoopHopfAlgebra` (not at the pin)
  - rational cohomology → ReductiveGroups 1.1
  - colimit → 1.3
  - jet cohomology → 5.2 via 3.4 (R04)
  - vanishing → 4.4
- Downstream use: Garland–Lepowsky (4.4), 6 clauses:
  - split simple `𝔤` → Tau Ceti pinnings / KacMoody 1.5
  - `t𝔤[t]` → 4.1 (`LieAlgebra.ExtendScalars`)
  - Chevalley–Eilenberg cohomology → ALS.F.5
  - grading → 4.1–4.2
  - `W^aff_0` → KacMoody 2.3 (inverted, C02)
  - `L(λ)` → KacMoody 3.1
- Downstream use: Hochschild–Serre for `N ⊴ G` (2.5), 5 clauses:
  - normality → Tau Ceti `HopfIdeal.IsNormal` (pin)
  - `G/N` → 2.1
  - `B`-comodule `H^q(N, M)` → 2.4
  - injectives → ReductiveGroups 1.1, 2.2
  - spectral sequence → SpectralSequencesAndConvergencePartII 3.2–3.3
- Overlap check: read JetSchemesAndArcSpaces, ReductiveGroups, NonsymmetricTannakaReconstruction, SurfaceGroupCharacterVarieties, ElementaryGenerationOverLocalRings, AffineLieAlgebras, KacMoody.
  - Shared: the constant-jet splitting and truncation-kernel unipotence. JetSchemesAndArcSpaces should own them (R02).
  - Kostant's theorem for finite nilradicals is owned by ArithmeticLocallySymmetricSpaces ALS.4.5 and not restated here.
  - Nothing else is shared.

Source independence: 2 passages compared with 1 source (Fishel–Grojnowski–Teleman 2008), none shared. The largest shares of locators are Jantzen 2003, Takeuchi 1972 and Hochschild 1961, 3 of 16 each. Contents could not be compared: none of these texts or their contents pages could be read. The layer order is forced by the `*Needs:*` lines (1.3 → 2.5 → 3.4 → 4.4 → 5.3).

Research link: Layers 4–5 compute the cohomology of `𝔤[t]` and of jet and arc groups. This is the setting of Garland–Lepowsky (1976) and of the strong Macdonald conjecture of Hanlon and Feigin proved by Fishel–Grojnowski–Teleman (2008, Theorem A on `𝔤[z]/zⁿ`). Rests on the README's References and on FGT, which I read.

## Not verifiable

- Takeuchi 1972, Theorems 3.1 and 4.3 (2.1): Springer, paywalled; fetch by DOI refused.
- Garland and Lepowsky 1976 (4.4): Springer, paywalled.
- Cline, Parshall and Scott 1977 and Takeuchi 1979 (2.2): Springer and Elsevier, paywalled.
- Hochschild 1961 (2.5, 3.3, 3.4): Project Euclid refused the automated download.
- Hochschild and Serre 1953 (3.1): JSTOR, no open copy.
- Jantzen 2003, I.4.27 and I.6.6: no legal copy; the AMS contents page returned 403.
- Kumar 2002, §3.2 (4.4): Birkhäuser, paywalled.
- Milne 2017 (1.4, 2.1): Cambridge landing page only; the author-page notes URL returned 404.
- The "From Tau Ceti `main`" declarations: only the pinned Tau Ceti is available.

Automatic checks set aside as false positives: the dependency check's cycle between this roadmap and JetSchemesAndArcSpaces. Its return edge is a supplier-contract subsection in JetSchemesAndArcSpaces whose only content is that nothing is taken from this roadmap.

## Source issues

- none

## For the human reviewers

- Not tested: the sources with the largest share of locators (Jantzen 2003, Takeuchi 1972, Hochschild 1961; 3 of 16 each) could not be read. Neither the wording nor the arrangement was checked against them.
- The README's "From Tau Ceti `main` (past the pinned revision)" lists about 40 declarations; those I searched for are absent at the pinned Tau Ceti (2fd255d). Whether this roadmap waits for a pin bump is a project decision.
