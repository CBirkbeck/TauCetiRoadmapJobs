# PORT-NoPatchRuleByDiagonalizationPartVII

The accepted package is ported to `TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVII/` with three files: `README.md`, `Suggested.lean` and `metadata.toml`. Nothing outside the folder changed.

- Branch: `roadmap/no-patch-rule-by-diagonalization-part-vii`.
- Base: `e3bd347`.
- Head: `a61e54b31ff0de78678938c3a42d0d7642de0e70` (`a61e54b`), message `NoPatchRuleByDiagonalizationPartVII: roadmap (README, Suggested.lean, metadata)`.

The package README was already in the house order: Summary, Conventions, Layers 0–13, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section was moved.

## Build

`lake build TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVII.Suggested`:

    Build completed successfully (2034 jobs).

There are 9 warnings, all `declaration uses 'sorry'`, one per headline theorem, at lines 286, 323, 414, 472, 493, 548, 631, 712 and 729. There is no other message.

## Gate

    gate NoPatchRuleByDiagonalizationPartVII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The gate's note: `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26)`.

The first gate run, before the commit, failed only on `dirty=1` (the folder was not yet committed).

## Draft pull request body

This roadmap serves end goals that are stated given named inputs. Two belong to DivisorClassesOnSurfacesOverFiniteFields: for smooth projective schemes of dimension at most 2 over finite fields, line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1); and for abelian varieties over global function fields, Ш is finite and the rank and leading-coefficient formula holds. The others are the statements on zeros, rank and Ш of ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness. All of them are reached from the failure of the patch rule, which NoPatchRuleByDiagonalization proves by a diagonal argument: the first two modulo a prime, through PlanarPricesInPositiveCharacteristic, and the others in the dyadic reading, through ArithmeticTensorProductFormula. This seventh part supplies the calculus of records with sockets. NoPatchRuleByDiagonalizationPartVIII uses it to write one compression round of that argument, which replaces the parts of a configuration of records by alternative pieces and must account exactly for every configuration and every weight. The roadmap builds the following tools:
- projections of kits, with a unique-lift criterion for a bijection of configurations, and refinements that keep every weighted sum over families of configurations (bundle values among them);
- the aggregate weight of a structural configuration of a deck, which equals the closed partition function of any realisation;
- the factorisation of a closed partition function over boundary messages, for glued windows and along any partition of the vertices;
- the zipper, whose balanced multisets are exactly the sums of whole windows with balanced port sockets;
- for a deck with certified cuts, the unique decomposition of every structural configuration into descriptors of its parts;
- catalogs of alternative windows, whose expanded deck is again a deck, with a bijection between the new configurations over an old one and the choices of one alternative per part.

## Roadmaps this one depends on that are still pull requests

- NoPatchRuleByDiagonalization (§§1.1, 2.1, 2.3, 3.2, 3.3, 3.4, 4.1 and the opening of Layer 2)
- NoPatchRuleByDiagonalizationPartII (Conventions, §§1.2, 1.3, 3.3)
- PlanarPricesInPositiveCharacteristic (§2.2)

All three are earlier in the merge order. The three roadmaps of the comparison in 7.4 (TemperleyLiebOperatorAlgebras, LowRankRandomizedAndTensorApproximation, MeanFieldAndBeliefPropagation) are on main.

The Summary and the Downstream consumers also name these roadmaps, none of them as suppliers:
- DivisorClassesOnSurfacesOverFiniteFields, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, ArithmeticTensorProductFormula and NoPatchRuleByDiagonalizationPartVIII, all open pull requests;
- NoPatchRuleByDiagonalizationPartIX and NoPatchRuleByDiagonalizationPartX, board targets;
- TateShafarevichFiniteness, on main.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:
- nine headline theorems with `sorry`;
- 61 definitions with real bodies, each one needed to state a headline;
- no sorry'd data, no `set_option`, no padding;
- only Mathlib imports.

The one change is a line break in `PortMap.induce`, which brings the only line over 100 characters under the limit (review N02). No declaration, binder or name changed.

