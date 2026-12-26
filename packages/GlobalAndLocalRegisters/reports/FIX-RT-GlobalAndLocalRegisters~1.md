# FIX-RT-GlobalAndLocalRegisters~1

Repair of red-team round 1 (passes a and b) of `packages/GlobalAndLocalRegisters`. Files changed: `README.md`, `Suggested.lean`, `sources.toml`, `additions/dwp-cardinality-embeddings-fixed-fields.md`. Unchanged: `metadata.toml`, `additions.json`, `design/plan.json`.

## RT-GlobalAndLocalRegisters~1a/F01 (P2) — applied

Old (2.6, Check "1/M is tiny"): "with only Γ > 1, 1/M could be a positive standard real". New: 1/M is infinitesimal at every input (M ≥ J, and J is infinite). What 1 ≺_v(G) Γ adds is tininess at G: without it G could be the scale of M, where 1/M is not tiny, and (b) gives only ω.eval f < f(w) + 1/M.

Verification. The finding holds. SimultaneousFeasibilityOfPrices §1.5(a) at its open head asks 10^6 ≤ J ≤ l, l^32 ≤ L, L^32 ≤ G and G^64 ≤ M, and §1.5(b) draws l ≤ L ≤ G ≤ M. Transferred, these give M ≥ Γ ≥ L ≥ l ≥ J. By 2.5(a), 1 ≺ J, so J > 2^n for every standard n and 1/M ≤ 1/J < 1/n: 1/M is never a positive standard real.

Without the field, G = of(M) is a scale whenever M is below the horizon (HyperfiniteLengthCategoriesPartII §1.2(b), v(of(x)) equivalent to x). There M is moderate, and so is L ≤ M, so the other fields of an input still hold. Then 1/M ≥ v(G)^(−k) for some standard k, and 1/M fails tininess at k + 1. The route of 2.6(b) yields exactly ω.eval f − f(w) < 1/M.

Pattern. A search for other size claims of this kind ("standard real", "could be", the Conventions witness "The discount is not tiny", the Check "The discount" of 2.5) found no second occurrence; those texts already say infinitesimal and not tiny. The Check now names SimultaneousFeasibilityOfPrices §1.5, which 2.6's Needs line lacked. It is added there as "(for the second Check only)", with a matching clause in the Dependencies paragraph of Layer 2 and in the §1.5 entry of the supplier contracts.

## RT-GlobalAndLocalRegisters~1b/F01 (P2) — applied

Old (3.8, Check "subtotal, computed"): "a register a". New: "a register a with at least one slot, so that its signal group Sig(a) is nonzero". Added as a negative control: at a register without slots, such as the empty register, Sig(a) = 0 and the two rules cannot be told apart.

Verification. The finding holds. SimultaneousFeasibilityOfPrices §1.1(a) gives coord : Sig(α) ≅ (slots → ℤ/m) with m > 1. The empty register (3.7, the transfer of the empty shape) has Sig = 0, so id = 0 there. The wrong rule's codiag = subtotal_∅ = 0 then satisfies codiag∘single_0 = id.

The instance with one slot and m = 2 has Sig = ℤ/2. For x = 1, codiag∘single_0(1) = 1 ≠ 0, so the contradiction stands.

Pattern. The next Check, "Why the arities are small", wrote "a nonzero register a", which the README does not define. It now reads "a register a with Sig(a) ≠ 0", for the same reason: at Sig(a) = 0, eval_0∘diag = id holds. The Checks of 4.11 (⊤ ≠ ⊥) and 5.13 (zones of the empty register) already handle their degenerate cases. The Check "Single and evaluation" asserts no contradiction and is true at every register.

## RT-GlobalAndLocalRegisters~1a/C01 (small correction) — applied

Old (Dependencies of Layer 1): "its clauses (d) and (e) need Mathlib only". New: "its clause (d) needs Mathlib only, and its clause (e) needs Mathlib and the alphabets". (e) is #Alphabet_n = ℶ_n, and the alphabets are HyperfiniteLengthCategories §1.1(a), which the same sentence already cites.

## RT-GlobalAndLocalRegisters~1a/C02, RT-GlobalAndLocalRegisters~1b/C02 (small correction) — applied differently

Old (Needs line of 1.1): "DeligneWeightsAndPurity Layer DWP.0 (its section on cardinalities …, fixed fields of automorphism groups)". New: the same item with ", which this roadmap adds" at the end of the parenthesis. The route of (c), the Dependencies paragraph, the Scope section and the supplier contracts keep `DeligneWeightsAndPurity §0.20`.

