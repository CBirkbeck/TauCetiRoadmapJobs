# FIX-RT-ResolutionInPositiveCharacteristicPartII~2

This round answers two red-team reviews of the board's pull request:

- RT-ResolutionInPositiveCharacteristicPartII~2a: small corrections C01 and C02, format notes N01–N03;
- RT-ResolutionInPositiveCharacteristicPartII~2b: small corrections C01–C03, format notes N01–N04.

Neither review raises a finding (F or R), and both accept the roadmap. Where the two reviews raise the same item, it is settled once. Every item is applied except the shared C01. C01 asks for no edit: its renumbering happens at the merge, so it is marked not actionable here. `Suggested.lean` is unchanged.

## RT-ResolutionInPositiveCharacteristicPartII~2a/C01, RT-ResolutionInPositiveCharacteristicPartII~2b/C01 (small correction) — not actionable in this package: the units' ids are the next free ids on main, which the worker's check requires, and whichever adder merges second renumbers

C01 is a remark. Nothing was changed.

DerivedDeRhamCohomology §0.27 is added by four texts, each with different content:

- this package: *p-bases of rings*;
- ResolutionInPositiveCharacteristicPartV: *p-bases of local rings and regularity over a perfect field*;
- ResolutionInPositiveCharacteristicPartVII: *Intersections and the Frobenius chain of a p-independent family*;
- ResolutionInPositiveCharacteristicPartVI: *Lifting along a p-basis and the p-rank in algebraic extensions* (open head of its pull request, heading line 409).

LocalFieldsRamificationPartII §5.7 is added by this package and by ValuationsOfOrderedFields (*Overrings and convex subgroups*).

The ids cannot change here. `additions.apply_package` accepts each unit at the next free id of its layer on main (0 problems, below), and the brief says the worker's check refuses any other id. ResolutionInPositiveCharacteristicPartV comes before this roadmap in the merge order (lines 502 and 503 of the order file), so this package is the one that renumbers §0.27 at the port.

The README names Part V's section by its title only. Inside the units, DefectOfValuedFields §8.5 cites "DerivedDeRhamCohomology §0.27" four times; that citation must follow the new id (see the maintainer notes).

## RT-ResolutionInPositiveCharacteristicPartII~2a/C02 (small correction) — applied

In the route of 1.2: "so §0.4 there gives ℵ₁-saturation" → "so SaturationAndQuantifierElimination §0.4 gives ℵ₁-saturation".

Pattern: I searched the README and the five units for a section sign followed by "there". The only other match is "§0.27(d) there is a ring map" (route of 4.2), which is the verb "there is", not a shorthand.

## RT-ResolutionInPositiveCharacteristicPartII~2a/N01, RT-ResolutionInPositiveCharacteristicPartII~2b/N01 (format note) — applied

Each Check use now appears on its section's Needs line, or the Check no longer forward-references:

- **2.1**: the first Check now takes the degree weight from ResolutionInPositiveCharacteristicPartV §1.1, Checks (already on the line), instead of from 2.2 (2.2 needs 2.1, so listing it would close a cycle).
- **6.1 → 6.2**: the closing sentence of the self-refinement Check moves into 6.2 as "By the self-refinement Check of 6.1, …". 6.2 already needs 6.1.
- **6.2**: Needs gains "DerivedDeRhamCohomology Layer 0 (its section on p-bases of rings, for the second Check only)".
- **7.1**: Needs gains "ResolutionInPositiveCharacteristic §3.3" (the statement uses smoothness off a subspace and resolving) and "ResolutionInPositiveCharacteristic §4.2 (for the second Check only)".
- **8.2**: "(8.3)" → "(6.2)", and Needs gains "6.2 (for the second Check only)".

Pattern: a needs scan of the whole README found four more sections with the same gap:

- 4.4's Checks use 4.3 and 3.2's Checks: added "3.2 and 4.3 (for the Checks only)";
- 7.3's route cites ResolutionInPositiveCharacteristicPartV §1.1: its line now reads "§§1.1 and 1.4";
- 8.1's definition names "the parameters of 7.2": 7.2 added;
- 8.4's statement uses "a common-maximum formula as in 8.1(i)": 8.1 added.

The Dependencies paragraphs of Layers 4, 6, 7 and 8 say the same.

Before adding them I checked for hidden cycles: none of 3.2, 4.3, 6.2, 7.2 or 8.1 needs, or names in its Checks, the section that now cites it. ResolutionInPositiveCharacteristic §4.2 needs only §§3.3 and 4.1 of its own roadmap.

Left as they are, because the rules on Needs allow forward pointers in prose:

- 1.4, "the case used in 8.3";
- 7.3, "its (d) is the bound from generators of 7.4";
- 9.1, "9.2 is an implication".