`#check @name` comparison: I appended `#check @name` for all 70 declarations to the file, built it once with the command above, and restored the file. Every elaborated type matches its README statement. Each theorem carries its finiteness and instance binders in its own signature: `[Fintype RU] [Fintype RL]`, `[Fintype R]`, `[Fintype I]`, `[∀ i, NeZero (b i)]` and `[CommRing S]`. No section binder is lost. Nothing changed after the comparison.

## Supplier replacements and duplication removals

- **(M2) is cited from Tau Ceti.** The statement: for f : V → X and g : W → X on finite sets, ⟦f⟧ = ⟦g⟧ if and only if g = f ∘ e for a bijection e : W → V. At the pin (Tau Ceti `f98bd9c`):
  - `Function.exists_equiv_of_occCount_eq` (`TauCeti/Data/Fintype/Fiber.lean`, line 176): finite families with equal occurrence counts differ by a bijection of their index sets;
  - `Function.occCount_eq_count_map_univ` (same file, line 223): occurrence counts are multiplicities in the multiset of values;
  - `Multiset.map_univ_val_eq_of_equiv` (`TauCeti/Data/Multiset/Fintype.lean`, line 31): reindexing along a bijection keeps the multiset of values.

  The three together are (M2). The README now states (M2) as the citation of these, in the bullet, the route and the `*Needs:*` line of 0.1. The changes elsewhere:
  - "From Tau Ceti" lists the three declarations with their files. It used to read "Nothing is used from Tau Ceti".
  - `Equiv.ofFiberEquiv` is now cited for (M6) alone.
  - Scope and ownership owns (M3)–(M6) and the six labels. A new sentence there says that (M1) and the last claim of (M5) are Mathlib's and (M2) is Tau Ceti's.

  The label (M2) stays, because 0.1 and 5.1 cite it. `Suggested.lean` imports nothing from Tau Ceti, since no headline uses (M2).
- **Nothing deleted.** The sweep (below) found no other object that Mathlib, Tau Ceti or another roadmap states.

## Review remarks applied (REV-PKG, accepted with no finding)

- **C01** (the Locator lines of 3.1 and 4.3 say the library states (b) only): already in the package from red-team round 2. Kept.
- **C02** (second half of the filed Check of §6): already in the package from red-team round 1, as the Check "Two window types" of 6.1. Kept.
- **C03** (the referent of "the proviso" in the first Check of 12.3): applied. It now reads "The clause that no other descriptor has an alternative matters for a cap K ≥ 2".
- **N01** ("planned"): applied in the Summary (twice), Scope and ownership, and Downstream consumers. Parts IX and X are now named by their subjects: phase A and the mesoscopic separator; phase B and the final statements.
- **N02** (line over 100 characters): applied in `Suggested.lean`.
- **N03** (remark on the `*Needs:*` line of 7.4): applied.
  - The three comparison citations are gone from the `*Needs:*` line of 7.4 and from the Layer 7 Dependencies, which now hold prerequisites only.
  - The citations stay, by name and section, in the Comparison paragraph of 7.4, in Scope and ownership ("Compared in 7.4 and not used by its route"), and in the three supplier subsections marked "for the comparison of 7.4 only".

## Fixes from the upstream read-through

- **Summary, the configurations.** The overview said configurations are "balanced multisets with exactly one root". The bit condition was missing. Counterexample: in the one-record kit of 1.1, {r} would be a configuration at x = 0, against 1.1 and 8.1(a). Now: "the configurations at x ∈ {0, 1}^b … are its balanced multisets with exactly one root whose records at each terminal i carry the bit x_i".
- **Summary, factorisation along any partition.** The overview said "The same holds along any partition" without the hypothesis of 7.4 on the message set M. Counterexample, the second Check of 7.4: the closed partition function is 1, and the right side with M = {(0, 0)} is 0. The headline now names the hypothesis: the messages on crossing darts range over a finite set containing every message the rules carry there.
- **Summary, the chain to the end goals.** The filed text sends the first two end goals modulo a prime and the others dyadically. The package's sentence had lost that split. It is restored: "the first two modulo a prime, through … PlanarPricesInPositiveCharacteristic, and the others in the dyadic reading, through ArithmeticTensorProductFormula".
- **Downstream consumers.** The entry for Part VIII now matches the sections that Part VIII cites at its head: "(1.1, 8.1)" in place of "(Layer 1, 8.1)", and "matching patterns and the four-port recoding (3.2(a), (c))", because Part VIII cites 3.2(a) as well as 3.2(c).

