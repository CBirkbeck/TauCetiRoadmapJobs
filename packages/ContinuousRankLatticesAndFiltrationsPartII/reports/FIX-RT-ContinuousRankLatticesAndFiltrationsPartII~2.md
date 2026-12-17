# FIX-RT-ContinuousRankLatticesAndFiltrationsPartII~2

This round settles red-team round 2 on head 04139b3. Both passes, `RT-ContinuousRankLatticesAndFiltrationsPartII~2a` and `~2b`, are "accepted" with no finding (no F or R item). Pass a has one small correction and two format notes. Pass b has one small correction and two format notes. a/N01 and b/N01 overlap (the needs line of 7.2), so they are settled together. Everything is applied; b/C01 takes the reviewer's first option, with README 6.3(b) restated to the same generality.

Edited files: `packages/ContinuousRankLatticesAndFiltrationsPartII/README.md` and `packages/ContinuousRankLatticesAndFiltrationsPartII/Suggested.lean` (one declaration: binders and docstring). These are unchanged: `metadata.toml`, `sources.toml`, `design/plan.json`, and `additions.json` (still `{"additions": []}`). No Lean name was added, removed or renamed. No source or locator is new.

## RT-ContinuousRankLatticesAndFiltrationsPartII~2a/C01 (small correction) — applied

Scope, the `TauCeti.RankDegree` bullet: "10.3 recovers them in its Checks, without importing them." → "10.3 compares with them in one example of its Checks, without importing them."

Evidence. The only comparison is the rank-two example of 10.3. h takes the values K², ℓ₀, 0 with jumps at ∓2, and the series 0 ⊂ ℓ₀ ⊂ K² has slopes (1 − 0)/1 = 1 and (0 − 1)/1 = −1 for the rank dim. The factor is dim(⊤)/val(⊤) = 2. No target states the general comparison. Pattern: "recover" occurs nowhere else.

## RT-ContinuousRankLatticesAndFiltrationsPartII~2a/N01, RT-ContinuousRankLatticesAndFiltrationsPartII~2b/N01 (format note) — applied

Changes:
- 7.2 *Needs:* gains 4.2; its Dependencies read "4.1–4.2".
- 9.2 *Needs:* gains base 3.2 (and its Dependencies), plus "in the Checks only, base 7.2"; 9.3 gains the same Checks-only clause.
- Contracts: base 4.2, 4.3 "…; 4.2 also in 8.2"; base 7.1, 7.2 "…; x ∗ const_c = shift_c(x) in the Checks of 9.2 and 9.3".
- Pattern: 8.1 gains base 3.2.

Evidence.
- 7.2(b) states x ⊞ y = x ∗ y, and ⊞ is defined in 4.2. Its Check uses 4.2(a): 1/2 + 1/2 + 2·0 = 1.
- The base's 3.2, at its open head, has "1_⊤ = const_1 and 1_⊥ = const_0 = 0" among its Checks. The route of 9.2(a) uses this for D(⊥) = 0, and D itself is built from 1_S.
- The base's 7.2(a) is "x ∗ y = y ∗ x, and x ∗ const_c = shift_c(x)". Commutativity is used in the route of 7.1. The shift identity is used in the Checks of 9.2 ("const_1 ∗ x′ = shift_1(x′)") and 9.3 ("shift_1(x′) = x′ ∗ const_1").
- The 8.2 *Needs:* line lists base 4.2: the route uses μ_(f∘x) = μ_x and the uniqueness of ν.

Pattern. Two scripts split the README on `### k.n`.
- The first compares every numbered citation in a route or statement with its *Needs:* line. It does this separately for this roadmap's own sections, base sections and CATZeroSpaces sections. After the edits its only hit is "extends base 8.3" in 7.3, which is a comparison, not a use.
- The second lists, for each base and CATZeroSpaces section, the sections whose *Needs:* lines cite it. I compared this with every "Used in" clause of the contracts. The two lines above were the only mismatches.

By hand I checked uses of shift_c and 1_S, which are cited without a number. 8.1(f) states the shift sandwich x ≤ shift_δ(y), and its route unfolds the definition (x_a ≤ y_(a−δ)), so 8.1 now lists base 3.2. 10.1 and 10.3 already did. In the other sections, const_0 is the cone point of 7.2(b). Where a route needs it, it comes from base 3.3(b) (0·x = const_0), which those sections list.

## RT-ContinuousRankLatticesAndFiltrationsPartII~2a/N02 (format note) — applied