Also left: two comparison sentences that use nothing, "For rings they are the Cartier coefficients of DerivedDeRhamCohomology §0.27" (3.1) and "the minimality clause for graded domains of LocalFieldsRamificationPartII §5.7(b)" (7.4).

## RT-ResolutionInPositiveCharacteristicPartII~2a/N02, RT-ResolutionInPositiveCharacteristicPartII~2b/N03 (format note) — applied

`sources.toml`, Tei03 `cited_for`: "LocalFieldsRamificationPartII §5.7 (a) and (c), a section written for this roadmap" → "LocalFieldsRamificationPartII §5.7 (a) and (c)". No other entry of the manifest has the phrase.

## RT-ResolutionInPositiveCharacteristicPartII~2a/N03 (format note) — applied

The reviewer is right: an embedding of a subgroup with a non-infinitesimal value has no infinitesimal extension, so (iii) can only mean the existence assertion.

- SaturationAndQuantifierElimination unit, (iii): "the homomorphism `e` of (ii) can be chosen with all its values infinitesimal" → "every countable ordered abelian group `G` has an injective order-preserving homomorphism `e : G → F` with all its values infinitesimal".
- Its route now reads "For an injective order-preserving `e : G → F` given by the first assertion of (ii)".

Pattern: the README's supplier-contracts entry for §3.5 had the same reading. It now says "every countable ordered abelian group embeds into D with infinitesimal values". The unit's Lean declaration already stated existence.

## RT-ResolutionInPositiveCharacteristicPartII~2b/C02 (small correction) — applied

In the 4.5 Check *A homogeneous p-basis is needed*, "the shift of u by 1" now reads:

> take the degree weight of k(t) as a weight of the subalgebra A = k …, of which every k-algebra map k(t) → k(t)[[T]] with constant term the identity is a formal motion … the shift of u by 1, a formal motion of A = k, has σ_1(t) = 1/(1 + 2t) … (It is no formal motion of k[t] …)

Recomputed:

- The degree weight of k(t) satisfies the conditions on A = k: the components of c ∈ k are c in degree 0 and 0 elsewhere.
- σ(t) + σ(t)² = t + t² + T gives σ_1(t)·(1 + 2t) = 1.
- lead(1/(1 + 2t)) = 1/(2t) ≠ 1/(1 + 2t), so σ_1(t) is not homogeneous.
- For p = 2, σ_1(t) = 1 would be homogeneous, so the Check rightly needs p odd.

Pattern: the other Checks of 4.2–4.5 name their algebra, or use shifts that preserve k[t]: t ↦ t + t²T, 1 + t ↦ 1 + t + tT, t ↦ t + (1 + t)T, and the Taylor shift.

## RT-ResolutionInPositiveCharacteristicPartII~2b/C03 (small correction) — applied

Unit LocalFieldsRamificationPartII §5.7(b): after "with its maximality `Valuation.le_gauss_iff`" I added "; for `M = ℕ`, `γ = 0` and `A` a field, it is the Gauss valuation of ClassicalAdicEtaleCohomology §5.3".

Checked on main: ClassicalAdicEtaleCohomology §5.3, *Amplitude, tame quotients and Gauss extensions*, defines the Gauss valuation on K[T], centre 0 and radius 1, as |Σ a_i T^i| = max |a_i|. That is v_γ with γ = 0 written multiplicatively, and `Valuation.gauss v 1` at the pin (TauCeti/RingTheory/Polynomial/Gauss/Valuation/Basic.lean, line 262).

LocalFieldsRamificationPartII already lists ClassicalAdicEtaleCohomology among its suppliers (heading `### From TauCetiRoadmap.ClassicalAdicEtaleCohomology`) and cites its §5.3 on several Needs lines, so the citation adds no new edge.

Pattern: the README Scope's Tau Ceti sentence now says "(at radius 1 over a valued field, the Gauss valuation of ClassicalAdicEtaleCohomology §5.3)".

## RT-ResolutionInPositiveCharacteristicPartII~2b/N02 (format note) — applied

Conventions, *Monomials*: deleted "For z ∈ (K^×)^I and a ∈ ℤ^I, z^a = ∏ z_i^(a_i); ⟨a, w⟩ = Σ a_i·w_i;". A search of the README, the units and `Suggested.lean` finds neither notation anywhere else. The sentence now opens with 1_i, which the route of 3.4 uses (C_(e−1_i)).

## RT-ResolutionInPositiveCharacteristicPartII~2b/N04 (format note) — applied

In 1.4, the Check *Equality case* passed for every candidate (for v = u the conclusion is trivial). It is replaced by *Independent symbols are needed*, the reviewer's example, recomputed below. The Examples line of Layer 1 names it.