Why not the id form. The worker's section check applies no supplier additions: it reads DeligneWeightsAndPurity as main has it, where §0.20 does not exist until this package's port writes the unit. A scratch copy with "DeligneWeightsAndPurity §0.20" on line 72 gave a blocking line:

    UNRESOLVED: TauCetiRoadmap/GlobalAndLocalRegisters/README.md:72: DeligneWeightsAndPurity §0.20: mentioned in the README, never defined
    sections: 1 finding(s) against f810aee44b56 (…)

The title form passes (0 findings, below) and keeps the edge in the dependency check. The added words "which this roadmap adds" point the reader at the one section the package adds, which the route cites as §0.20 two lines up. The port, which writes the unit, is where the Needs line can take the id.

## RT-GlobalAndLocalRegisters~1a/C03, RT-GlobalAndLocalRegisters~1b/C01 (small correction) — applied

Removed from `Suggested.lean`: `HasLevel.list`, `HasLevel.set`, `hasLevel_padicComplex`, and the import only the last one needed. README 1.1(b) and 1.1(c) keep the statements: 1.1(b) now names `HasLevel.sigma` and `HasLevel.arrow` only, 1.1(c) names no Lean declaration, and the module docstring says the three clauses follow in one step.

Verification. In a scratch file at the pins, each of the three closed in one term or one rewrite (elaborated, exit 0):
- `HasLevel.list` is `(Cardinal.mk_list_le_max α).trans (max_le (Cardinal.aleph0_le_beth _) h)`.
- `HasLevel.set` is `rw [HasLevel, Cardinal.mk_set, Nat.cast_add_one, Cardinal.beth_add_one]` followed by `Cardinal.power_le_power_left two_ne_zero h`.
- `hasLevel_padicComplex` is `(TauCeti.mk_le_continuum_of_secondCountableTopology _).trans (Cardinal.beth_one ▸ Cardinal.beth_le_beth.2 _)`, using the instance `PadicComplex.separableSpace`.

`exact?` does not close `HasLevel.sigma` or `HasLevel.arrow` (they need universe lifts), so both stay, as both reviews say.

## RT-GlobalAndLocalRegisters~1a/C04 (small correction) — applied

Old (4.12(b)): "legal wires a, b and arrows f over P". New: "legal wires a, b and legal arrows f over P". OAI26lib, EllipticRank/Low/Compiler.lean, field `imageKer` of `Compiler`, takes `Legal f` beside `Legal a` and `Legal b`. The filed §12(b) has the same words, and legality of f is one of its readings, so this is the precise form of the filed clause, not a departure. The other clauses of (b) were compared with the same file: `prod`, `window` and `pi` ask only what 4.12(b) states.

## RT-GlobalAndLocalRegisters~1a/C05, RT-GlobalAndLocalRegisters~1b/C03 (small correction) — applied

Added to the route of (v) in `additions/dwp-cardinality-embeddings-fixed-fields.md`: applied to the completion of a first-countable Hausdorff uniform additive group, in which the image of a dense subset of the group is dense, (v) gives the bound of PerfectoidSpaces §P6.2 (completion cardinality). That section on main states `completion_cardinality_bound` under these hypotheses: `IsUniformAddGroup`, `T2Space`, `FirstCountableTopology`, a dense subset of cardinality ≤ λ.

A package writes the unit only, so no line in DeligneWeightsAndPurity's own lists is written. The sentence is a comparison, not a need: the unit's Needs line is unchanged, and PerfectoidSpaces does not cite DeligneWeightsAndPurity, so no edge either way.

## RT-GlobalAndLocalRegisters~1a/C06 (small correction) — applied