Summary, second headline: "every minimiser b of their weighted squared-distance sum V at mean-square rate V(b)/(n + 1)" → "… sum G at mean-square rate G(b)/(n + 1)". This matches 5.2, where G is the function and V = G(b). Check: in ℝ with z = (0, 1), weights 1/2 and b = 1/2, G(b) = 1/4. The average over the n = 1 means is 1/8 = G(b)/2.

## RT-ContinuousRankLatticesAndFiltrationsPartII~2b/C01 (small correction) — applied

`Suggested.lean`: `exists_isConeStructure_separationQuotient` drops `[∀ i, CompleteSpace (X i)]` and `[∀ i, IsCATZeroSpace (X i)]`. Its docstring now says the factors are metric spaces with cone structures. It also says neither hypothesis is needed, and that box sums exist for Hadamard factors. README 6.3(b) is restated to match, with a new route step, *Box sums*, and an extended "Lean:" sentence.

The new 6.3(b) reads: let every X_i be a metric space with a cone structure, with o_i = 0_i. Then scaling is a cone structure on X_𝒰, with the norm and pairing formulas. Box sums are coordinatewise: if u_i = 2·m_i on a member of 𝒰, with m_i satisfying 1.1(a) at time 1/2, then (m_i) is admissible, [m] satisfies 1.1(a) for [x], [y], and [u] = 2·[m]. The paragraph after the list says the X_i need not be complete or CAT(0). For Hadamard factors, the clause reads [x] ⊞ [y] = [(x_i ⊞ y_i)].

Evidence (the proof, now the route):
- At z = x_i, 1.1(a) gives d(x_i, m_i)² ≤ D²/2 − D²/4, so (m_i) is admissible.
- Multiplying by s_i² and taking 𝒰-limits, as in (a), gives the inequality at every [z].
- (2·m_i) agrees with u on a member of 𝒰, so it has the class [u] (6.2(a)).
- The cone axioms are distance identities and pass to limits, since a·0_i = 0_i.

The summary sentence ("if the factors carry cone structures …, with coordinatewise box sums") now matches (b) exactly. The scope's use of 6.3(a) and (b) for X_i = 𝔉(L_i) is unchanged.

## RT-ContinuousRankLatticesAndFiltrationsPartII~2b/N02 (format note) — applied

6.2: "(X_i, o_i) pointed metric spaces" → "pointed pseudometric spaces". This matches `AdmissibleFamily` and `exists_pseudoMetricSpace_admissibleFamily`. Pattern repairs:
- Conventions: "(3.1, 5.1)" → "(3.1, 5.1, 6.2)".
- The 6.2(b) route: "v_i is the limit" → "a limit". Limits in a pseudometric space are not unique.
- The principal-ultrafilter Check: X_𝒰 is isometric to X_(i₀) "or to its metric quotient when X_(i₀) is only pseudometric".
- Scope: "rescaled ultralimits of pointed pseudometric spaces".

