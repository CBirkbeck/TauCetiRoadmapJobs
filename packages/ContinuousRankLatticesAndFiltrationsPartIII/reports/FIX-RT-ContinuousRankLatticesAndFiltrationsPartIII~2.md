# FIX-RT-ContinuousRankLatticesAndFiltrationsPartIII~2

Both red-team passes of round 2 (RT-ContinuousRankLatticesAndFiltrationsPartIII~2a and ~2b) accepted the package with no finding. Between them they raised three small corrections and two format notes, and no two of them overlap. I checked each one against the sources, the supplier at its open head and the pins. All five are applied and none is disputed. Each still gets its own section below.

## RT-ContinuousRankLatticesAndFiltrationsPartIII~2a/C01 (small correction) — applied

Downstream consumers. Old: "would use 1.1 and 1.2 with p = 2, Layers 2 and 3, and 4.2". New: "would use 1.1 and 1.2 with p = 2 and Layers 2 and 3 for the filtrations, and 4.2 for the underlying lattice, levelwise". One sentence is added: the mean's rank distance need not be complete, and over Lebesgue measure on [0, 1] it is the L¹ distance of square-integrable random variables.

## RT-ContinuousRankLatticesAndFiltrationsPartIII~2a/C02 (small correction) — applied

5.1, remark after the Needs line. Old: "the statement becomes Mathlib's `IsClosed.sInf_mem`". New: "the case s = C is Mathlib's `IsClosed.sInf_mem`".

## RT-ContinuousRankLatticesAndFiltrationsPartIII~2a/N01 (format note) — applied

Scope and ownership, in the list "Stated by ContinuousRankLatticesAndFiltrations and used here". Each of the four bullets now opens with "ContinuousRankLatticesAndFiltrations §1.1" (and likewise §1.2, §1.3 and §1.4) instead of a bare §1.1. The bullets under `### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations` keep the bare sign, since that heading names the roadmap.

## RT-ContinuousRankLatticesAndFiltrationsPartIII~2a/N02 (format note) — applied

Layer 4 heading. Old: "Complete metric lattices". New: "Metric lattices with complete metric". This is the phrase the Conventions fix and the layer guide in the Summary already uses. The id and subject are unchanged. The section comment in `Suggested.lean` changes the same way. No roadmap or package links to the old anchor.

## RT-ContinuousRankLatticesAndFiltrationsPartIII~2b/C01 (small correction) — applied

7.1, route of (c). Old: the set of b with y ≤ b ⊔ w is closed, and by 4.2 and 5.1 the meet of A lies in it. New: A is nonempty and codirected with meet P_e(U), and by the codirected distributive law of ContinuousRankLatticesAndFiltrations §1.3(d), P_e(U) ⊔ w is the meet of the b ⊔ w. Needs of 7.1: "1.1, 2.2, 3.1, 4.1, 4.2, 5.1; ContinuousRankLatticesAndFiltrations §§1.1 and 1.3" → "ContinuousRankLatticesAndFiltrations §§1.1 and 1.3".

The same change is made in every other place that records it. The Layer 7 Dependencies now read "7.1 uses ContinuousRankLatticesAndFiltrations §§1.1 and 1.3". In the Scope bullet for §1.3, "… used in 4.3, 5.3 and 7.1" gains "and its distributive law for codirected families, used in 7.1(c)". In the supplier contracts, part (d) of §1.3 gains "the law b ⊔ ⨅_i a_i = ⨅_i (b ⊔ a_i) for every codirected family (a_i), used in 7.1(c)".

## Evidence