Changed in clause (vi) of the unit. Old: "… if and only if the transcendence degree … equals that of M … This holds, both degrees being κ, when …". New: the equivalence is marked as cited from Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` and Mathlib `AlgEquiv.lift_trdeg_eq`. Then: "Prove that the two degrees are equal, both being κ, when #L = #M = κ > max(#K, ℵ₀), so that such a g exists then." The route already named both declarations, and no statement changes.

## RT-GlobalAndLocalRegisters~1b/C04 (small correction) — applied

Added HyperfiniteLengthCategoriesPartIII 2.6 to the Needs line of 4.12 and to its Dependencies sentence, and 4.12 to the contract entry for §§2.6, 2.7 and 3.9. The board design's §2.6(a) defines U ≤ V for zones and (e) sets dim U = len U, which the (window) clause uses; §2.4 has only len and inclusion at ⊤.

## RT-GlobalAndLocalRegisters~1a/N01, RT-GlobalAndLocalRegisters~1b/N01 (format note) — applied

Each section whose Checks use a section missing from its Needs line now lists it with "(for the … Check only)", and its Dependencies paragraph says the same:
- 1.3: SimultaneousFeasibilityOfPrices §1.3 (first Check).
- 2.6: SimultaneousFeasibilityOfPrices §1.5 (second Check, from F01).
- 4.11: HyperfiniteLengthCategories 4.13 and HyperfiniteLengthCategoriesPartIII 2.6 (third Check).
- 4.12: HyperfiniteLengthCategoriesPartV 1.4 (first Check).
- 5.13: RestrictionSpacesOfStations 5.19 (third Check).
- 5.14: §2.6 and SimultaneousFeasibilityOfPrices §§1.3 and 1.7 (first Check), and RestrictionSpacesOfStations 5.18 (third Check).
- 5.15: SimultaneousFeasibilityOfPrices §1.1 (second Check). Neither review listed this one; a scan of every Check found it (masses ≥ 0).

Contract entries were extended for HyperfiniteLengthCategoriesPartV §1.4 and SimultaneousFeasibilityOfPrices §§1.1 and 1.5; the others already marked their Check-only use.

Every new edge points backwards (own §2.6 before 5.14) or to an earlier supplier. Dependency check: 699 edges, 0 problems. Section check: 0 findings.

## RT-GlobalAndLocalRegisters~1a/N02 (format note) — applied

Old (References, Tag 030M): "for a normal extension, the fixed field of the automorphism group is purely inseparable". New: "a normal algebraic extension is Galois over a purely inseparable subextension, which its proof takes to be the fixed field of the automorphism group". This matches the lemma: Stacks line 1758 states it, and line 1763 sets E_insep = E^Aut(E/F) in the proof. The same wording in the locator of `sources.toml` was corrected too.

## RT-GlobalAndLocalRegisters~1b/N02 (format note) — applied

Old (1.2, first Check): "a probe read is qualified for book exactly when …". New: "a probe read is admitted for book exactly when …". In 1.2(a), reads are admitted and tests qualified.

## Checks

- **Elaboration**, `lake env lean packages/GlobalAndLocalRegisters/Suggested.lean` from the content checkout: exit 0. The only messages are two `declaration uses 'sorry'` warnings, for `HasLevel.sigma` (line 64) and `HasLevel.arrow` (line 70). The imports are `Mathlib.SetTheory.Cardinal.Aleph` only.
- **Signatures**, with a scratch copy plus `#check @HasLevel`, `#check @HasLevel.sigma` and `#check @HasLevel.arrow`, elaborated once:
  - `HasLevel : Type u_1 → ℕ → Prop`;
  - `HasLevel.sigma : ∀ {α : Type u_1} {β : α → Type u_2} {n : ℕ}, HasLevel α n → (∀ a, HasLevel (β a) n) → HasLevel ((a : α) × β a) n`;
  - `HasLevel.arrow : ∀ {α : Type u_1} {β : Type u_2} {n : ℕ}, HasLevel α n → HasLevel β n → HasLevel (α → β) (n + 1)`.

  These are identical to the recorded signatures (namespace aside) and to README 1.1(b). The file has no section variables, and no binder is lost.
- **Dependency check** (`gate --depcheck … --movable`):

      depcheck: 140 roadmaps, 699 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- **Section check** (`gate --sections`):

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f)
      sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Full gate on a scratch copy** (README, Suggested.lean, metadata.toml): every counter 0 except `git=1`. That one is a scratch-directory artefact: the copy is not a git repository.
- **Worker checks, run locally**: `depgraph.sign_problems` gives 0 and `additions.package_problems` gives 0.

### Supplier citations of the changed sections