Evidence. The pullback pseudometric d(a, b) = abs(⌊a⌋ − ⌊b⌋) on ℝ, with a principal 𝒰, gives X_𝒰 ≅ ℤ, not ℝ. That is why the old Check needed the change. Both proofs of 6.2 use only the triangle inequality and Cauchy limits.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.3(b), metric factors | constant tripod cone, s_i = 1/i, nonprincipal 𝒰; x_i on leg 1 at i, y_i on leg 2 at 2i | m_i on leg 2 at i/2, d(x_i, m_i) = 3i/2 = d(x_i, y_i)/2; u_i on leg 2 at i; [u] on leg 2 at 1 = [x] ⊞ [y] by 4.2, Checks | true | restated (b/C01) |
| 6.3(b), non-CAT(0) factor | principal 𝒰 at i₀, X_(i₀) = ℝ² with the sup norm, x = (0, 0), y = (2, 0) | at z = (1, ±1) the inequality needs d(z, m)² ≤ 1/2 + 1/2 − 1 = 0, impossible for one m; no box sum, clause vacuous; cone axioms hold | true | none beyond b/C01 |
| 6.3(b), base points | ℝ, a·x = ax, o_i = i | `hc` fails at o_i = i: 0·x = 0 ≠ i | excluded, as the Check says | none |
| 6.3(b), Euclidean | ℝⁿ, any 𝒰 and scales | m_i = (x_i + y_i)/2, u_i = x_i + y_i, [u] = [x] + [y] | true | none |
| 6.2, pseudometric factors | d(a, b) = abs(⌊a⌋ − ⌊b⌋) on ℝ, principal 𝒰; indiscrete ℝ, nonprincipal 𝒰 | d(0, 1/2) = 0, X_𝒰 ≅ ℤ; ρ ≡ 0, X_𝒰 one point, every point a limit | true; Check reworded | b/N02 |
| Summary, inductive means | ℝ, z = (0, 1), w = (1/2, 1/2), n = 1 | G(b) = 1/4; average of d(m_1, b)² = 1/8 = G(b)/2 | true | a/N02 |
| Scope, comparison with `TauCeti.RankDegree` | rank-two example of 10.3 | jumps ∓2 = 2 × slopes ∓1 for dim | one example only | a/C01 |
| 9.2(a) route, D(⊥) = 0 | 1_⊥ = const_0 | ⟨const_0, x⟩ + ⟨const_0, x′⟩ = 0 + 0 | true | base 3.2 listed |
| 8.1(f) | x = const_0, y = const_δ | shift_δ(const_0) = const_δ ≥ y, d = δ·val(⊤)^(1/2) | true | base 3.2 listed |
| 7.2(b) with 4.2 | 1_(ℓ₁), 1_(ℓ₂) in K² | ‖const_1‖² = 1 = 1/2 + 1/2 + 2·0 | true | 4.2 listed |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.3 | CATZeroSpaces 1.1, 2.1 | yes (main) | yes | unchanged; used in (a) only, (b) needs neither |
| 7.2 | base 3.3, 4.4, 5.1, 5.3, 6.2, 6.4 | yes (open head) | yes | unchanged citations |
| 8.1 | base 3.2 | yes (open head) | yes | shift_c(x) has value x_(a−c); shift_c(const_e) = const_(c+e) in its Checks |
| 9.2 | base 3.2 | yes (open head) | yes | 1_S an L² filtration; 1_⊥ = const_0 in its Checks |
| 9.2, 9.3 | base 7.2 (Checks only) | yes (open head) | yes | 7.2(a): x ∗ const_c = shift_c(x) |
| contracts | base 4.2 for 8.2 | yes (open head) | yes | unique ν with ν(Q(a, b)) = val(x_a ⊓ y_b); μ_x |

The base was read at its open head (checkout of the pull request that adds ContinuousRankLatticesAndFiltrations). CATZeroSpaces is on main.

## Checks run

- **Elaboration.** I ran `lake env lean` on `packages/ContinuousRankLatticesAndFiltrationsPartII/Suggested.lean` from the content checkout. Exit 0. There were 19 warnings "declaration uses `sorry`", one per theorem, and no error. The imported `TauCeti.Topology.MetricSpace.CATZero` object file was present.
- **Binders.** I appended `#check @name` for all 42 declarations to a scratch copy and elaborated it once: exit 0, no error. Only `exists_isConeStructure_separationQuotient` changed. Its elaborated binders are now `[∀ i, MetricSpace (X i)]`, `o`, `s`, `smul`, `hc`, the pseudometric instance on `AdmissibleFamily 𝒰 o s` and `hd`. They match the restated README 6.3(b). The other 41 declarations are textually unchanged.
- **Dependency check** (the brief's command):

      depcheck: 39 roadmaps, 146 edges, 0 problem(s)

  There is no UPWARD, CYCLE or moved line.
- **Full gate** on a scratch git copy of README.md, Suggested.lean and metadata.toml: `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
- **Citations.** `roadmaps resolve` on the edited README found no cross-roadmap citation and no Lean name found nowhere.

## For the maintainer

- `exists_isConeStructure_separationQuotient` lost two instance arguments. No roadmap on main, no open pull request and no board package cites it (`roadmaps grep`, plus a grep of the board packages). The generalisation only removes hypotheses, so the scope's use of 6.3 for X_i = 𝔉(L_i) is unaffected.
- No section number, heading, anchor or id changed. No supplier was added, and the suppliers are still CATZeroSpaces (main), LengthSpacesAndPointedLimitsDictionary and ContinuousRankLatticesAndFiltrations (both earlier in the merge order).
- Ownership. No new object was introduced: the changes restate 6.3(b) at a wider generality and adjust needs lines and contracts. So no new ownership question arises. The overlap report lists no open pull request that changes this roadmap.
- The reviews' "For the human reviewers" sections (scope, licence) were read and, as the brief says, changed nothing.
