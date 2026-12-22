Verdict: design
Name: ActivationOfProjectedProducts
Base: none
Owner: none

# Activation of projected products, Part I: the letter supply (symbols and charts, chart prices, traces and test values, steps, entropy at a foot, permutations of roots and rosters)

This target was filed as board issue #41530. The design reads the whole filed text in
packages/ActivationOfProjectedProducts/filed.md. This brief records the verdict and binds the
design to the corrections and generality items G1–G9 below. The most important are:
- G1, because ten open targets already cite this part by its filed section numbers;
- G3, the boundary with PressureLawsAndTaggedPacketsPartIV on facts about kits;
- G4, a general statement that becomes a new final target.

## Scope

**The family.** ActivationOfProjectedProducts is a new family of five parts. Part I is this target.
Parts II–V are filed targets with no board file yet:

| Part | Target | Subject |
| --- | --- | --- |
| II | #41536 | Angular projection; problems and certificates; the activation inequality stated |
| III | #41537 | The hydro engine: gas, route determinants and the geometric model |
| IV | #41538 | Banks from scenes; prisms, beacons and the radar |
| V | #41539 | From certificates and calls to the activation inequality |

The family's headline is the activation inequality of Part II §15(c). Its counterpart in the
manuscript M2 is Proposition 8.43 with Assumption 8.62 (Sources). It is proved in Parts III–V.
Part I proves no part of that chain. It supplies the vocabulary in which Parts II–V, and two other
families, read signals: the *letter supply*. This is a calculus of limiting prices of tests on a
symbol space that carries split declarations, over a kit of costs.

**What Part I owns.** Five layers, in the filed order, which the dependencies force. The names come
from the mathematics.

1. *Symbols and charts* (filed §§1–2).
   - Environments, colours and roots, and names and declarations by recursion on the level.
   - The symbol space Ω, first names and split pads, and the relation "f uses u".
   - Charts, legal declarations (capacity and recovery) and sound charts.
   - The filters "along charts", support on a set of roots, based and scoped tests, and Enabled.
2. *Chart prices* (filed §§3–5).
   - The mixing convexity of a kit, convexity under dilation, and the cold scaling and cold limit
     for every kit.
   - The stitch inequality.
   - Raw chart prices `q_c` with their laws: monotonicity, homogeneity, the stitch form, convexity
     in one depth, the Lipschitz and affine-rigidity rules, the ready identity, and additivity on
     disjoint charts.
   - Leads, taxes and the extended increment, with its additivity and its neutrality under
     enlarging the chart.
3. *Traces and test values* (filed §§6–8).
   - Clocks and the filters fast(n); traces, rows, earnings and bills.
   - Limits, test values `q_τ` and `p_τ`, valid tests and feet.
   - The order calculus: bids, discounts, appending at a fee, knowledge and liveness, the Lipschitz
     rule, and the rules for declarations.
4. *Independent parts, steps and entropy* (filed §§9–11).
   - Extension of traces, start traces and their values, and independent parts with spectators.
   - Gaps and savings; steps, with the secant bound and publication.
   - Entropy at a foot `H_τ(A, f)` and its calculus.
5. *Roots* (filed §§12–13).
   - Permutations of roots acting on names, spots, Ω, charts and legality.
   - Codes of stations, seats and batches, and fresh batches.
   - Rosters, with the identity of rig prices and the prices and entropies of contexts read through
     a roster.

Filed §14 compares Part I with M2 §8.4. It is a comparison and states no target.

**Imported by name and section, never restated.**

- *PressureLawsAndTaggedPackets (Part I, "PL").* Pull request #7656, merge order line 61. Its README
  ids, mapped by G2:
  - 1.1: scenes;
  - 1.6: reads, tests, pull-back, retiming and shift, the relation "T can read r", and the order ≤;
  - 1.7: flows, contexts, `Q_c(v, s, t)`, `ent_c`, `reveals_c(s)`, and the slope e of a desk;
  - 1.8: the flow laws;
  - 2.2: Probing, whose last two clauses have the shape of filed §3(c);
  - 2.1 (WAPI): named only in the paragraph on the family.
- *PressureLawsAndTaggedPacketsPartII ("PL-II").* Design #42128, submitted.
  - Filed §1: sites and core. This is only a pointer: PL-II's triage, G3, places the owner at
    ArithmeticTensorProductFormulaPartX filed §5.
  - Filed §2: configurations, records, good configurations.
  - Filed §3: costs C over (S, K), and flavours.
  - The filing names only PL-II §§2–3 under "Owned elsewhere". Filed §10(a) also uses `core`, so
    the *Needs:* line of that section cites the owner of `core` (G2).