"main" is the roadmap repository's main. "open head" is the head of the open pull request that adds the roadmap. "board design" is the accepted design on the board. RestrictionSpacesOfStations was read in its accepted package at its board pull request's head, where 2.8, 5.17, 5.18 and 5.19 carry the same ids and clauses as in its design. Rows for citations that did not change repeat the reviews' verdicts, which I checked for the sections listed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 1.1 | board design | yes | Alphabet_0 = ℕ, Alphabet_(n+1) the subsets; (e) uses it, C01 |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | open head | yes | A_inf = W(ℂ_p) ⊆ (ℤ → ℂ_p), ghost components |
| 1.1 | DeligneWeightsAndPurity §0.5 | main | yes | clause (iii), on which §0.20 rests |
| 1.1 | DeligneWeightsAndPurity Layer DWP.0 (the added §0.20) | the unit of this package; id 0.20 after `### 0.19.` on main | yes, clause (v) | title form kept on the Needs line (C02) |
| 1.2 | PressureLawsAndTaggedPackets §1.6 | open head | yes | reads, tests, determination, ≤ |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes | clause (o) |
| 1.2 | SimultaneousFeasibilityOfPrices §§1.1 and 1.3 | open head | yes | contexts, tables without laws (§1.1(d), the Check); reindexing and Invariant |
| 1.3 | SimultaneousFeasibilityOfPrices §§1.2, 1.5, 1.6 and 1.7 | open head | yes | offer; scale; palettes; Blanket, Cap, joints, tickets, Holds |
| 1.3 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | oracle tickets, worlds, readers |
| 1.3 | SimultaneousFeasibilityOfPrices §1.3 | open head | yes | §1.3(c) LocalCore: p(c, v, 0, 0) = 0, the first Check |
| 2.6 | SimultaneousFeasibilityOfPrices §1.7 | open head | yes | Holds at menu(∅) is Prices at ∅ |
| 2.6 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≤ₐ a preorder compatible with sums |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | tiny and moderate (d); the scale of(x) of an x below the horizon (b), in the second Check |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | parameter triples, singletons fit |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | observers with a fullness |
| 2.6 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | constants, linearity, bounded readers, monotonicity |
| 2.6 | SimultaneousFeasibilityOfPrices §1.5 | open head | yes | (a) J ≤ l, l^32 ≤ L, L^32 ≤ G, G^64 ≤ M; (b) l ≤ L ≤ G ≤ M; the second Check (F01) |
| 3.8 | HyperfiniteLengthCategories 2.5 | board design | yes | transfer |
| 3.8 | HyperfiniteLengthCategories 3.6 | board design | yes | Dyn and box (d) |
| 3.8 | HyperfiniteLengthCategories 4.9 | board design | yes | law of a subtype (c) |
| 3.8 | HyperfiniteLengthCategories 4.10 | board design | yes | internal types all-legal (a) |
| 3.8 | HyperfiniteLengthCategories 4.11 | board design | yes | ★ preserves plots (a) |
| 3.8 | HyperfiniteLengthCategories 4.12 | board design | yes | packs of plots (b), sections (c) |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small implies testable (d) |
| 3.8 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | yes | knobs, coherence (b), signatures (c) |
| 4.11 | HyperfiniteLengthCategories 3.8 | board design | yes | testable |
| 4.11 | HyperfiniteLengthCategories 4.11 | board design | yes | closure rules |
| 4.11 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types (d), lifts (b) |
| 4.11 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | length categories |
| 4.11 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | Sub V, dim (b), (c) |
| 4.11 | HyperfiniteLengthCategoriesPartIII 4.16 | board design | yes | joins (d) |
| 4.11 | HyperfiniteLengthCategories 4.13 | board design | yes | (c) overspill for legal predicates on ℕˢ; Check "Overspill fails without legality"; the third Check |
| 4.11 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | (e) dim U = len U, dim legal; the third Check |
| 4.12 | HyperfiniteLengthCategories 3.6 | board design | yes | internal maps and predicates, box |
| 4.12 | HyperfiniteLengthCategories 3.8 | board design | yes | probes of level 3 (b) |
| 4.12 | HyperfiniteLengthCategories 4.9 | board design | yes | legal families |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, =ₐ |
| 4.12 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, moderate |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res, val |
| 4.12 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types |
| 4.12 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | image, ker, ×, ⊥, axiom (L) |
| 4.12 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | (a) U ≤ V, (e) dim U = len U, for (window); b/C04 |
| 4.12 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | product zones (a) |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.1 | board design | yes | internal readers |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.2 | board design | yes | near ω (b) |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.3 | board design | yes | master oracle (d) |
| 4.12 | HyperfiniteLengthCategoriesPartV 3.11 | board design | yes | boxed families (b) |
| 4.12 | RestrictionSpacesOfStations 2.8 | board package | yes | rolling actions with push and pull |
| 4.12 | HyperfiniteLengthCategoriesPartV 1.4 | board design | yes | (b) ω.eval(constant x) = x; the first Check |
| 5.13 | RestrictionSpacesOfStations 5.17 | board package | yes | gauges with δ, lip, ht |
| 5.13 | SimultaneousFeasibilityOfPrices §1.6 | open head | yes | coupons, accept, nonempty rolls |
| 5.13 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | res, val |
| 5.13 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | residue sums (b), res(abs card) > 0 (d) |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | lattice of zones, dim |
| 5.13 | HyperfiniteLengthCategoriesPartIII 2.7 | board design | yes | dim U = 0 iff U = ⊥ (b) |
| 5.13 | HyperfiniteLengthCategoriesPartV 1.3 | board design | yes | master oracle |
| 5.13 | RestrictionSpacesOfStations 5.19 | board package | yes | (a) ht(0) = 0; the third Check |
| 5.14 | RestrictionSpacesOfStations 2.8 | board package | yes | pull, ρ_t = id for t ≤ 0 |
| 5.14 | RestrictionSpacesOfStations 5.17 | board package | yes | red_p |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | ker, × of zones |
| 5.14 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | ≤, ⊓, ⊔ |
| 5.14 | SimultaneousFeasibilityOfPrices §§1.3 and 1.7 | open head | yes | §1.3(c) LocalCore zero law; §1.7(c) Prices at a menu; the first Check |
| 5.14 | RestrictionSpacesOfStations 5.18 | board package | yes | (c) red_p(U × V) = red_p U × red_p V; the third Check |
| 5.15 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | order of scales (c), moderate (d) |
| 5.15 | HyperfiniteLengthCategoriesPartII 2.7 | board design | yes | small types |
| 5.15 | HyperfiniteLengthCategoriesPartII 4.12 | board design | yes | small at G gives small at G′ ≥ G |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | yes | zones, image, ker |
| 5.15 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | yes | ⊔, ⊓, ⊥ |
| 5.15 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | yes | product zones |
| 5.15 | SimultaneousFeasibilityOfPrices §1.1 | open head | yes | (a) masses ≥ 0; the second Check |
| §0.20 (addition) | DeligneWeightsAndPurity 0.5 | main | yes | (ii) is the countable-field, M = ℂ, κ = 𝔠 case of (vi); (iii) gives #ℚ̄_p = 𝔠 |

### Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.6 Check "1/M is tiny" (new text) | an input; the same data with G = of(M); J = 10^6 standard (outside an input) | at an input J > 2^n for every standard n, so 1/M ≤ 1/J < 1/n; Γ > v(G)^n gives 1/M < v(G)^(−n). At G = of(M), M ≤ v(G)^k, so 1/M ≥ v(G)^(−k) > v(G)^(−k−1): not tiny, still ≤ 1/J. Route of (b): ω.eval f − f(w) < 1/M | true; the old "standard real" was false | F01 |
| 3.8 Check "subtotal, computed" | one slot, m = 2; the empty register; I = [2], p = {0} | Sig = ℤ/2; subtotal_p(x_0, x_1) = x_0, codiag = x_0 + x_1. The wrong rule gives codiag = 0, but codiag∘single_0(1) = 1 ≠ 0. For the empty register Sig = 0, Hom(·, Sig) = 0, so the rules agree | true with the hypothesis; negative control added | F01 |
| 3.8 Check "Why the arities are small" | Sig(a) = ℤ/2; Sig(a) = 0; I = ℕˢ | many = empty register, eval_0 = 0. On ℤ/2, eval_0∘diag(1) = 0 ≠ 1; on 0, 0 = id | true with Sig(a) ≠ 0 | pattern |
| 4.12(b) (image, kernel), legal f | f = id (legal); f = 0; the library field | image(U, id) = U, fast at d + 4 from Fast(d, U) by (mono); ker(U, 0) = U, image(U, 0) = ⊥; `imageKer` takes `Legal f` | consistent; matches the library | C04 |
| 1.1(b)–(c) after the Lean deletions | List(Fin 1), n = 0; Set ℕ, n = 0; ℂ_2, n = 1 and n = 0 | ℵ₀ ≤ ℶ_0; 2^ℵ₀ = ℶ_1; 𝔠 ≤ ℶ_1 = 𝔠; at n = 0, 𝔠 > ℵ₀, excluded by "every level ≥ 1". Scratch proofs elaborate | true; one-step, so README only | C03 |
| HasLevel.sigma, HasLevel.arrow (kept) | α empty; ℕ, n = 0; ℝ, n = 1 | 0 ≤ ℶ_n; ℵ₀·ℵ₀ = ℵ₀; 𝔠·𝔠 = 𝔠 and 𝔠^𝔠 = 2^𝔠 = ℶ_2; `exact?` fails on both | true; not one-step | none |
| Layer 1 Dependencies, (e) | n = 0, 1 | #Alphabet_0 = ℵ₀ = ℶ_0; #Alphabet_1 = 2^ℵ₀ = ℶ_1, both computed on the alphabets | the alphabets are needed | C01 |
| 1.2 first Check, "admitted" | the book false everywhere; a probe read r with label ℓ | r admitted iff false; {r} qualified iff r admitted; exact reads always admitted | true | b/N02 |
| §0.20(vi), equivalence marked as cited | ℚ ⊂ ℚ̄ and ℚ ⊂ closure of ℚ(x); ℚ ⊂ ℂ twice; K = ℚ, κ = 𝔠 | degrees 0 ≠ 1, no g; 𝔠 = 𝔠, g exists; κ = 𝔠 > max(ℵ₀, ℵ₀) gives #s = 𝔠 on both sides | true | C06 |
| §0.20(v), comparison with PerfectoidSpaces §P6.2 | G = ℚ with the p-adic uniformity, A = ℚ, λ = ℵ₀; a non-Hausdorff G | completion ℚ_p, #ℚ_p ≤ ℵ₀^ℵ₀ = 𝔠 (equal by Tau Ceti `TauCeti.Padic.cardinalMk_eq_continuum`); P6.2 assumes `T2Space`, as (v) assumes Hausdorff | the comparison is exact | C05 |
| Tag 030M description | ℚ(√2)/ℚ; 𝔽_p(t^(1/p))/𝔽_p(t) | Aut = {1, σ}, fixed field ℚ, ℚ ⊂ ℚ purely inseparable, E/ℚ Galois; Aut trivial, fixed field E, F ⊂ E purely inseparable, E/E Galois | matches Lemma 27.3 | a/N02 |
| Check-only needs (N01) | the order of every new edge | 5.14 → 2.6 points backwards; all others go to suppliers earlier in the order; 699 edges, 0 problems, 0 section findings | no cycle | N01 |