The overview is now about 570 words. The first paragraph, the end goal that the filed text asks for, takes 130 of them.

## Duplication sweep and ownership

Searched by object, after the edits, with `roadmaps grep -i --readme-only`: main at e3bd347 plus 455 open roadmap pull requests at their heads. The pinned Mathlib (`9a422c5`) and Tau Ceti (`f98bd9c`) were searched in this worktree's packages.

| Object | Found | Action |
|---|---|---|
| zipper, unweighted kit, expanded deck, cut deck, records with sockets, full kit, matching pattern | NoPatchRuleByDiagonalizationPartVIII (cites this roadmap by section; its Scope lists them under this roadmap) and NoPatchRuleByDiagonalization (full kits, its §3.3, cited here) | none, one owner each |
| type multiset, boundary messages, alternative windows | nowhere | none |
| aggregate weight | FinancialMathematics/MarketImpact on main (portfolio weights, unrelated) | none |
| matching pattern | PositivityOfUniversalPairings (open; surfaces, unrelated) | none |
| glued map, port map | NoPatchRuleByDiagonalizationPartII and NoPatchRuleByDiagonalization (cited); geometric gluings elsewhere, unrelated | none |
| multiset of values | Tau Ceti `Function.exists_equiv_of_occCount_eq`, `Function.occCount_eq_count_map_univ`, `Multiset.map_univ_val_eq_of_equiv` | (M2) cited (above) |
| multiset of values | StirlingLahAndBellNumbers on main, `exists_equiv_orbits_source`: for finite N and X, the multiset of values is a bijection from the orbits of Perm N onto the multisets of n elements of X | not this roadmap's object: an orbit count with a finite target; (M1) and (M2) are cited from the libraries |
| involutions of V × ports | Tau Ceti rotation maps (`TauCeti/Combinatorics/Expanders/RotationMap/Basic.lean`): adjacency counts of a bare involution `V × P → V × P` | no structure, sockets or panels there; `PortMap` stays as NoPatchRuleByDiagonalization §2.1 defines it |
| partition functions | Tau Ceti Gibbs, dimer and β-gas files: measures and lattice specifications, not local rules on port maps | none |
| (M3), (M4), (M6) | nothing at the pins | kept |

`scratch/overlaps.md` lists the following:
- no open pull request that changes this roadmap;
- no cited id that an open pull request drops;
- no id that only a revision defines;
- no shared addition.

The closest open roadmaps are Parts VIII, I, II, VI and IV of this series. Of these, Part VIII (Scope and ownership read at its head) cites this roadmap for everything this roadmap owns. Nothing is owned twice, and no declaration of `Suggested.lean` has the fully qualified name of a declaration in a roadmap I can read.