The Check that replaces it is a negative control for the hypothesis that the symbols are independent:

- every other hypothesis holds, with r = 2 = trdeg_k gr_u k(s, t);
- the v-symbols of s and t coincide;
- and v ≠ u.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.4, Check *Independent symbols are needed* | A = k[s, t], u = total degree, v = degree in s after t = s + τ (weights (1, 0) in (s, τ)) | the change of coordinates keeps the total degree, so v(f) = deg_s f(s, s + τ) ≤ u(f); v(s) = 1 = u(s); v(t) = max(1, 0) = 1 = u(t); top s-parts multiply in the domain k[τ], so v(fg) = v(f) + v(g); trdeg_k gr_u k(s, t) = 1 + 1 = 2; v(t − s) = 0 < 1, so sym_v(t) = sym_v(s); u(t − s) = 1 | hypotheses hold except independence; conclusion fails as it should | Check replaced |
| 2.1, Check *Largest degree leads* | Part V §1.1 degree weight | W(t + t²) = 2, lead = t²; the lowest-degree reading gives 1 and t, violating f_d = 0 for d > W(f) at d = 2 | holds | citation only |
| 4.4 needs | 4.3 Check "shift of t by t²"; 3.2 Check (1 + t) | −1 ≤ −2 + 1 + 0; σ_1(t) = t for 1 + t ↦ 1 + t + tT at p = 2 | Checks use only 3.2 and 4.3; no reverse edge | needs line |
| 4.5, Check *A homogeneous p-basis is needed* | A = k, K = k(t), degree weight; p = 3 and p = 2 | components of c: c_0 = c, others 0; σ_1(t) = 1/(1 + 2t), W = −1, lead = 1/(2t); at p = 2, σ_1(t) = 1, homogeneous | instance of the hypotheses except homogeneity of x; p odd needed | wording |
| 6.2, sentence moved from 6.1 | X a point, ι = ∅, m = 0 on K^×; k = 𝔽_p(u) | g = m refines; frames exist over perfect k, none over 𝔽_p(u) | content of SR_k is the frames, as stated | moved |
| 6.2 needs | second Check | separating transcendence basis = p-basis by DerivedDeRhamCohomology §0.27(f) | needed only by the Check | needs line |
| 7.1 needs | ResolutionInPositiveCharacteristic §3.3 at head 02752b8; its §4.2 | §3.3 Check: I = a resolves the cusp over perfect k; §4.2 Check: I = A resolves a = A; §4.2 needs only §§3.3 and 4.1 | used, no cycle | needs line |
| 7.3 needs | Part V §1.1(c) at head 7146d9a | "For f ≠ 0, W(f − lead f) < W(f), or f = lead f" | the route's input | needs line |
| 8.1, 8.4 needs | 8.1(i) parameters; Part V §2.4(b) | parameters of 7.2 = depth and constants W(f); 8.4's statement quotes 8.1(i) | used, backward | needs line |
| 8.2, Check *Depth 0 is needed* | x = −ε·ord_t on the cusp | tilt_x(t^a) = a − aε < a for every homogeneous denominator t^a, a ≥ 2 | holds; the frames off depth 0 are those SR_k (6.2) gives | citation 8.3 → 6.2 |
| SaturationAndQuantifierElimination §3.5(iii) | G = ℤ² lex, F = `Hyperreal`; an embedding of ℤ·(1, 0) with value 1 | (a, b) ↦ aδ + bδ²; the given value 1 is not infinitesimal, so it has no infinitesimal extension | existence only, as reworded; agrees with the unit's Lean | wording |
| LocalFieldsRamificationPartII §5.7(b), Gauss comparison | K = ℚ_p, M = ℕ, γ = 0; f = 1 + pT | v_0(f) = min(0, 1) = 0, that is abs(f)_G = max(1, p⁻¹) = 1 multiplicatively, the example of ClassicalAdicEtaleCohomology §5.3 | agrees | one clause |
| Conventions, Monomials | search for z^a, ⟨a, w⟩, Laurent | 0 uses outside line 23; 1_i used in 3.4 | unused notation | removed |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SaturationAndQuantifierElimination §0.4 | main, heading line 147 | yes | ultraproducts and Keisler's theorem |
| 1.2 | SaturationAndQuantifierElimination §3.1 | main, heading line 302 | yes | `orderedGroup`, `orderedGroupStructure` |
| 1.2 | SaturationAndQuantifierElimination Layer 3 (countable ordered groups in saturated divisible groups) | unit §3.5; Layer 3 on main ends at 3.4 | yes | (i) and (iii), (iii) reworded (N03) |
| 1.4 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7; Layer 5 on main ends at **5.6** | yes | (a): gr_v is a domain, symbols |
| 2.1 | ResolutionInPositiveCharacteristicPartV §1.1 | open head 7146d9a | yes | weights; its Check *The degree weight* (W = deg, components in powers of t⁻¹) |
| 4.5 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a); (d) in the Check q = 0 |
| 6.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (f): over a perfect k, a separating transcendence basis is a p-basis; second Check only |
| 7.1 | ResolutionInPositiveCharacteristicPartV §1.2 | open head 7146d9a | yes | marked algebras, boundary, resolving centres |
| 7.1 | ResolutionInPositiveCharacteristic §3.3 | open head 02752b8, heading line 228 | yes | smooth off a subspace, resolving; the cusp Check |
| 7.1 | ResolutionInPositiveCharacteristic §4.2 | open head 02752b8, heading line 287 | yes | its Check *The unit span*; second Check only |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.1 | open head 7146d9a | yes | 1.1(c): W(f − lead f) < W(f) |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.4 | open head 7146d9a | yes | tilts, (c) |
| 8.1 | ResolutionInPositiveCharacteristicPartV §2.3 | open head 7146d9a | yes | valuation families, 2.3(i) with the parameters of its 1.3 |
| 8.2 | ResolutionInPositiveCharacteristic §3.3 | open head 02752b8 | yes | regular iff formally smooth over perfect k |
| 8.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head 7146d9a | yes | centred valuations, depth-0 criterion |
| 8.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a), (f), last clause of (g) |
| 8.4 | ResolutionInPositiveCharacteristicPartV §2.4 | open head 7146d9a | yes | 2.4(b): formulas as in 2.3(i) give ideal values |

