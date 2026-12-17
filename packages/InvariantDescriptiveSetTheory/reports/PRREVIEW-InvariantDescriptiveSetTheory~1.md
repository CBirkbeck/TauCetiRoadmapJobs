# Review of InvariantDescriptiveSetTheory (pull request #6757 at 1036491)

**Verdict:** accepted

**Summary.** Accepted: no statement, route, Check or Lean signature was found false, and every supplier section cited exists and states what is used. The derived routes (Layer 1, the `F₂` coding, the labelling route of §3.3, the Effros direction of §4.2, the transfer of §5.4) were recomputed step by step and hold. There are three small corrections and four format notes, none blocking. The locators into Kechris's book on countable Borel equivalence relations and into the Kechris–Tucker-Drob notes could not be checked, because no legal copy of either text could be fetched; that is left to the human reviewers.

## C01 — The References table gives Becker–Kechris p. 3 for Burgess's theorem of §1.5, but that page states only the orbit form of §4.1

A reader who opens BK at p. 3 to find the theorem of §1.5 finds a statement about Polish `G`-spaces only: for a Polish `G`-space there are at most `ℵ₁` orbits or perfectly many, with a citation of Burgess. Nothing there concerns an arbitrary analytic equivalence relation. The row "§1.5 Burgess's theorem | Burgess (1978), as stated in BK p. 3" (References table) therefore points at a page that does not contain the general statement; the row "§4.1 orbit count | BK p. 3" is the right use of that page.

The smallest change: in the §1.5 row cite Burgess (1978) alone, marked as not checked like the other such locators, and keep BK p. 3 for §4.1. The theorem itself is unaffected: §1.5 proves it by the route of Layer 1.

## C02 — The first Example of Layer 1 says the three alternatives are realized, and its examples realize two

"Equality on Cantor space, `E₀`, and `burgessExample` realize the three alternatives of the trichotomy with antichain, antichain, and exactly `ℵ₁` classes" (Layer 1, Examples): the three relations named cover the antichain alternative twice and the `ℵ₁` alternative once; none has countably many classes. Either say "two of the three alternatives", or add a relation with countably many classes (equality on `ℕ`, or `⊤` on any nonempty Polish space, as in the Check of §1.5).

## C03 — §5.6 never asks for continuity of the translation action of `c₀`, which §5.5 needs before it applies

§5.5 is a theorem about Polish `G`-spaces, which by the Conventions carry `ContinuousSMul`. §5.6 defines the action, asks for separability of `c₀` ("so a Polish group") and for turbulence, and then deduces `not_isClassifiable_cZero` from §5.5; the continuity of `(g, x) ↦ g + x` from `c₀ × ℝ^ℕ` (sup norm on the first factor, product topology on the second) is not listed. At the pins neither instance exists: on a copy of the Lean file, `PolishSpace (Multiplicative CZero)` and `ContinuousSMul (Multiplicative CZero) (ℕ → ℝ)` both fail to synthesize, so the one-line deduction from `not_isClassifiable_of_isTurbulent` and `isTurbulent_cZero` does not elaborate. The statement of `not_isClassifiable_cZero` is unaffected, since it mentions neither instance.

The smallest change: add to §5.6 "prove that the action is continuous (sup-norm convergence implies coordinatewise convergence)", next to the separability target.

## N01 — Several Tau Ceti declarations are written without their namespace

In step 2, step 4 and the *Needs:* line of §5.4, `scottHeight_le_selfStabilizationOrdinal_add_omega0`, `nonempty_equiv_of_bfEquiv_of_scottHeight_le` and `measurableSet_setOf_bfEquiv` appear bare, while the supplier contracts write them as `TauCeti.…` and `TauCeti.RelationalConfiguration.…`. A bare backticked name reads as a declaration of this roadmap. Write the qualified names, as the Check of §5.4 already does for the second.

## N02 — The README records the state of the work in several places

"marked *unverified*" (Conventions and nine locators), "`Suggested.lean` proves the coding, the reduction and the last step; … are its admitted inputs" (§2.4) and "This step is proved in `Suggested.lean`" (§5.5) describe the state of checking and of the Lean file today, not the mathematics. A locator that was not opened can simply be given; what the Lean file proves is said in its own docstring.

## N03 — About twenty helper declarations of `Suggested.lean` have no docstring