- **~2a/C01.** The witness holds. Over the measure algebra of Lebesgue measure on [0, 1], square-integrable filtrations are square-integrable random variables, and the levelwise join and meet are max and min. So the mean's rank distance is E max(X, Y) − E min(X, Y) = E abs(X − Y). Take X ≥ 0 integrable but not square-integrable. The truncations min(X, n) increase with mean at most E X. Any upper bound Y satisfies Y ≥ X ≥ 0, so E Y² = ∞. The conclusion of 4.2(a) therefore fails, and with it the completeness that 4.2 assumes.
  - LSABC26, Lib/ValuedLattice/RealFiltration/Metric.lean, `exists_tendsto_of_monotone_or_antitone` (that file's extraction, lines 451–489), takes the limit at each level a with `tendsto_atTop_iSup` and `tendsto_atTop_iInf` in L. That is 4.2(b) for L, levelwise. The `CompleteSpace` instance (lines 491–494) then applies `completeSpace_of_monotone_or_antitone`, which is 1.2 at exponent 2.
  - I wrote "need not be complete" and not "is not complete": for L the two-element chain, the filtrations are the reals and the rank distance of the mean is abs(s − t), which is complete.
- **~2a/C02.** At the pin, `IsClosed.sInf_mem` (Mathlib `Topology/Order/Monotone.lean`, line 327, in the section with `[CompleteLinearOrder α] [TopologicalSpace α] [OrderTopology α]`) takes a nonempty closed s and gives sInf s ∈ s. That is 5.1 with s = C only.
- **~2b/C01.** ContinuousRankLatticesAndFiltrations §1.3(d), at the head of its open pull request, says that a continuous rank lattice is a complete lattice in which b ⊔ ⨅_i a_i = ⨅_i (b ⊔ a_i) for every codirected family. A is closed under ⊓: if b and b′ are admissible with radii ε and ε′, then b ⊓ b′ is admissible with radius min(ε, ε′). A contains ⊤, so the family A, indexed by itself, is codirected and nonempty. Parts (a), (b) and (d) of 7.1 use nothing outside 7.1, so the shorter Needs line covers the whole section. The Lean statement `IsContinuousRankLattice.intervalOuterPart_union` takes no metric, and it already matched this route.

## Checks

- **Elaboration.** `lake env lean packages/ContinuousRankLatticesAndFiltrationsPartIII/Suggested.lean`, run from the content checkout, gives 12 warnings "declaration uses `sorry`" (the 12 theorems) and no error. No `TauCeti.*` module needed building.
- **Signatures.** I put `#check @name` for all 20 declarations in one scratch copy of the file and elaborated it once, with no error. I compared every elaborated type with its README statement. None changed (the only Lean edit is a section comment), and every binder is in the declaration's own signature, since the file has no `variable` line.
- **Dependency check:** `depcheck: 52 roadmaps, 179 edges, 0 problem(s)` (no UPWARD and no CYCLE line).
- **Sections check:** `sections: 0 finding(s) against ed046c344801 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Full gate on a scratch copy of the folder:** `gate ContinuousRankLatticesAndFiltrationsPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL`. The `git=1` comes only from the copy not being a git repository. That copy skipped its own section check; the separate sections check above covers it.
- **Resolver** (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean name found nowhere.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | ContinuousRankLatticesAndFiltrations §1.1 | yes, at its open head | yes: continuous rank lattices, conditions (i)–(iv) and val(⊥) = 0 | needs line unchanged for this item |
| 7.1 | ContinuousRankLatticesAndFiltrations §1.3 | yes | yes: part (d), the complete lattice and b ⊔ ⨅_i a_i = ⨅_i (b ⊔ a_i) for every codirected family | now the whole route of (c) |
| Layer 7 Dependencies | ContinuousRankLatticesAndFiltrations §§1.1 and 1.3 | yes | yes: as for 7.1 | |
| Scope | ContinuousRankLatticesAndFiltrations §§1.1, 1.2, 1.3 and 1.4 | yes | yes: each bullet's content unchanged apart from the codirected law added to §1.3 | name added to each bullet |
| Downstream consumers | LSABC26, RealFiltration/Basic.lean and RealFiltration/Metric.lean | yes, a source | yes: the mean as a positive valuation; the exponent-2 sorting instance; levelwise monotone convergence in L | a source, not a supplier |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.1(c) via ContinuousRankLatticesAndFiltrations §1.3(d) | finite L; Lebesgue example with U = [0, 1/2], w = [[1/2, 1]], y = ⊤; three lines (a family that is not codirected) | finite L: A is finite and codirected, so its meet is its least element and the law is immediate; Lebesgue: every admissible b contains [0, 1/2], so ⊤ ≤ b ⊔ w, and P_e(U) ⊔ w = [[0, 1/2]] ⊔ [[1/2, 1]] = ⊤; lines: ℓ₃ ⊔ (ℓ₁ ⊓ ℓ₂) = ℓ₃ but (ℓ₃ ⊔ ℓ₁) ⊓ (ℓ₃ ⊔ ℓ₂) = K², so the law needs codirectedness, and A has it | sound | route replaced |
| 7.1(d) after the change | V = ∅; U = V; finite L | P(U) ⊔ ⊥ = P(U); P(U) ⊔ P(U) = P(U); join of germs over U ∪ V = join over U ⊔ join over V | unchanged and true | none |
| A codirected | b, b′ admissible with radii ε, ε′ | b ⊓ b′ admissible with radius min(ε, ε′); ⊤ ∈ A | holds | none |
| Downstream: 4.2 on filtrations | X ≥ 0, E X < ∞, E X² = ∞; L the two-element chain | truncations have mean at most E X, and every upper bound Y has E Y² ≥ E X² = ∞; chain case: rd = abs(s − t) on ℝ, which is complete | 4.2 fails for the filtrations in general, so "need not" is right | reworded |
| Downstream: 4.2 levelwise in L | LSABC26 RealFiltration/Metric.lean, monotone convergence | each level's limit is a directed join in L, which is 4.2(b) | consistent | reworded |
| 5.1 remark | s = C nonempty closed in [0, 1]; s = (1/3, 1/2) inside C = [0, 1] | `IsClosed.sInf_mem` gives sInf C ∈ C; for the smaller s it says nothing directly, while 5.1 gives 1/3 ∈ C | "the case s = C" is exact | reworded |
| Layer 4 title | 4.1, 4.2, 4.3 hypotheses | 4.1 and 4.2: metric lattice with complete metric, no ⊥ or ⊤; 4.3: continuous rank lattice, which is one by 4.1 | the new title covers all three | renamed |

## For the maintainer

- No Lean name changed, and no name that other roadmaps cite changed. The heading of Layer 4 changed its words but not its id or subject. No roadmap or package links to its anchor.
- No supplier addition and no gap: `additions.json` stays `{"additions": []}`, and `plan.json`, `sources.toml` and `metadata.toml` are unchanged. The layer title in `design/plan.json` is the design's and was not edited. No source was fetched and no text is requested.
- Ownership: the repairs add no new construction. The 7.1 route now cites ContinuousRankLatticesAndFiltrations §1.3(d), which owns the codirected distributive law; this roadmap states no second copy of it. Both passes searched ownership by object, on main and at the open heads, and that search stands.
- Both passes' notes for the human reviewers (the scope rests on LSABC26; the licence of two definition bodies) are for the humans, and no change was made for them.