## Checks run

- **Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristicPartII/Suggested.lean`, run from the content checkout, gives only the three `declaration uses 'sorry'` warnings, at lines 222, 535 and 560, and no errors. The file is unchanged in this round, so the 42 elaborated signatures recorded for the round stand; no `#check` run was needed.
- **Dependency check:**

```
depcheck: 148 roadmaps, 759 edges, 0 problem(s)
```

- **Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Units against main.** `additions.apply_package` on the five units against main gives 0 problems; each unit keeps its id (5.7, 3.5, 0.27, 2.7, 8.5).

## For the maintainer

- **DerivedDeRhamCohomology §0.27 at the port.** When this package renumbers its §0.27 at the port, the citation inside the unit DefectOfValuedFields §8.5 (route and Needs line, "DerivedDeRhamCohomology §0.27") must follow it, as well as the README's.
- **Overlap with Part VI.** ResolutionInPositiveCharacteristicPartVI's §0.27 (open pull request; later in the merge order, line 522) states two things this package's unit already has:
  - lifting along a p-basis of a field, which is the field case of clause (d) of *p-bases of rings*;
  - the p-rank under finite and algebraic extensions, which is the first two sentences of its clause (f).

  Part VI, the later roadmap, should cite this unit rather than state them again. Nothing in this package changes for it.
- **Citations other roadmaps use.** No name, id or Lean declaration that other roadmaps cite changed. The new citations on Needs lines point at sections that already existed (ResolutionInPositiveCharacteristic §§3.3 and 4.2; ResolutionInPositiveCharacteristicPartV §1.1), so this roadmap gains no supplier.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Conventions (statement or topic), Laurent monomials and the pairing ⟨a, w⟩ | README Conventions, *Monomials* | reworded: the two notations, which no statement uses, are dropped (~2b/N02); 1_i and the p-monomials stay |
| addition A-LFR, clause (b), "the case of one variable and weight 0 is the Gauss valuation of ClassicalAdicEtaleCohomology §5.3" | LocalFieldsRamificationPartII §5.7(b) (unit), and the Scope | same: the citation is carried as filed beside `Valuation.gauss` (~2b/C03) |
| addition A-SQE, "the embedding can be taken with all values infinitesimal" | SaturationAndQuantifierElimination §3.5(iii) (unit), and the supplier contracts | reworded: stated as the existence of an infinitesimal embedding, the filed reading (~2a/N03) |
| §4 simultaneous refinement | 6.2 | reworded: the remark that a refining family always exists moves here from 6.1's Check. The statement is unchanged and carried as corrected by RT~1a/F01 and RT~1b/F01 ("k perfect"), as in the last round |

## Beyond the filed text

- 1.4: the Check *Independent symbols are needed* (from ~2b/N04).
- 4.5: the Check now reads the degree weight as a weight of A = k.
- Needs lines: the Check-only entries of 4.4, 6.2, 7.1 and 8.2, and the entries added to 7.1, 7.3, 8.1 and 8.4.
