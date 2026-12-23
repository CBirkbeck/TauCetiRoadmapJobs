# FIX-RT-NoPatchRuleByDiagonalizationPartIII~2

This repairs red-team round 2 (passes a and b) on `packages/NoPatchRuleByDiagonalizationPartIII`. Both passes accepted the roadmap with no finding (no P1, P2, R or F item). Between them they raised two small corrections and three format notes. I verified each one and applied all five; none is disputed. The brief asks for a section only for a disputed item, but each item has one below so the next review can follow the change.

## RT-NoPatchRuleByDiagonalizationPartIII~2a/C01 (small correction) — applied

Old → new, Downstream consumers: "*NoPatchRuleByDiagonalizationPartVIII* uses (NS), (PC) and the separator in a compression round: 2.4, 3.4 and 7.4, the last at shrink 12a, where K = …" → "… takes the classes (PC) and (CS) as hypotheses of its compression round and of its compression input, and names 2.4, 3.4 and 7.4 in a comparison only; one of its Checks reads the constant of 7.4 at shrink 12a, K = 1025^(393216a)·(96a + 1), …".

Evidence. I read Part VIII at its open head (843b75d) and in its board package.
- Its list of related roadmaps says "a comparison only" (README line 957).
- Its scope says that no statement there discharges a class (line 962/963).
- Its supplier entry says "No statement here rests on them" (line 1006).
- The constant appears only in the Check "The threshold is genuine" of 12.1 (line 873).

I did not take the reviewer's wording word for word. It had Part VIII taking (NS) as a hypothesis, but Part VIII's classes are (PC), (OL), (SR) and (CS) (its Conventions, line 21). Part VIII names (NS) only in that comparison, and takes (PC) and (CS) in 11.x and 13.1–13.2 (lines 812, 836, 889, 908).

Recomputed: at shrink 12a, Q = 24a and b = 96a. That gives 4096·96a = 393216a and 4Q + 1 = 96a + 1, so K is as stated.

## RT-NoPatchRuleByDiagonalizationPartIII~2b/C01 (small correction) — applied

Old → new:
- `PortMap.existsUnique_followsRule` drops `(hC : 1 ≤ C)`. Its docstring and the module docstring now say "every number `C`", adding that for `C = 0` every pick is the fallback and `f` is the identity.
- README 5.3: "Fix C ≥ 1" → "Fix C ∈ ℕ"; (a) "For every C ≥ 1" → "For every C ∈ ℕ … for C = 0 it is the identity. For C, Q ≥ 1 it is therefore a merging round". The route gains the C = 0 sentence.

Evidence. With C = 0 the type `Fin 0` of trials is empty. So `Picked` can only take its first alternative, and every f(i) is i. The identity is a merging step with constant 0: it is idempotent, it moves no label, and 0·Q·wt ≤ load. 4.2(o) already says this.

I proved this case in a scratch Lean file. The `example` stating (∃! f, FollowsRule 0 Q p f) ∧ ∀ f, FollowsRule 0 Q p f → IsMergingStep 0 Q p f elaborates with no error. The scratch file is outside the package and `Suggested.lean` has no `example`.

Of the reviewer's two options I dropped the hypothesis rather than keeping it as a convention, because the theorem holds without it and it is a headline.

Pattern. I searched the README for "C ≥ 1" and changed the places that bounded the number of trials:
- the Summary sentence (with "for C, Q ≥ 1" now on the round clause, since the rounds of EdgeSeparatorsOfMinorSparseGraphs §8.1 have C, Q ≥ 1);
- the opening of Layer 5;
- 5.1 ("Fix C ∈ ℕ"; (a) and (b) hold vacuously at C = 0);
- Scope and ownership.

I left two places alone:
- 4.2(o) already states C, Q ≥ 1 for rounds.
- The supplier-contract line "C, Q ≥ 1 (4.2, 5.3)" describes the rounds of EdgeSeparatorsOfMinorSparseGraphs §8.1, which is still right.

## RT-NoPatchRuleByDiagonalizationPartIII~2a/N01 (format note) — applied