`IsLarge.mono`, `IsLarge.nonempty`, `not_isLarge_iUnion_nat`, `not_isLarge_union`, the `FreeTwo.height_*` and `FreeTwo.kerPart_*` lemmas, `FreeTwo.measurable_code`, `FreeTwo.code_a_inv` and `FreeTwo.code_mul_zpow` carry none. One line each would do.

## N04 — Layers 2 to 5 of the Lean file are stated in `Type`, Layer 1 in `Type u`, and the README does not say so

`IsCBER`, `IsUniversalCBER`, `IsHyperfinite` and the Layer 4–5 statements take `W P G : Type`. Nothing is lost mathematically (a standard Borel space has at most continuum many points), but the Conventions could say that the Lean statements of Layers 2–5 are in universe `0`.

## Questions for the author

- §5.3 uses "The turbulent points are comeagre (KTD, Remark 2.12)" with the definition of §5.2, where an action is turbulent when every orbit is meagre and *some* dense orbit is turbulent. The turbulent points then contain one dense orbit, which is meagre, so comeagreness is a real lemma and not a consequence of the definition. Does Remark 2.12 state it for exactly this definition, or for one that already asks for a comeagre set of turbulent points? I could not read the notes. If the remark assumes more, §5.3 needs the lemma as a target with its proof.
- §4.2 says the converse of Effros's theorem "would also give" the Polishness of `G ⧸ H` for a closed subgroup `H`. The converse as described takes an orbit inside a Polish `G`-space; is it Sierpiński's theorem, not the converse, that gives the quotient? I did not check this either way.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.2 consumed statements | each cited supplier section opened; Check on `2^ℕ ⊔` discrete `2^𝔠` | all 12 sections found and state the use; equality there has an antichain and `2^𝔠 ≠ 𝔠` classes | sound | none |
| §1.1 constituents | root with children of ranks `1,2,3,…`; `s = ∅`; `s = univ`; `y ∉ closure s` | uniform recursion gives rank `ω+1 ∉ B_ω`; non-uniform puts it in `B_ω`; `T_y = ∅` has rank `0` | sound | none |
| §1.2 Borel approximations | `E` equality on `ℝ`, `R = {x ≤ y}`; `R = univ`; two separations recomputed | `(x,y)∈B, E y z ⇒ (x,z)∈R`; `B∘C ⊆ R`; `≤` is transitive, not symmetric; Lean proofs elaborate | sound | none |
| §1.3 splitting | `ι` empty; `E = F =` equality on `ℵ₂` points; `E` with `≤ ℵ₁` classes | `E = ⊤`, one class, no large set; singletons not large so bound needed; `ℵ₁·ℵ₁ = ℵ₁` | sound | none |
| §1.4 fusion | good = uncountable Borel; good = nonempty Borel; `d_{n+1} = max d_n d'` | (G1)–(G4) hold; (G4) fails at singletons; max metric complete, diameters `≤ 2^-n` in every `d_k`, `k ≤ n` | sound | none |
| §1.5 Burgess, trichotomy | equality on `2^ℕ`; `⊤`; empty space; `E₀`; BK p. 3 | antichain; 1 class; 0 classes; `𝔠` classes with antichain; BK93 lines 119–121 state the orbit form only | sound | C01, C02 |
| §1.6 sharpness | strict vs non-strict class; extra unary predicate on `(ω,<)` | `IsWellOrder` and `IsLinearOrder` disjoint on `ℕ`, intersection empty gives 1 class; rigid `ω` gives `2^ℵ₀` non-isomorphic expansions | sound | none |
| §2.2 Feldman–Moore | `E₀` as `(ℤ/2)^(<ℕ)` orbits; Lean statement on empty `W` | finite-support flips generate eventual equality; statement holds vacuously | sound; CBER locators not read | none |
| §2.3 markers | `E₀` class of eventually-0 points; finite class; depths with a gap | `s_n = 0ⁿ`, `z_C = 0^∞` lies in every `s_n`-cylinder; finite class has a common point; `B_m` disjoint by `k_m` injective | sound | none |
| §2.4 `F₂` coding | `g = a` (height 1); constant `p`, `p'` without marker; `k ∈ H` | least true height of `g•q` is `π g − 1`, so `π g = 0`; without marker `q_{p'} = a⁻¹•q_p`; `k•q_p = q_{k•p}` | sound | none |
| §3.1 hyperfinite, transversals | `E₀` stages; non-monotone unions; `E₀` transversal | classes of size `2ⁿ`; pairs `{x, T_n x}` cover any CBER; transversal would make `E₀` smooth | sound; CBER 8.1, 3.12, 3.4, 6.10 not read | none |
| §3.2 one automorphism | odometer; `A_n = {k ≥ n}` on `ℤ`; classes `(a, a']` | joins eventually-0 and eventually-1 classes; piece `{k < n}` infinite; half-open blocks finite when `A_n` unbounded both ways | sound; CBER 8.2 not read | none |
| §3.3 reducibility to `E₀` | labels dropped; `F_0 ≠` equality; `⊤` on two points; `⊤` on `ℕ`, `f` constant; `ℕ^ℕ → 2^ℕ` | `E_m = F_m`; `Y_0` infinite; `i(1,0) = 0, 1`; pullbacks all `⊤`; images differ at `≤ 2` pairs per `n < n₀`; `|Y_k| ≤ (m+1)^k` | sound; Tserunyan read | none |
| §3.4 classification | smooth case via BorelEquivalenceRelations §5.3; `E₀` vs equality on `ℝ` | `Fin n`, `ℕ`, Cantor equality from the trichotomy there; `E₀` not smooth, so four entries distinct | sound; CBER 8.3 not read | none |
| §4.2 Effros direction | `ℚ` discrete on `ℝ`; transitive action; steps 1–3 | orbit `x+ℚ` not `G_δ`, singletons not open; `y = b⁻¹a•x ∈ (W⁻¹W)²•x ⊆ V•x` | sound | none |
| §4.3 smoothness | Vitali; compact group; dense subgroup `Γ` | `Γ•x` dense in `G•x`; countable dense `G_δ` in `2^ℕ` impossible | sound | none |
| §4.4 universal `G`-spaces | `S̃_n(h•x)`; injectivity for any separating `(S_n)`; BK Thm 1.1, 2.1, Cor 2.2, §4 | `D(S̃_n(h•x))⁻¹ = h·D(S̃_n(x))⁻¹`; equal codes force `g•x = g•y` for comeagre `g`; BK93 lines 79, 132, 174, 247–254 | sound | none |
| §5.1 classifiable | equality on `ℝ`; logic action as continuous `S∞`-space | reduces to one unary predicate; Tau Ceti reduction to `universalLanguage` applies | sound; KTD not read | none |
| §5.2 turbulence | `ℤ` on itself; `U = X`, `V = G`; path criterion | orbit non-meagre; local orbit = orbit; `g_{t_{i+1}} g_{t_i}⁻¹ ∈ V` for a fine partition | sound; KTD not read | question 1 |
| §5.3 generic `E_c`-ergodicity | equality on `2^ℕ`; `E₀`; chain argument | singleton classes; class enumeration reduces to `E_c`; `x̄_i = (h_i g_{i-1} h_{i-1}⁻¹)•x̄_{i-1}` stays in `O(x₀,U,V)` | sound given Remark 2.12 | question 1 |
| §5.4 transfer | `ω^(1+β)` vs `ω^(1+β)·2`; tuples `≡_γ` vs expansions; successor codes | Tau Ceti gives `≡_(1+β)`, not isomorphic, so height `> β`; tuple equivalence implies expansion equivalence at the same level | sound | N01 |
| §5.5 Hjorth | empty `P`; Lean proof | `IsTurbulent` gives a point; residual orbit and residual complement meet in `∅` | sound; KTD 2.8 not read | none |
| §5.6 `c₀` | constant `1`; `g ∈ c₀ ∩ (W − x)`; instances at the pin | `1 ∉ c₀`; `t•g ∈ C` by convexity; `PolishSpace`, `ContinuousSMul` for `Multiplicative CZero` not synthesized | sound | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | BorelEquivalenceRelations §§0.4, 4.2–4.3, 5.1–5.2, 5.4 | yes | yes | cardinality bound, `silver_dichotomy`, antichain interface, reducibility, smoothness, `E₀` |
| §0.2 | GlimmEffros §§4.1, 5.1 | yes | yes | `glimm_effros`, `borelReducible_eZero_of_not_isSmooth`, for Borel `E` on Polish `X` |
| §0.2 | CountableStructureSpaces Layer 3, §6.2 | yes | yes | `analytic_treeHeight_bounded`, coded well-orders |
| §0.2, §2.2, §3.1, §3.3 | VonNeumannAlgebras V4.0.Decomposition | yes | yes | Lusin–Novikov with its countable-partial-map enumeration |
| §0.2, §4.2, §5.4 | HigherRecursionTheory §8.3 | yes, at its open head | yes | analytic subsets of Polish spaces have the Baire property |
| §1.5 | BorelEquivalenceRelations §4.2 | yes | yes | Polish Borel form |
| §1.6 | CountableStructureSpaces §6.2 | yes | yes | strict well-order class, order types `ω ≤ β < ω₁` |
| §2.3 | ClassicalErgodicTheory §0.4 | yes | yes | marker lemma for one aperiodic Borel automorphism; cited as the special case |
| §3.1 | BorelEquivalenceRelations §§5.2, 5.4 | yes | yes | |
| §3.4 | GlimmEffros §5.1; BorelEquivalenceRelations §§5.2–5.4 | yes | yes | §5.3 there gives the smooth cases |
| §4.3 | GlimmEffros §4.1 | yes | yes | continuous embedding of `E₀` |
| §4.4 | NoncompactQuantumSymmetry §M1.BorelRealization | yes | yes | `exists_polishTopology_continuousSMul`; Montgomery–Novikov owned there |
| §5.1 | CountableStructureSpacesPartII §§4.1–4.2 | yes | yes | universal embedding of Borel `S∞`-spaces |
| §5.4 | CountableStructureSpaces Layer 3, §4.4 | yes | yes | closed node sets, `lt_treeHeight_bfTree` |
| §5.4 (Check) | CountableStructureSpacesPartII §6.1 | yes | yes | `bfEquiv_omega0_opow_mul` |

