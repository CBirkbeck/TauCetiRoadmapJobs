# PKG-LocalDifferentsThroughEmbeddingsPartII

Package of the accepted design of LocalDifferentsThroughEmbeddingsPartII: `packages/LocalDifferentsThroughEmbeddingsPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`), `sources.toml`, `additions.json` and one supplier unit `additions/normalised-differents-perfect-residue.md` (RamificationOfCompleteDiscretelyValuedFields §4a.4). `design/plan.json` is unchanged: its one `gaps` entry is realised by that unit, and nothing it plans turned out to be stated already.

## Headline theorems

| Headline | README | Lean | Status |
| --- | --- | --- | --- |
| The class of laws of local differents holds (all thirteen laws) | 1.3, with the class 1.1(a) | `pads : Pads` (structure `Pads`, 13 fields) | stated |
| Contact formula: a uniformiser exists, and the local different is the sum of the costs over the inertia orbit | 1.2(a)–(b) | `localDiff_eq_finsum_cost` | stated |
| idx(K, e) is the ramification index of the prime below e | 1.2(b′)(i) | `idx_eq_ramificationIdx` | stated |
| The local different at v is the sum of the contacts of v with all ring maps K → ℂ_p | 1.2(b′)(i) | `localDiffAt_eq_sum_contact` | stated |
| Sharp extension bound localDiff(L, e) ≤ localDiff(K, e) + log p − log‖r‖_p under stab(L, e) ≤ stab(K, e) | 1.2(e) | `localDiff_le_add_log_sub_log_norm_relIndex` | stated |
| Sum formula −log‖disc K‖_p = Σ_v localDiffAt(v) | 1.2(g) | `neg_log_norm_discr_eq_sum_localDiffAt` | stated |
| Last break | 1.2(h) | `exists_lastBreak` | stated |

Every headline is statable at the pins. Definitions added only to state them, each with a real body on Mathlib/Tau Ceti carriers: the instance `numberField` (a finite-dimensional `IntermediateField ℚ ℂ` is a number field), `ur`, `inertia`, `stab`, `idx`, `contact`, `localDiffAt` (v_𝔭(𝔇_K)/e_𝔭·log p at Tau Ceti's `RingHom.padicPrime`), `localDiff`, and the Prop-valued structure `Pads`. R_K, Unram and diffLog are written out from `NumberField.rootDiscr` and `NumberField.discr` (PressureLawsAndTaggedPacketsPartIII's file declares `Unram`/`diffLog` of its own; no name of another roadmap is reused). The consequences 1.1(c), the fibres, averages and representatives of 1.2 and the supplier unit §4a.4 stay README targets.

## What the README could not support

Nothing. The README's local different is d(K_v)·log p (LocalDifferentsThroughEmbeddings §2.4(a)); the completion of a number field inside ℂ_p is not a pinned carrier, so the Lean file defines it by the identity of that roadmap's §2.4 Remark, (v_𝔭(𝔇_K)/e_𝔭)·log p, as the accepted design said. The module docstring and the "Formal statements" bullet say so.

## Notions moved down from later roadmaps

None.

## Duplication sweep (by object)