Old → new, the Check "Connectedness is needed" of 3.2: "… since w contributes 1 − 2 + 1 = 0 to #V − E + F₀." → "… to #V − E + F₀: the roots are the marked dart and one dart of each face cycle without a mark, and the counted darts the marked one and one dart of each edge, so the count of 3.2 reads #V − E + F₀ = 1 here, the form of NoPatchRuleByDiagonalizationPartII §2.3(c)."

Computed for the counts:
- Roots: 1 at v, whose one face cycle ends at the mark (v, 0), plus 1 at w, whose cycle (w,0) → (w,3) → (w,2) → (w,1) has no mark. That is 1 + F₀ with F₀ = 1.
- Counted darts: (v, 0) plus one dart of each of w's 2 edges, so 1 + E.
- The count is (1 + F₀) + #V = (1 + E) + 1, which holds exactly when #V − E + F₀ = 1. Here 2 − 2 + 1 = 1.

PartII §2.3(c) (head 43e69c7) has "#V − E(G) + F₀ = 1". The citation is prose in a Check, not a need.

## RT-NoPatchRuleByDiagonalizationPartIII~2b/N01 (format note) — applied

Old → new:
- 4.1: "beside its §4.3" → "beside NoPatchRuleByDiagonalizationPartII §4.3".
- Downstream consumers, first bullet: "of its §4.1", "(its §4.3)", "(its §5.2)" → "of NoPatchRuleByDiagonalization §4.1", "(NoPatchRuleByDiagonalization §4.3)", "(NoPatchRuleByDiagonalization §5.2)".

I checked the ids at their heads. NoPatchRuleByDiagonalization (665c444) has §4.1 "The seven classes", §4.3 "The four inputs" (with (I2_φ)) and §5.2 "The patch rule fails in every reading". PartII has §4.3 "The class (SR)" in Layer 4 "Sparse minors".

Pattern: a search for "its §", "their §" and "its Layer" finds no other occurrence.

## RT-NoPatchRuleByDiagonalizationPartIII~2b/N02 (format note) — applied

Old → new:
- 5.3: "f(i) is picked (5.2) from the targets of i for the predicate" → "… from the targets of i, with fallback i, for the predicate".
- 7.1: "κ(h) is picked (5.2) from θ(h) for the predicate" → "… from θ(h), with fallback i, for the predicate".
- 5.2 names the role: "For i ∈ [M]" → "For a *fallback* i ∈ [M]".

The library uses i as the fallback in both places:
- `Rule` has `Pick i (targets G p i) …` (OAI26lib SeparatorDecision line 153).
- `Check` has `Pick i (targetsOf a) …` (OAI26lib SeparatorRound line 62).

`PortMap.FollowsRule` has `Picked i q …`, and its docstring and that of `Picked` already say "with fallback `i`".

## Checks