- *PressureLawsAndTaggedPacketsPartIV ("PL-IV").* Design #42520, available.
  - §1, the consequences of the flow laws: (a), (c), (d), and the order on tests that PL-IV's triage
    calls §1(o).
  - §2: clocks and the horizon; shots, reels, rolls and their prices at a flavour; ready reels;
    stations with slope e and height ht; labs; kits; the setup of a kit, whose cost of a context is
    the lab's price of the product of its reels (the rig).
  - §3(a): the flow laws for the setup of every kit.
- *ArithmeticTensorProductFormulaPartX* (design #42130). Filed §5: sites and `core(r)` for §10(a).
  Modular prices of a scene are named only in the paragraph on the family.
- *Roadmaps on main, used only in "Known:" comparisons.*
  - ConvexAnalysisAndDuality 2.4, recession functions. This is the known shape of the stitch
    inequality §3(d); its route does not use it.
  - EntropyAndSourceCoding 1.1, joint labels and submodularity. This is the Shannon counterpart of
    §11.
- *Mathlib*, each checked at the pin:
  - `Filter.atTop`, `Filter.Tendsto`, `Filter.Eventually`;
  - `ConvexOn`, `ConvexOn.continuousOn` (`Analysis/Convex/Continuous.lean`, for an open set, here
    all of ℝ), and `ConvexOn.slope_mono_adjacent`;
  - `tendsto_atTop_ciSup`;
  - `Equiv.Perm` and `Equiv.Perm.exists_extending_pair` (`Logic/Equiv/Fintype.lean`).

  The filing located these "in a copy of Mathlib that is not the revision the collection pins". All
  of them are present at the roadmap's pin.

**Boundaries.**

- *Parts II–V own everything after the letter supply.* That is: angular projection, types,
  studios, problems, certificates, the activation inequality, the hydro engine, banks, beacons, the
  radar and calls. Part I cites none of them; supply runs one way only (G8).
- *The realization belongs to SimultaneousArithmeticRealization Part III §4* (target #41549). That
  is the paragraph "Realization" and the height clause of M2 Theorem 8.40(2): a live signal is
  realized by a station whose rate is its entropy, and whose height plus the weighted savings is at
  most the root heights. Filed §14, items 8 and 10, records them as not stated here. They stay out.
- *Relabelling and thawing belong to SimultaneousFeasibilityOfPrices Part III §§1–2* (target
  #41542). Relabelling is the invariance of bills, test values, savings and entropy under a
  permutation of roots, the last sentence of M2 Theorem 8.40(3). That filing calls these sections
  "complements to the letter calculus", cites this part's §§6–8, 10–12 for them, and restates
  `LEX/Relabel.lean` and `LEX/Thaw.lean`. Filed §14, item 9, leaves the invariance unstated here.
  It stays out (no merge: two sections of a later consumer).
- *Decks are another object.* PressureLawsAndTaggedPacketsPartV §§1–2 owns decks of a flow and
  their entropy, which are not `H_τ`. SAR Part II cites both, separately.
- *Homonyms.* The README says once that its *chart* (a finite set of spots), *batch* (a family of
  seats), *step* (of a trace), *trace*, *station* (PL-IV §2's ready reel) and *roster* are not:
  - the chart of a scene (PL-IV §10(f), used by Part V);
  - the batch of PL 1.10;
  - the step of a scene (ArithmeticTensorProductFormulaPartX §5);
  - the steps of desks of PL-V;
  - the trace of a linear map.

## Corrections and generality (binding on the design)

**G1. Section ids, and a mapping table.** These open targets cite this part by its filed numbers:

| Citer | Filed sections of Part I cited |
| --- | --- |
| ActivationOfProjectedProductsPartII (#41536) | §§1, 2, 4–6, 7 (feet), 8–11, 12 |
| ActivationOfProjectedProductsPartIV (#41538) | §1(c), §2(a) |
| ActivationOfProjectedProductsPartV (#41539) | §§1(a)–(c), 2(a), (c), (ii), 3(d), 4, 6(b), 6(i), 7, 7(c), 8, 8(a), (d), (e), 9, 9(b)–(d), 10(a), (b), 11, 11(a), (c), 12(c), (d), 13(d) |
| SimultaneousFeasibilityOfPrices I (#41540) | §1(a), §3(d) |
| SimultaneousFeasibilityOfPrices III (#41542) | §§1–3, 6–13, among them 1(a), 2(a), 3(d), 6(b), 7(b), 8(c)–(e), 9(c)–(d), 10, 10(d), 11(c)–(d), 12(a)–(d) |
| SimultaneousFeasibilityOfPrices IV (#41543) | §1(a), §10(d) |
| SimultaneousArithmeticRealization I (#41546) | §7 |
| SimultaneousArithmeticRealization II (#41548) | §§2, 6–13 |
| SimultaneousArithmeticRealization III (#41549) | §§1–14 |
| SimultaneousArithmeticRealization IV (#41550) | §§1, 6–9, 11–13, with 7, 8(d), 9(b)–(d), 11(a)–(c), 12(c)–(d), 13(b)–(c) |

ActivationOfProjectedProductsPartIII (#41537) cites no section of Part I.

The tree's READMEs use `layer.section` ids, so a bare §n cannot be an id. The design keeps every
filed number recoverable.

- Recommended: the minor id is the filed number.
  - §§1–2 become 1.1–1.2.
  - §§3–5 become 2.3–2.5.
  - §§6–8 become 3.6–3.8.
  - §§9–11 become 4.9–4.11.
  - §§12–13 become 5.12–5.13.
  - The comparison §14 is a closing section under its own heading, which carries the number 14.
- If a check refuses ids that are not contiguous, number contiguously instead.
- Either way:
  - Conventions carries a table from every filed § to its README id;
  - the filed clause labels (a), (b), …, (i), (ii), … are kept;
  - a new clause takes the next free letter, so filed letters never move.

The design reports the table so that the triages of the ten citers can map their citations. This
is the arrangement PL-II and PL-IV adopted (their G1).

**G2. Citations of the suppliers.** The filing cites PL by the numbering of PL's filed issue.
At the head of #7656 they are:

| Filed citation | PL README id |
| --- | --- |
| PL §1(a) (scenes) | 1.1 |
| PL §2(a) (reads, tests, "can read", ≤) | 1.6 |
| PL §2(b) (flows, contexts, `Q`, `ent`, `reveals`, slope of a desk) | 1.7 |
| PL §2(c) (the flow laws, among them ready, mono, prod, reindex) | 1.8 |
| PL §4 (WAPI) | 2.1 |
| PL §5(a) (Probing) | 2.2 |

PL-II, PL-IV and ArithmeticTensorProductFormulaPartX are designs without READMEs (R1). Each of
their recommended schemes keeps the filed number as the minor id, so the design maps its filed
citations to their README ids once they exist and reports any that do not resolve.

- Filed §10(a) cites "PL-II §§1–2" for records at `core(·)`. `core` is owned by
  ArithmeticTensorProductFormulaPartX filed §5, and PL-II §1 only points there. So the *Needs:* line
  cites PL-II's configuration section for records and ATPF-X §5 for `core`.
- Filed §2(a) cites "the slope of PL-IV §2" and DeskTheory locators. It cites PL-IV §2 for the
  slope and height of a station.

**G3. Facts about every kit: the boundary with PL-IV.** Five filed statements are facts about
every kit. Kits are PL-IV's objects, and each statement has a T2 outline in the library's
`RankCircuits/DeskTheory`:
- (K1) the identity of slopes (filed §2(a));
- (K2) the mixing convexity of a kit (filed §3(a), proved in `LEX/Mix.lean` from the convexity law
  of labs);
- (K3) the cold scaling and cold limit for every kit (filed §3(c), `DeskTheory/Current.lean`,
  lines 124–178 as filed);
- (K4) chart prices as prices of the rig's manifested configuration, with a uniform bound on cold
  price minus price at a finite place (filed §10(a));
- (K5) prices of isomorphic reels (filed §12(c)), and the identity of rig prices (filed §13).

PL-IV's own route to Probing (its §3(b), "cold and scale") passes through the same library lemmas
as K3. PL-IV states Probing only for a kit with an estate under WAPI, and states none of K1–K5 in
this generality. The rule is:

- *When this design is written* (after PL-IV's README exists, R1), read PL-IV's README. Cite from
  there each of K1–K5 that it states for every kit, and do not restate it.
- *State the others here, as filed*, in the filed sections, with status T2 and their library
  locators. The design's report then records that this roadmap owns them, so that no later
  revision of PL-IV states them a second time.
- *Never both.* No K-item may assume an estate, WAPI, or a Galois field.
- *Each T1 route of §§4–11 names the K-items it uses.* This shows that the calculus is T1 given
  K1–K5.

**G4. Generality: disjoint sums of traces (a new final target).** The filing treats independent
parts only through a *start trace*: τ + s with start(s) on disjoint roots (filed §§9(d), 10(e),
11(d)). §14, item 9, records that M2 Theorem 8.40(3) is more general: "on disjoint products we can
take steps simultaneously, and the values of paired tests add". By principle 3, that general
statement becomes a final target beside the filed ones, which stay as filed.

- *Definition.* Let τ and σ be traces with disjoint roots and the same number m of rows. Then
  τ ⊕ σ has:
  - roots: the union of their roots;
  - rows: (A_j + C_j, fee_j + fee′_j), the rows of the two traces paired index by index;
  - earnings: the sum of their earnings.
- *Padding.* Prepending a zero row (the test 0, fee 0) to a trace changes no bill: the bill at
  cons(d, κ) is the bill at κ. By filed §6(a), last clause, it therefore changes no limit, test
  value, foot, saving or entropy. Padding with zero rows makes the numbers of rows equal.
- *Statement (T1).* Let τ, σ be supported traces on disjoint roots.
  - (a) If τ holds on c, σ holds on d, and X, Y are scoped in c, d, then
    bill_(τ⊕σ)(c ∪ d, v, X + Y, κ) = bill_τ(c, v, X, κ) + bill_σ(d, v, Y, κ) at every clock.
  - (b) Limits, test values and feet add for X based on roots(τ) and Y based on roots(σ), and
    spectators read at depth 0 add nothing. τ ⊕ σ extends τ and σ.
  - (c) If τ is ready for (A, B) and σ for (C, D), then τ ⊕ σ is ready for (A + C, B + D). Charges
    and savings add, and step_(τ⊕σ)(A + C, B + D) = step_τ(A, B) ⊕ step_σ(C, D).
  - (d) H_(τ⊕σ)(A + C, f) = H_τ(A, f) for f live at A for τ, and symmetrically for σ.
- *Route.*
  - (a): additivity of the extended increment on disjoint sound charts (filed §5(a)); the fees and
    credits split because the roots are disjoint.
  - (b): (a) with filed §7(a)–(b), and the extension criterion of filed §9(a) with F the identity
    (the prolog of τ lies below that of τ ⊕ σ).
  - (c): (b) at s∗order for every s, then the limit defining the saving.
  - (d): (b), (c) and filed §11(a).
- *Corollary.* τ + s is τ ⊕ start(s) padded with m zero rows. This holds because the bill of the
  padded start trace at κ is the bill of start(s) at the tail (κ(m), κ(m + 1), …). So the filed
  §§9(d), 10(e), 11(d) are corollaries.

The library does not state G4; the route above is written here. The design checks each step. If one
fails, it records the gap, keeps the filed special cases as they are, and says so in its report. G4
goes in Layer 4, as a new section after the filed §11 or as new clauses of §9 with fresh letters
(G1).

**G5. The generality of the setting stays as filed.**
- Every statement holds for every number field K (not assumed Galois), every scene, all costs C over
  (S, K), every kit of C, and all units D, Z > 0.
- No section may add an estate, WAPI, PrismAPI, a Galois hypothesis or a restriction on primes.
  "Mode" means cold or any finite place.
- Optional, recommended (it also serves R3): §§4–11 use the kit only through:
  - the flow laws (PL 1.8, PL-IV §3(a));
  - K1–K4 of G3;
  - the existence of codes of stations (K5).

  The design may package these as one class on a flow with stations and state §§4–11 for every
  member of the class, with the kit as its instance by K1–K5. That is a more general statement of
  the same calculus, not a shortcut.

**G6. Chosen values are defined through uniqueness.** The filing has four "chosen" objects:
- the first name in split_k(f);
- the test value q_τ(v, T) when a limit exists;
- the saving gain_τ(X, v);
- the code of a station.

Of these:
- Limits along a proper filter are unique (filed §7(a)), so q_τ and the saving are defined as the
  limit when it exists (Mathlib `limUnder`) and are unspecified otherwise.
- The first name is unique when it exists (filed §1(i)).
- Every statement is about the characterising property, so no statement depends on the choice.
  `Suggested.lean` defines no datum by a bare choice of a witness that the statements then depend
  on.

**G7. Statuses as filed.**
- T2 (an exact statement with an outline of the library's steps and their files) are: the identity
  of slopes in §2(a), §3(a), §3(c), §10(a), the facts on isomorphic reels in §12(c) with the slope
  and height of a seat, and the identity of rig prices in §13.
- Everything else is T1 from PL 1.6–1.8, PL-IV §§1–3(a), the K-items, Mathlib and earlier sections.
- G4 is T1.
- The "Known:" lines (ConvexAnalysisAndDuality 2.4, EntropyAndSourceCoding 1.1, Mathlib
  `Equiv.Perm.exists_extending_pair`) are comparisons. They do not enter a route, except the Mathlib
  lemma, which is used in §12(d).

**G8. One direction of supply, and the family paragraph.**
- Part I takes nothing from Parts II–V, SAR or SFP.
- The filing's chain of the family's headline names Part II §15(c), Part III §16, Part IV §§1(d),
  8(b), 13(b), 17, Part V §§4, 5(e), 9(d), 14(c)–(d), the modular prices of
  ArithmeticTensorProductFormulaPartX §5 and WAPI (PL 2.1). This chain belongs in the Summary and
  in "Downstream consumers" as forward pointers, by title and filed number. It goes on no *Needs:*
  line. The one exception is the site `core` of ATPF-X §5, which §10(a) uses (G2).

**G9. Presentation.**
- The README presents the letter supply in its own organisation. The layers are those of the Scope,
  named by their mathematics.
- It cites M2 and the formal library by locator: M2 by theorem, definition and printed page; the
  library by path and declaration.
- It does not describe itself as a restatement of either. Filed §14 becomes a closing comparison
  section with M2 §8.4, one line per difference, as filed.
- Library line numbers may appear in *Source:* locators as the filing has them. The design re-checks
  them at commit 25d68c0, the commit the manifest records.

## Final targets

Notation as filed:
- `exact(d, f)`: the exact read of f at depth d;
- `T@d`: every depth of T set to d;
- `r∗T`: every depth multiplied by r;
- `solid(T)`: probes turned into exact reads;
- `q_c`: the raw chart price;
- `inc_c`: the extended increment;
- `bill`: the bill of a test on a chart at a clock;
- `far(τ) = fast(m + 2)`, for τ with m rows;
- `q_τ`, `p_τ`: test values at a mode and at cold;
- `H_τ(A, f) = p_τ(A@0 + exact(1, f))`.

Every target is for an arbitrary environment E (G5). Library paths are under
`lean/OAI/NumberTheory/EllipticRank/LEX` (OAI26lib, commit 25d68c0). M2 counterparts are in
Section 8.4 (pp. 193–197).

**Definitions (filed §§1–2, 6, 12).**
- Environments, colours, roots, names of level n by recursion, declarations, spots, Ω, `sym_p`,
  `arg_a`, `pad_a`, `res_a`, first names, split pads, and "f uses u".
- Charts, `ctx(c)` and `emb_c`, rates and heights of spots, legal declarations, sound charts, the
  filters along charts (within s), support, based and scoped tests, Enabled.
- Clocks, fast(n), rows, traces, start(s), τ + s, frozen reads, fees, credits, bills.
- Permutations of roots and their actions, codes, seats, batches and rosters.
- Locators: `Env.lean`, `Split.lean`, `Canvas.lean`, `Support.lean`, `Price.lean`, `Fast.lean`,
  `Prefix.lean`, `Shuffle.lean`, `Seat.lean`, `Roster.lean`. M2 counterparts: Definitions 8.30,
  8.31 and 8.33 (pp. 194–195).

**FT1. Names, use and soundness** (filed §1 Statement (i)–(iii); §2 Statement (i)–(iii); T1).
- Names of one level and kind with the same argument are equal.
- A function using a finite set c of spots has a name at the top level of c.
- "Uses" passes to functions, pairs, products and intersections.
- ∅, charts of roots, unions, intersections and c ∪ {a} (a legal, its argument using c) are sound.
  A nonempty sound chart contains a root, and sound charts with disjoint root sets are disjoint.
- Both chart filters are proper. Support is equivalent to "eventually uses", with its closure laws
  and finite range, and likewise for based and scoped tests.
- Split pads of enabled functions are supported, and their declarations eventually lie in the
  chart.
- Locators: `Split.lean` (Name.arg_inj, Uses.exists_key, First.split_eq, split_of_const),
  `Canvas.lean`, `Support.lean`, `Stamp.lean`.

**FT2. Mixing convexity, cold limits and the stitch inequality** (filed §3; (a), (c) T2 by G3;
(b), (d) T1).
- On any context of a kit's flow, at any mode v, for s ∈ [0, 1] and an s-mixture T of X and Y:
  `Q(v, (1 − s)a + sb, T) ≤ (1 − s)Q(v, a, X) + sQ(v, b, Y)`.
- `x ↦ Q(v, x·b, x∗T)` is convex, hence continuous, on ℝ.
- For exact Y, `Q(cold, w·b, w∗Y) = w·Q(cold, b, Y)` (w ≥ 0), and `Q(v, w·b, w∗Y)/w →
  Q(cold, b, Y)` as w → ∞.
- If T is stitched from X and an exact Y, then `Q(v, a + b, T) ≤ Q(v, a, X) + Q(cold, b, Y)`, with
  the closure laws of stitching.
- Locators: `Mix.lean` (Q_mix, continuous_dil, limit_widen, Q_stitch), `Stitch.lean`,
  `Stamp.lean`; for K2–K3 `DeskTheory/{Lab, Mount, Blend, Run, Kit, Roll, Current}.lean`.
- Known: the recession inequality, ConvexAnalysisAndDuality 2.4. M2 counterpart: Theorem 8.40(1),
  joint convexity (p. 196).

**FT3. Chart prices** (filed §4 (a)–(h); T1 given K1–K3).
- Monotonicity, and value 0 on the empty test.
- Cold homogeneity, and the stitch form `q_c(v, u + b, T) ≤ q_c(v, u, X) + q_c(cold, b, Y)`.
- Convexity in one depth.
- The Lipschitz bound `q_c(v, u, T + exact(d, f)) ≤ q_c(v, u, T) + (d − u)e_c(f)` for u ≤ d.
- Affine rigidity (f).
- The ready identity (g).
- For renamings, additivity on disjoint charts, invariance under enlarging the chart for scoped
  tests, and adding one spot (h).
- Locators: `Raw.lean`, `Join.lean`, `Rename.lean`.

**FT4. Neutrality of the extended increment** (filed §5; T1).
- `inc` is additive on disjoint sound charts.
- For sound c ⊆ d, w > 0, −w ≤ z and T scoped in c: `inc_d(v, w, z, T) = inc_c(v, w, z, T)`.
- Locators: `Price.lean`, `Neutral.lean` (inc_sub). M2 counterpart: Definition 8.33 (p. 195) and
  Theorem 8.40(3), on appending declarations (p. 196).

**FT5. Bills and convergence to test values** (filed §§6–7; T1).
- The bill unfolds as a raw price minus an offset, with the stitch, homogeneity and monotonicity
  laws (filed §6(i)–(v)); fast(n) is proper and its laws hold (§6(a)).
- Limits are unique, and are chart-independent for a trace that holds on c (§7(a)).
- For T valid at v, with τ holding on c and T scoped in c:
  - the bill tends to `q_τ(v, T)` along far(τ);
  - `q_τ(v, T) ≤ bill(c, v, T, κ)` for every clock κ.
- Validity and feet survive retiming. Cold values are homogeneous on exact tests valid at cold.
- Locators: `Fast.lean`, `Price.lean`, `Prefix.lean`, `Limit.lean` (converge_bill, limit,
  le_bill, scale). M2 counterpart: Definition 8.36 and Theorem 8.40, first sentence (pp. 195–196).

**FT6. The order calculus** (filed §8 (a)–(f); T1).
- Bids, discounts, appending at a fee, and "known from" and "live at", with all the filed closure
  and transfer rules.
- The transfer of chart-level comparisons to traces (f).
- The Lipschitz rule.
- The pad and declaration rules for enabled f:
  - `exact(d, split_k f)` may be appended to `exact(d, f)` at fee 0;
  - split pads of live signals are live;
  - residual reads are free.
- Locators: `Tap.lean`, `Bid.lean`, `Knowledge.lean`, `Declare.lean`. M2 counterpart: Theorem
  8.40(1) (Lipschitz, free requests, the transfer of comparisons; p. 196).

**FT7. Start traces and independent parts** (filed §9; T1).
- The extension criterion.
- `q_start(s)(v, Σ_r exact(t(r), sym_r) + T) = q_R(s)(v, t, T) + Σ_r t(r)e(r)`, and roots(s, d) is
  a foot.
- Knowledge and liveness from roots(s, d).
- Values, feet and spectators add on τ + s for disjoint roots.
- Locators: `Enlarge.lean`, `Start.lean`. M2 counterpart: Definition 8.36 and Theorem 8.40(3)
  (pp. 195–196).

**FT8. Savings and steps** (filed §10; (a) T2 by G3, the rest T1).
- On a chart, cold price minus price at a finite place is uniformly bounded on exact tests.
- For a foot A, `s ↦ p_τ(s∗A) − q_τ(v, s∗A)` is nonnegative, nondecreasing on [0, ∞) and bounded,
  so the saving exists and `q_τ(v′, A) ≤ p_τ(A)` at every mode.
- The bill of a step.
- The step extends τ, and B is a foot after the step.
- The secant bound `q_step(v′, T) ≤ x − s·charge + bonus(v′)`.
- Publication of reads at positive depth.
- Steps commute with adding a disjoint start trace.
- Locators: `Gain.lean`, `Step.lean` (Ready.after, Bid.peel, Ready.publish, Ready.step_enlarge).
  M2 counterpart: Definitions 8.37 and 8.39, and Theorem 8.40(2) without the height clause
  (pp. 195–196).

**FT9. Entropy at a foot** (filed §11 (a)–(d); T1). For a foot A and f, h live at A:
- `p_τ(A@0 + exact(d, f)) = d·H_τ(A, f)` for d ≥ 0, and H ≥ 0.
- The furnishing and extension rules for bids.
- `H(A, f) ≤ H(A, h) + y` when the read of f may be appended to that of h at fee y.
- Monotonicity under functions.
- Comparison of feet: `H(B, f) ≤ H(A, f)` for a foot B known from A.
- Subadditivity on pairs and finite families, `H = 0` on constants, and the bound by appending fees.
- Invariance under independent enlargement: `H_(τ+s)(A + B, f) = H_τ(A, f)`.
- Locators: `Entropy.lean` (H_at, H_nn, Bid.addH, Good.H_compare, H_mono, H_frame, H_pair, H_pi,
  H_left, H_right).
- Known: EntropyAndSourceCoding 1.1, as a counterpart only. M2 counterpart: Definition 8.39 and
  Theorem 8.40(1) on the independence of the generator (p. 196).

**FT10. Permutations, codes, seats and fresh batches** (filed §12; (a), (b), (d) T1, (c) T2 by G3).
- `act` is an action. Symbols, pads, arguments, residuals, first names and split pads are
  equivariant.
- Agreement of permutations on supports.
- Renamings of charts preserve chart prices, legality, soundness and the chart filters.
- Every station has a code. Batches exist off any finite set of roots, and two batches avoiding s
  are conjugate by a permutation fixing s.
- Locators: `Shuffle.lean`, `RenameChart.lean`, `Seat.lean`; Mathlib
  `Equiv.Perm.exists_extending_pair`.

**FT11. Rosters** (filed §13; the identity T2 by G3, the rest T1).
- *The identity of rig prices.* For a roster x of a context c and starts t matching s:
  `q_R(x)(v, t, T∘vec_x) = Q_c(v, D·s, D∗T)/Z`.
- `exact(d, vec_x)` is a foot of start(roots x).
- `H_start(roots x)(exact(0, vec_x), f∘vec_x) = ent_c(f)·D/Z`.
- The values of reveals and taps.
- The one-seat and batch forms, with the foot obtained from a fresh seat.
- Locators: `Roster.lean`, `Deploy.lean`.

**FT12 (new, G4). Disjoint sums of traces** (T1): the statement and route of G4. M2 counterpart:
Theorem 8.40(3), "On disjoint products we can take steps simultaneously" (p. 196).

**Comparison (filed §14).** No target: the eleven differences from M2 §8.4, as filed, by printed
number.

## Suppliers

In merge order (`merge-order/ORDER.txt`). Part I comes after all of them.

- **PressureLawsAndTaggedPackets** (Part I; pull request #7656; merge order line 61): 1.1, 1.6, 1.7,
  1.8, 2.2 (G2); 2.1, named only in the paragraph on the family.
- **ArithmeticTensorProductFormulaPartX** (design #42130, available; **not in the merge order**):
  filed §5, `core`.
- **PressureLawsAndTaggedPacketsPartII** (design #42128, submitted; **not in the merge order**):
  filed §§2–3, with §1 as a pointer.
- **PressureLawsAndTaggedPacketsPartIV** (design #42520, available; **not in the merge order**):
  §1 (a), (c), (d) and (o); §2; §3(a); possibly K1–K5 (G3).
- **On main:** ConvexAnalysisAndDuality 2.4 and EntropyAndSourceCoding 1.1. These are comparisons
  only, on "Known:" lines.
- **Mathlib:** the names listed under Scope, checked at the pin. Tau Ceti supplies nothing specific.

Not suppliers of Part I, but of its family:
- PressureLawsAndTaggedPacketsPartIII (WAPI, prisms);
- ArithmeticTensorProductFormulaPartII;
- BooleanCircuitsAndBitArithmetic (#7729), whose README names this family as a planned consumer of
  its circuits, sorting and lookup.

## Consumers

- **The family.** ActivationOfProjectedProductsPartII–PartV (#41536–#41539). Each imports Part I
  by filed section (G1). Part V restates nothing of Part I and lists exactly what it takes. Part II
  takes §§1–2, 4–12.
- **SimultaneousArithmeticRealization I–IV** (#41546, #41548–#41550): traces, feet, liveness,
  bids, start traces, entropy, seats, batches, rosters and permutations (G1).
  - Part III §4 builds the realization on §§1–13.
  - Part V (#41551) uses the family through Part II §15(c).
- **SimultaneousFeasibilityOfPrices I, III, IV** (#41540, #41542, #41543):
  - environments (§1(a)) and stitching (§3(d));
  - in Part III, relabelling, thawing and the bounce, on §§6–13.
- **Through the family, the source's end goals:**
  - ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness (open pull
    requests);
  - RankAndOrderOfVanishingForRationalEllipticCurves,
    TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions and
    TorsorPointsAndPairingIncrementsForTateShafarevichClasses (in the merge order).
- **Possible future citers:** any roadmap that needs limiting prices of tests over a convex flow
  with independent enlargement. FT2's stitch inequality is a recession-type inequality, usable
  wherever a convex cost has a cold (asymptotically linear) limit.

## Sources

- **OAI26TSF (M2).** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over
  number fields*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, file `paper.pdf`.
  - Licence: Apache-2.0; licence class author-page; certified in `sources.toml`. The key is the
    one the TorsorPointsAndPairingIncrementsForTateShafarevichClasses manifest uses.
  - Machine-written and not refereed.
  - Printed pages equal page positions, checked on pp. 193–197.
  - Locators, checked in the PDF text:
    - Section 8.4, "Entropy after successive observations", p. 193;
    - Definitions 8.30 and 8.31, and Example 8.32, p. 194;
    - Definitions 8.33–8.37 and Example 8.38, p. 195;
    - Definition 8.39, Theorem 8.40 "Successive tests" with rules (1)–(3), and the paragraph
      "Realization", p. 196;
    - the proof of Theorem 8.40, from p. 197;
    - for the paragraph on the family only: Proposition 8.43, p. 203, and Assumption 8.62, p. 222.
  - The filing's locators by lines of `build/main.tex` are converted to these printed numbers; the
    README never cites lines of the LaTeX source.
- **OAI26lib.** The formal library in the same repository at 25d68c0.
  - Licence: Apache-2.0; author-page; certified. The key is the one the PL-IV manifest uses.
  - Read through the sources service: `LEX/Entropy.lean`, `Env.lean`, `Neutral.lean`,
    `Limit.lean`, `Step.lean` and `Mix.lean`.
  - The structures and declarations checked are where the filing puts them:
    - the fields of `Env` (any number field, scene, costs, kit, D, Z, kinds, pads, residuals);
    - Color and Root;
    - Sound.lead, union_inc, floorSpot, inc_sub;
    - Holds, Limit.unique, converge_bill, le_bill, scale;
    - Ready, order, charge, bill_step, Ready.after, Bid.peel, Ready.publish, Ready.step_enlarge;
    - Q_mix, continuous_dil, limit_widen, Q_stitch;
    - the H lemmas of FT9.
  - The design reads the other files of the Source lines at the same commit.
- **The tree.** The roadmaps under Suppliers, read on main or at the heads named.
- No book or paper is needed. No references request was filed: every text was readable.

## Risks

- **R1. Sequencing.** PL-II (#42128), PL-IV (#42520) and ArithmeticTensorProductFormulaPartX
  (#42130) are designs that are neither in the merge order nor in a content pull request. PL-IV is
  not yet claimed.
  - This design waits until they are accepted and ordered. It then maps the filed citations to
    their README ids (G2) and applies G3 to PL-IV's README.
  - Re-planning their objects here is not an option.
- **R2. Ownership of the kit facts (G3).** If PL-IV's design states K1–K5 after this design, the
  same statements would be planned twice. The report of this design records which K-items it
  owns, and the board's PL-IV triage table should be read with it.
- **R3. The acceptance test.** PL's `Suggested.lean` declares the carriers of flows, contexts,
  setups and kits "not statable at the pins". The kit-dependent statements here inherit that.
  - Priority for `Suggested.lean`:
    1. FT1's symbol-space statements (names by recursion on the level, "uses", split pads), which
       need only types and functions;
    2. the filters fast(n) and their laws (Mathlib filters);
    3. the permutation statements of filed §12(a) and (d) (`Equiv.Perm`), on roots;
    4. if the design adopts G5's class, FT3–FT9 and FT12 over a locally defined structure with
       the flow laws and K1–K4 as fields (`Prop` fields only, no sorry'd data, no `set_option`).
  - What remains is recorded as not statable, as PL does.
- **R4. Unrefereed source and T2 outlines.** Everything rests on a machine-written, unrefereed
  manuscript and library; nothing was built. The T2 items (G7) are outlines over the DeskTheory
  closure (labs, mounts, blends, rolls, runs, isomorphic reels). Only the T1 layers have complete
  routes.
- **R5. G4 has no library counterpart.** Its route is written here from §§5(a), 6(a), 7, 9(a)
  and 10. A gap found by the design is recorded, never papered over (G4).
- **R6. Citers already use filed numbers.** Ten open targets cite §1(a)–§14 by number (G1). If the
  design renumbers without the Conventions table, those triages will cite ids that do not exist.
  PL-II's G1 records that this already happened between PL Part I and its later parts.
- **R7. Open suppliers may move.** #7656 is an open pull request. The design re-checks every cited
  id against its head at the time of writing.