Searched (`roadmaps grep`, main and the open heads; pinned Mathlib and Tau Ceti sources): the local different at a pad and the inertia orbit (`localDiff`, "local different": no roadmap other than the family's base); the normalized different and its behaviour in composita ("normali[sz]ed different", "different … compositum|subadditiv": only RamificationOfCompleteDiscretelyValuedFields §4a.3 for unramified base change, PadicPeriodRings §0.3 consuming it, and LocalFieldsRamificationPartII; none states subadditivity, the last break or nested displacements); Tau Ceti's `localRootDiscrExp*`, `differentExponent*` and `rootDiscr*` declarations (full list grepped: no compositum bound for normalized differents, no general compositum bound for root discriminants, only the coprime Galois equality `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`). Already cited, not owned (as in the design): `TauCeti.NumberField.rootDiscr_le_of_extension`, `RingEquiv.rootDiscr_eq`, `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField`, the Tau Ceti normalized different API.

Removals at this stage: none (the design's Scope already defers the library statements).

Ownership against open pull requests: checked through `roadmaps grep` and `roadmaps show` (the open heads of PressureLawsAndTaggedPackets #7656, PressureLawsAndTaggedPacketsPartIII #8415, PadicPeriodRings #7907 and #8327, which keep §§0.5 and 1.1). Overlaps report: no open pull request changes this roadmap or drops a cited id.

## Review notes applied (REV-DESIGN~2)

- C01 (symbol `d` in the planned section): applied. The unit writes `d(F′/F)` for the different exponent, as RamificationOfCompleteDiscretelyValuedFields does, and `ν(F′/F) = d(F′/F)/e(F′/K)` for the normalized different; this README's Conventions bullet "Normalized differents over a base" says that this roadmap's d is that ν, with the witness δ = 8, d = 2 on ℚ_2(ζ_8)/ℚ_2. A new Check of the unit separates the normalization by e(F′/K) from that by e(F′/F) (2 = 1/2 + 3/2 against 5/2).
- C02 (clause (ii) and the ramification index): applied. (ii) now states that F·E is unramified over F for every finite unramified E/K, so e(F·E/K) = e(F/K) and ν(F·E/K) = ν(F/K); the routes of 1.2(a), 1.2(c) and 1.3 cite (A2)(ii) for it.
- N01 (needs lines naming all of Layer 4a): applied differently. 1.2's needs line now cites `RamificationOfCompleteDiscretelyValuedFields §3a.1`, `RamificationOfCompleteDiscretelyValuedFields §4a.3` and the added unit as "RamificationOfCompleteDiscretelyValuedFields Layer 4a (its section on normalized differents of finite separable extensions, which this roadmap adds at the end of that layer)"; 1.3's needs line cites only that unit. The exact id §4a.4 stands in the Dependencies, the Conventions, Scope and the contracts. Evidence: a scratch copy with `RamificationOfCompleteDiscretelyValuedFields §4a.4` on 1.3's needs line gave `UNRESOLVED: …README.md:220: RamificationOfCompleteDiscretelyValuedFields §4a.4: not in the README` (the section overlay applies no addition).
- Question (the base's numbering): the base's accepted design (board) keeps the ids 1.1–1.2, 2.3–2.4, 3.5–3.9, 4.10–4.12, so the table and the citations stand. One citation followed the base: the count (A1) of embeddings above a prime is the base's §3.5(e) (through its addition to GlobalFields), not its §3.6; the routes of 1.2(f)–(g), the Dependencies and the contracts now cite §3.5(e).

## Other corrections and changes against the design

- LocalDifferentsThroughEmbeddings (accepted board design, in the merge order, no content pull request) is off the needs lines, named there without ids ("the sections of LocalDifferentsThroughEmbeddings that the Dependencies of this layer list for this section"), and signed section by section in the layer's Dependencies; a Conventions sentence says where. Evidence: signing `LocalDifferentsThroughEmbeddings §§1.1 and 1.2` on 1.1's needs line gave `UNRESOLVED: …:98: LocalDifferentsThroughEmbeddings §1.1: no roadmap has that name` (and §1.2). `depgraph.supplier_edges` keeps the edge (lines 40, 98, 183, 220, 235, 274).
- The unit no longer cites the manuscript OAI26TSF: the subgroup formula and its corollaries are classical (Serre, III §4 with IV §1, Propositions 2 and 4), the supplier's References has no entry for OAI26TSF, and the comparison stays in this README's "Relation to the manuscript", which gained one line on (A2)(iv). Serre's locator is written "IV §1, Propositions 2 and 4", as the supplier gives it.
- A Conventions sentence naming GlobalFields made a false supplier edge (supplier_edges, line 40); reworded.
- New Checks: 1.2 "A contact is a supremum over all of O_K" (ℚ(i) at 3: the supremum 1 at x = i gives 0; the single element 3i would give log 3); 1.3 "Law 12 asks its hypothesis at every prime of S" (c(3) = −1 makes the hypothesis false, so the false conclusion (log 4)/2 ≤ log 2 − 1 is not asserted). The 1.2 Notation lists the elementary facts of the plan's API (emb injective, 1 ≤ idx ≤ [K : ℚ], rad^idx = 1/p, stab antitone, cost(1) = 0) as prose bullets.
- The design's full text of §4a.4 under Exact supplier contracts became the unit; the contracts keep a clause-by-clause summary of what is used.

## Supplier addition

- `additions/normalised-differents-perfect-residue.md`: `### 4a.4 Normalized differents of finite separable extensions`, appended after `### 4a.3` and before Layer 4a's `### Examples`, id 4a.4 (the next free id; no sentence or bare sign of the supplier names 4a.4). Form of the last unit: statement, Serre locator with the supplier's anchor `#source-serre-local-fields`, `*Proof.*`, `*Needs:*` in the supplier's form, `**Checks.**`. No record line, no gap wording.
- No `.lean`: the supplier's `Suggested.lean` states headline theorems only (§4a.3 is unsigned there), and §4a.4 is not a headline of that roadmap.
- `additions.json`: one record (supplier RamificationOfCompleteDiscretelyValuedFields, layer "Layer 4a: the absolute upper filtration over a perfect residue field", id 4a.4, title "Normalized differents of finite separable extensions").
- Worker checks (worker python, `-I`): `additions.package_problems` → `[]`; `apply_package` → problems `[]`; `supplier_addition` on the applied supplier → `[]`. The supplier's References already holds Serre; the Downstream consumers entry naming this roadmap for §4a.4 is not part of the unit and falls to the port.

## Suggested.lean: elaboration

`lake env lean packages/LocalDifferentsThroughEmbeddingsPartII/Suggested.lean` from the content checkout: no error; exactly 7 warnings, each `declaration uses 'sorry'` (lines 171, 182, 191, 200, 209, 217, 227: the seven theorems); no other message. Imports are the four modules `#min_imports` printed (Mathlib.NumberTheory.NumberField.Discriminant.Basic, Mathlib.NumberTheory.Padics.Complex, Mathlib.RingTheory.DedekindDomain.Different, TauCeti.NumberTheory.NumberField.FinitePlace.Padic.Embedding); a bare `import Mathlib` cannot be used with that Tau Ceti module at the pins (the environment already contains `IsNonarchimedean.apply_le_one_of_isIntegral`).

`#check @name` for every declaration, in one scratch file, elaborated once: each type carries its binders explicitly (no section variables are used); the types agree with the README statements (`Pads.mk` lists the thirteen laws with the quantifiers of 1.1(a), law 12 with `S : Finset ℕ`, `(∀ q ∈ S, q.Prime)`, `c : ℕ → ℝ` and an instance binder `[Fact q.Prime]`; the contact formula sums `-Real.log ‖e x − e (↑(Quotient.out a) x)‖` over `inertia p e ⧸ stab p K e`). Nothing changed after the comparison.

## Adversarial pass

Values in units of log 2 unless said; ζ = ζ_8, σ_a(ζ) = ζ^a, v_N normalized by v_N(ζ − 1) = 1.

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `ur` (Lean) | p = 2: ζ_3, i, m = 0 | 2 ∤ 3: ζ_3 generator; i^m = 1 forces 4 ∣ m, so 2 ∣ m: excluded; 2 ∣ 0: m = 0 excluded | ζ_3 ∈ ur, i ∉ generators, as the base's Check | none |
| `stab`, `idx` (Lean) | K = ℚ | fixingSubgroup ⊥ = ⊤, stab = ⊤, index 1, rad = 1/p | holds | none |
| `contact` (Lean) | v = w; ℚ(i) at 2, at 3 | iSup of 0 is 0, −log 0 = 0; sup ‖2b‖ = 1/2 → log 2; at 3 sup = 1 (x = i) → 0, single x = 3i gives log 3 | supremum needed | new Check |
| `localDiffAt` (Lean) | ℚ at p; ℚ(i), ℚ(√2) at 2 | multiplicity 0 → 0; 2/2 → 1; 3/2 → 3/2; variant δ·log p gives 2 and 3 | holds; variant excluded by the log-units witness | none |
| Law 1 | ℚ(i) at 2, at 5 | x = 1 + i: 2^(−1/2), maximal below 1; x = 5: 1/5 | holds | none |
| Law 2 | ℚ_2(ζ_3) (unramified) | inertia fixes ζ_3, acts trivially on 𝔽_4 | holds | none |
| Law 4 | K = ℚ(i), L = ℚ(√−5), p = 2 | √5 ∈ ℚ_2(√−3); δ = 2, e = 2 for both: 1 ≤ 1 | holds, equality, no inclusion | none |
| Law 5 | ℚ(√−3), ℚ(i) at 2 | 0 with √−3 = 2ζ_3 + 1 ∈ ur; 1 with orbit of size 2 | both directions | none |
| Laws 6, 7 | ℚ(i), ℚ(√2) ⊆ ℚ(ζ) | 2 ≤ 1 + 3/2; 2 ≤ 3/2 + 1 + 1; d = 0: [L : ℚ] ≤ 0 false | hold; no junk case | none |
| Law 8 | K = ℚ(i), g = conjugation | e∘g restricted to K has image e(K); `(g : ℂ ≃+* ℂ).trans e` applies g first | holds | none |
| Law 9 | ℚ(ζ); cubic at 23 | 8/4 = 2 both sides; x³ − x − 1 ≡ (x − 3)(x − 10)² mod 23; 0 and 1.5677 against 1.0452 nat | Galois needed | none |
| Law 10 | cubic at 23; ℚ(i) at 5 | 23 ∣ −23, one value nonzero; 5 ∤ −4, value 0 | holds | none |
| Law 11 | ℚ(i), ℚ(√2); ℚ(i), ℚ(√5) | 2 < 5/2; (log 400)/4 = (log 4)/2 + (log 5)/2 | holds; equality when coprime | Galois named in the Check |
| Law 12 | K = ℚ, L = ℚ(i), S = {2}, c = log 2; S = {2, 3}, c(3) = −1 | (log 4)/2 = 0 + log 2; hypothesis at 3: 0 ≤ −1 false | holds; variant excluded | new Check |
| Law 13 | K = ℚ(2^(1/3)), g with g(2^(1/3)) = ζ_3·2^(1/3) | both fields have disc −108 | holds | none |
| 1.1(c) bound | ℚ(ζ) | 2 ≤ 1 + 2; variant ≤ log p: 2 ≤ 1 false | holds | none |
| 1.2 notation, emb | g′ = gs, s fixing K | e∘g∘s and e∘g agree on K; equal restrictions give g⁻¹g′ ∈ stab | well defined, injective | none |
| 1.2(a) | ℚ(i) at 2, at 5 | cluster of size 2 = idx, rad = 2^(−1/2) = ‖1 + i‖; size 1, rad = 1/5 | holds | none |
| 1.2(b), Lean form | ℚ(√3) at 3; ℚ(ζ); K = ℚ | (log 3)/2 = (log 3)/idx; 1/2 + 1 + 1/2 = 2 = 8/4; ℚ: x = p, one coset, cost −log 0 = 0 = localDiff(ℚ) | holds, bounds attained | none |
| 1.2(b′)(i), `idx_eq_ramificationIdx` | ℚ(i) at 2, 3, 5 | 2 = 2; 1 = 1 (inert: the conjugate map has another residue map); 1 = 1 | holds | none |
| 1.2(b′)(i), `localDiffAt_eq_sum_contact` | ℚ(i) at 2, 3, 5 | 0 + 1 = 1; 0 + 0 = 0; 0 + 0 = 0 | holds | none |
| 1.2(b′)(ii) | ℚ(√2); cubic at 23 | (2/2)(3/2) = 3/2 = v_2(8)/2; (1/3)·0 + (2/3)(1/2) = 1/3 = v_23(23)/3 | holds | none |
| 1.2(c) | ℚ(√2) ⊆ ℚ(ζ) | r = 2, 2·2 = 4, (2^(−1/4))² = 2^(−1/2) | holds | none |
| 1.2(d) | ℚ(√2) ⊆ ℚ(ζ) | over a: 1/2 + 1 = 3/2 = −log‖2√2‖; over 1: 1/2; 2 = 3/2 + 1/2 | holds | none |
| 1.2(e), Lean form | ℚ ⊆ ℚ(i); ℚ(√2) ⊆ ℚ(ζ); r = 1 | stab(ℚ) = ⊤, relIndex(stab L, ⊤) = 2: 1 ≤ 0 + 1 + 1; 2 ≤ 7/2, ‖F′‖ = 2^(−1/2) ≥ 1/4; F = X − e(x): 1 ≥ 1/p | holds | none |
| 1.2(e′) | ℚ(ζ) | idx = 4 divides 4; 2 ≤ 1 + v_2(4) = 3 | holds | none |
| 1.2(f) | ℚ(i), ℚ(√2) | diffLog(ℚ(ζ), 2) = 2 ≤ 1 + 3/2 | holds | none |
| 1.2(g), Lean form | ℚ(ζ); cubic at 23; ℚ(i) at 5 | 8 = 4·2; log 23 = 0 + 2·(log 23)/2; 0 = 0 | holds off the Galois case | none |
| 1.2(h), Lean form | ℚ(ζ) | g = σ_5 fixes i, moves √2 and √−2, each 3/2: 2 ≤ 3; K′ = L: 2 ≤ 4 | holds | none |
| 1.2(j), (k) | x = 2 in ℚ(i); route of (k) | conjugates of 2 coincide, 1/2 < 2^(−1/2); p·rad^(idx−1) = p^(1/idx) > 1 | hypothesis needed; route sound | none |
| (A2)(i) | ℚ_2 ⊆ ℚ_2(√2) ⊆ ℚ_2(ζ) | exponents 8 = 2 + 2·3; ν: 2 = 1/2 + 3/2; normalized by e(F′/F): 5/2 | holds; variant fails | new Check, C01 |
| (A2)(ii) | ℚ_2(i), E = ℚ_2(ζ_3) | e = 2 and ν = 1 before and after | holds, e now in the statement | C02 |
| (A2)(iii) | r = 2, e(F′/K) = 4; residues of the term valuations | 1/4 ≤ 1/2 ≤ 5/4; i·a_i·π^(i−1) ≡ i − 1, r·π^(r−1) ≡ r − 1 mod r | holds | none |
| (A2)(iv) | U = {1,7}, {1,5}, 1 | (2+2+1+1)/4 = 3/2; (2+2+0+0)/4 = 1; 8/4 = 2; 2 ≤ 5/2; cleared form 2·3 = 6 | holds | none |
| (A2)(v) | ℚ_2(ζ); ℚ_2(i, ζ_3) with a Frobenius lift | j = 3, g = σ_5: 2 ≤ 3; outside G_0: 1 ≤ 0 false | holds; g ∈ G_0 needed | none |
| (A2)(vi) | U = 1 ≤ U′ = {1,7}, σ = 5 | v(−2√2) = 6 = 4 + 2 over the cosets {5}, {3} | holds | none |

Context: every Lean declaration carries its own binders (`[Fact p.Prime]`, `[FiniteDimensional ℚ K]`, the stabiliser inclusion of 1.2(e), the hypothesis `localDiff ≠ 0` of 1.2(h)); no `variable` block is used. Generality: the README states every headline for number fields in Amb, the Lean for `K : IntermediateField ℚ ℂ` with `FiniteDimensional ℚ K`; pads are `ℂ ≃+* ℂ_[p]` in both.

## Dependency check

```
depcheck: 169 roadmaps, 956 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. `depgraph.supplier_edges` on the README: LocalDifferentsThroughEmbeddings, PadicPeriodRings, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, RamificationOfCompleteDiscretelyValuedFields; no edge to a consumer, to TateShafarevichFiniteness, or to the comparisons (SmallRamificationAndAbelianVarietyBaseCases, PadicExtensionFamilies).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 89980101a0af (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full gate (scratch clone, the unit applied to the supplier)

```
gate LocalDifferentsThroughEmbeddingsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
```

`roadmaps resolve` lists three leads, all expected: `LocalDifferentsThroughEmbeddings §2.4` (a board design), `RamificationOfCompleteDiscretelyValuedFields §4a.4` (the unit this package adds) and "RamificationOfCompleteDiscretelyValuedFields Layer 4" (a misreading of `Layer 4a`, which exists on main). Every library name the README and the unit cite was checked at the pins: `#check` in a scratch file for those with built modules (no error), and the pinned sources for `TauCeti.localRootDiscrExp*` (Discriminant/Normalized.lean), `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr` (Discriminant/Compositum.lean), `IsDedekindDomain.HeightOneSpectrum.ramificationIdx_mul_multiplicity_differentIdeal_fixedField` (LocalGlobal/Different/Permutation.lean) and `TauCeti.IsDiscreteValuationRing.exists_adjoin_eq_top` (DiscreteValuationRing/Monogenic.lean).

## Sources

No source fetched; no `needs-references.toml` written. OAI26lib: the cached Global.lean confirms `theorem pads : Pads` with the thirteen fields (OAI26lib line 126–142). OAI26TSF: Definition 2.3 on p. 18, Definition 2.7 on p. 20, the paragraph after it on pp. 20–21 (OAI26TSF lines 853, 971, 981–1014). `sources.toml`: OAI26TSF no longer lists the supplier unit in `cited_for`; Serre1979's locator reads "Ch. IV §1, Propositions 2 and 4". Serre1979 stays uncertified (cited by locator, settled). The classical facts (towers, the different bounds, Eisenstein generators, Hilbert's formula and the lower groups of a subgroup) are cited to Serre; new with the source collection are the class of laws, the inertia-orbit formalism through pads (1.2(a)–(l)) and the closed term.

## Filed text

| Filed section | Where in the roadmap | Verdict |
| --- | --- | --- |
| Scope paragraph | Summary; Scope and ownership | reworded |
| What the statuses mean | Conventions, Statuses | same |
| Owned elsewhere | Conventions (Fields and pads, Discriminants); Scope; contracts | reworded |
| Notation and conventions (incl. Part I citations) | Conventions; Part I cited at the base's ids (§n = k.n) | reworded |
| Layer 1 heading | Layer 1 | same |
| §1(a), laws 1–13 | 1.1(a); Lean `Pads` | same |
| §1(b), the closed term | 1.3; Lean `pads` | moved |
| §1(c), consequences | 1.1(c), unconditional by 1.3 | same |
| §1 Route | routes of 1.1(c) and 1.3 | same |
| §1 Needs with the addition (A2) | needs lines of 1.1–1.3; (A2) is RamificationOfCompleteDiscretelyValuedFields §4a.4, written as the unit at the end of Layer 4a (the filing attaches it to §3a.1, whose setting it extends to a perfect residue field) | moved; (A2) reworded (ν notation, C01) |
| §1 Source | Locators of 1.1 and 1.3 (declarations by name instead of line ranges) | reworded |
| §1 Check | 1.1 Checks, first bullet | same |
| §1 Status | 1.1 and 1.3 Status | same |
| §2 opening (stab, Orbit, emb, idx, rad) | 1.2 Notation; Lean `stab`, `idx` | same |
| §2(a) | 1.2(a); Lean `localDiff_eq_finsum_cost` (existence) | same |
| §2(b) and its classical comparison | 1.2(b); 1.2(b′)(i)–(ii); Lean `localDiff_eq_finsum_cost`, `idx_eq_ramificationIdx`, `localDiffAt_eq_sum_contact` | same; comparison moved to (b′) |
| §2(c) and its classical comparison | 1.2(c), both paragraphs | same |
| §2(d) | 1.2(d) | same |
| §2(e) and its consequence | 1.2(e), 1.2(e′); Lean `localDiff_le_add_log_sub_log_norm_relIndex` | same; consequence moved to (e′) |
| §2(f) | 1.2(f) | same |
| §2(g) | 1.2(g); Lean `neg_log_norm_discr_eq_sum_localDiffAt` | same |
| §2(h) | 1.2(h); Lean `exists_lastBreak` | same |
| §2(i)–(l) | 1.2(i)–(l) | same |
| §2 Route, with (A1) in Part I §6 | route of 1.2; (A1) cited at LocalDifferentsThroughEmbeddings §3.5(e), where the base's accepted design states the count | reworded (citation follows the base) |
| §2 Remark | 1.2, Remark | same |
| §2 Needs | needs line and Dependencies of 1.2 (Part I named without ids on the needs line, signed in Dependencies) | reworded |
| §2 Source | Locators of 1.2 | reworded |
| §2 Check | 1.2 Checks, first bullet | same |
| §2 Status | 1.2 Status | same |
| §3, the manuscript | Relation to the manuscript | same (one line added on (A2)(iv)) |
| Why it matters, end goal | Summary, first two sentences (TateShafarevichFiniteness) | reworded |

## Beyond the filed text

- The Lean definitions `numberField`, `ur`, `inertia`, `stab`, `idx`, `contact`, `localDiffAt`, `localDiff`, `Pads`, and the seven stated theorems.
- (A2)(ii) states the invariance of the ramification index under unramified base change (C02); the unit's Checks include the normalization test of (i).
- Checks: "A contact is a supremum over all of O_K" (1.2), "Law 12 asks its hypothesis at every prime of S" (1.3); the API facts of the 1.2 Notation; the manuscript line on (A2)(iv).

## Doubts about the filed text

None. The filed (A2) attaches the section to RamificationOfCompleteDiscretelyValuedFields §3a.1; it stands at the end of Layer 4a, whose perfect-residue setting it uses, as the accepted design placed it.