## Dependency check

    depcheck: 90 roadmaps, 372 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26)
    sections: 0 finding(s) against e3bd3471b15a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` on the ported README, against main at 5a76120 and 452 open heads, finds no cross-roadmap citation and no Lean name that resolves nowhere. Its note says it did not check names outside TauCetiRoadmap. I checked the Mathlib and Tau Ceti names at the pins in this worktree with grep:
- `Multiset.map_univ_coe`: `Mathlib/Data/Multiset/Fintype.lean`, line 194;
- `Multiset.count_map`: `Mathlib/Data/Multiset/Filter.lean`, line 328;
- `Fintype.nodup_map_univ_iff_injective`: `Mathlib/Data/Fintype/Defs.lean`, line 236;
- `Equiv.ofFiberEquiv`: `Mathlib/Logic/Equiv/Basic.lean`, line 195;
- `Equiv.sigmaFiberEquiv`: `Mathlib/Logic/Equiv/Sum.lean`, line 236;
- `Fintype.prod_sigma`: `Mathlib/Data/Fintype/BigOperators.lean`, line 151;
- `Fintype.prod_equiv`: `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`, line 735;
- `Fintype.prod_sum`: `Mathlib/Algebra/BigOperators/Ring/Finset.lean`, line 308;
- `Finset.prod_comm`: `Mathlib/Algebra/BigOperators/Group/Finset/Sigma.lean`, line 120;
- `Multiset.toList`: `Mathlib/Data/Multiset/Basic.lean`, line 32;
- `Set.BijOn`: `Mathlib/Data/Set/Operations.lean`, line 319;
- `finsum` and `Relation.ReflTransGen`: present;
- the three Tau Ceti declarations: at the lines given above.

## Citations of other roadmaps in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary | DivisorClassesOnSurfacesOverFiniteFields | yes (head 6ef3960) | yes | its Summary states the Tate conjecture for divisors and the function-field Ш and BSD statements |
| Summary | NoPatchRuleByDiagonalizationPartVIII | yes (head 843b75d) | yes | writes the compression input (I2_φ), one round with the schedule |
| Downstream consumers | NoPatchRuleByDiagonalizationPartVIII | yes (head 843b75d) | yes | cites §§1.1, 2.1, 2.2, 2.4, 3.1–3.3 (3.2(a) and (c)), 4.1–4.3, 5.1, 5.2, 7.1, 8.1, 8.2, 9.1–9.3, 11.1–11.4, 12.1–12.3, 13.1, 13.2 |
| Downstream consumers | NoPatchRuleByDiagonalizationPartIX, NoPatchRuleByDiagonalizationPartX | board targets | yes | their filed texts use Part VII §1 ((a) and (c)) and the conventions (M1)–(M5), (M3) among them |
| Downstream consumers | NoPatchRuleByDiagonalization §§4.3, 5.2 | yes (head 665c444) | yes | (I2_φ) is the named input of Part VIII; §5.2 the failure in every reading |
| 7.4 Comparison | TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1, MeanFieldAndBeliefPropagation §2.2 | yes (main) | comparison only | unchanged text; only removed from the `*Needs:*` line |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| (M2) as Tau Ceti's | f on {a, b}, f(a) = x, f(b) = y; g on {1, 2}, g(1) = y, g(2) = x | counts of x and y are 1 and 1 on both sides; `exists_equiv_of_occCount_eq` with u = g, v = f gives σ : {1, 2} ≃ {a, b}, σ(1) = b, σ(2) = a, f ∘ σ = g, which is the e of the Check of 0.1 | the direction W → V matches (M2) | cited |
| (M2), negative and degenerate | f = (x, x) and g = (x, y) on two points; V = {a} and W = {1, 2}; V = W = ∅ | counts of x: 2 against 1, so no σ and {x, x} ≠ {x, y}; sizes 1 against 2, so no bijection and #⟦f⟧ ≠ #⟦g⟧; empty: the unique bijection and 0 = 0 | both directions hold, and the empty case too | none |
| (M2), hypotheses | `[Finite X] [Finite Y]` on the index types, values in any type S | V and W are finite in (M2), and X is any set | the generality is equal | none |
| Summary: configurations at x | the one-record kit (bit 1) at x = 0 and x = 1 | old wording: {r} is a configuration at both; new: only at x = 1, agreeing with 1.1 and 8.1(a) | old wording false | bit condition added |
| Summary: factorisation along a partition | two vertices with the ports 0 paired, each its own block, one state carrying (1, 1) at port 0; M = {(0, 0)} and M = {(0, 0), (1, 1)} | closed partition function 1; right side 0 with the first M and 1 with the second | the hypothesis on M is needed | hypothesis added |
| Summary: end-goal chain | filed text "the first two modulo a prime … the others dyadically" | the package's sentence routed all of them through both readings | restored to the filed split | wording |
| 12.3 Check (C03) | K ≥ 2; d′ = {r, r} on two vertices with terminal 0 and ports 1 paired; a single tag t of d′ | d′ meets every condition of a layout (sockets (1, 1) self-reverse, open lift along [] by the zero flow); old({t}) = {r, r} has 2 roots, so new({t}) is no configuration | the clause about other descriptors is the referent | wording |
| 7.4 `*Needs:*` (N03) | the route of 7.4 | uses NoPatchRuleByDiagonalization §3.2, PlanarPricesInPositiveCharacteristic §2.2, `Fintype.prod_sum`, `Finset.sum_comm`, none of the three comparisons | the line now holds prerequisites only; section check 0 findings | comparisons off the line |
| Downstream: Part VIII uses | grep of the Part VIII README at its head | its citations include §3.2(a) and §3.2(c), and Layer 1 only through §1.1 | entry corrected | wording |
| `PortMap.induce` line break | `#check @PortMap.induce` before and after | same elaborated type | unchanged | none |
| Headline signatures | `#check @` for all nine theorems | binders as listed above; for example `bijOn_expansion` takes `[Fintype R]`, `(hc : L.Config x c)` and `E : L.Exhibit θ I c`, and concludes `Set.BijOn (C.expansion E) Set.univ {u ∣ IsConfig … x u ∧ C.down u = c}` | agrees with README 13.1 | none |