## Maintainer notes

- **Lean names deleted:** `TauCetiRoadmap.GlobalAndLocalRegisters.HasLevel.list`, `.HasLevel.set` and `.hasLevel_padicComplex`. `roadmaps grep` finds no match on main or in any open roadmap pull request, and no board package names them.
- **Needs line of 1.1:** it keeps the title form for DeligneWeightsAndPurity §0.20 until the port writes the unit. The section check reads main's DeligneWeightsAndPurity without the package's additions (see C02).
- **Deprecated name:** `Cardinal.beth_succ`, named on 1.1's Needs line and in the contracts, is deprecated at the pinned Mathlib in favour of `Cardinal.beth_add_one`. It still exists, and no review raised it; it is left as it stands.
- **Ownership against open pull requests:** checked with `roadmaps grep` for the deleted names, and with the reviews' ownership scans for the objects. This round changes no owned object.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 (levels of cardinality, with the added clauses (v)–(vii) of DeligneWeightsAndPurity) | 1.1; DeligneWeightsAndPurity §0.20 (the unit) | same (1.1's statements unchanged; only the sentence naming Lean declarations changed); the unit reworded: (vi)'s equivalence marked as cited from Tau Ceti and Mathlib, and a comparison with PerfectoidSpaces §P6.2 added to the route of (v) |
| §2 (admitted reads, qualified tests, narrow codes) | 1.2 | same (a Check's word "qualified" → "admitted") |
| §6 (good worlds and evaluation) | 2.6 | same (a Check corrected, F01; the filed Check "no hypothesis asks for a good world" unchanged) |
| §8 (the register signature) | 3.8 | same (two Checks given the hypothesis Sig(a) ≠ 0, F01) |
| §12 (compilers) | 4.12 | reworded: "legal arrows f" in (b), the reading the filed source `Low/Compiler.lean` (`imageKer`) fixes |

## Beyond the filed text

- The Check-only items on the Needs lines of 1.3, 2.6, 4.11, 4.12, 5.13, 5.14 and 5.15, with their Dependencies sentences and contract notes.
- The negative control at the empty register in 3.8's Check.
- The comparison with PerfectoidSpaces §P6.2 in the unit.