- Source locators checked against the text: 9 (BK93: Theorems 1.1 and 2.1, Corollary 2.2, the Burgess attribution on p. 3, the §4 sketch for 2.1; Tserunyan10: the Theorem, its proof, the Claim, the citation of DJK 7.1).
- Library declarations opened at the pin: 11 (`ModelTheory/Scott/Height.lean`: `scottHeight`, `scottHeight_le_selfStabilizationOrdinal_add_omega0`, `nonempty_equiv_of_bfEquiv_of_scottHeight_le`; `ModelTheory/BackAndForth/WellOrder.lean`: `bfEquiv_omega0_opow_mul`; `RelationalConfiguration/WellOrder.lean`: `wellOrderClass`, `exists_mem_wellOrderClass_type_eq`; `RelationalConfiguration/OrderClass.lean`: `linearOrderClass`, `isClosed_linearOrderClass`; `RelationalConfiguration/Universal.lean`: `borelReducible_orbitRel_isoSetoid_universalLanguage`; `SetTheory/Descriptive/GenericErgodicity.lean`: `MulAction.isMeagre_or_mem_residual_of_orbitRel_invariant`; `CantorScheme.VanishingDiam.exists_antichain_map` by `#check`).
- Cross-roadmap citations resolved: 15 rows above, 20 sections, all found; dependency check: `depcheck: 40 roadmaps, 152 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: succeeds; 25 warnings, all `declaration uses sorry`; no `set_option`, no sorried `def`. Elaborated types of all 86 declarations compared with the README; the six definitions that do not mention a section instance (`IsCBER`, `IsAperiodic`, `IsUniversalCBER`, `IsHyperfinite`, `localOrbit`, and `burgess_orbitRel` with its explicit `omit`) do not need it.
- One-tactic probe: no sorried theorem closes by one tactic; `not_isClassifiable_cZero` does not follow by `exact` from the two theorems above it because two instances are missing (C03).
- Headline theorems, all stated in Lean: `burgess`, `burgess_trichotomy`, `mk_quotient_burgessExample`, `not_hasCantorAntichainOn_burgessExample`, `feldman_moore`, `exists_vanishing_markers`, `isUniversalCBER_shiftRel_freeGroup_nat`, `isUniversalCBER_shiftRel_freeGroup_two`, `isHyperfinite_iff_exists_automorphism`, `isHyperfinite_iff_borelReducible_eZero`, `isHyperfinite_of_iUnion_isSmooth`, `borelBireducible_eZero_of_isHyperfinite`, `isOpenMap_of_isGδ_orbit`, `not_isSmooth_orbitRel_of_dense`, `exists_universal_polishGSpace`, `not_isClassifiable_of_isTurbulent`, `isTurbulent_cZero`, `not_isClassifiable_cZero`.
- Downstream use: Hjorth's theorem for `c₀` (Summary and §5.6), 5 clauses: Polish group → §5.6 separability target; continuous action → no target (C03); turbulent → §5.2, `IsTurbulent`; classifiable → §5.1 with Tau Ceti `isoSetoid universalLanguage ℕ`; orbit relation → Mathlib `MulAction.orbitRel`.
- Downstream use: Burgess's theorem (Summary), 4 clauses: Polish space → Mathlib; analytic graph → §0.1 `graph`, Mathlib `AnalyticSet`; `ℵ₁` bound → Mathlib `Cardinal.aleph`; Cantor antichain → Tau Ceti `Setoid.HasCantorAntichainOn`. Downstream use: hyperfinite iff reducible to `E₀` (Summary), 3 clauses: countable Borel → §2.1 `IsCBER`; hyperfinite → §3.1 `IsHyperfinite`; `E₀` and reducibility → Tau Ceti `eZero`, `Setoid.BorelReducible`.

Overlap check: read BorelEquivalenceRelations, CountableStructureSpacesPartII, GlimmEffros (and CountableStructureSpaces, HigherRecursionTheory, ClassicalErgodicTheory, VonNeumannAlgebras §11.15); nothing shared. BorelEquivalenceRelations and CountableStructureSpacesPartII leave Burgess's theorem, countable Borel equivalence relations, hyperfiniteness and Polish group actions to other roadmaps; ClassicalErgodicTheory §0.4 owns the marker lemma for one automorphism and this roadmap the general one; HigherRecursionTheory §8.4 owns Silver for coanalytic relations, which this roadmap excludes; the measured relations of VonNeumannAlgebras and FactorRigidity are a different object. Ownership against the 42 open pull requests with files was searched by object: no second owner.

Source independence: 8 passages compared with 2 sources (BK93, Tserunyan10), none shared beyond notation; largest share CBER, 34 of 68 locators; contents not compared with CBER, whose text could not be read.

Research link: Layers 1–5 state Burgess (1978), Feldman–Moore (1977), Dougherty–Jackson–Kechris (1994), Becker–Kechris (1993) and Hjorth's turbulence theorem (2000), the standard obstructions used in current work on Borel reducibility and classification problems; rests on the README's references, with BK93 and Tserunyan10 read.

## Not verifiable

- CBER (Kechris, *The theory of countable Borel equivalence relations*): every locator (pp. 18–19, 63, 75; 3.3, 3.4, 3.10, 3.12, 3.15, 3.16, 6.7–6.10, 8.1–8.4, 8.23, 8.31, 8.32). The publisher's page is paywalled and the pre-publication copy is on a host that names no author, so it was not fetched.
- KTD (Kechris–Tucker-Drob lecture notes): every locator (2.5–2.19, pp. 11–17). No arXiv version found; the public copy is on a workshop organiser's page, a third party's, and the institutional record carries no file.
- CDST 8.19, 8G, 18.10; DJK 1.8, 5.1, 5.2; JKL 1.3; Burgess (1978); Effros (1965): paywalled or not fetched. DJK 7.1 is confirmed only as cited by Tserunyan.

Automatic checks set aside as false positives: the TeX scan flagged `y_{i-1}` in §3.3, which stands inside a code span that runs over a line break, so it is already in code font.

## Source issues

- none

## For the human reviewers

- Not tested: CBER has the largest share of the locators (34 of 68) and KTD the next (16); neither text nor its table of contents could be read legally, so wording and arrangement were not compared with them.
- Licence: the README cites CBER by its 2024 pre-publication version and KTD by lecture notes of 2011; both are now published by Cambridge University Press. Whether to cite the published numbering is yours to decide.
- Licence: `Tserunyan10` is a one-page unpublished note on its author's page (References, last-but-one entry); §3.3 follows its argument, with DJK Theorem 7.1 as the published source of the statement.