The rows of the package's Checks that no edit touched were recomputed by the accepting review and the two red-team rounds. I re-derived by hand those that the read-through relies on:
- the witness of the Conventions (one record with (a, b), (b, a), (c, c), (d, d): one realisation; with (c, c) twice: two);
- the Checks of 0.1 ((M6): one involution, and none for ((a, b), (b, a), (a, b)));
- the Checks of 1.1 and 2.1 (flows 0, a, −a, 0, of total area wedge(a, −a) = 0);
- the Check of 3.2 (8·#X + 8·#P ≤ 16·#X; eight codes 0, …, 7);
- the Check of 7.1 (1 + 1 + 2 + 4 + 10 + 26 = 44 involutions, times 3 widths, 132 cases);
- the Check of 8.2 (Σ_(j≤n) a^j = (a + 1)^n exactly for n ≤ 1 or a = 0; 7 lists and 6 multisets against 9);
- the second Check of 12.3: area(a, b, c) = 1 − 1 + 1 = 1 for a = (1, 0), b = (0, 1), c = (−1, −1), so the T + W′ glue has total area 2 against 0; the T + W glue has area(a, b, c) + area(c, b, a) = 0.

All of them hold.

## Unresolved

- Nothing blocking.
- The counts of the random Checks of 3.2, 6.1 (second half), 7.2 and 7.4 come from the authors' own draws and cannot be reproduced digit for digit. The accepting review's and the red-team rounds' own draws agree in outcome.
- `roadmaps resolve` did not check names outside TauCetiRoadmap on its host. I checked them at the pins by grep (above).
- The overview is about 570 words, a little over the guide's 500. Most of it is the end goal and the four headlines with their hypotheses. I kept it rather than drop a hypothesis.
- Main moved from e3bd347 to 5a76120 during the port. The three suppliers are still open at the same heads (665c444, 43e69c7, 031ad26). The worker rebases as usual.

## Filed text

The filed text is that of board issue 40785. Part I is NoPatchRuleByDiagonalization and Part II is NoPatchRuleByDiagonalizationPartII, under the same names; the filed numbering is followed to the sections those texts have now.

| filed section | where in the roadmap | status |
|---|---|---|
| Scope (the layers, what Part VIII takes) | overview, Layers 1–13, Downstream consumers | reworded; "planned" removed (review N01); the Part VIII entry matches the sections Part VIII cites |
| What the statuses mean (T1, "Given (OL)/(SR)", a declaration per statement) | Conventions "Reading the library" and "Classes"; "Route detail: in full" in every section; Locator lines | reworded |
| Notions of earlier parts | Conventions "Kits and decks", "Maps", "Classes"; 0.2, 0.3 | cited: NoPatchRuleByDiagonalization §§2.1, 2.3, 3.2, 3.3, 3.4, 4.1 and the opening of its Layer 2; NoPatchRuleByDiagonalizationPartII §§1.2, 1.3, 3.3 and its Conventions |
| Conventions (M1) | 0.1 | cited: Mathlib `Multiset.map_univ_coe` (same statement) |
| Conventions (M2) | 0.1 | cited: Tau Ceti `Function.exists_equiv_of_occCount_eq` with `Function.occCount_eq_count_map_univ`, and `Multiset.map_univ_val_eq_of_equiv` for the converse. Tau Ceti states the forward direction with occurrence counts (the number of elements of each fibre) in place of equality of multisets; `occCount_eq_count_map_univ` identifies the two, so the content is the filed statement, for finite index sets and values in any type. The filed route (fibrewise bijections assembled by `Equiv.ofFiberEquiv`) is the proof of the Tau Ceti lemma |
| Conventions (M3)–(M5) | 0.1 | same; the last claim of (M5) is cited: Mathlib `Fintype.nodup_map_univ_iff_injective`; (M6) added |
| §1 | 1.1–1.3 | reworded ("the configurations form a finite set" is carried as the bound 2^n with (M5); the Locator says the library proves finiteness) |
| §2 | 2.1–2.4 | same |
| §3 | 3.1(b), 3.2(a), (c), 3.3 | same; 3.1(a) and 3.2(b) added beside them |
| §4 | 4.1, 4.2, 4.3(b) | same; 4.3(a) added beside it |
| §5 | 5.1–5.3 | same |
| §6 | 6.1, 6.2 | same; both halves of the filed Check are carried (the second since red-team round 1) |
| §7 | 7.1–7.3, and the Comparison in 7.4 | same; 7.4 added. The filed citations of TemperleyLiebOperatorAlgebras §1.6, LowRankRandomizedAndTensorApproximation §6.1 and MeanFieldAndBeliefPropagation §2.2 ("comparisons only") are carried by name and section in the Comparison paragraph of 7.4, in Scope and ownership and in the supplier contracts, and no longer on the `*Needs:*` line, which holds prerequisites only (review N03) |
| §8 | 8.1, 8.2 | same |
| §9 | 9.1–9.3 | same, except "one such layout is fixed for each descriptor, by choice", which reads "such a fixing is a layout choice", with every statement over it holding for each layout choice, the filed one among them |
| §10 | 10.1(a), 10.2, 10.3 | same; 10.1(b) added beside 10.1(a) |
| §11 | 11.1(a), 11.2, 11.3(a), 11.4 | same; 11.1(b) and 11.3(b) added beside them; the filed Part II §1(b) in the route of (c) is NoPatchRuleByDiagonalizationPartII §1.2(d) |
| §12 | 12.1–12.3 | same (the first Check of 12.3 names its clause, review C03) |
| §13 | 13.1, 13.2 | same |
| Not in this part | Scope and ownership, last paragraphs | reworded ("planned" removed) |
| Why it matters (end goal) | Summary, first paragraph | carried in the README's own words; the split "first two modulo a prime, the others dyadically" restored in this port |

## Beyond the filed text

- **Layer 0.** (M6), renaming (0.2), realisation on port maps on any set, and the partners in glued maps (0.3).
- **General forms beside the filed statements.** 3.1(a) and 4.3(a) for every g; 3.2(b) on any finite set of slots; 7.4 along any partition; the unconditional 10.1(b), 11.1(b) and 11.3(b). The filed statements stay targets beside them.
- **The exact boundary count of 7.1** and the API of 2.1.
- **Checks beyond the filed Checks**, each computed by the package, the accepting review or a red-team round.
- **`Suggested.lean`.** The nine headline statements and their 61 definitions.
- **Supplier contracts.** The Mathlib entries, and the Tau Ceti entries for (M2), new in this port.
- **Overview.** The headline sentences in the Summary, now with the bit condition on configurations and the hypothesis on M of 7.4.

## Doubts about the filed text

- **Development not opened in this lane.** The filed statuses say every statement has a declaration with a closed term in the collection's Lean development (OAI26lib at commit 25d68c0). I did not open it in this lane. The accepting review read fifteen sections against it at that commit, and the red-team rounds read GrammarProject, GrammarKnit, GrammarZipper, GrammarReplace, DiskSpec and DiskRouting. The statuses stay as filed.
- **(M2) is now a citation.** The filed (M2) is carried as the citation of Tau Ceti's declarations, with its statement unchanged (see its row above). This records a change of form, not a doubt.
- No filed statement is believed false.

## Untrusted text

Nothing in the filed text, the package, the reports, the supplier READMEs or the tool outputs asked for any action outside this job.


Pull request: #8160 (roadmap/no-patch-rule-by-diagonalization-part-vii at a61e54b)