- **Elaboration.** `lake env lean packages/NoPatchRuleByDiagonalizationPartIII/Suggested.lean`, run from the content checkout, gives seven warnings "declaration uses `sorry`" (lines 249, 255, 264, 302, 349, 362, 371) and no error.
- **Binders.** I put `#check @name` for all 33 declarations in one scratch copy and elaborated it once. Every type is as in the previous round except `PortMap.existsUnique_followsRule`, which is now `∀ {V} (G : PortMap V) [Fintype V] {M} (C Q : ℕ) (p : V → Fin M), (∃! f, G.FollowsRule C Q p f) ∧ ∀ f, G.FollowsRule C Q p f → G.IsMergingStep C Q p f`. That matches README 5.3(a), "for every C ∈ ℕ". No declaration lost a binder its statement needs.
- **Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 90 roadmaps, 376 edges, 0 problem(s)
```

The first run of this round printed "91 roadmaps, 376 edges, 0 problem(s)". The count of roadmaps changed between the two runs, with no edit of mine to the merge order or the tooling. Neither run reports a problem.

- **Section check** (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
sections: 0 finding(s) against ad6fdf356b4b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- **Full gate on a scratch copy** of the README, `Suggested.lean` and `metadata.toml`: every check is 0, including latex, residue, readme-ids-missing, statement-hygiene, imports, layer-ids and depcheck. The only failure is `git=1` ("not a git repository"), which comes from the scratch copy having no repository.
- No gate failures were listed for this round.
- `additions.json`, `design/plan.json`, `sources.toml` and `metadata.toml` are unchanged.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.2 (Check, prose) | NoPatchRuleByDiagonalizationPartII §2.3(c) | yes (head 43e69c7) | yes | the disc criterion as #V − E(G) + F₀ = 1 with the order condition |
| 4.1 (where it belongs, prose) | NoPatchRuleByDiagonalizationPartII §4.3 | yes (head 43e69c7) | yes | Layer 4 "Sparse minors"; its Comparison reads k-sparseness as minor-sparseness |
| 5.3 | EdgeSeparatorsOfMinorSparseGraphs §8.1 | yes (head 35a6ed3) | yes | unchanged *Needs:*; rounds with C, Q ≥ 1, which is why the round clause of 5.3(a) now says C, Q ≥ 1 |
| Downstream consumers | NoPatchRuleByDiagonalization §§4.1, 4.3, 5.2 | yes (head 665c444) | yes | the classes; (I2_φ) among the four inputs; the failure of the patch rule |
| Downstream consumers | NoPatchRuleByDiagonalizationPartVIII (consumer) | yes (head 843b75d and board package) | yes | (PC) and (CS) as hypotheses (11.x, 13.1, 13.2); comparison of §§2.4, 3.4, 7.4; constant at shrink 12a in the Check of 12.1 |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.3(a) at C = 0 | M = 0; M = 2 with any p, Q | `Fin 0` trials, so every pick is the fallback and f = id; identity: f∘f = f, no moved label, 0·Q·wt = 0 ≤ load; M = 0: one map | holds (scratch proof elaborates) | hypothesis dropped |
| 5.3(a) round clause | C = 0, Q = 1 | EdgeSeparatorsOfMinorSparseGraphs §8.1 rounds need C ≥ 1, so no round with C = 0 | "for C, Q ≥ 1" needed | clause reworded |
| 5.3(a) at C = 1 | path a – b – c, Q = 1 | loads 2, 3, 2; 2 < 1·1·1 fails; empty block: 0 < 0 fails | identity, as the Check says | none |
| 5.1 at C = 0 | w = (1, 3) | no trial: (a) vacuous; (b) needs 4 < 0·w(x), never | holds | "Fix C ∈ ℕ" |
| 5.2 with fallback | C = 0; q(0) = 2, q(1) = 3, P true at both | pick i; pick 2 | holds | wording |
| 7.1 pick | absent block i | header (i, 0, 0, (i, …, i)); the predicate load < 1024·Q·0 fails at every k, so κ = i, the fallback | agrees with its Check | wording |
| Summary rule sentence | C = 0; C = 4, Q = 1 on the path | identity; f = (1, 1, 1), a round with constants (4, 1) | agrees with 4.2(o) and 5.3 | reworded |
| 3.2 Check count | v with four stubs and terminal 0; w with 0–2 and 1–3 paired | roots 1 + 1; counted 1 + 2; 2 + 2 = 3 + 1; #V − E + F₀ = 2 − 2 + 1 = 1 | holds | sentence extended |
| Part VIII bullet | K at shrink 12a | 4096·96a = 393216a; 4·24a + 1 = 96a + 1 | holds | reworded |

## For the maintainer

- **Changed signature.** `PortMap.existsUnique_followsRule` no longer takes `hC : 1 ≤ C`. I searched the open heads and the board's packages for it by name, and no other roadmap cites it. No section id changed.
- The `## For the human reviewers` sections of both passes (licence questions) required no change.
- **Ownership.** Nothing new was stated, so no new ownership search was needed. The only addition record is still 4.1 as a section of this roadmap.

## Beyond the filed text

- 5.3(a) now covers every C ∈ ℕ. The filed form at 1024 trials (5.3(b)) is unchanged and is the instance C = 1024.
- The 3.2 Check names NoPatchRuleByDiagonalizationPartII §2.3(c).

## Doubts about the filed text

None.

## Filed text

| Filed | README | Status |
| --- | --- | --- |
| §7(a)–(c) (quantiles, picks, the rule at 1024 trials) | 5.1, 5.2, 5.3(b) | reworded: picks name i as the fallback; the general form 5.3(a) now holds for every C ∈ ℕ (an added target), and the filed form at C = 1024 stays as 5.3(b), unchanged |
| §8(a) (the round system: κ picked from θ) | 7.1 | reworded: "with fallback i" added, as in the filed definition of picks |
