# PORT-LocalDifferentsThroughEmbeddingsPartII

- **Branch:** `roadmap/local-differents-through-embeddings-part-ii`
- **Head commit:** `d681716` "LocalDifferentsThroughEmbeddingsPartII: roadmap (README, Suggested.lean, metadata)". Its parent is `58b0907`, the worker's commit that adds RamificationOfCompleteDiscretelyValuedFields §4a.4. The port commit touches only `TauCetiRoadmap/LocalDifferentsThroughEmbeddingsPartII/`.
- **Build:** `lake build TauCetiRoadmap.LocalDifferentsThroughEmbeddingsPartII.Suggested` ends with `Build completed successfully (8764 jobs).` There are **9 warnings**, all `declaration uses 'sorry'` (one for each theorem, at lines 172, 184, 193, 201, 210, 219, 228, 236 and 246). No error, and no other warning.
- **Gate:** `gate LocalDifferentsThroughEmbeddingsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  - The gate's note: `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: LocalDifferentsThroughEmbeddings (#9539 at 233d19e); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)`.

## Draft pull request body

This roadmap serves the finiteness of the Tate–Shafarevich group of every abelian variety over a number field, which TateShafarevichFiniteness states from named inputs. That result is to be reached through the roadmaps that plan to apply its laws to points on torsors and sections of abelian varieties: AbelianTorsorPoints Parts II–VI, AmbientAbelianVarieties Parts III and V, SmallSectionsOnAmbientAbelianVarieties Part III, and EllipticCurveTorsorPoints with its Parts II–V. As the second part of LocalDifferentsThroughEmbeddings, it states the laws obeyed by the local different localDiff(K, e) = d(K_e)·log p of a number field K ⊆ ℂ at a field isomorphism e : ℂ ≅ ℂ_p, together with the log root discriminant. It also gives the arithmetic of the inertia orbit of e|_K through which the source collection's formal library computes these quantities. Its headline theorems are:
- **Contact formula.** The local different is the sum of −log|e(x) − e(gx)| over the inertia orbit, at an integral uniformiser x with |e(x)| = p^(−1/idx(K, e)). The orbit size idx(K, e) is the ramification index, and each nontrivial term is at least (log p)/idx(K, e).
- **Sharp extension bound.** localDiff(L, e) ≤ localDiff(K, e) + log p − log‖r‖_p whenever the inertia stabiliser of L lies in that of K, where r is the relative index.
- **Sum formula.** −log‖disc K‖_p = Σ_v localDiffAt(v) over all ring maps v : K → ℂ_p.
- **Last break.** If localDiff(L, e) ≠ 0, some g in the inertia of e moves L and has localDiff(L, e) ≤ 2·localDiff(K′, e) for every number field K′ ⊆ L that g moves.
- **The class of laws.** The thirteen laws of local differents and root discriminants hold unconditionally, among them R_(K⊔L) ≤ R_K + R_L.

The classical comparisons with completions rest on a new section of RamificationOfCompleteDiscretelyValuedFields, §4a.4 *Normalized differents of finite separable extensions*. It covers the relative normalized different over a complete discretely valued base with perfect residue field: towers, unramified and totally ramified steps, the subgroup formula with subadditivity for composita, the last break, and displacements for two nested subgroups.

## Roadmaps this one depends on that are still pull requests

- LocalDifferentsThroughEmbeddings (Part I; cited at §§1.1, 1.2, 2.3, 2.4, 3.5, 3.8 and 3.9, checked at the head of its pull request)
- PressureLawsAndTaggedPackets (Conventions: n_K, R_K)
- PressureLawsAndTaggedPacketsPartIII (Conventions: Unram, diffLog; §3.6(c) and §3.6(d′))

All three are earlier than this roadmap in the merge order. The other suppliers are on main: RamificationOfCompleteDiscretelyValuedFields (with §4a.4 added in this branch's earlier commit) and PadicPeriodRings. SmallRamificationAndAbelianVarietyBaseCases and PadicExtensionFamilies are compared only, not consumed.

## What moved from the Lean file to the README

Nothing. The package's `Suggested.lean` already met the Lean form, and the review accepted it with the two lower bounds of 1.2(b) stated (C01 was applied before this port).
- It has 9 theorems and 9 definitions, and none is padding: no theorem closes in one tactic (the review's probe).
- Every definition is needed by a headline.
- It has no sorry'd data and no `set_option`.
- Its imports are four individual modules (three Mathlib, one Tau Ceti), all at the pins.

The file is byte-identical to the package's file.

## Supplier replacements and duplication removals

**No new removal.** The package already cites the library where the library states a filed statement:
- Law 13 is, in standard form, Tau Ceti's `RingEquiv.rootDiscr_eq`.
- The last consequence of 1.1(c) for L ⊆ K is `TauCeti.NumberField.rootDiscr_le_of_extension`.
- The equality case of law 11 is `TauCeti.NumberField.rootDiscr_sup_eq_mul_of_isCoprime_discr`.

All three are confirmed at the pin in `NumberTheory/NumberField/Discriminant/Basic.lean` and `.../Compositum.lean`. Law 13 stays a field of the filed class. Loogle and LeanSearch near-matches for all 19 declarations give no library statement of any headline.

**Duplication sweep, by object**, run with `roadmaps grep` over main and all open heads, and over the pinned Mathlib and Tau Ceti:
- **Class of laws, inertia orbit (stab, Orbit, idx, rad, cost), contact-sum identification, sum formula over embeddings, sharp extension bound, last break.** Nothing found elsewhere. LocalDifferentsThroughEmbeddings §2.4, Remark, at its head, defers the contact-sum identification and the laws to this roadmap. Its §3.8 Remark records the second route to statement 7 as this roadmap's.
- **Subadditivity of log root discriminants (law 11).**
  - It is no Tau Ceti declaration: only the coprime equality case and monotonicity are at the pin.
  - No roadmap states it as a target.
  - ThetaChainsOnDefiniteUnitaryGroups (on main, under RiemannHypothesisForDirichletLFunctions) uses it inside the route of its §2.6 without stating it.
  - This roadmap is its owner, as filed.
- **diffLog and R_K = Σ_p diffLog(K, p).** These are owned by PressureLawsAndTaggedPacketsPartIII (Conventions) and RestrictionSpacesOfStationsPartIII §0.14. This roadmap reaches them through LocalDifferentsThroughEmbeddings §3.8(c) and does not restate them.
- **Normalized differents (A2).** These are RamificationOfCompleteDiscretelyValuedFields §4a.4. Tau Ceti has them only over nonarchimedean local fields, and SmallRamificationAndAbelianVarietyBaseCases §1.1 only over ℚ_p.

**Ownership against open pull requests** was checked against the open roadmap pull requests through the `roadmaps` tools. No declaration of `Suggested.lean` reuses a fully qualified name of a roadmap I can read. Part I declares no `ur`, `inertia`, `contact` or `localDiff` in Lean, and the namespaces differ.

## What the port changed in the README

The README keeps the package's text otherwise; the diff against the package's README is 34 lines. It was already in the required order: overview, How to read the build, Conventions, Layer 1, Relation to the manuscript, Downstream consumers, Scope and ownership, Exact supplier contracts, References.

1. **Needs lines carry signed ids** (review C02; the round-2 note "for the port"):
   - 1.1 cites `LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3 and 2.4`.
   - 1.2 cites `RamificationOfCompleteDiscretelyValuedFields §§3a.1 and 4a.4; PadicPeriodRings §§0.5 and 1.1; LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.5, 3.8 and 3.9`.
   - 1.3 cites `LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4 and 3.8` and `RamificationOfCompleteDiscretelyValuedFields §4a.4`.
   - The phrase "the sections of LocalDifferentsThroughEmbeddings that the Dependencies … list" is gone, along with the Conventions sentence explaining it.
   - The lists are the ones the layer's Dependencies paragraph already gave.
   - Depcheck edges rose from 1028 (round 2) to 1044 because the Part I edges are now on the needs lines.
2. **Overview tightened.** It went from 624 to 548 words: the guide paragraph that repeated `## How to read the build` moved into that section's first sentence, and the neighbours paragraph was condensed. Nothing was added. The headline bullet "every nonzero term" now reads "the term of every coset other than the stabiliser". That is the same statement, made exact: the identity coset's term is −log 0 = 0.
3. **Statuses bullet.** "the addition (A2)" and "the addition are arguments of this roadmap" narrated a past act and had become inaccurate, since (A2) is now a supplier's section. They now read "(among them (A2))" and "(A2) is proved in RamificationOfCompleteDiscretelyValuedFields §4a.4".
4. **1.2(e′).** Statement 8 of LocalDifferentsThroughEmbeddings §3.8 follows from statement 7 with clauses (c) **and (i)** there; the text named (c) only. Part I's Remark says "(c) through (i)". The contract for Part I §3.8 now lists statements 7 and 8 and clause (i).
5. **Check "Law 4 without an inclusion"** (review N01). `X² − 3` is not Eisenstein at 2. The Check now uses ℤ_2[√3] = ℤ_2[1 + √3], with 1 + √3 a root of the Eisenstein polynomial X² − 2X − 2, whose derivative at 1 + √3 is 2√3, of valuation 2. The value is unchanged.
6. **Supplier contracts.** The joint subsection `### From TauCetiRoadmap.PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIII` is split into one subsection per supplier. "Summarised under Exact supplier contracts" now ends with "below".

The reviewer's read found nothing wrong, vacuous or unsourced beyond items 3–5, which are the fixes the brief asks me to report.

## Checks run

- **`#check @name`, mechanically.** I appended `#check @…` for all 18 declarations, and for four structure fields of `Pads`, to `Suggested.lean`. I built it once with the allowed `lake build` command and restored the file; `cmp` confirms it is byte-identical.
  - Every elaborated type carries its hypotheses in its own signature (there is no `variable` block). Each type equals its README statement, and no binder is lost.
  - `log_div_idx_le_neg_log_norm_sub` keeps `[FiniteDimensional ℚ K]`, `(x : 𝓞 K)`, the radius hypothesis, `g ∈ inertia p e` and `g ∉ K.fixingSubgroup`. `exists_lastBreak` keeps `[FiniteDimensional ℚ K']`.
  - Nothing changed: the file is unchanged.
- **Library names.** All 50 backticked library names of the README were found at the pins (Mathlib and Tau Ceti of this worktree's manifest).
- **Citations.** `roadmaps resolve` lists one lead: `RamificationOfCompleteDiscretelyValuedFields §4a.4`, which it looks up on main. The section exists in this branch at `TauCetiRoadmap/RamificationOfCompleteDiscretelyValuedFields/README.md` line 1016, from the worker's commit, and the section check resolves it.

### Dependency check

```
depcheck: 176 roadmaps, 1044 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. The merge order lists this roadmap at line 640, right after LocalDifferentsThroughEmbeddings (638) and EllipticCurveEnvironmentsPartIII (639).

### Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LocalDifferentsThroughEmbeddings (#9539 at 233d19e); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against d5eef94bba1f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Supplier citations of the needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3 and 2.4 | yes (head 233d19e) | yes | 1.1(d)–(e) fixing calculus; 1.2(a)–(c); 2.3(a) padQ, padAlg; 2.4(a) localDiff, contact; 2.4(b) ur, inertia, every g ∈ inertia e fixes padQ e |
| 1.1, 1.2, 1.3 | PressureLawsAndTaggedPackets (Conventions) | yes (#7656 head) | yes | `R_K = log abs(d_K)/n_K` |
| 1.1, 1.2, 1.3 | PressureLawsAndTaggedPacketsPartIII (Conventions) | yes (head 2c122f3) | yes | Unram(K, p) ⟺ p ∤ disc K; diffLog = v_p(disc K)·log p/n_K |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | (c) integral weak approximation; (d′) π ∈ O_K of valuation 1 at every prime above p |
| 1.2 | RamificationOfCompleteDiscretelyValuedFields §§3a.1 and 4a.4 | yes (main; §4a.4 in this branch) | yes | 3a.1: lower groups of a subgroup, G_0 ≤ H criterion, monogenicity, lower index, Hilbert's formula; 4a.4 (i)–(vi) |
| 1.2 | PadicPeriodRings §§0.5 and 1.1 | yes (main) | yes | residue-trivial automorphisms = inertia; isometric Galois action on ℂ_p |
| 1.2 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4, 3.5, 3.8 and 3.9 | yes | yes | 2.3(c), (e) transport and isometry; 3.5(e) n_𝔭 embeddings over 𝔭; 3.8(b) statement 7, (c), (i); 3.9(a)–(b) centre and equal absolute values |
| 1.3 | LocalDifferentsThroughEmbeddings §§1.1, 1.2, 2.3, 2.4 and 3.8 | yes | yes | 3.8(c): R_K = Σ_(p∈s) diffLog(K, p) |
| 1.3 | RamificationOfCompleteDiscretelyValuedFields §4a.4 | yes (this branch) | yes | (i)–(iv) for laws 4–7 |
| 1.3 | PadicPeriodRings §0.5 | yes | yes | law 2 |

## Adversarial mathematics pass

The package was accepted with a 28-row table, which I re-read. The rows below are my own recomputations, focused on the headlines and on every sentence the port changed. Values are in units of log p where marked.

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| Contact formula (`localDiff_eq_finsum_cost`) | K = ℚ (any p); ℚ(ζ_8) at 2, π = ζ_8 − 1; ℚ(√3) at 3 | ℚ: idx 1, x = p, one coset, term −log 0 = 0 = localDiff(ℚ). ζ_8: costs at σ_3, σ_5, σ_7 are 0.5, 1, 0.5 (×log 2), sum 2·log 2 = 1.386294 = (8/4)·log 2. ℚ(√3): −log‖2√3‖_3 = (log 3)/2 = 0.549306 = d·log 3 with d = 1/2 | holds | none |
| Cost lower bound (`log_div_idx_le_neg_log_norm_sub`) | ζ_8 at 2; ℚ(√3) at 3; whether some g ∉ stab has gx = x | 0.5, 1, 0.5 ≥ 0.25 (×log 2); (log 3)/2 ≥ (log 3)/2, equality. gx = x is impossible for a uniformiser x by 1.2(j), so −log 0 = 0 is never reached | holds; junk value excluded | none |
| localDiff = 0 or ≥ (log p)/2 | ℚ(√−3) at 2; ℚ(i) at 2; ℚ(√3) at 3 | 0; 0.693147 ≥ 0.346574; 0.549306 ≥ 0.549306 | holds, attained in the tame case | none |
| idx = e_𝔭 | ℚ(i) at 2, 3, 5 | idx 2, 1, 1 = e_𝔭 2, 1, 1; the variant idx = [K : ℚ] = 2 at 5 would give rad 5^(−1/2), a value \|e(·)\| never takes | holds | none |
| localDiffAt = Σ_w contact | ℚ(i) at 2 and at 3 | at 2: contact(v, v̄) = −log‖2i‖ = log 2 = (2/2)·log 2; at 3: \|v(i) − w(i)\| = 1, contact 0, localDiffAt 0 | holds | none |
| Sharp extension bound | K = L (r = 1); ℚ ⊆ ℚ(i) at 2; ℚ(√2) ⊆ ℚ(ζ_8) at 2 | K = L: localDiff ≤ localDiff + log p. ℚ(i): 0.693147 ≤ 0 + 1.386294. Tower: 1.386294 ≤ 1.039721 + 0.693147 + 0.693147 = 2.426015; \|F′(e(x))\| = 2^(−1/2) = 0.707107 ≥ ‖2‖_2/2 = 0.25 | holds | none |
| Sum formula | ℚ (disc 1); cubic of disc −23 at 23; ℚ(ζ_8) at 2 | 0 = 0; 0 + 2·(log 23)/2 = log 23 = −log‖−23‖_23; 4 × 2·log 2 = log 256 | holds | none |
| Last break (`exists_lastBreak`) | ℚ(ζ_8) at 2; ℚ(i) at 2; localDiff(L) = 0 | ζ_8: g = σ_5 moves √2, √−2: 2 ≤ 2·(3/2) (×log 2). ℚ(i): only K′ = ℚ(i) is unfixed, log 2 ≤ 2·log 2. localDiff = 0: hypothesis false | holds | none |
| Law 7 vs (A2)(iii) | ℚ(√2) ⊆ ℚ(ζ_8), d = 2 | law 7 bound 3.5·log 2 = 2.426015; (A2)(iii) bound 2.75·log 2 = 1.906155; value 2·log 2 = 1.386294 | holds | none |
| Law 9 needs Galois | cubic α³ = α + 1, p = 23 | localDiff 0 at 𝔭₁ and (log 23)/2 = 1.567747 at 𝔭₂, against diffLog (log 23)/3 = 1.045165 | fails without Galois, as the Check says | none |
| Law 11 | ℚ(i), ℚ(√2); ℚ(i), ℚ(√5) | 2·log 2 = 1.386294 < 2.5·log 2 = 1.732868; (log 400)/4 = 1.497866 = (log 4)/2 + (log 5)/2 = 1.497866 | strict, and equality | none |
| Law 12 with S = ∅, K = L | any K | R_K ≤ R_K + 0 | holds | none |
| Law 4, Check reworded (N01) | ℚ(i), ℚ(√−5), p = 2 | −5·3 = −15 ≡ 1 mod 8, so ℚ_2(√−5) = ℚ_2(√3). (1 + √3)² − 2(1 + √3) − 2 = 0 (numerically 0.0). X² − 2X − 2 is Eisenstein (v_2 of coefficients 1, 1; constant not divisible by 4). Derivative at 1 + √3 is 2√3, with v = 2 in ℚ_2(√3) (e = 2), so δ = 2 and localDiff = (2/2)·log 2 = localDiff(ℚ(i)) | holds; value unchanged | wording (N01) |
| 1.2(e′), statement 8 through 3.8(c) and (i) | ℚ(ζ_8), s = {2}; ℚ(i), s = {2} | R = diffLog(K, 2) = 2·log 2 = 1.386294 ≤ log 2 − log‖4‖_2 (statement 7) ≤ log 2 + log 4 (by (i)) = 2.079442, the bound of statement 8. ℚ(i): R = log 2 = 0.693147 ≤ log 2 + log 2 | holds; (i) is needed for −Σ log‖n‖_p ≤ log n | citation corrected |
| Overview headline "term of every coset other than the stabiliser" | identity coset; ζ_8 at 2 | identity: −log 0 = 0, excluded by the wording; others 0.5, 1, 0.5 ≥ 0.25 (×log 2) | holds; the old "every nonzero term" was the same set | wording |
| Statuses: "(A2) is proved in RamificationOfCompleteDiscretelyValuedFields §4a.4" | the supplier's §4a.4 | the unit has a *Proof.* paragraph for (i)–(vi) and a needs line on §3a.1 | holds | wording |
| Lean junk values | `localDiffAt` denominator; `relIndex`; `multiplicity` | `Ideal.ramificationIdx ℤ` of a prime above p is ≥ 1; relIndex of the finite-index stab L in stab K is ≥ 1; the different ideal is nonzero, so multiplicity is finite | no 0/0, no junk reached | none |

## Unresolved

- **Supplier's consumer line.** RamificationOfCompleteDiscretelyValuedFields' `## Downstream consumers` has no entry naming this roadmap and its §4a.4. The round-2 fix report asked for one "when the unit is applied". The port edits no other roadmap's folder, so the worker may add it to the supplier.
- **The review's question for the human reviewers** is unchanged and does not block: whether §4a.4 should carry a Lean declaration. The supplier states none for §4a.3 either.
- **Overview length.** It is 548 words, above the brief's "about 500". The roadmap has one layer, but the overview carries five headline statements with their hypotheses, and I trimmed only what repeated the guide.
- **Main has moved.** The resolver checked main at 3fe6229, while this branch is based on d5eef94 plus the supplier commit. I did not fetch; the worker rebases.

## Beyond the filed text

Unchanged from the accepted package:
- the Lean definitions `numberField`, `ur`, `inertia`, `stab`, `idx`, `contact`, `localDiffAt`, `localDiff` and `Pads`, and the nine theorems;
- (A2)(ii)'s invariance of the ramification index under unramified base change;
- the Checks beyond the two filed ones;
- the conventions with witnesses;
- clause 1.2(b′)(ii);
- the third difference from the manuscript ((A2)(iv)).

The port adds only the Eisenstein generator in the Law 4 Check and the clause (i) citation in 1.2(e′).

## Doubts about the filed text

None new. Two plain slips the design already corrected stay corrected:
- the line and file:line locators, now given as printed pages and declaration names;
- the "§1 of this part" need of the filed §2, which would close a cycle with §1(b).

(A2) is attached by the filing to RamificationOfCompleteDiscretelyValuedFields §3a.1. It stands at the end of that roadmap's Layer 4a, whose perfect-residue setting it uses, as the accepted design placed it. The filed citation of ReductiveGroupsPartII §RG2.0.4 serves only to name a Tau Ceti declaration (`TauCeti.maximalUnramifiedExtension_eq_adjoin`). That declaration is cited directly.

## Filed text

| Filed section | Where in the roadmap | Verdict |
| --- | --- | --- |
| Scope paragraph | Summary; Scope and ownership | reworded |
| What the statuses mean | Conventions, Statuses | reworded (the addition is now cited as RamificationOfCompleteDiscretelyValuedFields §4a.4; T1/T2 meanings unchanged) |
| Owned elsewhere | Conventions (Fields and pads, Discriminants); Scope; contracts | reworded |
| Notation and conventions (incl. Part I citations) | Conventions; Part I cited at its ids (§n = k.n), checked at its head | reworded |
| Layer 1 heading | Layer 1 | same |
| §1(a), laws 1–13 | 1.1(a); Lean `Pads` | same |
| §1(b), the closed term | 1.3; Lean `pads` | moved |
| §1(c), consequences | 1.1(c), unconditional by 1.3; the L ⊆ K case of the last consequence cited to Tau Ceti `TauCeti.NumberField.rootDiscr_le_of_extension` beside it | same (citation beside it: the library's statement is unconditional, the filed one is derived from law 12) |
| §1 Route | routes of 1.1(c) and 1.3 | same |
| §1 Needs with the addition (A2) | needs lines of 1.1–1.3, with signed ids; (A2) is RamificationOfCompleteDiscretelyValuedFields §4a.4 at the end of its Layer 4a | moved |
| §1 Source | Locators of 1.1 and 1.3 | reworded |
| §1 Check | 1.1 Checks, first bullet | same |
| §1 Status | 1.1 and 1.3 Status | same |
| §2 opening (stab, Orbit, emb, idx, rad) | 1.2 Notation; Lean `stab`, `idx` | same |
| §2(a) | 1.2(a); Lean `localDiff_eq_finsum_cost` (existence) | same |
| §2(b) and its classical comparison | 1.2(b), (b′)(i)–(ii); Lean `localDiff_eq_finsum_cost`, `log_div_idx_le_neg_log_norm_sub`, `localDiff_eq_zero_or_log_div_two_le`, `idx_eq_ramificationIdx`, `localDiffAt_eq_sum_contact` | same; comparison moved to (b′) |
| §2(c) and its classical comparison | 1.2(c), both paragraphs | same |
| §2(d) | 1.2(d) | same |
| §2(e) and its consequence | 1.2(e), (e′); Lean `localDiff_le_add_log_sub_log_norm_relIndex` | same; consequence moved to (e′), statement 8 cited through Part I §3.8(c) and (i) |
| §2(f) | 1.2(f) | same |
| §2(g) | 1.2(g); Lean `neg_log_norm_discr_eq_sum_localDiffAt` | same |
| §2(h) | 1.2(h); Lean `exists_lastBreak` | same |
| §2(i)–(l) | 1.2(i)–(l) | same |
| §2 Route, with (A1) in Part I §6 | route of 1.2; (A1) is LocalDifferentsThroughEmbeddings §3.5(e), where Part I's text (head 233d19e) states the count | reworded (citation follows Part I's numbering) |
| §2 Remark | 1.2, Remark | same |
| §2 Needs | needs line and Dependencies of 1.2, with signed ids | reworded |
| §2 Source | Locators of 1.2 | reworded |
| §2 Check | 1.2 Checks, first bullet | same |
| §2 Status | 1.2 Status | same |
| §3, the manuscript | Relation to the manuscript | same |
| Why it matters, end goal | Summary, first two sentences (TateShafarevichFiniteness and the consumers between) | reworded |

No row is `corrected:`, since no report of the package records a correction after a finding.

## Untrusted text

Nothing suspicious was found in the package, the reports, the supplier texts or the open heads I read.


Pull request: #9547 (roadmap/local-differents-through-embeddings-part-ii at d681716)
